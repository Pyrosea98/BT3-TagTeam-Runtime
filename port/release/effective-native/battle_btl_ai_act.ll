; ModuleID = '/src/src/battle/btl_ai_act.c'
source_filename = "/src/src/battle/btl_ai_act.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.AiActRow = type { [3 x i8] }
%struct.AiActVec = type { float, float, float, float }
%struct.AiActSide = type { i32, i32, i32, [12 x i8], i32, [12 x i8], %struct.AiActSeq, %struct.AiActMove, %struct.AiActAtk, %struct.AiActPad, %struct.AiActStatus, [568 x i8] }
%struct.AiActSeq = type { i32, i32, i32, [2 x i32], [8 x %struct.AiActEntry], [68 x i8] }
%struct.AiActEntry = type { i32, i8, [3 x i8] }
%struct.AiActMove = type { [5 x float], [328 x i8], i32, %struct.AiActVec, i32, i32, [8 x i8] }
%struct.AiActAtk = type { i32, i32, float, i32, i32, i32, i32, i32, i32, i32 }
%struct.AiActPad = type { i32, float, float, [14 x i32], i32, float, float, i32, i32 }
%struct.AiActStatus = type { i64, i32, i32, i32, i32, i32, i32, i32, float }

@gBtlAiMovePhases = external local_unnamed_addr global [4 x i32], align 16
@__const.BtlAiAtk_RollCharge.chance = private unnamed_addr constant [5 x i32] [i32 10, i32 20, i32 30, i32 40, i32 50], align 16
@gBtlAi = external local_unnamed_addr global i32, align 4
@gPortTarget = external local_unnamed_addr global [0 x i32], align 4
@sAiActChargeRows = internal unnamed_addr constant [8 x %struct.AiActRow] [%struct.AiActRow { [3 x i8] c"\00\00\0C" }, %struct.AiActRow { [3 x i8] c"\0A\03\0C" }, %struct.AiActRow { [3 x i8] c"\0A\03\0C" }, %struct.AiActRow zeroinitializer, %struct.AiActRow { [3 x i8] c"\0A\03\0C" }, %struct.AiActRow { [3 x i8] c"\00\00\0C" }, %struct.AiActRow { [3 x i8] c"\0A\03\0C" }, %struct.AiActRow zeroinitializer], align 16, !dbg !0
@gBtlAiComboPhases = external local_unnamed_addr global [4 x i32], align 16
@gBtlAiFollowPhases = external local_unnamed_addr global [4 x i32], align 16
@gBtlAiAct36Phases = external local_unnamed_addr global [4 x i32], align 16
@.str = private unnamed_addr constant [46 x i8] c"AI: bad side / its target / slot / targets[2]\00", align 1, !dbg !155

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiMove_Dispatch(ptr noundef %0) local_unnamed_addr #0 !dbg !177 {
    #dbg_value(ptr %0, !179, !DIExpression(), !182)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !183
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !184
    #dbg_value(ptr addrspace(271) %3, !180, !DIExpression(), !182)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !185
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !185
  %6 = icmp sgt i32 %5, 0, !dbg !187
  br i1 %6, label %7, label %15, !dbg !188

7:                                                ; preds = %1
  %8 = shl i32 %5, 3, !dbg !189
  %9 = getelementptr inbounds i8, ptr addrspace(271) %3, i32 %8, !dbg !190
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !190
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !190
  %12 = tail call i32 @BtlAiSeq_IsInterrupted(ptr noundef %0, i32 noundef %11) #9, !dbg !191
  %13 = icmp eq i32 %12, 0, !dbg !192
  br i1 %13, label %15, label %14, !dbg !193

14:                                               ; preds = %7
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !194
  br label %21, !dbg !196

15:                                               ; preds = %7, %1
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !197
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !197
  %18 = sext i32 %17 to i64, !dbg !198
  %19 = getelementptr inbounds ptr addrspace(271), ptr @gBtlAiMovePhases, i64 %18, !dbg !198
  %20 = load ptr addrspace(271), ptr %19, align 4, !dbg !198
  %p32fix.1 = addrspacecast ptr addrspace(271) %20 to ptr
  tail call void %p32fix.1(ptr noundef %0) #9, !dbg !199
  br label %21, !dbg !200

21:                                               ; preds = %15, %14
  ret void, !dbg !201
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !202 dso_local i32 @BtlAiSeq_IsInterrupted(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @BtlAiPad_Clear(ptr noundef writeonly captures(none) initializes((0, 12), (72, 80)) %0, i32 noundef %1) local_unnamed_addr #3 !dbg !205 {
    #dbg_value(ptr %0, !210, !DIExpression(), !213)
    #dbg_value(i32 %1, !211, !DIExpression(), !213)
  %3 = icmp eq i32 %1, 0, !dbg !214
  br i1 %3, label %4, label %22, !dbg !216

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 12
    #dbg_value(i32 15, !212, !DIExpression(), !213)
    #dbg_value(i64 15, !212, !DIExpression(), !213)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !217
  store i32 0, ptr %6, align 4, !dbg !221
    #dbg_value(i64 14, !212, !DIExpression(), !213)
    #dbg_value(i64 13, !212, !DIExpression(), !213)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !217
  store i32 0, ptr %7, align 4, !dbg !222
    #dbg_value(i64 12, !212, !DIExpression(), !213)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !217
  store i32 0, ptr %8, align 4, !dbg !223
    #dbg_value(i64 11, !212, !DIExpression(), !213)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !217
  store i32 0, ptr %9, align 4, !dbg !224
    #dbg_value(i64 10, !212, !DIExpression(), !213)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !217
  store i32 0, ptr %10, align 4, !dbg !225
    #dbg_value(i64 9, !212, !DIExpression(), !213)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !217
  store i32 0, ptr %11, align 4, !dbg !226
    #dbg_value(i64 8, !212, !DIExpression(), !213)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !217
  store i32 0, ptr %12, align 4, !dbg !227
    #dbg_value(i64 7, !212, !DIExpression(), !213)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !217
  store i32 0, ptr %13, align 4, !dbg !228
    #dbg_value(i64 6, !212, !DIExpression(), !213)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !217
  store i32 0, ptr %14, align 4, !dbg !229
    #dbg_value(i64 5, !212, !DIExpression(), !213)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !217
  store i32 0, ptr %15, align 4, !dbg !230
    #dbg_value(i64 4, !212, !DIExpression(), !213)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !217
  store i32 0, ptr %16, align 4, !dbg !231
    #dbg_value(i64 3, !212, !DIExpression(), !213)
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !217
  store i32 0, ptr %17, align 4, !dbg !232
    #dbg_value(i64 2, !212, !DIExpression(), !213)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !217
  store i32 0, ptr %18, align 4, !dbg !233
    #dbg_value(i64 1, !212, !DIExpression(), !213)
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !217
  store i32 0, ptr %19, align 4, !dbg !234
    #dbg_value(i64 0, !212, !DIExpression(), !213)
  store i32 0, ptr %5, align 4, !dbg !235
    #dbg_value(i64 -1, !212, !DIExpression(), !213)
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !236
  store i32 0, ptr %20, align 4, !dbg !237
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !238
  store i32 0, ptr %21, align 4, !dbg !239
  br label %22, !dbg !240

22:                                               ; preds = %4, %2
  store i32 0, ptr %0, align 4, !dbg !241
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !242
  store float 0.000000e+00, ptr %23, align 4, !dbg !243
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !244
  store float 0.000000e+00, ptr %24, align 4, !dbg !245
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !246
  store float 0.000000e+00, ptr %25, align 4, !dbg !247
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !248
  store float 0.000000e+00, ptr %26, align 4, !dbg !249
  ret void, !dbg !250
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlAiPad_AddButtons(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #4 !dbg !251 {
    #dbg_value(ptr %0, !253, !DIExpression(), !255)
    #dbg_value(i32 %1, !254, !DIExpression(), !255)
  %3 = and i32 %1, 1, !dbg !256
  %4 = icmp eq i32 %3, 0, !dbg !258
  br i1 %4, label %8, label %5, !dbg !259

5:                                                ; preds = %2
  %6 = load i32, ptr %0, align 4, !dbg !260
  %7 = or i32 %6, 1, !dbg !262
  store i32 %7, ptr %0, align 4, !dbg !263
  br label %8, !dbg !264

8:                                                ; preds = %5, %2
  %9 = and i32 %1, 2, !dbg !265
  %10 = icmp eq i32 %9, 0, !dbg !267
  br i1 %10, label %14, label %11, !dbg !268

11:                                               ; preds = %8
  %12 = load i32, ptr %0, align 4, !dbg !269
  %13 = or i32 %12, 2, !dbg !271
  store i32 %13, ptr %0, align 4, !dbg !272
  br label %14, !dbg !273

14:                                               ; preds = %11, %8
  %15 = and i32 %1, 4, !dbg !274
  %16 = icmp eq i32 %15, 0, !dbg !276
  br i1 %16, label %20, label %17, !dbg !277

17:                                               ; preds = %14
  %18 = load i32, ptr %0, align 4, !dbg !278
  %19 = or i32 %18, 4, !dbg !280
  store i32 %19, ptr %0, align 4, !dbg !281
  br label %20, !dbg !282

20:                                               ; preds = %17, %14
  %21 = and i32 %1, 8, !dbg !283
  %22 = icmp eq i32 %21, 0, !dbg !285
  br i1 %22, label %26, label %23, !dbg !286

23:                                               ; preds = %20
  %24 = load i32, ptr %0, align 4, !dbg !287
  %25 = or i32 %24, 8, !dbg !289
  store i32 %25, ptr %0, align 4, !dbg !290
  br label %26, !dbg !291

26:                                               ; preds = %23, %20
  %27 = and i32 %1, 16, !dbg !292
  %28 = icmp eq i32 %27, 0, !dbg !294
  br i1 %28, label %32, label %29, !dbg !295

29:                                               ; preds = %26
  %30 = load i32, ptr %0, align 4, !dbg !296
  %31 = or i32 %30, 16, !dbg !298
  store i32 %31, ptr %0, align 4, !dbg !299
  br label %32, !dbg !300

32:                                               ; preds = %29, %26
  %33 = and i32 %1, 32, !dbg !301
  %34 = icmp eq i32 %33, 0, !dbg !303
  br i1 %34, label %38, label %35, !dbg !304

35:                                               ; preds = %32
  %36 = load i32, ptr %0, align 4, !dbg !305
  %37 = or i32 %36, 32, !dbg !307
  store i32 %37, ptr %0, align 4, !dbg !308
  br label %38, !dbg !309

38:                                               ; preds = %35, %32
  %39 = and i32 %1, 64, !dbg !310
  %40 = icmp eq i32 %39, 0, !dbg !312
  br i1 %40, label %44, label %41, !dbg !313

41:                                               ; preds = %38
  %42 = load i32, ptr %0, align 4, !dbg !314
  %43 = or i32 %42, 64, !dbg !316
  store i32 %43, ptr %0, align 4, !dbg !317
  br label %44, !dbg !318

44:                                               ; preds = %41, %38
  %45 = and i32 %1, 128, !dbg !319
  %46 = icmp eq i32 %45, 0, !dbg !321
  br i1 %46, label %50, label %47, !dbg !322

47:                                               ; preds = %44
  %48 = load i32, ptr %0, align 4, !dbg !323
  %49 = or i32 %48, 128, !dbg !325
  store i32 %49, ptr %0, align 4, !dbg !326
  br label %50, !dbg !327

50:                                               ; preds = %47, %44
  %51 = and i32 %1, 256, !dbg !328
  %52 = icmp eq i32 %51, 0, !dbg !330
  br i1 %52, label %56, label %53, !dbg !331

53:                                               ; preds = %50
  %54 = load i32, ptr %0, align 4, !dbg !332
  %55 = or i32 %54, 16384, !dbg !334
  store i32 %55, ptr %0, align 4, !dbg !335
  br label %56, !dbg !336

56:                                               ; preds = %53, %50
  %57 = and i32 %1, 512, !dbg !337
  %58 = icmp eq i32 %57, 0, !dbg !339
  br i1 %58, label %62, label %59, !dbg !340

59:                                               ; preds = %56
  %60 = load i32, ptr %0, align 4, !dbg !341
  %61 = or i32 %60, 512, !dbg !343
  store i32 %61, ptr %0, align 4, !dbg !344
  br label %62, !dbg !345

62:                                               ; preds = %59, %56
  %63 = and i32 %1, 2048, !dbg !346
  %64 = icmp eq i32 %63, 0, !dbg !348
  br i1 %64, label %68, label %65, !dbg !349

65:                                               ; preds = %62
  %66 = load i32, ptr %0, align 4, !dbg !350
  %67 = or i32 %66, 2048, !dbg !352
  store i32 %67, ptr %0, align 4, !dbg !353
  br label %68, !dbg !354

68:                                               ; preds = %65, %62
  %69 = and i32 %1, 4096, !dbg !355
  %70 = icmp eq i32 %69, 0, !dbg !357
  br i1 %70, label %74, label %71, !dbg !358

71:                                               ; preds = %68
  %72 = load i32, ptr %0, align 4, !dbg !359
  %73 = or i32 %72, 4096, !dbg !361
  store i32 %73, ptr %0, align 4, !dbg !362
  br label %74, !dbg !363

74:                                               ; preds = %71, %68
  %75 = and i32 %1, 8192, !dbg !364
  %76 = icmp eq i32 %75, 0, !dbg !366
  br i1 %76, label %80, label %77, !dbg !367

77:                                               ; preds = %74
  %78 = load i32, ptr %0, align 4, !dbg !368
  %79 = or i32 %78, 8192, !dbg !370
  store i32 %79, ptr %0, align 4, !dbg !371
  br label %80, !dbg !372

80:                                               ; preds = %77, %74
  ret void, !dbg !373
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiPad_TrackStill(ptr noundef %0) local_unnamed_addr #0 !dbg !374 {
  %2 = alloca %struct.AiActVec, align 8, !DIAssignID !382
    #dbg_assign(i1 poison, !377, !DIExpression(), !382, ptr %2, !DIExpression(), !383)
  %3 = alloca %struct.AiActVec, align 8, !DIAssignID !384
    #dbg_assign(i1 poison, !378, !DIExpression(), !384, ptr %3, !DIExpression(), !383)
    #dbg_value(ptr %0, !376, !DIExpression(), !383)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !385
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !386
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !387
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !388
    #dbg_value(ptr addrspace(271) %5, !379, !DIExpression(), !383)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 616, !dbg !389
  %7 = load i32, ptr %6, align 8, !dbg !391
  %8 = and i32 %7, 6146, !dbg !392
  %9 = icmp eq i32 %8, 0, !dbg !393
  br i1 %9, label %28, label %10, !dbg !394

10:                                               ; preds = %1
  %11 = load i32, ptr %0, align 8, !dbg !395
  call void @BtlCharApi_GetPos(i32 noundef %11, ptr noundef nonnull %2) #9, !dbg !397
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 352, !dbg !398
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !399
  call void @Vec3_Sub(ptr noundef nonnull %3, ptr noundef nonnull %2, ptr noundef %13) #9, !dbg !400
  %14 = call float @Vec3_Length(ptr noundef nonnull %3) #9, !dbg !401
    #dbg_value(float %14, !381, !DIExpression(), !383)
  %15 = load i32, ptr %0, align 8, !dbg !402
  %16 = call float @BtlCharApi_GetRadius(i32 noundef %15) #9, !dbg !404
  %17 = fcmp olt float %14, %16, !dbg !405
  br i1 %17, label %18, label %27, !dbg !406

18:                                               ; preds = %10
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 368, !dbg !407
  %20 = load i32, ptr addrspace(271) %19, align 8, !dbg !410
  %21 = add nsw i32 %20, 1, !dbg !411
  store i32 %21, ptr addrspace(271) %19, align 8, !dbg !412
  %22 = icmp sgt i32 %20, 29, !dbg !413
  br i1 %22, label %23, label %27, !dbg !414

23:                                               ; preds = %18
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 348, !dbg !415
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !417
  %26 = or i32 %25, 1, !dbg !418
  store i32 %26, ptr addrspace(271) %24, align 4, !dbg !419
  br label %27, !dbg !420

27:                                               ; preds = %18, %23, %10
  %p32fix.2 = addrspacecast ptr addrspace(271) %12 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %p32fix.2, ptr noundef nonnull align 8 dereferenceable(16) %2, i64 16, i1 false), !dbg !421
  br label %33, !dbg !422

28:                                               ; preds = %1
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 368, !dbg !423
  store i32 0, ptr addrspace(271) %29, align 8, !dbg !425
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 348, !dbg !426
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !427
  %32 = and i32 %31, -2, !dbg !428
  store i32 %32, ptr addrspace(271) %30, align 4, !dbg !429
  br label %33

33:                                               ; preds = %28, %27
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !430
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !430
  ret void, !dbg !431
}

; Function Attrs: noimplicitfloat
declare !dbg !432 dso_local void @BtlCharApi_GetPos(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !436 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !439 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !442 dso_local float @BtlCharApi_GetRadius(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p0.i64(ptr addrspace(271) noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiPad_Set(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i16 noundef %4, float noundef %5, float noundef %6) local_unnamed_addr #0 !dbg !445 {
    #dbg_value(ptr %0, !451, !DIExpression(), !466)
    #dbg_value(i32 %1, !452, !DIExpression(), !466)
    #dbg_value(i32 %2, !453, !DIExpression(), !466)
    #dbg_value(i32 %3, !454, !DIExpression(), !466)
    #dbg_value(i16 %4, !455, !DIExpression(), !466)
    #dbg_value(float %5, !456, !DIExpression(), !466)
    #dbg_value(float %6, !457, !DIExpression(), !466)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 616, !dbg !467
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !468
    #dbg_value(ptr addrspace(271) %9, !458, !DIExpression(), !466)
    #dbg_value(i32 0, !460, !DIExpression(), !466)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12
    #dbg_value(i32 0, !460, !DIExpression(), !466)
  br label %11, !dbg !469

11:                                               ; preds = %7, %31
  %12 = phi i32 [ 0, %7 ], [ %33, %31 ]
    #dbg_value(i32 %12, !460, !DIExpression(), !466)
  %13 = getelementptr inbounds nuw i32, ptr addrspace(271) %10, i32 %12, !dbg !470
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !470
  %15 = and i32 %14, 2, !dbg !471
  %16 = icmp eq i32 %15, 0, !dbg !472
  br i1 %16, label %17, label %24, !dbg !473

17:                                               ; preds = %11
  %18 = shl nuw nsw i32 1, %12, !dbg !474
  %19 = and i32 %18, %3, !dbg !475
    #dbg_value(i32 %19, !461, !DIExpression(), !476)
  %20 = icmp eq i32 %19, 0, !dbg !477
  br i1 %20, label %24, label %21, !dbg !479

21:                                               ; preds = %17
  tail call void @BtlAiPad_AddButtons(ptr noundef nonnull %8, i32 noundef %19) #11, !dbg !480
  %22 = load i32, ptr addrspace(271) %13, align 4, !dbg !482
  %23 = or i32 %22, 2, !dbg !483
  store i32 %23, ptr addrspace(271) %13, align 4, !dbg !484
  br label %24, !dbg !485

24:                                               ; preds = %17, %21, %11
  %25 = phi i32 [ %14, %17 ], [ %23, %21 ], [ %14, %11 ], !dbg !486
  %26 = and i32 %25, 1, !dbg !488
  %27 = icmp eq i32 %26, 0, !dbg !489
  %28 = shl nuw nsw i32 1, %12, !dbg !490
  br i1 %27, label %29, label %31, !dbg !491

29:                                               ; preds = %24
  %30 = and i32 %28, %2, !dbg !492
  tail call void @BtlAiPad_AddButtons(ptr noundef nonnull %8, i32 noundef %30) #11, !dbg !494
  br label %31, !dbg !495

31:                                               ; preds = %24, %29
  %32 = and i32 %28, %1, !dbg !496
  tail call void @BtlAiPad_AddButtons(ptr noundef nonnull %8, i32 noundef %32) #11, !dbg !497
  %33 = add nuw nsw i32 %12, 1, !dbg !498
    #dbg_value(i32 %33, !460, !DIExpression(), !466)
  %34 = icmp eq i32 %33, 14, !dbg !499
  br i1 %34, label %35, label %11, !dbg !500, !llvm.loop !501

35:                                               ; preds = %31
  %36 = and i32 %1, 1536, !dbg !504
  %37 = icmp ne i32 %36, 1536, !dbg !506
  %38 = and i32 %2, 8192
  %39 = icmp eq i32 %38, 0
  %40 = or i1 %37, %39, !dbg !507
  br i1 %40, label %42, label %41, !dbg !507

41:                                               ; preds = %35
  store i32 32768, ptr addrspace(271) %9, align 4, !dbg !508
  br label %42, !dbg !510

42:                                               ; preds = %41, %35
  switch i16 %4, label %67 [
    i16 1, label %43
    i16 2, label %49
    i16 3, label %55
  ], !dbg !511

43:                                               ; preds = %42
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 68, !dbg !512
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !512
  %46 = and i32 %45, 1, !dbg !515
  %47 = icmp eq i32 %46, 0, !dbg !516
  %48 = select i1 %47, i32 65536, i32 262144
  br label %65

49:                                               ; preds = %42
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 68, !dbg !517
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !517
  %52 = and i32 %51, 1, !dbg !519
  %53 = icmp eq i32 %52, 0, !dbg !520
  %54 = select i1 %53, i32 131072, i32 262144
  br label %65

55:                                               ; preds = %42
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 24, !dbg !521
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !521
  %58 = and i32 %57, 4, !dbg !523
  %59 = icmp eq i32 %58, 0, !dbg !524
  br i1 %59, label %60, label %67, !dbg !525

60:                                               ; preds = %55
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 84, !dbg !526
  store i32 2, ptr addrspace(271) %61, align 4, !dbg !528
  %62 = or disjoint i32 %57, 4, !dbg !529
  store i32 %62, ptr addrspace(271) %56, align 4, !dbg !530
  %63 = load i32, ptr addrspace(271) %9, align 4, !dbg !531
  %64 = and i32 %63, -9, !dbg !532
  br label %65, !dbg !533

65:                                               ; preds = %49, %43, %60
  %66 = phi i32 [ %64, %60 ], [ %54, %49 ], [ %48, %43 ]
  store i32 %66, ptr addrspace(271) %9, align 4, !dbg !534
  br label %67, !dbg !535

67:                                               ; preds = %65, %55, %42
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 72, !dbg !535
  %69 = load float, ptr addrspace(271) %68, align 4, !dbg !535
  %70 = fadd float %5, %69, !dbg !536
  %71 = fmul float %70, 5.000000e-01, !dbg !537
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !538
  store float %71, ptr addrspace(271) %72, align 4, !dbg !539
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 76, !dbg !540
  %74 = load float, ptr addrspace(271) %73, align 4, !dbg !540
  %75 = fadd float %6, %74, !dbg !541
  %76 = fmul float %75, 5.000000e-01, !dbg !542
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !543
  store float %76, ptr addrspace(271) %77, align 4, !dbg !544
  store float %71, ptr addrspace(271) %68, align 4, !dbg !545
  store float %76, ptr addrspace(271) %73, align 4, !dbg !546
  tail call void @BtlAiPad_TrackStill(ptr noundef nonnull %0) #11, !dbg !547
  ret void, !dbg !548
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlAiPad_EndFrame(ptr noundef captures(none) %0) local_unnamed_addr #4 !dbg !549 {
    #dbg_value(ptr %0, !553, !DIExpression(), !555)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !556
  %3 = load i32, ptr %2, align 4, !dbg !556
  %4 = icmp sgt i32 %3, 0, !dbg !558
  br i1 %4, label %5, label %7, !dbg !559

5:                                                ; preds = %1
  %6 = add nsw i32 %3, -1, !dbg !560
  store i32 %6, ptr %2, align 4, !dbg !562
  br label %7, !dbg !563

7:                                                ; preds = %5, %1
    #dbg_value(i32 0, !554, !DIExpression(), !555)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 12
    #dbg_value(i32 0, !554, !DIExpression(), !555)
    #dbg_value(i64 0, !554, !DIExpression(), !555)
  %9 = load i32, ptr %8, align 4, !dbg !564
  %10 = xor i32 %9, 1, !dbg !567
  store i32 %10, ptr %8, align 4, !dbg !568
    #dbg_value(i64 1, !554, !DIExpression(), !555)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !569
  %12 = load i32, ptr %11, align 4, !dbg !564
  %13 = xor i32 %12, 1, !dbg !570
  store i32 %13, ptr %11, align 4, !dbg !571
    #dbg_value(i64 2, !554, !DIExpression(), !555)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !569
  %15 = load i32, ptr %14, align 4, !dbg !564
  %16 = xor i32 %15, 1, !dbg !572
  store i32 %16, ptr %14, align 4, !dbg !573
    #dbg_value(i64 3, !554, !DIExpression(), !555)
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !569
  %18 = load i32, ptr %17, align 4, !dbg !564
  %19 = xor i32 %18, 1, !dbg !574
  store i32 %19, ptr %17, align 4, !dbg !575
    #dbg_value(i64 4, !554, !DIExpression(), !555)
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !569
  %21 = load i32, ptr %20, align 4, !dbg !564
  %22 = xor i32 %21, 1, !dbg !576
  store i32 %22, ptr %20, align 4, !dbg !577
    #dbg_value(i64 5, !554, !DIExpression(), !555)
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !569
  %24 = load i32, ptr %23, align 4, !dbg !564
  %25 = xor i32 %24, 1, !dbg !578
  store i32 %25, ptr %23, align 4, !dbg !579
    #dbg_value(i64 6, !554, !DIExpression(), !555)
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !569
  %27 = load i32, ptr %26, align 4, !dbg !564
  %28 = xor i32 %27, 1, !dbg !580
  store i32 %28, ptr %26, align 4, !dbg !581
    #dbg_value(i64 7, !554, !DIExpression(), !555)
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !569
  %30 = load i32, ptr %29, align 4, !dbg !564
  %31 = xor i32 %30, 1, !dbg !582
  store i32 %31, ptr %29, align 4, !dbg !583
    #dbg_value(i64 8, !554, !DIExpression(), !555)
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !569
  %33 = load i32, ptr %32, align 4, !dbg !564
  %34 = xor i32 %33, 1, !dbg !584
  store i32 %34, ptr %32, align 4, !dbg !585
    #dbg_value(i64 9, !554, !DIExpression(), !555)
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !569
  %36 = load i32, ptr %35, align 4, !dbg !564
  %37 = xor i32 %36, 1, !dbg !586
  store i32 %37, ptr %35, align 4, !dbg !587
    #dbg_value(i64 10, !554, !DIExpression(), !555)
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !569
  %39 = load i32, ptr %38, align 4, !dbg !564
  %40 = xor i32 %39, 1, !dbg !588
  store i32 %40, ptr %38, align 4, !dbg !589
    #dbg_value(i64 11, !554, !DIExpression(), !555)
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !569
  %42 = load i32, ptr %41, align 4, !dbg !564
  %43 = xor i32 %42, 1, !dbg !590
  store i32 %43, ptr %41, align 4, !dbg !591
    #dbg_value(i64 12, !554, !DIExpression(), !555)
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !569
  %45 = load i32, ptr %44, align 4, !dbg !564
  %46 = xor i32 %45, 1, !dbg !592
  store i32 %46, ptr %44, align 4, !dbg !593
    #dbg_value(i64 13, !554, !DIExpression(), !555)
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !569
  %48 = load i32, ptr %47, align 4, !dbg !564
  %49 = xor i32 %48, 1, !dbg !594
  store i32 %49, ptr %47, align 4, !dbg !595
    #dbg_value(i64 14, !554, !DIExpression(), !555)
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !596
  %51 = load i32, ptr %50, align 4, !dbg !597
  %52 = xor i32 %51, 1, !dbg !598
  store i32 %52, ptr %50, align 4, !dbg !599
  ret void, !dbg !600
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiAtk_Reset(i32 noundef %0, ptr noundef captures(none) initializes((0, 16), (20, 28)) %1) local_unnamed_addr #0 !dbg !601 {
    #dbg_value(i32 %0, !606, !DIExpression(), !608)
    #dbg_value(ptr %1, !607, !DIExpression(), !608)
  store i32 0, ptr %1, align 4, !dbg !609
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !610
  store i32 0, ptr %3, align 4, !dbg !611
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !612
  store float 0.000000e+00, ptr %4, align 4, !dbg !613
  %5 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %0) #9, !dbg !614
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !615
  store i32 %5, ptr %6, align 4, !dbg !616
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !617
  %8 = load i32, ptr %7, align 4, !dbg !618
  %9 = and i32 %8, -8, !dbg !619
  store i32 %9, ptr %7, align 4, !dbg !620
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !621
  store i32 15, ptr %10, align 4, !dbg !622
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !623
  store i32 15, ptr %11, align 4, !dbg !624
  ret void, !dbg !625
}

; Function Attrs: noimplicitfloat
declare !dbg !626 dso_local i32 @BtlCharApi_GetUnk974(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlAiAtk_RollCharge(ptr noundef readonly captures(none) %0, i8 noundef %1, i8 noundef %2) local_unnamed_addr #0 !dbg !629 {
    #dbg_value(ptr %0, !633, !DIExpression(), !644)
    #dbg_value(i8 %1, !634, !DIExpression(), !644)
    #dbg_value(i8 %2, !635, !DIExpression(), !644)
  %4 = tail call i32 @Rand_Range(i32 noundef 100) #9, !dbg !645
    #dbg_value(i32 %4, !636, !DIExpression(), !644)
  %5 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !646
  %6 = load i32, ptr %0, align 8, !dbg !647
  %7 = sext i32 %6 to i64, !dbg !648
  %8 = getelementptr inbounds i32, ptr @gPortTarget, i64 %7, !dbg !648
  %9 = load i32, ptr %8, align 4, !dbg !648
  %10 = getelementptr %struct.AiActSide, ptr addrspace(271) %5, i32 %9, !dbg !649
    #dbg_value(ptr addrspace(271) %10, !639, !DIExpression(), !644)
  %11 = getelementptr i8, ptr addrspace(271) %10, i32 620, !dbg !650
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !651
    #dbg_value(i32 %12, !641, !DIExpression(), !644)
    #dbg_value(float 0.000000e+00, !642, !DIExpression(), !644)
  %13 = icmp eq i32 %12, 2, !dbg !652
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !654
  %15 = load i32, ptr %14, align 8, !dbg !654
  %16 = icmp slt i32 %15, 0, !dbg !654
  %17 = udiv i32 %15, 6, !dbg !654
  %18 = select i1 %16, i32 0, i32 %17, !dbg !654
  %19 = zext nneg i32 %18 to i64, !dbg !654
  %20 = getelementptr inbounds nuw i32, ptr @__const.BtlAiAtk_RollCharge.chance, i64 %19, !dbg !654
  %21 = load i32, ptr %20, align 4, !dbg !654
  br i1 %13, label %22, label %25, !dbg !655

22:                                               ; preds = %3
  %23 = add nsw i32 %21, 20, !dbg !656
    #dbg_value(i32 %23, !643, !DIExpression(), !644)
  %24 = icmp slt i32 %4, %23, !dbg !658
  br i1 %24, label %27, label %36, !dbg !660

25:                                               ; preds = %3
    #dbg_value(i32 %21, !643, !DIExpression(), !644)
  %26 = icmp slt i32 %4, %21, !dbg !661
  br i1 %26, label %33, label %36, !dbg !662

27:                                               ; preds = %22
  %28 = tail call i32 @Rand_Range(i32 noundef 100) #9, !dbg !663
  %29 = icmp slt i32 %28, %23, !dbg !668
  br i1 %29, label %30, label %43, !dbg !669

30:                                               ; preds = %27
  %31 = icmp sgt i8 %2, 0, !dbg !670
  %32 = select i1 %31, float 1.000000e+00, float 0.000000e+00
  br label %43

33:                                               ; preds = %25
  %34 = sitofp i8 %1 to float, !dbg !673
  %35 = fmul float %34, 0x3FB9999980000000, !dbg !675
    #dbg_value(float %35, !642, !DIExpression(), !644)
  br label %43

36:                                               ; preds = %25, %22
  %37 = icmp eq i8 %2, 0, !dbg !676
  br i1 %37, label %43, label %38, !dbg !678

38:                                               ; preds = %36
  %39 = sext i8 %2 to i32, !dbg !679
  %40 = tail call i32 @Rand_Range(i32 noundef %39) #9, !dbg !680
  %41 = sitofp i32 %40 to float, !dbg !682
  %42 = fmul float %41, 0x3FB9999980000000, !dbg !683
    #dbg_value(float %42, !642, !DIExpression(), !644)
  br label %43, !dbg !684

43:                                               ; preds = %27, %30, %36, %38, %33
  %44 = phi float [ %32, %30 ], [ 0.000000e+00, %36 ], [ %42, %38 ], [ %35, %33 ], [ 0x3FF1999980000000, %27 ], !dbg !644
    #dbg_value(float %44, !642, !DIExpression(), !644)
  ret float %44, !dbg !685
}

; Function Attrs: noimplicitfloat
declare !dbg !686 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiAtk_SetInput(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !690 {
    #dbg_value(ptr %0, !694, !DIExpression(), !706)
    #dbg_value(i32 %1, !695, !DIExpression(), !706)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 576, !dbg !707
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !708
    #dbg_value(ptr addrspace(271) %4, !696, !DIExpression(), !706)
  %5 = load i32, ptr %0, align 8, !dbg !709
  %6 = tail call i32 @BtlCharApi_GetAction(i32 noundef %5) #9, !dbg !710
    #dbg_value(i32 %6, !698, !DIExpression(), !706)
  %7 = load i32, ptr %0, align 8, !dbg !711
  %8 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %7) #9, !dbg !712
    #dbg_value(i32 %8, !699, !DIExpression(), !706)
    #dbg_value(i32 0, !700, !DIExpression(), !706)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !713
  %10 = load ptr addrspace(271), ptr %9, align 8, !dbg !713
  %11 = load i8, ptr addrspace(271) %10, align 1, !dbg !714
  %12 = and i8 %11, 1, !dbg !715
    #dbg_value(i8 %12, !701, !DIExpression(), !706)
  %13 = add nsw i32 %8, -55, !dbg !716
  %14 = icmp ult i32 %13, 4, !dbg !718
  %15 = and i32 %8, -4
  %16 = icmp eq i32 %15, 60
  %17 = or i1 %14, %16, !dbg !719
  br i1 %17, label %18, label %24, !dbg !719

18:                                               ; preds = %2
  %19 = load i32, ptr %0, align 8, !dbg !720
  %20 = icmp samesign ult i32 %8, 60, !dbg !722
  %21 = add nsw i32 %8, -60, !dbg !723
  %22 = select i1 %20, i32 %13, i32 %21, !dbg !723
  %23 = tail call i32 @BtlCharApi_GetParamByte84(i32 noundef %19, i32 noundef %22) #9, !dbg !724
    #dbg_value(i32 %23, !700, !DIExpression(), !706)
  br label %37, !dbg !725

24:                                               ; preds = %2
  %25 = icmp eq i32 %8, 27, !dbg !726
  br i1 %25, label %26, label %124, !dbg !728

26:                                               ; preds = %24
  %27 = icmp eq i32 %1, 0, !dbg !729
  br i1 %27, label %28, label %37, !dbg !732

28:                                               ; preds = %26
  %29 = icmp eq i32 %6, 31, !dbg !733
  %30 = load i32, ptr %0, align 8, !dbg !736
  br i1 %29, label %31, label %34, !dbg !737

31:                                               ; preds = %28
  %32 = tail call i32 @BtlCharApi_GetParamByte8D(i32 noundef %30) #9, !dbg !738
  %33 = sdiv i32 %32, 2, !dbg !740
    #dbg_value(i32 %33, !700, !DIExpression(), !706)
  br label %39, !dbg !741

34:                                               ; preds = %28
  %35 = tail call i32 @BtlCharApi_GetParamByte8A(i32 noundef %30) #9, !dbg !742
  %36 = sdiv i32 %35, 2, !dbg !744
    #dbg_value(i32 %36, !700, !DIExpression(), !706)
  br label %39

37:                                               ; preds = %26, %18
  %38 = phi i32 [ %23, %18 ], [ 0, %26 ], !dbg !706
    #dbg_value(i32 %38, !700, !DIExpression(), !706)
  switch i32 %1, label %124 [
    i32 0, label %39
    i32 1, label %58
    i32 2, label %58
    i32 3, label %75
    i32 4, label %90
    i32 5, label %93
    i32 6, label %102
    i32 7, label %106
    i32 8, label %115
  ], !dbg !745

39:                                               ; preds = %34, %31, %37
  %40 = phi i32 [ %38, %37 ], [ %36, %34 ], [ %33, %31 ]
  %41 = sext i32 %40 to i64, !dbg !746
  %42 = getelementptr inbounds %struct.AiActRow, ptr @sAiActChargeRows, i64 %41, !dbg !746
  %43 = zext nneg i8 %12 to i64, !dbg !746
  %44 = getelementptr inbounds nuw i8, ptr %42, i64 %43, !dbg !746
  %45 = load i8, ptr %44, align 1, !dbg !746
  %46 = getelementptr inbounds nuw i8, ptr %42, i64 2, !dbg !747
  %47 = load i8, ptr %46, align 1, !dbg !747
  %48 = tail call float @BtlAiAtk_RollCharge(ptr noundef nonnull %0, i8 noundef %45, i8 noundef %47) #11, !dbg !748
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !749
  store float %48, ptr addrspace(271) %49, align 4, !dbg !750
  %50 = fcmp une float %48, 0.000000e+00, !dbg !751
  br i1 %50, label %51, label %54, !dbg !753

51:                                               ; preds = %39
  %52 = load i32, ptr addrspace(271) %4, align 4, !dbg !754
  %53 = or i32 %52, 4, !dbg !756
  store i32 %53, ptr addrspace(271) %4, align 4, !dbg !757
  br label %124, !dbg !758

54:                                               ; preds = %39
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !759
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !761
  %57 = or i32 %56, 4, !dbg !762
  store i32 %57, ptr addrspace(271) %55, align 4, !dbg !763
  br label %124

58:                                               ; preds = %37, %37
  %59 = zext nneg i8 %12 to i64, !dbg !764
  %60 = getelementptr inbounds nuw i8, ptr @sAiActChargeRows, i64 %59, !dbg !764
  %61 = load i8, ptr %60, align 1, !dbg !764
  %62 = tail call float @BtlAiAtk_RollCharge(ptr noundef nonnull %0, i8 noundef %61, i8 noundef 12) #11, !dbg !765
    #dbg_value(float %62, !702, !DIExpression(), !706)
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !766
  store float %62, ptr addrspace(271) %63, align 4, !dbg !767
  %64 = icmp eq i32 %1, 1, !dbg !768
  %65 = select i1 %64, i32 16, i32 32, !dbg !769
  %66 = load i32, ptr addrspace(271) %4, align 4, !dbg !770
  %67 = or i32 %66, %65, !dbg !771
  store i32 %67, ptr addrspace(271) %4, align 4, !dbg !772
  %68 = fcmp oeq float %62, 0.000000e+00, !dbg !773
  br i1 %68, label %69, label %73, !dbg !775

69:                                               ; preds = %58
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !776
  %71 = load i32, ptr addrspace(271) %70, align 4, !dbg !778
  %72 = or i32 %71, 4, !dbg !779
  store i32 %72, ptr addrspace(271) %70, align 4, !dbg !780
  br label %124, !dbg !781

73:                                               ; preds = %58
  %74 = or i32 %67, 4, !dbg !782
  store i32 %74, ptr addrspace(271) %4, align 4, !dbg !784
  br label %124

75:                                               ; preds = %37
  %76 = zext nneg i8 %12 to i64, !dbg !785
  %77 = getelementptr inbounds nuw i8, ptr getelementptr inbounds nuw (i8, ptr @sAiActChargeRows, i64 18), i64 %76, !dbg !785
  %78 = load i8, ptr %77, align 1, !dbg !785
  %79 = tail call float @BtlAiAtk_RollCharge(ptr noundef nonnull %0, i8 noundef %78, i8 noundef 12) #11, !dbg !786
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !787
  %81 = fcmp oeq float %79, 0.000000e+00, !dbg !788
  %82 = select i1 %81, float 0x3FB9999980000000, float %79, !dbg !790
  store float %82, ptr addrspace(271) %80, align 4, !dbg !791
  %83 = load i32, ptr addrspace(271) %4, align 4, !dbg !792
  %84 = or i32 %83, 8, !dbg !793
  store i32 %84, ptr addrspace(271) %4, align 4, !dbg !794
  %85 = tail call i32 @Rand_Range(i32 noundef 4) #9, !dbg !795
    #dbg_value(i32 %85, !703, !DIExpression(), !796)
  %86 = add nsw i32 %85, 4, !dbg !797
  %87 = shl nuw i32 1, %86, !dbg !798
  %88 = load i32, ptr addrspace(271) %4, align 4, !dbg !799
  %89 = or i32 %87, %88, !dbg !800
  store i32 %89, ptr addrspace(271) %4, align 4, !dbg !801
  br label %124, !dbg !802

90:                                               ; preds = %37
  %91 = load i32, ptr addrspace(271) %4, align 4, !dbg !803
  %92 = or i32 %91, 1, !dbg !804
  store i32 %92, ptr addrspace(271) %4, align 4, !dbg !805
  br label %124, !dbg !806

93:                                               ; preds = %37
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !807
  %95 = load i32, ptr addrspace(271) %94, align 4, !dbg !808
  %96 = or i32 %95, 1, !dbg !809
  store i32 %96, ptr addrspace(271) %94, align 4, !dbg !810
  %97 = tail call i32 @Rand_Range(i32 noundef 2) #9, !dbg !811
  %98 = icmp eq i32 %97, 0, !dbg !812
  %99 = select i1 %98, i32 64, i32 128, !dbg !811
  %100 = load i32, ptr addrspace(271) %4, align 4, !dbg !813
  %101 = or i32 %99, %100, !dbg !814
  store i32 %101, ptr addrspace(271) %4, align 4, !dbg !815
  br label %124, !dbg !816

102:                                              ; preds = %37
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !817
  %104 = load i32, ptr addrspace(271) %103, align 4, !dbg !818
  %105 = or i32 %104, 2, !dbg !819
  store i32 %105, ptr addrspace(271) %103, align 4, !dbg !820
  br label %124, !dbg !821

106:                                              ; preds = %37
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !822
  %108 = load i32, ptr addrspace(271) %107, align 4, !dbg !823
  %109 = or i32 %108, 1, !dbg !824
  store i32 %109, ptr addrspace(271) %107, align 4, !dbg !825
  %110 = load i32, ptr addrspace(271) %4, align 4, !dbg !826
  %111 = or i32 %110, 16, !dbg !827
  store i32 %111, ptr addrspace(271) %4, align 4, !dbg !828
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !829
  %113 = load i32, ptr addrspace(271) %112, align 4, !dbg !830
  %114 = or i32 %113, 2, !dbg !831
  store i32 %114, ptr addrspace(271) %112, align 4, !dbg !832
  br label %124, !dbg !833

115:                                              ; preds = %37
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !834
  %117 = load i32, ptr addrspace(271) %116, align 4, !dbg !835
  %118 = or i32 %117, 2, !dbg !836
  store i32 %118, ptr addrspace(271) %116, align 4, !dbg !837
  %119 = tail call i32 @Rand_Range(i32 noundef 2) #9, !dbg !838
  %120 = icmp eq i32 %119, 0, !dbg !839
  %121 = select i1 %120, i32 64, i32 128, !dbg !838
  %122 = load i32, ptr addrspace(271) %4, align 4, !dbg !840
  %123 = or i32 %121, %122, !dbg !841
  store i32 %123, ptr addrspace(271) %4, align 4, !dbg !842
  br label %124, !dbg !843

124:                                              ; preds = %75, %90, %93, %102, %106, %115, %37, %54, %51, %73, %69, %24
  ret void, !dbg !844
}

; Function Attrs: noimplicitfloat
declare !dbg !845 dso_local i32 @BtlCharApi_GetAction(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !846 dso_local i32 @BtlCharApi_GetParamByte84(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !849 dso_local i32 @BtlCharApi_GetParamByte8D(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !850 dso_local i32 @BtlCharApi_GetParamByte8A(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiAtk_PickOption(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !851 {
    #dbg_value(ptr %0, !856, !DIExpression(), !866)
    #dbg_value(ptr %1, !857, !DIExpression(), !866)
    #dbg_value(ptr %2, !858, !DIExpression(), !866)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 576, !dbg !867
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !868
    #dbg_value(ptr addrspace(271) %5, !859, !DIExpression(), !866)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !869
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !870
    #dbg_value(ptr addrspace(271) %7, !860, !DIExpression(), !866)
  %8 = load i32, ptr %0, align 8, !dbg !871
  %9 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %8) #9, !dbg !872
    #dbg_value(i32 %9, !862, !DIExpression(), !866)
  %10 = icmp slt i32 %9, 60, !dbg !873
  %11 = select i1 %10, i32 -55, i32 -60, !dbg !874
  %12 = add nsw i32 %11, %9, !dbg !874
    #dbg_value(i32 %12, !863, !DIExpression(), !866)
  %13 = tail call i32 @Rand_Range(i32 noundef 100) #9, !dbg !875
  %14 = add i32 %13, 1, !dbg !876
    #dbg_value(i32 %14, !864, !DIExpression(), !866)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 36, !dbg !877
  store i32 -1, ptr addrspace(271) %15, align 4, !dbg !878
  %16 = mul nsw i32 %12, 12, !dbg !879
  %17 = sext i32 %16 to i64, !dbg !880
  %18 = getelementptr inbounds i8, ptr %1, i64 %17, !dbg !881
    #dbg_value(ptr %18, !857, !DIExpression(), !866)
  %19 = getelementptr inbounds i8, ptr %2, i64 %17, !dbg !882
    #dbg_value(ptr %19, !858, !DIExpression(), !866)
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !883
  %21 = load i32, ptr %20, align 8, !dbg !883
  %22 = load i8, ptr %18, align 1, !dbg !884
  %23 = sext i8 %22 to i32, !dbg !884
  %24 = load i8, ptr %19, align 1, !dbg !885
  %25 = sext i8 %24 to i32, !dbg !885
  %26 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %21, i32 noundef %23, i32 noundef %25) #9, !dbg !886
    #dbg_value(i32 %26, !865, !DIExpression(), !866)
  %27 = icmp slt i32 %26, %14, !dbg !887
  br i1 %27, label %29, label %28, !dbg !889

28:                                               ; preds = %3
  tail call void @BtlAiAtk_SetInput(ptr noundef nonnull %0, i32 noundef 0) #11, !dbg !890
  store i32 0, ptr addrspace(271) %15, align 4, !dbg !892
  br label %157, !dbg !893

29:                                               ; preds = %3
  %30 = load i32, ptr %20, align 8, !dbg !894
  %31 = getelementptr inbounds nuw i8, ptr %18, i64 1, !dbg !895
  %32 = load i8, ptr %31, align 1, !dbg !895
  %33 = sext i8 %32 to i32, !dbg !895
  %34 = getelementptr inbounds nuw i8, ptr %19, i64 1, !dbg !896
  %35 = load i8, ptr %34, align 1, !dbg !896
  %36 = sext i8 %35 to i32, !dbg !896
  %37 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %30, i32 noundef %33, i32 noundef %36) #9, !dbg !897
  %38 = add nsw i32 %37, %26, !dbg !898
    #dbg_value(i32 %38, !865, !DIExpression(), !866)
  %39 = icmp slt i32 %38, %14, !dbg !899
  br i1 %39, label %41, label %40, !dbg !901

40:                                               ; preds = %29
  tail call void @BtlAiAtk_SetInput(ptr noundef nonnull %0, i32 noundef 1) #11, !dbg !902
  store i32 1, ptr addrspace(271) %15, align 4, !dbg !904
  br label %157, !dbg !905

41:                                               ; preds = %29
  %42 = load i32, ptr %20, align 8, !dbg !906
  %43 = getelementptr inbounds nuw i8, ptr %18, i64 2, !dbg !907
  %44 = load i8, ptr %43, align 1, !dbg !907
  %45 = sext i8 %44 to i32, !dbg !907
  %46 = getelementptr inbounds nuw i8, ptr %19, i64 2, !dbg !908
  %47 = load i8, ptr %46, align 1, !dbg !908
  %48 = sext i8 %47 to i32, !dbg !908
  %49 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %42, i32 noundef %45, i32 noundef %48) #9, !dbg !909
  %50 = add nsw i32 %49, %38, !dbg !910
    #dbg_value(i32 %50, !865, !DIExpression(), !866)
  %51 = icmp slt i32 %50, %14, !dbg !911
  br i1 %51, label %53, label %52, !dbg !913

52:                                               ; preds = %41
  tail call void @BtlAiAtk_SetInput(ptr noundef nonnull %0, i32 noundef 2) #11, !dbg !914
  store i32 2, ptr addrspace(271) %15, align 4, !dbg !916
  br label %157, !dbg !917

53:                                               ; preds = %41
  %54 = load i32, ptr %20, align 8, !dbg !918
  %55 = getelementptr inbounds nuw i8, ptr %18, i64 3, !dbg !919
  %56 = load i8, ptr %55, align 1, !dbg !919
  %57 = sext i8 %56 to i32, !dbg !919
  %58 = getelementptr inbounds nuw i8, ptr %19, i64 3, !dbg !920
  %59 = load i8, ptr %58, align 1, !dbg !920
  %60 = sext i8 %59 to i32, !dbg !920
  %61 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %54, i32 noundef %57, i32 noundef %60) #9, !dbg !921
  %62 = add nsw i32 %61, %50, !dbg !922
    #dbg_value(i32 %62, !865, !DIExpression(), !866)
  %63 = icmp slt i32 %62, %14, !dbg !923
  br i1 %63, label %65, label %64, !dbg !925

64:                                               ; preds = %53
  store i32 3, ptr addrspace(271) %15, align 4, !dbg !926
  br label %157, !dbg !928

65:                                               ; preds = %53
  %66 = load i32, ptr %20, align 8, !dbg !929
  %67 = getelementptr inbounds nuw i8, ptr %18, i64 4, !dbg !930
  %68 = load i8, ptr %67, align 1, !dbg !930
  %69 = sext i8 %68 to i32, !dbg !930
  %70 = getelementptr inbounds nuw i8, ptr %19, i64 4, !dbg !931
  %71 = load i8, ptr %70, align 1, !dbg !931
  %72 = sext i8 %71 to i32, !dbg !931
  %73 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %66, i32 noundef %69, i32 noundef %72) #9, !dbg !932
  %74 = add nsw i32 %73, %62, !dbg !933
    #dbg_value(i32 %74, !865, !DIExpression(), !866)
  %75 = icmp slt i32 %74, %14, !dbg !934
  br i1 %75, label %77, label %76, !dbg !936

76:                                               ; preds = %65
  tail call void @BtlAiAtk_SetInput(ptr noundef nonnull %0, i32 noundef 3) #11, !dbg !937
  store i32 4, ptr addrspace(271) %15, align 4, !dbg !939
  br label %157, !dbg !940

77:                                               ; preds = %65
  %78 = load i32, ptr %20, align 8, !dbg !941
  %79 = getelementptr inbounds nuw i8, ptr %18, i64 5, !dbg !942
  %80 = load i8, ptr %79, align 1, !dbg !942
  %81 = sext i8 %80 to i32, !dbg !942
  %82 = getelementptr inbounds nuw i8, ptr %19, i64 5, !dbg !943
  %83 = load i8, ptr %82, align 1, !dbg !943
  %84 = sext i8 %83 to i32, !dbg !943
  %85 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %78, i32 noundef %81, i32 noundef %84) #9, !dbg !944
  %86 = add nsw i32 %85, %74, !dbg !945
    #dbg_value(i32 %86, !865, !DIExpression(), !866)
  %87 = icmp slt i32 %86, %14, !dbg !946
  br i1 %87, label %89, label %88, !dbg !948

88:                                               ; preds = %77
  store i32 5, ptr addrspace(271) %15, align 4, !dbg !949
  br label %157, !dbg !951

89:                                               ; preds = %77
  %90 = load i32, ptr %20, align 8, !dbg !952
  %91 = getelementptr inbounds nuw i8, ptr %18, i64 6, !dbg !953
  %92 = load i8, ptr %91, align 1, !dbg !953
  %93 = sext i8 %92 to i32, !dbg !953
  %94 = getelementptr inbounds nuw i8, ptr %19, i64 6, !dbg !954
  %95 = load i8, ptr %94, align 1, !dbg !954
  %96 = sext i8 %95 to i32, !dbg !954
  %97 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %90, i32 noundef %93, i32 noundef %96) #9, !dbg !955
  %98 = add nsw i32 %97, %86, !dbg !956
    #dbg_value(i32 %98, !865, !DIExpression(), !866)
  %99 = icmp slt i32 %98, %14, !dbg !957
  br i1 %99, label %101, label %100, !dbg !959

100:                                              ; preds = %89
  tail call void @BtlAiAtk_SetInput(ptr noundef nonnull %0, i32 noundef 5) #11, !dbg !960
  store i32 6, ptr addrspace(271) %15, align 4, !dbg !962
  br label %157, !dbg !963

101:                                              ; preds = %89
  %102 = load i32, ptr %20, align 8, !dbg !964
  %103 = getelementptr inbounds nuw i8, ptr %18, i64 7, !dbg !965
  %104 = load i8, ptr %103, align 1, !dbg !965
  %105 = sext i8 %104 to i32, !dbg !965
  %106 = getelementptr inbounds nuw i8, ptr %19, i64 7, !dbg !966
  %107 = load i8, ptr %106, align 1, !dbg !966
  %108 = sext i8 %107 to i32, !dbg !966
  %109 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %102, i32 noundef %105, i32 noundef %108) #9, !dbg !967
  %110 = add nsw i32 %109, %98, !dbg !968
    #dbg_value(i32 %110, !865, !DIExpression(), !866)
  %111 = icmp slt i32 %110, %14, !dbg !969
  br i1 %111, label %117, label %112, !dbg !971

112:                                              ; preds = %101
  %113 = load i64, ptr addrspace(271) %7, align 8, !dbg !972
  %114 = and i64 %113, 2305843009213693952, !dbg !975
  %115 = icmp eq i64 %114, 0, !dbg !976
  %116 = select i1 %115, i32 6, i32 3
  tail call void @BtlAiAtk_SetInput(ptr noundef nonnull %0, i32 noundef %116) #11, !dbg !977
  store i32 7, ptr addrspace(271) %15, align 4, !dbg !978
  br label %157, !dbg !979

117:                                              ; preds = %101
  %118 = load i32, ptr %20, align 8, !dbg !980
  %119 = getelementptr inbounds nuw i8, ptr %18, i64 8, !dbg !981
  %120 = load i8, ptr %119, align 1, !dbg !981
  %121 = sext i8 %120 to i32, !dbg !981
  %122 = getelementptr inbounds nuw i8, ptr %19, i64 8, !dbg !982
  %123 = load i8, ptr %122, align 1, !dbg !982
  %124 = sext i8 %123 to i32, !dbg !982
  %125 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %118, i32 noundef %121, i32 noundef %124) #9, !dbg !983
  %126 = add nsw i32 %125, %110, !dbg !984
    #dbg_value(i32 %126, !865, !DIExpression(), !866)
  %127 = icmp slt i32 %126, %14, !dbg !985
  br i1 %127, label %129, label %128, !dbg !987

128:                                              ; preds = %117
  tail call void @BtlAiAtk_SetInput(ptr noundef nonnull %0, i32 noundef 7) #11, !dbg !988
  store i32 8, ptr addrspace(271) %15, align 4, !dbg !990
  br label %157, !dbg !991

129:                                              ; preds = %117
  %130 = load i32, ptr %20, align 8, !dbg !992
  %131 = getelementptr inbounds nuw i8, ptr %18, i64 9, !dbg !993
  %132 = load i8, ptr %131, align 1, !dbg !993
  %133 = sext i8 %132 to i32, !dbg !993
  %134 = getelementptr inbounds nuw i8, ptr %19, i64 9, !dbg !994
  %135 = load i8, ptr %134, align 1, !dbg !994
  %136 = sext i8 %135 to i32, !dbg !994
  %137 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %130, i32 noundef %133, i32 noundef %136) #9, !dbg !995
  %138 = add nsw i32 %137, %126, !dbg !996
    #dbg_value(i32 %138, !865, !DIExpression(), !866)
  %139 = icmp slt i32 %138, %14, !dbg !997
  br i1 %139, label %141, label %140, !dbg !999

140:                                              ; preds = %129
  tail call void @BtlAiAtk_SetInput(ptr noundef nonnull %0, i32 noundef 8) #11, !dbg !1000
  store i32 9, ptr addrspace(271) %15, align 4, !dbg !1002
  br label %157, !dbg !1003

141:                                              ; preds = %129
  %142 = load i32, ptr %20, align 8, !dbg !1004
  %143 = getelementptr inbounds nuw i8, ptr %18, i64 10, !dbg !1005
  %144 = load i8, ptr %143, align 1, !dbg !1005
  %145 = sext i8 %144 to i32, !dbg !1005
  %146 = getelementptr inbounds nuw i8, ptr %19, i64 10, !dbg !1006
  %147 = load i8, ptr %146, align 1, !dbg !1006
  %148 = sext i8 %147 to i32, !dbg !1006
  %149 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %142, i32 noundef %145, i32 noundef %148) #9, !dbg !1007
  %150 = add nsw i32 %149, %138, !dbg !1008
    #dbg_value(i32 %150, !865, !DIExpression(), !866)
  %151 = icmp slt i32 %150, %14, !dbg !1009
  br i1 %151, label %156, label %152, !dbg !1011

152:                                              ; preds = %141
  store i32 10, ptr addrspace(271) %15, align 4, !dbg !1012
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !1014
  %154 = load i32, ptr addrspace(271) %153, align 4, !dbg !1015
  %155 = or i32 %154, 2, !dbg !1016
  store i32 %155, ptr addrspace(271) %153, align 4, !dbg !1017
  br label %157, !dbg !1018

156:                                              ; preds = %141
  store i32 11, ptr addrspace(271) %15, align 4, !dbg !1019
  br label %157, !dbg !1020

157:                                              ; preds = %156, %152, %140, %128, %112, %100, %88, %76, %64, %52, %40, %28
  %158 = phi i32 [ 1, %28 ], [ 1, %40 ], [ 1, %52 ], [ 1, %64 ], [ 1, %76 ], [ 1, %88 ], [ 1, %100 ], [ 1, %112 ], [ 1, %128 ], [ 1, %140 ], [ 1, %152 ], [ 0, %156 ], !dbg !866
  ret i32 %158, !dbg !1021
}

; Function Attrs: noimplicitfloat
declare !dbg !1022 dso_local i32 @BtlAi_ScaleByLevel(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiAtk_PickLastStep(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !1025 {
    #dbg_value(ptr %0, !1027, !DIExpression(), !1035)
    #dbg_value(ptr %1, !1028, !DIExpression(), !1035)
    #dbg_value(ptr %2, !1029, !DIExpression(), !1035)
    #dbg_value(ptr addrspace(271) poison, !1030, !DIExpression(), !1035)
    #dbg_value(ptr addrspace(271) poison, !1031, !DIExpression(), !1035)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 576, !dbg !1036
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1037
    #dbg_value(ptr addrspace(271) %5, !1032, !DIExpression(), !1035)
  %6 = tail call i32 @Rand_Range(i32 noundef 100) #9, !dbg !1038
  %7 = add i32 %6, 1, !dbg !1039
    #dbg_value(i32 %7, !1033, !DIExpression(), !1035)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1040
  %9 = load i32, ptr %8, align 8, !dbg !1040
  %10 = load i8, ptr %1, align 1, !dbg !1041
  %11 = sext i8 %10 to i32, !dbg !1041
  %12 = load i8, ptr %2, align 1, !dbg !1042
  %13 = sext i8 %12 to i32, !dbg !1042
  %14 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %9, i32 noundef %11, i32 noundef %13) #9, !dbg !1043
    #dbg_value(i32 %14, !1034, !DIExpression(), !1035)
  %15 = icmp slt i32 %14, %7, !dbg !1044
  br i1 %15, label %24, label %16, !dbg !1046

16:                                               ; preds = %3
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1047
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !1048
    #dbg_value(ptr addrspace(271) %18, !1031, !DIExpression(), !1035)
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !1049
  %20 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !1050
    #dbg_value(ptr addrspace(271) %20, !1030, !DIExpression(), !1035)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 8, !dbg !1051
  store i32 0, ptr addrspace(271) %21, align 4, !dbg !1053
  store i32 33, ptr addrspace(271) %20, align 4, !dbg !1054
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !1055
  store i8 0, ptr addrspace(271) %22, align 4, !dbg !1056
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !1057
  store i32 1, ptr addrspace(271) %23, align 4, !dbg !1058
  br label %39, !dbg !1059

24:                                               ; preds = %3
  %25 = load i32, ptr %8, align 8, !dbg !1060
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 1, !dbg !1061
  %27 = load i8, ptr %26, align 1, !dbg !1061
  %28 = sext i8 %27 to i32, !dbg !1061
  %29 = getelementptr inbounds nuw i8, ptr %2, i64 1, !dbg !1062
  %30 = load i8, ptr %29, align 1, !dbg !1062
  %31 = sext i8 %30 to i32, !dbg !1062
  %32 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %25, i32 noundef %28, i32 noundef %31) #9, !dbg !1063
  %33 = add nsw i32 %32, %14, !dbg !1064
    #dbg_value(i32 %33, !1034, !DIExpression(), !1035)
  %34 = icmp slt i32 %33, %7, !dbg !1065
  br i1 %34, label %39, label %35, !dbg !1067

35:                                               ; preds = %24
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !1068
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !1070
  %38 = or i32 %37, 2, !dbg !1071
  store i32 %38, ptr addrspace(271) %36, align 4, !dbg !1072
  br label %39, !dbg !1073

39:                                               ; preds = %24, %35, %16
  %40 = phi i32 [ 1, %16 ], [ 1, %35 ], [ 0, %24 ], !dbg !1035
  ret i32 %40, !dbg !1074
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiCombo_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !1075 {
    #dbg_value(ptr %0, !1077, !DIExpression(), !1098)
    #dbg_value(ptr addrspace(271) poison, !1078, !DIExpression(), !1098)
  %2 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !1099
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 8, !dbg !1100
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 164, !dbg !1101
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1102
    #dbg_value(ptr addrspace(271) %5, !1079, !DIExpression(), !1098)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 904, !dbg !1103
  %7 = load i32, ptr %0, align 8, !dbg !1104
  %8 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %7) #9, !dbg !1105
  %9 = getelementptr inbounds i8, ptr addrspace(271) %6, i32 %8, !dbg !1106
  %10 = load i8, ptr addrspace(271) %9, align 1, !dbg !1107
  %11 = sext i8 %10 to i32, !dbg !1108
    #dbg_value(i32 %11, !1097, !DIExpression(), !1098)
  tail call void @BtlAiPad_Set(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 8, i32 noundef 0, i16 noundef 0, float noundef 0.000000e+00, float noundef 0.000000e+00) #11, !dbg !1109
  %12 = add nsw i32 %11, -13, !dbg !1110
  %13 = icmp ult i32 %12, 2, !dbg !1112
  br i1 %13, label %14, label %18, !dbg !1113

14:                                               ; preds = %1
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1114
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !1115
    #dbg_value(ptr addrspace(271) %16, !1078, !DIExpression(), !1098)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 8, !dbg !1116
  store i32 1, ptr addrspace(271) %17, align 4, !dbg !1118
  tail call void @BtlAiCombo_Start(ptr noundef nonnull %0) #11, !dbg !1119
  br label %18, !dbg !1120

18:                                               ; preds = %14, %1
  ret void, !dbg !1121
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiCombo_Start(ptr noundef %0) local_unnamed_addr #0 !dbg !1122 {
    #dbg_value(ptr %0, !1124, !DIExpression(), !1134)
  %2 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !1135
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 8, !dbg !1136
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 164, !dbg !1137
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1138
    #dbg_value(ptr addrspace(271) %5, !1125, !DIExpression(), !1134)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 576, !dbg !1139
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1140
    #dbg_value(ptr addrspace(271) %7, !1129, !DIExpression(), !1134)
    #dbg_value(i32 0, !1130, !DIExpression(), !1134)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1141
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !1142
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !1143
    #dbg_value(ptr addrspace(271) %10, !1131, !DIExpression(), !1134)
  %11 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !1144
    #dbg_value(ptr addrspace(271) %11, !1132, !DIExpression(), !1134)
  %12 = load i32, ptr %0, align 8, !dbg !1145
  %13 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %12) #9, !dbg !1146
    #dbg_value(i32 %13, !1126, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1134)
  %14 = load i32, ptr %0, align 8, !dbg !1147
  %15 = sext i32 %14 to i64, !dbg !1148
  %16 = getelementptr inbounds i32, ptr @gPortTarget, i64 %15, !dbg !1148
  %17 = load i32, ptr %16, align 4, !dbg !1148
  %18 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %17) #9, !dbg !1149
    #dbg_value(i32 %18, !1126, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1134)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 904, !dbg !1150
  %20 = getelementptr inbounds i8, ptr addrspace(271) %19, i32 %13, !dbg !1151
  %21 = load i8, ptr addrspace(271) %20, align 1, !dbg !1152
    #dbg_value(i8 %21, !1127, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !1134)
  %22 = getelementptr inbounds i8, ptr addrspace(271) %19, i32 %18, !dbg !1153
  %23 = load i8, ptr addrspace(271) %22, align 1, !dbg !1154
    #dbg_value(i8 %23, !1127, !DIExpression(DW_OP_LLVM_fragment, 8, 8), !1134)
  %24 = icmp slt i32 %13, 60, !dbg !1155
  %25 = select i1 %24, i32 -55, i32 -60, !dbg !1156
  %26 = add nsw i32 %25, %13, !dbg !1156
    #dbg_value(i32 %26, !1133, !DIExpression(), !1134)
  %27 = load i32, ptr %0, align 8, !dbg !1157
    #dbg_value(i32 %27, !606, !DIExpression(), !1158)
    #dbg_value(ptr %6, !607, !DIExpression(), !1158)
  store i32 0, ptr %6, align 8, !dbg !1160
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 580, !dbg !1161
  store i32 0, ptr %28, align 4, !dbg !1162
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 584, !dbg !1163
  store float 0.000000e+00, ptr %29, align 8, !dbg !1164
  %30 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %27) #9, !dbg !1165
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 588, !dbg !1166
  store i32 %30, ptr %31, align 4, !dbg !1167
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 592, !dbg !1168
  %33 = load i32, ptr %32, align 8, !dbg !1169
  %34 = and i32 %33, -8, !dbg !1170
  store i32 %34, ptr %32, align 8, !dbg !1171
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 596, !dbg !1172
  store i32 15, ptr %35, align 4, !dbg !1173
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 600, !dbg !1174
  store i32 15, ptr %36, align 8, !dbg !1175
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 28, !dbg !1176
  store i32 0, ptr addrspace(271) %37, align 4, !dbg !1177
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 32, !dbg !1178
  store i32 %26, ptr addrspace(271) %38, align 8, !dbg !1179
  %39 = add i8 %21, -13, !dbg !1180
  %40 = icmp ult i8 %39, 2, !dbg !1180
  br i1 %40, label %44, label %41, !dbg !1182

41:                                               ; preds = %1
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !1183
    #dbg_value(ptr %0, !1185, !DIExpression(), !1189)
    #dbg_value(ptr addrspace(271) %11, !1188, !DIExpression(), !1189)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !1191
  store i32 0, ptr addrspace(271) %43, align 4, !dbg !1192
  store i32 0, ptr addrspace(271) %42, align 4, !dbg !1193
  br label %145, !dbg !1194

44:                                               ; preds = %1
  %45 = icmp eq i32 %26, 4, !dbg !1195
  br i1 %45, label %46, label %87, !dbg !1197

46:                                               ; preds = %44
  %47 = icmp eq i8 %21, 13, !dbg !1198
  br i1 %47, label %48, label %84, !dbg !1201

48:                                               ; preds = %46
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1202
  %50 = load ptr addrspace(271), ptr %49, align 8, !dbg !1202
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 68, !dbg !1204
  %52 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !1205
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 316, !dbg !1206
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !1207
    #dbg_value(ptr %0, !1027, !DIExpression(), !1208)
    #dbg_value(ptr %52, !1028, !DIExpression(), !1208)
    #dbg_value(ptr %54, !1029, !DIExpression(), !1208)
    #dbg_value(ptr addrspace(271) poison, !1030, !DIExpression(), !1208)
    #dbg_value(ptr addrspace(271) poison, !1031, !DIExpression(), !1208)
    #dbg_value(ptr addrspace(271) %7, !1032, !DIExpression(), !1208)
  %55 = tail call i32 @Rand_Range(i32 noundef 100) #9, !dbg !1210
  %56 = add i32 %55, 1, !dbg !1211
    #dbg_value(i32 %56, !1033, !DIExpression(), !1208)
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1212
  %58 = load i32, ptr %57, align 8, !dbg !1212
  %59 = load i8, ptr %52, align 1, !dbg !1213
  %60 = sext i8 %59 to i32, !dbg !1213
  %61 = load i8, ptr %54, align 1, !dbg !1214
  %62 = sext i8 %61 to i32, !dbg !1214
  %63 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %58, i32 noundef %60, i32 noundef %62) #9, !dbg !1215
    #dbg_value(i32 %63, !1034, !DIExpression(), !1208)
  %64 = icmp slt i32 %63, %56, !dbg !1216
  br i1 %64, label %69, label %65, !dbg !1217

65:                                               ; preds = %48
    #dbg_value(ptr addrspace(271) %11, !1031, !DIExpression(), !1208)
    #dbg_value(ptr addrspace(271) %10, !1030, !DIExpression(), !1208)
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !1218
  store i32 0, ptr addrspace(271) %66, align 4, !dbg !1219
  store i32 33, ptr addrspace(271) %10, align 4, !dbg !1220
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !1221
  store i8 0, ptr addrspace(271) %67, align 4, !dbg !1222
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !1223
  store i32 1, ptr addrspace(271) %68, align 4, !dbg !1224
  br label %84, !dbg !1225

69:                                               ; preds = %48
  %70 = load i32, ptr %57, align 8, !dbg !1226
  %71 = getelementptr inbounds nuw i8, ptr %52, i64 1, !dbg !1227
  %72 = load i8, ptr %71, align 1, !dbg !1227
  %73 = sext i8 %72 to i32, !dbg !1227
  %74 = getelementptr inbounds nuw i8, ptr %54, i64 1, !dbg !1228
  %75 = load i8, ptr %74, align 1, !dbg !1228
  %76 = sext i8 %75 to i32, !dbg !1228
  %77 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %70, i32 noundef %73, i32 noundef %76) #9, !dbg !1229
  %78 = add nsw i32 %77, %63, !dbg !1230
    #dbg_value(i32 %78, !1034, !DIExpression(), !1208)
  %79 = icmp slt i32 %78, %56, !dbg !1231
  br i1 %79, label %84, label %80, !dbg !1232

80:                                               ; preds = %69
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !1233
  %82 = load i32, ptr addrspace(271) %81, align 4, !dbg !1234
  %83 = or i32 %82, 2, !dbg !1235
  store i32 %83, ptr addrspace(271) %81, align 4, !dbg !1236
  br label %84, !dbg !1237

84:                                               ; preds = %80, %69, %65, %46
  %85 = load i32, ptr addrspace(271) %10, align 4, !dbg !1238
  %86 = icmp eq i32 %85, 33, !dbg !1240
  br i1 %86, label %145, label %122, !dbg !1241

87:                                               ; preds = %44
  %88 = icmp eq i8 %23, 26, !dbg !1242
  br i1 %88, label %89, label %94, !dbg !1245

89:                                               ; preds = %87
  store i32 2, ptr addrspace(271) %37, align 4, !dbg !1246
  %90 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1248
  %91 = load ptr addrspace(271), ptr %90, align 8, !dbg !1248
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 136, !dbg !1249
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 384, !dbg !1250
    #dbg_value(i32 %116, !1130, !DIExpression(), !1134)
  br label %111, !dbg !1251

94:                                               ; preds = %87
  %95 = add i8 %23, -13, !dbg !1252
  %96 = icmp ult i8 %95, 2, !dbg !1254
  %97 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1255
  br i1 %96, label %98, label %102, !dbg !1256

98:                                               ; preds = %94
  store i32 1, ptr addrspace(271) %37, align 4, !dbg !1257
  %99 = load ptr addrspace(271), ptr %97, align 8, !dbg !1259
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 184, !dbg !1260
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 432, !dbg !1261
    #dbg_value(i32 %116, !1130, !DIExpression(), !1134)
  br label %111, !dbg !1262

102:                                              ; preds = %94
  %103 = icmp eq i8 %21, 13, !dbg !1263
  %104 = load ptr addrspace(271), ptr %97, align 8, !dbg !1265
    #dbg_value(i32 %116, !1130, !DIExpression(), !1134)
    #dbg_value(i32 %116, !1130, !DIExpression(), !1134)
  br i1 %103, label %105, label %108, !dbg !1263

105:                                              ; preds = %102
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 20, !dbg !1266
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 268, !dbg !1268
  br label %111, !dbg !1269

108:                                              ; preds = %102
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 80, !dbg !1270
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 328, !dbg !1273
  br label %111, !dbg !1274

111:                                              ; preds = %98, %108, %105, %89
  %112 = phi ptr addrspace(271) [ %101, %98 ], [ %110, %108 ], [ %107, %105 ], [ %93, %89 ]
  %113 = phi ptr addrspace(271) [ %100, %98 ], [ %109, %108 ], [ %106, %105 ], [ %92, %89 ]
  %114 = addrspacecast ptr addrspace(271) %113 to ptr, !dbg !1275
  %115 = addrspacecast ptr addrspace(271) %112 to ptr, !dbg !1275
  %116 = tail call i32 @BtlAiAtk_PickOption(ptr noundef nonnull %0, ptr noundef %114, ptr noundef %115) #11, !dbg !1275
    #dbg_value(i32 %116, !1130, !DIExpression(), !1134)
  %117 = icmp eq i32 %116, 0, !dbg !1276
  br i1 %117, label %118, label %122, !dbg !1278

118:                                              ; preds = %111
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !1279
  %120 = load i32, ptr addrspace(271) %119, align 4, !dbg !1281
  %121 = or i32 %120, 8, !dbg !1282
  store i32 %121, ptr addrspace(271) %119, align 4, !dbg !1283
  br label %122, !dbg !1284

122:                                              ; preds = %111, %118, %84
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !1285
  store i32 2, ptr addrspace(271) %123, align 4, !dbg !1286
  %124 = getelementptr inbounds nuw i8, ptr %0, i64 616, !dbg !1287
    #dbg_value(ptr %124, !210, !DIExpression(), !1288)
    #dbg_value(i32 0, !211, !DIExpression(), !1288)
  %125 = getelementptr inbounds nuw i8, ptr %0, i64 628
    #dbg_value(i64 15, !212, !DIExpression(), !1288)
  %126 = getelementptr inbounds nuw i8, ptr %0, i64 688, !dbg !1290
    #dbg_value(i64 13, !212, !DIExpression(), !1288)
  %127 = getelementptr inbounds nuw i8, ptr %0, i64 680, !dbg !1290
  store i32 0, ptr %127, align 4, !dbg !1291
    #dbg_value(i64 12, !212, !DIExpression(), !1288)
  %128 = getelementptr inbounds nuw i8, ptr %0, i64 676, !dbg !1290
  store i32 0, ptr %128, align 4, !dbg !1292
    #dbg_value(i64 11, !212, !DIExpression(), !1288)
  %129 = getelementptr inbounds nuw i8, ptr %0, i64 672, !dbg !1290
  store i32 0, ptr %129, align 4, !dbg !1293
    #dbg_value(i64 10, !212, !DIExpression(), !1288)
  %130 = getelementptr inbounds nuw i8, ptr %0, i64 668, !dbg !1290
  store i32 0, ptr %130, align 4, !dbg !1294
    #dbg_value(i64 9, !212, !DIExpression(), !1288)
  %131 = getelementptr inbounds nuw i8, ptr %0, i64 664, !dbg !1290
  store i32 0, ptr %131, align 4, !dbg !1295
    #dbg_value(i64 8, !212, !DIExpression(), !1288)
  %132 = getelementptr inbounds nuw i8, ptr %0, i64 660, !dbg !1290
  store i32 0, ptr %132, align 4, !dbg !1296
    #dbg_value(i64 7, !212, !DIExpression(), !1288)
  %133 = getelementptr inbounds nuw i8, ptr %0, i64 656, !dbg !1290
  store i32 0, ptr %133, align 4, !dbg !1297
    #dbg_value(i64 6, !212, !DIExpression(), !1288)
  %134 = getelementptr inbounds nuw i8, ptr %0, i64 652, !dbg !1290
  store i32 0, ptr %134, align 4, !dbg !1298
    #dbg_value(i64 5, !212, !DIExpression(), !1288)
  %135 = getelementptr inbounds nuw i8, ptr %0, i64 648, !dbg !1290
  store i32 0, ptr %135, align 4, !dbg !1299
    #dbg_value(i64 4, !212, !DIExpression(), !1288)
  %136 = getelementptr inbounds nuw i8, ptr %0, i64 644, !dbg !1290
  store i32 0, ptr %136, align 4, !dbg !1300
    #dbg_value(i64 3, !212, !DIExpression(), !1288)
  %137 = getelementptr inbounds nuw i8, ptr %0, i64 640, !dbg !1290
  store i32 0, ptr %137, align 4, !dbg !1301
    #dbg_value(i64 2, !212, !DIExpression(), !1288)
  %138 = getelementptr inbounds nuw i8, ptr %0, i64 636, !dbg !1290
  store i32 0, ptr %138, align 4, !dbg !1302
    #dbg_value(i64 1, !212, !DIExpression(), !1288)
  %139 = getelementptr inbounds nuw i8, ptr %0, i64 632, !dbg !1290
  store i32 0, ptr %139, align 4, !dbg !1303
    #dbg_value(i64 0, !212, !DIExpression(), !1288)
  store i32 0, ptr %125, align 4, !dbg !1304
    #dbg_value(i64 -1, !212, !DIExpression(), !1288)
  %140 = getelementptr inbounds nuw i8, ptr %0, i64 684, !dbg !1305
  store i32 0, ptr %140, align 4, !dbg !1306
  %141 = getelementptr inbounds nuw i8, ptr %0, i64 700, !dbg !1307
  store i32 0, ptr %141, align 4, !dbg !1308
  store i32 0, ptr %124, align 4, !dbg !1309
  %142 = getelementptr inbounds nuw i8, ptr %0, i64 620, !dbg !1310
  store float 0.000000e+00, ptr %142, align 4, !dbg !1311
  %143 = getelementptr inbounds nuw i8, ptr %0, i64 624, !dbg !1312
  store float 0.000000e+00, ptr %143, align 4, !dbg !1313
  store float 0.000000e+00, ptr %126, align 4, !dbg !1314
  %144 = getelementptr inbounds nuw i8, ptr %0, i64 692, !dbg !1315
  store float 0.000000e+00, ptr %144, align 4, !dbg !1316
  br label %145, !dbg !1317

145:                                              ; preds = %84, %122, %41
  ret void, !dbg !1318
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @BtlAiAtk_End(ptr noundef writeonly captures(none) %0) local_unnamed_addr #3 !dbg !1186 {
    #dbg_value(ptr %0, !1185, !DIExpression(), !1319)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1320
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1321
    #dbg_value(ptr addrspace(271) %3, !1188, !DIExpression(), !1319)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1322
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !1323
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !1324
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !1325
  ret void, !dbg !1326
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiAtk_Run(ptr noundef %0) local_unnamed_addr #0 !dbg !1327 {
    #dbg_value(ptr %0, !1329, !DIExpression(), !1337)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1338
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1339
    #dbg_value(ptr addrspace(271) %3, !1330, !DIExpression(), !1337)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 576, !dbg !1340
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1341
    #dbg_value(ptr addrspace(271) %5, !1331, !DIExpression(), !1337)
  %6 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !1342
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 8, !dbg !1343
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 164, !dbg !1344
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !1345
    #dbg_value(ptr addrspace(271) %9, !1332, !DIExpression(), !1337)
  %10 = load i32, ptr %0, align 8, !dbg !1346
  %11 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %10) #9, !dbg !1347
    #dbg_value(i32 %11, !1333, !DIExpression(), !1337)
  %12 = load i32, ptr %0, align 8, !dbg !1348
  %13 = tail call float @BtlCharApi_GetChargeRate(i32 noundef %12) #9, !dbg !1349
    #dbg_value(float %13, !1334, !DIExpression(), !1337)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1350
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !1350
  %16 = shl i32 %15, 3, !dbg !1351
  %17 = getelementptr inbounds i8, ptr addrspace(271) %3, i32 %16, !dbg !1352
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 12, !dbg !1353
    #dbg_value(ptr addrspace(271) %18, !1335, !DIExpression(), !1337)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 904, !dbg !1354
  %20 = getelementptr inbounds i8, ptr addrspace(271) %19, i32 %11, !dbg !1355
  %21 = load i8, ptr addrspace(271) %20, align 1, !dbg !1356
    #dbg_value(i8 %21, !1336, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1337)
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 616, !dbg !1357
    #dbg_value(ptr %22, !210, !DIExpression(), !1358)
    #dbg_value(i32 1, !211, !DIExpression(), !1358)
  store i32 0, ptr %22, align 8, !dbg !1360
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 620, !dbg !1361
  store float 0.000000e+00, ptr %23, align 4, !dbg !1362
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 624, !dbg !1363
  store float 0.000000e+00, ptr %24, align 8, !dbg !1364
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 688, !dbg !1365
  store float 0.000000e+00, ptr %25, align 8, !dbg !1366
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 692, !dbg !1367
  store float 0.000000e+00, ptr %26, align 4, !dbg !1368
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !1369
  %28 = load i32, ptr addrspace(271) %27, align 8, !dbg !1369
  %29 = and i32 %28, 2, !dbg !1371
  %30 = icmp eq i32 %29, 0, !dbg !1372
  br i1 %30, label %40, label %31, !dbg !1373

31:                                               ; preds = %1
    #dbg_value(i8 %21, !1336, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1337)
  %32 = icmp eq i8 %21, 0, !dbg !1374
  br i1 %32, label %33, label %84, !dbg !1377

33:                                               ; preds = %31
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 24, !dbg !1378
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !1380
  %36 = add nsw i32 %35, -1, !dbg !1381
  store i32 %36, ptr addrspace(271) %34, align 4, !dbg !1382
  %37 = icmp sgt i32 %35, 0, !dbg !1383
  br i1 %37, label %84, label %38, !dbg !1384

38:                                               ; preds = %33
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !1385
  store i32 3, ptr addrspace(271) %39, align 4, !dbg !1386
  br label %84, !dbg !1387

40:                                               ; preds = %1
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !1388
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !1388
  %43 = icmp eq i32 %11, %42, !dbg !1390
  br i1 %43, label %72, label %44, !dbg !1391

44:                                               ; preds = %40
  %45 = load i32, ptr addrspace(271) %5, align 4, !dbg !1392
  %46 = and i32 %45, 12, !dbg !1395
  %47 = icmp eq i32 %46, 0, !dbg !1396
  br i1 %47, label %59, label %48, !dbg !1397

48:                                               ; preds = %44
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !1398
  %50 = load float, ptr addrspace(271) %49, align 4, !dbg !1398
  %51 = fcmp ole float %50, %13, !dbg !1401
  %52 = icmp eq i8 %21, 0
  %53 = select i1 %51, i1 true, i1 %52, !dbg !1402
  br i1 %53, label %54, label %55, !dbg !1402

54:                                               ; preds = %48
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !1403
  br label %55, !dbg !1405

55:                                               ; preds = %48, %54
  %56 = icmp eq i8 %21, 8, !dbg !1406
  br i1 %56, label %57, label %80, !dbg !1408

57:                                               ; preds = %55
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !1409
  store i32 3, ptr addrspace(271) %58, align 4, !dbg !1411
  br label %80, !dbg !1412

59:                                               ; preds = %44
  %60 = and i32 %28, 1, !dbg !1413
  %61 = icmp eq i32 %60, 0, !dbg !1415
  br i1 %61, label %66, label %62, !dbg !1416

62:                                               ; preds = %59
  %63 = icmp eq i8 %21, 11, !dbg !1417
  br i1 %63, label %64, label %80, !dbg !1420

64:                                               ; preds = %62
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !1421
  store i32 3, ptr addrspace(271) %65, align 4, !dbg !1423
  br label %80, !dbg !1424

66:                                               ; preds = %59
  %67 = load i32, ptr addrspace(271) %18, align 4, !dbg !1425
  %68 = icmp eq i32 %67, 26, !dbg !1428
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !1429
  br i1 %68, label %70, label %71, !dbg !1430

70:                                               ; preds = %66
  store i32 3, ptr addrspace(271) %69, align 4, !dbg !1431
  br label %84, !dbg !1433

71:                                               ; preds = %66
  store i32 1, ptr addrspace(271) %69, align 4, !dbg !1434
  br label %84

72:                                               ; preds = %40
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 20, !dbg !1436
  %74 = load i32, ptr addrspace(271) %73, align 4, !dbg !1436
  %75 = icmp sgt i32 %74, 0, !dbg !1438
  br i1 %75, label %76, label %78, !dbg !1439

76:                                               ; preds = %72
  %77 = add nsw i32 %74, -1, !dbg !1440
  store i32 %77, ptr addrspace(271) %73, align 4, !dbg !1442
  br label %80, !dbg !1443

78:                                               ; preds = %72
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !1444
  store i32 3, ptr addrspace(271) %79, align 4, !dbg !1446
  br label %80

80:                                               ; preds = %76, %78, %57, %55, %62, %64
  %81 = load i32, ptr addrspace(271) %5, align 4, !dbg !1447
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !1448
  %83 = load i32, ptr addrspace(271) %82, align 4, !dbg !1448
  tail call void @BtlAiPad_Set(ptr noundef nonnull %0, i32 noundef %81, i32 noundef %83, i32 noundef 0, i16 noundef 0, float noundef 0.000000e+00, float noundef 0.000000e+00) #11, !dbg !1449
  br label %84, !dbg !1450

84:                                               ; preds = %70, %71, %33, %31, %80, %38
  ret void, !dbg !1451
}

; Function Attrs: noimplicitfloat
declare !dbg !1452 dso_local float @BtlCharApi_GetChargeRate(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiCombo_Dispatch(ptr noundef %0) local_unnamed_addr #0 !dbg !1453 {
    #dbg_value(ptr %0, !1455, !DIExpression(), !1457)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1458
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1459
    #dbg_value(ptr addrspace(271) %3, !1456, !DIExpression(), !1457)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1460
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1460
  %6 = shl i32 %5, 3, !dbg !1462
  %7 = getelementptr inbounds i8, ptr addrspace(271) %3, i32 %6, !dbg !1463
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !1463
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1463
  %10 = tail call i32 @BtlAiSeq_IsInterrupted(ptr noundef %0, i32 noundef %9) #9, !dbg !1464
  %11 = icmp eq i32 %10, 0, !dbg !1465
  br i1 %11, label %14, label %12, !dbg !1466

12:                                               ; preds = %1
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !1467
  store i32 3, ptr addrspace(271) %13, align 4, !dbg !1469
  br label %14, !dbg !1470

14:                                               ; preds = %12, %1
    #dbg_value(ptr %0, !1471, !DIExpression(), !1477)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !1480
  %16 = load i64, ptr %15, align 8, !dbg !1481
    #dbg_value(i64 %16, !1476, !DIExpression(), !1477)
  %17 = and i64 %16, 16, !dbg !1482
  %18 = icmp eq i64 %17, 0, !dbg !1484
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8
  br i1 %18, label %23, label %20, !dbg !1485

20:                                               ; preds = %14
  %21 = load i32, ptr addrspace(271) %19, align 4, !dbg !1486
  %22 = sext i32 %21 to i64, !dbg !1487
  br label %24, !dbg !1485

23:                                               ; preds = %14
  store i32 3, ptr addrspace(271) %19, align 4, !dbg !1488
  br label %24, !dbg !1490

24:                                               ; preds = %20, %23
  %25 = phi i64 [ %22, %20 ], [ 3, %23 ], !dbg !1486
  %26 = getelementptr inbounds ptr addrspace(271), ptr @gBtlAiComboPhases, i64 %25, !dbg !1487
  %27 = load ptr addrspace(271), ptr %26, align 4, !dbg !1487
  %p32fix.3 = addrspacecast ptr addrspace(271) %27 to ptr
  tail call void %p32fix.3(ptr noundef nonnull %0) #9, !dbg !1491
  ret void, !dbg !1492
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 -1, 3) i32 @BtlAiSense_GetRange(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 !dbg !1472 {
    #dbg_value(ptr %0, !1471, !DIExpression(), !1493)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !1494
  %3 = load i64, ptr %2, align 8, !dbg !1495
    #dbg_value(i64 %3, !1476, !DIExpression(), !1493)
  %4 = and i64 %3, 16, !dbg !1496
  %5 = icmp eq i64 %4, 0, !dbg !1497
  br i1 %5, label %6, label %13, !dbg !1498

6:                                                ; preds = %1
  %7 = and i64 %3, 32, !dbg !1499
  %8 = icmp eq i64 %7, 0, !dbg !1501
  br i1 %8, label %9, label %13, !dbg !1502

9:                                                ; preds = %6
  %10 = and i64 %3, 64, !dbg !1503
  %11 = icmp eq i64 %10, 0, !dbg !1505
  %12 = select i1 %11, i32 -1, i32 2, !dbg !1493
  br label %13, !dbg !1493

13:                                               ; preds = %9, %6, %1
  %14 = phi i32 [ 1, %6 ], [ 0, %1 ], [ %12, %9 ], !dbg !1493
  ret i32 %14, !dbg !1506
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiFollow_Init(ptr noundef captures(none) initializes((48, 52)) %0) local_unnamed_addr #0 !dbg !1507 {
    #dbg_value(ptr %0, !1509, !DIExpression(), !1510)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1511
  store i32 1, ptr %2, align 8, !dbg !1512
  tail call void @BtlAiFollow_Start(ptr noundef %0) #11, !dbg !1513
  ret void, !dbg !1514
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiFollow_Start(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !1515 {
    #dbg_value(ptr %0, !1517, !DIExpression(), !1526)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1527
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1528
    #dbg_value(ptr addrspace(271) %3, !1518, !DIExpression(), !1526)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 576, !dbg !1529
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1530
    #dbg_value(ptr addrspace(271) %5, !1519, !DIExpression(), !1526)
  %6 = tail call i32 @Rand_Range(i32 noundef 100) #9, !dbg !1531
  %7 = add i32 %6, 1, !dbg !1532
    #dbg_value(i32 %7, !1520, !DIExpression(), !1526)
  %8 = load i32, ptr %0, align 8, !dbg !1533
  %9 = tail call i32 @BtlCharApi_GetAction(i32 noundef %8) #9, !dbg !1534
    #dbg_value(i32 %9, !1521, !DIExpression(), !1526)
  %10 = tail call i32 @Rand_Range(i32 noundef 3) #9, !dbg !1535
    #dbg_value(i32 %10, !1522, !DIExpression(), !1526)
  %11 = icmp eq i32 %9, 31, !dbg !1536
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1538
  %13 = load ptr addrspace(271), ptr %12, align 8, !dbg !1538
    #dbg_value(ptr addrspace(271) %16, !1524, !DIExpression(), !1526)
    #dbg_value(ptr addrspace(271) %16, !1524, !DIExpression(), !1526)
    #dbg_value(ptr addrspace(271) %17, !1523, !DIExpression(), !1526)
    #dbg_value(ptr addrspace(271) %17, !1523, !DIExpression(), !1526)
  %14 = select i1 %11, i32 72, i32 128
  %15 = select i1 %11, i32 320, i32 376
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 %14, !dbg !1538
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 %15, !dbg !1538
    #dbg_value(ptr addrspace(271) %16, !1524, !DIExpression(), !1526)
    #dbg_value(ptr addrspace(271) %17, !1523, !DIExpression(), !1526)
  %18 = load i32, ptr %0, align 8, !dbg !1539
    #dbg_value(i32 %18, !606, !DIExpression(), !1540)
    #dbg_value(ptr %4, !607, !DIExpression(), !1540)
  store i32 0, ptr %4, align 8, !dbg !1542
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 580, !dbg !1543
  store i32 0, ptr %19, align 4, !dbg !1544
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 584, !dbg !1545
  store float 0.000000e+00, ptr %20, align 8, !dbg !1546
  %21 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %18) #9, !dbg !1547
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 588, !dbg !1548
  store i32 %21, ptr %22, align 4, !dbg !1549
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 592, !dbg !1550
  %24 = load i32, ptr %23, align 8, !dbg !1551
  %25 = and i32 %24, -8, !dbg !1552
  store i32 %25, ptr %23, align 8, !dbg !1553
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 596, !dbg !1554
  store i32 15, ptr %26, align 4, !dbg !1555
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 600, !dbg !1556
  store i32 15, ptr %27, align 8, !dbg !1557
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !1558
  store i32 2, ptr addrspace(271) %28, align 8, !dbg !1559
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 616, !dbg !1560
    #dbg_value(ptr %29, !210, !DIExpression(), !1561)
    #dbg_value(i32 0, !211, !DIExpression(), !1561)
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 628
    #dbg_value(i32 15, !212, !DIExpression(), !1561)
    #dbg_value(i64 15, !212, !DIExpression(), !1561)
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 688, !dbg !1563
    #dbg_value(i64 14, !212, !DIExpression(), !1561)
    #dbg_value(i64 13, !212, !DIExpression(), !1561)
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 680, !dbg !1563
  store i32 0, ptr %32, align 8, !dbg !1564
    #dbg_value(i64 12, !212, !DIExpression(), !1561)
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 676, !dbg !1563
  store i32 0, ptr %33, align 4, !dbg !1565
    #dbg_value(i64 11, !212, !DIExpression(), !1561)
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 672, !dbg !1563
  store i32 0, ptr %34, align 8, !dbg !1566
    #dbg_value(i64 10, !212, !DIExpression(), !1561)
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 668, !dbg !1563
  store i32 0, ptr %35, align 4, !dbg !1567
    #dbg_value(i64 9, !212, !DIExpression(), !1561)
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 664, !dbg !1563
  store i32 0, ptr %36, align 8, !dbg !1568
    #dbg_value(i64 8, !212, !DIExpression(), !1561)
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 660, !dbg !1563
  store i32 0, ptr %37, align 4, !dbg !1569
    #dbg_value(i64 7, !212, !DIExpression(), !1561)
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 656, !dbg !1563
  store i32 0, ptr %38, align 8, !dbg !1570
    #dbg_value(i64 6, !212, !DIExpression(), !1561)
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 652, !dbg !1563
  store i32 0, ptr %39, align 4, !dbg !1571
    #dbg_value(i64 5, !212, !DIExpression(), !1561)
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 648, !dbg !1563
  store i32 0, ptr %40, align 8, !dbg !1572
    #dbg_value(i64 4, !212, !DIExpression(), !1561)
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 644, !dbg !1563
  store i32 0, ptr %41, align 4, !dbg !1573
    #dbg_value(i64 3, !212, !DIExpression(), !1561)
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 640, !dbg !1563
  store i32 0, ptr %42, align 8, !dbg !1574
    #dbg_value(i64 2, !212, !DIExpression(), !1561)
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 636, !dbg !1563
  store i32 0, ptr %43, align 4, !dbg !1575
    #dbg_value(i64 1, !212, !DIExpression(), !1561)
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 632, !dbg !1563
  store i32 0, ptr %44, align 8, !dbg !1576
    #dbg_value(i64 0, !212, !DIExpression(), !1561)
  store i32 0, ptr %30, align 4, !dbg !1577
    #dbg_value(i64 -1, !212, !DIExpression(), !1561)
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 684, !dbg !1578
  store i32 0, ptr %45, align 4, !dbg !1579
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 700, !dbg !1580
  store i32 0, ptr %46, align 4, !dbg !1581
  store i32 0, ptr %29, align 8, !dbg !1582
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 620, !dbg !1583
  store float 0.000000e+00, ptr %47, align 4, !dbg !1584
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 624, !dbg !1585
  store float 0.000000e+00, ptr %48, align 8, !dbg !1586
  store float 0.000000e+00, ptr %31, align 8, !dbg !1587
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 692, !dbg !1588
  store float 0.000000e+00, ptr %49, align 4, !dbg !1589
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1590
  %51 = load i32, ptr %50, align 8, !dbg !1590
  %52 = load i8, ptr addrspace(271) %16, align 1, !dbg !1591
  %53 = sext i8 %52 to i32, !dbg !1591
  %54 = load i8, ptr addrspace(271) %17, align 1, !dbg !1592
  %55 = sext i8 %54 to i32, !dbg !1592
  %56 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %51, i32 noundef %53, i32 noundef %55) #9, !dbg !1593
    #dbg_value(i32 %56, !1525, !DIExpression(), !1526)
  %57 = icmp slt i32 %56, %7, !dbg !1594
  br i1 %57, label %59, label %58, !dbg !1596

58:                                               ; preds = %1
  tail call void @BtlAiAtk_SetInput(ptr noundef nonnull %0, i32 noundef 0) #11, !dbg !1597
  br label %124, !dbg !1599

59:                                               ; preds = %1
  %60 = load i32, ptr %50, align 8, !dbg !1600
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 1, !dbg !1601
  %62 = load i8, ptr addrspace(271) %61, align 1, !dbg !1601
  %63 = sext i8 %62 to i32, !dbg !1601
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 1, !dbg !1602
  %65 = load i8, ptr addrspace(271) %64, align 1, !dbg !1602
  %66 = sext i8 %65 to i32, !dbg !1602
  %67 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %60, i32 noundef %63, i32 noundef %66) #9, !dbg !1603
  %68 = add nsw i32 %67, %56, !dbg !1604
    #dbg_value(i32 %68, !1525, !DIExpression(), !1526)
  %69 = icmp slt i32 %68, %7, !dbg !1605
  br i1 %69, label %71, label %70, !dbg !1607

70:                                               ; preds = %59
  tail call void @BtlAiAtk_SetInput(ptr noundef nonnull %0, i32 noundef 1) #11, !dbg !1608
  br label %124, !dbg !1610

71:                                               ; preds = %59
  %72 = load i32, ptr %50, align 8, !dbg !1611
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 2, !dbg !1612
  %74 = load i8, ptr addrspace(271) %73, align 1, !dbg !1612
  %75 = sext i8 %74 to i32, !dbg !1612
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 2, !dbg !1613
  %77 = load i8, ptr addrspace(271) %76, align 1, !dbg !1613
  %78 = sext i8 %77 to i32, !dbg !1613
  %79 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %72, i32 noundef %75, i32 noundef %78) #9, !dbg !1614
  %80 = add nsw i32 %79, %68, !dbg !1615
    #dbg_value(i32 %80, !1525, !DIExpression(), !1526)
  %81 = icmp slt i32 %80, %7, !dbg !1616
  br i1 %81, label %83, label %82, !dbg !1618

82:                                               ; preds = %71
  tail call void @BtlAiAtk_SetInput(ptr noundef nonnull %0, i32 noundef 2) #11, !dbg !1619
  br label %124, !dbg !1621

83:                                               ; preds = %71
  %84 = load i32, ptr %50, align 8, !dbg !1622
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 3, !dbg !1623
  %86 = load i8, ptr addrspace(271) %85, align 1, !dbg !1623
  %87 = sext i8 %86 to i32, !dbg !1623
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 3, !dbg !1624
  %89 = load i8, ptr addrspace(271) %88, align 1, !dbg !1624
  %90 = sext i8 %89 to i32, !dbg !1624
  %91 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %84, i32 noundef %87, i32 noundef %90) #9, !dbg !1625
  %92 = add nsw i32 %91, %80, !dbg !1626
    #dbg_value(i32 %92, !1525, !DIExpression(), !1526)
  %93 = icmp slt i32 %92, %7, !dbg !1627
  br i1 %93, label %108, label %94, !dbg !1629

94:                                               ; preds = %83
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !1630
  %96 = load i32, ptr addrspace(271) %95, align 4, !dbg !1632
  %97 = or i32 %96, 8, !dbg !1633
  store i32 %97, ptr addrspace(271) %95, align 4, !dbg !1634
  br i1 %11, label %98, label %124, !dbg !1635

98:                                               ; preds = %94
  switch i32 %10, label %104 [
    i32 0, label %100
    i32 1, label %99
  ], !dbg !1637

99:                                               ; preds = %98
  br label %100, !dbg !1639

100:                                              ; preds = %98, %99
  %101 = phi i32 [ 32, %99 ], [ 16, %98 ]
  %102 = load i32, ptr addrspace(271) %5, align 4, !dbg !1641
  %103 = or i32 %102, %101, !dbg !1641
  store i32 %103, ptr addrspace(271) %5, align 4, !dbg !1641
  br label %104, !dbg !1642

104:                                              ; preds = %100, %98
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !1642
  %106 = load i32, ptr addrspace(271) %105, align 4, !dbg !1643
  %107 = or i32 %106, 4, !dbg !1644
  store i32 %107, ptr addrspace(271) %105, align 4, !dbg !1645
  br label %124, !dbg !1646

108:                                              ; preds = %83
  %109 = load i32, ptr %50, align 8, !dbg !1647
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 4, !dbg !1648
  %111 = load i8, ptr addrspace(271) %110, align 1, !dbg !1648
  %112 = sext i8 %111 to i32, !dbg !1648
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !1649
  %114 = load i8, ptr addrspace(271) %113, align 1, !dbg !1649
  %115 = sext i8 %114 to i32, !dbg !1649
  %116 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %109, i32 noundef %112, i32 noundef %115) #9, !dbg !1650
  %117 = add nsw i32 %116, %92, !dbg !1651
    #dbg_value(i32 %117, !1525, !DIExpression(), !1526)
  %118 = icmp slt i32 %117, %7, !dbg !1652
  br i1 %118, label %120, label %119, !dbg !1654

119:                                              ; preds = %108
  tail call void @BtlAiAtk_SetInput(ptr noundef nonnull %0, i32 noundef 0) #11, !dbg !1655
  br label %124, !dbg !1657

120:                                              ; preds = %108
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !1658
  %122 = load i32, ptr addrspace(271) %121, align 4, !dbg !1659
  %123 = or i32 %122, 8, !dbg !1660
  store i32 %123, ptr addrspace(271) %121, align 4, !dbg !1661
  br label %124, !dbg !1662

124:                                              ; preds = %94, %104, %120, %119, %82, %70, %58
  ret void, !dbg !1663
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiFollow_End(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !1664 {
    #dbg_value(ptr %0, !1666, !DIExpression(), !1672)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1673
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1674
    #dbg_value(ptr addrspace(271) %3, !1667, !DIExpression(), !1672)
  %4 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !1675
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 8, !dbg !1676
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 164, !dbg !1677
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1678
    #dbg_value(ptr addrspace(271) %7, !1668, !DIExpression(), !1672)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 904, !dbg !1679
  %9 = load i32, ptr %0, align 8, !dbg !1680
  %10 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %9) #9, !dbg !1681
  %11 = getelementptr inbounds i8, ptr addrspace(271) %8, i32 %10, !dbg !1682
  %12 = load i8, ptr addrspace(271) %11, align 1, !dbg !1683
    #dbg_value(i8 %12, !1669, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1672)
    #dbg_value(ptr addrspace(271) poison, !1670, !DIExpression(), !1672)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !1684
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !1685
    #dbg_value(ptr addrspace(271) %14, !1671, !DIExpression(), !1672)
  %15 = icmp eq i8 %12, 11, !dbg !1686
  br i1 %15, label %32, label %16, !dbg !1688

16:                                               ; preds = %1
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 576, !dbg !1689
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !1690
    #dbg_value(ptr addrspace(271) %18, !1670, !DIExpression(), !1672)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 16, !dbg !1691
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !1691
  %21 = and i32 %20, 4, !dbg !1694
  %22 = icmp eq i32 %21, 0, !dbg !1695
  br i1 %22, label %26, label %23, !dbg !1696

23:                                               ; preds = %16
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !1697
  store i32 0, ptr addrspace(271) %24, align 4, !dbg !1699
  store i32 25, ptr addrspace(271) %14, align 4, !dbg !1700
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 4, !dbg !1701
  store i8 0, ptr addrspace(271) %25, align 4, !dbg !1702
  br label %28, !dbg !1703

26:                                               ; preds = %16
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1704
  store i32 0, ptr addrspace(271) %27, align 4, !dbg !1706
  br label %28

28:                                               ; preds = %26, %23
  %29 = phi i32 [ 4, %23 ], [ 8, %26 ]
  %30 = phi i32 [ 1, %23 ], [ 0, %26 ]
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 %29, !dbg !1707
  store i32 %30, ptr addrspace(271) %31, align 4, !dbg !1707
  br label %32, !dbg !1708

32:                                               ; preds = %28, %1
  ret void, !dbg !1708
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiFollow_Dispatch(ptr noundef %0) local_unnamed_addr #0 !dbg !1709 {
    #dbg_value(ptr %0, !1711, !DIExpression(), !1713)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1714
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1715
    #dbg_value(ptr addrspace(271) %3, !1712, !DIExpression(), !1713)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1716
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1716
  %6 = shl i32 %5, 3, !dbg !1718
  %7 = getelementptr inbounds i8, ptr addrspace(271) %3, i32 %6, !dbg !1719
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !1719
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1719
  %10 = tail call i32 @BtlAiSeq_IsInterrupted(ptr noundef %0, i32 noundef %9) #9, !dbg !1720
  %11 = icmp eq i32 %10, 0, !dbg !1721
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8
  br i1 %11, label %13, label %16, !dbg !1722

13:                                               ; preds = %1
  %14 = load i32, ptr addrspace(271) %12, align 4, !dbg !1723
  %15 = sext i32 %14 to i64, !dbg !1724
  br label %17, !dbg !1722

16:                                               ; preds = %1
  store i32 3, ptr addrspace(271) %12, align 4, !dbg !1725
  br label %17, !dbg !1727

17:                                               ; preds = %13, %16
  %18 = phi i64 [ %15, %13 ], [ 3, %16 ], !dbg !1723
  %19 = getelementptr inbounds ptr addrspace(271), ptr @gBtlAiFollowPhases, i64 %18, !dbg !1724
  %20 = load ptr addrspace(271), ptr %19, align 4, !dbg !1724
  %p32fix.4 = addrspacecast ptr addrspace(271) %20 to ptr
  tail call void %p32fix.4(ptr noundef %0) #9, !dbg !1728
  ret void, !dbg !1729
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiAct36_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !1730 {
    #dbg_value(ptr %0, !1732, !DIExpression(), !1737)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1738
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1739
    #dbg_value(ptr addrspace(271) %3, !1733, !DIExpression(), !1737)
  %4 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !1740
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 8, !dbg !1741
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 164, !dbg !1742
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1743
    #dbg_value(ptr addrspace(271) %7, !1734, !DIExpression(), !1737)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 904, !dbg !1744
  %9 = load i32, ptr %0, align 8, !dbg !1745
  %10 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %9) #9, !dbg !1746
  %11 = getelementptr inbounds i8, ptr addrspace(271) %8, i32 %10, !dbg !1747
  %12 = load i8, ptr addrspace(271) %11, align 1, !dbg !1748
    #dbg_value(i8 %12, !1735, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1737)
  %13 = load i32, ptr %0, align 8, !dbg !1749
  %14 = tail call i64 @BtlCharApi_GetUnk1288(i32 noundef %13) #9, !dbg !1750
    #dbg_value(i64 %14, !1736, !DIExpression(), !1737)
  tail call void @BtlAiPad_Set(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 4, i32 noundef 0, i16 noundef 0, float noundef 0.000000e+00, float noundef 0.000000e+00) #11, !dbg !1751
  %15 = and i64 %14, 4096, !dbg !1752
  %16 = icmp eq i64 %15, 0, !dbg !1754
  br i1 %16, label %17, label %19, !dbg !1755

17:                                               ; preds = %1
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !1756
  store i32 3, ptr addrspace(271) %18, align 4, !dbg !1758
  br label %23, !dbg !1759

19:                                               ; preds = %1
    #dbg_value(i8 %12, !1735, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1737)
  %20 = icmp eq i8 %12, 18, !dbg !1760
  br i1 %20, label %21, label %23, !dbg !1762

21:                                               ; preds = %19
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !1763
  store i32 1, ptr addrspace(271) %22, align 4, !dbg !1765
  tail call void @BtlAiAct36_Start(ptr noundef nonnull %0) #11, !dbg !1766
  br label %23, !dbg !1767

23:                                               ; preds = %19, %21, %17
  ret void, !dbg !1768
}

; Function Attrs: noimplicitfloat
declare !dbg !1769 dso_local i64 @BtlCharApi_GetUnk1288(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiAct36_Start(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !1772 {
    #dbg_value(ptr %0, !1774, !DIExpression(), !1786)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1787
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1788
    #dbg_value(ptr addrspace(271) %3, !1775, !DIExpression(), !1786)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 576, !dbg !1789
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1790
    #dbg_value(ptr addrspace(271) %5, !1776, !DIExpression(), !1786)
  %6 = tail call i32 @Rand_Range(i32 noundef 100) #9, !dbg !1791
  %7 = add i32 %6, 1, !dbg !1792
    #dbg_value(i32 %7, !1777, !DIExpression(), !1786)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1793
  %9 = load ptr addrspace(271), ptr %8, align 8, !dbg !1794
    #dbg_value(ptr addrspace(271) %9, !1778, !DIExpression(), !1786)
  %10 = load i8, ptr addrspace(271) %9, align 1, !dbg !1795
  %11 = lshr i8 %10, 1, !dbg !1796
  %12 = and i8 %11, 1, !dbg !1796
    #dbg_value(i8 %12, !1779, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1786)
  %13 = load i32, ptr %0, align 8, !dbg !1797
  %14 = tail call i32 @BtlCharApi_GetBlastShots(i32 noundef %13) #9, !dbg !1798
  %15 = shl nsw i32 %14, 1, !dbg !1799
  %16 = getelementptr inbounds i8, ptr addrspace(271) %9, i32 %15, !dbg !1800
    #dbg_value(ptr addrspace(271) %16, !1780, !DIExpression(), !1786)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 230, !dbg !1801
    #dbg_value(ptr addrspace(271) %17, !1782, !DIExpression(), !1786)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 478, !dbg !1802
    #dbg_value(ptr addrspace(271) %18, !1784, !DIExpression(), !1786)
  %19 = load i32, ptr %0, align 8, !dbg !1803
  %20 = tail call i32 @BtlCharApi_GetBlastRoom(i32 noundef %19) #9, !dbg !1804
    #dbg_value(i32 %20, !1781, !DIExpression(), !1786)
  %21 = load i32, ptr %0, align 8, !dbg !1805
  %22 = tail call i32 @BtlCharApi_GetBlastRoomB(i32 noundef %21) #9, !dbg !1806
    #dbg_value(i32 %22, !1783, !DIExpression(), !1786)
  %23 = load i32, ptr %0, align 8, !dbg !1807
  %24 = tail call i64 @BtlCharApi_GetUnk1288(i32 noundef %23) #9, !dbg !1808
    #dbg_value(i64 %24, !1785, !DIExpression(), !1786)
  %25 = load i32, ptr %0, align 8, !dbg !1809
    #dbg_value(i32 %25, !606, !DIExpression(), !1810)
    #dbg_value(ptr %4, !607, !DIExpression(), !1810)
  store i32 0, ptr %4, align 8, !dbg !1812
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 580, !dbg !1813
  store i32 0, ptr %26, align 4, !dbg !1814
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 584, !dbg !1815
  store float 0.000000e+00, ptr %27, align 8, !dbg !1816
  %28 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %25) #9, !dbg !1817
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 588, !dbg !1818
  store i32 %28, ptr %29, align 4, !dbg !1819
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 592, !dbg !1820
  %31 = load i32, ptr %30, align 8, !dbg !1821
  %32 = and i32 %31, -8, !dbg !1822
  store i32 %32, ptr %30, align 8, !dbg !1823
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 596, !dbg !1824
  store i32 15, ptr %33, align 4, !dbg !1825
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 600, !dbg !1826
  store i32 15, ptr %34, align 8, !dbg !1827
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !1828
  store i32 2, ptr addrspace(271) %35, align 8, !dbg !1829
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 616, !dbg !1830
    #dbg_value(ptr %36, !210, !DIExpression(), !1831)
    #dbg_value(i32 0, !211, !DIExpression(), !1831)
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 628
    #dbg_value(i32 15, !212, !DIExpression(), !1831)
    #dbg_value(i64 15, !212, !DIExpression(), !1831)
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 688, !dbg !1833
    #dbg_value(i64 14, !212, !DIExpression(), !1831)
    #dbg_value(i64 13, !212, !DIExpression(), !1831)
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 680, !dbg !1833
  store i32 0, ptr %39, align 8, !dbg !1834
    #dbg_value(i64 12, !212, !DIExpression(), !1831)
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 676, !dbg !1833
  store i32 0, ptr %40, align 4, !dbg !1835
    #dbg_value(i64 11, !212, !DIExpression(), !1831)
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 672, !dbg !1833
  store i32 0, ptr %41, align 8, !dbg !1836
    #dbg_value(i64 10, !212, !DIExpression(), !1831)
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 668, !dbg !1833
  store i32 0, ptr %42, align 4, !dbg !1837
    #dbg_value(i64 9, !212, !DIExpression(), !1831)
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 664, !dbg !1833
  store i32 0, ptr %43, align 8, !dbg !1838
    #dbg_value(i64 8, !212, !DIExpression(), !1831)
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 660, !dbg !1833
  store i32 0, ptr %44, align 4, !dbg !1839
    #dbg_value(i64 7, !212, !DIExpression(), !1831)
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 656, !dbg !1833
  store i32 0, ptr %45, align 8, !dbg !1840
    #dbg_value(i64 6, !212, !DIExpression(), !1831)
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 652, !dbg !1833
  store i32 0, ptr %46, align 4, !dbg !1841
    #dbg_value(i64 5, !212, !DIExpression(), !1831)
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 648, !dbg !1833
  store i32 0, ptr %47, align 8, !dbg !1842
    #dbg_value(i64 4, !212, !DIExpression(), !1831)
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 644, !dbg !1833
  store i32 0, ptr %48, align 4, !dbg !1843
    #dbg_value(i64 3, !212, !DIExpression(), !1831)
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 640, !dbg !1833
  store i32 0, ptr %49, align 8, !dbg !1844
    #dbg_value(i64 2, !212, !DIExpression(), !1831)
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 636, !dbg !1833
  store i32 0, ptr %50, align 4, !dbg !1845
    #dbg_value(i64 1, !212, !DIExpression(), !1831)
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 632, !dbg !1833
  store i32 0, ptr %51, align 8, !dbg !1846
    #dbg_value(i64 0, !212, !DIExpression(), !1831)
  store i32 0, ptr %37, align 4, !dbg !1847
    #dbg_value(i64 -1, !212, !DIExpression(), !1831)
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 684, !dbg !1848
  store i32 0, ptr %52, align 4, !dbg !1849
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 700, !dbg !1850
  store i32 0, ptr %53, align 4, !dbg !1851
  store i32 0, ptr %36, align 8, !dbg !1852
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 620, !dbg !1853
  store float 0.000000e+00, ptr %54, align 4, !dbg !1854
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 624, !dbg !1855
  store float 0.000000e+00, ptr %55, align 8, !dbg !1856
  store float 0.000000e+00, ptr %38, align 8, !dbg !1857
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 692, !dbg !1858
  store float 0.000000e+00, ptr %56, align 4, !dbg !1859
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1860
  %58 = load i32, ptr %57, align 8, !dbg !1860
  %59 = load i8, ptr addrspace(271) %17, align 1, !dbg !1862
  %60 = sext i8 %59 to i32, !dbg !1862
  %61 = load i8, ptr addrspace(271) %18, align 1, !dbg !1863
  %62 = sext i8 %61 to i32, !dbg !1863
  %63 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %58, i32 noundef %60, i32 noundef %62) #9, !dbg !1864
  %64 = icmp slt i32 %63, %7, !dbg !1865
  br i1 %64, label %69, label %65, !dbg !1866

65:                                               ; preds = %1
  %66 = icmp eq i32 %20, 0, !dbg !1867
  %67 = icmp eq i32 %22, 0
  %68 = select i1 %66, i1 %67, i1 false, !dbg !1868
  br i1 %68, label %69, label %70, !dbg !1868

69:                                               ; preds = %65, %1
  store i32 3, ptr addrspace(271) %35, align 4, !dbg !1869
  br label %101, !dbg !1871

70:                                               ; preds = %65
  %71 = load i32, ptr %57, align 8, !dbg !1872
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 231, !dbg !1874
  %73 = load i8, ptr addrspace(271) %72, align 1, !dbg !1874
  %74 = sext i8 %73 to i32, !dbg !1874
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 479, !dbg !1875
  %76 = load i8, ptr addrspace(271) %75, align 1, !dbg !1875
  %77 = sext i8 %76 to i32, !dbg !1875
  %78 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %71, i32 noundef %74, i32 noundef %77) #9, !dbg !1876
  %79 = icmp slt i32 %78, %7, !dbg !1877
  %80 = select i1 %79, i1 true, i1 %67, !dbg !1878
  %81 = and i64 %24, 8192
  %82 = icmp eq i64 %81, 0
  %83 = select i1 %80, i1 true, i1 %82, !dbg !1878
  br i1 %83, label %92, label %84, !dbg !1878

84:                                               ; preds = %70
  %85 = zext nneg i8 %12 to i64, !dbg !1879
  %86 = getelementptr inbounds nuw i8, ptr getelementptr inbounds nuw (i8, ptr @sAiActChargeRows, i64 18), i64 %85, !dbg !1879
  %87 = load i8, ptr %86, align 1, !dbg !1879
  %88 = tail call float @BtlAiAtk_RollCharge(ptr noundef nonnull %0, i8 noundef %87, i8 noundef 12) #11, !dbg !1881
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !1882
  store float %88, ptr addrspace(271) %89, align 4, !dbg !1883
  %90 = load i32, ptr addrspace(271) %5, align 4, !dbg !1884
  %91 = or i32 %90, 4, !dbg !1885
  store i32 %91, ptr addrspace(271) %5, align 4, !dbg !1886
  br label %101, !dbg !1887

92:                                               ; preds = %70
  %93 = and i64 %24, 4096
  %94 = icmp eq i64 %93, 0
  %95 = select i1 %66, i1 true, i1 %94, !dbg !1888
  br i1 %95, label %96, label %97, !dbg !1888

96:                                               ; preds = %92
  store i32 3, ptr addrspace(271) %35, align 4, !dbg !1890
  br label %101, !dbg !1892

97:                                               ; preds = %92
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !1893
  %99 = load i32, ptr addrspace(271) %98, align 4, !dbg !1895
  %100 = or i32 %99, 4, !dbg !1896
  store i32 %100, ptr addrspace(271) %98, align 4, !dbg !1897
  br label %101

101:                                              ; preds = %84, %97, %96, %69
  ret void, !dbg !1898
}

; Function Attrs: noimplicitfloat
declare !dbg !1899 dso_local i32 @BtlCharApi_GetBlastShots(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1900 dso_local i32 @BtlCharApi_GetBlastRoom(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1901 dso_local i32 @BtlCharApi_GetBlastRoomB(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiAct36_Dispatch(ptr noundef %0) local_unnamed_addr #0 !dbg !1902 {
    #dbg_value(ptr %0, !1904, !DIExpression(), !1906)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1907
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1908
    #dbg_value(ptr addrspace(271) %3, !1905, !DIExpression(), !1906)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1909
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1909
  %6 = shl i32 %5, 3, !dbg !1911
  %7 = getelementptr inbounds i8, ptr addrspace(271) %3, i32 %6, !dbg !1912
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !1912
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1912
  %10 = tail call i32 @BtlAiSeq_IsInterrupted(ptr noundef %0, i32 noundef %9) #9, !dbg !1913
  %11 = icmp eq i32 %10, 0, !dbg !1914
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8
  br i1 %11, label %13, label %16, !dbg !1915

13:                                               ; preds = %1
  %14 = load i32, ptr addrspace(271) %12, align 4, !dbg !1916
  %15 = sext i32 %14 to i64, !dbg !1917
  br label %17, !dbg !1915

16:                                               ; preds = %1
  store i32 3, ptr addrspace(271) %12, align 4, !dbg !1918
  br label %17, !dbg !1920

17:                                               ; preds = %13, %16
  %18 = phi i64 [ %15, %13 ], [ 3, %16 ], !dbg !1916
  %19 = getelementptr inbounds ptr addrspace(271), ptr @gBtlAiAct36Phases, i64 %18, !dbg !1917
  %20 = load ptr addrspace(271), ptr %19, align 4, !dbg !1917
  %p32fix.5 = addrspacecast ptr addrspace(271) %20 to ptr
  tail call void %p32fix.5(ptr noundef %0) #9, !dbg !1921
  ret void, !dbg !1922
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiSense_CheckBit56(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !1923 {
    #dbg_value(ptr %0, !1925, !DIExpression(), !1932)
    #dbg_value(ptr addrspace(271) poison, !1926, !DIExpression(), !1932)
  %2 = load i32, ptr %0, align 8, !dbg !1933
  %3 = tail call i32 @BtlCharApi_GetTransformCost(i32 noundef %2) #9, !dbg !1934
    #dbg_value(i32 %3, !1927, !DIExpression(), !1932)
  %4 = load i32, ptr %0, align 8, !dbg !1935
  %5 = tail call i32 @BtlSide_GetBlast(i32 noundef %4) #9, !dbg !1936
    #dbg_value(i32 %5, !1928, !DIExpression(), !1932)
  %6 = load i32, ptr %0, align 8, !dbg !1937
  %7 = tail call i32 @BtlCharApi_GetHp(i32 noundef %6) #9, !dbg !1938
    #dbg_value(i32 %7, !1929, !DIExpression(), !1932)
  %8 = sitofp i32 %7 to float, !dbg !1939
  %9 = load i32, ptr %0, align 8, !dbg !1940
  %10 = tail call i32 @BtlCharApi_GetHpMax(i32 noundef %9) #9, !dbg !1941
  %11 = sitofp i32 %10 to float, !dbg !1942
  %12 = fdiv float %8, %11, !dbg !1943
    #dbg_value(float %12, !1930, !DIExpression(), !1932)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1944
  %14 = load i32, ptr %13, align 8, !dbg !1944
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1945
  %16 = load ptr addrspace(271), ptr %15, align 8, !dbg !1945
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 15, !dbg !1946
  %18 = load i8, ptr addrspace(271) %17, align 1, !dbg !1946
  %19 = sext i8 %18 to i32, !dbg !1947
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 263, !dbg !1948
  %21 = load i8, ptr addrspace(271) %20, align 1, !dbg !1948
  %22 = sext i8 %21 to i32, !dbg !1949
  %23 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %14, i32 noundef %19, i32 noundef %22) #9, !dbg !1950
    #dbg_value(i32 %23, !1931, !DIExpression(), !1932)
  %24 = load i32, ptr %0, align 8, !dbg !1951
  %25 = tail call i32 @BtlCharApi_GetUnk1290(i32 noundef %24) #9, !dbg !1953
  %26 = icmp eq i32 %25, 0, !dbg !1954
  br i1 %26, label %27, label %43, !dbg !1955

27:                                               ; preds = %1
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !1956
  %29 = addrspacecast ptr %28 to ptr addrspace(271), !dbg !1957
    #dbg_value(ptr addrspace(271) %29, !1926, !DIExpression(), !1932)
  %30 = load i32, ptr %0, align 8, !dbg !1958
  %31 = tail call i32 @BtlCharApi_IsChangingForm(i32 noundef %30) #9, !dbg !1961
  %32 = icmp eq i32 %31, 0, !dbg !1962
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 24, !dbg !1963
  br i1 %32, label %35, label %34, !dbg !1964

34:                                               ; preds = %27
  store i32 600, ptr addrspace(271) %33, align 8, !dbg !1965
  br label %52, !dbg !1967

35:                                               ; preds = %27
  %36 = load i32, ptr addrspace(271) %33, align 8, !dbg !1968
  %37 = add nsw i32 %36, -1, !dbg !1970
  store i32 %37, ptr addrspace(271) %33, align 8, !dbg !1971
  %38 = icmp sgt i32 %36, 1, !dbg !1972
  br i1 %38, label %52, label %39, !dbg !1973

39:                                               ; preds = %35
  store i32 -1, ptr addrspace(271) %33, align 8, !dbg !1974
  %40 = sitofp i32 %23 to float, !dbg !1975
  %41 = fmul float %12, 1.000000e+02, !dbg !1977
  %42 = fcmp ogt float %41, %40, !dbg !1978
  br i1 %42, label %52, label %43, !dbg !1979

43:                                               ; preds = %39, %1
  %44 = load i32, ptr %0, align 8, !dbg !1980
  %45 = tail call i32 @BtlCharApi_CanTransform(i32 noundef %44) #9, !dbg !1982
  %46 = icmp eq i32 %45, 0, !dbg !1983
  %47 = icmp eq i32 %3, 0
  %48 = select i1 %46, i1 true, i1 %47, !dbg !1984
  br i1 %48, label %52, label %49, !dbg !1984

49:                                               ; preds = %43
  %50 = icmp sge i32 %5, %3, !dbg !1985
  %51 = zext i1 %50 to i32, !dbg !1932
  br label %52, !dbg !1932

52:                                               ; preds = %49, %43, %39, %35, %34
  %53 = phi i32 [ 0, %43 ], [ %51, %49 ], [ 0, %35 ], [ 0, %39 ], [ 0, %34 ], !dbg !1932
  ret i32 %53, !dbg !1987
}

; Function Attrs: noimplicitfloat
declare !dbg !1988 dso_local i32 @BtlCharApi_GetTransformCost(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1989 dso_local i32 @BtlSide_GetBlast(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1990 dso_local i32 @BtlCharApi_GetHp(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1991 dso_local i32 @BtlCharApi_GetHpMax(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1992 dso_local i32 @BtlCharApi_GetUnk1290(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1993 dso_local i32 @BtlCharApi_IsChangingForm(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1994 dso_local i32 @BtlCharApi_CanTransform(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiSense_CheckBit57(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !1995 {
    #dbg_value(ptr %0, !1997, !DIExpression(), !2002)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !2003
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2004
    #dbg_value(ptr addrspace(271) %3, !1998, !DIExpression(), !2002)
  %4 = load i32, ptr %0, align 8, !dbg !2005
  %5 = tail call i32 @BtlCharApi_GetHp(i32 noundef %4) #9, !dbg !2006
    #dbg_value(i32 %5, !1999, !DIExpression(), !2002)
  %6 = sitofp i32 %5 to float, !dbg !2007
  %7 = load i32, ptr %0, align 8, !dbg !2008
  %8 = tail call i32 @BtlCharApi_GetHpMax(i32 noundef %7) #9, !dbg !2009
  %9 = sitofp i32 %8 to float, !dbg !2010
  %10 = fdiv float %6, %9, !dbg !2011
    #dbg_value(float %10, !2000, !DIExpression(), !2002)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2012
  %12 = load i32, ptr %11, align 8, !dbg !2012
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !2013
  %14 = load ptr addrspace(271), ptr %13, align 8, !dbg !2013
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 15, !dbg !2014
  %16 = load i8, ptr addrspace(271) %15, align 1, !dbg !2014
  %17 = sext i8 %16 to i32, !dbg !2015
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 263, !dbg !2016
  %19 = load i8, ptr addrspace(271) %18, align 1, !dbg !2016
  %20 = sext i8 %19 to i32, !dbg !2017
  %21 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %12, i32 noundef %17, i32 noundef %20) #9, !dbg !2018
  %22 = add nsw i32 %21, 20, !dbg !2019
    #dbg_value(i32 %22, !2001, !DIExpression(), !2002)
  %23 = load i32, ptr %0, align 8, !dbg !2020
  %24 = tail call i32 @BtlCharApi_IsChangingForm(i32 noundef %23) #9, !dbg !2022
  %25 = icmp eq i32 %24, 0, !dbg !2023
  br i1 %25, label %28, label %26, !dbg !2024

26:                                               ; preds = %1
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 28, !dbg !2025
  store i32 600, ptr addrspace(271) %27, align 4, !dbg !2027
  br label %42, !dbg !2028

28:                                               ; preds = %1
  %29 = load i32, ptr %0, align 8, !dbg !2029
  %30 = tail call i32 @BtlCharApi_CanFuse(i32 noundef %29) #9, !dbg !2031
  %31 = icmp eq i32 %30, 0, !dbg !2032
  br i1 %31, label %42, label %32, !dbg !2033

32:                                               ; preds = %28
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 28, !dbg !2034
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !2036
  %35 = add nsw i32 %34, -1, !dbg !2037
  store i32 %35, ptr addrspace(271) %33, align 4, !dbg !2038
  %36 = icmp sgt i32 %34, 1, !dbg !2039
  br i1 %36, label %42, label %37, !dbg !2040

37:                                               ; preds = %32
  store i32 -1, ptr addrspace(271) %33, align 4, !dbg !2041
  %38 = sitofp i32 %22 to float, !dbg !2042
  %39 = fmul float %10, 1.000000e+02, !dbg !2044
  %40 = fcmp ule float %39, %38, !dbg !2045
  %41 = zext i1 %40 to i32, !dbg !2002
  br label %42, !dbg !2002

42:                                               ; preds = %37, %32, %28, %26
  %43 = phi i32 [ 0, %26 ], [ 0, %28 ], [ %41, %37 ], [ 0, %32 ], !dbg !2002
  ret i32 %43, !dbg !2046
}

; Function Attrs: noimplicitfloat
declare !dbg !2047 dso_local i32 @BtlCharApi_CanFuse(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiSense_CheckBit58(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !2048 {
    #dbg_value(ptr %0, !2050, !DIExpression(), !2059)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !2060
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2061
    #dbg_value(ptr addrspace(271) %3, !2051, !DIExpression(), !2059)
  %4 = load i32, ptr %0, align 8, !dbg !2062
  %5 = tail call i32 @BtlCharApi_GetHp(i32 noundef %4) #9, !dbg !2063
    #dbg_value(i32 %5, !2052, !DIExpression(), !2059)
  %6 = load i32, ptr %0, align 8, !dbg !2064
  %7 = tail call i32 @BtlSide_GetKi(i32 noundef %6) #9, !dbg !2065
    #dbg_value(i32 %7, !2053, !DIExpression(), !2059)
  %8 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2066
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 8, !dbg !2067
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 200, !dbg !2068
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2069
  %12 = load i32, ptr %11, align 4, !dbg !2069
  %13 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %10, i32 %12, !dbg !2066
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !2070
    #dbg_value(ptr addrspace(271) %14, !2054, !DIExpression(), !2059)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2071
  %16 = load i32, ptr %15, align 8, !dbg !2071
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 685, !dbg !2072
  %18 = load i8, ptr addrspace(271) %17, align 1, !dbg !2072
  %19 = zext i8 %18 to i32, !dbg !2072
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 1389, !dbg !2073
  %21 = load i8, ptr addrspace(271) %20, align 1, !dbg !2073
  %22 = zext i8 %21 to i32, !dbg !2073
  %23 = tail call i32 @BtlAi_ScaleByLevel(i32 noundef %16, i32 noundef %19, i32 noundef %22) #9, !dbg !2074
    #dbg_value(i32 %23, !2055, !DIExpression(), !2059)
  %24 = load i32, ptr %0, align 8, !dbg !2075
  %25 = tail call i32 @BtlSide_IsPoweredUp(i32 noundef %24) #9, !dbg !2077
  %26 = icmp eq i32 %25, 0, !dbg !2078
  br i1 %26, label %27, label %53, !dbg !2079

27:                                               ; preds = %1
  %28 = load i32, ptr %0, align 8, !dbg !2080
  %29 = tail call i32 @BtlCharApi_CanSwitch(i32 noundef %28) #9, !dbg !2082
  %30 = icmp eq i32 %29, 0, !dbg !2083
  br i1 %30, label %53, label %31, !dbg !2084

31:                                               ; preds = %27
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !2085
  %33 = load i32, ptr addrspace(271) %32, align 8, !dbg !2087
  %34 = add nsw i32 %33, -1, !dbg !2088
  store i32 %34, ptr addrspace(271) %32, align 8, !dbg !2089
  %35 = icmp sgt i32 %33, 1, !dbg !2090
  br i1 %35, label %53, label %36, !dbg !2091

36:                                               ; preds = %31
  store i32 -1, ptr addrspace(271) %32, align 8, !dbg !2092
  %37 = load i32, ptr %0, align 8, !dbg !2093
  %38 = tail call i32 @BtlCharApi_GetHpMax(i32 noundef %37) #9, !dbg !2094
    #dbg_value(i32 %38, !2056, !DIExpression(), !2059)
  %39 = sitofp i32 %5 to float, !dbg !2095
  %40 = sitofp i32 %38 to float, !dbg !2096
  %41 = fdiv float %39, %40, !dbg !2097
    #dbg_value(float %41, !2058, !DIExpression(), !2059)
  %42 = fsub float 1.000000e+00, %41, !dbg !2098
  %43 = fmul float %42, 7.000000e+01, !dbg !2099
  %44 = fptosi float %43 to i32, !dbg !2100
    #dbg_value(i32 %44, !2057, !DIExpression(), !2059)
  %45 = sitofp i32 %7 to float, !dbg !2101
  %46 = fdiv float %45, 1.000000e+05, !dbg !2102
    #dbg_value(float %46, !2058, !DIExpression(), !2059)
  %47 = fsub float 1.000000e+00, %46, !dbg !2103
  %48 = fmul float %47, 3.000000e+01, !dbg !2104
  %49 = fptosi float %48 to i32, !dbg !2105
  %50 = add nsw i32 %44, %49, !dbg !2106
    #dbg_value(i32 %50, !2057, !DIExpression(), !2059)
  %51 = icmp sge i32 %50, %23, !dbg !2107
  %52 = zext i1 %51 to i32, !dbg !2059
  br label %53, !dbg !2059

53:                                               ; preds = %36, %31, %27, %1
  %54 = phi i32 [ 0, %1 ], [ 0, %27 ], [ %52, %36 ], [ 0, %31 ], !dbg !2059
  ret i32 %54, !dbg !2109
}

; Function Attrs: noimplicitfloat
declare !dbg !2110 dso_local i32 @BtlSide_GetKi(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2111 dso_local i32 @BtlSide_IsPoweredUp(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2112 dso_local i32 @BtlCharApi_CanSwitch(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiSense_CheckBit60(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2113 {
    #dbg_value(ptr %0, !2115, !DIExpression(), !2116)
  %2 = load i32, ptr %0, align 8, !dbg !2117
  %3 = tail call i32 @BtlCharApi_GetArmorBreakLevel(i32 noundef %2) #9, !dbg !2119
  %4 = icmp sgt i32 %3, 3, !dbg !2120
  %5 = zext i1 %4 to i32, !dbg !2116
  ret i32 %5, !dbg !2121
}

; Function Attrs: noimplicitfloat
declare !dbg !2122 dso_local i32 @BtlCharApi_GetArmorBreakLevel(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiSense_CheckBit61(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2123 {
    #dbg_value(ptr %0, !2125, !DIExpression(), !2126)
  %2 = load i32, ptr %0, align 8, !dbg !2127
  %3 = sext i32 %2 to i64, !dbg !2128
  %4 = getelementptr inbounds i32, ptr @gPortTarget, i64 %3, !dbg !2128
  %5 = load i32, ptr %4, align 4, !dbg !2128
  %6 = tail call i32 @BtlCharApi_GetParamByte2(i32 noundef %5) #9, !dbg !2129
  %7 = icmp eq i32 %6, 4, !dbg !2130
  %8 = zext i1 %7 to i32, !dbg !2131
  ret i32 %8, !dbg !2132
}

; Function Attrs: noimplicitfloat
declare !dbg !2133 dso_local i32 @BtlCharApi_GetParamByte2(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiSense_IsBehindOpponent(ptr noundef %0) local_unnamed_addr #0 !dbg !2134 {
  %2 = alloca %struct.AiActVec, align 8, !DIAssignID !2142
    #dbg_assign(i1 poison, !2137, !DIExpression(), !2142, ptr %2, !DIExpression(), !2143)
  %3 = alloca %struct.AiActVec, align 8, !DIAssignID !2144
    #dbg_assign(i1 poison, !2138, !DIExpression(), !2144, ptr %3, !DIExpression(), !2143)
  %4 = alloca %struct.AiActVec, align 8, !DIAssignID !2145
    #dbg_assign(i1 poison, !2139, !DIExpression(), !2145, ptr %4, !DIExpression(), !2143)
  %5 = alloca %struct.AiActVec, align 8, !DIAssignID !2146
    #dbg_assign(i1 poison, !2140, !DIExpression(), !2146, ptr %5, !DIExpression(), !2143)
  %6 = alloca %struct.AiActVec, align 8, !DIAssignID !2147
    #dbg_assign(i1 poison, !2141, !DIExpression(), !2147, ptr %6, !DIExpression(), !2143)
    #dbg_value(ptr %0, !2136, !DIExpression(), !2143)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !2148
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !2149
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !2150
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !2151
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !2152
  %7 = load i32, ptr %0, align 8, !dbg !2153
  %8 = icmp ugt i32 %7, 15, !dbg !2155
  br i1 %8, label %14, label %9, !dbg !2156

9:                                                ; preds = %1
  %10 = zext nneg i32 %7 to i64, !dbg !2157
  %11 = getelementptr inbounds nuw i32, ptr @gPortTarget, i64 %10, !dbg !2157
  %12 = load i32, ptr %11, align 4, !dbg !2157
  %13 = icmp ugt i32 %12, 15, !dbg !2158
  br i1 %13, label %14, label %25, !dbg !2159

14:                                               ; preds = %9, %1
  %15 = phi i32 [ -1, %1 ], [ %12, %9 ], !dbg !2160
  %16 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2162
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 16, !dbg !2163
  %18 = ptrtoint ptr %0 to i64, !dbg !2164
  %19 = ptrtoint ptr addrspace(271) %17 to i32, !dbg !2164
  %20 = zext i32 %19 to i64, !dbg !2164
  %21 = sub i64 %18, %20, !dbg !2164
  %22 = sdiv exact i64 %21, 1312, !dbg !2164
  %23 = trunc i64 %22 to i32, !dbg !2165
  %24 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortTarget, i64 8), align 4, !dbg !2166
  tail call void @Port_Dbg3(ptr noundef nonnull @.str, i32 noundef %7, i32 noundef %15, i32 noundef %23, i32 noundef %24) #9, !dbg !2167
  br label %42, !dbg !2168

25:                                               ; preds = %9
  call void @BtlCharApi_GetRot(i32 noundef %12, ptr noundef nonnull %2) #9, !dbg !2169
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2170
  %27 = load float, ptr %26, align 4, !dbg !2170
  %28 = call float @Port_sinf(float noundef %27) #9, !dbg !2171
  store float %28, ptr %3, align 8, !dbg !2172, !DIAssignID !2173
    #dbg_assign(float %28, !2138, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2173, ptr %3, !DIExpression(), !2143)
  %29 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2174
  store float 0.000000e+00, ptr %29, align 4, !dbg !2175, !DIAssignID !2176
    #dbg_assign(float 0.000000e+00, !2138, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2176, ptr %29, !DIExpression(), !2143)
  %30 = load float, ptr %26, align 4, !dbg !2177
  %31 = call float @Port_cosf(float noundef %30) #9, !dbg !2178
  %32 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !2179
  store float %31, ptr %32, align 8, !dbg !2180, !DIAssignID !2181
    #dbg_assign(float %31, !2138, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2181, ptr %32, !DIExpression(), !2143)
  %33 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !2182
  store float 0.000000e+00, ptr %33, align 4, !dbg !2183, !DIAssignID !2184
    #dbg_assign(float 0.000000e+00, !2138, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2184, ptr %33, !DIExpression(), !2143)
  call void @Vec3_Normalize(ptr noundef nonnull %3, ptr noundef nonnull %3) #9, !dbg !2185
  %34 = load i32, ptr %0, align 8, !dbg !2186
  call void @BtlCharApi_GetPos(i32 noundef %34, ptr noundef nonnull %4) #9, !dbg !2187
  %35 = load i32, ptr %0, align 8, !dbg !2188
  %36 = sext i32 %35 to i64, !dbg !2189
  %37 = getelementptr inbounds i32, ptr @gPortTarget, i64 %36, !dbg !2189
  %38 = load i32, ptr %37, align 4, !dbg !2189
  call void @BtlCharApi_GetPos(i32 noundef %38, ptr noundef nonnull %5) #9, !dbg !2190
  call void @Vec3_Sub(ptr noundef nonnull %2, ptr noundef nonnull %5, ptr noundef nonnull %4) #9, !dbg !2191
  store float 0.000000e+00, ptr %26, align 4, !dbg !2192, !DIAssignID !2193
    #dbg_assign(float 0.000000e+00, !2137, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2193, ptr %26, !DIExpression(), !2143)
  call void @Vec3_Normalize(ptr noundef nonnull %6, ptr noundef nonnull %2) #9, !dbg !2194
  %39 = call float @Vec3_Dot(ptr noundef nonnull %3, ptr noundef nonnull %6) #9, !dbg !2195
  %40 = fcmp ogt float %39, 0.000000e+00, !dbg !2197
  %41 = zext i1 %40 to i32, !dbg !2143
  br label %42, !dbg !2143

42:                                               ; preds = %25, %14
  %43 = phi i32 [ 0, %14 ], [ %41, %25 ], !dbg !2143
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !2198
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !2198
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !2198
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !2198
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !2198
  ret i32 %43, !dbg !2199
}

; Function Attrs: noimplicitfloat
declare !dbg !2200 dso_local void @Port_Dbg3(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2205 dso_local void @BtlCharApi_GetRot(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2206 dso_local float @Port_sinf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2209 dso_local float @Port_cosf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2210 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2213 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiSense_CheckBit32(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2216 {
    #dbg_value(ptr %0, !2218, !DIExpression(), !2228)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !2229
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2230
    #dbg_value(ptr addrspace(271) %3, !2219, !DIExpression(), !2228)
  %4 = load i32, ptr %0, align 8, !dbg !2231
  %5 = sext i32 %4 to i64, !dbg !2232
  %6 = getelementptr inbounds i32, ptr @gPortTarget, i64 %5, !dbg !2232
  %7 = load i32, ptr %6, align 4, !dbg !2232
  %8 = tail call float @BtlCharApi_GetTechniqueProgress(i32 noundef %7) #9, !dbg !2233
    #dbg_value(float %8, !2220, !DIExpression(), !2228)
  %9 = load i32, ptr %0, align 8, !dbg !2234
  %10 = sext i32 %9 to i64, !dbg !2235
  %11 = getelementptr inbounds i32, ptr @gPortTarget, i64 %10, !dbg !2235
  %12 = load i32, ptr %11, align 4, !dbg !2235
  %13 = tail call i32 @BtlCharApi_GetAttackAttr(i32 noundef %12) #9, !dbg !2236
    #dbg_value(i32 %13, !2221, !DIExpression(), !2228)
  %14 = load i32, ptr %0, align 8, !dbg !2237
  %15 = tail call i32 @BtlCharApi_GetOppSkillKind(i32 noundef %14) #9, !dbg !2238
    #dbg_value(i32 %15, !2222, !DIExpression(), !2228)
  %16 = load i32, ptr %0, align 8, !dbg !2239
  %17 = tail call i32 @BtlCharApi_GetOppMoveKind(i32 noundef %16) #9, !dbg !2240
    #dbg_value(i32 %17, !2223, !DIExpression(), !2228)
  %18 = load i32, ptr %0, align 8, !dbg !2241
  %19 = tail call float @BtlCharApi_GetRadius(i32 noundef %18) #9, !dbg !2242
    #dbg_value(float %19, !2224, !DIExpression(), !2228)
  %20 = load i32, ptr %0, align 8, !dbg !2243
  %21 = sext i32 %20 to i64, !dbg !2244
  %22 = getelementptr inbounds i32, ptr @gPortTarget, i64 %21, !dbg !2244
  %23 = load i32, ptr %22, align 4, !dbg !2244
  %24 = tail call float @BtlCharApi_GetSpeed(i32 noundef %23) #9, !dbg !2245
    #dbg_value(float %24, !2225, !DIExpression(), !2228)
  %25 = load i32, ptr %0, align 8, !dbg !2246
  %26 = tail call i32 @BtlCharApi_IsUnk106CLow(i32 noundef %25) #9, !dbg !2247
    #dbg_value(i32 %26, !2226, !DIExpression(), !2228)
  switch i32 %15, label %37 [
    i32 5, label %27
    i32 2, label %27
    i32 1, label %27
    i32 6, label %33
    i32 4, label %33
    i32 3, label %33
  ], !dbg !2248

27:                                               ; preds = %1, %1, %1
  %28 = fadd float %19, %24, !dbg !2250
  %29 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2253
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 4, !dbg !2254
  %31 = load float, ptr addrspace(271) %30, align 4, !dbg !2254
  %32 = fcmp olt float %28, %31, !dbg !2255
  br i1 %32, label %58, label %50, !dbg !2256

33:                                               ; preds = %1, %1, %1
  %34 = load i32, ptr %0, align 8, !dbg !2257
  %35 = tail call i32 @BtlCharApi_FindIncomingBlast(i32 noundef %34, i32 noundef 2) #9, !dbg !2261
  %36 = icmp eq i32 %35, -1, !dbg !2262
  br i1 %36, label %58, label %50, !dbg !2263

37:                                               ; preds = %1
  %38 = icmp eq i32 %17, 0, !dbg !2264
  br i1 %38, label %39, label %43, !dbg !2266

39:                                               ; preds = %37
  %40 = load i32, ptr %0, align 8, !dbg !2267
  %41 = tail call i32 @BtlCharApi_FindIncomingBlast(i32 noundef %40, i32 noundef 3) #9, !dbg !2270
  %42 = icmp eq i32 %41, -1, !dbg !2271
  br i1 %42, label %58, label %50, !dbg !2272

43:                                               ; preds = %37
  %44 = and i32 %13, 1, !dbg !2273
  %45 = icmp eq i32 %44, 0, !dbg !2276
  br i1 %45, label %58, label %46, !dbg !2277

46:                                               ; preds = %43
  %47 = fcmp olt float %8, 1.000000e+00, !dbg !2278
  %48 = fcmp oge float %8, 3.000000e+00
  %49 = or i1 %47, %48, !dbg !2280
  br i1 %49, label %58, label %50, !dbg !2280

50:                                               ; preds = %33, %46, %39, %27
  %51 = icmp ne i32 %26, 0, !dbg !2281
    #dbg_value(i1 %51, !2227, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2228)
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !2282
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !2282
  %54 = and i32 %53, 64, !dbg !2284
  %55 = icmp eq i32 %54, 0, !dbg !2285
  %56 = select i1 %55, i1 %51, i1 false, !dbg !2286
  %57 = zext i1 %56 to i32, !dbg !2286
    #dbg_value(i32 %57, !2227, !DIExpression(), !2228)
  br label %58, !dbg !2287

58:                                               ; preds = %46, %43, %39, %33, %27, %50
  %59 = phi i32 [ 0, %39 ], [ %57, %50 ], [ 0, %27 ], [ 0, %33 ], [ 0, %43 ], [ 0, %46 ], !dbg !2228
  ret i32 %59, !dbg !2288
}

; Function Attrs: noimplicitfloat
declare !dbg !2289 dso_local float @BtlCharApi_GetTechniqueProgress(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2290 dso_local i32 @BtlCharApi_GetAttackAttr(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2293 dso_local i32 @BtlCharApi_GetOppSkillKind(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2294 dso_local i32 @BtlCharApi_GetOppMoveKind(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2295 dso_local float @BtlCharApi_GetSpeed(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2296 dso_local i32 @BtlCharApi_IsUnk106CLow(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2297 dso_local i32 @BtlCharApi_FindIncomingBlast(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiSense_CheckSwitch(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2300 {
    #dbg_value(ptr %0, !2302, !DIExpression(), !2304)
  %2 = load i32, ptr %0, align 8, !dbg !2305
  %3 = tail call i32 @BtlCharApi_GetPromptButtons(i32 noundef %2) #9, !dbg !2306
  %4 = icmp ne i32 %3, 0, !dbg !2307
    #dbg_value(i1 %4, !2303, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2304)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 724, !dbg !2308
  %6 = load i32, ptr %5, align 4, !dbg !2308
  %7 = and i32 %6, 65536, !dbg !2310
  %8 = icmp eq i32 %7, 0, !dbg !2311
  %9 = select i1 %8, i1 %4, i1 false, !dbg !2312
  %10 = zext i1 %9 to i32, !dbg !2312
    #dbg_value(i32 %10, !2303, !DIExpression(), !2304)
  ret i32 %10, !dbg !2313
}

; Function Attrs: noimplicitfloat
declare !dbg !2314 dso_local i32 @BtlCharApi_GetPromptButtons(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 3) i32 @BtlAiSense_CheckAct10(ptr noundef readonly captures(none) %0) local_unnamed_addr #7 !dbg !2315 {
    #dbg_value(ptr %0, !2317, !DIExpression(), !2321)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !2322
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2323
    #dbg_value(ptr addrspace(271) %3, !2318, !DIExpression(), !2321)
    #dbg_value(ptr addrspace(271) poison, !2319, !DIExpression(), !2321)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !2324
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2325
    #dbg_value(ptr addrspace(271) %5, !2320, !DIExpression(), !2321)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !2326
  %7 = load i32, ptr %6, align 4, !dbg !2326
  %8 = icmp eq i32 %7, 0, !dbg !2328
  br i1 %8, label %27, label %9, !dbg !2329

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !2330
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !2331
    #dbg_value(ptr addrspace(271) %11, !2319, !DIExpression(), !2321)
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !2332
  %13 = icmp eq i32 %12, 10, !dbg !2333
  br i1 %13, label %14, label %27, !dbg !2334

14:                                               ; preds = %9
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 36, !dbg !2335
  %16 = load float, ptr addrspace(271) %15, align 4, !dbg !2335
  %17 = fmul float %16, 5.000000e-01, !dbg !2337
  %18 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2338
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !2339
  %20 = load float, ptr addrspace(271) %19, align 4, !dbg !2339
  %21 = fcmp ogt float %17, %20, !dbg !2340
  br i1 %21, label %22, label %26, !dbg !2341

22:                                               ; preds = %14
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !2342
  %24 = load float, ptr addrspace(271) %23, align 4, !dbg !2342
  %25 = fcmp ogt float %20, %24, !dbg !2345
  br i1 %25, label %27, label %26, !dbg !2346

26:                                               ; preds = %22, %14
  br label %27, !dbg !2347

27:                                               ; preds = %22, %1, %9, %26
  %28 = phi i32 [ 1, %26 ], [ 0, %1 ], [ 0, %9 ], [ 2, %22 ], !dbg !2321
  ret i32 %28, !dbg !2348
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlAiSense_Basic(ptr noundef %0) local_unnamed_addr #0 !dbg !2349 {
    #dbg_value(ptr %0, !2351, !DIExpression(), !2360)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !2361
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2362
    #dbg_value(ptr addrspace(271) %3, !2352, !DIExpression(), !2360)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !2363
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2364
    #dbg_value(ptr addrspace(271) %5, !2353, !DIExpression(), !2360)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2365
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !2366
    #dbg_value(ptr addrspace(271) %7, !2354, !DIExpression(), !2360)
  %8 = tail call i32 @BtlSeq_GetState() #9, !dbg !2367
    #dbg_value(i32 %8, !2355, !DIExpression(), !2360)
  %9 = load i32, ptr %0, align 8, !dbg !2368
  %10 = tail call i32 @BtlSide_GetKi(i32 noundef %9) #9, !dbg !2369
  %11 = sitofp i32 %10 to float, !dbg !2370
  %12 = fdiv float %11, 1.000000e+05, !dbg !2371
    #dbg_value(float %12, !2356, !DIExpression(), !2360)
  %13 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2372
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 8, !dbg !2373
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 164, !dbg !2374
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !2375
    #dbg_value(ptr addrspace(271) %16, !2357, !DIExpression(), !2360)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 904, !dbg !2376
  %18 = load i32, ptr %0, align 8, !dbg !2377
  %19 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %18) #9, !dbg !2378
  %20 = getelementptr inbounds i8, ptr addrspace(271) %17, i32 %19, !dbg !2379
  %21 = load i8, ptr addrspace(271) %20, align 1, !dbg !2380
    #dbg_value(i8 %21, !2358, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !2360)
  switch i32 %8, label %27 [
    i32 3, label %23
    i32 2, label %22
  ], !dbg !2381

22:                                               ; preds = %1
  br label %23, !dbg !2383

23:                                               ; preds = %1, %22
  %24 = phi i64 [ 4, %22 ], [ 2, %1 ]
  %25 = load i64, ptr addrspace(271) %3, align 8, !dbg !2386
  %26 = or i64 %25, %24, !dbg !2386
  store i64 %26, ptr addrspace(271) %3, align 8, !dbg !2386
  br label %27, !dbg !2387

27:                                               ; preds = %23, %1
  %28 = load i32, ptr %0, align 8, !dbg !2387
  %29 = tail call i32 @BtlCharApi_TestFlag05(i32 noundef %28) #9, !dbg !2389
  %30 = icmp eq i32 %29, 0, !dbg !2390
  br i1 %30, label %31, label %34, !dbg !2391

31:                                               ; preds = %27
  %32 = load i64, ptr addrspace(271) %3, align 8, !dbg !2392
  %33 = or i64 %32, 8, !dbg !2394
  store i64 %33, ptr addrspace(271) %3, align 8, !dbg !2395
  br label %34, !dbg !2396

34:                                               ; preds = %31, %27
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !2397
  %36 = load float, ptr addrspace(271) %35, align 4, !dbg !2397
  %37 = load i32, ptr %0, align 8, !dbg !2399
  %38 = tail call float @BtlCharApi_GetRadius(i32 noundef %37) #9, !dbg !2400
  %39 = fmul float %38, 2.000000e+00, !dbg !2401
  %40 = fadd float %36, %39, !dbg !2402
  %41 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2403
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 4, !dbg !2404
  %43 = load float, ptr addrspace(271) %42, align 4, !dbg !2404
  %44 = fcmp ogt float %40, %43, !dbg !2405
  br i1 %44, label %45, label %48, !dbg !2406

45:                                               ; preds = %34
  %46 = load i64, ptr addrspace(271) %3, align 8, !dbg !2407
  %47 = or i64 %46, 16, !dbg !2409
  br label %64, !dbg !2410

48:                                               ; preds = %34
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !2411
  %50 = load float, ptr addrspace(271) %49, align 8, !dbg !2411
  %51 = load i32, ptr %0, align 8, !dbg !2413
  %52 = tail call float @BtlCharApi_GetRadius(i32 noundef %51) #9, !dbg !2414
  %53 = fmul float %52, 2.000000e+00, !dbg !2415
  %54 = fadd float %50, %53, !dbg !2416
  %55 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2417
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 4, !dbg !2418
  %57 = load float, ptr addrspace(271) %56, align 4, !dbg !2418
  %58 = fcmp ogt float %54, %57, !dbg !2419
  %59 = load i64, ptr addrspace(271) %3, align 8, !dbg !2420
  br i1 %58, label %60, label %62, !dbg !2421

60:                                               ; preds = %48
  %61 = or i64 %59, 32, !dbg !2422
  br label %64, !dbg !2424

62:                                               ; preds = %48
  %63 = or i64 %59, 64, !dbg !2425
  br label %64

64:                                               ; preds = %60, %62, %45
  %65 = phi i64 [ %61, %60 ], [ %63, %62 ], [ %47, %45 ]
  store i64 %65, ptr addrspace(271) %3, align 8, !dbg !2427
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !2428
  %67 = load i32, ptr addrspace(271) %66, align 4, !dbg !2429
  %68 = or i32 %67, 1, !dbg !2430
  store i32 %68, ptr addrspace(271) %66, align 4, !dbg !2431
  %69 = tail call i32 @BtlAiSense_IsBehindOpponent(ptr noundef nonnull %0) #11, !dbg !2432
  %70 = icmp eq i32 %69, 0, !dbg !2434
  br i1 %70, label %78, label %71, !dbg !2435

71:                                               ; preds = %64
  %72 = load i64, ptr addrspace(271) %3, align 8, !dbg !2436
  %73 = and i64 %72, 16, !dbg !2437
  %74 = icmp eq i64 %73, 0, !dbg !2438
  br i1 %74, label %78, label %75, !dbg !2439

75:                                               ; preds = %71
  %76 = load i32, ptr addrspace(271) %66, align 4, !dbg !2440
  %77 = and i32 %76, -2, !dbg !2442
  store i32 %77, ptr addrspace(271) %66, align 4, !dbg !2443
  br label %78, !dbg !2444

78:                                               ; preds = %75, %71, %64
  %79 = fmul float %12, 1.000000e+02, !dbg !2445
  %80 = fcmp olt float %79, 2.000000e+01, !dbg !2447
  br i1 %80, label %81, label %84, !dbg !2448

81:                                               ; preds = %78
  %82 = load i64, ptr addrspace(271) %3, align 8, !dbg !2449
  %83 = or i64 %82, 36028797018963968, !dbg !2451
  br label %96, !dbg !2452

84:                                               ; preds = %78
  %85 = fcmp olt float %79, 6.000000e+01, !dbg !2453
  br i1 %85, label %86, label %89, !dbg !2455

86:                                               ; preds = %84
  %87 = load i64, ptr addrspace(271) %3, align 8, !dbg !2456
  %88 = or i64 %87, 18014398509481984, !dbg !2458
  br label %96, !dbg !2459

89:                                               ; preds = %84
  %90 = fcmp olt float %79, 1.000000e+02, !dbg !2460
  %91 = load i64, ptr addrspace(271) %3, align 8, !dbg !2462
  br i1 %90, label %92, label %94, !dbg !2463

92:                                               ; preds = %89
  %93 = or i64 %91, 9007199254740992, !dbg !2464
  br label %96, !dbg !2466

94:                                               ; preds = %89
  %95 = or i64 %91, 4503599627370496, !dbg !2467
  br label %96

96:                                               ; preds = %86, %94, %92, %81
  %97 = phi i64 [ %88, %86 ], [ %95, %94 ], [ %93, %92 ], [ %83, %81 ]
  store i64 %97, ptr addrspace(271) %3, align 8, !dbg !2469
  %98 = tail call i32 @BtlAiSense_CheckBit56(ptr noundef nonnull %0) #11, !dbg !2470
  %99 = icmp eq i32 %98, 0, !dbg !2472
  br i1 %99, label %103, label %100, !dbg !2473

100:                                              ; preds = %96
  %101 = load i64, ptr addrspace(271) %3, align 8, !dbg !2474
  %102 = or i64 %101, 72057594037927936, !dbg !2476
  store i64 %102, ptr addrspace(271) %3, align 8, !dbg !2477
  br label %103, !dbg !2478

103:                                              ; preds = %100, %96
  %104 = tail call i32 @BtlAiSense_CheckBit57(ptr noundef nonnull %0) #11, !dbg !2479
  %105 = icmp eq i32 %104, 0, !dbg !2481
  br i1 %105, label %109, label %106, !dbg !2482

106:                                              ; preds = %103
  %107 = load i64, ptr addrspace(271) %3, align 8, !dbg !2483
  %108 = or i64 %107, 144115188075855872, !dbg !2485
  store i64 %108, ptr addrspace(271) %3, align 8, !dbg !2486
  br label %109, !dbg !2487

109:                                              ; preds = %106, %103
  %110 = tail call i32 @BtlAiSense_CheckBit58(ptr noundef nonnull %0) #11, !dbg !2488
  %111 = icmp eq i32 %110, 0, !dbg !2490
  br i1 %111, label %115, label %112, !dbg !2491

112:                                              ; preds = %109
  %113 = load i64, ptr addrspace(271) %3, align 8, !dbg !2492
  %114 = or i64 %113, 288230376151711744, !dbg !2494
  store i64 %114, ptr addrspace(271) %3, align 8, !dbg !2495
  br label %115, !dbg !2496

115:                                              ; preds = %112, %109
    #dbg_value(ptr %0, !2115, !DIExpression(), !2497)
  %116 = load i32, ptr %0, align 8, !dbg !2500
  %117 = tail call i32 @BtlCharApi_GetArmorBreakLevel(i32 noundef %116) #9, !dbg !2501
  %118 = icmp slt i32 %117, 4, !dbg !2502
  br i1 %118, label %122, label %119, !dbg !2503

119:                                              ; preds = %115
  %120 = load i64, ptr addrspace(271) %3, align 8, !dbg !2504
  %121 = or i64 %120, 1152921504606846976, !dbg !2506
  store i64 %121, ptr addrspace(271) %3, align 8, !dbg !2507
  br label %122, !dbg !2508

122:                                              ; preds = %119, %115
    #dbg_value(ptr %0, !2125, !DIExpression(), !2509)
  %123 = load i32, ptr %0, align 8, !dbg !2512
  %124 = sext i32 %123 to i64, !dbg !2513
  %125 = getelementptr inbounds i32, ptr @gPortTarget, i64 %124, !dbg !2513
  %126 = load i32, ptr %125, align 4, !dbg !2513
  %127 = tail call i32 @BtlCharApi_GetParamByte2(i32 noundef %126) #9, !dbg !2514
  %128 = icmp eq i32 %127, 4, !dbg !2515
  br i1 %128, label %129, label %132, !dbg !2516

129:                                              ; preds = %122
  %130 = load i64, ptr addrspace(271) %3, align 8, !dbg !2517
  %131 = or i64 %130, 2305843009213693952, !dbg !2519
  store i64 %131, ptr addrspace(271) %3, align 8, !dbg !2520
  br label %132, !dbg !2521

132:                                              ; preds = %129, %122
  %133 = icmp eq i8 %21, 32, !dbg !2522
  br i1 %133, label %134, label %137, !dbg !2524

134:                                              ; preds = %132
  %135 = load i64, ptr addrspace(271) %3, align 8, !dbg !2525
  %136 = or i64 %135, 2097152, !dbg !2527
  store i64 %136, ptr addrspace(271) %3, align 8, !dbg !2528
  br label %137, !dbg !2529

137:                                              ; preds = %134, %132
  %138 = load i32, ptr %0, align 8, !dbg !2530
  %139 = tail call i32 @BtlCharApi_IsInClashA(i32 noundef %138) #9, !dbg !2532
  %140 = icmp eq i32 %139, 0, !dbg !2533
  br i1 %140, label %144, label %141, !dbg !2534

141:                                              ; preds = %137
  %142 = load i64, ptr addrspace(271) %3, align 8, !dbg !2535
  %143 = or i64 %142, 4194304, !dbg !2537
  store i64 %143, ptr addrspace(271) %3, align 8, !dbg !2538
  br label %144, !dbg !2539

144:                                              ; preds = %141, %137
  %145 = load i32, ptr addrspace(271) %7, align 4, !dbg !2540
  %146 = and i32 %145, 128, !dbg !2542
  %147 = icmp eq i32 %146, 0, !dbg !2543
  br i1 %147, label %151, label %148, !dbg !2544

148:                                              ; preds = %144
  %149 = load i64, ptr addrspace(271) %3, align 8, !dbg !2545
  %150 = or i64 %149, 576460752303423488, !dbg !2547
  store i64 %150, ptr addrspace(271) %3, align 8, !dbg !2548
  br label %151, !dbg !2549

151:                                              ; preds = %148, %144
  %152 = tail call i32 @BtlAiSense_CheckBit32(ptr noundef nonnull %0) #11, !dbg !2550
  %153 = icmp eq i32 %152, 0, !dbg !2552
  br i1 %153, label %157, label %154, !dbg !2553

154:                                              ; preds = %151
  %155 = load i64, ptr addrspace(271) %3, align 8, !dbg !2554
  %156 = or i64 %155, 4294967296, !dbg !2556
  store i64 %156, ptr addrspace(271) %3, align 8, !dbg !2557
  br label %157, !dbg !2558

157:                                              ; preds = %154, %151
    #dbg_value(ptr %0, !2302, !DIExpression(), !2559)
  %158 = load i32, ptr %0, align 8, !dbg !2562
  %159 = tail call i32 @BtlCharApi_GetPromptButtons(i32 noundef %158) #9, !dbg !2563
  %160 = icmp eq i32 %159, 0, !dbg !2564
    #dbg_value(i1 %160, !2303, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2559)
  %161 = getelementptr inbounds nuw i8, ptr %0, i64 724, !dbg !2565
  %162 = load i32, ptr %161, align 4, !dbg !2565
  %163 = and i32 %162, 65536, !dbg !2566
  %164 = icmp ne i32 %163, 0, !dbg !2567
  %165 = select i1 %164, i1 true, i1 %160, !dbg !2568
    #dbg_value(i1 %165, !2303, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2559)
  br i1 %165, label %169, label %166, !dbg !2569

166:                                              ; preds = %157
  %167 = load i64, ptr addrspace(271) %3, align 8, !dbg !2570
  %168 = or i64 %167, 134217728, !dbg !2572
  store i64 %168, ptr addrspace(271) %3, align 8, !dbg !2573
  br label %169, !dbg !2574

169:                                              ; preds = %166, %157
    #dbg_value(ptr %0, !2317, !DIExpression(), !2575)
    #dbg_value(ptr addrspace(271) %3, !2318, !DIExpression(), !2575)
    #dbg_value(ptr addrspace(271) poison, !2319, !DIExpression(), !2575)
    #dbg_value(ptr addrspace(271) %5, !2320, !DIExpression(), !2575)
  %170 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !2577
  %171 = load i32, ptr %170, align 4, !dbg !2577
  %172 = icmp eq i32 %171, 0, !dbg !2578
  br i1 %172, label %195, label %173, !dbg !2579

173:                                              ; preds = %169
  %174 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !2580
  %175 = addrspacecast ptr %174 to ptr addrspace(271), !dbg !2581
    #dbg_value(ptr addrspace(271) %175, !2319, !DIExpression(), !2575)
  %176 = load i32, ptr addrspace(271) %175, align 4, !dbg !2582
  %177 = icmp eq i32 %176, 10, !dbg !2583
  br i1 %177, label %178, label %195, !dbg !2584

178:                                              ; preds = %173
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 36, !dbg !2585
  %180 = load float, ptr addrspace(271) %179, align 4, !dbg !2585
  %181 = fmul float %180, 5.000000e-01, !dbg !2586
  %182 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2587
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 4, !dbg !2588
  %184 = load float, ptr addrspace(271) %183, align 4, !dbg !2588
  %185 = fcmp ogt float %181, %184, !dbg !2589
  br i1 %185, label %186, label %192, !dbg !2590

186:                                              ; preds = %178
  %187 = load float, ptr addrspace(271) %35, align 4, !dbg !2591
  %188 = fcmp ogt float %184, %187, !dbg !2592
  br i1 %188, label %189, label %192, !dbg !2593

189:                                              ; preds = %186
    #dbg_value(i32 2, !2359, !DIExpression(), !2360)
  %190 = load i64, ptr addrspace(271) %3, align 8, !dbg !2594
  %191 = or i64 %190, -9223372036854775808, !dbg !2599
  store i64 %191, ptr addrspace(271) %3, align 8, !dbg !2600
  br label %192, !dbg !2601

192:                                              ; preds = %186, %178, %189
  %193 = load i32, ptr addrspace(271) %66, align 4, !dbg !2602
  %194 = or i32 %193, 8, !dbg !2603
  store i32 %194, ptr addrspace(271) %66, align 4, !dbg !2604
  br label %195, !dbg !2605

195:                                              ; preds = %173, %169, %192
  ret i32 0, !dbg !2606
}

; Function Attrs: noimplicitfloat
declare !dbg !2607 dso_local i32 @BtlSeq_GetState() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2610 dso_local i32 @BtlCharApi_TestFlag05(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2611 dso_local i32 @BtlCharApi_IsInClashA(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiSense_NoteOppState(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !2612 {
    #dbg_value(ptr %0, !2614, !DIExpression(), !2619)
    #dbg_value(ptr addrspace(271) poison, !2615, !DIExpression(), !2619)
    #dbg_value(ptr addrspace(271) poison, !2618, !DIExpression(), !2619)
  %2 = load i32, ptr %0, align 8, !dbg !2620
  %3 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %2) #9, !dbg !2621
    #dbg_value(i32 %3, !2616, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2619)
  %4 = load i32, ptr %0, align 8, !dbg !2622
  %5 = sext i32 %4 to i64, !dbg !2623
  %6 = getelementptr inbounds i32, ptr @gPortTarget, i64 %5, !dbg !2623
  %7 = load i32, ptr %6, align 4, !dbg !2623
  %8 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %7) #9, !dbg !2624
    #dbg_value(i32 %8, !2616, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2619)
    #dbg_value(i8 poison, !2617, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !2619)
    #dbg_value(i8 poison, !2617, !DIExpression(DW_OP_LLVM_fragment, 8, 8), !2619)
  switch i32 %8, label %15 [
    i32 393, label %9
    i32 151, label %9
  ], !dbg !2625

9:                                                ; preds = %1, %1
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !2627
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !2628
    #dbg_value(ptr addrspace(271) %11, !2618, !DIExpression(), !2619)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 20, !dbg !2629
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !2631
  %14 = or i32 %13, 4, !dbg !2632
  store i32 %14, ptr addrspace(271) %12, align 4, !dbg !2633
  br label %15, !dbg !2634

15:                                               ; preds = %1, %9
  ret void, !dbg !2635
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiSense_IsBusy(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !2636 {
    #dbg_value(ptr %0, !2638, !DIExpression(), !2645)
  %2 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2646
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 8, !dbg !2647
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 164, !dbg !2648
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !2648
    #dbg_value(ptr addrspace(271) %5, !2639, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !2645)
  %6 = load i32, ptr %0, align 8, !dbg !2649
  %7 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %6) #9, !dbg !2650
    #dbg_value(i32 %7, !2640, !DIExpression(), !2645)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1416, !dbg !2651
  %9 = getelementptr inbounds i8, ptr addrspace(271) %8, i32 %7, !dbg !2652
  %10 = load i8, ptr addrspace(271) %9, align 1, !dbg !2652
  %11 = and i8 %10, 1, !dbg !2653
    #dbg_value(i8 %11, !2641, !DIExpression(), !2645)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 904, !dbg !2654
  %13 = getelementptr inbounds i8, ptr addrspace(271) %12, i32 %7, !dbg !2655
  %14 = load i8, ptr addrspace(271) %13, align 1, !dbg !2655
    #dbg_value(i8 %14, !2642, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_constu, 15, DW_OP_minus, DW_OP_stack_value), !2645)
  %15 = load i32, ptr %0, align 8, !dbg !2656
  %16 = tail call i32 @BtlCharApi_CheckUnkCAC(i32 noundef %15) #9, !dbg !2657
    #dbg_value(i32 %16, !2643, !DIExpression(), !2645)
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !2658
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !2659
    #dbg_value(ptr addrspace(271) %18, !2644, !DIExpression(), !2645)
  %19 = icmp eq i8 %11, 0, !dbg !2660
  br i1 %19, label %20, label %34, !dbg !2662

20:                                               ; preds = %1
  %21 = sext i8 %14 to i32, !dbg !2663
    #dbg_value(i32 %21, !2642, !DIExpression(DW_OP_constu, 15, DW_OP_minus, DW_OP_stack_value), !2645)
  %22 = add nsw i32 %21, -15, !dbg !2664
    #dbg_value(i32 %22, !2642, !DIExpression(), !2645)
  %23 = icmp ult i32 %22, 3, !dbg !2665
  br i1 %23, label %24, label %34, !dbg !2667

24:                                               ; preds = %20
  %25 = icmp eq i32 %16, 1, !dbg !2668
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 8, !dbg !2671
  br i1 %25, label %27, label %28, !dbg !2672

27:                                               ; preds = %24
  store i32 4, ptr addrspace(271) %26, align 8, !dbg !2673
  br label %34, !dbg !2675

28:                                               ; preds = %24
  %29 = load i32, ptr addrspace(271) %26, align 8, !dbg !2676
  %30 = icmp sgt i32 %29, 1, !dbg !2678
  %31 = tail call i32 @llvm.smax.i32(i32 %29, i32 1), !dbg !2679
  %32 = add nsw i32 %31, -1, !dbg !2679
  store i32 %32, ptr addrspace(271) %26, align 8, !dbg !2671
  %33 = zext i1 %30 to i32, !dbg !2679
  br label %34, !dbg !2679

34:                                               ; preds = %28, %20, %1, %27
  %35 = phi i32 [ %33, %28 ], [ 1, %27 ], [ 1, %1 ], [ 0, %20 ], !dbg !2645
  ret i32 %35, !dbg !2680
}

; Function Attrs: noimplicitfloat
declare !dbg !2681 dso_local i32 @BtlCharApi_CheckUnkCAC(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiSense_CheckBit49(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2682 {
    #dbg_value(ptr %0, !2684, !DIExpression(), !2689)
  %2 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2690
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 8, !dbg !2691
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 164, !dbg !2692
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !2693
    #dbg_value(ptr addrspace(271) %5, !2685, !DIExpression(), !2689)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 904, !dbg !2694
  %7 = load i32, ptr %0, align 8, !dbg !2695
  %8 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %7) #9, !dbg !2696
  %9 = getelementptr inbounds i8, ptr addrspace(271) %6, i32 %8, !dbg !2697
  %10 = load i8, ptr addrspace(271) %9, align 1, !dbg !2698
    #dbg_value(i8 %10, !2686, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !2689)
    #dbg_value(ptr addrspace(271) poison, !2687, !DIExpression(), !2689)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !2699
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !2700
    #dbg_value(ptr addrspace(271) %12, !2688, !DIExpression(), !2689)
  %13 = icmp eq i8 %10, 6, !dbg !2701
  br i1 %13, label %14, label %24, !dbg !2703

14:                                               ; preds = %1
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2704
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !2705
    #dbg_value(ptr addrspace(271) %16, !2687, !DIExpression(), !2689)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 4, !dbg !2706
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !2706
  %19 = icmp eq i32 %18, 0, !dbg !2709
  br i1 %19, label %24, label %20, !dbg !2710

20:                                               ; preds = %14
  %21 = load i32, ptr addrspace(271) %12, align 4, !dbg !2711
  %22 = icmp ne i32 %21, 80, !dbg !2712
  %23 = zext i1 %22 to i32, !dbg !2713
  br label %24, !dbg !2714

24:                                               ; preds = %1, %14, %20
  %25 = phi i32 [ 1, %14 ], [ %23, %20 ], [ 0, %1 ], !dbg !2689
  ret i32 %25, !dbg !2715
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 3) i32 @BtlAiSense_CheckBit50(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2716 {
    #dbg_value(ptr %0, !2718, !DIExpression(), !2720)
    #dbg_value(ptr addrspace(271) poison, !2719, !DIExpression(), !2720)
  %2 = load i32, ptr %0, align 8, !dbg !2721
  %3 = tail call i32 @BtlCharApi_GetStunTimer(i32 noundef %2) #9, !dbg !2723
  %4 = icmp eq i32 %3, 0, !dbg !2724
  br i1 %4, label %11, label %5, !dbg !2725

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !2726
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !2727
    #dbg_value(ptr addrspace(271) %7, !2719, !DIExpression(), !2720)
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !2728
  %9 = icmp eq i32 %8, 81, !dbg !2730
  %10 = select i1 %9, i32 1, i32 2, !dbg !2731
  br label %11, !dbg !2732

11:                                               ; preds = %1, %5
  %12 = phi i32 [ %10, %5 ], [ 0, %1 ], !dbg !2720
  ret i32 %12, !dbg !2733
}

; Function Attrs: noimplicitfloat
declare !dbg !2734 dso_local i32 @BtlCharApi_GetStunTimer(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 3) i32 @BtlAiSense_CheckBit51(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2735 {
    #dbg_value(ptr %0, !2737, !DIExpression(), !2739)
    #dbg_value(ptr addrspace(271) poison, !2738, !DIExpression(), !2739)
  %2 = load i32, ptr %0, align 8, !dbg !2740
  %3 = tail call i32 @BtlCharApi_TestFlagBE(i32 noundef %2) #9, !dbg !2742
  %4 = icmp eq i32 %3, 0, !dbg !2743
  br i1 %4, label %11, label %5, !dbg !2744

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !2745
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !2746
    #dbg_value(ptr addrspace(271) %7, !2738, !DIExpression(), !2739)
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !2747
  %9 = icmp eq i32 %8, 82, !dbg !2749
  %10 = select i1 %9, i32 1, i32 2, !dbg !2750
  br label %11, !dbg !2751

11:                                               ; preds = %1, %5
  %12 = phi i32 [ %10, %5 ], [ 0, %1 ], !dbg !2739
  ret i32 %12, !dbg !2752
}

; Function Attrs: noimplicitfloat
declare !dbg !2753 dso_local i32 @BtlCharApi_TestFlagBE(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiSense_CheckBit43(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2754 {
    #dbg_value(ptr %0, !2756, !DIExpression(), !2760)
  %2 = load i32, ptr %0, align 8, !dbg !2761
  %3 = tail call i64 @BtlCharApi_GetUnk1288(i32 noundef %2) #9, !dbg !2762
    #dbg_value(i64 %3, !2757, !DIExpression(), !2760)
    #dbg_value(ptr addrspace(271) poison, !2758, !DIExpression(), !2760)
    #dbg_value(i64 %3, !2759, !DIExpression(DW_OP_constu, 30786325577728, DW_OP_and, DW_OP_stack_value), !2760)
    #dbg_value(i64 %3, !2757, !DIExpression(DW_OP_constu, 2199023255552, DW_OP_and, DW_OP_stack_value), !2760)
    #dbg_value(i64 %3, !2759, !DIExpression(DW_OP_constu, 30786325577728, DW_OP_and, DW_OP_stack_value), !2760)
  %4 = and i64 %3, 32985348833280, !dbg !2763
  %5 = icmp eq i64 %4, 2199023255552, !dbg !2763
  br i1 %5, label %6, label %13, !dbg !2763

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !2765
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !2766
    #dbg_value(ptr addrspace(271) %8, !2758, !DIExpression(), !2760)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 20, !dbg !2767
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !2767
  %11 = lshr i32 %10, 19, !dbg !2760
  %12 = and i32 %11, 1, !dbg !2760
  br label %13, !dbg !2760

13:                                               ; preds = %6, %1
  %14 = phi i32 [ %12, %6 ], [ 0, %1 ], !dbg !2760
  ret i32 %14, !dbg !2769
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiSense_CheckBit40(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !2770 {
    #dbg_value(ptr %0, !2772, !DIExpression(), !2781)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !2782
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2783
    #dbg_value(ptr addrspace(271) %3, !2773, !DIExpression(), !2781)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2784
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2785
    #dbg_value(ptr addrspace(271) %5, !2774, !DIExpression(), !2781)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !2786
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !2787
    #dbg_value(ptr addrspace(271) %7, !2775, !DIExpression(), !2781)
  %8 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2788
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !2789
  %10 = load i32, ptr %0, align 8, !dbg !2790
  %11 = sext i32 %10 to i64, !dbg !2791
  %12 = getelementptr inbounds i32, ptr @gPortTarget, i64 %11, !dbg !2791
  %13 = load i32, ptr %12, align 4, !dbg !2791
  %14 = getelementptr inbounds %struct.AiActSide, ptr addrspace(271) %9, i32 %13, !dbg !2792
    #dbg_value(ptr addrspace(271) %14, !2776, !DIExpression(), !2781)
  %15 = load ptr addrspace(271), ptr addrspace(271) %8, align 8, !dbg !2793
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 164, !dbg !2794
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !2795
    #dbg_value(ptr addrspace(271) %17, !2777, !DIExpression(), !2781)
  %18 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %13) #9, !dbg !2796
    #dbg_value(i32 %18, !2778, !DIExpression(), !2781)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 904, !dbg !2797
  %20 = getelementptr inbounds i8, ptr addrspace(271) %19, i32 %18, !dbg !2798
  %21 = load i8, ptr addrspace(271) %20, align 1, !dbg !2799
  %22 = sext i8 %21 to i32, !dbg !2800
    #dbg_value(i32 %22, !2779, !DIExpression(), !2781)
  %23 = load i32, ptr %0, align 8, !dbg !2801
  %24 = tail call i64 @BtlCharApi_GetUnk1288(i32 noundef %23) #9, !dbg !2802
    #dbg_value(i64 %24, !2780, !DIExpression(), !2781)
  %25 = load i32, ptr addrspace(271) %14, align 8, !dbg !2803
  %26 = tail call i32 @BtlSide_IsPoweredUp(i32 noundef %25) #9, !dbg !2805
  %27 = icmp eq i32 %26, 0, !dbg !2806
  br i1 %27, label %28, label %32, !dbg !2807

28:                                               ; preds = %1
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !2808
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !2810
  %31 = and i32 %30, -17, !dbg !2811
  store i32 %31, ptr addrspace(271) %29, align 4, !dbg !2812
  br label %72, !dbg !2813

32:                                               ; preds = %1
  %33 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !2814
  %34 = tail call i32 @BtlAiSense_IsBehindOpponent(ptr noundef %33) #11, !dbg !2816
  %35 = icmp eq i32 %34, 0, !dbg !2817
  br i1 %35, label %36, label %40, !dbg !2818

36:                                               ; preds = %32
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !2819
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !2821
  %39 = and i32 %38, -17, !dbg !2822
  store i32 %39, ptr addrspace(271) %37, align 4, !dbg !2823
  br label %72, !dbg !2824

40:                                               ; preds = %32
  %41 = add nsw i32 %22, -13, !dbg !2825
  %42 = icmp ult i32 %41, 2, !dbg !2827
  br i1 %42, label %47, label %43, !dbg !2828

43:                                               ; preds = %40
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !2829
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !2831
  %46 = and i32 %45, -17, !dbg !2832
  store i32 %46, ptr addrspace(271) %44, align 4, !dbg !2833
  br label %72, !dbg !2834

47:                                               ; preds = %40
  %48 = and i64 %24, 70368744177664, !dbg !2835
  %49 = icmp eq i64 %48, 0, !dbg !2837
  br i1 %49, label %72, label %50, !dbg !2838

50:                                               ; preds = %47
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !2839
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !2839
  %53 = and i32 %52, 16, !dbg !2841
  %54 = icmp eq i32 %53, 0, !dbg !2842
  br i1 %54, label %55, label %72, !dbg !2843

55:                                               ; preds = %50
  %56 = and i32 %52, 1048576, !dbg !2844
  %57 = icmp eq i32 %56, 0, !dbg !2846
  br i1 %57, label %64, label %58, !dbg !2847

58:                                               ; preds = %55
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !2848
  %60 = load i32, ptr addrspace(271) %59, align 8, !dbg !2848
  %61 = icmp eq i32 %60, %18, !dbg !2851
  br i1 %61, label %72, label %62, !dbg !2852

62:                                               ; preds = %58
  %63 = and i32 %52, -1048593, !dbg !2853
  store i32 %63, ptr addrspace(271) %51, align 4, !dbg !2854
  br label %64, !dbg !2855

64:                                               ; preds = %62, %55
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !2856
  %66 = load i32, ptr addrspace(271) %65, align 4, !dbg !2856
  %67 = icmp sgt i32 %66, 0, !dbg !2858
  br i1 %67, label %68, label %71, !dbg !2859

68:                                               ; preds = %64
  %69 = load i32, ptr addrspace(271) %7, align 4, !dbg !2860
  %70 = icmp eq i32 %69, 92, !dbg !2861
  br i1 %70, label %72, label %71, !dbg !2862

71:                                               ; preds = %68, %64
  br label %72, !dbg !2863

72:                                               ; preds = %68, %58, %50, %47, %71, %43, %36, %28
  %73 = phi i32 [ 0, %47 ], [ 0, %50 ], [ 0, %58 ], [ 1, %71 ], [ 0, %28 ], [ 0, %43 ], [ 0, %36 ], [ 0, %68 ], !dbg !2781
  ret i32 %73, !dbg !2864
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiSense_CheckBit41(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2865 {
    #dbg_value(ptr %0, !2867, !DIExpression(), !2871)
    #dbg_value(ptr addrspace(271) poison, !2868, !DIExpression(), !2871)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2872
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2873
    #dbg_value(ptr addrspace(271) %3, !2869, !DIExpression(), !2871)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !2874
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2875
    #dbg_value(ptr addrspace(271) %5, !2870, !DIExpression(), !2871)
  %6 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2876
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !2878
  %8 = load i32, ptr %0, align 8, !dbg !2879
  %9 = sext i32 %8 to i64, !dbg !2880
  %10 = getelementptr inbounds i32, ptr @gPortTarget, i64 %9, !dbg !2880
  %11 = load i32, ptr %10, align 4, !dbg !2880
  %12 = getelementptr inbounds %struct.AiActSide, ptr addrspace(271) %7, i32 %11, !dbg !2876
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !2881
  %14 = tail call i32 @BtlAiSense_IsBehindOpponent(ptr noundef %13) #11, !dbg !2882
  %15 = icmp eq i32 %14, 0, !dbg !2883
  br i1 %15, label %32, label %16, !dbg !2884

16:                                               ; preds = %1
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !2885
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !2886
    #dbg_value(ptr addrspace(271) %18, !2868, !DIExpression(), !2871)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !2887
  %20 = load float, ptr addrspace(271) %19, align 4, !dbg !2887
  %21 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2889
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 4, !dbg !2890
  %23 = load float, ptr addrspace(271) %22, align 4, !dbg !2890
  %24 = fcmp olt float %20, %23, !dbg !2891
  br i1 %24, label %32, label %25, !dbg !2892

25:                                               ; preds = %16
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !2893
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !2893
  %28 = icmp sgt i32 %27, 0, !dbg !2895
  br i1 %28, label %29, label %31, !dbg !2896

29:                                               ; preds = %25
  %30 = load i32, ptr addrspace(271) %5, align 4, !dbg !2897
  switch i32 %30, label %31 [
    i32 6, label %32
    i32 92, label %32
    i32 80, label %32
  ], !dbg !2900

31:                                               ; preds = %29, %25
  br label %32, !dbg !2901

32:                                               ; preds = %29, %29, %29, %16, %1, %31
  %33 = phi i32 [ 0, %1 ], [ 0, %16 ], [ 0, %29 ], [ 0, %29 ], [ 1, %31 ], [ 0, %29 ], !dbg !2871
  ret i32 %33, !dbg !2902
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiSense_CheckBit28(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2903 {
    #dbg_value(ptr %0, !2905, !DIExpression(), !2910)
  %2 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2911
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 8, !dbg !2912
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 164, !dbg !2913
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !2914
    #dbg_value(ptr addrspace(271) %5, !2906, !DIExpression(), !2910)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !2915
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !2916
    #dbg_value(ptr addrspace(271) %7, !2909, !DIExpression(), !2910)
  %8 = load i32, ptr %0, align 8, !dbg !2917
  %9 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %8) #9, !dbg !2918
    #dbg_value(i32 %9, !2907, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2910)
  %10 = load i32, ptr %0, align 8, !dbg !2919
  %11 = sext i32 %10 to i64, !dbg !2920
  %12 = getelementptr inbounds i32, ptr @gPortTarget, i64 %11, !dbg !2920
  %13 = load i32, ptr %12, align 4, !dbg !2920
  %14 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %13) #9, !dbg !2921
    #dbg_value(i32 %14, !2907, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2910)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 904, !dbg !2922
    #dbg_value(i8 poison, !2908, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !2910)
  %16 = getelementptr inbounds i8, ptr addrspace(271) %15, i32 %14, !dbg !2923
  %17 = load i8, ptr addrspace(271) %16, align 1, !dbg !2924
    #dbg_value(i8 %17, !2908, !DIExpression(DW_OP_LLVM_fragment, 8, 8), !2910)
  %18 = load i64, ptr addrspace(271) %7, align 8, !dbg !2925
  %19 = and i64 %18, 16, !dbg !2927
  %20 = icmp eq i64 %19, 0, !dbg !2928
  br i1 %20, label %50, label %21, !dbg !2929

21:                                               ; preds = %1
  %22 = getelementptr inbounds i8, ptr addrspace(271) %15, i32 %9, !dbg !2930
  %23 = load i8, ptr addrspace(271) %22, align 1, !dbg !2931
    #dbg_value(i8 %23, !2908, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !2910)
  %24 = add i8 %23, -13, !dbg !2932
  %25 = icmp ult i8 %24, 11, !dbg !2934
  br i1 %25, label %50, label %26, !dbg !2935

26:                                               ; preds = %21
  %27 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2936
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 16, !dbg !2938
  %29 = load i32, ptr %0, align 8, !dbg !2939
  %30 = sext i32 %29 to i64, !dbg !2940
  %31 = getelementptr inbounds i32, ptr @gPortTarget, i64 %30, !dbg !2940
  %32 = load i32, ptr %31, align 4, !dbg !2940
  %33 = getelementptr inbounds %struct.AiActSide, ptr addrspace(271) %28, i32 %32, !dbg !2936
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !2941
  %35 = tail call i32 @BtlAiSense_IsBehindOpponent(ptr noundef %34) #11, !dbg !2942
  %36 = icmp eq i32 %35, 0, !dbg !2943
  %37 = add i8 %17, -13
  %38 = icmp ult i8 %37, 5
  %39 = select i1 %36, i1 %38, i1 false, !dbg !2944
  br i1 %39, label %40, label %50, !dbg !2944

40:                                               ; preds = %26
  %41 = load i32, ptr %0, align 8, !dbg !2945
  %42 = tail call i32 @BtlCharApi_IsUnkCACPaired(i32 noundef %41) #9, !dbg !2947
  %43 = icmp eq i32 %42, 0, !dbg !2948
  br i1 %43, label %50, label %44, !dbg !2949

44:                                               ; preds = %40
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 20, !dbg !2950
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !2950
  %47 = lshr i32 %46, 5, !dbg !2910
  %48 = and i32 %47, 1, !dbg !2910
  %49 = xor i32 %48, 1, !dbg !2910
  br label %50, !dbg !2910

50:                                               ; preds = %44, %40, %26, %21, %1
  %51 = phi i32 [ 0, %1 ], [ 0, %21 ], [ %49, %44 ], [ 0, %40 ], [ 0, %26 ], !dbg !2910
  ret i32 %51, !dbg !2952
}

; Function Attrs: noimplicitfloat
declare !dbg !2953 dso_local i32 @BtlCharApi_IsUnkCACPaired(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiSense_CheckBit29(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2954 {
    #dbg_value(ptr %0, !2956, !DIExpression(), !2959)
  %2 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2960
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 8, !dbg !2961
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 164, !dbg !2962
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !2962
  %6 = load i32, ptr %0, align 8, !dbg !2963
  %7 = sext i32 %6 to i64, !dbg !2964
  %8 = getelementptr inbounds i32, ptr @gPortTarget, i64 %7, !dbg !2964
  %9 = load i32, ptr %8, align 4, !dbg !2964
  %10 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %9) #9, !dbg !2965
    #dbg_value(i8 poison, !2957, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !2959)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !2966
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !2967
    #dbg_value(ptr addrspace(271) %12, !2958, !DIExpression(), !2959)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 20, !dbg !2968
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !2968
  %15 = and i32 %14, 512, !dbg !2970
  %16 = icmp eq i32 %15, 0, !dbg !2971
  br i1 %16, label %17, label %29, !dbg !2972

17:                                               ; preds = %1
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 904, !dbg !2973
  %19 = getelementptr inbounds i8, ptr addrspace(271) %18, i32 %10, !dbg !2960
  %20 = load i8, ptr addrspace(271) %19, align 1, !dbg !2974
    #dbg_value(i8 %20, !2957, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !2959)
  %21 = sext i8 %20 to i32, !dbg !2975
    #dbg_value(i32 %21, !2957, !DIExpression(), !2959)
  %22 = add nsw i32 %21, -15, !dbg !2976
  %23 = icmp ult i32 %22, 3, !dbg !2978
  br i1 %23, label %24, label %29, !dbg !2979

24:                                               ; preds = %17
  %25 = load i64, ptr addrspace(271) %12, align 8, !dbg !2980
  %26 = trunc i64 %25 to i32, !dbg !2959
  %27 = lshr i32 %26, 4, !dbg !2959
  %28 = and i32 %27, 1, !dbg !2959
  br label %29, !dbg !2959

29:                                               ; preds = %24, %17, %1
  %30 = phi i32 [ 0, %1 ], [ %28, %24 ], [ 0, %17 ], !dbg !2959
  ret i32 %30, !dbg !2982
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiSense_CheckBit35(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2983 {
    #dbg_value(ptr %0, !2985, !DIExpression(), !2988)
    #dbg_value(ptr addrspace(271) poison, !2986, !DIExpression(), !2988)
  %2 = load i32, ptr %0, align 8, !dbg !2989
  %3 = sext i32 %2 to i64, !dbg !2990
  %4 = getelementptr inbounds i32, ptr @gPortTarget, i64 %3, !dbg !2990
  %5 = load i32, ptr %4, align 4, !dbg !2990
  %6 = tail call float @BtlCharApi_GetTechniqueProgress(i32 noundef %5) #9, !dbg !2991
    #dbg_value(float %6, !2987, !DIExpression(), !2988)
  %7 = load i32, ptr %0, align 8, !dbg !2992
  %8 = tail call i32 @BtlCharApi_GetOppSkillKind(i32 noundef %7) #9, !dbg !2994
  %9 = icmp eq i32 %8, 0, !dbg !2995
  br i1 %9, label %26, label %10, !dbg !2996

10:                                               ; preds = %1
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !2997
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !2998
    #dbg_value(ptr addrspace(271) %12, !2986, !DIExpression(), !2988)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 20, !dbg !2999
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !2999
  %15 = and i32 %14, 1024, !dbg !3001
  %16 = icmp ne i32 %15, 0, !dbg !3002
  %17 = fcmp oeq float %6, -1.000000e+00
  %18 = select i1 %16, i1 true, i1 %17, !dbg !3003
  br i1 %18, label %26, label %19, !dbg !3003

19:                                               ; preds = %10
  %20 = load i32, ptr %0, align 8, !dbg !3004
  %21 = tail call i32 @BtlCharApi_IsUnk1070Set(i32 noundef %20) #9, !dbg !3006
  %22 = icmp eq i32 %21, 0, !dbg !3007
  br i1 %22, label %23, label %26, !dbg !3008

23:                                               ; preds = %19
  %24 = fcmp ule float %6, 1.000000e+00, !dbg !3009
  %25 = zext i1 %24 to i32, !dbg !2988
  br label %26, !dbg !2988

26:                                               ; preds = %23, %19, %10, %1
  %27 = phi i32 [ 0, %1 ], [ 0, %10 ], [ 0, %19 ], [ %25, %23 ], !dbg !2988
  ret i32 %27, !dbg !3011
}

; Function Attrs: noimplicitfloat
declare !dbg !3012 dso_local i32 @BtlCharApi_IsUnk1070Set(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiSense_CheckBit31(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3013 {
    #dbg_value(ptr %0, !3015, !DIExpression(), !3020)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !3021
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3022
    #dbg_value(ptr addrspace(271) %3, !3016, !DIExpression(), !3020)
  %4 = load i32, ptr %0, align 8, !dbg !3023
  %5 = sext i32 %4 to i64, !dbg !3024
  %6 = getelementptr inbounds i32, ptr @gPortTarget, i64 %5, !dbg !3024
  %7 = load i32, ptr %6, align 4, !dbg !3024
  %8 = tail call float @BtlCharApi_GetTechniqueProgress(i32 noundef %7) #9, !dbg !3025
    #dbg_value(float %8, !3017, !DIExpression(), !3020)
  %9 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !3026
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 8, !dbg !3027
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 164, !dbg !3028
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !3029
    #dbg_value(ptr addrspace(271) %12, !3018, !DIExpression(), !3020)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 904, !dbg !3030
  %14 = load i32, ptr %0, align 8, !dbg !3031
  %15 = sext i32 %14 to i64, !dbg !3032
  %16 = getelementptr inbounds i32, ptr @gPortTarget, i64 %15, !dbg !3032
  %17 = load i32, ptr %16, align 4, !dbg !3032
  %18 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %17) #9, !dbg !3033
  %19 = getelementptr inbounds i8, ptr addrspace(271) %13, i32 %18, !dbg !3034
  %20 = load i8, ptr addrspace(271) %19, align 1, !dbg !3035
    #dbg_value(i8 %20, !3019, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !3020)
  %21 = load i32, ptr %0, align 8, !dbg !3036
  %22 = tail call i32 @BtlCharApi_GetOppSkillKind(i32 noundef %21) #9, !dbg !3038
  %23 = icmp eq i32 %22, 0, !dbg !3039
  br i1 %23, label %24, label %28, !dbg !3040

24:                                               ; preds = %1
  %25 = fcmp olt float %8, 0.000000e+00, !dbg !3041
  %26 = fcmp ogt float %8, 1.000000e+00
  %27 = or i1 %25, %26, !dbg !3044
  br i1 %27, label %40, label %34, !dbg !3044

28:                                               ; preds = %1
    #dbg_value(i8 %20, !3019, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !3020)
  %29 = icmp eq i8 %20, 24, !dbg !3045
  br i1 %29, label %30, label %40, !dbg !3048

30:                                               ; preds = %28
  %31 = fcmp olt float %8, 1.000000e+00, !dbg !3049
  %32 = fcmp oge float %8, 3.000000e+00
  %33 = or i1 %31, %32, !dbg !3051
  br i1 %33, label %40, label %34, !dbg !3051

34:                                               ; preds = %24, %30
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !3052
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !3052
  %37 = lshr i32 %36, 7, !dbg !3020
  %38 = and i32 %37, 1, !dbg !3020
  %39 = xor i32 %38, 1, !dbg !3020
  br label %40, !dbg !3020

40:                                               ; preds = %34, %30, %28, %24
  %41 = phi i32 [ 0, %24 ], [ 0, %28 ], [ %39, %34 ], [ 0, %30 ], !dbg !3020
  ret i32 %41, !dbg !3054
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiSense_CheckBit33(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3055 {
    #dbg_value(ptr %0, !3057, !DIExpression(), !3059)
    #dbg_value(ptr addrspace(271) poison, !3058, !DIExpression(), !3059)
  %2 = load i32, ptr %0, align 8, !dbg !3060
  %3 = tail call i64 @BtlCharApi_GetUnk1288(i32 noundef %2) #9, !dbg !3062
  %4 = and i64 %3, 35184372088832, !dbg !3063
  %5 = icmp eq i64 %4, 0, !dbg !3064
  br i1 %5, label %14, label %6, !dbg !3065

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !3066
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !3067
    #dbg_value(ptr addrspace(271) %8, !3058, !DIExpression(), !3059)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 20, !dbg !3068
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !3068
  %11 = lshr i32 %10, 8, !dbg !3071
  %12 = and i32 %11, 1, !dbg !3071
  %13 = xor i32 %12, 1, !dbg !3071
  br label %14, !dbg !3071

14:                                               ; preds = %1, %6
  %15 = phi i32 [ %13, %6 ], [ 0, %1 ], !dbg !3059
  ret i32 %15, !dbg !3072
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAiSense_CheckBit34(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3073 {
    #dbg_value(ptr %0, !3075, !DIExpression(), !3081)
  %2 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !3082
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 8, !dbg !3083
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 164, !dbg !3084
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !3085
    #dbg_value(ptr addrspace(271) %5, !3076, !DIExpression(), !3081)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3086
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !3087
    #dbg_value(ptr addrspace(271) %7, !3079, !DIExpression(), !3081)
  %8 = load i32, ptr %0, align 8, !dbg !3088
  %9 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %8) #9, !dbg !3089
    #dbg_value(i32 %9, !3077, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3081)
  %10 = load i32, ptr %0, align 8, !dbg !3090
  %11 = sext i32 %10 to i64, !dbg !3091
  %12 = getelementptr inbounds i32, ptr @gPortTarget, i64 %11, !dbg !3091
  %13 = load i32, ptr %12, align 4, !dbg !3091
  %14 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %13) #9, !dbg !3092
    #dbg_value(i32 %14, !3077, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3081)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 904, !dbg !3093
  %16 = getelementptr inbounds i8, ptr addrspace(271) %15, i32 %9, !dbg !3094
  %17 = load i8, ptr addrspace(271) %16, align 1, !dbg !3095
    #dbg_value(i8 %17, !3078, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !3081)
    #dbg_value(i8 poison, !3078, !DIExpression(DW_OP_LLVM_fragment, 8, 8), !3081)
    #dbg_value(i32 poison, !3080, !DIExpression(), !3081)
  %18 = icmp eq i8 %17, 26, !dbg !3096
  br i1 %18, label %19, label %37, !dbg !3098

19:                                               ; preds = %1
  %20 = icmp slt i32 %14, 60, !dbg !3099
  %21 = select i1 %20, i32 -55, i32 -60, !dbg !3100
  %22 = add nsw i32 %21, %14, !dbg !3100
    #dbg_value(i32 %22, !3080, !DIExpression(), !3081)
  %23 = icmp ult i32 %22, 4, !dbg !3101
  br i1 %23, label %24, label %37, !dbg !3104

24:                                               ; preds = %19
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !3105
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !3105
  %27 = icmp eq i32 %26, 0, !dbg !3107
  br i1 %27, label %34, label %28, !dbg !3108

28:                                               ; preds = %24
  %29 = shl i32 %26, 3, !dbg !3109
  %30 = getelementptr inbounds i8, ptr addrspace(271) %7, i32 %29, !dbg !3110
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 12, !dbg !3110
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !3110
  %33 = icmp eq i32 %32, 71, !dbg !3111
  br i1 %33, label %37, label %34, !dbg !3112

34:                                               ; preds = %28, %24
  %35 = load i32, ptr %0, align 8, !dbg !3113
  %36 = tail call i32 @BtlCharApi_TestFlag66(i32 noundef %35) #9, !dbg !3114
  br label %37, !dbg !3115

37:                                               ; preds = %1, %28, %19, %34
  %38 = phi i32 [ 0, %19 ], [ %36, %34 ], [ 0, %28 ], [ 0, %1 ], !dbg !3081
  ret i32 %38, !dbg !3116
}

; Function Attrs: noimplicitfloat
declare !dbg !3117 dso_local i32 @BtlCharApi_TestFlag66(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiSense_CheckBit36(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3118 {
    #dbg_value(ptr %0, !3120, !DIExpression(), !3123)
    #dbg_value(ptr addrspace(271) poison, !3121, !DIExpression(), !3123)
  %2 = load i32, ptr %0, align 8, !dbg !3124
  %3 = tail call i32 @BtlCharApi_GetOppSkillKind(i32 noundef %2) #9, !dbg !3125
    #dbg_value(i32 %3, !3122, !DIExpression(), !3123)
  %4 = add i32 %3, -1, !dbg !3126
  %5 = icmp ult i32 %4, 2, !dbg !3126
  br i1 %5, label %6, label %14, !dbg !3126

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !3128
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !3129
    #dbg_value(ptr addrspace(271) %8, !3121, !DIExpression(), !3123)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 20, !dbg !3130
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !3130
  %11 = lshr i32 %10, 11, !dbg !3134
  %12 = and i32 %11, 1, !dbg !3134
  %13 = xor i32 %12, 1, !dbg !3134
  br label %14, !dbg !3134

14:                                               ; preds = %6, %1
  %15 = phi i32 [ 0, %1 ], [ %13, %6 ], !dbg !3123
  ret i32 %15, !dbg !3135
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiSense_CheckBit37(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3136 {
    #dbg_value(ptr %0, !3138, !DIExpression(), !3141)
    #dbg_value(ptr addrspace(271) poison, !3139, !DIExpression(), !3141)
  %2 = load i32, ptr %0, align 8, !dbg !3142
  %3 = tail call i32 @BtlCharApi_GetOppSkillKind(i32 noundef %2) #9, !dbg !3143
    #dbg_value(i32 %3, !3140, !DIExpression(), !3141)
  %4 = icmp eq i32 %3, 3, !dbg !3144
  br i1 %4, label %5, label %13, !dbg !3144

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !3146
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !3147
    #dbg_value(ptr addrspace(271) %7, !3139, !DIExpression(), !3141)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 20, !dbg !3148
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !3148
  %10 = lshr i32 %9, 12, !dbg !3152
  %11 = and i32 %10, 1, !dbg !3152
  %12 = xor i32 %11, 1, !dbg !3152
  br label %13, !dbg !3152

13:                                               ; preds = %1, %5
  %14 = phi i32 [ 0, %1 ], [ %12, %5 ], !dbg !3141
  ret i32 %14, !dbg !3153
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiSense_CheckBit38(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3154 {
    #dbg_value(ptr %0, !3156, !DIExpression(), !3159)
    #dbg_value(ptr addrspace(271) poison, !3157, !DIExpression(), !3159)
  %2 = load i32, ptr %0, align 8, !dbg !3160
  %3 = tail call i32 @BtlCharApi_GetOppSkillKind(i32 noundef %2) #9, !dbg !3161
    #dbg_value(i32 %3, !3158, !DIExpression(), !3159)
  %4 = icmp eq i32 %3, 0, !dbg !3162
  br i1 %4, label %5, label %13, !dbg !3162

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !3164
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !3165
    #dbg_value(ptr addrspace(271) %7, !3157, !DIExpression(), !3159)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 20, !dbg !3166
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !3166
  %10 = lshr i32 %9, 13, !dbg !3170
  %11 = and i32 %10, 1, !dbg !3170
  %12 = xor i32 %11, 1, !dbg !3170
  br label %13, !dbg !3170

13:                                               ; preds = %1, %5
  %14 = phi i32 [ 0, %1 ], [ %12, %5 ], !dbg !3159
  ret i32 %14, !dbg !3171
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiSense_CheckBit39(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3172 {
    #dbg_value(ptr %0, !3174, !DIExpression(), !3178)
  %2 = load i32, ptr %0, align 8, !dbg !3179
  %3 = tail call i32 @BtlCharApi_IsOppSkillFlag4(i32 noundef %2) #9, !dbg !3180
    #dbg_value(i32 %3, !3175, !DIExpression(), !3178)
  %4 = load i32, ptr %0, align 8, !dbg !3181
  %5 = tail call i32 @BtlCharApi_GetParamFlags(i32 noundef %4) #9, !dbg !3182
    #dbg_value(i32 %5, !3176, !DIExpression(), !3178)
  %6 = icmp ne i32 %3, 0, !dbg !3183
    #dbg_value(i1 %6, !3177, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3178)
  %7 = and i32 %5, 2, !dbg !3184
  %8 = icmp ne i32 %7, 0, !dbg !3186
  %9 = select i1 %8, i1 %6, i1 false, !dbg !3187
  %10 = zext i1 %9 to i32, !dbg !3187
    #dbg_value(i32 %10, !3177, !DIExpression(), !3178)
  ret i32 %10, !dbg !3188
}

; Function Attrs: noimplicitfloat
declare !dbg !3189 dso_local i32 @BtlCharApi_IsOppSkillFlag4(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3190 dso_local i32 @BtlCharApi_GetParamFlags(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiSense_Reactions(ptr noundef %0) local_unnamed_addr #0 !dbg !3191 {
    #dbg_value(ptr %0, !3193, !DIExpression(), !3207)
  %2 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !3208
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 8, !dbg !3209
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 164, !dbg !3210
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !3211
    #dbg_value(ptr addrspace(271) %5, !3194, !DIExpression(), !3207)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3212
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !3213
    #dbg_value(ptr addrspace(271) %7, !3197, !DIExpression(), !3207)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !3214
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !3215
    #dbg_value(ptr addrspace(271) %9, !3198, !DIExpression(), !3207)
  %10 = load i32, ptr %0, align 8, !dbg !3216
  %11 = tail call i64 @BtlCharApi_GetUnk1288(i32 noundef %10) #9, !dbg !3217
    #dbg_value(i64 %11, !3199, !DIExpression(), !3207)
  %12 = load i32, ptr %0, align 8, !dbg !3218
  %13 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %12) #9, !dbg !3219
    #dbg_value(i32 %13, !3195, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3207)
  %14 = load i32, ptr %0, align 8, !dbg !3220
  %15 = sext i32 %14 to i64, !dbg !3221
  %16 = getelementptr inbounds i32, ptr @gPortTarget, i64 %15, !dbg !3221
  %17 = load i32, ptr %16, align 4, !dbg !3221
  %18 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %17) #9, !dbg !3222
    #dbg_value(i32 %18, !3195, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3207)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 904, !dbg !3223
  %20 = getelementptr inbounds i8, ptr addrspace(271) %19, i32 %13, !dbg !3224
  %21 = load i8, ptr addrspace(271) %20, align 1, !dbg !3225
    #dbg_value(i8 %21, !3196, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !3207)
  %22 = getelementptr inbounds i8, ptr addrspace(271) %19, i32 %18, !dbg !3226
  %23 = load i8, ptr addrspace(271) %22, align 1, !dbg !3227
    #dbg_value(i8 %23, !3196, !DIExpression(DW_OP_LLVM_fragment, 8, 8), !3207)
    #dbg_value(ptr %0, !2737, !DIExpression(), !3228)
    #dbg_value(ptr addrspace(271) poison, !2738, !DIExpression(), !3228)
  %24 = load i32, ptr %0, align 8, !dbg !3230
  %25 = tail call i32 @BtlCharApi_TestFlagBE(i32 noundef %24) #9, !dbg !3231
  %26 = icmp eq i32 %25, 0, !dbg !3232
  br i1 %26, label %32, label %27, !dbg !3233

27:                                               ; preds = %1
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !3234
  %29 = addrspacecast ptr %28 to ptr addrspace(271), !dbg !3235
    #dbg_value(ptr addrspace(271) %29, !2738, !DIExpression(), !3228)
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !3236
  %31 = icmp eq i32 %30, 82, !dbg !3237
  br i1 %31, label %390, label %386, !dbg !3238

32:                                               ; preds = %1
    #dbg_value(i32 poison, !3201, !DIExpression(), !3207)
    #dbg_value(ptr %0, !2718, !DIExpression(), !3239)
    #dbg_value(ptr addrspace(271) poison, !2719, !DIExpression(), !3239)
  %33 = load i32, ptr %0, align 8, !dbg !3241
  %34 = tail call i32 @BtlCharApi_GetStunTimer(i32 noundef %33) #9, !dbg !3242
  %35 = icmp eq i32 %34, 0, !dbg !3243
  br i1 %35, label %41, label %36, !dbg !3244

36:                                               ; preds = %32
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !3245
  %38 = addrspacecast ptr %37 to ptr addrspace(271), !dbg !3246
    #dbg_value(ptr addrspace(271) %38, !2719, !DIExpression(), !3239)
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !3247
  %40 = icmp eq i32 %39, 81, !dbg !3248
  br i1 %40, label %390, label %386, !dbg !3249

41:                                               ; preds = %32
    #dbg_value(i32 poison, !3201, !DIExpression(), !3207)
  switch i8 %21, label %60 [
    i8 2, label %42
    i8 4, label %51
  ], !dbg !3250

42:                                               ; preds = %41
    #dbg_value(ptr addrspace(271) poison, !3200, !DIExpression(), !3207)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !3252
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !3252
  %45 = icmp sgt i32 %44, 0, !dbg !3255
  br i1 %45, label %46, label %56, !dbg !3256

46:                                               ; preds = %42
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !3257
  %48 = addrspacecast ptr %47 to ptr addrspace(271), !dbg !3258
    #dbg_value(ptr addrspace(271) %48, !3200, !DIExpression(), !3207)
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !3259
  %50 = icmp eq i32 %49, 85, !dbg !3260
  br i1 %50, label %60, label %56, !dbg !3261

51:                                               ; preds = %41
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 20, !dbg !3262
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !3262
  %54 = and i32 %53, 131072, !dbg !3264
  %55 = icmp eq i32 %54, 0, !dbg !3265
  br i1 %55, label %56, label %60, !dbg !3266

56:                                               ; preds = %51, %42, %46
  %57 = phi i64 [ 4398046511104, %42 ], [ 4398046511104, %46 ], [ 281474976710656, %51 ]
  %58 = load i64, ptr addrspace(271) %9, align 8, !dbg !3207
  %59 = or i64 %58, %57, !dbg !3207
  store i64 %59, ptr addrspace(271) %9, align 8, !dbg !3207
  br label %60, !dbg !3267

60:                                               ; preds = %56, %46, %41, %51
    #dbg_value(ptr %0, !2684, !DIExpression(), !3270)
  %61 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !3267
  %62 = load ptr addrspace(271), ptr addrspace(271) %61, align 8, !dbg !3271
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 164, !dbg !3272
  %64 = load ptr addrspace(271), ptr addrspace(271) %63, align 4, !dbg !3273
    #dbg_value(ptr addrspace(271) %64, !2685, !DIExpression(), !3270)
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 904, !dbg !3274
  %66 = load i32, ptr %0, align 8, !dbg !3275
  %67 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %66) #9, !dbg !3276
  %68 = getelementptr inbounds i8, ptr addrspace(271) %65, i32 %67, !dbg !3277
  %69 = load i8, ptr addrspace(271) %68, align 1, !dbg !3278
    #dbg_value(i8 %69, !2686, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !3270)
    #dbg_value(ptr addrspace(271) poison, !2687, !DIExpression(), !3270)
  %70 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !3279
  %71 = addrspacecast ptr %70 to ptr addrspace(271), !dbg !3280
    #dbg_value(ptr addrspace(271) %71, !2688, !DIExpression(), !3270)
  %72 = icmp eq i8 %69, 6, !dbg !3281
  br i1 %72, label %73, label %83, !dbg !3282

73:                                               ; preds = %60
    #dbg_value(ptr addrspace(271) %7, !2687, !DIExpression(), !3270)
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !3283
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !3283
  %76 = icmp eq i32 %75, 0, !dbg !3284
  br i1 %76, label %80, label %77, !dbg !3285

77:                                               ; preds = %73
  %78 = load i32, ptr addrspace(271) %71, align 4, !dbg !3286
  %79 = icmp eq i32 %78, 80, !dbg !3287
  br i1 %79, label %83, label %80, !dbg !3288

80:                                               ; preds = %73, %77
  %81 = load i64, ptr addrspace(271) %9, align 8, !dbg !3289
  %82 = or i64 %81, 562949953421312, !dbg !3291
  store i64 %82, ptr addrspace(271) %9, align 8, !dbg !3292
  br label %83, !dbg !3293

83:                                               ; preds = %60, %80, %77
    #dbg_value(ptr %0, !2756, !DIExpression(), !3294)
  %84 = load i32, ptr %0, align 8, !dbg !3297
  %85 = tail call i64 @BtlCharApi_GetUnk1288(i32 noundef %84) #9, !dbg !3298
    #dbg_value(ptr addrspace(271) poison, !2758, !DIExpression(), !3294)
    #dbg_value(i64 %85, !2757, !DIExpression(DW_OP_constu, 2199023255552, DW_OP_and, DW_OP_stack_value), !3294)
    #dbg_value(i64 %85, !2759, !DIExpression(DW_OP_constu, 30786325577728, DW_OP_and, DW_OP_stack_value), !3294)
  %86 = and i64 %85, 32985348833280, !dbg !3299
  %87 = icmp eq i64 %86, 2199023255552, !dbg !3299
  br i1 %87, label %88, label %96, !dbg !3299

88:                                               ; preds = %83
    #dbg_value(ptr addrspace(271) %9, !2758, !DIExpression(), !3294)
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 20, !dbg !3300
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !3300
  %91 = and i32 %90, 524288, !dbg !3301
  %92 = icmp eq i32 %91, 0, !dbg !3301
  br i1 %92, label %96, label %93, !dbg !3302

93:                                               ; preds = %88
  %94 = load i64, ptr addrspace(271) %9, align 8, !dbg !3303
  %95 = or i64 %94, 8796093022208, !dbg !3305
  store i64 %95, ptr addrspace(271) %9, align 8, !dbg !3306
  br label %96, !dbg !3307

96:                                               ; preds = %83, %93, %88
  %97 = zext i8 %21 to i32, !dbg !3308
  %98 = add nsw i32 %97, -1, !dbg !3310
  %99 = icmp ult i32 %98, 7, !dbg !3311
  br i1 %99, label %100, label %103, !dbg !3312

100:                                              ; preds = %96
  %101 = load i32, ptr addrspace(271) %7, align 4, !dbg !3313
  %102 = and i32 %101, -129, !dbg !3315
  store i32 %102, ptr addrspace(271) %7, align 4, !dbg !3316
  br label %103, !dbg !3317

103:                                              ; preds = %100, %96
  %104 = tail call i32 @BtlAiSense_CheckBit40(ptr noundef nonnull %0) #11, !dbg !3318
  %105 = icmp eq i32 %104, 0, !dbg !3320
  br i1 %105, label %109, label %106, !dbg !3321

106:                                              ; preds = %103
  %107 = load i64, ptr addrspace(271) %9, align 8, !dbg !3322
  %108 = or i64 %107, 1099511627776, !dbg !3324
  store i64 %108, ptr addrspace(271) %9, align 8, !dbg !3325
  br label %109, !dbg !3326

109:                                              ; preds = %106, %103
    #dbg_value(ptr %0, !2867, !DIExpression(), !3327)
    #dbg_value(ptr addrspace(271) poison, !2868, !DIExpression(), !3327)
    #dbg_value(ptr addrspace(271) %7, !2869, !DIExpression(), !3327)
    #dbg_value(ptr addrspace(271) %71, !2870, !DIExpression(), !3327)
  %110 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !3330
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 16, !dbg !3331
  %112 = load i32, ptr %0, align 8, !dbg !3332
  %113 = sext i32 %112 to i64, !dbg !3333
  %114 = getelementptr inbounds i32, ptr @gPortTarget, i64 %113, !dbg !3333
  %115 = load i32, ptr %114, align 4, !dbg !3333
  %116 = getelementptr inbounds %struct.AiActSide, ptr addrspace(271) %111, i32 %115, !dbg !3330
  %117 = addrspacecast ptr addrspace(271) %116 to ptr, !dbg !3334
  %118 = tail call i32 @BtlAiSense_IsBehindOpponent(ptr noundef %117) #11, !dbg !3335
  %119 = icmp eq i32 %118, 0, !dbg !3336
  br i1 %119, label %138, label %120, !dbg !3337

120:                                              ; preds = %109
  %121 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !3338
  %122 = addrspacecast ptr %121 to ptr addrspace(271), !dbg !3339
    #dbg_value(ptr addrspace(271) %122, !2868, !DIExpression(), !3327)
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 4, !dbg !3340
  %124 = load float, ptr addrspace(271) %123, align 4, !dbg !3340
  %125 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !3341
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 4, !dbg !3342
  %127 = load float, ptr addrspace(271) %126, align 4, !dbg !3342
  %128 = fcmp olt float %124, %127, !dbg !3343
  br i1 %128, label %138, label %129, !dbg !3344

129:                                              ; preds = %120
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !3345
  %131 = load i32, ptr addrspace(271) %130, align 4, !dbg !3345
  %132 = icmp sgt i32 %131, 0, !dbg !3346
  br i1 %132, label %133, label %135, !dbg !3347

133:                                              ; preds = %129
  %134 = load i32, ptr addrspace(271) %71, align 4, !dbg !3348
  switch i32 %134, label %135 [
    i32 6, label %138
    i32 92, label %138
    i32 80, label %138
  ], !dbg !3349

135:                                              ; preds = %133, %129
  %136 = load i64, ptr addrspace(271) %9, align 8, !dbg !3350
  %137 = or i64 %136, 2199023255552, !dbg !3352
  store i64 %137, ptr addrspace(271) %9, align 8, !dbg !3353
  br label %138, !dbg !3354

138:                                              ; preds = %133, %133, %133, %120, %109, %135
  %139 = tail call i32 @BtlAiSense_CheckBit28(ptr noundef nonnull %0) #11, !dbg !3355
  %140 = icmp eq i32 %139, 0, !dbg !3357
  br i1 %140, label %147, label %141, !dbg !3358

141:                                              ; preds = %138
  %142 = load i64, ptr addrspace(271) %9, align 8, !dbg !3359
  %143 = or i64 %142, 268435456, !dbg !3361
  store i64 %143, ptr addrspace(271) %9, align 8, !dbg !3362
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 20, !dbg !3363
  %145 = load i32, ptr addrspace(271) %144, align 4, !dbg !3364
  %146 = or i32 %145, 2, !dbg !3365
  store i32 %146, ptr addrspace(271) %144, align 4, !dbg !3366
  br label %147, !dbg !3367

147:                                              ; preds = %141, %138
    #dbg_value(ptr %0, !2956, !DIExpression(), !3368)
  %148 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !3371
  %149 = load ptr addrspace(271), ptr addrspace(271) %148, align 8, !dbg !3372
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 164, !dbg !3373
  %151 = load ptr addrspace(271), ptr addrspace(271) %150, align 4, !dbg !3373
  %152 = load i32, ptr %0, align 8, !dbg !3374
  %153 = sext i32 %152 to i64, !dbg !3375
  %154 = getelementptr inbounds i32, ptr @gPortTarget, i64 %153, !dbg !3375
  %155 = load i32, ptr %154, align 4, !dbg !3375
  %156 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %155) #9, !dbg !3376
    #dbg_value(i8 poison, !2957, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !3368)
    #dbg_value(ptr addrspace(271) %9, !2958, !DIExpression(), !3368)
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 20, !dbg !3377
  %158 = load i32, ptr addrspace(271) %157, align 4, !dbg !3377
  %159 = and i32 %158, 512, !dbg !3378
  %160 = icmp eq i32 %159, 0, !dbg !3379
  br i1 %160, label %161, label %178, !dbg !3380

161:                                              ; preds = %147
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 904, !dbg !3381
  %163 = getelementptr inbounds i8, ptr addrspace(271) %162, i32 %156, !dbg !3371
  %164 = load i8, ptr addrspace(271) %163, align 1, !dbg !3382
    #dbg_value(i8 %164, !2957, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !3368)
  %165 = sext i8 %164 to i32, !dbg !3383
    #dbg_value(i32 %165, !2957, !DIExpression(), !3368)
  %166 = add nsw i32 %165, -15, !dbg !3384
  %167 = icmp ult i32 %166, 3, !dbg !3385
  br i1 %167, label %168, label %178, !dbg !3386

168:                                              ; preds = %161
  %169 = load i64, ptr addrspace(271) %9, align 8, !dbg !3387
  %170 = and i64 %169, 16, !dbg !3388
  %171 = icmp eq i64 %170, 0, !dbg !3388
  br i1 %171, label %178, label %172, !dbg !3389

172:                                              ; preds = %168
  %173 = or i64 %169, 536870912, !dbg !3390
  store i64 %173, ptr addrspace(271) %9, align 8, !dbg !3392
  %174 = load i32, ptr addrspace(271) %157, align 4, !dbg !3393
  %175 = or i32 %174, 512, !dbg !3394
  store i32 %175, ptr addrspace(271) %157, align 4, !dbg !3395
  %176 = sext i8 %23 to i32, !dbg !3396
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !3397
  store i32 %176, ptr addrspace(271) %177, align 4, !dbg !3398
  br label %178, !dbg !3399

178:                                              ; preds = %161, %147, %172, %168
  %179 = load i32, ptr %0, align 8, !dbg !3400
  %180 = tail call i32 @BtlCharApi_FindIncomingBlast(i32 noundef %179, i32 noundef 0) #9, !dbg !3402
  %181 = icmp eq i32 %180, -1, !dbg !3403
  br i1 %181, label %185, label %182, !dbg !3404

182:                                              ; preds = %178
  %183 = load i64, ptr addrspace(271) %9, align 8, !dbg !3405
  %184 = or i64 %183, 1073741824, !dbg !3407
  store i64 %184, ptr addrspace(271) %9, align 8, !dbg !3408
  br label %185, !dbg !3409

185:                                              ; preds = %182, %178
    #dbg_value(ptr %0, !2985, !DIExpression(), !3410)
    #dbg_value(ptr addrspace(271) poison, !2986, !DIExpression(), !3410)
  %186 = load i32, ptr %0, align 8, !dbg !3413
  %187 = sext i32 %186 to i64, !dbg !3414
  %188 = getelementptr inbounds i32, ptr @gPortTarget, i64 %187, !dbg !3414
  %189 = load i32, ptr %188, align 4, !dbg !3414
  %190 = tail call float @BtlCharApi_GetTechniqueProgress(i32 noundef %189) #9, !dbg !3415
    #dbg_value(float %190, !2987, !DIExpression(), !3410)
  %191 = load i32, ptr %0, align 8, !dbg !3416
  %192 = tail call i32 @BtlCharApi_GetOppSkillKind(i32 noundef %191) #9, !dbg !3417
  %193 = icmp eq i32 %192, 0, !dbg !3418
  br i1 %193, label %209, label %194, !dbg !3419

194:                                              ; preds = %185
    #dbg_value(ptr addrspace(271) %9, !2986, !DIExpression(), !3410)
  %195 = load i32, ptr addrspace(271) %157, align 4, !dbg !3420
  %196 = and i32 %195, 1024, !dbg !3421
  %197 = icmp ne i32 %196, 0, !dbg !3422
  %198 = fcmp oeq float %190, -1.000000e+00
  %199 = select i1 %197, i1 true, i1 %198, !dbg !3423
  br i1 %199, label %209, label %200, !dbg !3423

200:                                              ; preds = %194
  %201 = load i32, ptr %0, align 8, !dbg !3424
  %202 = tail call i32 @BtlCharApi_IsUnk1070Set(i32 noundef %201) #9, !dbg !3425
  %203 = icmp ne i32 %202, 0, !dbg !3426
  %204 = fcmp ogt float %190, 1.000000e+00
  %205 = select i1 %203, i1 true, i1 %204, !dbg !3427
  br i1 %205, label %209, label %206, !dbg !3427

206:                                              ; preds = %200
  %207 = load i64, ptr addrspace(271) %9, align 8, !dbg !3428
  %208 = or i64 %207, 34359738368, !dbg !3430
  store i64 %208, ptr addrspace(271) %9, align 8, !dbg !3431
  br label %209, !dbg !3432

209:                                              ; preds = %200, %194, %185, %206
    #dbg_value(ptr %0, !3015, !DIExpression(), !3433)
    #dbg_value(ptr addrspace(271) %9, !3016, !DIExpression(), !3433)
  %210 = load i32, ptr %0, align 8, !dbg !3436
  %211 = sext i32 %210 to i64, !dbg !3437
  %212 = getelementptr inbounds i32, ptr @gPortTarget, i64 %211, !dbg !3437
  %213 = load i32, ptr %212, align 4, !dbg !3437
  %214 = tail call float @BtlCharApi_GetTechniqueProgress(i32 noundef %213) #9, !dbg !3438
    #dbg_value(float %214, !3017, !DIExpression(), !3433)
  %215 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !3439
  %216 = load ptr addrspace(271), ptr addrspace(271) %215, align 8, !dbg !3440
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %216, i32 164, !dbg !3441
  %218 = load ptr addrspace(271), ptr addrspace(271) %217, align 4, !dbg !3442
    #dbg_value(ptr addrspace(271) %218, !3018, !DIExpression(), !3433)
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 904, !dbg !3443
  %220 = load i32, ptr %0, align 8, !dbg !3444
  %221 = sext i32 %220 to i64, !dbg !3445
  %222 = getelementptr inbounds i32, ptr @gPortTarget, i64 %221, !dbg !3445
  %223 = load i32, ptr %222, align 4, !dbg !3445
  %224 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %223) #9, !dbg !3446
  %225 = getelementptr inbounds i8, ptr addrspace(271) %219, i32 %224, !dbg !3447
  %226 = load i8, ptr addrspace(271) %225, align 1, !dbg !3448
    #dbg_value(i8 %226, !3019, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !3433)
  %227 = load i32, ptr %0, align 8, !dbg !3449
  %228 = tail call i32 @BtlCharApi_GetOppSkillKind(i32 noundef %227) #9, !dbg !3450
  %229 = icmp eq i32 %228, 0, !dbg !3451
  br i1 %229, label %230, label %234, !dbg !3452

230:                                              ; preds = %209
  %231 = fcmp olt float %214, 0.000000e+00, !dbg !3453
  %232 = fcmp ogt float %214, 1.000000e+00
  %233 = or i1 %231, %232, !dbg !3454
  br i1 %233, label %247, label %240, !dbg !3454

234:                                              ; preds = %209
    #dbg_value(i8 %226, !3019, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !3433)
  %235 = icmp eq i8 %226, 24, !dbg !3455
  br i1 %235, label %236, label %247, !dbg !3456

236:                                              ; preds = %234
  %237 = fcmp olt float %214, 1.000000e+00, !dbg !3457
  %238 = fcmp oge float %214, 3.000000e+00
  %239 = or i1 %237, %238, !dbg !3458
  br i1 %239, label %247, label %240, !dbg !3458

240:                                              ; preds = %230, %236
  %241 = load i32, ptr addrspace(271) %157, align 4, !dbg !3459
  %242 = and i32 %241, 128, !dbg !3460
  %243 = icmp eq i32 %242, 0, !dbg !3460
  br i1 %243, label %244, label %247, !dbg !3461

244:                                              ; preds = %240
  %245 = load i64, ptr addrspace(271) %9, align 8, !dbg !3462
  %246 = or i64 %245, 2147483648, !dbg !3464
  store i64 %246, ptr addrspace(271) %9, align 8, !dbg !3465
  br label %247, !dbg !3466

247:                                              ; preds = %236, %234, %230, %244, %240
  %248 = load i32, ptr addrspace(271) %157, align 4, !dbg !3467
  %249 = and i32 %248, 32768, !dbg !3469
  %250 = icmp eq i32 %249, 0, !dbg !3470
  br i1 %250, label %251, label %263, !dbg !3471

251:                                              ; preds = %247
  %252 = and i64 %11, 4398046511104, !dbg !3472
  %253 = icmp eq i64 %252, 0, !dbg !3475
  br i1 %253, label %257, label %254, !dbg !3476

254:                                              ; preds = %251
  %255 = load i64, ptr addrspace(271) %9, align 8, !dbg !3477
  %256 = or i64 %255, 70368744177664, !dbg !3479
  store i64 %256, ptr addrspace(271) %9, align 8, !dbg !3480
  br label %257, !dbg !3481

257:                                              ; preds = %254, %251
  %258 = and i64 %11, 8796093022208, !dbg !3482
  %259 = icmp eq i64 %258, 0, !dbg !3484
  br i1 %259, label %263, label %260, !dbg !3485

260:                                              ; preds = %257
  %261 = load i64, ptr addrspace(271) %9, align 8, !dbg !3486
  %262 = or i64 %261, 140737488355328, !dbg !3488
  store i64 %262, ptr addrspace(271) %9, align 8, !dbg !3489
  br label %263, !dbg !3490

263:                                              ; preds = %257, %260, %247
  %264 = and i64 %11, 17592186044416, !dbg !3491
  %265 = icmp eq i64 %264, 0, !dbg !3492
  br i1 %265, label %284, label %266, !dbg !3493

266:                                              ; preds = %263
  %267 = load i32, ptr addrspace(271) %157, align 4, !dbg !3494
  %268 = and i32 %267, 16384, !dbg !3495
  %269 = icmp eq i32 %268, 0, !dbg !3496
  br i1 %269, label %270, label %284, !dbg !3497

270:                                              ; preds = %266
    #dbg_value(i32 0, !3202, !DIExpression(), !3498)
  %271 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !3499
  %272 = load i32, ptr addrspace(271) %271, align 4, !dbg !3499
  %273 = icmp sgt i32 %272, 0, !dbg !3501
  br i1 %273, label %274, label %281, !dbg !3502

274:                                              ; preds = %270
  %275 = shl i32 %272, 3, !dbg !3503
  %276 = getelementptr inbounds i8, ptr addrspace(271) %7, i32 %275, !dbg !3505
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 12, !dbg !3505
  %278 = load i32, ptr addrspace(271) %277, align 4, !dbg !3506
    #dbg_value(i32 %278, !3202, !DIExpression(), !3498)
  %279 = add nsw i32 %278, -83, !dbg !3507
  %280 = icmp ult i32 %279, 2, !dbg !3509
    #dbg_value(i32 poison, !3202, !DIExpression(), !3498)
  br i1 %280, label %284, label %281, !dbg !3510

281:                                              ; preds = %270, %274
  %282 = load i64, ptr addrspace(271) %9, align 8, !dbg !3511
  %283 = or i64 %282, 35184372088832, !dbg !3513
  store i64 %283, ptr addrspace(271) %9, align 8, !dbg !3514
  br label %284, !dbg !3515

284:                                              ; preds = %274, %281, %266, %263
    #dbg_value(ptr %0, !3057, !DIExpression(), !3516)
    #dbg_value(ptr addrspace(271) poison, !3058, !DIExpression(), !3516)
  %285 = load i32, ptr %0, align 8, !dbg !3519
  %286 = tail call i64 @BtlCharApi_GetUnk1288(i32 noundef %285) #9, !dbg !3520
  %287 = and i64 %286, 35184372088832, !dbg !3521
  %288 = icmp eq i64 %287, 0, !dbg !3522
  br i1 %288, label %296, label %289, !dbg !3523

289:                                              ; preds = %284
    #dbg_value(ptr addrspace(271) %9, !3058, !DIExpression(), !3516)
  %290 = load i32, ptr addrspace(271) %157, align 4, !dbg !3524
  %291 = and i32 %290, 256, !dbg !3525
  %292 = icmp eq i32 %291, 0, !dbg !3525
  br i1 %292, label %293, label %296, !dbg !3526

293:                                              ; preds = %289
  %294 = load i64, ptr addrspace(271) %9, align 8, !dbg !3527
  %295 = or i64 %294, 8589934592, !dbg !3529
  store i64 %295, ptr addrspace(271) %9, align 8, !dbg !3530
  br label %296, !dbg !3531

296:                                              ; preds = %284, %293, %289
    #dbg_value(ptr %0, !3075, !DIExpression(), !3532)
  %297 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !3535
  %298 = load ptr addrspace(271), ptr addrspace(271) %297, align 8, !dbg !3536
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %298, i32 164, !dbg !3537
  %300 = load ptr addrspace(271), ptr addrspace(271) %299, align 4, !dbg !3538
    #dbg_value(ptr addrspace(271) %300, !3076, !DIExpression(), !3532)
    #dbg_value(ptr addrspace(271) %7, !3079, !DIExpression(), !3532)
  %301 = load i32, ptr %0, align 8, !dbg !3539
  %302 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %301) #9, !dbg !3540
    #dbg_value(i32 %302, !3077, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3532)
  %303 = load i32, ptr %0, align 8, !dbg !3541
  %304 = sext i32 %303 to i64, !dbg !3542
  %305 = getelementptr inbounds i32, ptr @gPortTarget, i64 %304, !dbg !3542
  %306 = load i32, ptr %305, align 4, !dbg !3542
  %307 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %306) #9, !dbg !3543
    #dbg_value(i32 %307, !3077, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3532)
  %308 = getelementptr inbounds nuw i8, ptr addrspace(271) %300, i32 904, !dbg !3544
  %309 = getelementptr inbounds i8, ptr addrspace(271) %308, i32 %302, !dbg !3545
  %310 = load i8, ptr addrspace(271) %309, align 1, !dbg !3546
    #dbg_value(i8 %310, !3078, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !3532)
    #dbg_value(i8 poison, !3078, !DIExpression(DW_OP_LLVM_fragment, 8, 8), !3532)
    #dbg_value(i32 poison, !3080, !DIExpression(), !3532)
  %311 = icmp eq i8 %310, 26, !dbg !3547
  br i1 %311, label %312, label %334, !dbg !3548

312:                                              ; preds = %296
  %313 = icmp slt i32 %307, 60, !dbg !3549
  %314 = select i1 %313, i32 -55, i32 -60, !dbg !3550
  %315 = add nsw i32 %314, %307, !dbg !3550
    #dbg_value(i32 %315, !3080, !DIExpression(), !3532)
  %316 = icmp ult i32 %315, 4, !dbg !3551
  br i1 %316, label %317, label %334, !dbg !3552

317:                                              ; preds = %312
  %318 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !3553
  %319 = load i32, ptr addrspace(271) %318, align 4, !dbg !3553
  %320 = icmp eq i32 %319, 0, !dbg !3554
  br i1 %320, label %327, label %321, !dbg !3555

321:                                              ; preds = %317
  %322 = shl i32 %319, 3, !dbg !3556
  %323 = getelementptr inbounds i8, ptr addrspace(271) %7, i32 %322, !dbg !3557
  %324 = getelementptr inbounds nuw i8, ptr addrspace(271) %323, i32 12, !dbg !3557
  %325 = load i32, ptr addrspace(271) %324, align 4, !dbg !3557
  %326 = icmp eq i32 %325, 71, !dbg !3558
  br i1 %326, label %334, label %327, !dbg !3559

327:                                              ; preds = %317, %321
  %328 = load i32, ptr %0, align 8, !dbg !3560
  %329 = tail call i32 @BtlCharApi_TestFlag66(i32 noundef %328) #9, !dbg !3561
  %330 = icmp eq i32 %329, 1, !dbg !3562
  br i1 %330, label %331, label %334, !dbg !3563

331:                                              ; preds = %327
  %332 = load i64, ptr addrspace(271) %9, align 8, !dbg !3564
  %333 = or i64 %332, 17179869184, !dbg !3566
  store i64 %333, ptr addrspace(271) %9, align 8, !dbg !3567
  br label %334, !dbg !3568

334:                                              ; preds = %296, %321, %312, %331, %327
  %335 = icmp ult i32 %98, 6, !dbg !3569
  br i1 %335, label %336, label %339, !dbg !3571

336:                                              ; preds = %334
  %337 = load i64, ptr addrspace(271) %9, align 8, !dbg !3572
  %338 = or i64 %337, 17592186044416, !dbg !3574
  store i64 %338, ptr addrspace(271) %9, align 8, !dbg !3575
  br label %339, !dbg !3576

339:                                              ; preds = %336, %334
    #dbg_value(ptr %0, !3120, !DIExpression(), !3577)
    #dbg_value(ptr addrspace(271) poison, !3121, !DIExpression(), !3577)
  %340 = load i32, ptr %0, align 8, !dbg !3580
  %341 = tail call i32 @BtlCharApi_GetOppSkillKind(i32 noundef %340) #9, !dbg !3581
    #dbg_value(i32 %341, !3122, !DIExpression(), !3577)
  %342 = add i32 %341, -1, !dbg !3582
  %343 = icmp ult i32 %342, 2, !dbg !3582
  br i1 %343, label %344, label %351, !dbg !3582

344:                                              ; preds = %339
    #dbg_value(ptr addrspace(271) %9, !3121, !DIExpression(), !3577)
  %345 = load i32, ptr addrspace(271) %157, align 4, !dbg !3583
  %346 = and i32 %345, 2048, !dbg !3584
  %347 = icmp eq i32 %346, 0, !dbg !3584
  br i1 %347, label %348, label %351, !dbg !3585

348:                                              ; preds = %344
  %349 = load i64, ptr addrspace(271) %9, align 8, !dbg !3586
  %350 = or i64 %349, 68719476736, !dbg !3588
  store i64 %350, ptr addrspace(271) %9, align 8, !dbg !3589
  br label %351, !dbg !3590

351:                                              ; preds = %339, %348, %344
    #dbg_value(ptr %0, !3138, !DIExpression(), !3591)
    #dbg_value(ptr addrspace(271) poison, !3139, !DIExpression(), !3591)
  %352 = load i32, ptr %0, align 8, !dbg !3594
  %353 = tail call i32 @BtlCharApi_GetOppSkillKind(i32 noundef %352) #9, !dbg !3595
    #dbg_value(i32 %353, !3140, !DIExpression(), !3591)
  %354 = icmp eq i32 %353, 3, !dbg !3596
  br i1 %354, label %355, label %366, !dbg !3596

355:                                              ; preds = %351
    #dbg_value(ptr addrspace(271) %9, !3139, !DIExpression(), !3591)
  %356 = load i32, ptr addrspace(271) %157, align 4, !dbg !3597
  %357 = and i32 %356, 4096, !dbg !3598
  %358 = icmp eq i32 %357, 0, !dbg !3598
  br i1 %358, label %359, label %366, !dbg !3599

359:                                              ; preds = %355
  %360 = and i32 %356, 8, !dbg !3600
  %361 = load i64, ptr addrspace(271) %9, align 8, !dbg !3603
  %362 = zext nneg i32 %360 to i64, !dbg !3604
  %363 = shl nuw nsw i64 %362, 59, !dbg !3604
  %364 = or i64 %361, %363, !dbg !3604
  %365 = or i64 %364, 137438953472, !dbg !3605
  store i64 %365, ptr addrspace(271) %9, align 8, !dbg !3606
  br label %366, !dbg !3607

366:                                              ; preds = %351, %359, %355
    #dbg_value(ptr %0, !3156, !DIExpression(), !3608)
    #dbg_value(ptr addrspace(271) poison, !3157, !DIExpression(), !3608)
  %367 = load i32, ptr %0, align 8, !dbg !3611
  %368 = tail call i32 @BtlCharApi_GetOppSkillKind(i32 noundef %367) #9, !dbg !3612
    #dbg_value(i32 %368, !3158, !DIExpression(), !3608)
  %369 = icmp eq i32 %368, 0, !dbg !3613
  br i1 %369, label %370, label %377, !dbg !3613

370:                                              ; preds = %366
    #dbg_value(ptr addrspace(271) %9, !3157, !DIExpression(), !3608)
  %371 = load i32, ptr addrspace(271) %157, align 4, !dbg !3614
  %372 = and i32 %371, 8192, !dbg !3615
  %373 = icmp eq i32 %372, 0, !dbg !3615
  br i1 %373, label %374, label %377, !dbg !3616

374:                                              ; preds = %370
  %375 = load i64, ptr addrspace(271) %9, align 8, !dbg !3617
  %376 = or i64 %375, 274877906944, !dbg !3619
  store i64 %376, ptr addrspace(271) %9, align 8, !dbg !3620
  br label %377, !dbg !3621

377:                                              ; preds = %366, %374, %370
    #dbg_value(ptr %0, !3174, !DIExpression(), !3622)
  %378 = load i32, ptr %0, align 8, !dbg !3625
  %379 = tail call i32 @BtlCharApi_IsOppSkillFlag4(i32 noundef %378) #9, !dbg !3626
    #dbg_value(i32 %379, !3175, !DIExpression(), !3622)
  %380 = load i32, ptr %0, align 8, !dbg !3627
  %381 = tail call i32 @BtlCharApi_GetParamFlags(i32 noundef %380) #9, !dbg !3628
    #dbg_value(i32 %381, !3176, !DIExpression(), !3622)
  %382 = icmp eq i32 %379, 0, !dbg !3629
    #dbg_value(i1 %382, !3177, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3622)
  %383 = and i32 %381, 2, !dbg !3630
  %384 = icmp eq i32 %383, 0, !dbg !3631
  %385 = select i1 %384, i1 true, i1 %382, !dbg !3632
    #dbg_value(i1 %385, !3177, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3622)
  br i1 %385, label %390, label %386, !dbg !3633

386:                                              ; preds = %377, %36, %27
  %387 = phi i64 [ 1125899906842624, %36 ], [ 2251799813685248, %27 ], [ 549755813888, %377 ]
  %388 = load i64, ptr addrspace(271) %9, align 8, !dbg !3207
  %389 = or i64 %388, %387, !dbg !3207
  store i64 %389, ptr addrspace(271) %9, align 8, !dbg !3207
  br label %390, !dbg !3634

390:                                              ; preds = %386, %36, %27, %377
  ret void, !dbg !3634
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiSense_IsSteep(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3635 {
  %2 = alloca %struct.AiActVec, align 8, !DIAssignID !3644
    #dbg_assign(i1 poison, !3638, !DIExpression(), !3644, ptr %2, !DIExpression(), !3645)
  %3 = alloca %struct.AiActVec, align 8, !DIAssignID !3646
    #dbg_assign(i1 poison, !3639, !DIExpression(), !3646, ptr %3, !DIExpression(), !3645)
    #dbg_value(ptr %0, !3637, !DIExpression(), !3645)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !3647
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !3648
  %4 = load i32, ptr %0, align 8, !dbg !3649
  call void @BtlCharApi_GetPos(i32 noundef %4, ptr noundef nonnull %2) #9, !dbg !3650
  %5 = load i32, ptr %0, align 8, !dbg !3651
  %6 = sext i32 %5 to i64, !dbg !3652
  %7 = getelementptr inbounds i32, ptr @gPortTarget, i64 %6, !dbg !3652
  %8 = load i32, ptr %7, align 4, !dbg !3652
  call void @BtlCharApi_GetPos(i32 noundef %8, ptr noundef nonnull %3) #9, !dbg !3653
  %9 = call float @Vec3_Dist(ptr noundef nonnull %3, ptr noundef nonnull %2) #9, !dbg !3654
  %10 = fcmp olt float %9, 3.000000e+01, !dbg !3656
  br i1 %10, label %25, label %11, !dbg !3657

11:                                               ; preds = %1
  %12 = call float @Vec3_Dist(ptr noundef nonnull %3, ptr noundef nonnull %2) #9, !dbg !3658
    #dbg_value(float %12, !3641, !DIExpression(), !3659)
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3660
  %14 = load float, ptr %13, align 4, !dbg !3660
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !3661
  %16 = load float, ptr %15, align 4, !dbg !3661
  %17 = fsub float %14, %16, !dbg !3662
    #dbg_value(float %17, !3643, !DIExpression(), !3659)
  %18 = call float @Port_atan2f(float noundef %17, float noundef %12) #9, !dbg !3663
    #dbg_value(float poison, !3640, !DIExpression(), !3645)
  %19 = fcmp ogt float %18, 0.000000e+00, !dbg !3664
  br i1 %19, label %20, label %22, !dbg !3666

20:                                               ; preds = %11
    #dbg_value(float poison, !3640, !DIExpression(), !3645)
  %21 = fcmp olt float %18, 0x3FE6666660000000, !dbg !3667
  br i1 %21, label %24, label %25, !dbg !3670

22:                                               ; preds = %11
  %23 = fcmp ogt float %18, 0xBFE6666660000000, !dbg !3671
  br i1 %23, label %24, label %25, !dbg !3674

24:                                               ; preds = %22, %20
  br label %25, !dbg !3675

25:                                               ; preds = %22, %20, %1, %24
  %26 = phi i32 [ 1, %20 ], [ 0, %24 ], [ 0, %1 ], [ 1, %22 ], !dbg !3645
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !3676
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !3676
  ret i32 %26, !dbg !3677
}

; Function Attrs: noimplicitfloat
declare !dbg !3678 dso_local float @Vec3_Dist(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3679 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiSense_Derived(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !3682 {
    #dbg_value(ptr %0, !3684, !DIExpression(), !3691)
  %2 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !3692
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 8, !dbg !3693
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 164, !dbg !3694
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !3695
    #dbg_value(ptr addrspace(271) %5, !3685, !DIExpression(), !3691)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !3696
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !3697
    #dbg_value(ptr addrspace(271) %7, !3688, !DIExpression(), !3691)
  %8 = load i32, ptr %0, align 8, !dbg !3698
  %9 = tail call i64 @BtlCharApi_GetUnk1288(i32 noundef %8) #9, !dbg !3699
    #dbg_value(i64 %9, !3689, !DIExpression(), !3691)
  %10 = load i32, ptr %0, align 8, !dbg !3700
  %11 = sext i32 %10 to i64, !dbg !3701
  %12 = getelementptr inbounds i32, ptr @gPortTarget, i64 %11, !dbg !3701
  %13 = load i32, ptr %12, align 4, !dbg !3701
  %14 = tail call i32 @BtlCharApi_GetStunTimer(i32 noundef %13) #9, !dbg !3702
    #dbg_value(i32 %14, !3690, !DIExpression(), !3691)
  %15 = load i32, ptr %0, align 8, !dbg !3703
  %16 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %15) #9, !dbg !3704
    #dbg_value(i32 %16, !3686, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3691)
  %17 = load i32, ptr %0, align 8, !dbg !3705
  %18 = sext i32 %17 to i64, !dbg !3706
  %19 = getelementptr inbounds i32, ptr @gPortTarget, i64 %18, !dbg !3706
  %20 = load i32, ptr %19, align 4, !dbg !3706
  %21 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %20) #9, !dbg !3707
    #dbg_value(i32 %21, !3686, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3691)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 904, !dbg !3708
  %23 = getelementptr inbounds i8, ptr addrspace(271) %22, i32 %16, !dbg !3709
  %24 = load i8, ptr addrspace(271) %23, align 1, !dbg !3710
    #dbg_value(i8 %24, !3687, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !3691)
  %25 = getelementptr inbounds i8, ptr addrspace(271) %22, i32 %21, !dbg !3711
  %26 = load i8, ptr addrspace(271) %25, align 1, !dbg !3712
    #dbg_value(i8 %26, !3687, !DIExpression(DW_OP_LLVM_fragment, 8, 8), !3691)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 20, !dbg !3713
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !3713
  %29 = and i32 %28, 1, !dbg !3715
  %30 = icmp eq i32 %29, 0, !dbg !3716
  %31 = load i64, ptr addrspace(271) %7, align 8, !dbg !3717
  %32 = select i1 %30, i64 16384, i64 8192
  %33 = or i64 %31, %32, !dbg !3717
  store i64 %33, ptr addrspace(271) %7, align 8, !dbg !3717
  %34 = load i32, ptr %0, align 8, !dbg !3718
  %35 = tail call i32 @BtlSide_IsPoweredUp(i32 noundef %34) #9, !dbg !3720
  %36 = icmp eq i32 %35, 0, !dbg !3721
  %37 = load i64, ptr addrspace(271) %7, align 8, !dbg !3722
  br i1 %36, label %40, label %38, !dbg !3724

38:                                               ; preds = %1
  %39 = or i64 %37, 32768, !dbg !3725
  store i64 %39, ptr addrspace(271) %7, align 8, !dbg !3727
  br label %40, !dbg !3728

40:                                               ; preds = %38, %1
  %41 = phi i64 [ %39, %38 ], [ %37, %1 ], !dbg !3722
  %42 = and i64 %41, 16, !dbg !3729
  %43 = icmp eq i64 %42, 0, !dbg !3730
  br i1 %43, label %48, label %44, !dbg !3731

44:                                               ; preds = %40
  %45 = or i64 %41, 128, !dbg !3732
  store i64 %45, ptr addrspace(271) %7, align 8, !dbg !3734
  %46 = and i64 %41, 32768, !dbg !3735
  %47 = icmp eq i64 %46, 0, !dbg !3737
  br i1 %47, label %65, label %62, !dbg !3738

48:                                               ; preds = %40
  %49 = and i64 %41, 32, !dbg !3739
  %50 = icmp eq i64 %49, 0, !dbg !3741
  br i1 %50, label %55, label %51, !dbg !3742

51:                                               ; preds = %48
  %52 = or i64 %41, 256, !dbg !3743
  store i64 %52, ptr addrspace(271) %7, align 8, !dbg !3745
  %53 = and i64 %41, 32768, !dbg !3746
  %54 = icmp eq i64 %53, 0, !dbg !3748
  br i1 %54, label %65, label %62, !dbg !3749

55:                                               ; preds = %48
  %56 = and i64 %41, 64, !dbg !3750
  %57 = icmp eq i64 %56, 0, !dbg !3752
  br i1 %57, label %65, label %58, !dbg !3753

58:                                               ; preds = %55
  %59 = or i64 %41, 512, !dbg !3754
  store i64 %59, ptr addrspace(271) %7, align 8, !dbg !3756
  %60 = and i64 %41, 32768, !dbg !3757
  %61 = icmp eq i64 %60, 0, !dbg !3759
  br i1 %61, label %65, label %62, !dbg !3760

62:                                               ; preds = %58, %51, %44
  %63 = phi i64 [ 1152, %44 ], [ 2304, %51 ], [ 4608, %58 ]
  %64 = or i64 %41, %63, !dbg !3761
  store i64 %64, ptr addrspace(271) %7, align 8, !dbg !3761
  br label %65, !dbg !3762

65:                                               ; preds = %62, %51, %58, %55, %44
  %66 = tail call i32 @BtlAiSense_IsSteep(ptr noundef nonnull %0) #11, !dbg !3762
  %67 = icmp eq i32 %66, 0, !dbg !3764
  br i1 %67, label %71, label %68, !dbg !3765

68:                                               ; preds = %65
  %69 = load i64, ptr addrspace(271) %7, align 8, !dbg !3766
  %70 = or i64 %69, 8388608, !dbg !3768
  store i64 %70, ptr addrspace(271) %7, align 8, !dbg !3769
  br label %71, !dbg !3770

71:                                               ; preds = %68, %65
  %72 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !3771
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 12, !dbg !3773
  %74 = load i32, ptr addrspace(271) %73, align 4, !dbg !3773
  %75 = and i32 %74, 1, !dbg !3774
  %76 = icmp eq i32 %75, 0, !dbg !3775
  br i1 %76, label %80, label %77, !dbg !3776

77:                                               ; preds = %71
  %78 = load i64, ptr addrspace(271) %7, align 8, !dbg !3777
  %79 = or i64 %78, 16777216, !dbg !3779
  store i64 %79, ptr addrspace(271) %7, align 8, !dbg !3780
  br label %80, !dbg !3781

80:                                               ; preds = %77, %71
  %81 = and i64 %9, 273536256511, !dbg !3782
  %82 = icmp eq i64 %81, 0, !dbg !3784
  br i1 %82, label %86, label %83, !dbg !3785

83:                                               ; preds = %80
  %84 = load i64, ptr addrspace(271) %7, align 8, !dbg !3786
  %85 = or i64 %84, 33554432, !dbg !3788
  store i64 %85, ptr addrspace(271) %7, align 8, !dbg !3789
  br label %86, !dbg !3790

86:                                               ; preds = %83, %80
  %87 = icmp eq i8 %26, 6, !dbg !3791
  %88 = icmp sgt i32 %14, 0
  %89 = select i1 %87, i1 true, i1 %88, !dbg !3793
  br i1 %89, label %90, label %93, !dbg !3793

90:                                               ; preds = %86
  %91 = load i64, ptr addrspace(271) %7, align 8, !dbg !3794
  %92 = or i64 %91, 65536, !dbg !3796
  store i64 %92, ptr addrspace(271) %7, align 8, !dbg !3797
  br label %93, !dbg !3798

93:                                               ; preds = %86, %90
  %94 = add i8 %26, -3, !dbg !3799
  %95 = icmp ult i8 %94, 5, !dbg !3801
  %96 = icmp ne i8 %26, 6
  %97 = and i1 %96, %95, !dbg !3802
  %98 = load i32, ptr addrspace(271) %27, align 4, !dbg !3803
  br i1 %97, label %99, label %107, !dbg !3802

99:                                               ; preds = %93
  %100 = and i32 %98, 4, !dbg !3804
  %101 = icmp eq i32 %100, 0, !dbg !3807
  %102 = load i64, ptr addrspace(271) %7, align 8, !dbg !3808
  br i1 %101, label %105, label %103, !dbg !3809

103:                                              ; preds = %99
  %104 = or i64 %102, 262144, !dbg !3810
  store i64 %104, ptr addrspace(271) %7, align 8, !dbg !3812
  br label %110, !dbg !3813

105:                                              ; preds = %99
  %106 = or i64 %102, 131072, !dbg !3814
  store i64 %106, ptr addrspace(271) %7, align 8, !dbg !3816
  br label %110

107:                                              ; preds = %93
  %108 = and i32 %98, -5, !dbg !3817
  store i32 %108, ptr addrspace(271) %27, align 4, !dbg !3819
  %109 = load i64, ptr addrspace(271) %7, align 8, !dbg !3820
  br label %110

110:                                              ; preds = %103, %105, %107
  %111 = phi i64 [ %104, %103 ], [ %106, %105 ], [ %109, %107 ], !dbg !3820
  %112 = and i64 %111, 64, !dbg !3822
  %113 = icmp eq i64 %112, 0, !dbg !3823
  br i1 %113, label %117, label %114, !dbg !3824

114:                                              ; preds = %110
  switch i8 %26, label %117 [
    i8 7, label %115
    i8 2, label %115
  ], !dbg !3825

115:                                              ; preds = %114, %114
  %116 = or i64 %111, 524288, !dbg !3828
  store i64 %116, ptr addrspace(271) %7, align 8, !dbg !3830
  br label %117, !dbg !3831

117:                                              ; preds = %114, %115, %110
  %118 = phi i64 [ %111, %114 ], [ %116, %115 ], [ %111, %110 ], !dbg !3832
  %119 = and i64 %118, 48, !dbg !3834
  %120 = icmp eq i64 %119, 0, !dbg !3835
  br i1 %120, label %124, label %121, !dbg !3836

121:                                              ; preds = %117
  switch i8 %26, label %124 [
    i8 5, label %122
    i8 2, label %122
  ], !dbg !3837

122:                                              ; preds = %121, %121
  %123 = or i64 %118, 1048576, !dbg !3840
  store i64 %123, ptr addrspace(271) %7, align 8, !dbg !3842
  br label %124, !dbg !3843

124:                                              ; preds = %121, %122, %117
  %125 = phi i64 [ %118, %121 ], [ %123, %122 ], [ %118, %117 ]
  %126 = icmp eq i8 %24, 11, !dbg !3844
  br i1 %126, label %127, label %129, !dbg !3846

127:                                              ; preds = %124
  %128 = or i64 %125, 67108864, !dbg !3847
  store i64 %128, ptr addrspace(271) %7, align 8, !dbg !3849
  br label %129, !dbg !3850

129:                                              ; preds = %127, %124
  ret void, !dbg !3851
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiSense_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !3852 {
    #dbg_value(ptr %0, !3854, !DIExpression(), !3860)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !3861
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3862
    #dbg_value(ptr addrspace(271) %3, !3855, !DIExpression(), !3860)
  %4 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !3863
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 8, !dbg !3864
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 164, !dbg !3865
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !3866
    #dbg_value(ptr addrspace(271) %7, !3856, !DIExpression(), !3860)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 904, !dbg !3867
  %9 = load i32, ptr %0, align 8, !dbg !3868
  %10 = sext i32 %9 to i64, !dbg !3869
  %11 = getelementptr inbounds i32, ptr @gPortTarget, i64 %10, !dbg !3869
  %12 = load i32, ptr %11, align 4, !dbg !3869
  %13 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %12) #9, !dbg !3870
  %14 = getelementptr inbounds i8, ptr addrspace(271) %8, i32 %13, !dbg !3871
  %15 = load i8, ptr addrspace(271) %14, align 1, !dbg !3872
  %16 = sext i8 %15 to i32, !dbg !3873
    #dbg_value(i32 %16, !3857, !DIExpression(), !3860)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !3874
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !3874
  %19 = and i32 %18, -12, !dbg !3875
    #dbg_value(i32 %19, !3858, !DIExpression(), !3860)
  store i64 0, ptr addrspace(271) %3, align 8, !dbg !3876
  store i32 %19, ptr addrspace(271) %17, align 4, !dbg !3877
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !3878
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !3878
  %22 = icmp eq i32 %21, %16, !dbg !3880
  br i1 %22, label %25, label %23, !dbg !3881

23:                                               ; preds = %1
    #dbg_value(i32 5, !3859, !DIExpression(), !3860)
    #dbg_value(i32 %19, !3858, !DIExpression(), !3860)
    #dbg_value(i32 %18, !3858, !DIExpression(DW_OP_constu, 18446744073709551572, DW_OP_and, DW_OP_stack_value), !3860)
    #dbg_value(i32 6, !3859, !DIExpression(), !3860)
    #dbg_value(i32 %18, !3858, !DIExpression(DW_OP_constu, 18446744073709551508, DW_OP_and, DW_OP_stack_value), !3860)
    #dbg_value(i32 7, !3859, !DIExpression(), !3860)
    #dbg_value(i32 %18, !3858, !DIExpression(DW_OP_constu, 18446744073709551380, DW_OP_and, DW_OP_stack_value), !3860)
    #dbg_value(i32 8, !3859, !DIExpression(), !3860)
    #dbg_value(i32 %18, !3858, !DIExpression(DW_OP_constu, 18446744073709551124, DW_OP_and, DW_OP_stack_value), !3860)
    #dbg_value(i32 9, !3859, !DIExpression(), !3860)
    #dbg_value(i32 %18, !3858, !DIExpression(DW_OP_constu, 18446744073709550612, DW_OP_and, DW_OP_stack_value), !3860)
    #dbg_value(i32 10, !3859, !DIExpression(), !3860)
    #dbg_value(i32 %18, !3858, !DIExpression(DW_OP_constu, 18446744073709549588, DW_OP_and, DW_OP_stack_value), !3860)
    #dbg_value(i32 11, !3859, !DIExpression(), !3860)
    #dbg_value(i32 %18, !3858, !DIExpression(DW_OP_constu, 18446744073709547540, DW_OP_and, DW_OP_stack_value), !3860)
    #dbg_value(i32 12, !3859, !DIExpression(), !3860)
    #dbg_value(i32 %18, !3858, !DIExpression(DW_OP_constu, 18446744073709543444, DW_OP_and, DW_OP_stack_value), !3860)
    #dbg_value(i32 13, !3859, !DIExpression(), !3860)
    #dbg_value(i32 %18, !3858, !DIExpression(DW_OP_constu, 18446744073709535252, DW_OP_and, DW_OP_stack_value), !3860)
    #dbg_value(i32 14, !3859, !DIExpression(), !3860)
    #dbg_value(i32 %18, !3858, !DIExpression(DW_OP_constu, 18446744073709518868, DW_OP_and, DW_OP_stack_value), !3860)
    #dbg_value(i32 15, !3859, !DIExpression(), !3860)
    #dbg_value(i32 %18, !3858, !DIExpression(DW_OP_constu, 18446744073709486100, DW_OP_and, DW_OP_stack_value), !3860)
    #dbg_value(i32 16, !3859, !DIExpression(), !3860)
    #dbg_value(i32 %18, !3858, !DIExpression(DW_OP_constu, 18446744073709420564, DW_OP_and, DW_OP_stack_value), !3860)
    #dbg_value(i32 17, !3859, !DIExpression(), !3860)
    #dbg_value(i32 %18, !3858, !DIExpression(DW_OP_constu, 18446744073709289492, DW_OP_and, DW_OP_stack_value), !3860)
    #dbg_value(i32 18, !3859, !DIExpression(), !3860)
    #dbg_value(i32 %18, !3858, !DIExpression(DW_OP_constu, 18446744073709027348, DW_OP_and, DW_OP_stack_value), !3860)
    #dbg_value(i32 19, !3859, !DIExpression(), !3860)
    #dbg_value(i32 %18, !3858, !DIExpression(DW_OP_constu, 18446744073708503060, DW_OP_and, DW_OP_stack_value), !3860)
    #dbg_value(i32 20, !3859, !DIExpression(), !3860)
  %24 = and i32 %18, -2097132, !dbg !3882
    #dbg_value(i32 %24, !3858, !DIExpression(), !3860)
    #dbg_value(i32 21, !3859, !DIExpression(), !3860)
  store i32 %24, ptr addrspace(271) %17, align 4, !dbg !3886
  br label %25, !dbg !3887

25:                                               ; preds = %23, %1
  %26 = tail call i32 @BtlAiSense_Basic(ptr noundef nonnull %0) #11, !dbg !3888
    #dbg_value(ptr %0, !2614, !DIExpression(), !3890)
    #dbg_value(ptr addrspace(271) poison, !2615, !DIExpression(), !3890)
    #dbg_value(ptr addrspace(271) poison, !2618, !DIExpression(), !3890)
  %27 = load i32, ptr %0, align 8, !dbg !3892
  %28 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %27) #9, !dbg !3893
    #dbg_value(i32 %28, !2616, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3890)
  %29 = load i32, ptr %0, align 8, !dbg !3894
  %30 = sext i32 %29 to i64, !dbg !3895
  %31 = getelementptr inbounds i32, ptr @gPortTarget, i64 %30, !dbg !3895
  %32 = load i32, ptr %31, align 4, !dbg !3895
  %33 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %32) #9, !dbg !3896
    #dbg_value(i32 %33, !2616, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3890)
    #dbg_value(i8 poison, !2617, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !3890)
    #dbg_value(i8 poison, !2617, !DIExpression(DW_OP_LLVM_fragment, 8, 8), !3890)
  switch i32 %33, label %37 [
    i32 393, label %34
    i32 151, label %34
  ], !dbg !3897

34:                                               ; preds = %25, %25
    #dbg_value(ptr addrspace(271) %3, !2618, !DIExpression(), !3890)
  %35 = load i32, ptr addrspace(271) %17, align 4, !dbg !3898
  %36 = or i32 %35, 4, !dbg !3899
  store i32 %36, ptr addrspace(271) %17, align 4, !dbg !3900
  br label %37, !dbg !3901

37:                                               ; preds = %25, %34
    #dbg_value(ptr %0, !2638, !DIExpression(), !3902)
  %38 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !3905
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 8, !dbg !3906
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 164, !dbg !3907
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !3907
    #dbg_value(ptr addrspace(271) %41, !2639, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !3902)
  %42 = load i32, ptr %0, align 8, !dbg !3908
  %43 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %42) #9, !dbg !3909
    #dbg_value(i32 %43, !2640, !DIExpression(), !3902)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 1416, !dbg !3910
  %45 = getelementptr inbounds i8, ptr addrspace(271) %44, i32 %43, !dbg !3911
  %46 = load i8, ptr addrspace(271) %45, align 1, !dbg !3911
  %47 = and i8 %46, 1, !dbg !3912
    #dbg_value(i8 %47, !2641, !DIExpression(), !3902)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 904, !dbg !3913
  %49 = getelementptr inbounds i8, ptr addrspace(271) %48, i32 %43, !dbg !3914
  %50 = load i8, ptr addrspace(271) %49, align 1, !dbg !3914
    #dbg_value(i8 %50, !2642, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_constu, 15, DW_OP_minus, DW_OP_stack_value), !3902)
  %51 = load i32, ptr %0, align 8, !dbg !3915
  %52 = tail call i32 @BtlCharApi_CheckUnkCAC(i32 noundef %51) #9, !dbg !3916
    #dbg_value(i32 %52, !2643, !DIExpression(), !3902)
    #dbg_value(ptr addrspace(271) %3, !2644, !DIExpression(), !3902)
  %53 = icmp eq i8 %47, 0, !dbg !3917
  br i1 %53, label %54, label %68, !dbg !3918

54:                                               ; preds = %37
  %55 = sext i8 %50 to i32, !dbg !3919
    #dbg_value(i32 %55, !2642, !DIExpression(DW_OP_constu, 15, DW_OP_minus, DW_OP_stack_value), !3902)
  %56 = add nsw i32 %55, -15, !dbg !3920
    #dbg_value(i32 %56, !2642, !DIExpression(), !3902)
  %57 = icmp ult i32 %56, 3, !dbg !3921
  br i1 %57, label %58, label %67, !dbg !3922

58:                                               ; preds = %54
  %59 = icmp eq i32 %52, 1, !dbg !3923
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !3924
  br i1 %59, label %61, label %62, !dbg !3925

61:                                               ; preds = %58
  store i32 4, ptr addrspace(271) %60, align 8, !dbg !3926
  br label %68, !dbg !3927

62:                                               ; preds = %58
  %63 = load i32, ptr addrspace(271) %60, align 8, !dbg !3928
  %64 = icmp slt i32 %63, 2, !dbg !3929
  %65 = tail call i32 @llvm.smax.i32(i32 %63, i32 1), !dbg !3930
  %66 = add nsw i32 %65, -1, !dbg !3930
  store i32 %66, ptr addrspace(271) %60, align 8, !dbg !3924
  br i1 %64, label %67, label %68, !dbg !3931

67:                                               ; preds = %54, %62
  tail call void @BtlAiSense_Reactions(ptr noundef nonnull %0) #11, !dbg !3932
  tail call void @BtlAiSense_Derived(ptr noundef nonnull %0) #11, !dbg !3933
  br label %68, !dbg !3934

68:                                               ; preds = %37, %61, %62, %67
  ret void, !dbg !3935
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #8

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #10 = { nounwind }
attributes #11 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!169, !170, !171, !172, !173, !174, !175}
!llvm.ident = !{!176}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sAiActChargeRows", scope: !2, file: !157, line: 66, type: !162, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !154, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/battle/btl_ai_act.c", directory: "/src")
!4 = !{!5, !23, !24, !11, !135, !137, !19, !153, !65, !15, !13}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiActEntry", file: !7, line: 27, baseType: !8)
!7 = !DIFile(filename: "include/battle/btl_ai_act.h", directory: "/src")
!8 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiActEntry", file: !7, line: 23, size: 64, elements: !9)
!9 = !{!10, !14, !17}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !8, file: !7, line: 24, baseType: !11, size: 32)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !12, line: 17, baseType: !13)
!12 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!13 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !8, file: !7, line: 25, baseType: !15, size: 8, offset: 32)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !12, line: 13, baseType: !16)
!16 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "pad05", scope: !8, file: !7, line: 26, baseType: !18, size: 24, offset: 40)
!18 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 24, elements: !21)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !12, line: 14, baseType: !20)
!20 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!21 = !{!22}
!22 = !DISubrange(count: 3)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 32)
!24 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !25, size: 32)
!25 = !DISubroutineType(types: !26)
!26 = !{null, !27}
!27 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 64)
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiActSide", file: !7, line: 114, baseType: !29)
!29 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiActSide", file: !7, line: 101, size: 10496, elements: !30)
!30 = !{!31, !32, !33, !34, !38, !39, !40, !59, !86, !100, !116, !131}
!31 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !29, file: !7, line: 102, baseType: !11, size: 32)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !29, file: !7, line: 103, baseType: !11, size: 32, offset: 32)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !29, file: !7, line: 104, baseType: !11, size: 32, offset: 64)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "unk00C", scope: !29, file: !7, line: 105, baseType: !35, size: 96, offset: 96)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 96, elements: !36)
!36 = !{!37}
!37 = !DISubrange(count: 12)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "param", scope: !29, file: !7, line: 106, baseType: !23, size: 32, offset: 192)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "unk01C", scope: !29, file: !7, line: 107, baseType: !35, size: 96, offset: 224)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "act", scope: !29, file: !7, line: 108, baseType: !41, size: 1216, offset: 320)
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiActSeq", file: !7, line: 38, baseType: !42)
!42 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiActSeq", file: !7, line: 30, size: 1216, elements: !43)
!43 = !{!44, !45, !46, !47, !51, !55}
!44 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !42, file: !7, line: 31, baseType: !11, size: 32)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "depth", scope: !42, file: !7, line: 33, baseType: !11, size: 32, offset: 32)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !42, file: !7, line: 34, baseType: !11, size: 32, offset: 64)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "unk0C", scope: !42, file: !7, line: 35, baseType: !48, size: 64, offset: 96)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 64, elements: !49)
!49 = !{!50}
!50 = !DISubrange(count: 2)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "stack", scope: !42, file: !7, line: 36, baseType: !52, size: 512, offset: 160)
!52 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 512, elements: !53)
!53 = !{!54}
!54 = !DISubrange(count: 8)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !42, file: !7, line: 37, baseType: !56, size: 544, offset: 672)
!56 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 544, elements: !57)
!57 = !{!58}
!58 = !DISubrange(count: 68)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "move", scope: !29, file: !7, line: 109, baseType: !60, size: 3072, offset: 1536)
!60 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiActMove", file: !7, line: 50, baseType: !61)
!61 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiActMove", file: !7, line: 41, size: 3072, elements: !62)
!62 = !{!63, !69, !73, !74, !82, !83, !84}
!63 = !DIDerivedType(tag: DW_TAG_member, name: "dist", scope: !61, file: !7, line: 42, baseType: !64, size: 160)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !65, size: 160, elements: !67)
!65 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !12, line: 21, baseType: !66)
!66 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!67 = !{!68}
!68 = !DISubrange(count: 5)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "unk014", scope: !61, file: !7, line: 43, baseType: !70, size: 2624, offset: 160)
!70 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 2624, elements: !71)
!71 = !{!72}
!72 = !DISubrange(count: 328)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !61, file: !7, line: 44, baseType: !11, size: 32, offset: 2784)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "lastPos", scope: !61, file: !7, line: 45, baseType: !75, size: 128, align: 64, offset: 2816)
!75 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiActVec", file: !7, line: 20, baseType: !76)
!76 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiActVec", file: !7, line: 15, size: 128, align: 64, elements: !77)
!77 = !{!78, !79, !80, !81}
!78 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !76, file: !7, line: 16, baseType: !65, size: 32)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !76, file: !7, line: 17, baseType: !65, size: 32, offset: 32)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !76, file: !7, line: 18, baseType: !65, size: 32, offset: 64)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !76, file: !7, line: 19, baseType: !65, size: 32, offset: 96)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "stillTimer", scope: !61, file: !7, line: 46, baseType: !11, size: 32, offset: 2944)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "stuckTimer", scope: !61, file: !7, line: 48, baseType: !11, size: 32, offset: 2976)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "unk178", scope: !61, file: !7, line: 49, baseType: !85, size: 64, offset: 3008)
!85 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 64, elements: !53)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "atk", scope: !29, file: !7, line: 110, baseType: !87, size: 320, offset: 4608)
!87 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiActAtk", file: !7, line: 65, baseType: !88)
!88 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiActAtk", file: !7, line: 53, size: 320, elements: !89)
!89 = !{!90, !91, !92, !93, !94, !95, !96, !97, !98, !99}
!90 = !DIDerivedType(tag: DW_TAG_member, name: "hold", scope: !88, file: !7, line: 54, baseType: !11, size: 32)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "press", scope: !88, file: !7, line: 55, baseType: !11, size: 32, offset: 32)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "charge", scope: !88, file: !7, line: 56, baseType: !65, size: 32, offset: 64)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !88, file: !7, line: 57, baseType: !11, size: 32, offset: 96)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !88, file: !7, line: 58, baseType: !11, size: 32, offset: 128)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "waitTimer", scope: !88, file: !7, line: 59, baseType: !11, size: 32, offset: 160)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "idleTimer", scope: !88, file: !7, line: 60, baseType: !11, size: 32, offset: 192)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "oppKind", scope: !88, file: !7, line: 61, baseType: !11, size: 32, offset: 224)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !88, file: !7, line: 63, baseType: !11, size: 32, offset: 256)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "choice", scope: !88, file: !7, line: 64, baseType: !11, size: 32, offset: 288)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !29, file: !7, line: 111, baseType: !101, size: 704, offset: 4928)
!101 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiActPad", file: !7, line: 84, baseType: !102)
!102 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiActPad", file: !7, line: 72, size: 704, elements: !103)
!103 = !{!104, !105, !106, !107, !111, !112, !113, !114, !115}
!104 = !DIDerivedType(tag: DW_TAG_member, name: "buttons", scope: !102, file: !7, line: 73, baseType: !11, size: 32)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "stickX", scope: !102, file: !7, line: 74, baseType: !65, size: 32, offset: 32)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "stickY", scope: !102, file: !7, line: 75, baseType: !65, size: 32, offset: 64)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "mark", scope: !102, file: !7, line: 76, baseType: !108, size: 448, offset: 96)
!108 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 448, elements: !109)
!109 = !{!110}
!110 = !DISubrange(count: 14)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "flip", scope: !102, file: !7, line: 79, baseType: !11, size: 32, offset: 544)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "accX", scope: !102, file: !7, line: 80, baseType: !65, size: 32, offset: 576)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "accY", scope: !102, file: !7, line: 81, baseType: !65, size: 32, offset: 608)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !102, file: !7, line: 82, baseType: !11, size: 32, offset: 640)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !102, file: !7, line: 83, baseType: !11, size: 32, offset: 672)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "st", scope: !29, file: !7, line: 112, baseType: !117, size: 320, offset: 5632)
!117 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiActStatus", file: !7, line: 98, baseType: !118)
!118 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiActStatus", file: !7, line: 87, size: 320, elements: !119)
!119 = !{!120, !123, !124, !125, !126, !127, !128, !129, !130}
!120 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !118, file: !7, line: 88, baseType: !121, size: 64)
!121 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !12, line: 20, baseType: !122)
!122 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "downTimer", scope: !118, file: !7, line: 89, baseType: !11, size: 32, offset: 64)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "oppClass", scope: !118, file: !7, line: 90, baseType: !11, size: 32, offset: 96)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "oppAction", scope: !118, file: !7, line: 91, baseType: !11, size: 32, offset: 128)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "react", scope: !118, file: !7, line: 92, baseType: !11, size: 32, offset: 160)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "timer18", scope: !118, file: !7, line: 94, baseType: !11, size: 32, offset: 192)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "timer1C", scope: !118, file: !7, line: 95, baseType: !11, size: 32, offset: 224)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "timer20", scope: !118, file: !7, line: 96, baseType: !11, size: 32, offset: 256)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !118, file: !7, line: 97, baseType: !65, size: 32, offset: 288)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "unk2E8", scope: !29, file: !7, line: 113, baseType: !132, size: 4544, offset: 5952)
!132 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 4544, elements: !133)
!133 = !{!134}
!134 = !DISubrange(count: 568)
!135 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !12, line: 18, baseType: !136)
!136 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!137 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !138, size: 32)
!138 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiActTables8", file: !7, line: 129, baseType: !139)
!139 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiActTables8", file: !7, line: 125, size: 11272, elements: !140)
!140 = !{!141, !145, !149}
!141 = !DIDerivedType(tag: DW_TAG_member, name: "unk000", scope: !139, file: !7, line: 126, baseType: !142, size: 7168)
!142 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 7168, elements: !143)
!143 = !{!144}
!144 = !DISubrange(count: 896)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "stateClass", scope: !139, file: !7, line: 127, baseType: !146, size: 4096, offset: 7168)
!146 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 4096, elements: !147)
!147 = !{!148}
!148 = !DISubrange(count: 512)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "stateFlags", scope: !139, file: !7, line: 128, baseType: !150, size: 8, offset: 11264)
!150 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 8, elements: !151)
!151 = !{!152}
!152 = !DISubrange(count: 1)
!153 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 32)
!154 = !{!155, !0}
!155 = !DIGlobalVariableExpression(var: !156, expr: !DIExpression())
!156 = distinct !DIGlobalVariable(scope: null, file: !157, line: 969, type: !158, isLocal: true, isDefinition: true)
!157 = !DIFile(filename: "src/battle/btl_ai_act.c", directory: "/src")
!158 = !DICompositeType(tag: DW_TAG_array_type, baseType: !159, size: 368, elements: !160)
!159 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!160 = !{!161}
!161 = !DISubrange(count: 46)
!162 = !DICompositeType(tag: DW_TAG_array_type, baseType: !163, size: 192, elements: !53)
!163 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !164)
!164 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiActRow", file: !157, line: 55, baseType: !165)
!165 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiActRow", file: !157, line: 53, size: 24, elements: !166)
!166 = !{!167}
!167 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !165, file: !157, line: 54, baseType: !168, size: 24)
!168 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 24, elements: !21)
!169 = !{i32 7, !"Dwarf Version", i32 4}
!170 = !{i32 2, !"Debug Info Version", i32 3}
!171 = !{i32 1, !"wchar_size", i32 2}
!172 = !{i32 8, !"PIC Level", i32 2}
!173 = !{i32 7, !"uwtable", i32 2}
!174 = !{i32 1, !"MaxTLSAlign", i32 65536}
!175 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!176 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!177 = distinct !DISubprogram(name: "BtlAiMove_Dispatch", scope: !157, file: !157, line: 142, type: !25, scopeLine: 142, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !178, keyInstructions: true)
!178 = !{!179, !180}
!179 = !DILocalVariable(name: "s", arg: 1, scope: !177, file: !157, line: 142, type: !27)
!180 = !DILocalVariable(name: "act", scope: !177, file: !157, line: 143, type: !181)
!181 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 32)
!182 = !DILocation(line: 0, scope: !177)
!183 = !DILocation(line: 143, column: 41, scope: !177, atomGroup: 1, atomRank: 3)
!184 = !DILocation(line: 143, column: 37, scope: !177, atomGroup: 1, atomRank: 2)
!185 = !DILocation(line: 145, column: 14, scope: !186)
!186 = distinct !DILexicalBlock(scope: !177, file: !157, line: 145, column: 9)
!187 = !DILocation(line: 145, column: 20, scope: !186, atomGroup: 2, atomRank: 2)
!188 = !DILocation(line: 145, column: 24, scope: !186, atomGroup: 2, atomRank: 1)
!189 = !DILocation(line: 145, column: 129, scope: !186)
!190 = !DILocation(line: 145, column: 144, scope: !186)
!191 = !DILocation(line: 145, column: 27, scope: !186)
!192 = !DILocation(line: 145, column: 27, scope: !186, atomGroup: 3, atomRank: 2)
!193 = !DILocation(line: 145, column: 24, scope: !186, atomGroup: 3, atomRank: 1)
!194 = !DILocation(line: 146, column: 20, scope: !195, atomGroup: 4, atomRank: 1)
!195 = distinct !DILexicalBlock(scope: !186, file: !157, line: 145, column: 149)
!196 = !DILocation(line: 147, column: 9, scope: !195, atomGroup: 5, atomRank: 1)
!197 = !DILocation(line: 149, column: 76, scope: !177)
!198 = !DILocation(line: 149, column: 54, scope: !177)
!199 = !DILocation(line: 149, column: 5, scope: !177)
!200 = !DILocation(line: 150, column: 1, scope: !177)
!201 = !DILocation(line: 150, column: 1, scope: !177, atomGroup: 6, atomRank: 1)
!202 = !DISubprogram(name: "BtlAiSeq_IsInterrupted", scope: !157, file: !157, line: 82, type: !203, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!203 = !DISubroutineType(types: !204)
!204 = !{!11, !27, !11}
!205 = distinct !DISubprogram(name: "BtlAiPad_Clear", scope: !157, file: !157, line: 153, type: !206, scopeLine: 153, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !209, keyInstructions: true)
!206 = !DISubroutineType(types: !207)
!207 = !{null, !208, !11}
!208 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !101, size: 64)
!209 = !{!210, !211, !212}
!210 = !DILocalVariable(name: "pad", arg: 1, scope: !205, file: !157, line: 153, type: !208)
!211 = !DILocalVariable(name: "keep", arg: 2, scope: !205, file: !157, line: 153, type: !11)
!212 = !DILocalVariable(name: "i", scope: !205, file: !157, line: 154, type: !11)
!213 = !DILocation(line: 0, scope: !205)
!214 = !DILocation(line: 156, column: 14, scope: !215, atomGroup: 1, atomRank: 2)
!215 = distinct !DILexicalBlock(scope: !205, file: !157, line: 156, column: 9)
!216 = !DILocation(line: 156, column: 14, scope: !215, atomGroup: 1, atomRank: 1)
!217 = !DILocation(line: 158, column: 13, scope: !218)
!218 = distinct !DILexicalBlock(scope: !219, file: !157, line: 157, column: 35)
!219 = distinct !DILexicalBlock(scope: !220, file: !157, line: 157, column: 9)
!220 = distinct !DILexicalBlock(scope: !215, file: !157, line: 156, column: 20)
!221 = !DILocation(line: 158, column: 26, scope: !218, atomGroup: 5, atomRank: 1)
!222 = !DILocation(line: 158, column: 26, scope: !218, atomGroup: 85, atomRank: 1)
!223 = !DILocation(line: 158, column: 26, scope: !218, atomGroup: 89, atomRank: 1)
!224 = !DILocation(line: 158, column: 26, scope: !218, atomGroup: 93, atomRank: 1)
!225 = !DILocation(line: 158, column: 26, scope: !218, atomGroup: 97, atomRank: 1)
!226 = !DILocation(line: 158, column: 26, scope: !218, atomGroup: 101, atomRank: 1)
!227 = !DILocation(line: 158, column: 26, scope: !218, atomGroup: 105, atomRank: 1)
!228 = !DILocation(line: 158, column: 26, scope: !218, atomGroup: 109, atomRank: 1)
!229 = !DILocation(line: 158, column: 26, scope: !218, atomGroup: 113, atomRank: 1)
!230 = !DILocation(line: 158, column: 26, scope: !218, atomGroup: 117, atomRank: 1)
!231 = !DILocation(line: 158, column: 26, scope: !218, atomGroup: 121, atomRank: 1)
!232 = !DILocation(line: 158, column: 26, scope: !218, atomGroup: 125, atomRank: 1)
!233 = !DILocation(line: 158, column: 26, scope: !218, atomGroup: 129, atomRank: 1)
!234 = !DILocation(line: 158, column: 26, scope: !218, atomGroup: 133, atomRank: 1)
!235 = !DILocation(line: 158, column: 26, scope: !218, atomGroup: 137, atomRank: 1)
!236 = !DILocation(line: 160, column: 14, scope: !220)
!237 = !DILocation(line: 160, column: 19, scope: !220, atomGroup: 8, atomRank: 1)
!238 = !DILocation(line: 161, column: 14, scope: !220)
!239 = !DILocation(line: 161, column: 20, scope: !220, atomGroup: 9, atomRank: 1)
!240 = !DILocation(line: 162, column: 5, scope: !220)
!241 = !DILocation(line: 163, column: 18, scope: !205, atomGroup: 10, atomRank: 1)
!242 = !DILocation(line: 164, column: 10, scope: !205)
!243 = !DILocation(line: 164, column: 17, scope: !205, atomGroup: 11, atomRank: 1)
!244 = !DILocation(line: 165, column: 10, scope: !205)
!245 = !DILocation(line: 165, column: 17, scope: !205, atomGroup: 12, atomRank: 1)
!246 = !DILocation(line: 166, column: 10, scope: !205)
!247 = !DILocation(line: 166, column: 15, scope: !205, atomGroup: 13, atomRank: 1)
!248 = !DILocation(line: 167, column: 10, scope: !205)
!249 = !DILocation(line: 167, column: 15, scope: !205, atomGroup: 14, atomRank: 1)
!250 = !DILocation(line: 168, column: 1, scope: !205, atomGroup: 15, atomRank: 1)
!251 = distinct !DISubprogram(name: "BtlAiPad_AddButtons", scope: !157, file: !157, line: 171, type: !206, scopeLine: 171, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !252, keyInstructions: true)
!252 = !{!253, !254}
!253 = !DILocalVariable(name: "pad", arg: 1, scope: !251, file: !157, line: 171, type: !208)
!254 = !DILocalVariable(name: "bits", arg: 2, scope: !251, file: !157, line: 171, type: !11)
!255 = !DILocation(line: 0, scope: !251)
!256 = !DILocation(line: 172, column: 14, scope: !257)
!257 = distinct !DILexicalBlock(scope: !251, file: !157, line: 172, column: 9)
!258 = !DILocation(line: 172, column: 14, scope: !257, atomGroup: 1, atomRank: 2)
!259 = !DILocation(line: 172, column: 14, scope: !257, atomGroup: 1, atomRank: 1)
!260 = !DILocation(line: 173, column: 22, scope: !261)
!261 = distinct !DILexicalBlock(scope: !257, file: !157, line: 172, column: 24)
!262 = !DILocation(line: 173, column: 22, scope: !261, atomGroup: 2, atomRank: 2)
!263 = !DILocation(line: 173, column: 22, scope: !261, atomGroup: 2, atomRank: 1)
!264 = !DILocation(line: 174, column: 5, scope: !261)
!265 = !DILocation(line: 175, column: 14, scope: !266)
!266 = distinct !DILexicalBlock(scope: !251, file: !157, line: 175, column: 9)
!267 = !DILocation(line: 175, column: 14, scope: !266, atomGroup: 3, atomRank: 2)
!268 = !DILocation(line: 175, column: 14, scope: !266, atomGroup: 3, atomRank: 1)
!269 = !DILocation(line: 176, column: 22, scope: !270)
!270 = distinct !DILexicalBlock(scope: !266, file: !157, line: 175, column: 24)
!271 = !DILocation(line: 176, column: 22, scope: !270, atomGroup: 4, atomRank: 2)
!272 = !DILocation(line: 176, column: 22, scope: !270, atomGroup: 4, atomRank: 1)
!273 = !DILocation(line: 177, column: 5, scope: !270)
!274 = !DILocation(line: 178, column: 14, scope: !275)
!275 = distinct !DILexicalBlock(scope: !251, file: !157, line: 178, column: 9)
!276 = !DILocation(line: 178, column: 14, scope: !275, atomGroup: 5, atomRank: 2)
!277 = !DILocation(line: 178, column: 14, scope: !275, atomGroup: 5, atomRank: 1)
!278 = !DILocation(line: 179, column: 22, scope: !279)
!279 = distinct !DILexicalBlock(scope: !275, file: !157, line: 178, column: 24)
!280 = !DILocation(line: 179, column: 22, scope: !279, atomGroup: 6, atomRank: 2)
!281 = !DILocation(line: 179, column: 22, scope: !279, atomGroup: 6, atomRank: 1)
!282 = !DILocation(line: 180, column: 5, scope: !279)
!283 = !DILocation(line: 181, column: 14, scope: !284)
!284 = distinct !DILexicalBlock(scope: !251, file: !157, line: 181, column: 9)
!285 = !DILocation(line: 181, column: 14, scope: !284, atomGroup: 7, atomRank: 2)
!286 = !DILocation(line: 181, column: 14, scope: !284, atomGroup: 7, atomRank: 1)
!287 = !DILocation(line: 182, column: 22, scope: !288)
!288 = distinct !DILexicalBlock(scope: !284, file: !157, line: 181, column: 24)
!289 = !DILocation(line: 182, column: 22, scope: !288, atomGroup: 8, atomRank: 2)
!290 = !DILocation(line: 182, column: 22, scope: !288, atomGroup: 8, atomRank: 1)
!291 = !DILocation(line: 183, column: 5, scope: !288)
!292 = !DILocation(line: 184, column: 14, scope: !293)
!293 = distinct !DILexicalBlock(scope: !251, file: !157, line: 184, column: 9)
!294 = !DILocation(line: 184, column: 14, scope: !293, atomGroup: 9, atomRank: 2)
!295 = !DILocation(line: 184, column: 14, scope: !293, atomGroup: 9, atomRank: 1)
!296 = !DILocation(line: 185, column: 22, scope: !297)
!297 = distinct !DILexicalBlock(scope: !293, file: !157, line: 184, column: 24)
!298 = !DILocation(line: 185, column: 22, scope: !297, atomGroup: 10, atomRank: 2)
!299 = !DILocation(line: 185, column: 22, scope: !297, atomGroup: 10, atomRank: 1)
!300 = !DILocation(line: 186, column: 5, scope: !297)
!301 = !DILocation(line: 187, column: 14, scope: !302)
!302 = distinct !DILexicalBlock(scope: !251, file: !157, line: 187, column: 9)
!303 = !DILocation(line: 187, column: 14, scope: !302, atomGroup: 11, atomRank: 2)
!304 = !DILocation(line: 187, column: 14, scope: !302, atomGroup: 11, atomRank: 1)
!305 = !DILocation(line: 188, column: 22, scope: !306)
!306 = distinct !DILexicalBlock(scope: !302, file: !157, line: 187, column: 24)
!307 = !DILocation(line: 188, column: 22, scope: !306, atomGroup: 12, atomRank: 2)
!308 = !DILocation(line: 188, column: 22, scope: !306, atomGroup: 12, atomRank: 1)
!309 = !DILocation(line: 189, column: 5, scope: !306)
!310 = !DILocation(line: 190, column: 14, scope: !311)
!311 = distinct !DILexicalBlock(scope: !251, file: !157, line: 190, column: 9)
!312 = !DILocation(line: 190, column: 14, scope: !311, atomGroup: 13, atomRank: 2)
!313 = !DILocation(line: 190, column: 14, scope: !311, atomGroup: 13, atomRank: 1)
!314 = !DILocation(line: 191, column: 22, scope: !315)
!315 = distinct !DILexicalBlock(scope: !311, file: !157, line: 190, column: 24)
!316 = !DILocation(line: 191, column: 22, scope: !315, atomGroup: 14, atomRank: 2)
!317 = !DILocation(line: 191, column: 22, scope: !315, atomGroup: 14, atomRank: 1)
!318 = !DILocation(line: 192, column: 5, scope: !315)
!319 = !DILocation(line: 193, column: 14, scope: !320)
!320 = distinct !DILexicalBlock(scope: !251, file: !157, line: 193, column: 9)
!321 = !DILocation(line: 193, column: 14, scope: !320, atomGroup: 15, atomRank: 2)
!322 = !DILocation(line: 193, column: 14, scope: !320, atomGroup: 15, atomRank: 1)
!323 = !DILocation(line: 194, column: 22, scope: !324)
!324 = distinct !DILexicalBlock(scope: !320, file: !157, line: 193, column: 24)
!325 = !DILocation(line: 194, column: 22, scope: !324, atomGroup: 16, atomRank: 2)
!326 = !DILocation(line: 194, column: 22, scope: !324, atomGroup: 16, atomRank: 1)
!327 = !DILocation(line: 195, column: 5, scope: !324)
!328 = !DILocation(line: 196, column: 14, scope: !329)
!329 = distinct !DILexicalBlock(scope: !251, file: !157, line: 196, column: 9)
!330 = !DILocation(line: 196, column: 14, scope: !329, atomGroup: 17, atomRank: 2)
!331 = !DILocation(line: 196, column: 14, scope: !329, atomGroup: 17, atomRank: 1)
!332 = !DILocation(line: 197, column: 22, scope: !333)
!333 = distinct !DILexicalBlock(scope: !329, file: !157, line: 196, column: 24)
!334 = !DILocation(line: 197, column: 22, scope: !333, atomGroup: 18, atomRank: 2)
!335 = !DILocation(line: 197, column: 22, scope: !333, atomGroup: 18, atomRank: 1)
!336 = !DILocation(line: 198, column: 5, scope: !333)
!337 = !DILocation(line: 199, column: 14, scope: !338)
!338 = distinct !DILexicalBlock(scope: !251, file: !157, line: 199, column: 9)
!339 = !DILocation(line: 199, column: 14, scope: !338, atomGroup: 19, atomRank: 2)
!340 = !DILocation(line: 199, column: 14, scope: !338, atomGroup: 19, atomRank: 1)
!341 = !DILocation(line: 200, column: 22, scope: !342)
!342 = distinct !DILexicalBlock(scope: !338, file: !157, line: 199, column: 24)
!343 = !DILocation(line: 200, column: 22, scope: !342, atomGroup: 20, atomRank: 2)
!344 = !DILocation(line: 200, column: 22, scope: !342, atomGroup: 20, atomRank: 1)
!345 = !DILocation(line: 201, column: 5, scope: !342)
!346 = !DILocation(line: 202, column: 14, scope: !347)
!347 = distinct !DILexicalBlock(scope: !251, file: !157, line: 202, column: 9)
!348 = !DILocation(line: 202, column: 14, scope: !347, atomGroup: 21, atomRank: 2)
!349 = !DILocation(line: 202, column: 14, scope: !347, atomGroup: 21, atomRank: 1)
!350 = !DILocation(line: 203, column: 22, scope: !351)
!351 = distinct !DILexicalBlock(scope: !347, file: !157, line: 202, column: 24)
!352 = !DILocation(line: 203, column: 22, scope: !351, atomGroup: 22, atomRank: 2)
!353 = !DILocation(line: 203, column: 22, scope: !351, atomGroup: 22, atomRank: 1)
!354 = !DILocation(line: 204, column: 5, scope: !351)
!355 = !DILocation(line: 205, column: 14, scope: !356)
!356 = distinct !DILexicalBlock(scope: !251, file: !157, line: 205, column: 9)
!357 = !DILocation(line: 205, column: 14, scope: !356, atomGroup: 23, atomRank: 2)
!358 = !DILocation(line: 205, column: 14, scope: !356, atomGroup: 23, atomRank: 1)
!359 = !DILocation(line: 206, column: 22, scope: !360)
!360 = distinct !DILexicalBlock(scope: !356, file: !157, line: 205, column: 24)
!361 = !DILocation(line: 206, column: 22, scope: !360, atomGroup: 24, atomRank: 2)
!362 = !DILocation(line: 206, column: 22, scope: !360, atomGroup: 24, atomRank: 1)
!363 = !DILocation(line: 207, column: 5, scope: !360)
!364 = !DILocation(line: 208, column: 14, scope: !365)
!365 = distinct !DILexicalBlock(scope: !251, file: !157, line: 208, column: 9)
!366 = !DILocation(line: 208, column: 14, scope: !365, atomGroup: 25, atomRank: 2)
!367 = !DILocation(line: 208, column: 14, scope: !365, atomGroup: 25, atomRank: 1)
!368 = !DILocation(line: 209, column: 22, scope: !369)
!369 = distinct !DILexicalBlock(scope: !365, file: !157, line: 208, column: 24)
!370 = !DILocation(line: 209, column: 22, scope: !369, atomGroup: 26, atomRank: 2)
!371 = !DILocation(line: 209, column: 22, scope: !369, atomGroup: 26, atomRank: 1)
!372 = !DILocation(line: 210, column: 5, scope: !369)
!373 = !DILocation(line: 211, column: 1, scope: !251, atomGroup: 27, atomRank: 1)
!374 = distinct !DISubprogram(name: "BtlAiPad_TrackStill", scope: !157, file: !157, line: 215, type: !25, scopeLine: 215, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !375, keyInstructions: true)
!375 = !{!376, !377, !378, !379, !381}
!376 = !DILocalVariable(name: "s", arg: 1, scope: !374, file: !157, line: 215, type: !27)
!377 = !DILocalVariable(name: "pos", scope: !374, file: !157, line: 216, type: !75)
!378 = !DILocalVariable(name: "d", scope: !374, file: !157, line: 217, type: !75)
!379 = !DILocalVariable(name: "m", scope: !374, file: !157, line: 218, type: !380)
!380 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !60, size: 32)
!381 = !DILocalVariable(name: "len", scope: !374, file: !157, line: 219, type: !65)
!382 = distinct !DIAssignID()
!383 = !DILocation(line: 0, scope: !374)
!384 = distinct !DIAssignID()
!385 = !DILocation(line: 216, column: 5, scope: !374)
!386 = !DILocation(line: 217, column: 5, scope: !374)
!387 = !DILocation(line: 218, column: 40, scope: !374, atomGroup: 1, atomRank: 3)
!388 = !DILocation(line: 218, column: 36, scope: !374, atomGroup: 1, atomRank: 2)
!389 = !DILocation(line: 221, column: 12, scope: !390)
!390 = distinct !DILexicalBlock(scope: !374, file: !157, line: 221, column: 9)
!391 = !DILocation(line: 221, column: 16, scope: !390)
!392 = !DILocation(line: 221, column: 24, scope: !390)
!393 = !DILocation(line: 221, column: 24, scope: !390, atomGroup: 2, atomRank: 2)
!394 = !DILocation(line: 221, column: 24, scope: !390, atomGroup: 2, atomRank: 1)
!395 = !DILocation(line: 222, column: 30, scope: !396)
!396 = distinct !DILexicalBlock(scope: !390, file: !157, line: 221, column: 34)
!397 = !DILocation(line: 222, column: 9, scope: !396)
!398 = !DILocation(line: 223, column: 32, scope: !396)
!399 = !DILocation(line: 223, column: 28, scope: !396)
!400 = !DILocation(line: 223, column: 9, scope: !396)
!401 = !DILocation(line: 224, column: 15, scope: !396, atomGroup: 3, atomRank: 2)
!402 = !DILocation(line: 225, column: 43, scope: !403)
!403 = distinct !DILexicalBlock(scope: !396, file: !157, line: 225, column: 13)
!404 = !DILocation(line: 225, column: 19, scope: !403)
!405 = !DILocation(line: 225, column: 17, scope: !403, atomGroup: 4, atomRank: 2)
!406 = !DILocation(line: 225, column: 17, scope: !403, atomGroup: 4, atomRank: 1)
!407 = !DILocation(line: 226, column: 22, scope: !408)
!408 = distinct !DILexicalBlock(scope: !409, file: !157, line: 226, column: 17)
!409 = distinct !DILexicalBlock(scope: !403, file: !157, line: 225, column: 50)
!410 = !DILocation(line: 226, column: 17, scope: !408)
!411 = !DILocation(line: 226, column: 17, scope: !408, atomGroup: 5, atomRank: 2)
!412 = !DILocation(line: 226, column: 17, scope: !408, atomGroup: 5, atomRank: 1)
!413 = !DILocation(line: 226, column: 33, scope: !408, atomGroup: 6, atomRank: 2)
!414 = !DILocation(line: 226, column: 33, scope: !408, atomGroup: 6, atomRank: 1)
!415 = !DILocation(line: 227, column: 20, scope: !416)
!416 = distinct !DILexicalBlock(scope: !408, file: !157, line: 226, column: 39)
!417 = !DILocation(line: 227, column: 26, scope: !416)
!418 = !DILocation(line: 227, column: 26, scope: !416, atomGroup: 7, atomRank: 2)
!419 = !DILocation(line: 227, column: 26, scope: !416, atomGroup: 7, atomRank: 1)
!420 = !DILocation(line: 228, column: 13, scope: !416)
!421 = !DILocation(line: 230, column: 22, scope: !396, atomGroup: 8, atomRank: 1)
!422 = !DILocation(line: 231, column: 5, scope: !396)
!423 = !DILocation(line: 232, column: 12, scope: !424)
!424 = distinct !DILexicalBlock(scope: !390, file: !157, line: 231, column: 12)
!425 = !DILocation(line: 232, column: 23, scope: !424, atomGroup: 9, atomRank: 1)
!426 = !DILocation(line: 233, column: 12, scope: !424)
!427 = !DILocation(line: 233, column: 18, scope: !424)
!428 = !DILocation(line: 233, column: 18, scope: !424, atomGroup: 10, atomRank: 2)
!429 = !DILocation(line: 233, column: 18, scope: !424, atomGroup: 10, atomRank: 1)
!430 = !DILocation(line: 235, column: 1, scope: !374)
!431 = !DILocation(line: 235, column: 1, scope: !374, atomGroup: 11, atomRank: 1)
!432 = !DISubprogram(name: "BtlCharApi_GetPos", scope: !157, file: !157, line: 92, type: !433, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!433 = !DISubroutineType(types: !434)
!434 = !{null, !11, !435}
!435 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !75, size: 64)
!436 = !DISubprogram(name: "Vec3_Sub", scope: !157, file: !157, line: 74, type: !437, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!437 = !DISubroutineType(types: !438)
!438 = !{null, !435, !435, !435}
!439 = !DISubprogram(name: "Vec3_Length", scope: !157, file: !157, line: 76, type: !440, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!440 = !DISubroutineType(types: !441)
!441 = !{!65, !435}
!442 = !DISubprogram(name: "BtlCharApi_GetRadius", scope: !157, file: !157, line: 96, type: !443, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!443 = !DISubroutineType(types: !444)
!444 = !{!65, !11}
!445 = distinct !DISubprogram(name: "BtlAiPad_Set", scope: !157, file: !157, line: 238, type: !446, scopeLine: 238, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !450, keyInstructions: true)
!446 = !DISubroutineType(types: !447)
!447 = !{null, !27, !11, !11, !11, !448, !65, !65}
!448 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !12, line: 15, baseType: !449)
!449 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!450 = !{!451, !452, !453, !454, !455, !456, !457, !458, !460, !461}
!451 = !DILocalVariable(name: "s", arg: 1, scope: !445, file: !157, line: 238, type: !27)
!452 = !DILocalVariable(name: "hold", arg: 2, scope: !445, file: !157, line: 238, type: !11)
!453 = !DILocalVariable(name: "press", arg: 3, scope: !445, file: !157, line: 238, type: !11)
!454 = !DILocalVariable(name: "once", arg: 4, scope: !445, file: !157, line: 238, type: !11)
!455 = !DILocalVariable(name: "special", arg: 5, scope: !445, file: !157, line: 238, type: !448)
!456 = !DILocalVariable(name: "x", arg: 6, scope: !445, file: !157, line: 238, type: !65)
!457 = !DILocalVariable(name: "y", arg: 7, scope: !445, file: !157, line: 238, type: !65)
!458 = !DILocalVariable(name: "pad", scope: !445, file: !157, line: 239, type: !459)
!459 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !101, size: 32)
!460 = !DILocalVariable(name: "i", scope: !445, file: !157, line: 240, type: !11)
!461 = !DILocalVariable(name: "bits", scope: !462, file: !157, line: 244, type: !11)
!462 = distinct !DILexicalBlock(scope: !463, file: !157, line: 243, column: 34)
!463 = distinct !DILexicalBlock(scope: !464, file: !157, line: 243, column: 13)
!464 = distinct !DILexicalBlock(scope: !465, file: !157, line: 242, column: 30)
!465 = distinct !DILexicalBlock(scope: !445, file: !157, line: 242, column: 5)
!466 = !DILocation(line: 0, scope: !445)
!467 = !DILocation(line: 239, column: 41, scope: !445, atomGroup: 1, atomRank: 3)
!468 = !DILocation(line: 239, column: 37, scope: !445, atomGroup: 1, atomRank: 2)
!469 = !DILocation(line: 242, column: 5, scope: !445, atomGroup: 142, atomRank: 1)
!470 = !DILocation(line: 243, column: 15, scope: !463)
!471 = !DILocation(line: 243, column: 28, scope: !463)
!472 = !DILocation(line: 243, column: 28, scope: !463, atomGroup: 5, atomRank: 2)
!473 = !DILocation(line: 243, column: 13, scope: !463, atomGroup: 5, atomRank: 1)
!474 = !DILocation(line: 244, column: 34, scope: !462)
!475 = !DILocation(line: 244, column: 29, scope: !462, atomGroup: 6, atomRank: 2)
!476 = !DILocation(line: 0, scope: !462)
!477 = !DILocation(line: 246, column: 17, scope: !478, atomGroup: 7, atomRank: 2)
!478 = distinct !DILexicalBlock(scope: !462, file: !157, line: 246, column: 17)
!479 = !DILocation(line: 246, column: 17, scope: !478, atomGroup: 7, atomRank: 1)
!480 = !DILocation(line: 247, column: 17, scope: !481)
!481 = distinct !DILexicalBlock(scope: !478, file: !157, line: 246, column: 23)
!482 = !DILocation(line: 248, column: 30, scope: !481)
!483 = !DILocation(line: 248, column: 30, scope: !481, atomGroup: 8, atomRank: 2)
!484 = !DILocation(line: 248, column: 30, scope: !481, atomGroup: 8, atomRank: 1)
!485 = !DILocation(line: 249, column: 13, scope: !481)
!486 = !DILocation(line: 251, column: 15, scope: !487)
!487 = distinct !DILexicalBlock(scope: !464, file: !157, line: 251, column: 13)
!488 = !DILocation(line: 251, column: 28, scope: !487)
!489 = !DILocation(line: 251, column: 28, scope: !487, atomGroup: 9, atomRank: 2)
!490 = !DILocation(line: 0, scope: !464)
!491 = !DILocation(line: 251, column: 13, scope: !487, atomGroup: 9, atomRank: 1)
!492 = !DILocation(line: 252, column: 44, scope: !493)
!493 = distinct !DILexicalBlock(scope: !487, file: !157, line: 251, column: 34)
!494 = !DILocation(line: 252, column: 13, scope: !493)
!495 = !DILocation(line: 253, column: 9, scope: !493)
!496 = !DILocation(line: 254, column: 39, scope: !464)
!497 = !DILocation(line: 254, column: 9, scope: !464)
!498 = !DILocation(line: 242, column: 26, scope: !465, atomGroup: 10, atomRank: 2)
!499 = !DILocation(line: 242, column: 19, scope: !465, atomGroup: 3, atomRank: 1)
!500 = !DILocation(line: 242, column: 5, scope: !445, atomGroup: 4, atomRank: 1)
!501 = distinct !{!501, !502, !503}
!502 = !DILocation(line: 242, column: 5, scope: !445)
!503 = !DILocation(line: 255, column: 5, scope: !445)
!504 = !DILocation(line: 256, column: 15, scope: !505)
!505 = distinct !DILexicalBlock(scope: !445, file: !157, line: 256, column: 9)
!506 = !DILocation(line: 256, column: 24, scope: !505, atomGroup: 12, atomRank: 2)
!507 = !DILocation(line: 256, column: 33, scope: !505, atomGroup: 12, atomRank: 1)
!508 = !DILocation(line: 257, column: 22, scope: !509, atomGroup: 14, atomRank: 1)
!509 = distinct !DILexicalBlock(scope: !505, file: !157, line: 256, column: 54)
!510 = !DILocation(line: 258, column: 5, scope: !509)
!511 = !DILocation(line: 259, column: 5, scope: !445, atomGroup: 15, atomRank: 1)
!512 = !DILocation(line: 261, column: 20, scope: !513)
!513 = distinct !DILexicalBlock(scope: !514, file: !157, line: 261, column: 13)
!514 = distinct !DILexicalBlock(scope: !445, file: !157, line: 259, column: 22)
!515 = !DILocation(line: 261, column: 25, scope: !513)
!516 = !DILocation(line: 261, column: 25, scope: !513, atomGroup: 16, atomRank: 2)
!517 = !DILocation(line: 268, column: 20, scope: !518)
!518 = distinct !DILexicalBlock(scope: !514, file: !157, line: 268, column: 13)
!519 = !DILocation(line: 268, column: 25, scope: !518)
!520 = !DILocation(line: 268, column: 25, scope: !518, atomGroup: 20, atomRank: 2)
!521 = !DILocation(line: 275, column: 15, scope: !522)
!522 = distinct !DILexicalBlock(scope: !514, file: !157, line: 275, column: 13)
!523 = !DILocation(line: 275, column: 28, scope: !522)
!524 = !DILocation(line: 275, column: 28, scope: !522, atomGroup: 24, atomRank: 2)
!525 = !DILocation(line: 275, column: 13, scope: !522, atomGroup: 24, atomRank: 1)
!526 = !DILocation(line: 276, column: 18, scope: !527)
!527 = distinct !DILexicalBlock(scope: !522, file: !157, line: 275, column: 34)
!528 = !DILocation(line: 276, column: 24, scope: !527, atomGroup: 25, atomRank: 1)
!529 = !DILocation(line: 277, column: 26, scope: !527, atomGroup: 26, atomRank: 2)
!530 = !DILocation(line: 277, column: 26, scope: !527, atomGroup: 26, atomRank: 1)
!531 = !DILocation(line: 278, column: 26, scope: !527)
!532 = !DILocation(line: 278, column: 26, scope: !527, atomGroup: 27, atomRank: 2)
!533 = !DILocation(line: 279, column: 9, scope: !527)
!534 = !DILocation(line: 0, scope: !514)
!535 = !DILocation(line: 282, column: 25, scope: !445)
!536 = !DILocation(line: 282, column: 30, scope: !445)
!537 = !DILocation(line: 282, column: 35, scope: !445, atomGroup: 29, atomRank: 2)
!538 = !DILocation(line: 282, column: 10, scope: !445)
!539 = !DILocation(line: 282, column: 17, scope: !445, atomGroup: 29, atomRank: 1)
!540 = !DILocation(line: 283, column: 25, scope: !445)
!541 = !DILocation(line: 283, column: 30, scope: !445)
!542 = !DILocation(line: 283, column: 35, scope: !445, atomGroup: 30, atomRank: 2)
!543 = !DILocation(line: 283, column: 10, scope: !445)
!544 = !DILocation(line: 283, column: 17, scope: !445, atomGroup: 30, atomRank: 1)
!545 = !DILocation(line: 284, column: 15, scope: !445, atomGroup: 31, atomRank: 1)
!546 = !DILocation(line: 285, column: 15, scope: !445, atomGroup: 32, atomRank: 1)
!547 = !DILocation(line: 286, column: 5, scope: !445)
!548 = !DILocation(line: 287, column: 1, scope: !445, atomGroup: 33, atomRank: 1)
!549 = distinct !DISubprogram(name: "BtlAiPad_EndFrame", scope: !157, file: !157, line: 290, type: !550, scopeLine: 290, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !552, keyInstructions: true)
!550 = !DISubroutineType(types: !551)
!551 = !{null, !208}
!552 = !{!553, !554}
!553 = !DILocalVariable(name: "pad", arg: 1, scope: !549, file: !157, line: 290, type: !208)
!554 = !DILocalVariable(name: "i", scope: !549, file: !157, line: 291, type: !11)
!555 = !DILocation(line: 0, scope: !549)
!556 = !DILocation(line: 293, column: 14, scope: !557)
!557 = distinct !DILexicalBlock(scope: !549, file: !157, line: 293, column: 9)
!558 = !DILocation(line: 293, column: 20, scope: !557, atomGroup: 1, atomRank: 2)
!559 = !DILocation(line: 293, column: 20, scope: !557, atomGroup: 1, atomRank: 1)
!560 = !DILocation(line: 294, column: 19, scope: !561, atomGroup: 2, atomRank: 2)
!561 = distinct !DILexicalBlock(scope: !557, file: !157, line: 293, column: 25)
!562 = !DILocation(line: 294, column: 19, scope: !561, atomGroup: 2, atomRank: 1)
!563 = !DILocation(line: 295, column: 5, scope: !561)
!564 = !DILocation(line: 297, column: 22, scope: !565)
!565 = distinct !DILexicalBlock(scope: !566, file: !157, line: 296, column: 30)
!566 = distinct !DILexicalBlock(scope: !549, file: !157, line: 296, column: 5)
!567 = !DILocation(line: 297, column: 22, scope: !565, atomGroup: 6, atomRank: 2)
!568 = !DILocation(line: 297, column: 22, scope: !565, atomGroup: 6, atomRank: 1)
!569 = !DILocation(line: 297, column: 9, scope: !565)
!570 = !DILocation(line: 297, column: 22, scope: !565, atomGroup: 145, atomRank: 2)
!571 = !DILocation(line: 297, column: 22, scope: !565, atomGroup: 145, atomRank: 1)
!572 = !DILocation(line: 297, column: 22, scope: !565, atomGroup: 149, atomRank: 2)
!573 = !DILocation(line: 297, column: 22, scope: !565, atomGroup: 149, atomRank: 1)
!574 = !DILocation(line: 297, column: 22, scope: !565, atomGroup: 153, atomRank: 2)
!575 = !DILocation(line: 297, column: 22, scope: !565, atomGroup: 153, atomRank: 1)
!576 = !DILocation(line: 297, column: 22, scope: !565, atomGroup: 157, atomRank: 2)
!577 = !DILocation(line: 297, column: 22, scope: !565, atomGroup: 157, atomRank: 1)
!578 = !DILocation(line: 297, column: 22, scope: !565, atomGroup: 161, atomRank: 2)
!579 = !DILocation(line: 297, column: 22, scope: !565, atomGroup: 161, atomRank: 1)
!580 = !DILocation(line: 297, column: 22, scope: !565, atomGroup: 165, atomRank: 2)
!581 = !DILocation(line: 297, column: 22, scope: !565, atomGroup: 165, atomRank: 1)
!582 = !DILocation(line: 297, column: 22, scope: !565, atomGroup: 169, atomRank: 2)
!583 = !DILocation(line: 297, column: 22, scope: !565, atomGroup: 169, atomRank: 1)
!584 = !DILocation(line: 297, column: 22, scope: !565, atomGroup: 173, atomRank: 2)
!585 = !DILocation(line: 297, column: 22, scope: !565, atomGroup: 173, atomRank: 1)
!586 = !DILocation(line: 297, column: 22, scope: !565, atomGroup: 177, atomRank: 2)
!587 = !DILocation(line: 297, column: 22, scope: !565, atomGroup: 177, atomRank: 1)
!588 = !DILocation(line: 297, column: 22, scope: !565, atomGroup: 181, atomRank: 2)
!589 = !DILocation(line: 297, column: 22, scope: !565, atomGroup: 181, atomRank: 1)
!590 = !DILocation(line: 297, column: 22, scope: !565, atomGroup: 185, atomRank: 2)
!591 = !DILocation(line: 297, column: 22, scope: !565, atomGroup: 185, atomRank: 1)
!592 = !DILocation(line: 297, column: 22, scope: !565, atomGroup: 189, atomRank: 2)
!593 = !DILocation(line: 297, column: 22, scope: !565, atomGroup: 189, atomRank: 1)
!594 = !DILocation(line: 297, column: 22, scope: !565, atomGroup: 193, atomRank: 2)
!595 = !DILocation(line: 297, column: 22, scope: !565, atomGroup: 193, atomRank: 1)
!596 = !DILocation(line: 299, column: 10, scope: !549)
!597 = !DILocation(line: 299, column: 15, scope: !549)
!598 = !DILocation(line: 299, column: 15, scope: !549, atomGroup: 9, atomRank: 2)
!599 = !DILocation(line: 299, column: 15, scope: !549, atomGroup: 9, atomRank: 1)
!600 = !DILocation(line: 300, column: 1, scope: !549, atomGroup: 10, atomRank: 1)
!601 = distinct !DISubprogram(name: "BtlAiAtk_Reset", scope: !157, file: !157, line: 303, type: !602, scopeLine: 303, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !605, keyInstructions: true)
!602 = !DISubroutineType(types: !603)
!603 = !{null, !11, !604}
!604 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !87, size: 64)
!605 = !{!606, !607}
!606 = !DILocalVariable(name: "side", arg: 1, scope: !601, file: !157, line: 303, type: !11)
!607 = !DILocalVariable(name: "atk", arg: 2, scope: !601, file: !157, line: 303, type: !604)
!608 = !DILocation(line: 0, scope: !601)
!609 = !DILocation(line: 304, column: 15, scope: !601, atomGroup: 1, atomRank: 1)
!610 = !DILocation(line: 305, column: 10, scope: !601)
!611 = !DILocation(line: 305, column: 16, scope: !601, atomGroup: 2, atomRank: 1)
!612 = !DILocation(line: 306, column: 10, scope: !601)
!613 = !DILocation(line: 306, column: 17, scope: !601, atomGroup: 3, atomRank: 1)
!614 = !DILocation(line: 307, column: 18, scope: !601, atomGroup: 4, atomRank: 2)
!615 = !DILocation(line: 307, column: 10, scope: !601)
!616 = !DILocation(line: 307, column: 16, scope: !601, atomGroup: 4, atomRank: 1)
!617 = !DILocation(line: 308, column: 10, scope: !601)
!618 = !DILocation(line: 308, column: 16, scope: !601)
!619 = !DILocation(line: 308, column: 16, scope: !601, atomGroup: 5, atomRank: 2)
!620 = !DILocation(line: 308, column: 16, scope: !601, atomGroup: 5, atomRank: 1)
!621 = !DILocation(line: 309, column: 10, scope: !601)
!622 = !DILocation(line: 309, column: 20, scope: !601, atomGroup: 6, atomRank: 1)
!623 = !DILocation(line: 310, column: 10, scope: !601)
!624 = !DILocation(line: 310, column: 20, scope: !601, atomGroup: 7, atomRank: 1)
!625 = !DILocation(line: 311, column: 1, scope: !601, atomGroup: 8, atomRank: 1)
!626 = !DISubprogram(name: "BtlCharApi_GetUnk974", scope: !157, file: !157, line: 85, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!627 = !DISubroutineType(types: !628)
!628 = !{!11, !11}
!629 = distinct !DISubprogram(name: "BtlAiAtk_RollCharge", scope: !157, file: !157, line: 316, type: !630, scopeLine: 316, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !632, keyInstructions: true)
!630 = !DISubroutineType(types: !631)
!631 = !{!65, !27, !15, !15}
!632 = !{!633, !634, !635, !636, !637, !639, !641, !642, !643}
!633 = !DILocalVariable(name: "s", arg: 1, scope: !629, file: !157, line: 316, type: !27)
!634 = !DILocalVariable(name: "base", arg: 2, scope: !629, file: !157, line: 316, type: !15)
!635 = !DILocalVariable(name: "range", arg: 3, scope: !629, file: !157, line: 316, type: !15)
!636 = !DILocalVariable(name: "roll", scope: !629, file: !157, line: 317, type: !11)
!637 = !DILocalVariable(name: "chance", scope: !629, file: !157, line: 318, type: !638)
!638 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 160, elements: !67)
!639 = !DILocalVariable(name: "opp", scope: !629, file: !157, line: 319, type: !640)
!640 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 32)
!641 = !DILocalVariable(name: "kind", scope: !629, file: !157, line: 320, type: !11)
!642 = !DILocalVariable(name: "ret", scope: !629, file: !157, line: 321, type: !65)
!643 = !DILocalVariable(name: "thr", scope: !629, file: !157, line: 322, type: !11)
!644 = !DILocation(line: 0, scope: !629)
!645 = !DILocation(line: 317, column: 16, scope: !629, atomGroup: 1, atomRank: 2)
!646 = !DILocation(line: 319, column: 39, scope: !629)
!647 = !DILocation(line: 319, column: 68, scope: !629)
!648 = !DILocation(line: 319, column: 53, scope: !629)
!649 = !DILocation(line: 319, column: 39, scope: !629, atomGroup: 3, atomRank: 2)
!650 = !DILocation(line: 320, column: 25, scope: !629)
!651 = !DILocation(line: 320, column: 25, scope: !629, atomGroup: 4, atomRank: 2)
!652 = !DILocation(line: 324, column: 14, scope: !653, atomGroup: 6, atomRank: 2)
!653 = distinct !DILexicalBlock(scope: !629, file: !157, line: 324, column: 9)
!654 = !DILocation(line: 0, scope: !653)
!655 = !DILocation(line: 324, column: 14, scope: !653, atomGroup: 6, atomRank: 1)
!656 = !DILocation(line: 325, column: 61, scope: !657, atomGroup: 7, atomRank: 2)
!657 = distinct !DILexicalBlock(scope: !653, file: !157, line: 324, column: 20)
!658 = !DILocation(line: 329, column: 14, scope: !659, atomGroup: 11, atomRank: 2)
!659 = distinct !DILexicalBlock(scope: !629, file: !157, line: 329, column: 9)
!660 = !DILocation(line: 329, column: 14, scope: !659, atomGroup: 11, atomRank: 1)
!661 = !DILocation(line: 329, column: 14, scope: !659, atomGroup: 197, atomRank: 2)
!662 = !DILocation(line: 329, column: 14, scope: !659, atomGroup: 197, atomRank: 1)
!663 = !DILocation(line: 331, column: 22, scope: !664)
!664 = distinct !DILexicalBlock(scope: !665, file: !157, line: 331, column: 17)
!665 = distinct !DILexicalBlock(scope: !666, file: !157, line: 330, column: 24)
!666 = distinct !DILexicalBlock(scope: !667, file: !157, line: 330, column: 13)
!667 = distinct !DILexicalBlock(scope: !659, file: !157, line: 329, column: 21)
!668 = !DILocation(line: 331, column: 38, scope: !664, atomGroup: 13, atomRank: 2)
!669 = !DILocation(line: 331, column: 38, scope: !664, atomGroup: 13, atomRank: 1)
!670 = !DILocation(line: 332, column: 27, scope: !671, atomGroup: 14, atomRank: 2)
!671 = distinct !DILexicalBlock(scope: !672, file: !157, line: 332, column: 21)
!672 = distinct !DILexicalBlock(scope: !664, file: !157, line: 331, column: 45)
!673 = !DILocation(line: 341, column: 19, scope: !674)
!674 = distinct !DILexicalBlock(scope: !666, file: !157, line: 340, column: 16)
!675 = !DILocation(line: 341, column: 24, scope: !674, atomGroup: 18, atomRank: 2)
!676 = !DILocation(line: 343, column: 22, scope: !677, atomGroup: 19, atomRank: 2)
!677 = distinct !DILexicalBlock(scope: !659, file: !157, line: 343, column: 16)
!678 = !DILocation(line: 343, column: 22, scope: !677, atomGroup: 19, atomRank: 1)
!679 = !DILocation(line: 343, column: 16, scope: !677)
!680 = !DILocation(line: 344, column: 20, scope: !681)
!681 = distinct !DILexicalBlock(scope: !677, file: !157, line: 343, column: 28)
!682 = !DILocation(line: 344, column: 15, scope: !681)
!683 = !DILocation(line: 344, column: 38, scope: !681, atomGroup: 20, atomRank: 2)
!684 = !DILocation(line: 345, column: 5, scope: !681)
!685 = !DILocation(line: 346, column: 5, scope: !629, atomGroup: 22, atomRank: 1)
!686 = !DISubprogram(name: "Rand_Range", scope: !687, file: !687, line: 17, type: !688, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!687 = !DIFile(filename: "include/sys/rand.h", directory: "/src")
!688 = !DISubroutineType(types: !689)
!689 = !{!135, !135}
!690 = distinct !DISubprogram(name: "BtlAiAtk_SetInput", scope: !157, file: !157, line: 351, type: !691, scopeLine: 351, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !693, keyInstructions: true)
!691 = !DISubroutineType(types: !692)
!692 = !{null, !27, !135}
!693 = !{!694, !695, !696, !698, !699, !700, !701, !702, !703}
!694 = !DILocalVariable(name: "s", arg: 1, scope: !690, file: !157, line: 351, type: !27)
!695 = !DILocalVariable(name: "kind", arg: 2, scope: !690, file: !157, line: 351, type: !135)
!696 = !DILocalVariable(name: "atk", scope: !690, file: !157, line: 352, type: !697)
!697 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !87, size: 32)
!698 = !DILocalVariable(name: "action", scope: !690, file: !157, line: 353, type: !11)
!699 = !DILocalVariable(name: "state", scope: !690, file: !157, line: 354, type: !11)
!700 = !DILocalVariable(name: "row", scope: !690, file: !157, line: 355, type: !11)
!701 = !DILocalVariable(name: "bit", scope: !690, file: !157, line: 356, type: !19)
!702 = !DILocalVariable(name: "t", scope: !690, file: !157, line: 357, type: !65)
!703 = !DILocalVariable(name: "dir", scope: !704, file: !157, line: 399, type: !11)
!704 = distinct !DILexicalBlock(scope: !705, file: !157, line: 398, column: 9)
!705 = distinct !DILexicalBlock(scope: !690, file: !157, line: 372, column: 19)
!706 = !DILocation(line: 0, scope: !690)
!707 = !DILocation(line: 352, column: 41, scope: !690, atomGroup: 1, atomRank: 3)
!708 = !DILocation(line: 352, column: 37, scope: !690, atomGroup: 1, atomRank: 2)
!709 = !DILocation(line: 353, column: 42, scope: !690)
!710 = !DILocation(line: 353, column: 18, scope: !690, atomGroup: 2, atomRank: 2)
!711 = !DILocation(line: 354, column: 41, scope: !690)
!712 = !DILocation(line: 354, column: 17, scope: !690, atomGroup: 3, atomRank: 2)
!713 = !DILocation(line: 356, column: 17, scope: !690)
!714 = !DILocation(line: 356, column: 14, scope: !690)
!715 = !DILocation(line: 356, column: 26, scope: !690, atomGroup: 5, atomRank: 3)
!716 = !DILocation(line: 359, column: 21, scope: !717)
!717 = distinct !DILexicalBlock(scope: !690, file: !157, line: 359, column: 9)
!718 = !DILocation(line: 359, column: 29, scope: !717, atomGroup: 6, atomRank: 2)
!719 = !DILocation(line: 359, column: 33, scope: !717, atomGroup: 6, atomRank: 1)
!720 = !DILocation(line: 360, column: 44, scope: !721)
!721 = distinct !DILexicalBlock(scope: !717, file: !157, line: 359, column: 61)
!722 = !DILocation(line: 360, column: 56, scope: !721, atomGroup: 9, atomRank: 2)
!723 = !DILocation(line: 360, column: 50, scope: !721, atomGroup: 9, atomRank: 1)
!724 = !DILocation(line: 360, column: 15, scope: !721, atomGroup: 8, atomRank: 2)
!725 = !DILocation(line: 361, column: 5, scope: !721)
!726 = !DILocation(line: 361, column: 22, scope: !727, atomGroup: 10, atomRank: 2)
!727 = distinct !DILexicalBlock(scope: !717, file: !157, line: 361, column: 16)
!728 = !DILocation(line: 361, column: 22, scope: !727, atomGroup: 10, atomRank: 1)
!729 = !DILocation(line: 362, column: 18, scope: !730, atomGroup: 11, atomRank: 2)
!730 = distinct !DILexicalBlock(scope: !731, file: !157, line: 362, column: 13)
!731 = distinct !DILexicalBlock(scope: !727, file: !157, line: 361, column: 31)
!732 = !DILocation(line: 362, column: 18, scope: !730, atomGroup: 11, atomRank: 1)
!733 = !DILocation(line: 363, column: 24, scope: !734, atomGroup: 12, atomRank: 2)
!734 = distinct !DILexicalBlock(scope: !735, file: !157, line: 363, column: 17)
!735 = distinct !DILexicalBlock(scope: !730, file: !157, line: 362, column: 24)
!736 = !DILocation(line: 0, scope: !734)
!737 = !DILocation(line: 363, column: 24, scope: !734, atomGroup: 12, atomRank: 1)
!738 = !DILocation(line: 364, column: 23, scope: !739)
!739 = distinct !DILexicalBlock(scope: !734, file: !157, line: 363, column: 33)
!740 = !DILocation(line: 364, column: 58, scope: !739, atomGroup: 13, atomRank: 2)
!741 = !DILocation(line: 365, column: 13, scope: !739)
!742 = !DILocation(line: 366, column: 23, scope: !743)
!743 = distinct !DILexicalBlock(scope: !734, file: !157, line: 365, column: 20)
!744 = !DILocation(line: 366, column: 58, scope: !743, atomGroup: 14, atomRank: 2)
!745 = !DILocation(line: 372, column: 5, scope: !690, atomGroup: 16, atomRank: 1)
!746 = !DILocation(line: 374, column: 46, scope: !705)
!747 = !DILocation(line: 374, column: 76, scope: !705)
!748 = !DILocation(line: 374, column: 23, scope: !705, atomGroup: 17, atomRank: 2)
!749 = !DILocation(line: 374, column: 14, scope: !705)
!750 = !DILocation(line: 374, column: 21, scope: !705, atomGroup: 17, atomRank: 1)
!751 = !DILocation(line: 375, column: 25, scope: !752, atomGroup: 18, atomRank: 2)
!752 = distinct !DILexicalBlock(scope: !705, file: !157, line: 375, column: 13)
!753 = !DILocation(line: 375, column: 25, scope: !752, atomGroup: 18, atomRank: 1)
!754 = !DILocation(line: 376, column: 23, scope: !755)
!755 = distinct !DILexicalBlock(scope: !752, file: !157, line: 375, column: 36)
!756 = !DILocation(line: 376, column: 23, scope: !755, atomGroup: 19, atomRank: 2)
!757 = !DILocation(line: 376, column: 23, scope: !755, atomGroup: 19, atomRank: 1)
!758 = !DILocation(line: 377, column: 9, scope: !755)
!759 = !DILocation(line: 378, column: 18, scope: !760)
!760 = distinct !DILexicalBlock(scope: !752, file: !157, line: 377, column: 16)
!761 = !DILocation(line: 378, column: 24, scope: !760)
!762 = !DILocation(line: 378, column: 24, scope: !760, atomGroup: 20, atomRank: 2)
!763 = !DILocation(line: 378, column: 24, scope: !760, atomGroup: 20, atomRank: 1)
!764 = !DILocation(line: 383, column: 36, scope: !705)
!765 = !DILocation(line: 383, column: 13, scope: !705, atomGroup: 22, atomRank: 2)
!766 = !DILocation(line: 384, column: 14, scope: !705)
!767 = !DILocation(line: 384, column: 21, scope: !705, atomGroup: 23, atomRank: 1)
!768 = !DILocation(line: 385, column: 27, scope: !705)
!769 = !DILocation(line: 385, column: 22, scope: !705)
!770 = !DILocation(line: 385, column: 19, scope: !705)
!771 = !DILocation(line: 385, column: 19, scope: !705, atomGroup: 24, atomRank: 2)
!772 = !DILocation(line: 385, column: 19, scope: !705, atomGroup: 24, atomRank: 1)
!773 = !DILocation(line: 386, column: 15, scope: !774, atomGroup: 25, atomRank: 2)
!774 = distinct !DILexicalBlock(scope: !705, file: !157, line: 386, column: 13)
!775 = !DILocation(line: 386, column: 15, scope: !774, atomGroup: 25, atomRank: 1)
!776 = !DILocation(line: 387, column: 18, scope: !777)
!777 = distinct !DILexicalBlock(scope: !774, file: !157, line: 386, column: 26)
!778 = !DILocation(line: 387, column: 24, scope: !777)
!779 = !DILocation(line: 387, column: 24, scope: !777, atomGroup: 26, atomRank: 2)
!780 = !DILocation(line: 387, column: 24, scope: !777, atomGroup: 26, atomRank: 1)
!781 = !DILocation(line: 388, column: 9, scope: !777)
!782 = !DILocation(line: 389, column: 23, scope: !783, atomGroup: 27, atomRank: 2)
!783 = distinct !DILexicalBlock(scope: !774, file: !157, line: 388, column: 16)
!784 = !DILocation(line: 389, column: 23, scope: !783, atomGroup: 27, atomRank: 1)
!785 = !DILocation(line: 393, column: 46, scope: !705)
!786 = !DILocation(line: 393, column: 23, scope: !705, atomGroup: 29, atomRank: 2)
!787 = !DILocation(line: 393, column: 14, scope: !705)
!788 = !DILocation(line: 394, column: 25, scope: !789, atomGroup: 30, atomRank: 2)
!789 = distinct !DILexicalBlock(scope: !705, file: !157, line: 394, column: 13)
!790 = !DILocation(line: 394, column: 25, scope: !789, atomGroup: 30, atomRank: 1)
!791 = !DILocation(line: 0, scope: !705)
!792 = !DILocation(line: 397, column: 19, scope: !705)
!793 = !DILocation(line: 397, column: 19, scope: !705, atomGroup: 32, atomRank: 2)
!794 = !DILocation(line: 397, column: 19, scope: !705, atomGroup: 32, atomRank: 1)
!795 = !DILocation(line: 399, column: 23, scope: !704, atomGroup: 33, atomRank: 2)
!796 = !DILocation(line: 0, scope: !704)
!797 = !DILocation(line: 401, column: 36, scope: !704)
!798 = !DILocation(line: 401, column: 28, scope: !704)
!799 = !DILocation(line: 401, column: 23, scope: !704)
!800 = !DILocation(line: 401, column: 23, scope: !704, atomGroup: 34, atomRank: 2)
!801 = !DILocation(line: 401, column: 23, scope: !704, atomGroup: 34, atomRank: 1)
!802 = !DILocation(line: 403, column: 9, scope: !705, atomGroup: 35, atomRank: 1)
!803 = !DILocation(line: 405, column: 19, scope: !705)
!804 = !DILocation(line: 405, column: 19, scope: !705, atomGroup: 36, atomRank: 2)
!805 = !DILocation(line: 405, column: 19, scope: !705, atomGroup: 36, atomRank: 1)
!806 = !DILocation(line: 406, column: 9, scope: !705, atomGroup: 37, atomRank: 1)
!807 = !DILocation(line: 408, column: 14, scope: !705)
!808 = !DILocation(line: 408, column: 20, scope: !705)
!809 = !DILocation(line: 408, column: 20, scope: !705, atomGroup: 38, atomRank: 2)
!810 = !DILocation(line: 408, column: 20, scope: !705, atomGroup: 38, atomRank: 1)
!811 = !DILocation(line: 409, column: 22, scope: !705)
!812 = !DILocation(line: 409, column: 36, scope: !705)
!813 = !DILocation(line: 409, column: 19, scope: !705)
!814 = !DILocation(line: 409, column: 19, scope: !705, atomGroup: 39, atomRank: 2)
!815 = !DILocation(line: 409, column: 19, scope: !705, atomGroup: 39, atomRank: 1)
!816 = !DILocation(line: 410, column: 9, scope: !705, atomGroup: 40, atomRank: 1)
!817 = !DILocation(line: 412, column: 14, scope: !705)
!818 = !DILocation(line: 412, column: 20, scope: !705)
!819 = !DILocation(line: 412, column: 20, scope: !705, atomGroup: 41, atomRank: 2)
!820 = !DILocation(line: 412, column: 20, scope: !705, atomGroup: 41, atomRank: 1)
!821 = !DILocation(line: 413, column: 9, scope: !705, atomGroup: 42, atomRank: 1)
!822 = !DILocation(line: 415, column: 14, scope: !705)
!823 = !DILocation(line: 415, column: 20, scope: !705)
!824 = !DILocation(line: 415, column: 20, scope: !705, atomGroup: 43, atomRank: 2)
!825 = !DILocation(line: 415, column: 20, scope: !705, atomGroup: 43, atomRank: 1)
!826 = !DILocation(line: 416, column: 19, scope: !705)
!827 = !DILocation(line: 416, column: 19, scope: !705, atomGroup: 44, atomRank: 2)
!828 = !DILocation(line: 416, column: 19, scope: !705, atomGroup: 44, atomRank: 1)
!829 = !DILocation(line: 417, column: 14, scope: !705)
!830 = !DILocation(line: 417, column: 20, scope: !705)
!831 = !DILocation(line: 417, column: 20, scope: !705, atomGroup: 45, atomRank: 2)
!832 = !DILocation(line: 417, column: 20, scope: !705, atomGroup: 45, atomRank: 1)
!833 = !DILocation(line: 418, column: 9, scope: !705, atomGroup: 46, atomRank: 1)
!834 = !DILocation(line: 420, column: 14, scope: !705)
!835 = !DILocation(line: 420, column: 20, scope: !705)
!836 = !DILocation(line: 420, column: 20, scope: !705, atomGroup: 47, atomRank: 2)
!837 = !DILocation(line: 420, column: 20, scope: !705, atomGroup: 47, atomRank: 1)
!838 = !DILocation(line: 421, column: 22, scope: !705)
!839 = !DILocation(line: 421, column: 36, scope: !705)
!840 = !DILocation(line: 421, column: 19, scope: !705)
!841 = !DILocation(line: 421, column: 19, scope: !705, atomGroup: 48, atomRank: 2)
!842 = !DILocation(line: 421, column: 19, scope: !705, atomGroup: 48, atomRank: 1)
!843 = !DILocation(line: 422, column: 9, scope: !705, atomGroup: 49, atomRank: 1)
!844 = !DILocation(line: 424, column: 1, scope: !690, atomGroup: 50, atomRank: 1)
!845 = !DISubprogram(name: "BtlCharApi_GetAction", scope: !157, file: !157, line: 99, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!846 = !DISubprogram(name: "BtlCharApi_GetParamByte84", scope: !157, file: !157, line: 88, type: !847, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!847 = !DISubroutineType(types: !848)
!848 = !{!11, !11, !135}
!849 = !DISubprogram(name: "BtlCharApi_GetParamByte8D", scope: !157, file: !157, line: 90, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!850 = !DISubprogram(name: "BtlCharApi_GetParamByte8A", scope: !157, file: !157, line: 89, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!851 = distinct !DISubprogram(name: "BtlAiAtk_PickOption", scope: !157, file: !157, line: 428, type: !852, scopeLine: 428, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !855, keyInstructions: true)
!852 = !DISubroutineType(types: !853)
!853 = !{!11, !27, !854, !854}
!854 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!855 = !{!856, !857, !858, !859, !860, !862, !863, !864, !865}
!856 = !DILocalVariable(name: "s", arg: 1, scope: !851, file: !157, line: 428, type: !27)
!857 = !DILocalVariable(name: "lo", arg: 2, scope: !851, file: !157, line: 428, type: !854)
!858 = !DILocalVariable(name: "hi", arg: 3, scope: !851, file: !157, line: 428, type: !854)
!859 = !DILocalVariable(name: "atk", scope: !851, file: !157, line: 429, type: !697)
!860 = !DILocalVariable(name: "st", scope: !851, file: !157, line: 430, type: !861)
!861 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !117, size: 32)
!862 = !DILocalVariable(name: "state", scope: !851, file: !157, line: 431, type: !11)
!863 = !DILocalVariable(name: "step", scope: !851, file: !157, line: 432, type: !11)
!864 = !DILocalVariable(name: "roll", scope: !851, file: !157, line: 433, type: !11)
!865 = !DILocalVariable(name: "sum", scope: !851, file: !157, line: 434, type: !11)
!866 = !DILocation(line: 0, scope: !851)
!867 = !DILocation(line: 429, column: 41, scope: !851, atomGroup: 1, atomRank: 3)
!868 = !DILocation(line: 429, column: 37, scope: !851, atomGroup: 1, atomRank: 2)
!869 = !DILocation(line: 430, column: 43, scope: !851, atomGroup: 2, atomRank: 3)
!870 = !DILocation(line: 430, column: 39, scope: !851, atomGroup: 2, atomRank: 2)
!871 = !DILocation(line: 431, column: 41, scope: !851)
!872 = !DILocation(line: 431, column: 17, scope: !851, atomGroup: 3, atomRank: 2)
!873 = !DILocation(line: 432, column: 22, scope: !851, atomGroup: 5, atomRank: 2)
!874 = !DILocation(line: 432, column: 16, scope: !851, atomGroup: 5, atomRank: 1)
!875 = !DILocation(line: 433, column: 16, scope: !851)
!876 = !DILocation(line: 433, column: 32, scope: !851, atomGroup: 6, atomRank: 2)
!877 = !DILocation(line: 436, column: 10, scope: !851)
!878 = !DILocation(line: 436, column: 17, scope: !851, atomGroup: 7, atomRank: 1)
!879 = !DILocation(line: 437, column: 16, scope: !851)
!880 = !DILocation(line: 437, column: 8, scope: !851)
!881 = !DILocation(line: 437, column: 8, scope: !851, atomGroup: 8, atomRank: 2)
!882 = !DILocation(line: 438, column: 8, scope: !851, atomGroup: 9, atomRank: 2)
!883 = !DILocation(line: 439, column: 33, scope: !851)
!884 = !DILocation(line: 439, column: 43, scope: !851)
!885 = !DILocation(line: 439, column: 50, scope: !851)
!886 = !DILocation(line: 439, column: 11, scope: !851, atomGroup: 10, atomRank: 2)
!887 = !DILocation(line: 440, column: 13, scope: !888, atomGroup: 11, atomRank: 2)
!888 = distinct !DILexicalBlock(scope: !851, file: !157, line: 440, column: 9)
!889 = !DILocation(line: 440, column: 13, scope: !888, atomGroup: 11, atomRank: 1)
!890 = !DILocation(line: 441, column: 9, scope: !891)
!891 = distinct !DILexicalBlock(scope: !888, file: !157, line: 440, column: 22)
!892 = !DILocation(line: 442, column: 21, scope: !891, atomGroup: 12, atomRank: 1)
!893 = !DILocation(line: 443, column: 9, scope: !891, atomGroup: 13, atomRank: 1)
!894 = !DILocation(line: 445, column: 34, scope: !851)
!895 = !DILocation(line: 445, column: 44, scope: !851)
!896 = !DILocation(line: 445, column: 51, scope: !851)
!897 = !DILocation(line: 445, column: 12, scope: !851)
!898 = !DILocation(line: 445, column: 9, scope: !851, atomGroup: 14, atomRank: 2)
!899 = !DILocation(line: 446, column: 13, scope: !900, atomGroup: 15, atomRank: 2)
!900 = distinct !DILexicalBlock(scope: !851, file: !157, line: 446, column: 9)
!901 = !DILocation(line: 446, column: 13, scope: !900, atomGroup: 15, atomRank: 1)
!902 = !DILocation(line: 447, column: 9, scope: !903)
!903 = distinct !DILexicalBlock(scope: !900, file: !157, line: 446, column: 22)
!904 = !DILocation(line: 448, column: 21, scope: !903, atomGroup: 16, atomRank: 1)
!905 = !DILocation(line: 449, column: 9, scope: !903, atomGroup: 17, atomRank: 1)
!906 = !DILocation(line: 451, column: 34, scope: !851)
!907 = !DILocation(line: 451, column: 44, scope: !851)
!908 = !DILocation(line: 451, column: 51, scope: !851)
!909 = !DILocation(line: 451, column: 12, scope: !851)
!910 = !DILocation(line: 451, column: 9, scope: !851, atomGroup: 18, atomRank: 2)
!911 = !DILocation(line: 452, column: 13, scope: !912, atomGroup: 19, atomRank: 2)
!912 = distinct !DILexicalBlock(scope: !851, file: !157, line: 452, column: 9)
!913 = !DILocation(line: 452, column: 13, scope: !912, atomGroup: 19, atomRank: 1)
!914 = !DILocation(line: 453, column: 9, scope: !915)
!915 = distinct !DILexicalBlock(scope: !912, file: !157, line: 452, column: 22)
!916 = !DILocation(line: 454, column: 21, scope: !915, atomGroup: 20, atomRank: 1)
!917 = !DILocation(line: 455, column: 9, scope: !915, atomGroup: 21, atomRank: 1)
!918 = !DILocation(line: 457, column: 34, scope: !851)
!919 = !DILocation(line: 457, column: 44, scope: !851)
!920 = !DILocation(line: 457, column: 51, scope: !851)
!921 = !DILocation(line: 457, column: 12, scope: !851)
!922 = !DILocation(line: 457, column: 9, scope: !851, atomGroup: 22, atomRank: 2)
!923 = !DILocation(line: 458, column: 13, scope: !924, atomGroup: 23, atomRank: 2)
!924 = distinct !DILexicalBlock(scope: !851, file: !157, line: 458, column: 9)
!925 = !DILocation(line: 458, column: 13, scope: !924, atomGroup: 23, atomRank: 1)
!926 = !DILocation(line: 459, column: 21, scope: !927, atomGroup: 24, atomRank: 1)
!927 = distinct !DILexicalBlock(scope: !924, file: !157, line: 458, column: 22)
!928 = !DILocation(line: 460, column: 9, scope: !927, atomGroup: 25, atomRank: 1)
!929 = !DILocation(line: 462, column: 34, scope: !851)
!930 = !DILocation(line: 462, column: 44, scope: !851)
!931 = !DILocation(line: 462, column: 51, scope: !851)
!932 = !DILocation(line: 462, column: 12, scope: !851)
!933 = !DILocation(line: 462, column: 9, scope: !851, atomGroup: 26, atomRank: 2)
!934 = !DILocation(line: 463, column: 13, scope: !935, atomGroup: 27, atomRank: 2)
!935 = distinct !DILexicalBlock(scope: !851, file: !157, line: 463, column: 9)
!936 = !DILocation(line: 463, column: 13, scope: !935, atomGroup: 27, atomRank: 1)
!937 = !DILocation(line: 464, column: 9, scope: !938)
!938 = distinct !DILexicalBlock(scope: !935, file: !157, line: 463, column: 22)
!939 = !DILocation(line: 465, column: 21, scope: !938, atomGroup: 28, atomRank: 1)
!940 = !DILocation(line: 466, column: 9, scope: !938, atomGroup: 29, atomRank: 1)
!941 = !DILocation(line: 468, column: 34, scope: !851)
!942 = !DILocation(line: 468, column: 44, scope: !851)
!943 = !DILocation(line: 468, column: 51, scope: !851)
!944 = !DILocation(line: 468, column: 12, scope: !851)
!945 = !DILocation(line: 468, column: 9, scope: !851, atomGroup: 30, atomRank: 2)
!946 = !DILocation(line: 469, column: 13, scope: !947, atomGroup: 31, atomRank: 2)
!947 = distinct !DILexicalBlock(scope: !851, file: !157, line: 469, column: 9)
!948 = !DILocation(line: 469, column: 13, scope: !947, atomGroup: 31, atomRank: 1)
!949 = !DILocation(line: 470, column: 21, scope: !950, atomGroup: 32, atomRank: 1)
!950 = distinct !DILexicalBlock(scope: !947, file: !157, line: 469, column: 22)
!951 = !DILocation(line: 471, column: 9, scope: !950, atomGroup: 33, atomRank: 1)
!952 = !DILocation(line: 473, column: 34, scope: !851)
!953 = !DILocation(line: 473, column: 44, scope: !851)
!954 = !DILocation(line: 473, column: 51, scope: !851)
!955 = !DILocation(line: 473, column: 12, scope: !851)
!956 = !DILocation(line: 473, column: 9, scope: !851, atomGroup: 34, atomRank: 2)
!957 = !DILocation(line: 474, column: 13, scope: !958, atomGroup: 35, atomRank: 2)
!958 = distinct !DILexicalBlock(scope: !851, file: !157, line: 474, column: 9)
!959 = !DILocation(line: 474, column: 13, scope: !958, atomGroup: 35, atomRank: 1)
!960 = !DILocation(line: 475, column: 9, scope: !961)
!961 = distinct !DILexicalBlock(scope: !958, file: !157, line: 474, column: 22)
!962 = !DILocation(line: 476, column: 21, scope: !961, atomGroup: 36, atomRank: 1)
!963 = !DILocation(line: 477, column: 9, scope: !961, atomGroup: 37, atomRank: 1)
!964 = !DILocation(line: 479, column: 34, scope: !851)
!965 = !DILocation(line: 479, column: 44, scope: !851)
!966 = !DILocation(line: 479, column: 51, scope: !851)
!967 = !DILocation(line: 479, column: 12, scope: !851)
!968 = !DILocation(line: 479, column: 9, scope: !851, atomGroup: 38, atomRank: 2)
!969 = !DILocation(line: 480, column: 13, scope: !970, atomGroup: 39, atomRank: 2)
!970 = distinct !DILexicalBlock(scope: !851, file: !157, line: 480, column: 9)
!971 = !DILocation(line: 480, column: 13, scope: !970, atomGroup: 39, atomRank: 1)
!972 = !DILocation(line: 481, column: 17, scope: !973)
!973 = distinct !DILexicalBlock(scope: !974, file: !157, line: 481, column: 13)
!974 = distinct !DILexicalBlock(scope: !970, file: !157, line: 480, column: 22)
!975 = !DILocation(line: 481, column: 23, scope: !973)
!976 = !DILocation(line: 481, column: 23, scope: !973, atomGroup: 40, atomRank: 2)
!977 = !DILocation(line: 0, scope: !973)
!978 = !DILocation(line: 486, column: 21, scope: !974, atomGroup: 41, atomRank: 1)
!979 = !DILocation(line: 487, column: 9, scope: !974, atomGroup: 42, atomRank: 1)
!980 = !DILocation(line: 489, column: 34, scope: !851)
!981 = !DILocation(line: 489, column: 44, scope: !851)
!982 = !DILocation(line: 489, column: 51, scope: !851)
!983 = !DILocation(line: 489, column: 12, scope: !851)
!984 = !DILocation(line: 489, column: 9, scope: !851, atomGroup: 43, atomRank: 2)
!985 = !DILocation(line: 490, column: 13, scope: !986, atomGroup: 44, atomRank: 2)
!986 = distinct !DILexicalBlock(scope: !851, file: !157, line: 490, column: 9)
!987 = !DILocation(line: 490, column: 13, scope: !986, atomGroup: 44, atomRank: 1)
!988 = !DILocation(line: 491, column: 9, scope: !989)
!989 = distinct !DILexicalBlock(scope: !986, file: !157, line: 490, column: 22)
!990 = !DILocation(line: 492, column: 21, scope: !989, atomGroup: 45, atomRank: 1)
!991 = !DILocation(line: 493, column: 9, scope: !989, atomGroup: 46, atomRank: 1)
!992 = !DILocation(line: 495, column: 34, scope: !851)
!993 = !DILocation(line: 495, column: 44, scope: !851)
!994 = !DILocation(line: 495, column: 51, scope: !851)
!995 = !DILocation(line: 495, column: 12, scope: !851)
!996 = !DILocation(line: 495, column: 9, scope: !851, atomGroup: 47, atomRank: 2)
!997 = !DILocation(line: 496, column: 13, scope: !998, atomGroup: 48, atomRank: 2)
!998 = distinct !DILexicalBlock(scope: !851, file: !157, line: 496, column: 9)
!999 = !DILocation(line: 496, column: 13, scope: !998, atomGroup: 48, atomRank: 1)
!1000 = !DILocation(line: 497, column: 9, scope: !1001)
!1001 = distinct !DILexicalBlock(scope: !998, file: !157, line: 496, column: 22)
!1002 = !DILocation(line: 498, column: 21, scope: !1001, atomGroup: 49, atomRank: 1)
!1003 = !DILocation(line: 499, column: 9, scope: !1001, atomGroup: 50, atomRank: 1)
!1004 = !DILocation(line: 501, column: 34, scope: !851)
!1005 = !DILocation(line: 501, column: 44, scope: !851)
!1006 = !DILocation(line: 501, column: 52, scope: !851)
!1007 = !DILocation(line: 501, column: 12, scope: !851)
!1008 = !DILocation(line: 501, column: 9, scope: !851, atomGroup: 51, atomRank: 2)
!1009 = !DILocation(line: 502, column: 13, scope: !1010, atomGroup: 52, atomRank: 2)
!1010 = distinct !DILexicalBlock(scope: !851, file: !157, line: 502, column: 9)
!1011 = !DILocation(line: 502, column: 13, scope: !1010, atomGroup: 52, atomRank: 1)
!1012 = !DILocation(line: 503, column: 21, scope: !1013, atomGroup: 53, atomRank: 1)
!1013 = distinct !DILexicalBlock(scope: !1010, file: !157, line: 502, column: 22)
!1014 = !DILocation(line: 504, column: 14, scope: !1013)
!1015 = !DILocation(line: 504, column: 20, scope: !1013)
!1016 = !DILocation(line: 504, column: 20, scope: !1013, atomGroup: 54, atomRank: 2)
!1017 = !DILocation(line: 504, column: 20, scope: !1013, atomGroup: 54, atomRank: 1)
!1018 = !DILocation(line: 505, column: 9, scope: !1013, atomGroup: 55, atomRank: 1)
!1019 = !DILocation(line: 507, column: 17, scope: !851, atomGroup: 56, atomRank: 1)
!1020 = !DILocation(line: 508, column: 5, scope: !851, atomGroup: 57, atomRank: 1)
!1021 = !DILocation(line: 509, column: 1, scope: !851, atomGroup: 58, atomRank: 1)
!1022 = !DISubprogram(name: "BtlAi_ScaleByLevel", scope: !157, file: !157, line: 81, type: !1023, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1023 = !DISubroutineType(types: !1024)
!1024 = !{!11, !11, !11, !11}
!1025 = distinct !DISubprogram(name: "BtlAiAtk_PickLastStep", scope: !157, file: !157, line: 513, type: !852, scopeLine: 513, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1026, keyInstructions: true)
!1026 = !{!1027, !1028, !1029, !1030, !1031, !1032, !1033, !1034}
!1027 = !DILocalVariable(name: "s", arg: 1, scope: !1025, file: !157, line: 513, type: !27)
!1028 = !DILocalVariable(name: "lo", arg: 2, scope: !1025, file: !157, line: 513, type: !854)
!1029 = !DILocalVariable(name: "hi", arg: 3, scope: !1025, file: !157, line: 513, type: !854)
!1030 = !DILocalVariable(name: "e", scope: !1025, file: !157, line: 514, type: !5)
!1031 = !DILocalVariable(name: "act", scope: !1025, file: !157, line: 515, type: !181)
!1032 = !DILocalVariable(name: "atk", scope: !1025, file: !157, line: 516, type: !697)
!1033 = !DILocalVariable(name: "roll", scope: !1025, file: !157, line: 517, type: !11)
!1034 = !DILocalVariable(name: "sum", scope: !1025, file: !157, line: 518, type: !11)
!1035 = !DILocation(line: 0, scope: !1025)
!1036 = !DILocation(line: 516, column: 41, scope: !1025, atomGroup: 3, atomRank: 3)
!1037 = !DILocation(line: 516, column: 37, scope: !1025, atomGroup: 3, atomRank: 2)
!1038 = !DILocation(line: 517, column: 16, scope: !1025)
!1039 = !DILocation(line: 517, column: 32, scope: !1025, atomGroup: 4, atomRank: 2)
!1040 = !DILocation(line: 520, column: 33, scope: !1025)
!1041 = !DILocation(line: 520, column: 43, scope: !1025)
!1042 = !DILocation(line: 520, column: 50, scope: !1025)
!1043 = !DILocation(line: 520, column: 11, scope: !1025, atomGroup: 5, atomRank: 2)
!1044 = !DILocation(line: 521, column: 13, scope: !1045, atomGroup: 6, atomRank: 2)
!1045 = distinct !DILexicalBlock(scope: !1025, file: !157, line: 521, column: 9)
!1046 = !DILocation(line: 521, column: 13, scope: !1045, atomGroup: 6, atomRank: 1)
!1047 = !DILocation(line: 514, column: 41, scope: !1025)
!1048 = !DILocation(line: 515, column: 37, scope: !1025, atomGroup: 2, atomRank: 2)
!1049 = !DILocation(line: 514, column: 45, scope: !1025)
!1050 = !DILocation(line: 514, column: 37, scope: !1025, atomGroup: 1, atomRank: 2)
!1051 = !DILocation(line: 522, column: 14, scope: !1052)
!1052 = distinct !DILexicalBlock(scope: !1045, file: !157, line: 521, column: 22)
!1053 = !DILocation(line: 522, column: 20, scope: !1052, atomGroup: 7, atomRank: 1)
!1054 = !DILocation(line: 523, column: 15, scope: !1052, atomGroup: 8, atomRank: 1)
!1055 = !DILocation(line: 524, column: 12, scope: !1052)
!1056 = !DILocation(line: 524, column: 16, scope: !1052, atomGroup: 9, atomRank: 1)
!1057 = !DILocation(line: 525, column: 14, scope: !1052)
!1058 = !DILocation(line: 525, column: 20, scope: !1052, atomGroup: 10, atomRank: 1)
!1059 = !DILocation(line: 526, column: 9, scope: !1052, atomGroup: 11, atomRank: 1)
!1060 = !DILocation(line: 528, column: 34, scope: !1025)
!1061 = !DILocation(line: 528, column: 44, scope: !1025)
!1062 = !DILocation(line: 528, column: 51, scope: !1025)
!1063 = !DILocation(line: 528, column: 12, scope: !1025)
!1064 = !DILocation(line: 528, column: 9, scope: !1025, atomGroup: 12, atomRank: 2)
!1065 = !DILocation(line: 529, column: 13, scope: !1066, atomGroup: 13, atomRank: 2)
!1066 = distinct !DILexicalBlock(scope: !1025, file: !157, line: 529, column: 9)
!1067 = !DILocation(line: 529, column: 13, scope: !1066, atomGroup: 13, atomRank: 1)
!1068 = !DILocation(line: 530, column: 14, scope: !1069)
!1069 = distinct !DILexicalBlock(scope: !1066, file: !157, line: 529, column: 22)
!1070 = !DILocation(line: 530, column: 20, scope: !1069)
!1071 = !DILocation(line: 530, column: 20, scope: !1069, atomGroup: 14, atomRank: 2)
!1072 = !DILocation(line: 530, column: 20, scope: !1069, atomGroup: 14, atomRank: 1)
!1073 = !DILocation(line: 531, column: 9, scope: !1069, atomGroup: 15, atomRank: 1)
!1074 = !DILocation(line: 534, column: 1, scope: !1025, atomGroup: 17, atomRank: 1)
!1075 = distinct !DISubprogram(name: "BtlAiCombo_Init", scope: !157, file: !157, line: 537, type: !25, scopeLine: 537, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1076, keyInstructions: true)
!1076 = !{!1077, !1078, !1079, !1097}
!1077 = !DILocalVariable(name: "s", arg: 1, scope: !1075, file: !157, line: 537, type: !27)
!1078 = !DILocalVariable(name: "act", scope: !1075, file: !157, line: 538, type: !181)
!1079 = !DILocalVariable(name: "tbl", scope: !1075, file: !157, line: 539, type: !1080)
!1080 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1081, size: 32)
!1081 = !DIDerivedType(tag: DW_TAG_typedef, name: "AiActTables", file: !7, line: 122, baseType: !1082)
!1082 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AiActTables", file: !7, line: 117, size: 11344, elements: !1083)
!1083 = !{!1084, !1088, !1094, !1096}
!1084 = !DIDerivedType(tag: DW_TAG_member, name: "unk000", scope: !1082, file: !7, line: 118, baseType: !1085, size: 5184)
!1085 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 5184, elements: !1086)
!1086 = !{!1087}
!1087 = !DISubrange(count: 648)
!1088 = !DIDerivedType(tag: DW_TAG_member, name: "actFlags", scope: !1082, file: !7, line: 119, baseType: !1089, size: 2048, offset: 5184)
!1089 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1090, size: 2048, elements: !1092)
!1090 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !12, line: 16, baseType: !1091)
!1091 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!1092 = !{!1093}
!1093 = !DISubrange(count: 128)
!1094 = !DIDerivedType(tag: DW_TAG_member, name: "stateClass", scope: !1082, file: !7, line: 120, baseType: !1095, size: 4096, offset: 7232)
!1095 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 4096, elements: !147)
!1096 = !DIDerivedType(tag: DW_TAG_member, name: "stateFlags", scope: !1082, file: !7, line: 121, baseType: !150, size: 8, offset: 11328)
!1097 = !DILocalVariable(name: "cls", scope: !1075, file: !157, line: 540, type: !11)
!1098 = !DILocation(line: 0, scope: !1075)
!1099 = !DILocation(line: 539, column: 40, scope: !1075)
!1100 = !DILocation(line: 539, column: 48, scope: !1075)
!1101 = !DILocation(line: 539, column: 54, scope: !1075)
!1102 = !DILocation(line: 539, column: 54, scope: !1075, atomGroup: 2, atomRank: 2)
!1103 = !DILocation(line: 540, column: 20, scope: !1075)
!1104 = !DILocation(line: 540, column: 55, scope: !1075)
!1105 = !DILocation(line: 540, column: 31, scope: !1075)
!1106 = !DILocation(line: 540, column: 15, scope: !1075)
!1107 = !DILocation(line: 540, column: 15, scope: !1075, atomGroup: 3, atomRank: 3)
!1108 = !DILocation(line: 540, column: 15, scope: !1075, atomGroup: 3, atomRank: 2)
!1109 = !DILocation(line: 542, column: 5, scope: !1075)
!1110 = !DILocation(line: 543, column: 19, scope: !1111)
!1111 = distinct !DILexicalBlock(scope: !1075, file: !157, line: 543, column: 9)
!1112 = !DILocation(line: 543, column: 25, scope: !1111, atomGroup: 4, atomRank: 2)
!1113 = !DILocation(line: 543, column: 25, scope: !1111, atomGroup: 4, atomRank: 1)
!1114 = !DILocation(line: 538, column: 41, scope: !1075, atomGroup: 1, atomRank: 3)
!1115 = !DILocation(line: 538, column: 37, scope: !1075, atomGroup: 1, atomRank: 2)
!1116 = !DILocation(line: 544, column: 14, scope: !1117)
!1117 = distinct !DILexicalBlock(scope: !1111, file: !157, line: 543, column: 30)
!1118 = !DILocation(line: 544, column: 20, scope: !1117, atomGroup: 5, atomRank: 1)
!1119 = !DILocation(line: 545, column: 9, scope: !1117)
!1120 = !DILocation(line: 546, column: 5, scope: !1117)
!1121 = !DILocation(line: 547, column: 1, scope: !1075, atomGroup: 6, atomRank: 1)
!1122 = distinct !DISubprogram(name: "BtlAiCombo_Start", scope: !157, file: !157, line: 552, type: !25, scopeLine: 552, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1123, keyInstructions: true)
!1123 = !{!1124, !1125, !1126, !1127, !1129, !1130, !1131, !1132, !1133}
!1124 = !DILocalVariable(name: "s", arg: 1, scope: !1122, file: !157, line: 552, type: !27)
!1125 = !DILocalVariable(name: "tbl", scope: !1122, file: !157, line: 553, type: !1080)
!1126 = !DILocalVariable(name: "state", scope: !1122, file: !157, line: 554, type: !48)
!1127 = !DILocalVariable(name: "cls", scope: !1122, file: !157, line: 555, type: !1128)
!1128 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 16, elements: !49)
!1129 = !DILocalVariable(name: "atk", scope: !1122, file: !157, line: 556, type: !697)
!1130 = !DILocalVariable(name: "picked", scope: !1122, file: !157, line: 557, type: !11)
!1131 = !DILocalVariable(name: "e", scope: !1122, file: !157, line: 558, type: !5)
!1132 = !DILocalVariable(name: "act", scope: !1122, file: !157, line: 559, type: !181)
!1133 = !DILocalVariable(name: "step", scope: !1122, file: !157, line: 560, type: !11)
!1134 = !DILocation(line: 0, scope: !1122)
!1135 = !DILocation(line: 553, column: 40, scope: !1122)
!1136 = !DILocation(line: 553, column: 48, scope: !1122)
!1137 = !DILocation(line: 553, column: 54, scope: !1122)
!1138 = !DILocation(line: 553, column: 54, scope: !1122, atomGroup: 1, atomRank: 2)
!1139 = !DILocation(line: 556, column: 41, scope: !1122, atomGroup: 2, atomRank: 3)
!1140 = !DILocation(line: 556, column: 37, scope: !1122, atomGroup: 2, atomRank: 2)
!1141 = !DILocation(line: 558, column: 41, scope: !1122)
!1142 = !DILocation(line: 558, column: 45, scope: !1122)
!1143 = !DILocation(line: 558, column: 37, scope: !1122, atomGroup: 4, atomRank: 2)
!1144 = !DILocation(line: 559, column: 37, scope: !1122, atomGroup: 5, atomRank: 2)
!1145 = !DILocation(line: 562, column: 44, scope: !1122)
!1146 = !DILocation(line: 562, column: 18, scope: !1122, atomGroup: 6, atomRank: 2)
!1147 = !DILocation(line: 562, column: 103, scope: !1122)
!1148 = !DILocation(line: 562, column: 86, scope: !1122)
!1149 = !DILocation(line: 562, column: 64, scope: !1122, atomGroup: 7, atomRank: 2)
!1150 = !DILocation(line: 562, column: 192, scope: !1122)
!1151 = !DILocation(line: 562, column: 123, scope: !1122)
!1152 = !DILocation(line: 562, column: 123, scope: !1122, atomGroup: 8, atomRank: 2)
!1153 = !DILocation(line: 562, column: 227, scope: !1122)
!1154 = !DILocation(line: 562, column: 227, scope: !1122, atomGroup: 9, atomRank: 2)
!1155 = !DILocation(line: 563, column: 21, scope: !1122, atomGroup: 11, atomRank: 2)
!1156 = !DILocation(line: 563, column: 12, scope: !1122, atomGroup: 11, atomRank: 1)
!1157 = !DILocation(line: 564, column: 23, scope: !1122)
!1158 = !DILocation(line: 0, scope: !601, inlinedAt: !1159)
!1159 = distinct !DILocation(line: 564, column: 5, scope: !1122)
!1160 = !DILocation(line: 304, column: 15, scope: !601, inlinedAt: !1159, atomGroup: 1, atomRank: 1)
!1161 = !DILocation(line: 305, column: 10, scope: !601, inlinedAt: !1159)
!1162 = !DILocation(line: 305, column: 16, scope: !601, inlinedAt: !1159, atomGroup: 2, atomRank: 1)
!1163 = !DILocation(line: 306, column: 10, scope: !601, inlinedAt: !1159)
!1164 = !DILocation(line: 306, column: 17, scope: !601, inlinedAt: !1159, atomGroup: 3, atomRank: 1)
!1165 = !DILocation(line: 307, column: 18, scope: !601, inlinedAt: !1159, atomGroup: 4, atomRank: 2)
!1166 = !DILocation(line: 307, column: 10, scope: !601, inlinedAt: !1159)
!1167 = !DILocation(line: 307, column: 16, scope: !601, inlinedAt: !1159, atomGroup: 4, atomRank: 1)
!1168 = !DILocation(line: 308, column: 10, scope: !601, inlinedAt: !1159)
!1169 = !DILocation(line: 308, column: 16, scope: !601, inlinedAt: !1159)
!1170 = !DILocation(line: 308, column: 16, scope: !601, inlinedAt: !1159, atomGroup: 5, atomRank: 2)
!1171 = !DILocation(line: 308, column: 16, scope: !601, inlinedAt: !1159, atomGroup: 5, atomRank: 1)
!1172 = !DILocation(line: 309, column: 10, scope: !601, inlinedAt: !1159)
!1173 = !DILocation(line: 309, column: 20, scope: !601, inlinedAt: !1159, atomGroup: 6, atomRank: 1)
!1174 = !DILocation(line: 310, column: 10, scope: !601, inlinedAt: !1159)
!1175 = !DILocation(line: 310, column: 20, scope: !601, inlinedAt: !1159, atomGroup: 7, atomRank: 1)
!1176 = !DILocation(line: 565, column: 10, scope: !1122)
!1177 = !DILocation(line: 565, column: 18, scope: !1122, atomGroup: 12, atomRank: 1)
!1178 = !DILocation(line: 566, column: 10, scope: !1122)
!1179 = !DILocation(line: 566, column: 15, scope: !1122, atomGroup: 13, atomRank: 1)
!1180 = !DILocation(line: 567, column: 34, scope: !1181, atomGroup: 14, atomRank: 2)
!1181 = distinct !DILexicalBlock(scope: !1122, file: !157, line: 567, column: 9)
!1182 = !DILocation(line: 567, column: 9, scope: !1181, atomGroup: 14, atomRank: 1)
!1183 = !DILocation(line: 568, column: 14, scope: !1184)
!1184 = distinct !DILexicalBlock(scope: !1181, file: !157, line: 567, column: 40)
!1185 = !DILocalVariable(name: "s", arg: 1, scope: !1186, file: !157, line: 651, type: !27)
!1186 = distinct !DISubprogram(name: "BtlAiAtk_End", scope: !157, file: !157, line: 651, type: !25, scopeLine: 651, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1187, keyInstructions: true)
!1187 = !{!1185, !1188}
!1188 = !DILocalVariable(name: "act", scope: !1186, file: !157, line: 652, type: !181)
!1189 = !DILocation(line: 0, scope: !1186, inlinedAt: !1190)
!1190 = distinct !DILocation(line: 569, column: 9, scope: !1184)
!1191 = !DILocation(line: 654, column: 10, scope: !1186, inlinedAt: !1190)
!1192 = !DILocation(line: 654, column: 16, scope: !1186, inlinedAt: !1190, atomGroup: 2, atomRank: 1)
!1193 = !DILocation(line: 655, column: 16, scope: !1186, inlinedAt: !1190, atomGroup: 3, atomRank: 1)
!1194 = !DILocation(line: 570, column: 9, scope: !1184, atomGroup: 16, atomRank: 1)
!1195 = !DILocation(line: 572, column: 14, scope: !1196, atomGroup: 17, atomRank: 2)
!1196 = distinct !DILexicalBlock(scope: !1122, file: !157, line: 572, column: 9)
!1197 = !DILocation(line: 572, column: 14, scope: !1196, atomGroup: 17, atomRank: 1)
!1198 = !DILocation(line: 573, column: 20, scope: !1199, atomGroup: 18, atomRank: 2)
!1199 = distinct !DILexicalBlock(scope: !1200, file: !157, line: 573, column: 13)
!1200 = distinct !DILexicalBlock(scope: !1196, file: !157, line: 572, column: 20)
!1201 = !DILocation(line: 573, column: 20, scope: !1199, atomGroup: 18, atomRank: 1)
!1202 = !DILocation(line: 574, column: 63, scope: !1203)
!1203 = distinct !DILexicalBlock(scope: !1199, file: !157, line: 573, column: 27)
!1204 = !DILocation(line: 574, column: 69, scope: !1203)
!1205 = !DILocation(line: 574, column: 38, scope: !1203)
!1206 = !DILocation(line: 574, column: 108, scope: !1203)
!1207 = !DILocation(line: 574, column: 77, scope: !1203)
!1208 = !DILocation(line: 0, scope: !1025, inlinedAt: !1209)
!1209 = distinct !DILocation(line: 574, column: 13, scope: !1203)
!1210 = !DILocation(line: 517, column: 16, scope: !1025, inlinedAt: !1209)
!1211 = !DILocation(line: 517, column: 32, scope: !1025, inlinedAt: !1209, atomGroup: 4, atomRank: 2)
!1212 = !DILocation(line: 520, column: 33, scope: !1025, inlinedAt: !1209)
!1213 = !DILocation(line: 520, column: 43, scope: !1025, inlinedAt: !1209)
!1214 = !DILocation(line: 520, column: 50, scope: !1025, inlinedAt: !1209)
!1215 = !DILocation(line: 520, column: 11, scope: !1025, inlinedAt: !1209, atomGroup: 5, atomRank: 2)
!1216 = !DILocation(line: 521, column: 13, scope: !1045, inlinedAt: !1209, atomGroup: 6, atomRank: 2)
!1217 = !DILocation(line: 521, column: 13, scope: !1045, inlinedAt: !1209, atomGroup: 6, atomRank: 1)
!1218 = !DILocation(line: 522, column: 14, scope: !1052, inlinedAt: !1209)
!1219 = !DILocation(line: 522, column: 20, scope: !1052, inlinedAt: !1209, atomGroup: 7, atomRank: 1)
!1220 = !DILocation(line: 523, column: 15, scope: !1052, inlinedAt: !1209, atomGroup: 8, atomRank: 1)
!1221 = !DILocation(line: 524, column: 12, scope: !1052, inlinedAt: !1209)
!1222 = !DILocation(line: 524, column: 16, scope: !1052, inlinedAt: !1209, atomGroup: 9, atomRank: 1)
!1223 = !DILocation(line: 525, column: 14, scope: !1052, inlinedAt: !1209)
!1224 = !DILocation(line: 525, column: 20, scope: !1052, inlinedAt: !1209, atomGroup: 10, atomRank: 1)
!1225 = !DILocation(line: 526, column: 9, scope: !1052, inlinedAt: !1209, atomGroup: 11, atomRank: 1)
!1226 = !DILocation(line: 528, column: 34, scope: !1025, inlinedAt: !1209)
!1227 = !DILocation(line: 528, column: 44, scope: !1025, inlinedAt: !1209)
!1228 = !DILocation(line: 528, column: 51, scope: !1025, inlinedAt: !1209)
!1229 = !DILocation(line: 528, column: 12, scope: !1025, inlinedAt: !1209)
!1230 = !DILocation(line: 528, column: 9, scope: !1025, inlinedAt: !1209, atomGroup: 12, atomRank: 2)
!1231 = !DILocation(line: 529, column: 13, scope: !1066, inlinedAt: !1209, atomGroup: 13, atomRank: 2)
!1232 = !DILocation(line: 529, column: 13, scope: !1066, inlinedAt: !1209, atomGroup: 13, atomRank: 1)
!1233 = !DILocation(line: 530, column: 14, scope: !1069, inlinedAt: !1209)
!1234 = !DILocation(line: 530, column: 20, scope: !1069, inlinedAt: !1209)
!1235 = !DILocation(line: 530, column: 20, scope: !1069, inlinedAt: !1209, atomGroup: 14, atomRank: 2)
!1236 = !DILocation(line: 530, column: 20, scope: !1069, inlinedAt: !1209, atomGroup: 14, atomRank: 1)
!1237 = !DILocation(line: 531, column: 9, scope: !1069, inlinedAt: !1209, atomGroup: 15, atomRank: 1)
!1238 = !DILocation(line: 576, column: 16, scope: !1239)
!1239 = distinct !DILexicalBlock(scope: !1200, file: !157, line: 576, column: 13)
!1240 = !DILocation(line: 576, column: 19, scope: !1239, atomGroup: 19, atomRank: 2)
!1241 = !DILocation(line: 576, column: 19, scope: !1239, atomGroup: 19, atomRank: 1)
!1242 = !DILocation(line: 580, column: 20, scope: !1243, atomGroup: 21, atomRank: 2)
!1243 = distinct !DILexicalBlock(scope: !1244, file: !157, line: 580, column: 13)
!1244 = distinct !DILexicalBlock(scope: !1196, file: !157, line: 579, column: 12)
!1245 = !DILocation(line: 580, column: 20, scope: !1243, atomGroup: 21, atomRank: 1)
!1246 = !DILocation(line: 581, column: 26, scope: !1247, atomGroup: 22, atomRank: 1)
!1247 = distinct !DILexicalBlock(scope: !1243, file: !157, line: 580, column: 29)
!1248 = !DILocation(line: 582, column: 70, scope: !1247)
!1249 = !DILocation(line: 582, column: 76, scope: !1247)
!1250 = !DILocation(line: 582, column: 115, scope: !1247)
!1251 = !DILocation(line: 583, column: 9, scope: !1247)
!1252 = !DILocation(line: 583, column: 32, scope: !1253)
!1253 = distinct !DILexicalBlock(scope: !1243, file: !157, line: 583, column: 20)
!1254 = !DILocation(line: 583, column: 38, scope: !1253, atomGroup: 24, atomRank: 2)
!1255 = !DILocation(line: 0, scope: !1253)
!1256 = !DILocation(line: 583, column: 38, scope: !1253, atomGroup: 24, atomRank: 1)
!1257 = !DILocation(line: 584, column: 26, scope: !1258, atomGroup: 25, atomRank: 1)
!1258 = distinct !DILexicalBlock(scope: !1253, file: !157, line: 583, column: 43)
!1259 = !DILocation(line: 585, column: 70, scope: !1258)
!1260 = !DILocation(line: 585, column: 76, scope: !1258)
!1261 = !DILocation(line: 585, column: 115, scope: !1258)
!1262 = !DILocation(line: 586, column: 9, scope: !1258)
!1263 = !DILocation(line: 586, column: 27, scope: !1264, atomGroup: 27, atomRank: 1)
!1264 = distinct !DILexicalBlock(scope: !1253, file: !157, line: 586, column: 20)
!1265 = !DILocation(line: 0, scope: !1264)
!1266 = !DILocation(line: 587, column: 76, scope: !1267)
!1267 = distinct !DILexicalBlock(scope: !1264, file: !157, line: 586, column: 34)
!1268 = !DILocation(line: 587, column: 115, scope: !1267)
!1269 = !DILocation(line: 588, column: 9, scope: !1267)
!1270 = !DILocation(line: 589, column: 76, scope: !1271)
!1271 = distinct !DILexicalBlock(scope: !1272, file: !157, line: 588, column: 34)
!1272 = distinct !DILexicalBlock(scope: !1264, file: !157, line: 588, column: 20)
!1273 = !DILocation(line: 589, column: 115, scope: !1271)
!1274 = !DILocation(line: 590, column: 9, scope: !1271)
!1275 = !DILocation(line: 0, scope: !1243)
!1276 = !DILocation(line: 591, column: 20, scope: !1277, atomGroup: 31, atomRank: 2)
!1277 = distinct !DILexicalBlock(scope: !1244, file: !157, line: 591, column: 13)
!1278 = !DILocation(line: 591, column: 20, scope: !1277, atomGroup: 31, atomRank: 1)
!1279 = !DILocation(line: 592, column: 18, scope: !1280)
!1280 = distinct !DILexicalBlock(scope: !1277, file: !157, line: 591, column: 26)
!1281 = !DILocation(line: 592, column: 24, scope: !1280)
!1282 = !DILocation(line: 592, column: 24, scope: !1280, atomGroup: 32, atomRank: 2)
!1283 = !DILocation(line: 592, column: 24, scope: !1280, atomGroup: 32, atomRank: 1)
!1284 = !DILocation(line: 593, column: 9, scope: !1280)
!1285 = !DILocation(line: 595, column: 10, scope: !1122)
!1286 = !DILocation(line: 595, column: 16, scope: !1122, atomGroup: 33, atomRank: 1)
!1287 = !DILocation(line: 596, column: 24, scope: !1122)
!1288 = !DILocation(line: 0, scope: !205, inlinedAt: !1289)
!1289 = distinct !DILocation(line: 596, column: 5, scope: !1122)
!1290 = !DILocation(line: 158, column: 13, scope: !218, inlinedAt: !1289)
!1291 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1289, atomGroup: 85, atomRank: 1)
!1292 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1289, atomGroup: 89, atomRank: 1)
!1293 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1289, atomGroup: 93, atomRank: 1)
!1294 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1289, atomGroup: 97, atomRank: 1)
!1295 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1289, atomGroup: 101, atomRank: 1)
!1296 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1289, atomGroup: 105, atomRank: 1)
!1297 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1289, atomGroup: 109, atomRank: 1)
!1298 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1289, atomGroup: 113, atomRank: 1)
!1299 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1289, atomGroup: 117, atomRank: 1)
!1300 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1289, atomGroup: 121, atomRank: 1)
!1301 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1289, atomGroup: 125, atomRank: 1)
!1302 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1289, atomGroup: 129, atomRank: 1)
!1303 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1289, atomGroup: 133, atomRank: 1)
!1304 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1289, atomGroup: 137, atomRank: 1)
!1305 = !DILocation(line: 160, column: 14, scope: !220, inlinedAt: !1289)
!1306 = !DILocation(line: 160, column: 19, scope: !220, inlinedAt: !1289, atomGroup: 8, atomRank: 1)
!1307 = !DILocation(line: 161, column: 14, scope: !220, inlinedAt: !1289)
!1308 = !DILocation(line: 161, column: 20, scope: !220, inlinedAt: !1289, atomGroup: 9, atomRank: 1)
!1309 = !DILocation(line: 163, column: 18, scope: !205, inlinedAt: !1289, atomGroup: 10, atomRank: 1)
!1310 = !DILocation(line: 164, column: 10, scope: !205, inlinedAt: !1289)
!1311 = !DILocation(line: 164, column: 17, scope: !205, inlinedAt: !1289, atomGroup: 11, atomRank: 1)
!1312 = !DILocation(line: 165, column: 10, scope: !205, inlinedAt: !1289)
!1313 = !DILocation(line: 165, column: 17, scope: !205, inlinedAt: !1289, atomGroup: 12, atomRank: 1)
!1314 = !DILocation(line: 166, column: 15, scope: !205, inlinedAt: !1289, atomGroup: 13, atomRank: 1)
!1315 = !DILocation(line: 167, column: 10, scope: !205, inlinedAt: !1289)
!1316 = !DILocation(line: 167, column: 15, scope: !205, inlinedAt: !1289, atomGroup: 14, atomRank: 1)
!1317 = !DILocation(line: 597, column: 1, scope: !1122)
!1318 = !DILocation(line: 597, column: 1, scope: !1122, atomGroup: 34, atomRank: 1)
!1319 = !DILocation(line: 0, scope: !1186)
!1320 = !DILocation(line: 652, column: 41, scope: !1186, atomGroup: 1, atomRank: 3)
!1321 = !DILocation(line: 652, column: 37, scope: !1186, atomGroup: 1, atomRank: 2)
!1322 = !DILocation(line: 654, column: 10, scope: !1186)
!1323 = !DILocation(line: 654, column: 16, scope: !1186, atomGroup: 2, atomRank: 1)
!1324 = !DILocation(line: 655, column: 10, scope: !1186)
!1325 = !DILocation(line: 655, column: 16, scope: !1186, atomGroup: 3, atomRank: 1)
!1326 = !DILocation(line: 656, column: 1, scope: !1186, atomGroup: 4, atomRank: 1)
!1327 = distinct !DISubprogram(name: "BtlAiAtk_Run", scope: !157, file: !157, line: 602, type: !25, scopeLine: 602, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1328, keyInstructions: true)
!1328 = !{!1329, !1330, !1331, !1332, !1333, !1334, !1335, !1336}
!1329 = !DILocalVariable(name: "s", arg: 1, scope: !1327, file: !157, line: 602, type: !27)
!1330 = !DILocalVariable(name: "act", scope: !1327, file: !157, line: 603, type: !181)
!1331 = !DILocalVariable(name: "atk", scope: !1327, file: !157, line: 604, type: !697)
!1332 = !DILocalVariable(name: "tbl", scope: !1327, file: !157, line: 605, type: !1080)
!1333 = !DILocalVariable(name: "state", scope: !1327, file: !157, line: 606, type: !11)
!1334 = !DILocalVariable(name: "held", scope: !1327, file: !157, line: 607, type: !65)
!1335 = !DILocalVariable(name: "e", scope: !1327, file: !157, line: 608, type: !5)
!1336 = !DILocalVariable(name: "cls", scope: !1327, file: !157, line: 609, type: !11)
!1337 = !DILocation(line: 0, scope: !1327)
!1338 = !DILocation(line: 603, column: 41, scope: !1327, atomGroup: 1, atomRank: 3)
!1339 = !DILocation(line: 603, column: 37, scope: !1327, atomGroup: 1, atomRank: 2)
!1340 = !DILocation(line: 604, column: 41, scope: !1327, atomGroup: 2, atomRank: 3)
!1341 = !DILocation(line: 604, column: 37, scope: !1327, atomGroup: 2, atomRank: 2)
!1342 = !DILocation(line: 605, column: 40, scope: !1327)
!1343 = !DILocation(line: 605, column: 48, scope: !1327)
!1344 = !DILocation(line: 605, column: 54, scope: !1327)
!1345 = !DILocation(line: 605, column: 54, scope: !1327, atomGroup: 3, atomRank: 2)
!1346 = !DILocation(line: 606, column: 41, scope: !1327)
!1347 = !DILocation(line: 606, column: 17, scope: !1327, atomGroup: 4, atomRank: 2)
!1348 = !DILocation(line: 607, column: 44, scope: !1327)
!1349 = !DILocation(line: 607, column: 16, scope: !1327, atomGroup: 5, atomRank: 2)
!1350 = !DILocation(line: 608, column: 107, scope: !1327)
!1351 = !DILocation(line: 608, column: 113, scope: !1327)
!1352 = !DILocation(line: 608, column: 97, scope: !1327)
!1353 = !DILocation(line: 608, column: 119, scope: !1327, atomGroup: 6, atomRank: 2)
!1354 = !DILocation(line: 609, column: 20, scope: !1327)
!1355 = !DILocation(line: 609, column: 15, scope: !1327)
!1356 = !DILocation(line: 609, column: 15, scope: !1327, atomGroup: 7, atomRank: 3)
!1357 = !DILocation(line: 611, column: 24, scope: !1327)
!1358 = !DILocation(line: 0, scope: !205, inlinedAt: !1359)
!1359 = distinct !DILocation(line: 611, column: 5, scope: !1327)
!1360 = !DILocation(line: 163, column: 18, scope: !205, inlinedAt: !1359, atomGroup: 10, atomRank: 1)
!1361 = !DILocation(line: 164, column: 10, scope: !205, inlinedAt: !1359)
!1362 = !DILocation(line: 164, column: 17, scope: !205, inlinedAt: !1359, atomGroup: 11, atomRank: 1)
!1363 = !DILocation(line: 165, column: 10, scope: !205, inlinedAt: !1359)
!1364 = !DILocation(line: 165, column: 17, scope: !205, inlinedAt: !1359, atomGroup: 12, atomRank: 1)
!1365 = !DILocation(line: 166, column: 10, scope: !205, inlinedAt: !1359)
!1366 = !DILocation(line: 166, column: 15, scope: !205, inlinedAt: !1359, atomGroup: 13, atomRank: 1)
!1367 = !DILocation(line: 167, column: 10, scope: !205, inlinedAt: !1359)
!1368 = !DILocation(line: 167, column: 15, scope: !205, inlinedAt: !1359, atomGroup: 14, atomRank: 1)
!1369 = !DILocation(line: 612, column: 14, scope: !1370)
!1370 = distinct !DILexicalBlock(scope: !1327, file: !157, line: 612, column: 9)
!1371 = !DILocation(line: 612, column: 20, scope: !1370)
!1372 = !DILocation(line: 612, column: 20, scope: !1370, atomGroup: 8, atomRank: 2)
!1373 = !DILocation(line: 612, column: 20, scope: !1370, atomGroup: 8, atomRank: 1)
!1374 = !DILocation(line: 613, column: 17, scope: !1375, atomGroup: 9, atomRank: 2)
!1375 = distinct !DILexicalBlock(scope: !1376, file: !157, line: 613, column: 13)
!1376 = distinct !DILexicalBlock(scope: !1370, file: !157, line: 612, column: 25)
!1377 = !DILocation(line: 613, column: 17, scope: !1375, atomGroup: 9, atomRank: 1)
!1378 = !DILocation(line: 616, column: 20, scope: !1379)
!1379 = distinct !DILexicalBlock(scope: !1376, file: !157, line: 616, column: 13)
!1380 = !DILocation(line: 616, column: 13, scope: !1379)
!1381 = !DILocation(line: 616, column: 13, scope: !1379, atomGroup: 11, atomRank: 2)
!1382 = !DILocation(line: 616, column: 13, scope: !1379, atomGroup: 11, atomRank: 1)
!1383 = !DILocation(line: 616, column: 30, scope: !1379, atomGroup: 12, atomRank: 2)
!1384 = !DILocation(line: 616, column: 30, scope: !1379, atomGroup: 12, atomRank: 1)
!1385 = !DILocation(line: 619, column: 14, scope: !1376)
!1386 = !DILocation(line: 619, column: 20, scope: !1376, atomGroup: 14, atomRank: 1)
!1387 = !DILocation(line: 620, column: 9, scope: !1376, atomGroup: 15, atomRank: 1)
!1388 = !DILocation(line: 622, column: 23, scope: !1389)
!1389 = distinct !DILexicalBlock(scope: !1327, file: !157, line: 622, column: 9)
!1390 = !DILocation(line: 622, column: 15, scope: !1389, atomGroup: 16, atomRank: 2)
!1391 = !DILocation(line: 622, column: 15, scope: !1389, atomGroup: 16, atomRank: 1)
!1392 = !DILocation(line: 623, column: 18, scope: !1393)
!1393 = distinct !DILexicalBlock(scope: !1394, file: !157, line: 623, column: 13)
!1394 = distinct !DILexicalBlock(scope: !1389, file: !157, line: 622, column: 30)
!1395 = !DILocation(line: 623, column: 23, scope: !1393)
!1396 = !DILocation(line: 623, column: 23, scope: !1393, atomGroup: 17, atomRank: 2)
!1397 = !DILocation(line: 623, column: 23, scope: !1393, atomGroup: 17, atomRank: 1)
!1398 = !DILocation(line: 624, column: 22, scope: !1399)
!1399 = distinct !DILexicalBlock(scope: !1400, file: !157, line: 624, column: 17)
!1400 = distinct !DILexicalBlock(scope: !1393, file: !157, line: 623, column: 44)
!1401 = !DILocation(line: 624, column: 29, scope: !1399, atomGroup: 18, atomRank: 2)
!1402 = !DILocation(line: 624, column: 37, scope: !1399, atomGroup: 18, atomRank: 1)
!1403 = !DILocation(line: 625, column: 27, scope: !1404, atomGroup: 20, atomRank: 1)
!1404 = distinct !DILexicalBlock(scope: !1399, file: !157, line: 624, column: 50)
!1405 = !DILocation(line: 626, column: 13, scope: !1404)
!1406 = !DILocation(line: 627, column: 21, scope: !1407, atomGroup: 21, atomRank: 2)
!1407 = distinct !DILexicalBlock(scope: !1400, file: !157, line: 627, column: 17)
!1408 = !DILocation(line: 627, column: 21, scope: !1407, atomGroup: 21, atomRank: 1)
!1409 = !DILocation(line: 628, column: 22, scope: !1410)
!1410 = distinct !DILexicalBlock(scope: !1407, file: !157, line: 627, column: 27)
!1411 = !DILocation(line: 628, column: 28, scope: !1410, atomGroup: 22, atomRank: 1)
!1412 = !DILocation(line: 629, column: 13, scope: !1410)
!1413 = !DILocation(line: 630, column: 31, scope: !1414)
!1414 = distinct !DILexicalBlock(scope: !1393, file: !157, line: 630, column: 20)
!1415 = !DILocation(line: 630, column: 31, scope: !1414, atomGroup: 23, atomRank: 2)
!1416 = !DILocation(line: 630, column: 31, scope: !1414, atomGroup: 23, atomRank: 1)
!1417 = !DILocation(line: 631, column: 21, scope: !1418, atomGroup: 24, atomRank: 2)
!1418 = distinct !DILexicalBlock(scope: !1419, file: !157, line: 631, column: 17)
!1419 = distinct !DILexicalBlock(scope: !1414, file: !157, line: 630, column: 36)
!1420 = !DILocation(line: 631, column: 21, scope: !1418, atomGroup: 24, atomRank: 1)
!1421 = !DILocation(line: 632, column: 22, scope: !1422)
!1422 = distinct !DILexicalBlock(scope: !1418, file: !157, line: 631, column: 28)
!1423 = !DILocation(line: 632, column: 28, scope: !1422, atomGroup: 25, atomRank: 1)
!1424 = !DILocation(line: 633, column: 13, scope: !1422)
!1425 = !DILocation(line: 635, column: 20, scope: !1426)
!1426 = distinct !DILexicalBlock(scope: !1427, file: !157, line: 635, column: 17)
!1427 = distinct !DILexicalBlock(scope: !1414, file: !157, line: 634, column: 16)
!1428 = !DILocation(line: 635, column: 23, scope: !1426, atomGroup: 26, atomRank: 2)
!1429 = !DILocation(line: 0, scope: !1426)
!1430 = !DILocation(line: 635, column: 23, scope: !1426, atomGroup: 26, atomRank: 1)
!1431 = !DILocation(line: 636, column: 28, scope: !1432, atomGroup: 27, atomRank: 1)
!1432 = distinct !DILexicalBlock(scope: !1426, file: !157, line: 635, column: 32)
!1433 = !DILocation(line: 637, column: 13, scope: !1432)
!1434 = !DILocation(line: 638, column: 28, scope: !1435, atomGroup: 28, atomRank: 1)
!1435 = distinct !DILexicalBlock(scope: !1426, file: !157, line: 637, column: 20)
!1436 = !DILocation(line: 642, column: 21, scope: !1437)
!1437 = distinct !DILexicalBlock(scope: !1389, file: !157, line: 642, column: 16)
!1438 = !DILocation(line: 642, column: 31, scope: !1437, atomGroup: 30, atomRank: 2)
!1439 = !DILocation(line: 642, column: 31, scope: !1437, atomGroup: 30, atomRank: 1)
!1440 = !DILocation(line: 643, column: 23, scope: !1441, atomGroup: 31, atomRank: 2)
!1441 = distinct !DILexicalBlock(scope: !1437, file: !157, line: 642, column: 36)
!1442 = !DILocation(line: 643, column: 23, scope: !1441, atomGroup: 31, atomRank: 1)
!1443 = !DILocation(line: 644, column: 5, scope: !1441)
!1444 = !DILocation(line: 645, column: 14, scope: !1445)
!1445 = distinct !DILexicalBlock(scope: !1437, file: !157, line: 644, column: 12)
!1446 = !DILocation(line: 645, column: 20, scope: !1445, atomGroup: 32, atomRank: 1)
!1447 = !DILocation(line: 647, column: 26, scope: !1327)
!1448 = !DILocation(line: 647, column: 37, scope: !1327)
!1449 = !DILocation(line: 647, column: 5, scope: !1327)
!1450 = !DILocation(line: 648, column: 1, scope: !1327)
!1451 = !DILocation(line: 648, column: 1, scope: !1327, atomGroup: 33, atomRank: 1)
!1452 = !DISubprogram(name: "BtlCharApi_GetChargeRate", scope: !157, file: !157, line: 95, type: !443, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1453 = distinct !DISubprogram(name: "BtlAiCombo_Dispatch", scope: !157, file: !157, line: 659, type: !25, scopeLine: 659, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1454, keyInstructions: true)
!1454 = !{!1455, !1456}
!1455 = !DILocalVariable(name: "s", arg: 1, scope: !1453, file: !157, line: 659, type: !27)
!1456 = !DILocalVariable(name: "act", scope: !1453, file: !157, line: 660, type: !181)
!1457 = !DILocation(line: 0, scope: !1453)
!1458 = !DILocation(line: 660, column: 41, scope: !1453, atomGroup: 1, atomRank: 3)
!1459 = !DILocation(line: 660, column: 37, scope: !1453, atomGroup: 1, atomRank: 2)
!1460 = !DILocation(line: 662, column: 105, scope: !1461)
!1461 = distinct !DILexicalBlock(scope: !1453, file: !157, line: 662, column: 9)
!1462 = !DILocation(line: 662, column: 111, scope: !1461)
!1463 = !DILocation(line: 662, column: 126, scope: !1461)
!1464 = !DILocation(line: 662, column: 9, scope: !1461)
!1465 = !DILocation(line: 662, column: 9, scope: !1461, atomGroup: 2, atomRank: 2)
!1466 = !DILocation(line: 662, column: 9, scope: !1461, atomGroup: 2, atomRank: 1)
!1467 = !DILocation(line: 663, column: 14, scope: !1468)
!1468 = distinct !DILexicalBlock(scope: !1461, file: !157, line: 662, column: 131)
!1469 = !DILocation(line: 663, column: 20, scope: !1468, atomGroup: 3, atomRank: 1)
!1470 = !DILocation(line: 664, column: 5, scope: !1468)
!1471 = !DILocalVariable(name: "s", arg: 1, scope: !1472, file: !157, line: 836, type: !27)
!1472 = distinct !DISubprogram(name: "BtlAiSense_GetRange", scope: !157, file: !157, line: 836, type: !1473, scopeLine: 836, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1475, keyInstructions: true)
!1473 = !DISubroutineType(types: !1474)
!1474 = !{!11, !27}
!1475 = !{!1471, !1476}
!1476 = !DILocalVariable(name: "flags", scope: !1472, file: !157, line: 837, type: !121)
!1477 = !DILocation(line: 0, scope: !1472, inlinedAt: !1478)
!1478 = distinct !DILocation(line: 665, column: 9, scope: !1479)
!1479 = distinct !DILexicalBlock(scope: !1453, file: !157, line: 665, column: 9)
!1480 = !DILocation(line: 837, column: 20, scope: !1472, inlinedAt: !1478)
!1481 = !DILocation(line: 837, column: 23, scope: !1472, inlinedAt: !1478, atomGroup: 1, atomRank: 2)
!1482 = !DILocation(line: 839, column: 15, scope: !1483, inlinedAt: !1478)
!1483 = distinct !DILexicalBlock(scope: !1472, file: !157, line: 839, column: 9)
!1484 = !DILocation(line: 839, column: 15, scope: !1483, inlinedAt: !1478, atomGroup: 2, atomRank: 2)
!1485 = !DILocation(line: 839, column: 15, scope: !1483, inlinedAt: !1478, atomGroup: 2, atomRank: 1)
!1486 = !DILocation(line: 668, column: 78, scope: !1453)
!1487 = !DILocation(line: 668, column: 55, scope: !1453)
!1488 = !DILocation(line: 666, column: 20, scope: !1489, atomGroup: 5, atomRank: 1)
!1489 = distinct !DILexicalBlock(scope: !1479, file: !157, line: 665, column: 33)
!1490 = !DILocation(line: 667, column: 5, scope: !1489)
!1491 = !DILocation(line: 668, column: 5, scope: !1453)
!1492 = !DILocation(line: 669, column: 1, scope: !1453, atomGroup: 6, atomRank: 1)
!1493 = !DILocation(line: 0, scope: !1472)
!1494 = !DILocation(line: 837, column: 20, scope: !1472)
!1495 = !DILocation(line: 837, column: 23, scope: !1472, atomGroup: 1, atomRank: 2)
!1496 = !DILocation(line: 839, column: 15, scope: !1483)
!1497 = !DILocation(line: 839, column: 15, scope: !1483, atomGroup: 2, atomRank: 2)
!1498 = !DILocation(line: 839, column: 15, scope: !1483, atomGroup: 2, atomRank: 1)
!1499 = !DILocation(line: 842, column: 15, scope: !1500)
!1500 = distinct !DILexicalBlock(scope: !1472, file: !157, line: 842, column: 9)
!1501 = !DILocation(line: 842, column: 15, scope: !1500, atomGroup: 4, atomRank: 2)
!1502 = !DILocation(line: 842, column: 15, scope: !1500, atomGroup: 4, atomRank: 1)
!1503 = !DILocation(line: 845, column: 15, scope: !1504)
!1504 = distinct !DILexicalBlock(scope: !1472, file: !157, line: 845, column: 9)
!1505 = !DILocation(line: 845, column: 15, scope: !1504, atomGroup: 6, atomRank: 2)
!1506 = !DILocation(line: 849, column: 1, scope: !1472, atomGroup: 9, atomRank: 1)
!1507 = distinct !DISubprogram(name: "BtlAiFollow_Init", scope: !157, file: !157, line: 672, type: !25, scopeLine: 672, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1508, keyInstructions: true)
!1508 = !{!1509}
!1509 = !DILocalVariable(name: "s", arg: 1, scope: !1507, file: !157, line: 672, type: !27)
!1510 = !DILocation(line: 0, scope: !1507)
!1511 = !DILocation(line: 673, column: 12, scope: !1507)
!1512 = !DILocation(line: 673, column: 18, scope: !1507, atomGroup: 1, atomRank: 1)
!1513 = !DILocation(line: 674, column: 5, scope: !1507)
!1514 = !DILocation(line: 675, column: 1, scope: !1507, atomGroup: 2, atomRank: 1)
!1515 = distinct !DISubprogram(name: "BtlAiFollow_Start", scope: !157, file: !157, line: 680, type: !25, scopeLine: 680, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1516, keyInstructions: true)
!1516 = !{!1517, !1518, !1519, !1520, !1521, !1522, !1523, !1524, !1525}
!1517 = !DILocalVariable(name: "s", arg: 1, scope: !1515, file: !157, line: 680, type: !27)
!1518 = !DILocalVariable(name: "act", scope: !1515, file: !157, line: 681, type: !181)
!1519 = !DILocalVariable(name: "atk", scope: !1515, file: !157, line: 682, type: !697)
!1520 = !DILocalVariable(name: "roll", scope: !1515, file: !157, line: 683, type: !11)
!1521 = !DILocalVariable(name: "action", scope: !1515, file: !157, line: 684, type: !11)
!1522 = !DILocalVariable(name: "dir", scope: !1515, file: !157, line: 685, type: !11)
!1523 = !DILocalVariable(name: "hi", scope: !1515, file: !157, line: 686, type: !153)
!1524 = !DILocalVariable(name: "lo", scope: !1515, file: !157, line: 687, type: !153)
!1525 = !DILocalVariable(name: "sum", scope: !1515, file: !157, line: 688, type: !11)
!1526 = !DILocation(line: 0, scope: !1515)
!1527 = !DILocation(line: 681, column: 41, scope: !1515, atomGroup: 1, atomRank: 3)
!1528 = !DILocation(line: 681, column: 37, scope: !1515, atomGroup: 1, atomRank: 2)
!1529 = !DILocation(line: 682, column: 41, scope: !1515, atomGroup: 2, atomRank: 3)
!1530 = !DILocation(line: 682, column: 37, scope: !1515, atomGroup: 2, atomRank: 2)
!1531 = !DILocation(line: 683, column: 16, scope: !1515)
!1532 = !DILocation(line: 683, column: 32, scope: !1515, atomGroup: 3, atomRank: 2)
!1533 = !DILocation(line: 684, column: 42, scope: !1515)
!1534 = !DILocation(line: 684, column: 18, scope: !1515, atomGroup: 4, atomRank: 2)
!1535 = !DILocation(line: 685, column: 15, scope: !1515, atomGroup: 5, atomRank: 2)
!1536 = !DILocation(line: 690, column: 16, scope: !1537, atomGroup: 6, atomRank: 2)
!1537 = distinct !DILexicalBlock(scope: !1515, file: !157, line: 690, column: 9)
!1538 = !DILocation(line: 0, scope: !1537)
!1539 = !DILocation(line: 697, column: 23, scope: !1515)
!1540 = !DILocation(line: 0, scope: !601, inlinedAt: !1541)
!1541 = distinct !DILocation(line: 697, column: 5, scope: !1515)
!1542 = !DILocation(line: 304, column: 15, scope: !601, inlinedAt: !1541, atomGroup: 1, atomRank: 1)
!1543 = !DILocation(line: 305, column: 10, scope: !601, inlinedAt: !1541)
!1544 = !DILocation(line: 305, column: 16, scope: !601, inlinedAt: !1541, atomGroup: 2, atomRank: 1)
!1545 = !DILocation(line: 306, column: 10, scope: !601, inlinedAt: !1541)
!1546 = !DILocation(line: 306, column: 17, scope: !601, inlinedAt: !1541, atomGroup: 3, atomRank: 1)
!1547 = !DILocation(line: 307, column: 18, scope: !601, inlinedAt: !1541, atomGroup: 4, atomRank: 2)
!1548 = !DILocation(line: 307, column: 10, scope: !601, inlinedAt: !1541)
!1549 = !DILocation(line: 307, column: 16, scope: !601, inlinedAt: !1541, atomGroup: 4, atomRank: 1)
!1550 = !DILocation(line: 308, column: 10, scope: !601, inlinedAt: !1541)
!1551 = !DILocation(line: 308, column: 16, scope: !601, inlinedAt: !1541)
!1552 = !DILocation(line: 308, column: 16, scope: !601, inlinedAt: !1541, atomGroup: 5, atomRank: 2)
!1553 = !DILocation(line: 308, column: 16, scope: !601, inlinedAt: !1541, atomGroup: 5, atomRank: 1)
!1554 = !DILocation(line: 309, column: 10, scope: !601, inlinedAt: !1541)
!1555 = !DILocation(line: 309, column: 20, scope: !601, inlinedAt: !1541, atomGroup: 6, atomRank: 1)
!1556 = !DILocation(line: 310, column: 10, scope: !601, inlinedAt: !1541)
!1557 = !DILocation(line: 310, column: 20, scope: !601, inlinedAt: !1541, atomGroup: 7, atomRank: 1)
!1558 = !DILocation(line: 698, column: 10, scope: !1515)
!1559 = !DILocation(line: 698, column: 16, scope: !1515, atomGroup: 11, atomRank: 1)
!1560 = !DILocation(line: 699, column: 24, scope: !1515)
!1561 = !DILocation(line: 0, scope: !205, inlinedAt: !1562)
!1562 = distinct !DILocation(line: 699, column: 5, scope: !1515)
!1563 = !DILocation(line: 158, column: 13, scope: !218, inlinedAt: !1562)
!1564 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1562, atomGroup: 85, atomRank: 1)
!1565 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1562, atomGroup: 89, atomRank: 1)
!1566 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1562, atomGroup: 93, atomRank: 1)
!1567 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1562, atomGroup: 97, atomRank: 1)
!1568 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1562, atomGroup: 101, atomRank: 1)
!1569 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1562, atomGroup: 105, atomRank: 1)
!1570 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1562, atomGroup: 109, atomRank: 1)
!1571 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1562, atomGroup: 113, atomRank: 1)
!1572 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1562, atomGroup: 117, atomRank: 1)
!1573 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1562, atomGroup: 121, atomRank: 1)
!1574 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1562, atomGroup: 125, atomRank: 1)
!1575 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1562, atomGroup: 129, atomRank: 1)
!1576 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1562, atomGroup: 133, atomRank: 1)
!1577 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1562, atomGroup: 137, atomRank: 1)
!1578 = !DILocation(line: 160, column: 14, scope: !220, inlinedAt: !1562)
!1579 = !DILocation(line: 160, column: 19, scope: !220, inlinedAt: !1562, atomGroup: 8, atomRank: 1)
!1580 = !DILocation(line: 161, column: 14, scope: !220, inlinedAt: !1562)
!1581 = !DILocation(line: 161, column: 20, scope: !220, inlinedAt: !1562, atomGroup: 9, atomRank: 1)
!1582 = !DILocation(line: 163, column: 18, scope: !205, inlinedAt: !1562, atomGroup: 10, atomRank: 1)
!1583 = !DILocation(line: 164, column: 10, scope: !205, inlinedAt: !1562)
!1584 = !DILocation(line: 164, column: 17, scope: !205, inlinedAt: !1562, atomGroup: 11, atomRank: 1)
!1585 = !DILocation(line: 165, column: 10, scope: !205, inlinedAt: !1562)
!1586 = !DILocation(line: 165, column: 17, scope: !205, inlinedAt: !1562, atomGroup: 12, atomRank: 1)
!1587 = !DILocation(line: 166, column: 15, scope: !205, inlinedAt: !1562, atomGroup: 13, atomRank: 1)
!1588 = !DILocation(line: 167, column: 10, scope: !205, inlinedAt: !1562)
!1589 = !DILocation(line: 167, column: 15, scope: !205, inlinedAt: !1562, atomGroup: 14, atomRank: 1)
!1590 = !DILocation(line: 700, column: 33, scope: !1515)
!1591 = !DILocation(line: 700, column: 43, scope: !1515)
!1592 = !DILocation(line: 700, column: 50, scope: !1515)
!1593 = !DILocation(line: 700, column: 11, scope: !1515, atomGroup: 12, atomRank: 2)
!1594 = !DILocation(line: 701, column: 13, scope: !1595, atomGroup: 13, atomRank: 2)
!1595 = distinct !DILexicalBlock(scope: !1515, file: !157, line: 701, column: 9)
!1596 = !DILocation(line: 701, column: 13, scope: !1595, atomGroup: 13, atomRank: 1)
!1597 = !DILocation(line: 702, column: 9, scope: !1598)
!1598 = distinct !DILexicalBlock(scope: !1595, file: !157, line: 701, column: 22)
!1599 = !DILocation(line: 703, column: 9, scope: !1598, atomGroup: 14, atomRank: 1)
!1600 = !DILocation(line: 705, column: 34, scope: !1515)
!1601 = !DILocation(line: 705, column: 44, scope: !1515)
!1602 = !DILocation(line: 705, column: 51, scope: !1515)
!1603 = !DILocation(line: 705, column: 12, scope: !1515)
!1604 = !DILocation(line: 705, column: 9, scope: !1515, atomGroup: 15, atomRank: 2)
!1605 = !DILocation(line: 706, column: 13, scope: !1606, atomGroup: 16, atomRank: 2)
!1606 = distinct !DILexicalBlock(scope: !1515, file: !157, line: 706, column: 9)
!1607 = !DILocation(line: 706, column: 13, scope: !1606, atomGroup: 16, atomRank: 1)
!1608 = !DILocation(line: 707, column: 9, scope: !1609)
!1609 = distinct !DILexicalBlock(scope: !1606, file: !157, line: 706, column: 22)
!1610 = !DILocation(line: 708, column: 9, scope: !1609, atomGroup: 17, atomRank: 1)
!1611 = !DILocation(line: 710, column: 34, scope: !1515)
!1612 = !DILocation(line: 710, column: 44, scope: !1515)
!1613 = !DILocation(line: 710, column: 51, scope: !1515)
!1614 = !DILocation(line: 710, column: 12, scope: !1515)
!1615 = !DILocation(line: 710, column: 9, scope: !1515, atomGroup: 18, atomRank: 2)
!1616 = !DILocation(line: 711, column: 13, scope: !1617, atomGroup: 19, atomRank: 2)
!1617 = distinct !DILexicalBlock(scope: !1515, file: !157, line: 711, column: 9)
!1618 = !DILocation(line: 711, column: 13, scope: !1617, atomGroup: 19, atomRank: 1)
!1619 = !DILocation(line: 712, column: 9, scope: !1620)
!1620 = distinct !DILexicalBlock(scope: !1617, file: !157, line: 711, column: 22)
!1621 = !DILocation(line: 713, column: 9, scope: !1620, atomGroup: 20, atomRank: 1)
!1622 = !DILocation(line: 715, column: 34, scope: !1515)
!1623 = !DILocation(line: 715, column: 44, scope: !1515)
!1624 = !DILocation(line: 715, column: 51, scope: !1515)
!1625 = !DILocation(line: 715, column: 12, scope: !1515)
!1626 = !DILocation(line: 715, column: 9, scope: !1515, atomGroup: 21, atomRank: 2)
!1627 = !DILocation(line: 716, column: 13, scope: !1628, atomGroup: 22, atomRank: 2)
!1628 = distinct !DILexicalBlock(scope: !1515, file: !157, line: 716, column: 9)
!1629 = !DILocation(line: 716, column: 13, scope: !1628, atomGroup: 22, atomRank: 1)
!1630 = !DILocation(line: 717, column: 14, scope: !1631)
!1631 = distinct !DILexicalBlock(scope: !1628, file: !157, line: 716, column: 22)
!1632 = !DILocation(line: 717, column: 20, scope: !1631)
!1633 = !DILocation(line: 717, column: 20, scope: !1631, atomGroup: 23, atomRank: 2)
!1634 = !DILocation(line: 717, column: 20, scope: !1631, atomGroup: 23, atomRank: 1)
!1635 = !DILocation(line: 718, column: 20, scope: !1636, atomGroup: 24, atomRank: 1)
!1636 = distinct !DILexicalBlock(scope: !1631, file: !157, line: 718, column: 13)
!1637 = !DILocation(line: 719, column: 13, scope: !1638, atomGroup: 25, atomRank: 1)
!1638 = distinct !DILexicalBlock(scope: !1636, file: !157, line: 718, column: 29)
!1639 = !DILocation(line: 725, column: 17, scope: !1640, atomGroup: 29, atomRank: 1)
!1640 = distinct !DILexicalBlock(scope: !1638, file: !157, line: 719, column: 26)
!1641 = !DILocation(line: 0, scope: !1640)
!1642 = !DILocation(line: 727, column: 18, scope: !1638)
!1643 = !DILocation(line: 727, column: 24, scope: !1638)
!1644 = !DILocation(line: 727, column: 24, scope: !1638, atomGroup: 30, atomRank: 2)
!1645 = !DILocation(line: 727, column: 24, scope: !1638, atomGroup: 30, atomRank: 1)
!1646 = !DILocation(line: 728, column: 9, scope: !1638)
!1647 = !DILocation(line: 731, column: 34, scope: !1515)
!1648 = !DILocation(line: 731, column: 44, scope: !1515)
!1649 = !DILocation(line: 731, column: 51, scope: !1515)
!1650 = !DILocation(line: 731, column: 12, scope: !1515)
!1651 = !DILocation(line: 731, column: 9, scope: !1515, atomGroup: 32, atomRank: 2)
!1652 = !DILocation(line: 732, column: 13, scope: !1653, atomGroup: 33, atomRank: 2)
!1653 = distinct !DILexicalBlock(scope: !1515, file: !157, line: 732, column: 9)
!1654 = !DILocation(line: 732, column: 13, scope: !1653, atomGroup: 33, atomRank: 1)
!1655 = !DILocation(line: 733, column: 9, scope: !1656)
!1656 = distinct !DILexicalBlock(scope: !1653, file: !157, line: 732, column: 22)
!1657 = !DILocation(line: 734, column: 9, scope: !1656, atomGroup: 34, atomRank: 1)
!1658 = !DILocation(line: 736, column: 10, scope: !1515)
!1659 = !DILocation(line: 736, column: 16, scope: !1515)
!1660 = !DILocation(line: 736, column: 16, scope: !1515, atomGroup: 35, atomRank: 2)
!1661 = !DILocation(line: 736, column: 16, scope: !1515, atomGroup: 35, atomRank: 1)
!1662 = !DILocation(line: 737, column: 1, scope: !1515)
!1663 = !DILocation(line: 737, column: 1, scope: !1515, atomGroup: 36, atomRank: 1)
!1664 = distinct !DISubprogram(name: "BtlAiFollow_End", scope: !157, file: !157, line: 741, type: !25, scopeLine: 741, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1665, keyInstructions: true)
!1665 = !{!1666, !1667, !1668, !1669, !1670, !1671}
!1666 = !DILocalVariable(name: "s", arg: 1, scope: !1664, file: !157, line: 741, type: !27)
!1667 = !DILocalVariable(name: "act", scope: !1664, file: !157, line: 742, type: !181)
!1668 = !DILocalVariable(name: "tbl", scope: !1664, file: !157, line: 743, type: !1080)
!1669 = !DILocalVariable(name: "cls", scope: !1664, file: !157, line: 744, type: !11)
!1670 = !DILocalVariable(name: "atk", scope: !1664, file: !157, line: 745, type: !697)
!1671 = !DILocalVariable(name: "e", scope: !1664, file: !157, line: 746, type: !5)
!1672 = !DILocation(line: 0, scope: !1664)
!1673 = !DILocation(line: 742, column: 41, scope: !1664, atomGroup: 1, atomRank: 3)
!1674 = !DILocation(line: 742, column: 37, scope: !1664, atomGroup: 1, atomRank: 2)
!1675 = !DILocation(line: 743, column: 40, scope: !1664)
!1676 = !DILocation(line: 743, column: 48, scope: !1664)
!1677 = !DILocation(line: 743, column: 54, scope: !1664)
!1678 = !DILocation(line: 743, column: 54, scope: !1664, atomGroup: 2, atomRank: 2)
!1679 = !DILocation(line: 744, column: 20, scope: !1664)
!1680 = !DILocation(line: 744, column: 55, scope: !1664)
!1681 = !DILocation(line: 744, column: 31, scope: !1664)
!1682 = !DILocation(line: 744, column: 15, scope: !1664)
!1683 = !DILocation(line: 744, column: 15, scope: !1664, atomGroup: 3, atomRank: 3)
!1684 = !DILocation(line: 746, column: 45, scope: !1664)
!1685 = !DILocation(line: 746, column: 37, scope: !1664, atomGroup: 5, atomRank: 2)
!1686 = !DILocation(line: 748, column: 13, scope: !1687, atomGroup: 6, atomRank: 2)
!1687 = distinct !DILexicalBlock(scope: !1664, file: !157, line: 748, column: 9)
!1688 = !DILocation(line: 748, column: 13, scope: !1687, atomGroup: 6, atomRank: 1)
!1689 = !DILocation(line: 745, column: 41, scope: !1664, atomGroup: 4, atomRank: 3)
!1690 = !DILocation(line: 745, column: 37, scope: !1664, atomGroup: 4, atomRank: 2)
!1691 = !DILocation(line: 749, column: 18, scope: !1692)
!1692 = distinct !DILexicalBlock(scope: !1693, file: !157, line: 749, column: 13)
!1693 = distinct !DILexicalBlock(scope: !1687, file: !157, line: 748, column: 20)
!1694 = !DILocation(line: 749, column: 24, scope: !1692)
!1695 = !DILocation(line: 749, column: 24, scope: !1692, atomGroup: 7, atomRank: 2)
!1696 = !DILocation(line: 749, column: 24, scope: !1692, atomGroup: 7, atomRank: 1)
!1697 = !DILocation(line: 750, column: 18, scope: !1698)
!1698 = distinct !DILexicalBlock(scope: !1692, file: !157, line: 749, column: 29)
!1699 = !DILocation(line: 750, column: 24, scope: !1698, atomGroup: 8, atomRank: 1)
!1700 = !DILocation(line: 751, column: 19, scope: !1698, atomGroup: 9, atomRank: 1)
!1701 = !DILocation(line: 752, column: 16, scope: !1698)
!1702 = !DILocation(line: 752, column: 20, scope: !1698, atomGroup: 10, atomRank: 1)
!1703 = !DILocation(line: 754, column: 9, scope: !1698)
!1704 = !DILocation(line: 755, column: 18, scope: !1705)
!1705 = distinct !DILexicalBlock(scope: !1692, file: !157, line: 754, column: 16)
!1706 = !DILocation(line: 755, column: 24, scope: !1705, atomGroup: 12, atomRank: 1)
!1707 = !DILocation(line: 0, scope: !1692)
!1708 = !DILocation(line: 759, column: 1, scope: !1664, atomGroup: 14, atomRank: 1)
!1709 = distinct !DISubprogram(name: "BtlAiFollow_Dispatch", scope: !157, file: !157, line: 762, type: !25, scopeLine: 762, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1710, keyInstructions: true)
!1710 = !{!1711, !1712}
!1711 = !DILocalVariable(name: "s", arg: 1, scope: !1709, file: !157, line: 762, type: !27)
!1712 = !DILocalVariable(name: "act", scope: !1709, file: !157, line: 763, type: !181)
!1713 = !DILocation(line: 0, scope: !1709)
!1714 = !DILocation(line: 763, column: 41, scope: !1709, atomGroup: 1, atomRank: 3)
!1715 = !DILocation(line: 763, column: 37, scope: !1709, atomGroup: 1, atomRank: 2)
!1716 = !DILocation(line: 765, column: 105, scope: !1717)
!1717 = distinct !DILexicalBlock(scope: !1709, file: !157, line: 765, column: 9)
!1718 = !DILocation(line: 765, column: 111, scope: !1717)
!1719 = !DILocation(line: 765, column: 126, scope: !1717)
!1720 = !DILocation(line: 765, column: 9, scope: !1717)
!1721 = !DILocation(line: 765, column: 9, scope: !1717, atomGroup: 2, atomRank: 2)
!1722 = !DILocation(line: 765, column: 9, scope: !1717, atomGroup: 2, atomRank: 1)
!1723 = !DILocation(line: 768, column: 80, scope: !1709)
!1724 = !DILocation(line: 768, column: 56, scope: !1709)
!1725 = !DILocation(line: 766, column: 20, scope: !1726, atomGroup: 3, atomRank: 1)
!1726 = distinct !DILexicalBlock(scope: !1717, file: !157, line: 765, column: 131)
!1727 = !DILocation(line: 767, column: 5, scope: !1726)
!1728 = !DILocation(line: 768, column: 5, scope: !1709)
!1729 = !DILocation(line: 769, column: 1, scope: !1709, atomGroup: 4, atomRank: 1)
!1730 = distinct !DISubprogram(name: "BtlAiAct36_Init", scope: !157, file: !157, line: 773, type: !25, scopeLine: 773, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1731, keyInstructions: true)
!1731 = !{!1732, !1733, !1734, !1735, !1736}
!1732 = !DILocalVariable(name: "s", arg: 1, scope: !1730, file: !157, line: 773, type: !27)
!1733 = !DILocalVariable(name: "act", scope: !1730, file: !157, line: 774, type: !181)
!1734 = !DILocalVariable(name: "tbl", scope: !1730, file: !157, line: 775, type: !1080)
!1735 = !DILocalVariable(name: "cls", scope: !1730, file: !157, line: 776, type: !11)
!1736 = !DILocalVariable(name: "w", scope: !1730, file: !157, line: 777, type: !121)
!1737 = !DILocation(line: 0, scope: !1730)
!1738 = !DILocation(line: 774, column: 41, scope: !1730, atomGroup: 1, atomRank: 3)
!1739 = !DILocation(line: 774, column: 37, scope: !1730, atomGroup: 1, atomRank: 2)
!1740 = !DILocation(line: 775, column: 40, scope: !1730)
!1741 = !DILocation(line: 775, column: 48, scope: !1730)
!1742 = !DILocation(line: 775, column: 54, scope: !1730)
!1743 = !DILocation(line: 775, column: 54, scope: !1730, atomGroup: 2, atomRank: 2)
!1744 = !DILocation(line: 776, column: 20, scope: !1730)
!1745 = !DILocation(line: 776, column: 55, scope: !1730)
!1746 = !DILocation(line: 776, column: 31, scope: !1730)
!1747 = !DILocation(line: 776, column: 15, scope: !1730)
!1748 = !DILocation(line: 776, column: 15, scope: !1730, atomGroup: 3, atomRank: 3)
!1749 = !DILocation(line: 777, column: 38, scope: !1730)
!1750 = !DILocation(line: 777, column: 13, scope: !1730, atomGroup: 4, atomRank: 2)
!1751 = !DILocation(line: 779, column: 5, scope: !1730)
!1752 = !DILocation(line: 780, column: 13, scope: !1753)
!1753 = distinct !DILexicalBlock(scope: !1730, file: !157, line: 780, column: 9)
!1754 = !DILocation(line: 780, column: 13, scope: !1753, atomGroup: 5, atomRank: 2)
!1755 = !DILocation(line: 780, column: 9, scope: !1753, atomGroup: 5, atomRank: 1)
!1756 = !DILocation(line: 781, column: 14, scope: !1757)
!1757 = distinct !DILexicalBlock(scope: !1753, file: !157, line: 780, column: 24)
!1758 = !DILocation(line: 781, column: 20, scope: !1757, atomGroup: 6, atomRank: 1)
!1759 = !DILocation(line: 782, column: 5, scope: !1757)
!1760 = !DILocation(line: 782, column: 20, scope: !1761, atomGroup: 7, atomRank: 2)
!1761 = distinct !DILexicalBlock(scope: !1753, file: !157, line: 782, column: 16)
!1762 = !DILocation(line: 782, column: 20, scope: !1761, atomGroup: 7, atomRank: 1)
!1763 = !DILocation(line: 783, column: 14, scope: !1764)
!1764 = distinct !DILexicalBlock(scope: !1761, file: !157, line: 782, column: 29)
!1765 = !DILocation(line: 783, column: 20, scope: !1764, atomGroup: 8, atomRank: 1)
!1766 = !DILocation(line: 784, column: 9, scope: !1764)
!1767 = !DILocation(line: 785, column: 5, scope: !1764)
!1768 = !DILocation(line: 786, column: 1, scope: !1730, atomGroup: 9, atomRank: 1)
!1769 = !DISubprogram(name: "BtlCharApi_GetUnk1288", scope: !157, file: !157, line: 86, type: !1770, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1770 = !DISubroutineType(types: !1771)
!1771 = !{!121, !11}
!1772 = distinct !DISubprogram(name: "BtlAiAct36_Start", scope: !157, file: !157, line: 791, type: !25, scopeLine: 791, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1773, keyInstructions: true)
!1773 = !{!1774, !1775, !1776, !1777, !1778, !1779, !1780, !1781, !1782, !1783, !1784, !1785}
!1774 = !DILocalVariable(name: "s", arg: 1, scope: !1772, file: !157, line: 791, type: !27)
!1775 = !DILocalVariable(name: "act", scope: !1772, file: !157, line: 792, type: !181)
!1776 = !DILocalVariable(name: "atk", scope: !1772, file: !157, line: 793, type: !697)
!1777 = !DILocalVariable(name: "roll", scope: !1772, file: !157, line: 794, type: !11)
!1778 = !DILocalVariable(name: "param", scope: !1772, file: !157, line: 795, type: !23)
!1779 = !DILocalVariable(name: "bit", scope: !1772, file: !157, line: 796, type: !11)
!1780 = !DILocalVariable(name: "row", scope: !1772, file: !157, line: 797, type: !153)
!1781 = !DILocalVariable(name: "canPress", scope: !1772, file: !157, line: 798, type: !11)
!1782 = !DILocalVariable(name: "lo", scope: !1772, file: !157, line: 799, type: !153)
!1783 = !DILocalVariable(name: "canHold", scope: !1772, file: !157, line: 800, type: !11)
!1784 = !DILocalVariable(name: "hi", scope: !1772, file: !157, line: 801, type: !153)
!1785 = !DILocalVariable(name: "w", scope: !1772, file: !157, line: 802, type: !121)
!1786 = !DILocation(line: 0, scope: !1772)
!1787 = !DILocation(line: 792, column: 41, scope: !1772, atomGroup: 1, atomRank: 3)
!1788 = !DILocation(line: 792, column: 37, scope: !1772, atomGroup: 1, atomRank: 2)
!1789 = !DILocation(line: 793, column: 41, scope: !1772, atomGroup: 2, atomRank: 3)
!1790 = !DILocation(line: 793, column: 37, scope: !1772, atomGroup: 2, atomRank: 2)
!1791 = !DILocation(line: 794, column: 16, scope: !1772)
!1792 = !DILocation(line: 794, column: 32, scope: !1772, atomGroup: 3, atomRank: 2)
!1793 = !DILocation(line: 795, column: 36, scope: !1772)
!1794 = !DILocation(line: 795, column: 36, scope: !1772, atomGroup: 4, atomRank: 2)
!1795 = !DILocation(line: 796, column: 16, scope: !1772)
!1796 = !DILocation(line: 796, column: 30, scope: !1772, atomGroup: 5, atomRank: 2)
!1797 = !DILocation(line: 804, column: 69, scope: !1772)
!1798 = !DILocation(line: 804, column: 41, scope: !1772)
!1799 = !DILocation(line: 804, column: 75, scope: !1772)
!1800 = !DILocation(line: 804, column: 39, scope: !1772, atomGroup: 6, atomRank: 2)
!1801 = !DILocation(line: 805, column: 14, scope: !1772, atomGroup: 7, atomRank: 2)
!1802 = !DILocation(line: 806, column: 14, scope: !1772, atomGroup: 8, atomRank: 2)
!1803 = !DILocation(line: 807, column: 43, scope: !1772)
!1804 = !DILocation(line: 807, column: 16, scope: !1772, atomGroup: 9, atomRank: 2)
!1805 = !DILocation(line: 808, column: 43, scope: !1772)
!1806 = !DILocation(line: 808, column: 15, scope: !1772, atomGroup: 10, atomRank: 2)
!1807 = !DILocation(line: 809, column: 34, scope: !1772)
!1808 = !DILocation(line: 809, column: 9, scope: !1772, atomGroup: 11, atomRank: 2)
!1809 = !DILocation(line: 810, column: 23, scope: !1772)
!1810 = !DILocation(line: 0, scope: !601, inlinedAt: !1811)
!1811 = distinct !DILocation(line: 810, column: 5, scope: !1772)
!1812 = !DILocation(line: 304, column: 15, scope: !601, inlinedAt: !1811, atomGroup: 1, atomRank: 1)
!1813 = !DILocation(line: 305, column: 10, scope: !601, inlinedAt: !1811)
!1814 = !DILocation(line: 305, column: 16, scope: !601, inlinedAt: !1811, atomGroup: 2, atomRank: 1)
!1815 = !DILocation(line: 306, column: 10, scope: !601, inlinedAt: !1811)
!1816 = !DILocation(line: 306, column: 17, scope: !601, inlinedAt: !1811, atomGroup: 3, atomRank: 1)
!1817 = !DILocation(line: 307, column: 18, scope: !601, inlinedAt: !1811, atomGroup: 4, atomRank: 2)
!1818 = !DILocation(line: 307, column: 10, scope: !601, inlinedAt: !1811)
!1819 = !DILocation(line: 307, column: 16, scope: !601, inlinedAt: !1811, atomGroup: 4, atomRank: 1)
!1820 = !DILocation(line: 308, column: 10, scope: !601, inlinedAt: !1811)
!1821 = !DILocation(line: 308, column: 16, scope: !601, inlinedAt: !1811)
!1822 = !DILocation(line: 308, column: 16, scope: !601, inlinedAt: !1811, atomGroup: 5, atomRank: 2)
!1823 = !DILocation(line: 308, column: 16, scope: !601, inlinedAt: !1811, atomGroup: 5, atomRank: 1)
!1824 = !DILocation(line: 309, column: 10, scope: !601, inlinedAt: !1811)
!1825 = !DILocation(line: 309, column: 20, scope: !601, inlinedAt: !1811, atomGroup: 6, atomRank: 1)
!1826 = !DILocation(line: 310, column: 10, scope: !601, inlinedAt: !1811)
!1827 = !DILocation(line: 310, column: 20, scope: !601, inlinedAt: !1811, atomGroup: 7, atomRank: 1)
!1828 = !DILocation(line: 811, column: 10, scope: !1772)
!1829 = !DILocation(line: 811, column: 16, scope: !1772, atomGroup: 12, atomRank: 1)
!1830 = !DILocation(line: 812, column: 24, scope: !1772)
!1831 = !DILocation(line: 0, scope: !205, inlinedAt: !1832)
!1832 = distinct !DILocation(line: 812, column: 5, scope: !1772)
!1833 = !DILocation(line: 158, column: 13, scope: !218, inlinedAt: !1832)
!1834 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1832, atomGroup: 85, atomRank: 1)
!1835 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1832, atomGroup: 89, atomRank: 1)
!1836 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1832, atomGroup: 93, atomRank: 1)
!1837 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1832, atomGroup: 97, atomRank: 1)
!1838 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1832, atomGroup: 101, atomRank: 1)
!1839 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1832, atomGroup: 105, atomRank: 1)
!1840 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1832, atomGroup: 109, atomRank: 1)
!1841 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1832, atomGroup: 113, atomRank: 1)
!1842 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1832, atomGroup: 117, atomRank: 1)
!1843 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1832, atomGroup: 121, atomRank: 1)
!1844 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1832, atomGroup: 125, atomRank: 1)
!1845 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1832, atomGroup: 129, atomRank: 1)
!1846 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1832, atomGroup: 133, atomRank: 1)
!1847 = !DILocation(line: 158, column: 26, scope: !218, inlinedAt: !1832, atomGroup: 137, atomRank: 1)
!1848 = !DILocation(line: 160, column: 14, scope: !220, inlinedAt: !1832)
!1849 = !DILocation(line: 160, column: 19, scope: !220, inlinedAt: !1832, atomGroup: 8, atomRank: 1)
!1850 = !DILocation(line: 161, column: 14, scope: !220, inlinedAt: !1832)
!1851 = !DILocation(line: 161, column: 20, scope: !220, inlinedAt: !1832, atomGroup: 9, atomRank: 1)
!1852 = !DILocation(line: 163, column: 18, scope: !205, inlinedAt: !1832, atomGroup: 10, atomRank: 1)
!1853 = !DILocation(line: 164, column: 10, scope: !205, inlinedAt: !1832)
!1854 = !DILocation(line: 164, column: 17, scope: !205, inlinedAt: !1832, atomGroup: 11, atomRank: 1)
!1855 = !DILocation(line: 165, column: 10, scope: !205, inlinedAt: !1832)
!1856 = !DILocation(line: 165, column: 17, scope: !205, inlinedAt: !1832, atomGroup: 12, atomRank: 1)
!1857 = !DILocation(line: 166, column: 15, scope: !205, inlinedAt: !1832, atomGroup: 13, atomRank: 1)
!1858 = !DILocation(line: 167, column: 10, scope: !205, inlinedAt: !1832)
!1859 = !DILocation(line: 167, column: 15, scope: !205, inlinedAt: !1832, atomGroup: 14, atomRank: 1)
!1860 = !DILocation(line: 813, column: 31, scope: !1861)
!1861 = distinct !DILexicalBlock(scope: !1772, file: !157, line: 813, column: 9)
!1862 = !DILocation(line: 813, column: 41, scope: !1861)
!1863 = !DILocation(line: 813, column: 48, scope: !1861)
!1864 = !DILocation(line: 813, column: 9, scope: !1861)
!1865 = !DILocation(line: 813, column: 55, scope: !1861, atomGroup: 13, atomRank: 2)
!1866 = !DILocation(line: 813, column: 62, scope: !1861, atomGroup: 13, atomRank: 1)
!1867 = !DILocation(line: 813, column: 75, scope: !1861, atomGroup: 14, atomRank: 2)
!1868 = !DILocation(line: 813, column: 80, scope: !1861, atomGroup: 14, atomRank: 1)
!1869 = !DILocation(line: 814, column: 20, scope: !1870, atomGroup: 16, atomRank: 1)
!1870 = distinct !DILexicalBlock(scope: !1861, file: !157, line: 813, column: 98)
!1871 = !DILocation(line: 815, column: 5, scope: !1870)
!1872 = !DILocation(line: 815, column: 38, scope: !1873)
!1873 = distinct !DILexicalBlock(scope: !1861, file: !157, line: 815, column: 16)
!1874 = !DILocation(line: 815, column: 48, scope: !1873)
!1875 = !DILocation(line: 815, column: 55, scope: !1873)
!1876 = !DILocation(line: 815, column: 16, scope: !1873)
!1877 = !DILocation(line: 815, column: 62, scope: !1873, atomGroup: 17, atomRank: 2)
!1878 = !DILocation(line: 815, column: 70, scope: !1873, atomGroup: 17, atomRank: 1)
!1879 = !DILocation(line: 816, column: 46, scope: !1880)
!1880 = distinct !DILexicalBlock(scope: !1873, file: !157, line: 815, column: 103)
!1881 = !DILocation(line: 816, column: 23, scope: !1880, atomGroup: 20, atomRank: 2)
!1882 = !DILocation(line: 816, column: 14, scope: !1880)
!1883 = !DILocation(line: 816, column: 21, scope: !1880, atomGroup: 20, atomRank: 1)
!1884 = !DILocation(line: 817, column: 19, scope: !1880)
!1885 = !DILocation(line: 817, column: 19, scope: !1880, atomGroup: 21, atomRank: 2)
!1886 = !DILocation(line: 817, column: 19, scope: !1880, atomGroup: 21, atomRank: 1)
!1887 = !DILocation(line: 818, column: 5, scope: !1880)
!1888 = !DILocation(line: 818, column: 30, scope: !1889, atomGroup: 22, atomRank: 1)
!1889 = distinct !DILexicalBlock(scope: !1873, file: !157, line: 818, column: 16)
!1890 = !DILocation(line: 819, column: 20, scope: !1891, atomGroup: 24, atomRank: 1)
!1891 = distinct !DILexicalBlock(scope: !1889, file: !157, line: 818, column: 48)
!1892 = !DILocation(line: 820, column: 5, scope: !1891)
!1893 = !DILocation(line: 821, column: 14, scope: !1894)
!1894 = distinct !DILexicalBlock(scope: !1889, file: !157, line: 820, column: 12)
!1895 = !DILocation(line: 821, column: 20, scope: !1894)
!1896 = !DILocation(line: 821, column: 20, scope: !1894, atomGroup: 25, atomRank: 2)
!1897 = !DILocation(line: 821, column: 20, scope: !1894, atomGroup: 25, atomRank: 1)
!1898 = !DILocation(line: 823, column: 1, scope: !1772, atomGroup: 26, atomRank: 1)
!1899 = !DISubprogram(name: "BtlCharApi_GetBlastShots", scope: !157, file: !157, line: 100, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1900 = !DISubprogram(name: "BtlCharApi_GetBlastRoom", scope: !157, file: !157, line: 101, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1901 = !DISubprogram(name: "BtlCharApi_GetBlastRoomB", scope: !157, file: !157, line: 102, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1902 = distinct !DISubprogram(name: "BtlAiAct36_Dispatch", scope: !157, file: !157, line: 826, type: !25, scopeLine: 826, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1903, keyInstructions: true)
!1903 = !{!1904, !1905}
!1904 = !DILocalVariable(name: "s", arg: 1, scope: !1902, file: !157, line: 826, type: !27)
!1905 = !DILocalVariable(name: "act", scope: !1902, file: !157, line: 827, type: !181)
!1906 = !DILocation(line: 0, scope: !1902)
!1907 = !DILocation(line: 827, column: 41, scope: !1902, atomGroup: 1, atomRank: 3)
!1908 = !DILocation(line: 827, column: 37, scope: !1902, atomGroup: 1, atomRank: 2)
!1909 = !DILocation(line: 829, column: 105, scope: !1910)
!1910 = distinct !DILexicalBlock(scope: !1902, file: !157, line: 829, column: 9)
!1911 = !DILocation(line: 829, column: 111, scope: !1910)
!1912 = !DILocation(line: 829, column: 126, scope: !1910)
!1913 = !DILocation(line: 829, column: 9, scope: !1910)
!1914 = !DILocation(line: 829, column: 9, scope: !1910, atomGroup: 2, atomRank: 2)
!1915 = !DILocation(line: 829, column: 9, scope: !1910, atomGroup: 2, atomRank: 1)
!1916 = !DILocation(line: 832, column: 78, scope: !1902)
!1917 = !DILocation(line: 832, column: 55, scope: !1902)
!1918 = !DILocation(line: 830, column: 20, scope: !1919, atomGroup: 3, atomRank: 1)
!1919 = distinct !DILexicalBlock(scope: !1910, file: !157, line: 829, column: 131)
!1920 = !DILocation(line: 831, column: 5, scope: !1919)
!1921 = !DILocation(line: 832, column: 5, scope: !1902)
!1922 = !DILocation(line: 833, column: 1, scope: !1902, atomGroup: 4, atomRank: 1)
!1923 = distinct !DISubprogram(name: "BtlAiSense_CheckBit56", scope: !157, file: !157, line: 854, type: !1473, scopeLine: 854, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1924, keyInstructions: true)
!1924 = !{!1925, !1926, !1927, !1928, !1929, !1930, !1931}
!1925 = !DILocalVariable(name: "s", arg: 1, scope: !1923, file: !157, line: 854, type: !27)
!1926 = !DILocalVariable(name: "st", scope: !1923, file: !157, line: 855, type: !861)
!1927 = !DILocalVariable(name: "cost", scope: !1923, file: !157, line: 856, type: !11)
!1928 = !DILocalVariable(name: "gauge", scope: !1923, file: !157, line: 857, type: !11)
!1929 = !DILocalVariable(name: "hp", scope: !1923, file: !157, line: 858, type: !11)
!1930 = !DILocalVariable(name: "ratio", scope: !1923, file: !157, line: 859, type: !65)
!1931 = !DILocalVariable(name: "limit", scope: !1923, file: !157, line: 860, type: !11)
!1932 = !DILocation(line: 0, scope: !1923)
!1933 = !DILocation(line: 856, column: 47, scope: !1923)
!1934 = !DILocation(line: 856, column: 16, scope: !1923, atomGroup: 2, atomRank: 2)
!1935 = !DILocation(line: 857, column: 37, scope: !1923)
!1936 = !DILocation(line: 857, column: 17, scope: !1923, atomGroup: 3, atomRank: 2)
!1937 = !DILocation(line: 858, column: 34, scope: !1923)
!1938 = !DILocation(line: 858, column: 14, scope: !1923, atomGroup: 4, atomRank: 2)
!1939 = !DILocation(line: 859, column: 17, scope: !1923)
!1940 = !DILocation(line: 859, column: 55, scope: !1923)
!1941 = !DILocation(line: 859, column: 32, scope: !1923)
!1942 = !DILocation(line: 859, column: 27, scope: !1923)
!1943 = !DILocation(line: 859, column: 25, scope: !1923, atomGroup: 5, atomRank: 2)
!1944 = !DILocation(line: 860, column: 39, scope: !1923)
!1945 = !DILocation(line: 860, column: 56, scope: !1923)
!1946 = !DILocation(line: 860, column: 53, scope: !1923)
!1947 = !DILocation(line: 860, column: 49, scope: !1923)
!1948 = !DILocation(line: 860, column: 72, scope: !1923)
!1949 = !DILocation(line: 860, column: 68, scope: !1923)
!1950 = !DILocation(line: 860, column: 17, scope: !1923, atomGroup: 6, atomRank: 2)
!1951 = !DILocation(line: 862, column: 35, scope: !1952)
!1952 = distinct !DILexicalBlock(scope: !1923, file: !157, line: 862, column: 9)
!1953 = !DILocation(line: 862, column: 10, scope: !1952)
!1954 = !DILocation(line: 862, column: 10, scope: !1952, atomGroup: 7, atomRank: 2)
!1955 = !DILocation(line: 862, column: 9, scope: !1952, atomGroup: 7, atomRank: 1)
!1956 = !DILocation(line: 855, column: 43, scope: !1923, atomGroup: 1, atomRank: 3)
!1957 = !DILocation(line: 855, column: 39, scope: !1923, atomGroup: 1, atomRank: 2)
!1958 = !DILocation(line: 863, column: 42, scope: !1959)
!1959 = distinct !DILexicalBlock(scope: !1960, file: !157, line: 863, column: 13)
!1960 = distinct !DILexicalBlock(scope: !1952, file: !157, line: 862, column: 42)
!1961 = !DILocation(line: 863, column: 13, scope: !1959)
!1962 = !DILocation(line: 863, column: 13, scope: !1959, atomGroup: 8, atomRank: 2)
!1963 = !DILocation(line: 0, scope: !1960)
!1964 = !DILocation(line: 863, column: 13, scope: !1959, atomGroup: 8, atomRank: 1)
!1965 = !DILocation(line: 864, column: 25, scope: !1966, atomGroup: 9, atomRank: 1)
!1966 = distinct !DILexicalBlock(scope: !1959, file: !157, line: 863, column: 49)
!1967 = !DILocation(line: 865, column: 13, scope: !1966, atomGroup: 10, atomRank: 1)
!1968 = !DILocation(line: 867, column: 13, scope: !1969)
!1969 = distinct !DILexicalBlock(scope: !1960, file: !157, line: 867, column: 13)
!1970 = !DILocation(line: 867, column: 13, scope: !1969, atomGroup: 11, atomRank: 2)
!1971 = !DILocation(line: 867, column: 13, scope: !1969, atomGroup: 11, atomRank: 1)
!1972 = !DILocation(line: 867, column: 27, scope: !1969, atomGroup: 12, atomRank: 2)
!1973 = !DILocation(line: 867, column: 27, scope: !1969, atomGroup: 12, atomRank: 1)
!1974 = !DILocation(line: 870, column: 21, scope: !1960, atomGroup: 14, atomRank: 1)
!1975 = !DILocation(line: 871, column: 13, scope: !1976)
!1976 = distinct !DILexicalBlock(scope: !1960, file: !157, line: 871, column: 13)
!1977 = !DILocation(line: 871, column: 32, scope: !1976)
!1978 = !DILocation(line: 871, column: 24, scope: !1976, atomGroup: 15, atomRank: 2)
!1979 = !DILocation(line: 871, column: 24, scope: !1976, atomGroup: 15, atomRank: 1)
!1980 = !DILocation(line: 875, column: 37, scope: !1981)
!1981 = distinct !DILexicalBlock(scope: !1923, file: !157, line: 875, column: 9)
!1982 = !DILocation(line: 875, column: 10, scope: !1981)
!1983 = !DILocation(line: 875, column: 10, scope: !1981, atomGroup: 17, atomRank: 2)
!1984 = !DILocation(line: 875, column: 9, scope: !1981, atomGroup: 17, atomRank: 1)
!1985 = !DILocation(line: 881, column: 15, scope: !1986, atomGroup: 21, atomRank: 2)
!1986 = distinct !DILexicalBlock(scope: !1923, file: !157, line: 881, column: 9)
!1987 = !DILocation(line: 885, column: 1, scope: !1923, atomGroup: 24, atomRank: 1)
!1988 = !DISubprogram(name: "BtlCharApi_GetTransformCost", scope: !157, file: !157, line: 113, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1989 = !DISubprogram(name: "BtlSide_GetBlast", scope: !157, file: !157, line: 127, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1990 = !DISubprogram(name: "BtlCharApi_GetHp", scope: !157, file: !157, line: 107, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1991 = !DISubprogram(name: "BtlCharApi_GetHpMax", scope: !157, file: !157, line: 108, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1992 = !DISubprogram(name: "BtlCharApi_GetUnk1290", scope: !157, file: !157, line: 121, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1993 = !DISubprogram(name: "BtlCharApi_IsChangingForm", scope: !157, file: !157, line: 114, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1994 = !DISubprogram(name: "BtlCharApi_CanTransform", scope: !157, file: !157, line: 109, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1995 = distinct !DISubprogram(name: "BtlAiSense_CheckBit57", scope: !157, file: !157, line: 888, type: !1473, scopeLine: 888, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1996, keyInstructions: true)
!1996 = !{!1997, !1998, !1999, !2000, !2001}
!1997 = !DILocalVariable(name: "s", arg: 1, scope: !1995, file: !157, line: 888, type: !27)
!1998 = !DILocalVariable(name: "st", scope: !1995, file: !157, line: 889, type: !861)
!1999 = !DILocalVariable(name: "hp", scope: !1995, file: !157, line: 890, type: !11)
!2000 = !DILocalVariable(name: "ratio", scope: !1995, file: !157, line: 891, type: !65)
!2001 = !DILocalVariable(name: "limit", scope: !1995, file: !157, line: 892, type: !11)
!2002 = !DILocation(line: 0, scope: !1995)
!2003 = !DILocation(line: 889, column: 43, scope: !1995, atomGroup: 1, atomRank: 3)
!2004 = !DILocation(line: 889, column: 39, scope: !1995, atomGroup: 1, atomRank: 2)
!2005 = !DILocation(line: 890, column: 34, scope: !1995)
!2006 = !DILocation(line: 890, column: 14, scope: !1995, atomGroup: 2, atomRank: 2)
!2007 = !DILocation(line: 891, column: 17, scope: !1995)
!2008 = !DILocation(line: 891, column: 55, scope: !1995)
!2009 = !DILocation(line: 891, column: 32, scope: !1995)
!2010 = !DILocation(line: 891, column: 27, scope: !1995)
!2011 = !DILocation(line: 891, column: 25, scope: !1995, atomGroup: 3, atomRank: 2)
!2012 = !DILocation(line: 892, column: 39, scope: !1995)
!2013 = !DILocation(line: 892, column: 56, scope: !1995)
!2014 = !DILocation(line: 892, column: 53, scope: !1995)
!2015 = !DILocation(line: 892, column: 49, scope: !1995)
!2016 = !DILocation(line: 892, column: 72, scope: !1995)
!2017 = !DILocation(line: 892, column: 68, scope: !1995)
!2018 = !DILocation(line: 892, column: 17, scope: !1995)
!2019 = !DILocation(line: 892, column: 89, scope: !1995, atomGroup: 4, atomRank: 2)
!2020 = !DILocation(line: 894, column: 38, scope: !2021)
!2021 = distinct !DILexicalBlock(scope: !1995, file: !157, line: 894, column: 9)
!2022 = !DILocation(line: 894, column: 9, scope: !2021)
!2023 = !DILocation(line: 894, column: 9, scope: !2021, atomGroup: 5, atomRank: 2)
!2024 = !DILocation(line: 894, column: 9, scope: !2021, atomGroup: 5, atomRank: 1)
!2025 = !DILocation(line: 895, column: 13, scope: !2026)
!2026 = distinct !DILexicalBlock(scope: !2021, file: !157, line: 894, column: 45)
!2027 = !DILocation(line: 895, column: 21, scope: !2026, atomGroup: 6, atomRank: 1)
!2028 = !DILocation(line: 896, column: 9, scope: !2026, atomGroup: 7, atomRank: 1)
!2029 = !DILocation(line: 898, column: 32, scope: !2030)
!2030 = distinct !DILexicalBlock(scope: !1995, file: !157, line: 898, column: 9)
!2031 = !DILocation(line: 898, column: 10, scope: !2030)
!2032 = !DILocation(line: 898, column: 10, scope: !2030, atomGroup: 8, atomRank: 2)
!2033 = !DILocation(line: 898, column: 9, scope: !2030, atomGroup: 8, atomRank: 1)
!2034 = !DILocation(line: 901, column: 15, scope: !2035)
!2035 = distinct !DILexicalBlock(scope: !1995, file: !157, line: 901, column: 9)
!2036 = !DILocation(line: 901, column: 9, scope: !2035)
!2037 = !DILocation(line: 901, column: 9, scope: !2035, atomGroup: 10, atomRank: 2)
!2038 = !DILocation(line: 901, column: 9, scope: !2035, atomGroup: 10, atomRank: 1)
!2039 = !DILocation(line: 901, column: 23, scope: !2035, atomGroup: 11, atomRank: 2)
!2040 = !DILocation(line: 901, column: 23, scope: !2035, atomGroup: 11, atomRank: 1)
!2041 = !DILocation(line: 904, column: 17, scope: !1995, atomGroup: 13, atomRank: 1)
!2042 = !DILocation(line: 905, column: 9, scope: !2043)
!2043 = distinct !DILexicalBlock(scope: !1995, file: !157, line: 905, column: 9)
!2044 = !DILocation(line: 905, column: 28, scope: !2043)
!2045 = !DILocation(line: 905, column: 20, scope: !2043, atomGroup: 14, atomRank: 2)
!2046 = !DILocation(line: 909, column: 1, scope: !1995, atomGroup: 17, atomRank: 1)
!2047 = !DISubprogram(name: "BtlCharApi_CanFuse", scope: !157, file: !157, line: 110, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2048 = distinct !DISubprogram(name: "BtlAiSense_CheckBit58", scope: !157, file: !157, line: 913, type: !1473, scopeLine: 913, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2049, keyInstructions: true)
!2049 = !{!2050, !2051, !2052, !2053, !2054, !2055, !2056, !2057, !2058}
!2050 = !DILocalVariable(name: "s", arg: 1, scope: !2048, file: !157, line: 913, type: !27)
!2051 = !DILocalVariable(name: "st", scope: !2048, file: !157, line: 914, type: !861)
!2052 = !DILocalVariable(name: "hp", scope: !2048, file: !157, line: 915, type: !11)
!2053 = !DILocalVariable(name: "gauge", scope: !2048, file: !157, line: 916, type: !11)
!2054 = !DILocalVariable(name: "type", scope: !2048, file: !157, line: 917, type: !23)
!2055 = !DILocalVariable(name: "limit", scope: !2048, file: !157, line: 918, type: !11)
!2056 = !DILocalVariable(name: "max", scope: !2048, file: !157, line: 919, type: !11)
!2057 = !DILocalVariable(name: "score", scope: !2048, file: !157, line: 920, type: !11)
!2058 = !DILocalVariable(name: "r", scope: !2048, file: !157, line: 921, type: !65)
!2059 = !DILocation(line: 0, scope: !2048)
!2060 = !DILocation(line: 914, column: 43, scope: !2048, atomGroup: 1, atomRank: 3)
!2061 = !DILocation(line: 914, column: 39, scope: !2048, atomGroup: 1, atomRank: 2)
!2062 = !DILocation(line: 915, column: 34, scope: !2048)
!2063 = !DILocation(line: 915, column: 14, scope: !2048, atomGroup: 2, atomRank: 2)
!2064 = !DILocation(line: 916, column: 34, scope: !2048)
!2065 = !DILocation(line: 916, column: 17, scope: !2048, atomGroup: 3, atomRank: 2)
!2066 = !DILocation(line: 917, column: 32, scope: !2048)
!2067 = !DILocation(line: 917, column: 40, scope: !2048)
!2068 = !DILocation(line: 917, column: 46, scope: !2048)
!2069 = !DILocation(line: 917, column: 57, scope: !2048)
!2070 = !DILocation(line: 917, column: 32, scope: !2048, atomGroup: 4, atomRank: 2)
!2071 = !DILocation(line: 918, column: 39, scope: !2048)
!2072 = !DILocation(line: 918, column: 49, scope: !2048)
!2073 = !DILocation(line: 918, column: 62, scope: !2048)
!2074 = !DILocation(line: 918, column: 17, scope: !2048, atomGroup: 5, atomRank: 2)
!2075 = !DILocation(line: 923, column: 32, scope: !2076)
!2076 = distinct !DILexicalBlock(scope: !2048, file: !157, line: 923, column: 9)
!2077 = !DILocation(line: 923, column: 9, scope: !2076)
!2078 = !DILocation(line: 923, column: 9, scope: !2076, atomGroup: 6, atomRank: 2)
!2079 = !DILocation(line: 923, column: 9, scope: !2076, atomGroup: 6, atomRank: 1)
!2080 = !DILocation(line: 926, column: 34, scope: !2081)
!2081 = distinct !DILexicalBlock(scope: !2048, file: !157, line: 926, column: 9)
!2082 = !DILocation(line: 926, column: 10, scope: !2081)
!2083 = !DILocation(line: 926, column: 10, scope: !2081, atomGroup: 8, atomRank: 2)
!2084 = !DILocation(line: 926, column: 9, scope: !2081, atomGroup: 8, atomRank: 1)
!2085 = !DILocation(line: 929, column: 15, scope: !2086)
!2086 = distinct !DILexicalBlock(scope: !2048, file: !157, line: 929, column: 9)
!2087 = !DILocation(line: 929, column: 9, scope: !2086)
!2088 = !DILocation(line: 929, column: 9, scope: !2086, atomGroup: 10, atomRank: 2)
!2089 = !DILocation(line: 929, column: 9, scope: !2086, atomGroup: 10, atomRank: 1)
!2090 = !DILocation(line: 929, column: 23, scope: !2086, atomGroup: 11, atomRank: 2)
!2091 = !DILocation(line: 929, column: 23, scope: !2086, atomGroup: 11, atomRank: 1)
!2092 = !DILocation(line: 932, column: 17, scope: !2048, atomGroup: 13, atomRank: 1)
!2093 = !DILocation(line: 933, column: 34, scope: !2048)
!2094 = !DILocation(line: 933, column: 11, scope: !2048, atomGroup: 14, atomRank: 2)
!2095 = !DILocation(line: 934, column: 9, scope: !2048)
!2096 = !DILocation(line: 934, column: 19, scope: !2048)
!2097 = !DILocation(line: 934, column: 17, scope: !2048, atomGroup: 15, atomRank: 2)
!2098 = !DILocation(line: 935, column: 34, scope: !2048)
!2099 = !DILocation(line: 935, column: 39, scope: !2048, atomGroup: 16, atomRank: 3)
!2100 = !DILocation(line: 935, column: 13, scope: !2048, atomGroup: 16, atomRank: 2)
!2101 = !DILocation(line: 936, column: 9, scope: !2048)
!2102 = !DILocation(line: 936, column: 20, scope: !2048, atomGroup: 17, atomRank: 2)
!2103 = !DILocation(line: 937, column: 35, scope: !2048)
!2104 = !DILocation(line: 937, column: 40, scope: !2048)
!2105 = !DILocation(line: 937, column: 14, scope: !2048)
!2106 = !DILocation(line: 937, column: 11, scope: !2048, atomGroup: 18, atomRank: 2)
!2107 = !DILocation(line: 938, column: 15, scope: !2108, atomGroup: 19, atomRank: 2)
!2108 = distinct !DILexicalBlock(scope: !2048, file: !157, line: 938, column: 9)
!2109 = !DILocation(line: 942, column: 1, scope: !2048, atomGroup: 22, atomRank: 1)
!2110 = !DISubprogram(name: "BtlSide_GetKi", scope: !157, file: !157, line: 126, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2111 = !DISubprogram(name: "BtlSide_IsPoweredUp", scope: !157, file: !157, line: 128, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2112 = !DISubprogram(name: "BtlCharApi_CanSwitch", scope: !157, file: !157, line: 111, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2113 = distinct !DISubprogram(name: "BtlAiSense_CheckBit60", scope: !157, file: !157, line: 945, type: !1473, scopeLine: 945, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2114, keyInstructions: true)
!2114 = !{!2115}
!2115 = !DILocalVariable(name: "s", arg: 1, scope: !2113, file: !157, line: 945, type: !27)
!2116 = !DILocation(line: 0, scope: !2113)
!2117 = !DILocation(line: 946, column: 42, scope: !2118)
!2118 = distinct !DILexicalBlock(scope: !2113, file: !157, line: 946, column: 9)
!2119 = !DILocation(line: 946, column: 9, scope: !2118)
!2120 = !DILocation(line: 946, column: 48, scope: !2118, atomGroup: 1, atomRank: 2)
!2121 = !DILocation(line: 950, column: 1, scope: !2113, atomGroup: 4, atomRank: 1)
!2122 = !DISubprogram(name: "BtlCharApi_GetArmorBreakLevel", scope: !157, file: !157, line: 123, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2123 = distinct !DISubprogram(name: "BtlAiSense_CheckBit61", scope: !157, file: !157, line: 953, type: !1473, scopeLine: 953, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2124, keyInstructions: true)
!2124 = !{!2125}
!2125 = !DILocalVariable(name: "s", arg: 1, scope: !2123, file: !157, line: 953, type: !27)
!2126 = !DILocation(line: 0, scope: !2123)
!2127 = !DILocation(line: 954, column: 53, scope: !2123)
!2128 = !DILocation(line: 954, column: 38, scope: !2123)
!2129 = !DILocation(line: 954, column: 12, scope: !2123)
!2130 = !DILocation(line: 954, column: 61, scope: !2123, atomGroup: 1, atomRank: 3)
!2131 = !DILocation(line: 954, column: 61, scope: !2123, atomGroup: 1, atomRank: 2)
!2132 = !DILocation(line: 954, column: 5, scope: !2123, atomGroup: 1, atomRank: 1)
!2133 = !DISubprogram(name: "BtlCharApi_GetParamByte2", scope: !157, file: !157, line: 124, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2134 = distinct !DISubprogram(name: "BtlAiSense_IsBehindOpponent", scope: !157, file: !157, line: 959, type: !1473, scopeLine: 959, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2135, keyInstructions: true)
!2135 = !{!2136, !2137, !2138, !2139, !2140, !2141}
!2136 = !DILocalVariable(name: "s", arg: 1, scope: !2134, file: !157, line: 959, type: !27)
!2137 = !DILocalVariable(name: "v", scope: !2134, file: !157, line: 960, type: !75)
!2138 = !DILocalVariable(name: "face", scope: !2134, file: !157, line: 961, type: !75)
!2139 = !DILocalVariable(name: "pos", scope: !2134, file: !157, line: 962, type: !75)
!2140 = !DILocalVariable(name: "opp", scope: !2134, file: !157, line: 963, type: !75)
!2141 = !DILocalVariable(name: "dir", scope: !2134, file: !157, line: 964, type: !75)
!2142 = distinct !DIAssignID()
!2143 = !DILocation(line: 0, scope: !2134)
!2144 = distinct !DIAssignID()
!2145 = distinct !DIAssignID()
!2146 = distinct !DIAssignID()
!2147 = distinct !DIAssignID()
!2148 = !DILocation(line: 960, column: 5, scope: !2134)
!2149 = !DILocation(line: 961, column: 5, scope: !2134)
!2150 = !DILocation(line: 962, column: 5, scope: !2134)
!2151 = !DILocation(line: 963, column: 5, scope: !2134)
!2152 = !DILocation(line: 964, column: 5, scope: !2134)
!2153 = !DILocation(line: 967, column: 17, scope: !2154)
!2154 = distinct !DILexicalBlock(scope: !2134, file: !157, line: 967, column: 9)
!2155 = !DILocation(line: 967, column: 22, scope: !2154, atomGroup: 1, atomRank: 2)
!2156 = !DILocation(line: 967, column: 28, scope: !2154, atomGroup: 1, atomRank: 1)
!2157 = !DILocation(line: 967, column: 37, scope: !2154)
!2158 = !DILocation(line: 967, column: 59, scope: !2154, atomGroup: 2, atomRank: 2)
!2159 = !DILocation(line: 967, column: 28, scope: !2154, atomGroup: 2, atomRank: 1)
!2160 = !DILocation(line: 969, column: 77, scope: !2161)
!2161 = distinct !DILexicalBlock(scope: !2154, file: !157, line: 967, column: 66)
!2162 = !DILocation(line: 969, column: 136, scope: !2161)
!2163 = !DILocation(line: 969, column: 144, scope: !2161)
!2164 = !DILocation(line: 969, column: 134, scope: !2161)
!2165 = !DILocation(line: 969, column: 126, scope: !2161)
!2166 = !DILocation(line: 969, column: 151, scope: !2161)
!2167 = !DILocation(line: 969, column: 9, scope: !2161)
!2168 = !DILocation(line: 970, column: 9, scope: !2161, atomGroup: 4, atomRank: 1)
!2169 = !DILocation(line: 973, column: 5, scope: !2134)
!2170 = !DILocation(line: 974, column: 26, scope: !2134)
!2171 = !DILocation(line: 974, column: 14, scope: !2134, atomGroup: 5, atomRank: 2)
!2172 = !DILocation(line: 974, column: 12, scope: !2134, atomGroup: 5, atomRank: 1)
!2173 = distinct !DIAssignID()
!2174 = !DILocation(line: 975, column: 10, scope: !2134)
!2175 = !DILocation(line: 975, column: 12, scope: !2134, atomGroup: 6, atomRank: 1)
!2176 = distinct !DIAssignID()
!2177 = !DILocation(line: 976, column: 26, scope: !2134)
!2178 = !DILocation(line: 976, column: 14, scope: !2134, atomGroup: 7, atomRank: 2)
!2179 = !DILocation(line: 976, column: 10, scope: !2134)
!2180 = !DILocation(line: 976, column: 12, scope: !2134, atomGroup: 7, atomRank: 1)
!2181 = distinct !DIAssignID()
!2182 = !DILocation(line: 977, column: 10, scope: !2134)
!2183 = !DILocation(line: 977, column: 12, scope: !2134, atomGroup: 8, atomRank: 1)
!2184 = distinct !DIAssignID()
!2185 = !DILocation(line: 978, column: 5, scope: !2134)
!2186 = !DILocation(line: 979, column: 26, scope: !2134)
!2187 = !DILocation(line: 979, column: 5, scope: !2134)
!2188 = !DILocation(line: 980, column: 39, scope: !2134)
!2189 = !DILocation(line: 980, column: 24, scope: !2134)
!2190 = !DILocation(line: 980, column: 5, scope: !2134)
!2191 = !DILocation(line: 981, column: 5, scope: !2134)
!2192 = !DILocation(line: 982, column: 9, scope: !2134, atomGroup: 9, atomRank: 1)
!2193 = distinct !DIAssignID()
!2194 = !DILocation(line: 983, column: 5, scope: !2134)
!2195 = !DILocation(line: 984, column: 18, scope: !2196)
!2196 = distinct !DILexicalBlock(scope: !2134, file: !157, line: 984, column: 9)
!2197 = !DILocation(line: 984, column: 16, scope: !2196, atomGroup: 10, atomRank: 2)
!2198 = !DILocation(line: 988, column: 1, scope: !2134)
!2199 = !DILocation(line: 988, column: 1, scope: !2134, atomGroup: 13, atomRank: 1)
!2200 = !DISubprogram(name: "Port_Dbg3", scope: !157, file: !157, line: 968, type: !2201, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2201 = !DISubroutineType(types: !2202)
!2202 = !{null, !2203, !13, !13, !13, !13}
!2203 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2204, size: 64)
!2204 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !159)
!2205 = !DISubprogram(name: "BtlCharApi_GetRot", scope: !157, file: !157, line: 93, type: !433, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2206 = !DISubprogram(name: "Port_sinf", scope: !157, file: !157, line: 71, type: !2207, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2207 = !DISubroutineType(types: !2208)
!2208 = !{!66, !65}
!2209 = !DISubprogram(name: "Port_cosf", scope: !157, file: !157, line: 72, type: !2207, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2210 = !DISubprogram(name: "Vec3_Normalize", scope: !157, file: !157, line: 75, type: !2211, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2211 = !DISubroutineType(types: !2212)
!2212 = !{null, !435, !435}
!2213 = !DISubprogram(name: "Vec3_Dot", scope: !157, file: !157, line: 77, type: !2214, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2214 = !DISubroutineType(types: !2215)
!2215 = !{!65, !435, !435}
!2216 = distinct !DISubprogram(name: "BtlAiSense_CheckBit32", scope: !157, file: !157, line: 994, type: !1473, scopeLine: 994, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2217, keyInstructions: true)
!2217 = !{!2218, !2219, !2220, !2221, !2222, !2223, !2224, !2225, !2226, !2227}
!2218 = !DILocalVariable(name: "s", arg: 1, scope: !2216, file: !157, line: 994, type: !27)
!2219 = !DILocalVariable(name: "st", scope: !2216, file: !157, line: 995, type: !861)
!2220 = !DILocalVariable(name: "progress", scope: !2216, file: !157, line: 996, type: !65)
!2221 = !DILocalVariable(name: "attr", scope: !2216, file: !157, line: 997, type: !135)
!2222 = !DILocalVariable(name: "kind", scope: !2216, file: !157, line: 998, type: !11)
!2223 = !DILocalVariable(name: "sub", scope: !2216, file: !157, line: 999, type: !11)
!2224 = !DILocalVariable(name: "radius", scope: !2216, file: !157, line: 1000, type: !65)
!2225 = !DILocalVariable(name: "speed", scope: !2216, file: !157, line: 1001, type: !65)
!2226 = !DILocalVariable(name: "ready", scope: !2216, file: !157, line: 1002, type: !11)
!2227 = !DILocalVariable(name: "ret", scope: !2216, file: !157, line: 1003, type: !11)
!2228 = !DILocation(line: 0, scope: !2216)
!2229 = !DILocation(line: 995, column: 43, scope: !2216, atomGroup: 1, atomRank: 3)
!2230 = !DILocation(line: 995, column: 39, scope: !2216, atomGroup: 1, atomRank: 2)
!2231 = !DILocation(line: 996, column: 68, scope: !2216)
!2232 = !DILocation(line: 996, column: 53, scope: !2216)
!2233 = !DILocation(line: 996, column: 20, scope: !2216, atomGroup: 2, atomRank: 2)
!2234 = !DILocation(line: 997, column: 57, scope: !2216)
!2235 = !DILocation(line: 997, column: 42, scope: !2216)
!2236 = !DILocation(line: 997, column: 16, scope: !2216, atomGroup: 3, atomRank: 2)
!2237 = !DILocation(line: 998, column: 46, scope: !2216)
!2238 = !DILocation(line: 998, column: 16, scope: !2216, atomGroup: 4, atomRank: 2)
!2239 = !DILocation(line: 999, column: 44, scope: !2216)
!2240 = !DILocation(line: 999, column: 15, scope: !2216, atomGroup: 5, atomRank: 2)
!2241 = !DILocation(line: 1000, column: 42, scope: !2216)
!2242 = !DILocation(line: 1000, column: 18, scope: !2216, atomGroup: 6, atomRank: 2)
!2243 = !DILocation(line: 1001, column: 53, scope: !2216)
!2244 = !DILocation(line: 1001, column: 38, scope: !2216)
!2245 = !DILocation(line: 1001, column: 17, scope: !2216, atomGroup: 7, atomRank: 2)
!2246 = !DILocation(line: 1002, column: 44, scope: !2216)
!2247 = !DILocation(line: 1002, column: 17, scope: !2216, atomGroup: 8, atomRank: 2)
!2248 = !DILocation(line: 1005, column: 29, scope: !2249, atomGroup: 9, atomRank: 1)
!2249 = distinct !DILexicalBlock(scope: !2216, file: !157, line: 1005, column: 9)
!2250 = !DILocation(line: 1006, column: 20, scope: !2251)
!2251 = distinct !DILexicalBlock(scope: !2252, file: !157, line: 1006, column: 13)
!2252 = distinct !DILexicalBlock(scope: !2249, file: !157, line: 1005, column: 43)
!2253 = !DILocation(line: 1006, column: 30, scope: !2251)
!2254 = !DILocation(line: 1006, column: 38, scope: !2251)
!2255 = !DILocation(line: 1006, column: 28, scope: !2251, atomGroup: 11, atomRank: 2)
!2256 = !DILocation(line: 1006, column: 28, scope: !2251, atomGroup: 11, atomRank: 1)
!2257 = !DILocation(line: 1010, column: 45, scope: !2258)
!2258 = distinct !DILexicalBlock(scope: !2259, file: !157, line: 1010, column: 13)
!2259 = distinct !DILexicalBlock(scope: !2260, file: !157, line: 1009, column: 50)
!2260 = distinct !DILexicalBlock(scope: !2249, file: !157, line: 1009, column: 16)
!2261 = !DILocation(line: 1010, column: 13, scope: !2258)
!2262 = !DILocation(line: 1010, column: 54, scope: !2258, atomGroup: 15, atomRank: 2)
!2263 = !DILocation(line: 1010, column: 54, scope: !2258, atomGroup: 15, atomRank: 1)
!2264 = !DILocation(line: 1013, column: 20, scope: !2265, atomGroup: 17, atomRank: 2)
!2265 = distinct !DILexicalBlock(scope: !2260, file: !157, line: 1013, column: 16)
!2266 = !DILocation(line: 1013, column: 20, scope: !2265, atomGroup: 17, atomRank: 1)
!2267 = !DILocation(line: 1014, column: 45, scope: !2268)
!2268 = distinct !DILexicalBlock(scope: !2269, file: !157, line: 1014, column: 13)
!2269 = distinct !DILexicalBlock(scope: !2265, file: !157, line: 1013, column: 26)
!2270 = !DILocation(line: 1014, column: 13, scope: !2268)
!2271 = !DILocation(line: 1014, column: 54, scope: !2268, atomGroup: 18, atomRank: 2)
!2272 = !DILocation(line: 1014, column: 54, scope: !2268, atomGroup: 18, atomRank: 1)
!2273 = !DILocation(line: 1018, column: 20, scope: !2274)
!2274 = distinct !DILexicalBlock(scope: !2275, file: !157, line: 1018, column: 13)
!2275 = distinct !DILexicalBlock(scope: !2265, file: !157, line: 1017, column: 12)
!2276 = !DILocation(line: 1018, column: 20, scope: !2274, atomGroup: 20, atomRank: 2)
!2277 = !DILocation(line: 1018, column: 13, scope: !2274, atomGroup: 20, atomRank: 1)
!2278 = !DILocation(line: 1021, column: 22, scope: !2279, atomGroup: 22, atomRank: 2)
!2279 = distinct !DILexicalBlock(scope: !2275, file: !157, line: 1021, column: 13)
!2280 = !DILocation(line: 1021, column: 38, scope: !2279, atomGroup: 22, atomRank: 1)
!2281 = !DILocation(line: 1025, column: 17, scope: !2216, atomGroup: 25, atomRank: 3)
!2282 = !DILocation(line: 1026, column: 13, scope: !2283)
!2283 = distinct !DILexicalBlock(scope: !2216, file: !157, line: 1026, column: 9)
!2284 = !DILocation(line: 1026, column: 19, scope: !2283)
!2285 = !DILocation(line: 1026, column: 19, scope: !2283, atomGroup: 26, atomRank: 2)
!2286 = !DILocation(line: 1026, column: 19, scope: !2283, atomGroup: 26, atomRank: 1)
!2287 = !DILocation(line: 1029, column: 5, scope: !2216, atomGroup: 28, atomRank: 1)
!2288 = !DILocation(line: 1030, column: 1, scope: !2216, atomGroup: 29, atomRank: 1)
!2289 = !DISubprogram(name: "BtlCharApi_GetTechniqueProgress", scope: !157, file: !157, line: 105, type: !443, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2290 = !DISubprogram(name: "BtlCharApi_GetAttackAttr", scope: !157, file: !157, line: 106, type: !2291, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2291 = !DISubroutineType(types: !2292)
!2292 = !{!135, !11}
!2293 = !DISubprogram(name: "BtlCharApi_GetOppSkillKind", scope: !157, file: !157, line: 116, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2294 = !DISubprogram(name: "BtlCharApi_GetOppMoveKind", scope: !157, file: !157, line: 118, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2295 = !DISubprogram(name: "BtlCharApi_GetSpeed", scope: !157, file: !157, line: 94, type: !443, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2296 = !DISubprogram(name: "BtlCharApi_IsUnk106CLow", scope: !157, file: !157, line: 122, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2297 = !DISubprogram(name: "BtlCharApi_FindIncomingBlast", scope: !157, file: !157, line: 104, type: !2298, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2298 = !DISubroutineType(types: !2299)
!2299 = !{!11, !11, !11}
!2300 = distinct !DISubprogram(name: "BtlAiSense_CheckSwitch", scope: !157, file: !157, line: 1033, type: !1473, scopeLine: 1033, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2301, keyInstructions: true)
!2301 = !{!2302, !2303}
!2302 = !DILocalVariable(name: "s", arg: 1, scope: !2300, file: !157, line: 1033, type: !27)
!2303 = !DILocalVariable(name: "ret", scope: !2300, file: !157, line: 1034, type: !11)
!2304 = !DILocation(line: 0, scope: !2300)
!2305 = !DILocation(line: 1034, column: 46, scope: !2300)
!2306 = !DILocation(line: 1034, column: 15, scope: !2300)
!2307 = !DILocation(line: 1034, column: 52, scope: !2300, atomGroup: 1, atomRank: 3)
!2308 = !DILocation(line: 1036, column: 15, scope: !2309)
!2309 = distinct !DILexicalBlock(scope: !2300, file: !157, line: 1036, column: 9)
!2310 = !DILocation(line: 1036, column: 21, scope: !2309)
!2311 = !DILocation(line: 1036, column: 21, scope: !2309, atomGroup: 2, atomRank: 2)
!2312 = !DILocation(line: 1036, column: 21, scope: !2309, atomGroup: 2, atomRank: 1)
!2313 = !DILocation(line: 1039, column: 5, scope: !2300, atomGroup: 5, atomRank: 1)
!2314 = !DISubprogram(name: "BtlCharApi_GetPromptButtons", scope: !157, file: !157, line: 120, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2315 = distinct !DISubprogram(name: "BtlAiSense_CheckAct10", scope: !157, file: !157, line: 1044, type: !1473, scopeLine: 1044, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2316, keyInstructions: true)
!2316 = !{!2317, !2318, !2319, !2320}
!2317 = !DILocalVariable(name: "s", arg: 1, scope: !2315, file: !157, line: 1044, type: !27)
!2318 = !DILocalVariable(name: "st", scope: !2315, file: !157, line: 1045, type: !861)
!2319 = !DILocalVariable(name: "e", scope: !2315, file: !157, line: 1046, type: !5)
!2320 = !DILocalVariable(name: "m", scope: !2315, file: !157, line: 1047, type: !380)
!2321 = !DILocation(line: 0, scope: !2315)
!2322 = !DILocation(line: 1045, column: 43, scope: !2315, atomGroup: 1, atomRank: 3)
!2323 = !DILocation(line: 1045, column: 39, scope: !2315, atomGroup: 1, atomRank: 2)
!2324 = !DILocation(line: 1047, column: 40, scope: !2315, atomGroup: 3, atomRank: 3)
!2325 = !DILocation(line: 1047, column: 36, scope: !2315, atomGroup: 3, atomRank: 2)
!2326 = !DILocation(line: 1049, column: 16, scope: !2327)
!2327 = distinct !DILexicalBlock(scope: !2315, file: !157, line: 1049, column: 9)
!2328 = !DILocation(line: 1049, column: 22, scope: !2327, atomGroup: 4, atomRank: 2)
!2329 = !DILocation(line: 1049, column: 27, scope: !2327, atomGroup: 4, atomRank: 1)
!2330 = !DILocation(line: 1046, column: 45, scope: !2315)
!2331 = !DILocation(line: 1046, column: 37, scope: !2315, atomGroup: 2, atomRank: 2)
!2332 = !DILocation(line: 1049, column: 33, scope: !2327)
!2333 = !DILocation(line: 1049, column: 36, scope: !2327, atomGroup: 5, atomRank: 2)
!2334 = !DILocation(line: 1049, column: 27, scope: !2327, atomGroup: 5, atomRank: 1)
!2335 = !DILocation(line: 1052, column: 13, scope: !2336)
!2336 = distinct !DILexicalBlock(scope: !2315, file: !157, line: 1052, column: 9)
!2337 = !DILocation(line: 1052, column: 19, scope: !2336)
!2338 = !DILocation(line: 1052, column: 37, scope: !2336)
!2339 = !DILocation(line: 1052, column: 45, scope: !2336)
!2340 = !DILocation(line: 1052, column: 35, scope: !2336, atomGroup: 7, atomRank: 2)
!2341 = !DILocation(line: 1052, column: 35, scope: !2336, atomGroup: 7, atomRank: 1)
!2342 = !DILocation(line: 1053, column: 28, scope: !2343)
!2343 = distinct !DILexicalBlock(scope: !2344, file: !157, line: 1053, column: 13)
!2344 = distinct !DILexicalBlock(scope: !2336, file: !157, line: 1052, column: 51)
!2345 = !DILocation(line: 1053, column: 26, scope: !2343, atomGroup: 8, atomRank: 2)
!2346 = !DILocation(line: 1053, column: 26, scope: !2343, atomGroup: 8, atomRank: 1)
!2347 = !DILocation(line: 1057, column: 5, scope: !2315, atomGroup: 10, atomRank: 1)
!2348 = !DILocation(line: 1058, column: 1, scope: !2315, atomGroup: 11, atomRank: 1)
!2349 = distinct !DISubprogram(name: "BtlAiSense_Basic", scope: !157, file: !157, line: 1061, type: !1473, scopeLine: 1061, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2350, keyInstructions: true)
!2350 = !{!2351, !2352, !2353, !2354, !2355, !2356, !2357, !2358, !2359}
!2351 = !DILocalVariable(name: "s", arg: 1, scope: !2349, file: !157, line: 1061, type: !27)
!2352 = !DILocalVariable(name: "st", scope: !2349, file: !157, line: 1062, type: !861)
!2353 = !DILocalVariable(name: "m", scope: !2349, file: !157, line: 1063, type: !380)
!2354 = !DILocalVariable(name: "act", scope: !2349, file: !157, line: 1064, type: !181)
!2355 = !DILocalVariable(name: "seq", scope: !2349, file: !157, line: 1065, type: !11)
!2356 = !DILocalVariable(name: "ratio", scope: !2349, file: !157, line: 1066, type: !65)
!2357 = !DILocalVariable(name: "tbl", scope: !2349, file: !157, line: 1067, type: !1080)
!2358 = !DILocalVariable(name: "cls", scope: !2349, file: !157, line: 1068, type: !11)
!2359 = !DILocalVariable(name: "r", scope: !2349, file: !157, line: 1069, type: !11)
!2360 = !DILocation(line: 0, scope: !2349)
!2361 = !DILocation(line: 1062, column: 43, scope: !2349, atomGroup: 1, atomRank: 3)
!2362 = !DILocation(line: 1062, column: 39, scope: !2349, atomGroup: 1, atomRank: 2)
!2363 = !DILocation(line: 1063, column: 40, scope: !2349, atomGroup: 2, atomRank: 3)
!2364 = !DILocation(line: 1063, column: 36, scope: !2349, atomGroup: 2, atomRank: 2)
!2365 = !DILocation(line: 1064, column: 41, scope: !2349, atomGroup: 3, atomRank: 3)
!2366 = !DILocation(line: 1064, column: 37, scope: !2349, atomGroup: 3, atomRank: 2)
!2367 = !DILocation(line: 1065, column: 15, scope: !2349, atomGroup: 4, atomRank: 2)
!2368 = !DILocation(line: 1066, column: 39, scope: !2349)
!2369 = !DILocation(line: 1066, column: 22, scope: !2349)
!2370 = !DILocation(line: 1066, column: 17, scope: !2349)
!2371 = !DILocation(line: 1066, column: 45, scope: !2349, atomGroup: 5, atomRank: 2)
!2372 = !DILocation(line: 1067, column: 40, scope: !2349)
!2373 = !DILocation(line: 1067, column: 48, scope: !2349)
!2374 = !DILocation(line: 1067, column: 54, scope: !2349)
!2375 = !DILocation(line: 1067, column: 54, scope: !2349, atomGroup: 6, atomRank: 2)
!2376 = !DILocation(line: 1068, column: 20, scope: !2349)
!2377 = !DILocation(line: 1068, column: 55, scope: !2349)
!2378 = !DILocation(line: 1068, column: 31, scope: !2349)
!2379 = !DILocation(line: 1068, column: 15, scope: !2349)
!2380 = !DILocation(line: 1068, column: 15, scope: !2349, atomGroup: 7, atomRank: 3)
!2381 = !DILocation(line: 1071, column: 13, scope: !2382, atomGroup: 8, atomRank: 1)
!2382 = distinct !DILexicalBlock(scope: !2349, file: !157, line: 1071, column: 9)
!2383 = !DILocation(line: 1075, column: 5, scope: !2384)
!2384 = distinct !DILexicalBlock(scope: !2385, file: !157, line: 1073, column: 26)
!2385 = distinct !DILexicalBlock(scope: !2382, file: !157, line: 1073, column: 16)
!2386 = !DILocation(line: 0, scope: !2382)
!2387 = !DILocation(line: 1076, column: 35, scope: !2388)
!2388 = distinct !DILexicalBlock(scope: !2349, file: !157, line: 1076, column: 9)
!2389 = !DILocation(line: 1076, column: 10, scope: !2388)
!2390 = !DILocation(line: 1076, column: 10, scope: !2388, atomGroup: 12, atomRank: 2)
!2391 = !DILocation(line: 1076, column: 9, scope: !2388, atomGroup: 12, atomRank: 1)
!2392 = !DILocation(line: 1077, column: 19, scope: !2393)
!2393 = distinct !DILexicalBlock(scope: !2388, file: !157, line: 1076, column: 42)
!2394 = !DILocation(line: 1077, column: 19, scope: !2393, atomGroup: 13, atomRank: 2)
!2395 = !DILocation(line: 1077, column: 19, scope: !2393, atomGroup: 13, atomRank: 1)
!2396 = !DILocation(line: 1078, column: 5, scope: !2393)
!2397 = !DILocation(line: 1079, column: 9, scope: !2398)
!2398 = distinct !DILexicalBlock(scope: !2349, file: !157, line: 1079, column: 9)
!2399 = !DILocation(line: 1079, column: 46, scope: !2398)
!2400 = !DILocation(line: 1079, column: 22, scope: !2398)
!2401 = !DILocation(line: 1079, column: 52, scope: !2398)
!2402 = !DILocation(line: 1079, column: 20, scope: !2398)
!2403 = !DILocation(line: 1079, column: 70, scope: !2398)
!2404 = !DILocation(line: 1079, column: 78, scope: !2398)
!2405 = !DILocation(line: 1079, column: 68, scope: !2398, atomGroup: 14, atomRank: 2)
!2406 = !DILocation(line: 1079, column: 68, scope: !2398, atomGroup: 14, atomRank: 1)
!2407 = !DILocation(line: 1080, column: 19, scope: !2408)
!2408 = distinct !DILexicalBlock(scope: !2398, file: !157, line: 1079, column: 84)
!2409 = !DILocation(line: 1080, column: 19, scope: !2408, atomGroup: 15, atomRank: 2)
!2410 = !DILocation(line: 1081, column: 5, scope: !2408)
!2411 = !DILocation(line: 1081, column: 16, scope: !2412)
!2412 = distinct !DILexicalBlock(scope: !2398, file: !157, line: 1081, column: 16)
!2413 = !DILocation(line: 1081, column: 53, scope: !2412)
!2414 = !DILocation(line: 1081, column: 29, scope: !2412)
!2415 = !DILocation(line: 1081, column: 59, scope: !2412)
!2416 = !DILocation(line: 1081, column: 27, scope: !2412)
!2417 = !DILocation(line: 1081, column: 77, scope: !2412)
!2418 = !DILocation(line: 1081, column: 85, scope: !2412)
!2419 = !DILocation(line: 1081, column: 75, scope: !2412, atomGroup: 16, atomRank: 2)
!2420 = !DILocation(line: 0, scope: !2412)
!2421 = !DILocation(line: 1081, column: 75, scope: !2412, atomGroup: 16, atomRank: 1)
!2422 = !DILocation(line: 1082, column: 19, scope: !2423, atomGroup: 17, atomRank: 2)
!2423 = distinct !DILexicalBlock(scope: !2412, file: !157, line: 1081, column: 91)
!2424 = !DILocation(line: 1083, column: 5, scope: !2423)
!2425 = !DILocation(line: 1084, column: 19, scope: !2426, atomGroup: 18, atomRank: 2)
!2426 = distinct !DILexicalBlock(scope: !2412, file: !157, line: 1083, column: 12)
!2427 = !DILocation(line: 0, scope: !2398)
!2428 = !DILocation(line: 1086, column: 9, scope: !2349)
!2429 = !DILocation(line: 1086, column: 15, scope: !2349)
!2430 = !DILocation(line: 1086, column: 15, scope: !2349, atomGroup: 19, atomRank: 2)
!2431 = !DILocation(line: 1086, column: 15, scope: !2349, atomGroup: 19, atomRank: 1)
!2432 = !DILocation(line: 1087, column: 9, scope: !2433)
!2433 = distinct !DILexicalBlock(scope: !2349, file: !157, line: 1087, column: 9)
!2434 = !DILocation(line: 1087, column: 9, scope: !2433, atomGroup: 20, atomRank: 2)
!2435 = !DILocation(line: 1087, column: 40, scope: !2433, atomGroup: 20, atomRank: 1)
!2436 = !DILocation(line: 1087, column: 48, scope: !2433)
!2437 = !DILocation(line: 1087, column: 54, scope: !2433)
!2438 = !DILocation(line: 1087, column: 54, scope: !2433, atomGroup: 21, atomRank: 2)
!2439 = !DILocation(line: 1087, column: 40, scope: !2433, atomGroup: 21, atomRank: 1)
!2440 = !DILocation(line: 1088, column: 19, scope: !2441)
!2441 = distinct !DILexicalBlock(scope: !2433, file: !157, line: 1087, column: 63)
!2442 = !DILocation(line: 1088, column: 19, scope: !2441, atomGroup: 22, atomRank: 2)
!2443 = !DILocation(line: 1088, column: 19, scope: !2441, atomGroup: 22, atomRank: 1)
!2444 = !DILocation(line: 1089, column: 5, scope: !2441)
!2445 = !DILocation(line: 1090, column: 15, scope: !2446)
!2446 = distinct !DILexicalBlock(scope: !2349, file: !157, line: 1090, column: 9)
!2447 = !DILocation(line: 1090, column: 31, scope: !2446, atomGroup: 23, atomRank: 2)
!2448 = !DILocation(line: 1090, column: 31, scope: !2446, atomGroup: 23, atomRank: 1)
!2449 = !DILocation(line: 1091, column: 19, scope: !2450)
!2450 = distinct !DILexicalBlock(scope: !2446, file: !157, line: 1090, column: 48)
!2451 = !DILocation(line: 1091, column: 19, scope: !2450, atomGroup: 24, atomRank: 2)
!2452 = !DILocation(line: 1092, column: 5, scope: !2450)
!2453 = !DILocation(line: 1092, column: 38, scope: !2454, atomGroup: 25, atomRank: 2)
!2454 = distinct !DILexicalBlock(scope: !2446, file: !157, line: 1092, column: 16)
!2455 = !DILocation(line: 1092, column: 38, scope: !2454, atomGroup: 25, atomRank: 1)
!2456 = !DILocation(line: 1093, column: 19, scope: !2457)
!2457 = distinct !DILexicalBlock(scope: !2454, file: !157, line: 1092, column: 55)
!2458 = !DILocation(line: 1093, column: 19, scope: !2457, atomGroup: 26, atomRank: 2)
!2459 = !DILocation(line: 1094, column: 5, scope: !2457)
!2460 = !DILocation(line: 1094, column: 38, scope: !2461, atomGroup: 27, atomRank: 2)
!2461 = distinct !DILexicalBlock(scope: !2454, file: !157, line: 1094, column: 16)
!2462 = !DILocation(line: 0, scope: !2461)
!2463 = !DILocation(line: 1094, column: 38, scope: !2461, atomGroup: 27, atomRank: 1)
!2464 = !DILocation(line: 1095, column: 19, scope: !2465, atomGroup: 28, atomRank: 2)
!2465 = distinct !DILexicalBlock(scope: !2461, file: !157, line: 1094, column: 55)
!2466 = !DILocation(line: 1096, column: 5, scope: !2465)
!2467 = !DILocation(line: 1097, column: 19, scope: !2468, atomGroup: 29, atomRank: 2)
!2468 = distinct !DILexicalBlock(scope: !2461, file: !157, line: 1096, column: 12)
!2469 = !DILocation(line: 0, scope: !2446)
!2470 = !DILocation(line: 1099, column: 9, scope: !2471)
!2471 = distinct !DILexicalBlock(scope: !2349, file: !157, line: 1099, column: 9)
!2472 = !DILocation(line: 1099, column: 9, scope: !2471, atomGroup: 30, atomRank: 2)
!2473 = !DILocation(line: 1099, column: 9, scope: !2471, atomGroup: 30, atomRank: 1)
!2474 = !DILocation(line: 1100, column: 19, scope: !2475)
!2475 = distinct !DILexicalBlock(scope: !2471, file: !157, line: 1099, column: 35)
!2476 = !DILocation(line: 1100, column: 19, scope: !2475, atomGroup: 31, atomRank: 2)
!2477 = !DILocation(line: 1100, column: 19, scope: !2475, atomGroup: 31, atomRank: 1)
!2478 = !DILocation(line: 1101, column: 5, scope: !2475)
!2479 = !DILocation(line: 1102, column: 9, scope: !2480)
!2480 = distinct !DILexicalBlock(scope: !2349, file: !157, line: 1102, column: 9)
!2481 = !DILocation(line: 1102, column: 9, scope: !2480, atomGroup: 32, atomRank: 2)
!2482 = !DILocation(line: 1102, column: 9, scope: !2480, atomGroup: 32, atomRank: 1)
!2483 = !DILocation(line: 1103, column: 19, scope: !2484)
!2484 = distinct !DILexicalBlock(scope: !2480, file: !157, line: 1102, column: 35)
!2485 = !DILocation(line: 1103, column: 19, scope: !2484, atomGroup: 33, atomRank: 2)
!2486 = !DILocation(line: 1103, column: 19, scope: !2484, atomGroup: 33, atomRank: 1)
!2487 = !DILocation(line: 1104, column: 5, scope: !2484)
!2488 = !DILocation(line: 1105, column: 9, scope: !2489)
!2489 = distinct !DILexicalBlock(scope: !2349, file: !157, line: 1105, column: 9)
!2490 = !DILocation(line: 1105, column: 9, scope: !2489, atomGroup: 34, atomRank: 2)
!2491 = !DILocation(line: 1105, column: 9, scope: !2489, atomGroup: 34, atomRank: 1)
!2492 = !DILocation(line: 1106, column: 19, scope: !2493)
!2493 = distinct !DILexicalBlock(scope: !2489, file: !157, line: 1105, column: 35)
!2494 = !DILocation(line: 1106, column: 19, scope: !2493, atomGroup: 35, atomRank: 2)
!2495 = !DILocation(line: 1106, column: 19, scope: !2493, atomGroup: 35, atomRank: 1)
!2496 = !DILocation(line: 1107, column: 5, scope: !2493)
!2497 = !DILocation(line: 0, scope: !2113, inlinedAt: !2498)
!2498 = distinct !DILocation(line: 1108, column: 9, scope: !2499)
!2499 = distinct !DILexicalBlock(scope: !2349, file: !157, line: 1108, column: 9)
!2500 = !DILocation(line: 946, column: 42, scope: !2118, inlinedAt: !2498)
!2501 = !DILocation(line: 946, column: 9, scope: !2118, inlinedAt: !2498)
!2502 = !DILocation(line: 946, column: 48, scope: !2118, inlinedAt: !2498, atomGroup: 1, atomRank: 2)
!2503 = !DILocation(line: 1108, column: 9, scope: !2499, atomGroup: 36, atomRank: 1)
!2504 = !DILocation(line: 1109, column: 19, scope: !2505)
!2505 = distinct !DILexicalBlock(scope: !2499, file: !157, line: 1108, column: 35)
!2506 = !DILocation(line: 1109, column: 19, scope: !2505, atomGroup: 37, atomRank: 2)
!2507 = !DILocation(line: 1109, column: 19, scope: !2505, atomGroup: 37, atomRank: 1)
!2508 = !DILocation(line: 1110, column: 5, scope: !2505)
!2509 = !DILocation(line: 0, scope: !2123, inlinedAt: !2510)
!2510 = distinct !DILocation(line: 1111, column: 9, scope: !2511)
!2511 = distinct !DILexicalBlock(scope: !2349, file: !157, line: 1111, column: 9)
!2512 = !DILocation(line: 954, column: 53, scope: !2123, inlinedAt: !2510)
!2513 = !DILocation(line: 954, column: 38, scope: !2123, inlinedAt: !2510)
!2514 = !DILocation(line: 954, column: 12, scope: !2123, inlinedAt: !2510)
!2515 = !DILocation(line: 954, column: 61, scope: !2123, inlinedAt: !2510, atomGroup: 1, atomRank: 3)
!2516 = !DILocation(line: 1111, column: 9, scope: !2511, atomGroup: 38, atomRank: 1)
!2517 = !DILocation(line: 1112, column: 19, scope: !2518)
!2518 = distinct !DILexicalBlock(scope: !2511, file: !157, line: 1111, column: 35)
!2519 = !DILocation(line: 1112, column: 19, scope: !2518, atomGroup: 39, atomRank: 2)
!2520 = !DILocation(line: 1112, column: 19, scope: !2518, atomGroup: 39, atomRank: 1)
!2521 = !DILocation(line: 1113, column: 5, scope: !2518)
!2522 = !DILocation(line: 1114, column: 13, scope: !2523, atomGroup: 40, atomRank: 2)
!2523 = distinct !DILexicalBlock(scope: !2349, file: !157, line: 1114, column: 9)
!2524 = !DILocation(line: 1114, column: 13, scope: !2523, atomGroup: 40, atomRank: 1)
!2525 = !DILocation(line: 1115, column: 19, scope: !2526)
!2526 = distinct !DILexicalBlock(scope: !2523, file: !157, line: 1114, column: 22)
!2527 = !DILocation(line: 1115, column: 19, scope: !2526, atomGroup: 41, atomRank: 2)
!2528 = !DILocation(line: 1115, column: 19, scope: !2526, atomGroup: 41, atomRank: 1)
!2529 = !DILocation(line: 1116, column: 5, scope: !2526)
!2530 = !DILocation(line: 1117, column: 34, scope: !2531)
!2531 = distinct !DILexicalBlock(scope: !2349, file: !157, line: 1117, column: 9)
!2532 = !DILocation(line: 1117, column: 9, scope: !2531)
!2533 = !DILocation(line: 1117, column: 9, scope: !2531, atomGroup: 42, atomRank: 2)
!2534 = !DILocation(line: 1117, column: 9, scope: !2531, atomGroup: 42, atomRank: 1)
!2535 = !DILocation(line: 1118, column: 19, scope: !2536)
!2536 = distinct !DILexicalBlock(scope: !2531, file: !157, line: 1117, column: 41)
!2537 = !DILocation(line: 1118, column: 19, scope: !2536, atomGroup: 43, atomRank: 2)
!2538 = !DILocation(line: 1118, column: 19, scope: !2536, atomGroup: 43, atomRank: 1)
!2539 = !DILocation(line: 1119, column: 5, scope: !2536)
!2540 = !DILocation(line: 1120, column: 14, scope: !2541)
!2541 = distinct !DILexicalBlock(scope: !2349, file: !157, line: 1120, column: 9)
!2542 = !DILocation(line: 1120, column: 20, scope: !2541)
!2543 = !DILocation(line: 1120, column: 20, scope: !2541, atomGroup: 44, atomRank: 2)
!2544 = !DILocation(line: 1120, column: 20, scope: !2541, atomGroup: 44, atomRank: 1)
!2545 = !DILocation(line: 1121, column: 19, scope: !2546)
!2546 = distinct !DILexicalBlock(scope: !2541, file: !157, line: 1120, column: 28)
!2547 = !DILocation(line: 1121, column: 19, scope: !2546, atomGroup: 45, atomRank: 2)
!2548 = !DILocation(line: 1121, column: 19, scope: !2546, atomGroup: 45, atomRank: 1)
!2549 = !DILocation(line: 1122, column: 5, scope: !2546)
!2550 = !DILocation(line: 1123, column: 9, scope: !2551)
!2551 = distinct !DILexicalBlock(scope: !2349, file: !157, line: 1123, column: 9)
!2552 = !DILocation(line: 1123, column: 9, scope: !2551, atomGroup: 46, atomRank: 2)
!2553 = !DILocation(line: 1123, column: 9, scope: !2551, atomGroup: 46, atomRank: 1)
!2554 = !DILocation(line: 1124, column: 19, scope: !2555)
!2555 = distinct !DILexicalBlock(scope: !2551, file: !157, line: 1123, column: 35)
!2556 = !DILocation(line: 1124, column: 19, scope: !2555, atomGroup: 47, atomRank: 2)
!2557 = !DILocation(line: 1124, column: 19, scope: !2555, atomGroup: 47, atomRank: 1)
!2558 = !DILocation(line: 1125, column: 5, scope: !2555)
!2559 = !DILocation(line: 0, scope: !2300, inlinedAt: !2560)
!2560 = distinct !DILocation(line: 1126, column: 9, scope: !2561)
!2561 = distinct !DILexicalBlock(scope: !2349, file: !157, line: 1126, column: 9)
!2562 = !DILocation(line: 1034, column: 46, scope: !2300, inlinedAt: !2560)
!2563 = !DILocation(line: 1034, column: 15, scope: !2300, inlinedAt: !2560)
!2564 = !DILocation(line: 1034, column: 52, scope: !2300, inlinedAt: !2560, atomGroup: 1, atomRank: 3)
!2565 = !DILocation(line: 1036, column: 15, scope: !2309, inlinedAt: !2560)
!2566 = !DILocation(line: 1036, column: 21, scope: !2309, inlinedAt: !2560)
!2567 = !DILocation(line: 1036, column: 21, scope: !2309, inlinedAt: !2560, atomGroup: 2, atomRank: 2)
!2568 = !DILocation(line: 1126, column: 9, scope: !2561, atomGroup: 48, atomRank: 2)
!2569 = !DILocation(line: 1126, column: 9, scope: !2561, atomGroup: 48, atomRank: 1)
!2570 = !DILocation(line: 1127, column: 19, scope: !2571)
!2571 = distinct !DILexicalBlock(scope: !2561, file: !157, line: 1126, column: 36)
!2572 = !DILocation(line: 1127, column: 19, scope: !2571, atomGroup: 49, atomRank: 2)
!2573 = !DILocation(line: 1127, column: 19, scope: !2571, atomGroup: 49, atomRank: 1)
!2574 = !DILocation(line: 1128, column: 5, scope: !2571)
!2575 = !DILocation(line: 0, scope: !2315, inlinedAt: !2576)
!2576 = distinct !DILocation(line: 1129, column: 9, scope: !2349)
!2577 = !DILocation(line: 1049, column: 16, scope: !2327, inlinedAt: !2576)
!2578 = !DILocation(line: 1049, column: 22, scope: !2327, inlinedAt: !2576, atomGroup: 4, atomRank: 2)
!2579 = !DILocation(line: 1049, column: 27, scope: !2327, inlinedAt: !2576, atomGroup: 4, atomRank: 1)
!2580 = !DILocation(line: 1046, column: 45, scope: !2315, inlinedAt: !2576)
!2581 = !DILocation(line: 1046, column: 37, scope: !2315, inlinedAt: !2576, atomGroup: 2, atomRank: 2)
!2582 = !DILocation(line: 1049, column: 33, scope: !2327, inlinedAt: !2576)
!2583 = !DILocation(line: 1049, column: 36, scope: !2327, inlinedAt: !2576, atomGroup: 5, atomRank: 2)
!2584 = !DILocation(line: 1049, column: 27, scope: !2327, inlinedAt: !2576, atomGroup: 5, atomRank: 1)
!2585 = !DILocation(line: 1052, column: 13, scope: !2336, inlinedAt: !2576)
!2586 = !DILocation(line: 1052, column: 19, scope: !2336, inlinedAt: !2576)
!2587 = !DILocation(line: 1052, column: 37, scope: !2336, inlinedAt: !2576)
!2588 = !DILocation(line: 1052, column: 45, scope: !2336, inlinedAt: !2576)
!2589 = !DILocation(line: 1052, column: 35, scope: !2336, inlinedAt: !2576, atomGroup: 7, atomRank: 2)
!2590 = !DILocation(line: 1052, column: 35, scope: !2336, inlinedAt: !2576, atomGroup: 7, atomRank: 1)
!2591 = !DILocation(line: 1053, column: 28, scope: !2343, inlinedAt: !2576)
!2592 = !DILocation(line: 1053, column: 26, scope: !2343, inlinedAt: !2576, atomGroup: 8, atomRank: 2)
!2593 = !DILocation(line: 1053, column: 26, scope: !2343, inlinedAt: !2576, atomGroup: 8, atomRank: 1)
!2594 = !DILocation(line: 1132, column: 23, scope: !2595)
!2595 = distinct !DILexicalBlock(scope: !2596, file: !157, line: 1131, column: 21)
!2596 = distinct !DILexicalBlock(scope: !2597, file: !157, line: 1131, column: 13)
!2597 = distinct !DILexicalBlock(scope: !2598, file: !157, line: 1130, column: 16)
!2598 = distinct !DILexicalBlock(scope: !2349, file: !157, line: 1130, column: 9)
!2599 = !DILocation(line: 1132, column: 23, scope: !2595, atomGroup: 53, atomRank: 2)
!2600 = !DILocation(line: 1132, column: 23, scope: !2595, atomGroup: 53, atomRank: 1)
!2601 = !DILocation(line: 1133, column: 9, scope: !2595)
!2602 = !DILocation(line: 1134, column: 19, scope: !2597)
!2603 = !DILocation(line: 1134, column: 19, scope: !2597, atomGroup: 54, atomRank: 2)
!2604 = !DILocation(line: 1134, column: 19, scope: !2597, atomGroup: 54, atomRank: 1)
!2605 = !DILocation(line: 1135, column: 5, scope: !2597)
!2606 = !DILocation(line: 1136, column: 5, scope: !2349, atomGroup: 56, atomRank: 1)
!2607 = !DISubprogram(name: "BtlSeq_GetState", scope: !157, file: !157, line: 80, type: !2608, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2608 = !DISubroutineType(types: !2609)
!2609 = !{!11}
!2610 = !DISubprogram(name: "BtlCharApi_TestFlag05", scope: !157, file: !157, line: 91, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2611 = !DISubprogram(name: "BtlCharApi_IsInClashA", scope: !157, file: !157, line: 97, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2612 = distinct !DISubprogram(name: "BtlAiSense_NoteOppState", scope: !157, file: !157, line: 1140, type: !25, scopeLine: 1140, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2613, keyInstructions: true)
!2613 = !{!2614, !2615, !2616, !2617, !2618}
!2614 = !DILocalVariable(name: "s", arg: 1, scope: !2612, file: !157, line: 1140, type: !27)
!2615 = !DILocalVariable(name: "tbl", scope: !2612, file: !157, line: 1141, type: !1080)
!2616 = !DILocalVariable(name: "state", scope: !2612, file: !157, line: 1142, type: !48)
!2617 = !DILocalVariable(name: "cls", scope: !2612, file: !157, line: 1143, type: !1128)
!2618 = !DILocalVariable(name: "st", scope: !2612, file: !157, line: 1144, type: !861)
!2619 = !DILocation(line: 0, scope: !2612)
!2620 = !DILocation(line: 1146, column: 44, scope: !2612)
!2621 = !DILocation(line: 1146, column: 18, scope: !2612, atomGroup: 3, atomRank: 2)
!2622 = !DILocation(line: 1146, column: 103, scope: !2612)
!2623 = !DILocation(line: 1146, column: 86, scope: !2612)
!2624 = !DILocation(line: 1146, column: 64, scope: !2612, atomGroup: 4, atomRank: 2)
!2625 = !DILocation(line: 1147, column: 26, scope: !2626, atomGroup: 7, atomRank: 1)
!2626 = distinct !DILexicalBlock(scope: !2612, file: !157, line: 1147, column: 9)
!2627 = !DILocation(line: 1144, column: 43, scope: !2612, atomGroup: 2, atomRank: 3)
!2628 = !DILocation(line: 1144, column: 39, scope: !2612, atomGroup: 2, atomRank: 2)
!2629 = !DILocation(line: 1148, column: 13, scope: !2630)
!2630 = distinct !DILexicalBlock(scope: !2626, file: !157, line: 1147, column: 48)
!2631 = !DILocation(line: 1148, column: 19, scope: !2630)
!2632 = !DILocation(line: 1148, column: 19, scope: !2630, atomGroup: 9, atomRank: 2)
!2633 = !DILocation(line: 1148, column: 19, scope: !2630, atomGroup: 9, atomRank: 1)
!2634 = !DILocation(line: 1149, column: 5, scope: !2630)
!2635 = !DILocation(line: 1150, column: 1, scope: !2612, atomGroup: 10, atomRank: 1)
!2636 = distinct !DISubprogram(name: "BtlAiSense_IsBusy", scope: !157, file: !157, line: 1158, type: !1473, scopeLine: 1158, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2637, keyInstructions: true)
!2637 = !{!2638, !2639, !2640, !2641, !2642, !2643, !2644}
!2638 = !DILocalVariable(name: "s", arg: 1, scope: !2636, file: !157, line: 1158, type: !27)
!2639 = !DILocalVariable(name: "tbl", scope: !2636, file: !157, line: 1159, type: !137)
!2640 = !DILocalVariable(name: "state", scope: !2636, file: !157, line: 1160, type: !11)
!2641 = !DILocalVariable(name: "busy", scope: !2636, file: !157, line: 1161, type: !19)
!2642 = !DILocalVariable(name: "cls", scope: !2636, file: !157, line: 1162, type: !11)
!2643 = !DILocalVariable(name: "r", scope: !2636, file: !157, line: 1163, type: !11)
!2644 = !DILocalVariable(name: "st", scope: !2636, file: !157, line: 1164, type: !861)
!2645 = !DILocation(line: 0, scope: !2636)
!2646 = !DILocation(line: 1159, column: 96, scope: !2636)
!2647 = !DILocation(line: 1159, column: 104, scope: !2636)
!2648 = !DILocation(line: 1159, column: 110, scope: !2636)
!2649 = !DILocation(line: 1160, column: 41, scope: !2636)
!2650 = !DILocation(line: 1160, column: 17, scope: !2636, atomGroup: 2, atomRank: 2)
!2651 = !DILocation(line: 1161, column: 20, scope: !2636)
!2652 = !DILocation(line: 1161, column: 15, scope: !2636)
!2653 = !DILocation(line: 1161, column: 38, scope: !2636, atomGroup: 3, atomRank: 3)
!2654 = !DILocation(line: 1162, column: 24, scope: !2636)
!2655 = !DILocation(line: 1162, column: 19, scope: !2636)
!2656 = !DILocation(line: 1163, column: 39, scope: !2636)
!2657 = !DILocation(line: 1163, column: 13, scope: !2636, atomGroup: 5, atomRank: 2)
!2658 = !DILocation(line: 1164, column: 43, scope: !2636, atomGroup: 6, atomRank: 3)
!2659 = !DILocation(line: 1164, column: 39, scope: !2636, atomGroup: 6, atomRank: 2)
!2660 = !DILocation(line: 1166, column: 9, scope: !2661, atomGroup: 7, atomRank: 2)
!2661 = distinct !DILexicalBlock(scope: !2636, file: !157, line: 1166, column: 9)
!2662 = !DILocation(line: 1166, column: 9, scope: !2661, atomGroup: 7, atomRank: 1)
!2663 = !DILocation(line: 1162, column: 15, scope: !2636)
!2664 = !DILocation(line: 1162, column: 42, scope: !2636, atomGroup: 4, atomRank: 2)
!2665 = !DILocation(line: 1169, column: 18, scope: !2666, atomGroup: 9, atomRank: 2)
!2666 = distinct !DILexicalBlock(scope: !2636, file: !157, line: 1169, column: 9)
!2667 = !DILocation(line: 1169, column: 18, scope: !2666, atomGroup: 9, atomRank: 1)
!2668 = !DILocation(line: 1170, column: 15, scope: !2669, atomGroup: 10, atomRank: 2)
!2669 = distinct !DILexicalBlock(scope: !2670, file: !157, line: 1170, column: 13)
!2670 = distinct !DILexicalBlock(scope: !2666, file: !157, line: 1169, column: 23)
!2671 = !DILocation(line: 0, scope: !2670)
!2672 = !DILocation(line: 1170, column: 15, scope: !2669, atomGroup: 10, atomRank: 1)
!2673 = !DILocation(line: 1171, column: 27, scope: !2674, atomGroup: 11, atomRank: 1)
!2674 = distinct !DILexicalBlock(scope: !2669, file: !157, line: 1170, column: 21)
!2675 = !DILocation(line: 1172, column: 13, scope: !2674, atomGroup: 12, atomRank: 1)
!2676 = !DILocation(line: 1174, column: 13, scope: !2677)
!2677 = distinct !DILexicalBlock(scope: !2670, file: !157, line: 1174, column: 13)
!2678 = !DILocation(line: 1174, column: 29, scope: !2677, atomGroup: 14, atomRank: 2)
!2679 = !DILocation(line: 1174, column: 29, scope: !2677, atomGroup: 14, atomRank: 1)
!2680 = !DILocation(line: 1180, column: 1, scope: !2636, atomGroup: 18, atomRank: 1)
!2681 = !DISubprogram(name: "BtlCharApi_CheckUnkCAC", scope: !157, file: !157, line: 87, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2682 = distinct !DISubprogram(name: "BtlAiSense_CheckBit49", scope: !157, file: !157, line: 1183, type: !1473, scopeLine: 1183, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2683, keyInstructions: true)
!2683 = !{!2684, !2685, !2686, !2687, !2688}
!2684 = !DILocalVariable(name: "s", arg: 1, scope: !2682, file: !157, line: 1183, type: !27)
!2685 = !DILocalVariable(name: "tbl", scope: !2682, file: !157, line: 1184, type: !1080)
!2686 = !DILocalVariable(name: "cls", scope: !2682, file: !157, line: 1185, type: !11)
!2687 = !DILocalVariable(name: "act", scope: !2682, file: !157, line: 1186, type: !181)
!2688 = !DILocalVariable(name: "e", scope: !2682, file: !157, line: 1187, type: !5)
!2689 = !DILocation(line: 0, scope: !2682)
!2690 = !DILocation(line: 1184, column: 40, scope: !2682)
!2691 = !DILocation(line: 1184, column: 48, scope: !2682)
!2692 = !DILocation(line: 1184, column: 54, scope: !2682)
!2693 = !DILocation(line: 1184, column: 54, scope: !2682, atomGroup: 1, atomRank: 2)
!2694 = !DILocation(line: 1185, column: 20, scope: !2682)
!2695 = !DILocation(line: 1185, column: 55, scope: !2682)
!2696 = !DILocation(line: 1185, column: 31, scope: !2682)
!2697 = !DILocation(line: 1185, column: 15, scope: !2682)
!2698 = !DILocation(line: 1185, column: 15, scope: !2682, atomGroup: 2, atomRank: 3)
!2699 = !DILocation(line: 1187, column: 45, scope: !2682)
!2700 = !DILocation(line: 1187, column: 37, scope: !2682, atomGroup: 4, atomRank: 2)
!2701 = !DILocation(line: 1189, column: 13, scope: !2702, atomGroup: 5, atomRank: 2)
!2702 = distinct !DILexicalBlock(scope: !2682, file: !157, line: 1189, column: 9)
!2703 = !DILocation(line: 1189, column: 13, scope: !2702, atomGroup: 5, atomRank: 1)
!2704 = !DILocation(line: 1186, column: 41, scope: !2682, atomGroup: 3, atomRank: 3)
!2705 = !DILocation(line: 1186, column: 37, scope: !2682, atomGroup: 3, atomRank: 2)
!2706 = !DILocation(line: 1190, column: 18, scope: !2707)
!2707 = distinct !DILexicalBlock(scope: !2708, file: !157, line: 1190, column: 13)
!2708 = distinct !DILexicalBlock(scope: !2702, file: !157, line: 1189, column: 19)
!2709 = !DILocation(line: 1190, column: 24, scope: !2707, atomGroup: 6, atomRank: 2)
!2710 = !DILocation(line: 1190, column: 24, scope: !2707, atomGroup: 6, atomRank: 1)
!2711 = !DILocation(line: 1193, column: 19, scope: !2708)
!2712 = !DILocation(line: 1193, column: 22, scope: !2708, atomGroup: 8, atomRank: 3)
!2713 = !DILocation(line: 1193, column: 22, scope: !2708, atomGroup: 8, atomRank: 2)
!2714 = !DILocation(line: 1193, column: 9, scope: !2708, atomGroup: 8, atomRank: 1)
!2715 = !DILocation(line: 1196, column: 1, scope: !2682, atomGroup: 10, atomRank: 1)
!2716 = distinct !DISubprogram(name: "BtlAiSense_CheckBit50", scope: !157, file: !157, line: 1199, type: !1473, scopeLine: 1199, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2717, keyInstructions: true)
!2717 = !{!2718, !2719}
!2718 = !DILocalVariable(name: "s", arg: 1, scope: !2716, file: !157, line: 1199, type: !27)
!2719 = !DILocalVariable(name: "e", scope: !2716, file: !157, line: 1200, type: !5)
!2720 = !DILocation(line: 0, scope: !2716)
!2721 = !DILocation(line: 1202, column: 36, scope: !2722)
!2722 = distinct !DILexicalBlock(scope: !2716, file: !157, line: 1202, column: 9)
!2723 = !DILocation(line: 1202, column: 9, scope: !2722)
!2724 = !DILocation(line: 1202, column: 9, scope: !2722, atomGroup: 2, atomRank: 2)
!2725 = !DILocation(line: 1202, column: 9, scope: !2722, atomGroup: 2, atomRank: 1)
!2726 = !DILocation(line: 1200, column: 45, scope: !2716)
!2727 = !DILocation(line: 1200, column: 37, scope: !2716, atomGroup: 1, atomRank: 2)
!2728 = !DILocation(line: 1203, column: 19, scope: !2729)
!2729 = distinct !DILexicalBlock(scope: !2722, file: !157, line: 1202, column: 43)
!2730 = !DILocation(line: 1203, column: 22, scope: !2729)
!2731 = !DILocation(line: 1203, column: 16, scope: !2729, atomGroup: 3, atomRank: 2)
!2732 = !DILocation(line: 1203, column: 9, scope: !2729, atomGroup: 3, atomRank: 1)
!2733 = !DILocation(line: 1206, column: 1, scope: !2716, atomGroup: 5, atomRank: 1)
!2734 = !DISubprogram(name: "BtlCharApi_GetStunTimer", scope: !157, file: !157, line: 119, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2735 = distinct !DISubprogram(name: "BtlAiSense_CheckBit51", scope: !157, file: !157, line: 1209, type: !1473, scopeLine: 1209, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2736, keyInstructions: true)
!2736 = !{!2737, !2738}
!2737 = !DILocalVariable(name: "s", arg: 1, scope: !2735, file: !157, line: 1209, type: !27)
!2738 = !DILocalVariable(name: "e", scope: !2735, file: !157, line: 1210, type: !5)
!2739 = !DILocation(line: 0, scope: !2735)
!2740 = !DILocation(line: 1212, column: 34, scope: !2741)
!2741 = distinct !DILexicalBlock(scope: !2735, file: !157, line: 1212, column: 9)
!2742 = !DILocation(line: 1212, column: 9, scope: !2741)
!2743 = !DILocation(line: 1212, column: 9, scope: !2741, atomGroup: 2, atomRank: 2)
!2744 = !DILocation(line: 1212, column: 9, scope: !2741, atomGroup: 2, atomRank: 1)
!2745 = !DILocation(line: 1210, column: 45, scope: !2735)
!2746 = !DILocation(line: 1210, column: 37, scope: !2735, atomGroup: 1, atomRank: 2)
!2747 = !DILocation(line: 1213, column: 19, scope: !2748)
!2748 = distinct !DILexicalBlock(scope: !2741, file: !157, line: 1212, column: 41)
!2749 = !DILocation(line: 1213, column: 22, scope: !2748)
!2750 = !DILocation(line: 1213, column: 16, scope: !2748, atomGroup: 3, atomRank: 2)
!2751 = !DILocation(line: 1213, column: 9, scope: !2748, atomGroup: 3, atomRank: 1)
!2752 = !DILocation(line: 1216, column: 1, scope: !2735, atomGroup: 5, atomRank: 1)
!2753 = !DISubprogram(name: "BtlCharApi_TestFlagBE", scope: !157, file: !157, line: 125, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2754 = distinct !DISubprogram(name: "BtlAiSense_CheckBit43", scope: !157, file: !157, line: 1219, type: !1473, scopeLine: 1219, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2755, keyInstructions: true)
!2755 = !{!2756, !2757, !2758, !2759}
!2756 = !DILocalVariable(name: "s", arg: 1, scope: !2754, file: !157, line: 1219, type: !27)
!2757 = !DILocalVariable(name: "w", scope: !2754, file: !157, line: 1220, type: !121)
!2758 = !DILocalVariable(name: "st", scope: !2754, file: !157, line: 1221, type: !861)
!2759 = !DILocalVariable(name: "other", scope: !2754, file: !157, line: 1222, type: !121)
!2760 = !DILocation(line: 0, scope: !2754)
!2761 = !DILocation(line: 1220, column: 38, scope: !2754)
!2762 = !DILocation(line: 1220, column: 13, scope: !2754, atomGroup: 1, atomRank: 2)
!2763 = !DILocation(line: 1225, column: 11, scope: !2764, atomGroup: 5, atomRank: 1)
!2764 = distinct !DILexicalBlock(scope: !2754, file: !157, line: 1225, column: 9)
!2765 = !DILocation(line: 1221, column: 43, scope: !2754, atomGroup: 2, atomRank: 3)
!2766 = !DILocation(line: 1221, column: 39, scope: !2754, atomGroup: 2, atomRank: 2)
!2767 = !DILocation(line: 1231, column: 13, scope: !2768)
!2768 = distinct !DILexicalBlock(scope: !2754, file: !157, line: 1231, column: 9)
!2769 = !DILocation(line: 1235, column: 1, scope: !2754, atomGroup: 12, atomRank: 1)
!2770 = distinct !DISubprogram(name: "BtlAiSense_CheckBit40", scope: !157, file: !157, line: 1240, type: !1473, scopeLine: 1240, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2771, keyInstructions: true)
!2771 = !{!2772, !2773, !2774, !2775, !2776, !2777, !2778, !2779, !2780}
!2772 = !DILocalVariable(name: "s", arg: 1, scope: !2770, file: !157, line: 1240, type: !27)
!2773 = !DILocalVariable(name: "st", scope: !2770, file: !157, line: 1241, type: !861)
!2774 = !DILocalVariable(name: "act", scope: !2770, file: !157, line: 1242, type: !181)
!2775 = !DILocalVariable(name: "e", scope: !2770, file: !157, line: 1243, type: !5)
!2776 = !DILocalVariable(name: "opp", scope: !2770, file: !157, line: 1244, type: !640)
!2777 = !DILocalVariable(name: "tbl", scope: !2770, file: !157, line: 1245, type: !1080)
!2778 = !DILocalVariable(name: "oppState", scope: !2770, file: !157, line: 1246, type: !11)
!2779 = !DILocalVariable(name: "cls", scope: !2770, file: !157, line: 1247, type: !11)
!2780 = !DILocalVariable(name: "w", scope: !2770, file: !157, line: 1248, type: !121)
!2781 = !DILocation(line: 0, scope: !2770)
!2782 = !DILocation(line: 1241, column: 43, scope: !2770, atomGroup: 1, atomRank: 3)
!2783 = !DILocation(line: 1241, column: 39, scope: !2770, atomGroup: 1, atomRank: 2)
!2784 = !DILocation(line: 1242, column: 41, scope: !2770, atomGroup: 2, atomRank: 3)
!2785 = !DILocation(line: 1242, column: 37, scope: !2770, atomGroup: 2, atomRank: 2)
!2786 = !DILocation(line: 1243, column: 45, scope: !2770)
!2787 = !DILocation(line: 1243, column: 37, scope: !2770, atomGroup: 3, atomRank: 2)
!2788 = !DILocation(line: 1244, column: 39, scope: !2770)
!2789 = !DILocation(line: 1244, column: 47, scope: !2770)
!2790 = !DILocation(line: 1244, column: 68, scope: !2770)
!2791 = !DILocation(line: 1244, column: 53, scope: !2770)
!2792 = !DILocation(line: 1244, column: 39, scope: !2770, atomGroup: 4, atomRank: 2)
!2793 = !DILocation(line: 1245, column: 48, scope: !2770)
!2794 = !DILocation(line: 1245, column: 54, scope: !2770)
!2795 = !DILocation(line: 1245, column: 54, scope: !2770, atomGroup: 5, atomRank: 2)
!2796 = !DILocation(line: 1246, column: 20, scope: !2770, atomGroup: 6, atomRank: 2)
!2797 = !DILocation(line: 1247, column: 20, scope: !2770)
!2798 = !DILocation(line: 1247, column: 15, scope: !2770)
!2799 = !DILocation(line: 1247, column: 15, scope: !2770, atomGroup: 7, atomRank: 3)
!2800 = !DILocation(line: 1247, column: 15, scope: !2770, atomGroup: 7, atomRank: 2)
!2801 = !DILocation(line: 1248, column: 38, scope: !2770)
!2802 = !DILocation(line: 1248, column: 13, scope: !2770, atomGroup: 8, atomRank: 2)
!2803 = !DILocation(line: 1250, column: 35, scope: !2804)
!2804 = distinct !DILexicalBlock(scope: !2770, file: !157, line: 1250, column: 9)
!2805 = !DILocation(line: 1250, column: 10, scope: !2804)
!2806 = !DILocation(line: 1250, column: 10, scope: !2804, atomGroup: 9, atomRank: 2)
!2807 = !DILocation(line: 1250, column: 9, scope: !2804, atomGroup: 9, atomRank: 1)
!2808 = !DILocation(line: 1251, column: 13, scope: !2809)
!2809 = distinct !DILexicalBlock(scope: !2804, file: !157, line: 1250, column: 42)
!2810 = !DILocation(line: 1251, column: 19, scope: !2809)
!2811 = !DILocation(line: 1251, column: 19, scope: !2809, atomGroup: 10, atomRank: 2)
!2812 = !DILocation(line: 1251, column: 19, scope: !2809, atomGroup: 10, atomRank: 1)
!2813 = !DILocation(line: 1252, column: 9, scope: !2809, atomGroup: 11, atomRank: 1)
!2814 = !DILocation(line: 1254, column: 38, scope: !2815)
!2815 = distinct !DILexicalBlock(scope: !2770, file: !157, line: 1254, column: 9)
!2816 = !DILocation(line: 1254, column: 10, scope: !2815)
!2817 = !DILocation(line: 1254, column: 10, scope: !2815, atomGroup: 12, atomRank: 2)
!2818 = !DILocation(line: 1254, column: 9, scope: !2815, atomGroup: 12, atomRank: 1)
!2819 = !DILocation(line: 1255, column: 13, scope: !2820)
!2820 = distinct !DILexicalBlock(scope: !2815, file: !157, line: 1254, column: 44)
!2821 = !DILocation(line: 1255, column: 19, scope: !2820)
!2822 = !DILocation(line: 1255, column: 19, scope: !2820, atomGroup: 13, atomRank: 2)
!2823 = !DILocation(line: 1255, column: 19, scope: !2820, atomGroup: 13, atomRank: 1)
!2824 = !DILocation(line: 1256, column: 9, scope: !2820, atomGroup: 14, atomRank: 1)
!2825 = !DILocation(line: 1258, column: 21, scope: !2826)
!2826 = distinct !DILexicalBlock(scope: !2770, file: !157, line: 1258, column: 9)
!2827 = !DILocation(line: 1258, column: 27, scope: !2826, atomGroup: 15, atomRank: 2)
!2828 = !DILocation(line: 1258, column: 9, scope: !2826, atomGroup: 15, atomRank: 1)
!2829 = !DILocation(line: 1259, column: 13, scope: !2830)
!2830 = distinct !DILexicalBlock(scope: !2826, file: !157, line: 1258, column: 33)
!2831 = !DILocation(line: 1259, column: 19, scope: !2830)
!2832 = !DILocation(line: 1259, column: 19, scope: !2830, atomGroup: 16, atomRank: 2)
!2833 = !DILocation(line: 1259, column: 19, scope: !2830, atomGroup: 16, atomRank: 1)
!2834 = !DILocation(line: 1260, column: 9, scope: !2830, atomGroup: 17, atomRank: 1)
!2835 = !DILocation(line: 1262, column: 13, scope: !2836)
!2836 = distinct !DILexicalBlock(scope: !2770, file: !157, line: 1262, column: 9)
!2837 = !DILocation(line: 1262, column: 13, scope: !2836, atomGroup: 18, atomRank: 2)
!2838 = !DILocation(line: 1262, column: 9, scope: !2836, atomGroup: 18, atomRank: 1)
!2839 = !DILocation(line: 1265, column: 13, scope: !2840)
!2840 = distinct !DILexicalBlock(scope: !2770, file: !157, line: 1265, column: 9)
!2841 = !DILocation(line: 1265, column: 19, scope: !2840)
!2842 = !DILocation(line: 1265, column: 19, scope: !2840, atomGroup: 20, atomRank: 2)
!2843 = !DILocation(line: 1265, column: 19, scope: !2840, atomGroup: 20, atomRank: 1)
!2844 = !DILocation(line: 1268, column: 19, scope: !2845)
!2845 = distinct !DILexicalBlock(scope: !2770, file: !157, line: 1268, column: 9)
!2846 = !DILocation(line: 1268, column: 19, scope: !2845, atomGroup: 22, atomRank: 2)
!2847 = !DILocation(line: 1268, column: 19, scope: !2845, atomGroup: 22, atomRank: 1)
!2848 = !DILocation(line: 1269, column: 17, scope: !2849)
!2849 = distinct !DILexicalBlock(scope: !2850, file: !157, line: 1269, column: 13)
!2850 = distinct !DILexicalBlock(scope: !2845, file: !157, line: 1268, column: 31)
!2851 = !DILocation(line: 1269, column: 27, scope: !2849, atomGroup: 23, atomRank: 2)
!2852 = !DILocation(line: 1269, column: 27, scope: !2849, atomGroup: 23, atomRank: 1)
!2853 = !DILocation(line: 1272, column: 19, scope: !2850, atomGroup: 25, atomRank: 2)
!2854 = !DILocation(line: 1272, column: 19, scope: !2850, atomGroup: 25, atomRank: 1)
!2855 = !DILocation(line: 1273, column: 5, scope: !2850)
!2856 = !DILocation(line: 1274, column: 14, scope: !2857)
!2857 = distinct !DILexicalBlock(scope: !2770, file: !157, line: 1274, column: 9)
!2858 = !DILocation(line: 1274, column: 20, scope: !2857, atomGroup: 26, atomRank: 2)
!2859 = !DILocation(line: 1274, column: 24, scope: !2857, atomGroup: 26, atomRank: 1)
!2860 = !DILocation(line: 1274, column: 30, scope: !2857)
!2861 = !DILocation(line: 1274, column: 33, scope: !2857, atomGroup: 27, atomRank: 2)
!2862 = !DILocation(line: 1274, column: 24, scope: !2857, atomGroup: 27, atomRank: 1)
!2863 = !DILocation(line: 1277, column: 5, scope: !2770, atomGroup: 29, atomRank: 1)
!2864 = !DILocation(line: 1278, column: 1, scope: !2770, atomGroup: 30, atomRank: 1)
!2865 = distinct !DISubprogram(name: "BtlAiSense_CheckBit41", scope: !157, file: !157, line: 1282, type: !1473, scopeLine: 1282, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2866, keyInstructions: true)
!2866 = !{!2867, !2868, !2869, !2870}
!2867 = !DILocalVariable(name: "s", arg: 1, scope: !2865, file: !157, line: 1282, type: !27)
!2868 = !DILocalVariable(name: "m", scope: !2865, file: !157, line: 1283, type: !380)
!2869 = !DILocalVariable(name: "act", scope: !2865, file: !157, line: 1284, type: !181)
!2870 = !DILocalVariable(name: "e", scope: !2865, file: !157, line: 1285, type: !5)
!2871 = !DILocation(line: 0, scope: !2865)
!2872 = !DILocation(line: 1284, column: 41, scope: !2865, atomGroup: 2, atomRank: 3)
!2873 = !DILocation(line: 1284, column: 37, scope: !2865, atomGroup: 2, atomRank: 2)
!2874 = !DILocation(line: 1285, column: 45, scope: !2865)
!2875 = !DILocation(line: 1285, column: 37, scope: !2865, atomGroup: 3, atomRank: 2)
!2876 = !DILocation(line: 1287, column: 39, scope: !2877)
!2877 = distinct !DILexicalBlock(scope: !2865, file: !157, line: 1287, column: 9)
!2878 = !DILocation(line: 1287, column: 47, scope: !2877)
!2879 = !DILocation(line: 1287, column: 68, scope: !2877)
!2880 = !DILocation(line: 1287, column: 53, scope: !2877)
!2881 = !DILocation(line: 1287, column: 38, scope: !2877)
!2882 = !DILocation(line: 1287, column: 10, scope: !2877)
!2883 = !DILocation(line: 1287, column: 10, scope: !2877, atomGroup: 4, atomRank: 2)
!2884 = !DILocation(line: 1287, column: 9, scope: !2877, atomGroup: 4, atomRank: 1)
!2885 = !DILocation(line: 1283, column: 40, scope: !2865, atomGroup: 1, atomRank: 3)
!2886 = !DILocation(line: 1283, column: 36, scope: !2865, atomGroup: 1, atomRank: 2)
!2887 = !DILocation(line: 1290, column: 9, scope: !2888)
!2888 = distinct !DILexicalBlock(scope: !2865, file: !157, line: 1290, column: 9)
!2889 = !DILocation(line: 1290, column: 22, scope: !2888)
!2890 = !DILocation(line: 1290, column: 30, scope: !2888)
!2891 = !DILocation(line: 1290, column: 20, scope: !2888, atomGroup: 6, atomRank: 2)
!2892 = !DILocation(line: 1290, column: 20, scope: !2888, atomGroup: 6, atomRank: 1)
!2893 = !DILocation(line: 1293, column: 14, scope: !2894)
!2894 = distinct !DILexicalBlock(scope: !2865, file: !157, line: 1293, column: 9)
!2895 = !DILocation(line: 1293, column: 20, scope: !2894, atomGroup: 8, atomRank: 2)
!2896 = !DILocation(line: 1293, column: 20, scope: !2894, atomGroup: 8, atomRank: 1)
!2897 = !DILocation(line: 1294, column: 16, scope: !2898)
!2898 = distinct !DILexicalBlock(scope: !2899, file: !157, line: 1294, column: 13)
!2899 = distinct !DILexicalBlock(scope: !2894, file: !157, line: 1293, column: 25)
!2900 = !DILocation(line: 1294, column: 19, scope: !2898, atomGroup: 9, atomRank: 1)
!2901 = !DILocation(line: 1304, column: 5, scope: !2865, atomGroup: 15, atomRank: 1)
!2902 = !DILocation(line: 1305, column: 1, scope: !2865, atomGroup: 16, atomRank: 1)
!2903 = distinct !DISubprogram(name: "BtlAiSense_CheckBit28", scope: !157, file: !157, line: 1309, type: !1473, scopeLine: 1309, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2904, keyInstructions: true)
!2904 = !{!2905, !2906, !2907, !2908, !2909}
!2905 = !DILocalVariable(name: "s", arg: 1, scope: !2903, file: !157, line: 1309, type: !27)
!2906 = !DILocalVariable(name: "tbl", scope: !2903, file: !157, line: 1310, type: !1080)
!2907 = !DILocalVariable(name: "state", scope: !2903, file: !157, line: 1311, type: !48)
!2908 = !DILocalVariable(name: "cls", scope: !2903, file: !157, line: 1312, type: !1128)
!2909 = !DILocalVariable(name: "st", scope: !2903, file: !157, line: 1313, type: !861)
!2910 = !DILocation(line: 0, scope: !2903)
!2911 = !DILocation(line: 1310, column: 40, scope: !2903)
!2912 = !DILocation(line: 1310, column: 48, scope: !2903)
!2913 = !DILocation(line: 1310, column: 54, scope: !2903)
!2914 = !DILocation(line: 1310, column: 54, scope: !2903, atomGroup: 1, atomRank: 2)
!2915 = !DILocation(line: 1313, column: 43, scope: !2903, atomGroup: 2, atomRank: 3)
!2916 = !DILocation(line: 1313, column: 39, scope: !2903, atomGroup: 2, atomRank: 2)
!2917 = !DILocation(line: 1315, column: 44, scope: !2903)
!2918 = !DILocation(line: 1315, column: 18, scope: !2903, atomGroup: 3, atomRank: 2)
!2919 = !DILocation(line: 1315, column: 103, scope: !2903)
!2920 = !DILocation(line: 1315, column: 86, scope: !2903)
!2921 = !DILocation(line: 1315, column: 64, scope: !2903, atomGroup: 4, atomRank: 2)
!2922 = !DILocation(line: 1315, column: 192, scope: !2903)
!2923 = !DILocation(line: 1315, column: 227, scope: !2903)
!2924 = !DILocation(line: 1315, column: 227, scope: !2903, atomGroup: 6, atomRank: 2)
!2925 = !DILocation(line: 1316, column: 15, scope: !2926)
!2926 = distinct !DILexicalBlock(scope: !2903, file: !157, line: 1316, column: 9)
!2927 = !DILocation(line: 1316, column: 21, scope: !2926)
!2928 = !DILocation(line: 1316, column: 21, scope: !2926, atomGroup: 7, atomRank: 2)
!2929 = !DILocation(line: 1316, column: 9, scope: !2926, atomGroup: 7, atomRank: 1)
!2930 = !DILocation(line: 1315, column: 123, scope: !2903)
!2931 = !DILocation(line: 1315, column: 123, scope: !2903, atomGroup: 5, atomRank: 2)
!2932 = !DILocation(line: 1319, column: 21, scope: !2933)
!2933 = distinct !DILexicalBlock(scope: !2903, file: !157, line: 1319, column: 9)
!2934 = !DILocation(line: 1319, column: 27, scope: !2933, atomGroup: 9, atomRank: 2)
!2935 = !DILocation(line: 1319, column: 27, scope: !2933, atomGroup: 9, atomRank: 1)
!2936 = !DILocation(line: 1322, column: 38, scope: !2937)
!2937 = distinct !DILexicalBlock(scope: !2903, file: !157, line: 1322, column: 9)
!2938 = !DILocation(line: 1322, column: 46, scope: !2937)
!2939 = !DILocation(line: 1322, column: 67, scope: !2937)
!2940 = !DILocation(line: 1322, column: 52, scope: !2937)
!2941 = !DILocation(line: 1322, column: 37, scope: !2937)
!2942 = !DILocation(line: 1322, column: 9, scope: !2937)
!2943 = !DILocation(line: 1322, column: 9, scope: !2937, atomGroup: 11, atomRank: 2)
!2944 = !DILocation(line: 1322, column: 9, scope: !2937, atomGroup: 11, atomRank: 1)
!2945 = !DILocation(line: 1328, column: 39, scope: !2946)
!2946 = distinct !DILexicalBlock(scope: !2903, file: !157, line: 1328, column: 9)
!2947 = !DILocation(line: 1328, column: 10, scope: !2946)
!2948 = !DILocation(line: 1328, column: 10, scope: !2946, atomGroup: 15, atomRank: 2)
!2949 = !DILocation(line: 1328, column: 9, scope: !2946, atomGroup: 15, atomRank: 1)
!2950 = !DILocation(line: 1331, column: 13, scope: !2951)
!2951 = distinct !DILexicalBlock(scope: !2903, file: !157, line: 1331, column: 9)
!2952 = !DILocation(line: 1335, column: 1, scope: !2903, atomGroup: 20, atomRank: 1)
!2953 = !DISubprogram(name: "BtlCharApi_IsUnkCACPaired", scope: !157, file: !157, line: 98, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2954 = distinct !DISubprogram(name: "BtlAiSense_CheckBit29", scope: !157, file: !157, line: 1338, type: !1473, scopeLine: 1338, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2955, keyInstructions: true)
!2955 = !{!2956, !2957, !2958}
!2956 = !DILocalVariable(name: "s", arg: 1, scope: !2954, file: !157, line: 1338, type: !27)
!2957 = !DILocalVariable(name: "cls", scope: !2954, file: !157, line: 1339, type: !11)
!2958 = !DILocalVariable(name: "st", scope: !2954, file: !157, line: 1340, type: !861)
!2959 = !DILocation(line: 0, scope: !2954)
!2960 = !DILocation(line: 1339, column: 15, scope: !2954)
!2961 = !DILocation(line: 1339, column: 23, scope: !2954)
!2962 = !DILocation(line: 1339, column: 29, scope: !2954)
!2963 = !DILocation(line: 1339, column: 85, scope: !2954)
!2964 = !DILocation(line: 1339, column: 70, scope: !2954)
!2965 = !DILocation(line: 1339, column: 48, scope: !2954)
!2966 = !DILocation(line: 1340, column: 43, scope: !2954, atomGroup: 2, atomRank: 3)
!2967 = !DILocation(line: 1340, column: 39, scope: !2954, atomGroup: 2, atomRank: 2)
!2968 = !DILocation(line: 1342, column: 13, scope: !2969)
!2969 = distinct !DILexicalBlock(scope: !2954, file: !157, line: 1342, column: 9)
!2970 = !DILocation(line: 1342, column: 19, scope: !2969)
!2971 = !DILocation(line: 1342, column: 19, scope: !2969, atomGroup: 3, atomRank: 2)
!2972 = !DILocation(line: 1342, column: 19, scope: !2969, atomGroup: 3, atomRank: 1)
!2973 = !DILocation(line: 1339, column: 37, scope: !2954)
!2974 = !DILocation(line: 1339, column: 15, scope: !2954, atomGroup: 1, atomRank: 3)
!2975 = !DILocation(line: 1339, column: 15, scope: !2954, atomGroup: 1, atomRank: 2)
!2976 = !DILocation(line: 1345, column: 21, scope: !2977)
!2977 = distinct !DILexicalBlock(scope: !2954, file: !157, line: 1345, column: 9)
!2978 = !DILocation(line: 1345, column: 27, scope: !2977, atomGroup: 5, atomRank: 2)
!2979 = !DILocation(line: 1345, column: 9, scope: !2977, atomGroup: 5, atomRank: 1)
!2980 = !DILocation(line: 1348, column: 13, scope: !2981)
!2981 = distinct !DILexicalBlock(scope: !2954, file: !157, line: 1348, column: 9)
!2982 = !DILocation(line: 1352, column: 1, scope: !2954, atomGroup: 10, atomRank: 1)
!2983 = distinct !DISubprogram(name: "BtlAiSense_CheckBit35", scope: !157, file: !157, line: 1356, type: !1473, scopeLine: 1356, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2984, keyInstructions: true)
!2984 = !{!2985, !2986, !2987}
!2985 = !DILocalVariable(name: "s", arg: 1, scope: !2983, file: !157, line: 1356, type: !27)
!2986 = !DILocalVariable(name: "st", scope: !2983, file: !157, line: 1357, type: !861)
!2987 = !DILocalVariable(name: "progress", scope: !2983, file: !157, line: 1358, type: !65)
!2988 = !DILocation(line: 0, scope: !2983)
!2989 = !DILocation(line: 1358, column: 68, scope: !2983)
!2990 = !DILocation(line: 1358, column: 53, scope: !2983)
!2991 = !DILocation(line: 1358, column: 20, scope: !2983, atomGroup: 2, atomRank: 2)
!2992 = !DILocation(line: 1360, column: 40, scope: !2993)
!2993 = distinct !DILexicalBlock(scope: !2983, file: !157, line: 1360, column: 9)
!2994 = !DILocation(line: 1360, column: 10, scope: !2993)
!2995 = !DILocation(line: 1360, column: 10, scope: !2993, atomGroup: 3, atomRank: 2)
!2996 = !DILocation(line: 1360, column: 9, scope: !2993, atomGroup: 3, atomRank: 1)
!2997 = !DILocation(line: 1357, column: 43, scope: !2983, atomGroup: 1, atomRank: 3)
!2998 = !DILocation(line: 1357, column: 39, scope: !2983, atomGroup: 1, atomRank: 2)
!2999 = !DILocation(line: 1363, column: 13, scope: !3000)
!3000 = distinct !DILexicalBlock(scope: !2983, file: !157, line: 1363, column: 9)
!3001 = !DILocation(line: 1363, column: 19, scope: !3000)
!3002 = !DILocation(line: 1363, column: 19, scope: !3000, atomGroup: 5, atomRank: 2)
!3003 = !DILocation(line: 1363, column: 19, scope: !3000, atomGroup: 5, atomRank: 1)
!3004 = !DILocation(line: 1369, column: 36, scope: !3005)
!3005 = distinct !DILexicalBlock(scope: !2983, file: !157, line: 1369, column: 9)
!3006 = !DILocation(line: 1369, column: 9, scope: !3005)
!3007 = !DILocation(line: 1369, column: 9, scope: !3005, atomGroup: 9, atomRank: 2)
!3008 = !DILocation(line: 1369, column: 9, scope: !3005, atomGroup: 9, atomRank: 1)
!3009 = !DILocation(line: 1372, column: 23, scope: !3010, atomGroup: 11, atomRank: 2)
!3010 = distinct !DILexicalBlock(scope: !2983, file: !157, line: 1372, column: 9)
!3011 = !DILocation(line: 1376, column: 1, scope: !2983, atomGroup: 14, atomRank: 1)
!3012 = !DISubprogram(name: "BtlCharApi_IsUnk1070Set", scope: !157, file: !157, line: 112, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3013 = distinct !DISubprogram(name: "BtlAiSense_CheckBit31", scope: !157, file: !157, line: 1380, type: !1473, scopeLine: 1380, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3014, keyInstructions: true)
!3014 = !{!3015, !3016, !3017, !3018, !3019}
!3015 = !DILocalVariable(name: "s", arg: 1, scope: !3013, file: !157, line: 1380, type: !27)
!3016 = !DILocalVariable(name: "st", scope: !3013, file: !157, line: 1381, type: !861)
!3017 = !DILocalVariable(name: "progress", scope: !3013, file: !157, line: 1382, type: !65)
!3018 = !DILocalVariable(name: "tbl", scope: !3013, file: !157, line: 1383, type: !1080)
!3019 = !DILocalVariable(name: "cls", scope: !3013, file: !157, line: 1384, type: !11)
!3020 = !DILocation(line: 0, scope: !3013)
!3021 = !DILocation(line: 1381, column: 43, scope: !3013, atomGroup: 1, atomRank: 3)
!3022 = !DILocation(line: 1381, column: 39, scope: !3013, atomGroup: 1, atomRank: 2)
!3023 = !DILocation(line: 1382, column: 68, scope: !3013)
!3024 = !DILocation(line: 1382, column: 53, scope: !3013)
!3025 = !DILocation(line: 1382, column: 20, scope: !3013, atomGroup: 2, atomRank: 2)
!3026 = !DILocation(line: 1383, column: 40, scope: !3013)
!3027 = !DILocation(line: 1383, column: 48, scope: !3013)
!3028 = !DILocation(line: 1383, column: 54, scope: !3013)
!3029 = !DILocation(line: 1383, column: 54, scope: !3013, atomGroup: 3, atomRank: 2)
!3030 = !DILocation(line: 1384, column: 20, scope: !3013)
!3031 = !DILocation(line: 1384, column: 68, scope: !3013)
!3032 = !DILocation(line: 1384, column: 53, scope: !3013)
!3033 = !DILocation(line: 1384, column: 31, scope: !3013)
!3034 = !DILocation(line: 1384, column: 15, scope: !3013)
!3035 = !DILocation(line: 1384, column: 15, scope: !3013, atomGroup: 4, atomRank: 3)
!3036 = !DILocation(line: 1386, column: 40, scope: !3037)
!3037 = distinct !DILexicalBlock(scope: !3013, file: !157, line: 1386, column: 9)
!3038 = !DILocation(line: 1386, column: 10, scope: !3037)
!3039 = !DILocation(line: 1386, column: 10, scope: !3037, atomGroup: 5, atomRank: 2)
!3040 = !DILocation(line: 1386, column: 9, scope: !3037, atomGroup: 5, atomRank: 1)
!3041 = !DILocation(line: 1387, column: 22, scope: !3042, atomGroup: 6, atomRank: 2)
!3042 = distinct !DILexicalBlock(scope: !3043, file: !157, line: 1387, column: 13)
!3043 = distinct !DILexicalBlock(scope: !3037, file: !157, line: 1386, column: 47)
!3044 = !DILocation(line: 1387, column: 22, scope: !3042, atomGroup: 6, atomRank: 1)
!3045 = !DILocation(line: 1394, column: 17, scope: !3046, atomGroup: 10, atomRank: 2)
!3046 = distinct !DILexicalBlock(scope: !3047, file: !157, line: 1394, column: 13)
!3047 = distinct !DILexicalBlock(scope: !3037, file: !157, line: 1393, column: 12)
!3048 = !DILocation(line: 1394, column: 17, scope: !3046, atomGroup: 10, atomRank: 1)
!3049 = !DILocation(line: 1397, column: 22, scope: !3050, atomGroup: 12, atomRank: 2)
!3050 = distinct !DILexicalBlock(scope: !3047, file: !157, line: 1397, column: 13)
!3051 = !DILocation(line: 1397, column: 38, scope: !3050, atomGroup: 12, atomRank: 1)
!3052 = !DILocation(line: 1401, column: 13, scope: !3053)
!3053 = distinct !DILexicalBlock(scope: !3013, file: !157, line: 1401, column: 9)
!3054 = !DILocation(line: 1405, column: 1, scope: !3013, atomGroup: 18, atomRank: 1)
!3055 = distinct !DISubprogram(name: "BtlAiSense_CheckBit33", scope: !157, file: !157, line: 1408, type: !1473, scopeLine: 1408, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3056, keyInstructions: true)
!3056 = !{!3057, !3058}
!3057 = !DILocalVariable(name: "s", arg: 1, scope: !3055, file: !157, line: 1408, type: !27)
!3058 = !DILocalVariable(name: "st", scope: !3055, file: !157, line: 1409, type: !861)
!3059 = !DILocation(line: 0, scope: !3055)
!3060 = !DILocation(line: 1411, column: 34, scope: !3061)
!3061 = distinct !DILexicalBlock(scope: !3055, file: !157, line: 1411, column: 9)
!3062 = !DILocation(line: 1411, column: 9, scope: !3061)
!3063 = !DILocation(line: 1411, column: 40, scope: !3061)
!3064 = !DILocation(line: 1411, column: 40, scope: !3061, atomGroup: 2, atomRank: 2)
!3065 = !DILocation(line: 1411, column: 40, scope: !3061, atomGroup: 2, atomRank: 1)
!3066 = !DILocation(line: 1409, column: 43, scope: !3055, atomGroup: 1, atomRank: 3)
!3067 = !DILocation(line: 1409, column: 39, scope: !3055, atomGroup: 1, atomRank: 2)
!3068 = !DILocation(line: 1412, column: 17, scope: !3069)
!3069 = distinct !DILexicalBlock(scope: !3070, file: !157, line: 1412, column: 13)
!3070 = distinct !DILexicalBlock(scope: !3061, file: !157, line: 1411, column: 58)
!3071 = !DILocation(line: 0, scope: !3070)
!3072 = !DILocation(line: 1418, column: 1, scope: !3055, atomGroup: 7, atomRank: 1)
!3073 = distinct !DISubprogram(name: "BtlAiSense_CheckBit34", scope: !157, file: !157, line: 1422, type: !1473, scopeLine: 1422, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3074, keyInstructions: true)
!3074 = !{!3075, !3076, !3077, !3078, !3079, !3080}
!3075 = !DILocalVariable(name: "s", arg: 1, scope: !3073, file: !157, line: 1422, type: !27)
!3076 = !DILocalVariable(name: "tbl", scope: !3073, file: !157, line: 1423, type: !1080)
!3077 = !DILocalVariable(name: "state", scope: !3073, file: !157, line: 1424, type: !48)
!3078 = !DILocalVariable(name: "cls", scope: !3073, file: !157, line: 1425, type: !1128)
!3079 = !DILocalVariable(name: "act", scope: !3073, file: !157, line: 1426, type: !181)
!3080 = !DILocalVariable(name: "step", scope: !3073, file: !157, line: 1427, type: !11)
!3081 = !DILocation(line: 0, scope: !3073)
!3082 = !DILocation(line: 1423, column: 40, scope: !3073)
!3083 = !DILocation(line: 1423, column: 48, scope: !3073)
!3084 = !DILocation(line: 1423, column: 54, scope: !3073)
!3085 = !DILocation(line: 1423, column: 54, scope: !3073, atomGroup: 1, atomRank: 2)
!3086 = !DILocation(line: 1426, column: 41, scope: !3073, atomGroup: 2, atomRank: 3)
!3087 = !DILocation(line: 1426, column: 37, scope: !3073, atomGroup: 2, atomRank: 2)
!3088 = !DILocation(line: 1429, column: 44, scope: !3073)
!3089 = !DILocation(line: 1429, column: 18, scope: !3073, atomGroup: 3, atomRank: 2)
!3090 = !DILocation(line: 1429, column: 103, scope: !3073)
!3091 = !DILocation(line: 1429, column: 86, scope: !3073)
!3092 = !DILocation(line: 1429, column: 64, scope: !3073, atomGroup: 4, atomRank: 2)
!3093 = !DILocation(line: 1429, column: 192, scope: !3073)
!3094 = !DILocation(line: 1429, column: 123, scope: !3073)
!3095 = !DILocation(line: 1429, column: 123, scope: !3073, atomGroup: 5, atomRank: 2)
!3096 = !DILocation(line: 1431, column: 16, scope: !3097, atomGroup: 9, atomRank: 2)
!3097 = distinct !DILexicalBlock(scope: !3073, file: !157, line: 1431, column: 9)
!3098 = !DILocation(line: 1431, column: 16, scope: !3097, atomGroup: 9, atomRank: 1)
!3099 = !DILocation(line: 1430, column: 21, scope: !3073, atomGroup: 8, atomRank: 2)
!3100 = !DILocation(line: 1430, column: 12, scope: !3073, atomGroup: 8, atomRank: 1)
!3101 = !DILocation(line: 1432, column: 25, scope: !3102, atomGroup: 10, atomRank: 2)
!3102 = distinct !DILexicalBlock(scope: !3103, file: !157, line: 1432, column: 13)
!3103 = distinct !DILexicalBlock(scope: !3097, file: !157, line: 1431, column: 25)
!3104 = !DILocation(line: 1432, column: 13, scope: !3102, atomGroup: 10, atomRank: 1)
!3105 = !DILocation(line: 1435, column: 18, scope: !3106)
!3106 = distinct !DILexicalBlock(scope: !3103, file: !157, line: 1435, column: 13)
!3107 = !DILocation(line: 1435, column: 24, scope: !3106, atomGroup: 12, atomRank: 2)
!3108 = !DILocation(line: 1435, column: 29, scope: !3106, atomGroup: 12, atomRank: 1)
!3109 = !DILocation(line: 1435, column: 108, scope: !3106)
!3110 = !DILocation(line: 1435, column: 123, scope: !3106)
!3111 = !DILocation(line: 1435, column: 126, scope: !3106, atomGroup: 13, atomRank: 2)
!3112 = !DILocation(line: 1435, column: 29, scope: !3106, atomGroup: 13, atomRank: 1)
!3113 = !DILocation(line: 1438, column: 41, scope: !3103)
!3114 = !DILocation(line: 1438, column: 16, scope: !3103, atomGroup: 15, atomRank: 2)
!3115 = !DILocation(line: 1438, column: 9, scope: !3103, atomGroup: 15, atomRank: 1)
!3116 = !DILocation(line: 1441, column: 1, scope: !3073, atomGroup: 17, atomRank: 1)
!3117 = !DISubprogram(name: "BtlCharApi_TestFlag66", scope: !157, file: !157, line: 103, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3118 = distinct !DISubprogram(name: "BtlAiSense_CheckBit36", scope: !157, file: !157, line: 1444, type: !1473, scopeLine: 1444, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3119, keyInstructions: true)
!3119 = !{!3120, !3121, !3122}
!3120 = !DILocalVariable(name: "s", arg: 1, scope: !3118, file: !157, line: 1444, type: !27)
!3121 = !DILocalVariable(name: "st", scope: !3118, file: !157, line: 1445, type: !861)
!3122 = !DILocalVariable(name: "kind", scope: !3118, file: !157, line: 1446, type: !11)
!3123 = !DILocation(line: 0, scope: !3118)
!3124 = !DILocation(line: 1446, column: 46, scope: !3118)
!3125 = !DILocation(line: 1446, column: 16, scope: !3118, atomGroup: 2, atomRank: 2)
!3126 = !DILocation(line: 1448, column: 14, scope: !3127, atomGroup: 3, atomRank: 1)
!3127 = distinct !DILexicalBlock(scope: !3118, file: !157, line: 1448, column: 9)
!3128 = !DILocation(line: 1445, column: 43, scope: !3118, atomGroup: 1, atomRank: 3)
!3129 = !DILocation(line: 1445, column: 39, scope: !3118, atomGroup: 1, atomRank: 2)
!3130 = !DILocation(line: 1452, column: 17, scope: !3131)
!3131 = distinct !DILexicalBlock(scope: !3132, file: !157, line: 1452, column: 13)
!3132 = distinct !DILexicalBlock(scope: !3133, file: !157, line: 1451, column: 30)
!3133 = distinct !DILexicalBlock(scope: !3118, file: !157, line: 1451, column: 9)
!3134 = !DILocation(line: 0, scope: !3132)
!3135 = !DILocation(line: 1458, column: 1, scope: !3118, atomGroup: 10, atomRank: 1)
!3136 = distinct !DISubprogram(name: "BtlAiSense_CheckBit37", scope: !157, file: !157, line: 1461, type: !1473, scopeLine: 1461, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3137, keyInstructions: true)
!3137 = !{!3138, !3139, !3140}
!3138 = !DILocalVariable(name: "s", arg: 1, scope: !3136, file: !157, line: 1461, type: !27)
!3139 = !DILocalVariable(name: "st", scope: !3136, file: !157, line: 1462, type: !861)
!3140 = !DILocalVariable(name: "kind", scope: !3136, file: !157, line: 1463, type: !11)
!3141 = !DILocation(line: 0, scope: !3136)
!3142 = !DILocation(line: 1463, column: 46, scope: !3136)
!3143 = !DILocation(line: 1463, column: 16, scope: !3136, atomGroup: 2, atomRank: 2)
!3144 = !DILocation(line: 1465, column: 14, scope: !3145, atomGroup: 3, atomRank: 1)
!3145 = distinct !DILexicalBlock(scope: !3136, file: !157, line: 1465, column: 9)
!3146 = !DILocation(line: 1462, column: 43, scope: !3136, atomGroup: 1, atomRank: 3)
!3147 = !DILocation(line: 1462, column: 39, scope: !3136, atomGroup: 1, atomRank: 2)
!3148 = !DILocation(line: 1469, column: 17, scope: !3149)
!3149 = distinct !DILexicalBlock(scope: !3150, file: !157, line: 1469, column: 13)
!3150 = distinct !DILexicalBlock(scope: !3151, file: !157, line: 1468, column: 20)
!3151 = distinct !DILexicalBlock(scope: !3136, file: !157, line: 1468, column: 9)
!3152 = !DILocation(line: 0, scope: !3150)
!3153 = !DILocation(line: 1475, column: 1, scope: !3136, atomGroup: 10, atomRank: 1)
!3154 = distinct !DISubprogram(name: "BtlAiSense_CheckBit38", scope: !157, file: !157, line: 1478, type: !1473, scopeLine: 1478, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3155, keyInstructions: true)
!3155 = !{!3156, !3157, !3158}
!3156 = !DILocalVariable(name: "s", arg: 1, scope: !3154, file: !157, line: 1478, type: !27)
!3157 = !DILocalVariable(name: "st", scope: !3154, file: !157, line: 1479, type: !861)
!3158 = !DILocalVariable(name: "kind", scope: !3154, file: !157, line: 1480, type: !11)
!3159 = !DILocation(line: 0, scope: !3154)
!3160 = !DILocation(line: 1480, column: 46, scope: !3154)
!3161 = !DILocation(line: 1480, column: 16, scope: !3154, atomGroup: 2, atomRank: 2)
!3162 = !DILocation(line: 1482, column: 14, scope: !3163, atomGroup: 3, atomRank: 1)
!3163 = distinct !DILexicalBlock(scope: !3154, file: !157, line: 1482, column: 9)
!3164 = !DILocation(line: 1479, column: 43, scope: !3154, atomGroup: 1, atomRank: 3)
!3165 = !DILocation(line: 1479, column: 39, scope: !3154, atomGroup: 1, atomRank: 2)
!3166 = !DILocation(line: 1486, column: 17, scope: !3167)
!3167 = distinct !DILexicalBlock(scope: !3168, file: !157, line: 1486, column: 13)
!3168 = distinct !DILexicalBlock(scope: !3169, file: !157, line: 1485, column: 20)
!3169 = distinct !DILexicalBlock(scope: !3154, file: !157, line: 1485, column: 9)
!3170 = !DILocation(line: 0, scope: !3168)
!3171 = !DILocation(line: 1492, column: 1, scope: !3154, atomGroup: 10, atomRank: 1)
!3172 = distinct !DISubprogram(name: "BtlAiSense_CheckBit39", scope: !157, file: !157, line: 1495, type: !1473, scopeLine: 1495, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3173, keyInstructions: true)
!3173 = !{!3174, !3175, !3176, !3177}
!3174 = !DILocalVariable(name: "s", arg: 1, scope: !3172, file: !157, line: 1495, type: !27)
!3175 = !DILocalVariable(name: "a", scope: !3172, file: !157, line: 1496, type: !11)
!3176 = !DILocalVariable(name: "b", scope: !3172, file: !157, line: 1497, type: !11)
!3177 = !DILocalVariable(name: "ret", scope: !3172, file: !157, line: 1498, type: !11)
!3178 = !DILocation(line: 0, scope: !3172)
!3179 = !DILocation(line: 1496, column: 43, scope: !3172)
!3180 = !DILocation(line: 1496, column: 13, scope: !3172, atomGroup: 1, atomRank: 2)
!3181 = !DILocation(line: 1497, column: 41, scope: !3172)
!3182 = !DILocation(line: 1497, column: 13, scope: !3172, atomGroup: 2, atomRank: 2)
!3183 = !DILocation(line: 1498, column: 17, scope: !3172, atomGroup: 3, atomRank: 3)
!3184 = !DILocation(line: 1500, column: 13, scope: !3185)
!3185 = distinct !DILexicalBlock(scope: !3172, file: !157, line: 1500, column: 9)
!3186 = !DILocation(line: 1500, column: 13, scope: !3185, atomGroup: 4, atomRank: 2)
!3187 = !DILocation(line: 1500, column: 9, scope: !3185, atomGroup: 4, atomRank: 1)
!3188 = !DILocation(line: 1503, column: 5, scope: !3172, atomGroup: 7, atomRank: 1)
!3189 = !DISubprogram(name: "BtlCharApi_IsOppSkillFlag4", scope: !157, file: !157, line: 117, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3190 = !DISubprogram(name: "BtlCharApi_GetParamFlags", scope: !157, file: !157, line: 115, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3191 = distinct !DISubprogram(name: "BtlAiSense_Reactions", scope: !157, file: !157, line: 1507, type: !25, scopeLine: 1507, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3192, keyInstructions: true)
!3192 = !{!3193, !3194, !3195, !3196, !3197, !3198, !3199, !3200, !3201, !3202}
!3193 = !DILocalVariable(name: "s", arg: 1, scope: !3191, file: !157, line: 1507, type: !27)
!3194 = !DILocalVariable(name: "tbl", scope: !3191, file: !157, line: 1508, type: !1080)
!3195 = !DILocalVariable(name: "state", scope: !3191, file: !157, line: 1509, type: !48)
!3196 = !DILocalVariable(name: "cls", scope: !3191, file: !157, line: 1510, type: !1128)
!3197 = !DILocalVariable(name: "act", scope: !3191, file: !157, line: 1511, type: !181)
!3198 = !DILocalVariable(name: "st", scope: !3191, file: !157, line: 1512, type: !861)
!3199 = !DILocalVariable(name: "w", scope: !3191, file: !157, line: 1513, type: !121)
!3200 = !DILocalVariable(name: "e", scope: !3191, file: !157, line: 1514, type: !5)
!3201 = !DILocalVariable(name: "r", scope: !3191, file: !157, line: 1515, type: !11)
!3202 = !DILocalVariable(name: "id", scope: !3203, file: !157, line: 1584, type: !11)
!3203 = distinct !DILexicalBlock(scope: !3204, file: !157, line: 1583, column: 36)
!3204 = distinct !DILexicalBlock(scope: !3205, file: !157, line: 1583, column: 13)
!3205 = distinct !DILexicalBlock(scope: !3206, file: !157, line: 1582, column: 29)
!3206 = distinct !DILexicalBlock(scope: !3191, file: !157, line: 1582, column: 9)
!3207 = !DILocation(line: 0, scope: !3191)
!3208 = !DILocation(line: 1508, column: 40, scope: !3191)
!3209 = !DILocation(line: 1508, column: 48, scope: !3191)
!3210 = !DILocation(line: 1508, column: 54, scope: !3191)
!3211 = !DILocation(line: 1508, column: 54, scope: !3191, atomGroup: 1, atomRank: 2)
!3212 = !DILocation(line: 1511, column: 41, scope: !3191, atomGroup: 2, atomRank: 3)
!3213 = !DILocation(line: 1511, column: 37, scope: !3191, atomGroup: 2, atomRank: 2)
!3214 = !DILocation(line: 1512, column: 43, scope: !3191, atomGroup: 3, atomRank: 3)
!3215 = !DILocation(line: 1512, column: 39, scope: !3191, atomGroup: 3, atomRank: 2)
!3216 = !DILocation(line: 1513, column: 38, scope: !3191)
!3217 = !DILocation(line: 1513, column: 13, scope: !3191, atomGroup: 4, atomRank: 2)
!3218 = !DILocation(line: 1517, column: 44, scope: !3191)
!3219 = !DILocation(line: 1517, column: 18, scope: !3191, atomGroup: 5, atomRank: 2)
!3220 = !DILocation(line: 1517, column: 103, scope: !3191)
!3221 = !DILocation(line: 1517, column: 86, scope: !3191)
!3222 = !DILocation(line: 1517, column: 64, scope: !3191, atomGroup: 6, atomRank: 2)
!3223 = !DILocation(line: 1517, column: 192, scope: !3191)
!3224 = !DILocation(line: 1517, column: 123, scope: !3191)
!3225 = !DILocation(line: 1517, column: 123, scope: !3191, atomGroup: 7, atomRank: 2)
!3226 = !DILocation(line: 1517, column: 227, scope: !3191)
!3227 = !DILocation(line: 1517, column: 227, scope: !3191, atomGroup: 8, atomRank: 2)
!3228 = !DILocation(line: 0, scope: !2735, inlinedAt: !3229)
!3229 = distinct !DILocation(line: 1518, column: 9, scope: !3191)
!3230 = !DILocation(line: 1212, column: 34, scope: !2741, inlinedAt: !3229)
!3231 = !DILocation(line: 1212, column: 9, scope: !2741, inlinedAt: !3229)
!3232 = !DILocation(line: 1212, column: 9, scope: !2741, inlinedAt: !3229, atomGroup: 2, atomRank: 2)
!3233 = !DILocation(line: 1212, column: 9, scope: !2741, inlinedAt: !3229, atomGroup: 2, atomRank: 1)
!3234 = !DILocation(line: 1210, column: 45, scope: !2735, inlinedAt: !3229)
!3235 = !DILocation(line: 1210, column: 37, scope: !2735, inlinedAt: !3229, atomGroup: 1, atomRank: 2)
!3236 = !DILocation(line: 1213, column: 19, scope: !2748, inlinedAt: !3229)
!3237 = !DILocation(line: 1213, column: 22, scope: !2748, inlinedAt: !3229)
!3238 = !DILocation(line: 1213, scope: !2748, inlinedAt: !3229, atomGroup: 3, atomRank: 1)
!3239 = !DILocation(line: 0, scope: !2716, inlinedAt: !3240)
!3240 = distinct !DILocation(line: 1525, column: 9, scope: !3191)
!3241 = !DILocation(line: 1202, column: 36, scope: !2722, inlinedAt: !3240)
!3242 = !DILocation(line: 1202, column: 9, scope: !2722, inlinedAt: !3240)
!3243 = !DILocation(line: 1202, column: 9, scope: !2722, inlinedAt: !3240, atomGroup: 2, atomRank: 2)
!3244 = !DILocation(line: 1202, column: 9, scope: !2722, inlinedAt: !3240, atomGroup: 2, atomRank: 1)
!3245 = !DILocation(line: 1200, column: 45, scope: !2716, inlinedAt: !3240)
!3246 = !DILocation(line: 1200, column: 37, scope: !2716, inlinedAt: !3240, atomGroup: 1, atomRank: 2)
!3247 = !DILocation(line: 1203, column: 19, scope: !2729, inlinedAt: !3240)
!3248 = !DILocation(line: 1203, column: 22, scope: !2729, inlinedAt: !3240)
!3249 = !DILocation(line: 1203, scope: !2729, inlinedAt: !3240, atomGroup: 3, atomRank: 1)
!3250 = !DILocation(line: 1532, column: 16, scope: !3251, atomGroup: 19, atomRank: 1)
!3251 = distinct !DILexicalBlock(scope: !3191, file: !157, line: 1532, column: 9)
!3252 = !DILocation(line: 1534, column: 20, scope: !3253)
!3253 = distinct !DILexicalBlock(scope: !3254, file: !157, line: 1534, column: 13)
!3254 = distinct !DILexicalBlock(scope: !3251, file: !157, line: 1532, column: 22)
!3255 = !DILocation(line: 1534, column: 26, scope: !3253, atomGroup: 21, atomRank: 2)
!3256 = !DILocation(line: 1534, column: 30, scope: !3253, atomGroup: 21, atomRank: 1)
!3257 = !DILocation(line: 1533, column: 21, scope: !3254)
!3258 = !DILocation(line: 1533, column: 13, scope: !3254, atomGroup: 20, atomRank: 2)
!3259 = !DILocation(line: 1534, column: 36, scope: !3253)
!3260 = !DILocation(line: 1534, column: 39, scope: !3253, atomGroup: 22, atomRank: 2)
!3261 = !DILocation(line: 1534, column: 13, scope: !3253, atomGroup: 22, atomRank: 1)
!3262 = !DILocation(line: 1538, column: 30, scope: !3263)
!3263 = distinct !DILexicalBlock(scope: !3191, file: !157, line: 1538, column: 9)
!3264 = !DILocation(line: 1538, column: 36, scope: !3263)
!3265 = !DILocation(line: 1538, column: 36, scope: !3263, atomGroup: 25, atomRank: 2)
!3266 = !DILocation(line: 1538, column: 21, scope: !3263, atomGroup: 25, atomRank: 1)
!3267 = !DILocation(line: 1184, column: 40, scope: !2682, inlinedAt: !3268)
!3268 = distinct !DILocation(line: 1541, column: 9, scope: !3269)
!3269 = distinct !DILexicalBlock(scope: !3191, file: !157, line: 1541, column: 9)
!3270 = !DILocation(line: 0, scope: !2682, inlinedAt: !3268)
!3271 = !DILocation(line: 1184, column: 48, scope: !2682, inlinedAt: !3268)
!3272 = !DILocation(line: 1184, column: 54, scope: !2682, inlinedAt: !3268)
!3273 = !DILocation(line: 1184, column: 54, scope: !2682, inlinedAt: !3268, atomGroup: 1, atomRank: 2)
!3274 = !DILocation(line: 1185, column: 20, scope: !2682, inlinedAt: !3268)
!3275 = !DILocation(line: 1185, column: 55, scope: !2682, inlinedAt: !3268)
!3276 = !DILocation(line: 1185, column: 31, scope: !2682, inlinedAt: !3268)
!3277 = !DILocation(line: 1185, column: 15, scope: !2682, inlinedAt: !3268)
!3278 = !DILocation(line: 1185, column: 15, scope: !2682, inlinedAt: !3268, atomGroup: 2, atomRank: 3)
!3279 = !DILocation(line: 1187, column: 45, scope: !2682, inlinedAt: !3268)
!3280 = !DILocation(line: 1187, column: 37, scope: !2682, inlinedAt: !3268, atomGroup: 4, atomRank: 2)
!3281 = !DILocation(line: 1189, column: 13, scope: !2702, inlinedAt: !3268, atomGroup: 5, atomRank: 2)
!3282 = !DILocation(line: 1189, column: 13, scope: !2702, inlinedAt: !3268, atomGroup: 5, atomRank: 1)
!3283 = !DILocation(line: 1190, column: 18, scope: !2707, inlinedAt: !3268)
!3284 = !DILocation(line: 1190, column: 24, scope: !2707, inlinedAt: !3268, atomGroup: 6, atomRank: 2)
!3285 = !DILocation(line: 1190, column: 24, scope: !2707, inlinedAt: !3268, atomGroup: 6, atomRank: 1)
!3286 = !DILocation(line: 1193, column: 19, scope: !2708, inlinedAt: !3268)
!3287 = !DILocation(line: 1193, column: 22, scope: !2708, inlinedAt: !3268, atomGroup: 8, atomRank: 3)
!3288 = !DILocation(line: 1541, column: 9, scope: !3269, atomGroup: 27, atomRank: 1)
!3289 = !DILocation(line: 1542, column: 19, scope: !3290)
!3290 = distinct !DILexicalBlock(scope: !3269, file: !157, line: 1541, column: 35)
!3291 = !DILocation(line: 1542, column: 19, scope: !3290, atomGroup: 28, atomRank: 2)
!3292 = !DILocation(line: 1542, column: 19, scope: !3290, atomGroup: 28, atomRank: 1)
!3293 = !DILocation(line: 1543, column: 5, scope: !3290)
!3294 = !DILocation(line: 0, scope: !2754, inlinedAt: !3295)
!3295 = distinct !DILocation(line: 1544, column: 9, scope: !3296)
!3296 = distinct !DILexicalBlock(scope: !3191, file: !157, line: 1544, column: 9)
!3297 = !DILocation(line: 1220, column: 38, scope: !2754, inlinedAt: !3295)
!3298 = !DILocation(line: 1220, column: 13, scope: !2754, inlinedAt: !3295, atomGroup: 1, atomRank: 2)
!3299 = !DILocation(line: 1225, column: 11, scope: !2764, inlinedAt: !3295, atomGroup: 5, atomRank: 1)
!3300 = !DILocation(line: 1231, column: 13, scope: !2768, inlinedAt: !3295)
!3301 = !DILocation(line: 1544, column: 9, scope: !3296, atomGroup: 29, atomRank: 2)
!3302 = !DILocation(line: 1544, column: 9, scope: !3296, atomGroup: 29, atomRank: 1)
!3303 = !DILocation(line: 1545, column: 19, scope: !3304)
!3304 = distinct !DILexicalBlock(scope: !3296, file: !157, line: 1544, column: 35)
!3305 = !DILocation(line: 1545, column: 19, scope: !3304, atomGroup: 30, atomRank: 2)
!3306 = !DILocation(line: 1545, column: 19, scope: !3304, atomGroup: 30, atomRank: 1)
!3307 = !DILocation(line: 1546, column: 5, scope: !3304)
!3308 = !DILocation(line: 1547, column: 15, scope: !3309)
!3309 = distinct !DILexicalBlock(scope: !3191, file: !157, line: 1547, column: 9)
!3310 = !DILocation(line: 1547, column: 26, scope: !3309)
!3311 = !DILocation(line: 1547, column: 31, scope: !3309, atomGroup: 31, atomRank: 2)
!3312 = !DILocation(line: 1547, column: 31, scope: !3309, atomGroup: 31, atomRank: 1)
!3313 = !DILocation(line: 1548, column: 20, scope: !3314)
!3314 = distinct !DILexicalBlock(scope: !3309, file: !157, line: 1547, column: 36)
!3315 = !DILocation(line: 1548, column: 20, scope: !3314, atomGroup: 32, atomRank: 2)
!3316 = !DILocation(line: 1548, column: 20, scope: !3314, atomGroup: 32, atomRank: 1)
!3317 = !DILocation(line: 1549, column: 5, scope: !3314)
!3318 = !DILocation(line: 1550, column: 9, scope: !3319)
!3319 = distinct !DILexicalBlock(scope: !3191, file: !157, line: 1550, column: 9)
!3320 = !DILocation(line: 1550, column: 9, scope: !3319, atomGroup: 33, atomRank: 2)
!3321 = !DILocation(line: 1550, column: 9, scope: !3319, atomGroup: 33, atomRank: 1)
!3322 = !DILocation(line: 1551, column: 19, scope: !3323)
!3323 = distinct !DILexicalBlock(scope: !3319, file: !157, line: 1550, column: 35)
!3324 = !DILocation(line: 1551, column: 19, scope: !3323, atomGroup: 34, atomRank: 2)
!3325 = !DILocation(line: 1551, column: 19, scope: !3323, atomGroup: 34, atomRank: 1)
!3326 = !DILocation(line: 1552, column: 5, scope: !3323)
!3327 = !DILocation(line: 0, scope: !2865, inlinedAt: !3328)
!3328 = distinct !DILocation(line: 1553, column: 9, scope: !3329)
!3329 = distinct !DILexicalBlock(scope: !3191, file: !157, line: 1553, column: 9)
!3330 = !DILocation(line: 1287, column: 39, scope: !2877, inlinedAt: !3328)
!3331 = !DILocation(line: 1287, column: 47, scope: !2877, inlinedAt: !3328)
!3332 = !DILocation(line: 1287, column: 68, scope: !2877, inlinedAt: !3328)
!3333 = !DILocation(line: 1287, column: 53, scope: !2877, inlinedAt: !3328)
!3334 = !DILocation(line: 1287, column: 38, scope: !2877, inlinedAt: !3328)
!3335 = !DILocation(line: 1287, column: 10, scope: !2877, inlinedAt: !3328)
!3336 = !DILocation(line: 1287, column: 10, scope: !2877, inlinedAt: !3328, atomGroup: 4, atomRank: 2)
!3337 = !DILocation(line: 1287, column: 9, scope: !2877, inlinedAt: !3328, atomGroup: 4, atomRank: 1)
!3338 = !DILocation(line: 1283, column: 40, scope: !2865, inlinedAt: !3328, atomGroup: 1, atomRank: 3)
!3339 = !DILocation(line: 1283, column: 36, scope: !2865, inlinedAt: !3328, atomGroup: 1, atomRank: 2)
!3340 = !DILocation(line: 1290, column: 9, scope: !2888, inlinedAt: !3328)
!3341 = !DILocation(line: 1290, column: 22, scope: !2888, inlinedAt: !3328)
!3342 = !DILocation(line: 1290, column: 30, scope: !2888, inlinedAt: !3328)
!3343 = !DILocation(line: 1290, column: 20, scope: !2888, inlinedAt: !3328, atomGroup: 6, atomRank: 2)
!3344 = !DILocation(line: 1290, column: 20, scope: !2888, inlinedAt: !3328, atomGroup: 6, atomRank: 1)
!3345 = !DILocation(line: 1293, column: 14, scope: !2894, inlinedAt: !3328)
!3346 = !DILocation(line: 1293, column: 20, scope: !2894, inlinedAt: !3328, atomGroup: 8, atomRank: 2)
!3347 = !DILocation(line: 1293, column: 20, scope: !2894, inlinedAt: !3328, atomGroup: 8, atomRank: 1)
!3348 = !DILocation(line: 1294, column: 16, scope: !2898, inlinedAt: !3328)
!3349 = !DILocation(line: 1294, column: 19, scope: !2898, inlinedAt: !3328, atomGroup: 9, atomRank: 1)
!3350 = !DILocation(line: 1554, column: 19, scope: !3351)
!3351 = distinct !DILexicalBlock(scope: !3329, file: !157, line: 1553, column: 35)
!3352 = !DILocation(line: 1554, column: 19, scope: !3351, atomGroup: 36, atomRank: 2)
!3353 = !DILocation(line: 1554, column: 19, scope: !3351, atomGroup: 36, atomRank: 1)
!3354 = !DILocation(line: 1555, column: 5, scope: !3351)
!3355 = !DILocation(line: 1556, column: 9, scope: !3356)
!3356 = distinct !DILexicalBlock(scope: !3191, file: !157, line: 1556, column: 9)
!3357 = !DILocation(line: 1556, column: 34, scope: !3356, atomGroup: 37, atomRank: 2)
!3358 = !DILocation(line: 1556, column: 34, scope: !3356, atomGroup: 37, atomRank: 1)
!3359 = !DILocation(line: 1557, column: 19, scope: !3360)
!3360 = distinct !DILexicalBlock(scope: !3356, file: !157, line: 1556, column: 40)
!3361 = !DILocation(line: 1557, column: 19, scope: !3360, atomGroup: 38, atomRank: 2)
!3362 = !DILocation(line: 1557, column: 19, scope: !3360, atomGroup: 38, atomRank: 1)
!3363 = !DILocation(line: 1558, column: 13, scope: !3360)
!3364 = !DILocation(line: 1558, column: 19, scope: !3360)
!3365 = !DILocation(line: 1558, column: 19, scope: !3360, atomGroup: 39, atomRank: 2)
!3366 = !DILocation(line: 1558, column: 19, scope: !3360, atomGroup: 39, atomRank: 1)
!3367 = !DILocation(line: 1559, column: 5, scope: !3360)
!3368 = !DILocation(line: 0, scope: !2954, inlinedAt: !3369)
!3369 = distinct !DILocation(line: 1560, column: 9, scope: !3370)
!3370 = distinct !DILexicalBlock(scope: !3191, file: !157, line: 1560, column: 9)
!3371 = !DILocation(line: 1339, column: 15, scope: !2954, inlinedAt: !3369)
!3372 = !DILocation(line: 1339, column: 23, scope: !2954, inlinedAt: !3369)
!3373 = !DILocation(line: 1339, column: 29, scope: !2954, inlinedAt: !3369)
!3374 = !DILocation(line: 1339, column: 85, scope: !2954, inlinedAt: !3369)
!3375 = !DILocation(line: 1339, column: 70, scope: !2954, inlinedAt: !3369)
!3376 = !DILocation(line: 1339, column: 48, scope: !2954, inlinedAt: !3369)
!3377 = !DILocation(line: 1342, column: 13, scope: !2969, inlinedAt: !3369)
!3378 = !DILocation(line: 1342, column: 19, scope: !2969, inlinedAt: !3369)
!3379 = !DILocation(line: 1342, column: 19, scope: !2969, inlinedAt: !3369, atomGroup: 3, atomRank: 2)
!3380 = !DILocation(line: 1342, column: 19, scope: !2969, inlinedAt: !3369, atomGroup: 3, atomRank: 1)
!3381 = !DILocation(line: 1339, column: 37, scope: !2954, inlinedAt: !3369)
!3382 = !DILocation(line: 1339, column: 15, scope: !2954, inlinedAt: !3369, atomGroup: 1, atomRank: 3)
!3383 = !DILocation(line: 1339, column: 15, scope: !2954, inlinedAt: !3369, atomGroup: 1, atomRank: 2)
!3384 = !DILocation(line: 1345, column: 21, scope: !2977, inlinedAt: !3369)
!3385 = !DILocation(line: 1345, column: 27, scope: !2977, inlinedAt: !3369, atomGroup: 5, atomRank: 2)
!3386 = !DILocation(line: 1345, column: 9, scope: !2977, inlinedAt: !3369, atomGroup: 5, atomRank: 1)
!3387 = !DILocation(line: 1348, column: 13, scope: !2981, inlinedAt: !3369)
!3388 = !DILocation(line: 1560, column: 34, scope: !3370, atomGroup: 40, atomRank: 2)
!3389 = !DILocation(line: 1560, column: 34, scope: !3370, atomGroup: 40, atomRank: 1)
!3390 = !DILocation(line: 1561, column: 19, scope: !3391, atomGroup: 41, atomRank: 2)
!3391 = distinct !DILexicalBlock(scope: !3370, file: !157, line: 1560, column: 40)
!3392 = !DILocation(line: 1561, column: 19, scope: !3391, atomGroup: 41, atomRank: 1)
!3393 = !DILocation(line: 1562, column: 19, scope: !3391)
!3394 = !DILocation(line: 1562, column: 19, scope: !3391, atomGroup: 42, atomRank: 2)
!3395 = !DILocation(line: 1562, column: 19, scope: !3391, atomGroup: 42, atomRank: 1)
!3396 = !DILocation(line: 1563, column: 24, scope: !3391, atomGroup: 43, atomRank: 2)
!3397 = !DILocation(line: 1563, column: 13, scope: !3391)
!3398 = !DILocation(line: 1563, column: 22, scope: !3391, atomGroup: 43, atomRank: 1)
!3399 = !DILocation(line: 1564, column: 5, scope: !3391)
!3400 = !DILocation(line: 1565, column: 41, scope: !3401)
!3401 = distinct !DILexicalBlock(scope: !3191, file: !157, line: 1565, column: 9)
!3402 = !DILocation(line: 1565, column: 9, scope: !3401)
!3403 = !DILocation(line: 1565, column: 50, scope: !3401, atomGroup: 44, atomRank: 2)
!3404 = !DILocation(line: 1565, column: 50, scope: !3401, atomGroup: 44, atomRank: 1)
!3405 = !DILocation(line: 1566, column: 19, scope: !3406)
!3406 = distinct !DILexicalBlock(scope: !3401, file: !157, line: 1565, column: 57)
!3407 = !DILocation(line: 1566, column: 19, scope: !3406, atomGroup: 45, atomRank: 2)
!3408 = !DILocation(line: 1566, column: 19, scope: !3406, atomGroup: 45, atomRank: 1)
!3409 = !DILocation(line: 1567, column: 5, scope: !3406)
!3410 = !DILocation(line: 0, scope: !2983, inlinedAt: !3411)
!3411 = distinct !DILocation(line: 1568, column: 9, scope: !3412)
!3412 = distinct !DILexicalBlock(scope: !3191, file: !157, line: 1568, column: 9)
!3413 = !DILocation(line: 1358, column: 68, scope: !2983, inlinedAt: !3411)
!3414 = !DILocation(line: 1358, column: 53, scope: !2983, inlinedAt: !3411)
!3415 = !DILocation(line: 1358, column: 20, scope: !2983, inlinedAt: !3411, atomGroup: 2, atomRank: 2)
!3416 = !DILocation(line: 1360, column: 40, scope: !2993, inlinedAt: !3411)
!3417 = !DILocation(line: 1360, column: 10, scope: !2993, inlinedAt: !3411)
!3418 = !DILocation(line: 1360, column: 10, scope: !2993, inlinedAt: !3411, atomGroup: 3, atomRank: 2)
!3419 = !DILocation(line: 1360, column: 9, scope: !2993, inlinedAt: !3411, atomGroup: 3, atomRank: 1)
!3420 = !DILocation(line: 1363, column: 13, scope: !3000, inlinedAt: !3411)
!3421 = !DILocation(line: 1363, column: 19, scope: !3000, inlinedAt: !3411)
!3422 = !DILocation(line: 1363, column: 19, scope: !3000, inlinedAt: !3411, atomGroup: 5, atomRank: 2)
!3423 = !DILocation(line: 1363, column: 19, scope: !3000, inlinedAt: !3411, atomGroup: 5, atomRank: 1)
!3424 = !DILocation(line: 1369, column: 36, scope: !3005, inlinedAt: !3411)
!3425 = !DILocation(line: 1369, column: 9, scope: !3005, inlinedAt: !3411)
!3426 = !DILocation(line: 1369, column: 9, scope: !3005, inlinedAt: !3411, atomGroup: 9, atomRank: 2)
!3427 = !DILocation(line: 1369, column: 9, scope: !3005, inlinedAt: !3411, atomGroup: 9, atomRank: 1)
!3428 = !DILocation(line: 1569, column: 19, scope: !3429)
!3429 = distinct !DILexicalBlock(scope: !3412, file: !157, line: 1568, column: 40)
!3430 = !DILocation(line: 1569, column: 19, scope: !3429, atomGroup: 47, atomRank: 2)
!3431 = !DILocation(line: 1569, column: 19, scope: !3429, atomGroup: 47, atomRank: 1)
!3432 = !DILocation(line: 1570, column: 5, scope: !3429)
!3433 = !DILocation(line: 0, scope: !3013, inlinedAt: !3434)
!3434 = distinct !DILocation(line: 1571, column: 9, scope: !3435)
!3435 = distinct !DILexicalBlock(scope: !3191, file: !157, line: 1571, column: 9)
!3436 = !DILocation(line: 1382, column: 68, scope: !3013, inlinedAt: !3434)
!3437 = !DILocation(line: 1382, column: 53, scope: !3013, inlinedAt: !3434)
!3438 = !DILocation(line: 1382, column: 20, scope: !3013, inlinedAt: !3434, atomGroup: 2, atomRank: 2)
!3439 = !DILocation(line: 1383, column: 40, scope: !3013, inlinedAt: !3434)
!3440 = !DILocation(line: 1383, column: 48, scope: !3013, inlinedAt: !3434)
!3441 = !DILocation(line: 1383, column: 54, scope: !3013, inlinedAt: !3434)
!3442 = !DILocation(line: 1383, column: 54, scope: !3013, inlinedAt: !3434, atomGroup: 3, atomRank: 2)
!3443 = !DILocation(line: 1384, column: 20, scope: !3013, inlinedAt: !3434)
!3444 = !DILocation(line: 1384, column: 68, scope: !3013, inlinedAt: !3434)
!3445 = !DILocation(line: 1384, column: 53, scope: !3013, inlinedAt: !3434)
!3446 = !DILocation(line: 1384, column: 31, scope: !3013, inlinedAt: !3434)
!3447 = !DILocation(line: 1384, column: 15, scope: !3013, inlinedAt: !3434)
!3448 = !DILocation(line: 1384, column: 15, scope: !3013, inlinedAt: !3434, atomGroup: 4, atomRank: 3)
!3449 = !DILocation(line: 1386, column: 40, scope: !3037, inlinedAt: !3434)
!3450 = !DILocation(line: 1386, column: 10, scope: !3037, inlinedAt: !3434)
!3451 = !DILocation(line: 1386, column: 10, scope: !3037, inlinedAt: !3434, atomGroup: 5, atomRank: 2)
!3452 = !DILocation(line: 1386, column: 9, scope: !3037, inlinedAt: !3434, atomGroup: 5, atomRank: 1)
!3453 = !DILocation(line: 1387, column: 22, scope: !3042, inlinedAt: !3434, atomGroup: 6, atomRank: 2)
!3454 = !DILocation(line: 1387, column: 22, scope: !3042, inlinedAt: !3434, atomGroup: 6, atomRank: 1)
!3455 = !DILocation(line: 1394, column: 17, scope: !3046, inlinedAt: !3434, atomGroup: 10, atomRank: 2)
!3456 = !DILocation(line: 1394, column: 17, scope: !3046, inlinedAt: !3434, atomGroup: 10, atomRank: 1)
!3457 = !DILocation(line: 1397, column: 22, scope: !3050, inlinedAt: !3434, atomGroup: 12, atomRank: 2)
!3458 = !DILocation(line: 1397, column: 38, scope: !3050, inlinedAt: !3434, atomGroup: 12, atomRank: 1)
!3459 = !DILocation(line: 1401, column: 13, scope: !3053, inlinedAt: !3434)
!3460 = !DILocation(line: 1571, column: 34, scope: !3435, atomGroup: 48, atomRank: 2)
!3461 = !DILocation(line: 1571, column: 34, scope: !3435, atomGroup: 48, atomRank: 1)
!3462 = !DILocation(line: 1572, column: 19, scope: !3463)
!3463 = distinct !DILexicalBlock(scope: !3435, file: !157, line: 1571, column: 40)
!3464 = !DILocation(line: 1572, column: 19, scope: !3463, atomGroup: 49, atomRank: 2)
!3465 = !DILocation(line: 1572, column: 19, scope: !3463, atomGroup: 49, atomRank: 1)
!3466 = !DILocation(line: 1573, column: 5, scope: !3463)
!3467 = !DILocation(line: 1574, column: 15, scope: !3468)
!3468 = distinct !DILexicalBlock(scope: !3191, file: !157, line: 1574, column: 9)
!3469 = !DILocation(line: 1574, column: 21, scope: !3468)
!3470 = !DILocation(line: 1574, column: 21, scope: !3468, atomGroup: 50, atomRank: 2)
!3471 = !DILocation(line: 1574, column: 9, scope: !3468, atomGroup: 50, atomRank: 1)
!3472 = !DILocation(line: 1575, column: 15, scope: !3473)
!3473 = distinct !DILexicalBlock(scope: !3474, file: !157, line: 1575, column: 13)
!3474 = distinct !DILexicalBlock(scope: !3468, file: !157, line: 1574, column: 32)
!3475 = !DILocation(line: 1575, column: 15, scope: !3473, atomGroup: 51, atomRank: 2)
!3476 = !DILocation(line: 1575, column: 15, scope: !3473, atomGroup: 51, atomRank: 1)
!3477 = !DILocation(line: 1576, column: 23, scope: !3478)
!3478 = distinct !DILexicalBlock(scope: !3473, file: !157, line: 1575, column: 32)
!3479 = !DILocation(line: 1576, column: 23, scope: !3478, atomGroup: 52, atomRank: 2)
!3480 = !DILocation(line: 1576, column: 23, scope: !3478, atomGroup: 52, atomRank: 1)
!3481 = !DILocation(line: 1577, column: 9, scope: !3478)
!3482 = !DILocation(line: 1578, column: 15, scope: !3483)
!3483 = distinct !DILexicalBlock(scope: !3474, file: !157, line: 1578, column: 13)
!3484 = !DILocation(line: 1578, column: 15, scope: !3483, atomGroup: 53, atomRank: 2)
!3485 = !DILocation(line: 1578, column: 15, scope: !3483, atomGroup: 53, atomRank: 1)
!3486 = !DILocation(line: 1579, column: 23, scope: !3487)
!3487 = distinct !DILexicalBlock(scope: !3483, file: !157, line: 1578, column: 32)
!3488 = !DILocation(line: 1579, column: 23, scope: !3487, atomGroup: 54, atomRank: 2)
!3489 = !DILocation(line: 1579, column: 23, scope: !3487, atomGroup: 54, atomRank: 1)
!3490 = !DILocation(line: 1580, column: 9, scope: !3487)
!3491 = !DILocation(line: 1582, column: 11, scope: !3206)
!3492 = !DILocation(line: 1582, column: 11, scope: !3206, atomGroup: 55, atomRank: 2)
!3493 = !DILocation(line: 1582, column: 11, scope: !3206, atomGroup: 55, atomRank: 1)
!3494 = !DILocation(line: 1583, column: 19, scope: !3204)
!3495 = !DILocation(line: 1583, column: 25, scope: !3204)
!3496 = !DILocation(line: 1583, column: 25, scope: !3204, atomGroup: 56, atomRank: 2)
!3497 = !DILocation(line: 1583, column: 13, scope: !3204, atomGroup: 56, atomRank: 1)
!3498 = !DILocation(line: 0, scope: !3203)
!3499 = !DILocation(line: 1586, column: 22, scope: !3500)
!3500 = distinct !DILexicalBlock(scope: !3203, file: !157, line: 1586, column: 17)
!3501 = !DILocation(line: 1586, column: 28, scope: !3500, atomGroup: 58, atomRank: 2)
!3502 = !DILocation(line: 1586, column: 28, scope: !3500, atomGroup: 58, atomRank: 1)
!3503 = !DILocation(line: 1587, column: 98, scope: !3504)
!3504 = distinct !DILexicalBlock(scope: !3500, file: !157, line: 1586, column: 33)
!3505 = !DILocation(line: 1587, column: 113, scope: !3504)
!3506 = !DILocation(line: 1587, column: 113, scope: !3504, atomGroup: 59, atomRank: 2)
!3507 = !DILocation(line: 1589, column: 28, scope: !3508)
!3508 = distinct !DILexicalBlock(scope: !3203, file: !157, line: 1589, column: 17)
!3509 = !DILocation(line: 1589, column: 36, scope: !3508, atomGroup: 60, atomRank: 2)
!3510 = !DILocation(line: 1589, column: 17, scope: !3508, atomGroup: 60, atomRank: 1)
!3511 = !DILocation(line: 1590, column: 27, scope: !3512)
!3512 = distinct !DILexicalBlock(scope: !3508, file: !157, line: 1589, column: 42)
!3513 = !DILocation(line: 1590, column: 27, scope: !3512, atomGroup: 61, atomRank: 2)
!3514 = !DILocation(line: 1590, column: 27, scope: !3512, atomGroup: 61, atomRank: 1)
!3515 = !DILocation(line: 1591, column: 13, scope: !3512)
!3516 = !DILocation(line: 0, scope: !3055, inlinedAt: !3517)
!3517 = distinct !DILocation(line: 1594, column: 9, scope: !3518)
!3518 = distinct !DILexicalBlock(scope: !3191, file: !157, line: 1594, column: 9)
!3519 = !DILocation(line: 1411, column: 34, scope: !3061, inlinedAt: !3517)
!3520 = !DILocation(line: 1411, column: 9, scope: !3061, inlinedAt: !3517)
!3521 = !DILocation(line: 1411, column: 40, scope: !3061, inlinedAt: !3517)
!3522 = !DILocation(line: 1411, column: 40, scope: !3061, inlinedAt: !3517, atomGroup: 2, atomRank: 2)
!3523 = !DILocation(line: 1411, column: 40, scope: !3061, inlinedAt: !3517, atomGroup: 2, atomRank: 1)
!3524 = !DILocation(line: 1412, column: 17, scope: !3069, inlinedAt: !3517)
!3525 = !DILocation(line: 1594, column: 34, scope: !3518, atomGroup: 62, atomRank: 2)
!3526 = !DILocation(line: 1594, column: 34, scope: !3518, atomGroup: 62, atomRank: 1)
!3527 = !DILocation(line: 1595, column: 19, scope: !3528)
!3528 = distinct !DILexicalBlock(scope: !3518, file: !157, line: 1594, column: 40)
!3529 = !DILocation(line: 1595, column: 19, scope: !3528, atomGroup: 63, atomRank: 2)
!3530 = !DILocation(line: 1595, column: 19, scope: !3528, atomGroup: 63, atomRank: 1)
!3531 = !DILocation(line: 1596, column: 5, scope: !3528)
!3532 = !DILocation(line: 0, scope: !3073, inlinedAt: !3533)
!3533 = distinct !DILocation(line: 1597, column: 9, scope: !3534)
!3534 = distinct !DILexicalBlock(scope: !3191, file: !157, line: 1597, column: 9)
!3535 = !DILocation(line: 1423, column: 40, scope: !3073, inlinedAt: !3533)
!3536 = !DILocation(line: 1423, column: 48, scope: !3073, inlinedAt: !3533)
!3537 = !DILocation(line: 1423, column: 54, scope: !3073, inlinedAt: !3533)
!3538 = !DILocation(line: 1423, column: 54, scope: !3073, inlinedAt: !3533, atomGroup: 1, atomRank: 2)
!3539 = !DILocation(line: 1429, column: 44, scope: !3073, inlinedAt: !3533)
!3540 = !DILocation(line: 1429, column: 18, scope: !3073, inlinedAt: !3533, atomGroup: 3, atomRank: 2)
!3541 = !DILocation(line: 1429, column: 103, scope: !3073, inlinedAt: !3533)
!3542 = !DILocation(line: 1429, column: 86, scope: !3073, inlinedAt: !3533)
!3543 = !DILocation(line: 1429, column: 64, scope: !3073, inlinedAt: !3533, atomGroup: 4, atomRank: 2)
!3544 = !DILocation(line: 1429, column: 192, scope: !3073, inlinedAt: !3533)
!3545 = !DILocation(line: 1429, column: 123, scope: !3073, inlinedAt: !3533)
!3546 = !DILocation(line: 1429, column: 123, scope: !3073, inlinedAt: !3533, atomGroup: 5, atomRank: 2)
!3547 = !DILocation(line: 1431, column: 16, scope: !3097, inlinedAt: !3533, atomGroup: 9, atomRank: 2)
!3548 = !DILocation(line: 1431, column: 16, scope: !3097, inlinedAt: !3533, atomGroup: 9, atomRank: 1)
!3549 = !DILocation(line: 1430, column: 21, scope: !3073, inlinedAt: !3533, atomGroup: 8, atomRank: 2)
!3550 = !DILocation(line: 1430, column: 12, scope: !3073, inlinedAt: !3533, atomGroup: 8, atomRank: 1)
!3551 = !DILocation(line: 1432, column: 25, scope: !3102, inlinedAt: !3533, atomGroup: 10, atomRank: 2)
!3552 = !DILocation(line: 1432, column: 13, scope: !3102, inlinedAt: !3533, atomGroup: 10, atomRank: 1)
!3553 = !DILocation(line: 1435, column: 18, scope: !3106, inlinedAt: !3533)
!3554 = !DILocation(line: 1435, column: 24, scope: !3106, inlinedAt: !3533, atomGroup: 12, atomRank: 2)
!3555 = !DILocation(line: 1435, column: 29, scope: !3106, inlinedAt: !3533, atomGroup: 12, atomRank: 1)
!3556 = !DILocation(line: 1435, column: 108, scope: !3106, inlinedAt: !3533)
!3557 = !DILocation(line: 1435, column: 123, scope: !3106, inlinedAt: !3533)
!3558 = !DILocation(line: 1435, column: 126, scope: !3106, inlinedAt: !3533, atomGroup: 13, atomRank: 2)
!3559 = !DILocation(line: 1435, column: 29, scope: !3106, inlinedAt: !3533, atomGroup: 13, atomRank: 1)
!3560 = !DILocation(line: 1438, column: 41, scope: !3103, inlinedAt: !3533)
!3561 = !DILocation(line: 1438, column: 16, scope: !3103, inlinedAt: !3533, atomGroup: 15, atomRank: 2)
!3562 = !DILocation(line: 1597, column: 34, scope: !3534, atomGroup: 64, atomRank: 2)
!3563 = !DILocation(line: 1597, column: 34, scope: !3534, atomGroup: 64, atomRank: 1)
!3564 = !DILocation(line: 1598, column: 19, scope: !3565)
!3565 = distinct !DILexicalBlock(scope: !3534, file: !157, line: 1597, column: 40)
!3566 = !DILocation(line: 1598, column: 19, scope: !3565, atomGroup: 65, atomRank: 2)
!3567 = !DILocation(line: 1598, column: 19, scope: !3565, atomGroup: 65, atomRank: 1)
!3568 = !DILocation(line: 1599, column: 5, scope: !3565)
!3569 = !DILocation(line: 1600, column: 31, scope: !3570, atomGroup: 66, atomRank: 2)
!3570 = distinct !DILexicalBlock(scope: !3191, file: !157, line: 1600, column: 9)
!3571 = !DILocation(line: 1600, column: 31, scope: !3570, atomGroup: 66, atomRank: 1)
!3572 = !DILocation(line: 1601, column: 19, scope: !3573)
!3573 = distinct !DILexicalBlock(scope: !3570, file: !157, line: 1600, column: 36)
!3574 = !DILocation(line: 1601, column: 19, scope: !3573, atomGroup: 67, atomRank: 2)
!3575 = !DILocation(line: 1601, column: 19, scope: !3573, atomGroup: 67, atomRank: 1)
!3576 = !DILocation(line: 1602, column: 5, scope: !3573)
!3577 = !DILocation(line: 0, scope: !3118, inlinedAt: !3578)
!3578 = distinct !DILocation(line: 1603, column: 9, scope: !3579)
!3579 = distinct !DILexicalBlock(scope: !3191, file: !157, line: 1603, column: 9)
!3580 = !DILocation(line: 1446, column: 46, scope: !3118, inlinedAt: !3578)
!3581 = !DILocation(line: 1446, column: 16, scope: !3118, inlinedAt: !3578, atomGroup: 2, atomRank: 2)
!3582 = !DILocation(line: 1448, column: 14, scope: !3127, inlinedAt: !3578, atomGroup: 3, atomRank: 1)
!3583 = !DILocation(line: 1452, column: 17, scope: !3131, inlinedAt: !3578)
!3584 = !DILocation(line: 1603, column: 34, scope: !3579, atomGroup: 68, atomRank: 2)
!3585 = !DILocation(line: 1603, column: 34, scope: !3579, atomGroup: 68, atomRank: 1)
!3586 = !DILocation(line: 1604, column: 19, scope: !3587)
!3587 = distinct !DILexicalBlock(scope: !3579, file: !157, line: 1603, column: 40)
!3588 = !DILocation(line: 1604, column: 19, scope: !3587, atomGroup: 69, atomRank: 2)
!3589 = !DILocation(line: 1604, column: 19, scope: !3587, atomGroup: 69, atomRank: 1)
!3590 = !DILocation(line: 1605, column: 5, scope: !3587)
!3591 = !DILocation(line: 0, scope: !3136, inlinedAt: !3592)
!3592 = distinct !DILocation(line: 1606, column: 9, scope: !3593)
!3593 = distinct !DILexicalBlock(scope: !3191, file: !157, line: 1606, column: 9)
!3594 = !DILocation(line: 1463, column: 46, scope: !3136, inlinedAt: !3592)
!3595 = !DILocation(line: 1463, column: 16, scope: !3136, inlinedAt: !3592, atomGroup: 2, atomRank: 2)
!3596 = !DILocation(line: 1465, column: 14, scope: !3145, inlinedAt: !3592, atomGroup: 3, atomRank: 1)
!3597 = !DILocation(line: 1469, column: 17, scope: !3149, inlinedAt: !3592)
!3598 = !DILocation(line: 1606, column: 34, scope: !3593, atomGroup: 70, atomRank: 2)
!3599 = !DILocation(line: 1606, column: 34, scope: !3593, atomGroup: 70, atomRank: 1)
!3600 = !DILocation(line: 1607, column: 23, scope: !3601)
!3601 = distinct !DILexicalBlock(scope: !3602, file: !157, line: 1607, column: 13)
!3602 = distinct !DILexicalBlock(scope: !3593, file: !157, line: 1606, column: 40)
!3603 = !DILocation(line: 1610, column: 19, scope: !3602)
!3604 = !DILocation(line: 1607, column: 23, scope: !3601, atomGroup: 71, atomRank: 1)
!3605 = !DILocation(line: 1610, column: 19, scope: !3602, atomGroup: 73, atomRank: 2)
!3606 = !DILocation(line: 1610, column: 19, scope: !3602, atomGroup: 73, atomRank: 1)
!3607 = !DILocation(line: 1611, column: 5, scope: !3602)
!3608 = !DILocation(line: 0, scope: !3154, inlinedAt: !3609)
!3609 = distinct !DILocation(line: 1612, column: 9, scope: !3610)
!3610 = distinct !DILexicalBlock(scope: !3191, file: !157, line: 1612, column: 9)
!3611 = !DILocation(line: 1480, column: 46, scope: !3154, inlinedAt: !3609)
!3612 = !DILocation(line: 1480, column: 16, scope: !3154, inlinedAt: !3609, atomGroup: 2, atomRank: 2)
!3613 = !DILocation(line: 1482, column: 14, scope: !3163, inlinedAt: !3609, atomGroup: 3, atomRank: 1)
!3614 = !DILocation(line: 1486, column: 17, scope: !3167, inlinedAt: !3609)
!3615 = !DILocation(line: 1612, column: 34, scope: !3610, atomGroup: 74, atomRank: 2)
!3616 = !DILocation(line: 1612, column: 34, scope: !3610, atomGroup: 74, atomRank: 1)
!3617 = !DILocation(line: 1613, column: 19, scope: !3618)
!3618 = distinct !DILexicalBlock(scope: !3610, file: !157, line: 1612, column: 40)
!3619 = !DILocation(line: 1613, column: 19, scope: !3618, atomGroup: 75, atomRank: 2)
!3620 = !DILocation(line: 1613, column: 19, scope: !3618, atomGroup: 75, atomRank: 1)
!3621 = !DILocation(line: 1614, column: 5, scope: !3618)
!3622 = !DILocation(line: 0, scope: !3172, inlinedAt: !3623)
!3623 = distinct !DILocation(line: 1615, column: 9, scope: !3624)
!3624 = distinct !DILexicalBlock(scope: !3191, file: !157, line: 1615, column: 9)
!3625 = !DILocation(line: 1496, column: 43, scope: !3172, inlinedAt: !3623)
!3626 = !DILocation(line: 1496, column: 13, scope: !3172, inlinedAt: !3623, atomGroup: 1, atomRank: 2)
!3627 = !DILocation(line: 1497, column: 41, scope: !3172, inlinedAt: !3623)
!3628 = !DILocation(line: 1497, column: 13, scope: !3172, inlinedAt: !3623, atomGroup: 2, atomRank: 2)
!3629 = !DILocation(line: 1498, column: 17, scope: !3172, inlinedAt: !3623, atomGroup: 3, atomRank: 3)
!3630 = !DILocation(line: 1500, column: 13, scope: !3185, inlinedAt: !3623)
!3631 = !DILocation(line: 1500, column: 13, scope: !3185, inlinedAt: !3623, atomGroup: 4, atomRank: 2)
!3632 = !DILocation(line: 1615, column: 34, scope: !3624, atomGroup: 76, atomRank: 2)
!3633 = !DILocation(line: 1615, column: 34, scope: !3624, atomGroup: 76, atomRank: 1)
!3634 = !DILocation(line: 1618, column: 1, scope: !3191, atomGroup: 78, atomRank: 1)
!3635 = distinct !DISubprogram(name: "BtlAiSense_IsSteep", scope: !157, file: !157, line: 1621, type: !1473, scopeLine: 1621, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3636, keyInstructions: true)
!3636 = !{!3637, !3638, !3639, !3640, !3641, !3643}
!3637 = !DILocalVariable(name: "s", arg: 1, scope: !3635, file: !157, line: 1621, type: !27)
!3638 = !DILocalVariable(name: "pos", scope: !3635, file: !157, line: 1622, type: !75)
!3639 = !DILocalVariable(name: "opp", scope: !3635, file: !157, line: 1623, type: !75)
!3640 = !DILocalVariable(name: "a", scope: !3635, file: !157, line: 1624, type: !65)
!3641 = !DILocalVariable(name: "__r2l1", scope: !3642, file: !157, line: 1631, type: !65)
!3642 = distinct !DILexicalBlock(scope: !3635, file: !157, line: 1631, column: 11)
!3643 = !DILocalVariable(name: "__r2l2", scope: !3642, file: !157, line: 1631, type: !65)
!3644 = distinct !DIAssignID()
!3645 = !DILocation(line: 0, scope: !3635)
!3646 = distinct !DIAssignID()
!3647 = !DILocation(line: 1622, column: 5, scope: !3635)
!3648 = !DILocation(line: 1623, column: 5, scope: !3635)
!3649 = !DILocation(line: 1626, column: 26, scope: !3635)
!3650 = !DILocation(line: 1626, column: 5, scope: !3635)
!3651 = !DILocation(line: 1627, column: 39, scope: !3635)
!3652 = !DILocation(line: 1627, column: 24, scope: !3635)
!3653 = !DILocation(line: 1627, column: 5, scope: !3635)
!3654 = !DILocation(line: 1628, column: 9, scope: !3655)
!3655 = distinct !DILexicalBlock(scope: !3635, file: !157, line: 1628, column: 9)
!3656 = !DILocation(line: 1628, column: 31, scope: !3655, atomGroup: 1, atomRank: 2)
!3657 = !DILocation(line: 1628, column: 31, scope: !3655, atomGroup: 1, atomRank: 1)
!3658 = !DILocation(line: 1631, column: 35, scope: !3642, atomGroup: 4, atomRank: 2)
!3659 = !DILocation(line: 0, scope: !3642)
!3660 = !DILocation(line: 1631, column: 85, scope: !3642)
!3661 = !DILocation(line: 1631, column: 93, scope: !3642)
!3662 = !DILocation(line: 1631, column: 87, scope: !3642, atomGroup: 5, atomRank: 2)
!3663 = !DILocation(line: 1631, column: 97, scope: !3642, atomGroup: 3, atomRank: 2)
!3664 = !DILocation(line: 1632, column: 11, scope: !3665, atomGroup: 6, atomRank: 2)
!3665 = distinct !DILexicalBlock(scope: !3635, file: !157, line: 1632, column: 9)
!3666 = !DILocation(line: 1632, column: 11, scope: !3665, atomGroup: 6, atomRank: 1)
!3667 = !DILocation(line: 1633, column: 32, scope: !3668, atomGroup: 7, atomRank: 2)
!3668 = distinct !DILexicalBlock(scope: !3669, file: !157, line: 1633, column: 13)
!3669 = distinct !DILexicalBlock(scope: !3665, file: !157, line: 1632, column: 21)
!3670 = !DILocation(line: 1633, column: 13, scope: !3668, atomGroup: 7, atomRank: 1)
!3671 = !DILocation(line: 1637, column: 17, scope: !3672, atomGroup: 9, atomRank: 2)
!3672 = distinct !DILexicalBlock(scope: !3673, file: !157, line: 1637, column: 13)
!3673 = distinct !DILexicalBlock(scope: !3665, file: !157, line: 1636, column: 12)
!3674 = !DILocation(line: 1637, column: 13, scope: !3672, atomGroup: 9, atomRank: 1)
!3675 = !DILocation(line: 1641, column: 5, scope: !3635, atomGroup: 11, atomRank: 1)
!3676 = !DILocation(line: 1642, column: 1, scope: !3635)
!3677 = !DILocation(line: 1642, column: 1, scope: !3635, atomGroup: 12, atomRank: 1)
!3678 = !DISubprogram(name: "Vec3_Dist", scope: !157, file: !157, line: 78, type: !2214, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3679 = !DISubprogram(name: "Port_atan2f", scope: !157, file: !157, line: 73, type: !3680, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3680 = !DISubroutineType(types: !3681)
!3681 = !{!66, !65, !65}
!3682 = distinct !DISubprogram(name: "BtlAiSense_Derived", scope: !157, file: !157, line: 1645, type: !25, scopeLine: 1645, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3683, keyInstructions: true)
!3683 = !{!3684, !3685, !3686, !3687, !3688, !3689, !3690}
!3684 = !DILocalVariable(name: "s", arg: 1, scope: !3682, file: !157, line: 1645, type: !27)
!3685 = !DILocalVariable(name: "tbl", scope: !3682, file: !157, line: 1646, type: !1080)
!3686 = !DILocalVariable(name: "state", scope: !3682, file: !157, line: 1647, type: !48)
!3687 = !DILocalVariable(name: "cls", scope: !3682, file: !157, line: 1648, type: !1128)
!3688 = !DILocalVariable(name: "st", scope: !3682, file: !157, line: 1649, type: !861)
!3689 = !DILocalVariable(name: "w", scope: !3682, file: !157, line: 1650, type: !121)
!3690 = !DILocalVariable(name: "oppBusy", scope: !3682, file: !157, line: 1651, type: !11)
!3691 = !DILocation(line: 0, scope: !3682)
!3692 = !DILocation(line: 1646, column: 40, scope: !3682)
!3693 = !DILocation(line: 1646, column: 48, scope: !3682)
!3694 = !DILocation(line: 1646, column: 54, scope: !3682)
!3695 = !DILocation(line: 1646, column: 54, scope: !3682, atomGroup: 1, atomRank: 2)
!3696 = !DILocation(line: 1649, column: 43, scope: !3682, atomGroup: 2, atomRank: 3)
!3697 = !DILocation(line: 1649, column: 39, scope: !3682, atomGroup: 2, atomRank: 2)
!3698 = !DILocation(line: 1650, column: 38, scope: !3682)
!3699 = !DILocation(line: 1650, column: 13, scope: !3682, atomGroup: 3, atomRank: 2)
!3700 = !DILocation(line: 1651, column: 59, scope: !3682)
!3701 = !DILocation(line: 1651, column: 44, scope: !3682)
!3702 = !DILocation(line: 1651, column: 19, scope: !3682, atomGroup: 4, atomRank: 2)
!3703 = !DILocation(line: 1653, column: 44, scope: !3682)
!3704 = !DILocation(line: 1653, column: 18, scope: !3682, atomGroup: 5, atomRank: 2)
!3705 = !DILocation(line: 1653, column: 103, scope: !3682)
!3706 = !DILocation(line: 1653, column: 86, scope: !3682)
!3707 = !DILocation(line: 1653, column: 64, scope: !3682, atomGroup: 6, atomRank: 2)
!3708 = !DILocation(line: 1653, column: 192, scope: !3682)
!3709 = !DILocation(line: 1653, column: 123, scope: !3682)
!3710 = !DILocation(line: 1653, column: 123, scope: !3682, atomGroup: 7, atomRank: 2)
!3711 = !DILocation(line: 1653, column: 227, scope: !3682)
!3712 = !DILocation(line: 1653, column: 227, scope: !3682, atomGroup: 8, atomRank: 2)
!3713 = !DILocation(line: 1654, column: 13, scope: !3714)
!3714 = distinct !DILexicalBlock(scope: !3682, file: !157, line: 1654, column: 9)
!3715 = !DILocation(line: 1654, column: 19, scope: !3714)
!3716 = !DILocation(line: 1654, column: 19, scope: !3714, atomGroup: 9, atomRank: 2)
!3717 = !DILocation(line: 0, scope: !3714)
!3718 = !DILocation(line: 1659, column: 32, scope: !3719)
!3719 = distinct !DILexicalBlock(scope: !3682, file: !157, line: 1659, column: 9)
!3720 = !DILocation(line: 1659, column: 9, scope: !3719)
!3721 = !DILocation(line: 1659, column: 9, scope: !3719, atomGroup: 12, atomRank: 2)
!3722 = !DILocation(line: 1662, column: 13, scope: !3723)
!3723 = distinct !DILexicalBlock(scope: !3682, file: !157, line: 1662, column: 9)
!3724 = !DILocation(line: 1659, column: 9, scope: !3719, atomGroup: 12, atomRank: 1)
!3725 = !DILocation(line: 1660, column: 19, scope: !3726, atomGroup: 13, atomRank: 2)
!3726 = distinct !DILexicalBlock(scope: !3719, file: !157, line: 1659, column: 39)
!3727 = !DILocation(line: 1660, column: 19, scope: !3726, atomGroup: 13, atomRank: 1)
!3728 = !DILocation(line: 1661, column: 5, scope: !3726)
!3729 = !DILocation(line: 1662, column: 19, scope: !3723)
!3730 = !DILocation(line: 1662, column: 19, scope: !3723, atomGroup: 14, atomRank: 2)
!3731 = !DILocation(line: 1662, column: 19, scope: !3723, atomGroup: 14, atomRank: 1)
!3732 = !DILocation(line: 1663, column: 19, scope: !3733, atomGroup: 15, atomRank: 2)
!3733 = distinct !DILexicalBlock(scope: !3723, file: !157, line: 1662, column: 27)
!3734 = !DILocation(line: 1663, column: 19, scope: !3733, atomGroup: 15, atomRank: 1)
!3735 = !DILocation(line: 1664, column: 23, scope: !3736)
!3736 = distinct !DILexicalBlock(scope: !3733, file: !157, line: 1664, column: 13)
!3737 = !DILocation(line: 1664, column: 23, scope: !3736, atomGroup: 16, atomRank: 2)
!3738 = !DILocation(line: 1664, column: 23, scope: !3736, atomGroup: 16, atomRank: 1)
!3739 = !DILocation(line: 1667, column: 26, scope: !3740)
!3740 = distinct !DILexicalBlock(scope: !3723, file: !157, line: 1667, column: 16)
!3741 = !DILocation(line: 1667, column: 26, scope: !3740, atomGroup: 18, atomRank: 2)
!3742 = !DILocation(line: 1667, column: 26, scope: !3740, atomGroup: 18, atomRank: 1)
!3743 = !DILocation(line: 1668, column: 19, scope: !3744, atomGroup: 19, atomRank: 2)
!3744 = distinct !DILexicalBlock(scope: !3740, file: !157, line: 1667, column: 34)
!3745 = !DILocation(line: 1668, column: 19, scope: !3744, atomGroup: 19, atomRank: 1)
!3746 = !DILocation(line: 1669, column: 23, scope: !3747)
!3747 = distinct !DILexicalBlock(scope: !3744, file: !157, line: 1669, column: 13)
!3748 = !DILocation(line: 1669, column: 23, scope: !3747, atomGroup: 20, atomRank: 2)
!3749 = !DILocation(line: 1669, column: 23, scope: !3747, atomGroup: 20, atomRank: 1)
!3750 = !DILocation(line: 1672, column: 26, scope: !3751)
!3751 = distinct !DILexicalBlock(scope: !3740, file: !157, line: 1672, column: 16)
!3752 = !DILocation(line: 1672, column: 26, scope: !3751, atomGroup: 22, atomRank: 2)
!3753 = !DILocation(line: 1672, column: 26, scope: !3751, atomGroup: 22, atomRank: 1)
!3754 = !DILocation(line: 1673, column: 19, scope: !3755, atomGroup: 23, atomRank: 2)
!3755 = distinct !DILexicalBlock(scope: !3751, file: !157, line: 1672, column: 34)
!3756 = !DILocation(line: 1673, column: 19, scope: !3755, atomGroup: 23, atomRank: 1)
!3757 = !DILocation(line: 1674, column: 23, scope: !3758)
!3758 = distinct !DILexicalBlock(scope: !3755, file: !157, line: 1674, column: 13)
!3759 = !DILocation(line: 1674, column: 23, scope: !3758, atomGroup: 24, atomRank: 2)
!3760 = !DILocation(line: 1674, column: 23, scope: !3758, atomGroup: 24, atomRank: 1)
!3761 = !DILocation(line: 0, scope: !3723)
!3762 = !DILocation(line: 1678, column: 9, scope: !3763)
!3763 = distinct !DILexicalBlock(scope: !3682, file: !157, line: 1678, column: 9)
!3764 = !DILocation(line: 1678, column: 9, scope: !3763, atomGroup: 26, atomRank: 2)
!3765 = !DILocation(line: 1678, column: 9, scope: !3763, atomGroup: 26, atomRank: 1)
!3766 = !DILocation(line: 1679, column: 19, scope: !3767)
!3767 = distinct !DILexicalBlock(scope: !3763, file: !157, line: 1678, column: 32)
!3768 = !DILocation(line: 1679, column: 19, scope: !3767, atomGroup: 27, atomRank: 2)
!3769 = !DILocation(line: 1679, column: 19, scope: !3767, atomGroup: 27, atomRank: 1)
!3770 = !DILocation(line: 1680, column: 5, scope: !3767)
!3771 = !DILocation(line: 1681, column: 9, scope: !3772)
!3772 = distinct !DILexicalBlock(scope: !3682, file: !157, line: 1681, column: 9)
!3773 = !DILocation(line: 1681, column: 17, scope: !3772)
!3774 = !DILocation(line: 1681, column: 23, scope: !3772)
!3775 = !DILocation(line: 1681, column: 23, scope: !3772, atomGroup: 28, atomRank: 2)
!3776 = !DILocation(line: 1681, column: 23, scope: !3772, atomGroup: 28, atomRank: 1)
!3777 = !DILocation(line: 1682, column: 19, scope: !3778)
!3778 = distinct !DILexicalBlock(scope: !3772, file: !157, line: 1681, column: 28)
!3779 = !DILocation(line: 1682, column: 19, scope: !3778, atomGroup: 29, atomRank: 2)
!3780 = !DILocation(line: 1682, column: 19, scope: !3778, atomGroup: 29, atomRank: 1)
!3781 = !DILocation(line: 1683, column: 5, scope: !3778)
!3782 = !DILocation(line: 1684, column: 11, scope: !3783)
!3783 = distinct !DILexicalBlock(scope: !3682, file: !157, line: 1684, column: 9)
!3784 = !DILocation(line: 1684, column: 11, scope: !3783, atomGroup: 30, atomRank: 2)
!3785 = !DILocation(line: 1684, column: 11, scope: !3783, atomGroup: 30, atomRank: 1)
!3786 = !DILocation(line: 1685, column: 19, scope: !3787)
!3787 = distinct !DILexicalBlock(scope: !3783, file: !157, line: 1684, column: 27)
!3788 = !DILocation(line: 1685, column: 19, scope: !3787, atomGroup: 31, atomRank: 2)
!3789 = !DILocation(line: 1685, column: 19, scope: !3787, atomGroup: 31, atomRank: 1)
!3790 = !DILocation(line: 1686, column: 5, scope: !3787)
!3791 = !DILocation(line: 1687, column: 16, scope: !3792, atomGroup: 32, atomRank: 2)
!3792 = distinct !DILexicalBlock(scope: !3682, file: !157, line: 1687, column: 9)
!3793 = !DILocation(line: 1687, column: 21, scope: !3792, atomGroup: 32, atomRank: 1)
!3794 = !DILocation(line: 1688, column: 19, scope: !3795)
!3795 = distinct !DILexicalBlock(scope: !3792, file: !157, line: 1687, column: 37)
!3796 = !DILocation(line: 1688, column: 19, scope: !3795, atomGroup: 34, atomRank: 2)
!3797 = !DILocation(line: 1688, column: 19, scope: !3795, atomGroup: 34, atomRank: 1)
!3798 = !DILocation(line: 1689, column: 5, scope: !3795)
!3799 = !DILocation(line: 1690, column: 21, scope: !3800)
!3800 = distinct !DILexicalBlock(scope: !3682, file: !157, line: 1690, column: 9)
!3801 = !DILocation(line: 1690, column: 26, scope: !3800, atomGroup: 35, atomRank: 2)
!3802 = !DILocation(line: 1690, column: 30, scope: !3800, atomGroup: 35, atomRank: 1)
!3803 = !DILocation(line: 0, scope: !3800)
!3804 = !DILocation(line: 1691, column: 23, scope: !3805)
!3805 = distinct !DILexicalBlock(scope: !3806, file: !157, line: 1691, column: 13)
!3806 = distinct !DILexicalBlock(scope: !3800, file: !157, line: 1690, column: 46)
!3807 = !DILocation(line: 1691, column: 23, scope: !3805, atomGroup: 37, atomRank: 2)
!3808 = !DILocation(line: 0, scope: !3805)
!3809 = !DILocation(line: 1691, column: 23, scope: !3805, atomGroup: 37, atomRank: 1)
!3810 = !DILocation(line: 1692, column: 23, scope: !3811, atomGroup: 38, atomRank: 2)
!3811 = distinct !DILexicalBlock(scope: !3805, file: !157, line: 1691, column: 28)
!3812 = !DILocation(line: 1692, column: 23, scope: !3811, atomGroup: 38, atomRank: 1)
!3813 = !DILocation(line: 1693, column: 9, scope: !3811)
!3814 = !DILocation(line: 1694, column: 23, scope: !3815, atomGroup: 39, atomRank: 2)
!3815 = distinct !DILexicalBlock(scope: !3805, file: !157, line: 1693, column: 16)
!3816 = !DILocation(line: 1694, column: 23, scope: !3815, atomGroup: 39, atomRank: 1)
!3817 = !DILocation(line: 1697, column: 19, scope: !3818, atomGroup: 40, atomRank: 2)
!3818 = distinct !DILexicalBlock(scope: !3800, file: !157, line: 1696, column: 12)
!3819 = !DILocation(line: 1697, column: 19, scope: !3818, atomGroup: 40, atomRank: 1)
!3820 = !DILocation(line: 1699, column: 13, scope: !3821)
!3821 = distinct !DILexicalBlock(scope: !3682, file: !157, line: 1699, column: 9)
!3822 = !DILocation(line: 1699, column: 19, scope: !3821)
!3823 = !DILocation(line: 1699, column: 19, scope: !3821, atomGroup: 41, atomRank: 2)
!3824 = !DILocation(line: 1699, column: 19, scope: !3821, atomGroup: 41, atomRank: 1)
!3825 = !DILocation(line: 1700, column: 25, scope: !3826, atomGroup: 42, atomRank: 1)
!3826 = distinct !DILexicalBlock(scope: !3827, file: !157, line: 1700, column: 13)
!3827 = distinct !DILexicalBlock(scope: !3821, file: !157, line: 1699, column: 27)
!3828 = !DILocation(line: 1701, column: 23, scope: !3829, atomGroup: 44, atomRank: 2)
!3829 = distinct !DILexicalBlock(scope: !3826, file: !157, line: 1700, column: 41)
!3830 = !DILocation(line: 1701, column: 23, scope: !3829, atomGroup: 44, atomRank: 1)
!3831 = !DILocation(line: 1702, column: 9, scope: !3829)
!3832 = !DILocation(line: 1704, column: 13, scope: !3833)
!3833 = distinct !DILexicalBlock(scope: !3682, file: !157, line: 1704, column: 9)
!3834 = !DILocation(line: 1704, column: 19, scope: !3833)
!3835 = !DILocation(line: 1704, column: 19, scope: !3833, atomGroup: 45, atomRank: 2)
!3836 = !DILocation(line: 1704, column: 19, scope: !3833, atomGroup: 45, atomRank: 1)
!3837 = !DILocation(line: 1705, column: 25, scope: !3838, atomGroup: 46, atomRank: 1)
!3838 = distinct !DILexicalBlock(scope: !3839, file: !157, line: 1705, column: 13)
!3839 = distinct !DILexicalBlock(scope: !3833, file: !157, line: 1704, column: 27)
!3840 = !DILocation(line: 1706, column: 23, scope: !3841, atomGroup: 48, atomRank: 2)
!3841 = distinct !DILexicalBlock(scope: !3838, file: !157, line: 1705, column: 41)
!3842 = !DILocation(line: 1706, column: 23, scope: !3841, atomGroup: 48, atomRank: 1)
!3843 = !DILocation(line: 1707, column: 9, scope: !3841)
!3844 = !DILocation(line: 1709, column: 16, scope: !3845, atomGroup: 49, atomRank: 2)
!3845 = distinct !DILexicalBlock(scope: !3682, file: !157, line: 1709, column: 9)
!3846 = !DILocation(line: 1709, column: 16, scope: !3845, atomGroup: 49, atomRank: 1)
!3847 = !DILocation(line: 1710, column: 19, scope: !3848, atomGroup: 50, atomRank: 2)
!3848 = distinct !DILexicalBlock(scope: !3845, file: !157, line: 1709, column: 23)
!3849 = !DILocation(line: 1710, column: 19, scope: !3848, atomGroup: 50, atomRank: 1)
!3850 = !DILocation(line: 1711, column: 5, scope: !3848)
!3851 = !DILocation(line: 1712, column: 1, scope: !3682, atomGroup: 51, atomRank: 1)
!3852 = distinct !DISubprogram(name: "BtlAiSense_Update", scope: !157, file: !157, line: 1719, type: !25, scopeLine: 1719, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3853, keyInstructions: true)
!3853 = !{!3854, !3855, !3856, !3857, !3858, !3859}
!3854 = !DILocalVariable(name: "s", arg: 1, scope: !3852, file: !157, line: 1719, type: !27)
!3855 = !DILocalVariable(name: "st", scope: !3852, file: !157, line: 1720, type: !861)
!3856 = !DILocalVariable(name: "tbl", scope: !3852, file: !157, line: 1721, type: !1080)
!3857 = !DILocalVariable(name: "cls", scope: !3852, file: !157, line: 1722, type: !11)
!3858 = !DILocalVariable(name: "react", scope: !3852, file: !157, line: 1723, type: !11)
!3859 = !DILocalVariable(name: "i", scope: !3852, file: !157, line: 1724, type: !11)
!3860 = !DILocation(line: 0, scope: !3852)
!3861 = !DILocation(line: 1720, column: 43, scope: !3852, atomGroup: 1, atomRank: 3)
!3862 = !DILocation(line: 1720, column: 39, scope: !3852, atomGroup: 1, atomRank: 2)
!3863 = !DILocation(line: 1721, column: 40, scope: !3852)
!3864 = !DILocation(line: 1721, column: 48, scope: !3852)
!3865 = !DILocation(line: 1721, column: 54, scope: !3852)
!3866 = !DILocation(line: 1721, column: 54, scope: !3852, atomGroup: 2, atomRank: 2)
!3867 = !DILocation(line: 1722, column: 20, scope: !3852)
!3868 = !DILocation(line: 1722, column: 68, scope: !3852)
!3869 = !DILocation(line: 1722, column: 53, scope: !3852)
!3870 = !DILocation(line: 1722, column: 31, scope: !3852)
!3871 = !DILocation(line: 1722, column: 15, scope: !3852)
!3872 = !DILocation(line: 1722, column: 15, scope: !3852, atomGroup: 3, atomRank: 3)
!3873 = !DILocation(line: 1722, column: 15, scope: !3852, atomGroup: 3, atomRank: 2)
!3874 = !DILocation(line: 1726, column: 17, scope: !3852)
!3875 = !DILocation(line: 1726, column: 23, scope: !3852, atomGroup: 4, atomRank: 2)
!3876 = !DILocation(line: 1727, column: 15, scope: !3852, atomGroup: 5, atomRank: 1)
!3877 = !DILocation(line: 1728, column: 15, scope: !3852, atomGroup: 6, atomRank: 1)
!3878 = !DILocation(line: 1729, column: 20, scope: !3879)
!3879 = distinct !DILexicalBlock(scope: !3852, file: !157, line: 1729, column: 9)
!3880 = !DILocation(line: 1729, column: 13, scope: !3879, atomGroup: 7, atomRank: 2)
!3881 = !DILocation(line: 1729, column: 13, scope: !3879, atomGroup: 7, atomRank: 1)
!3882 = !DILocation(line: 1731, column: 19, scope: !3883, atomGroup: 273, atomRank: 2)
!3883 = distinct !DILexicalBlock(scope: !3884, file: !157, line: 1730, column: 34)
!3884 = distinct !DILexicalBlock(scope: !3885, file: !157, line: 1730, column: 9)
!3885 = distinct !DILexicalBlock(scope: !3879, file: !157, line: 1729, column: 30)
!3886 = !DILocation(line: 1733, column: 19, scope: !3885, atomGroup: 14, atomRank: 1)
!3887 = !DILocation(line: 1734, column: 5, scope: !3885)
!3888 = !DILocation(line: 1735, column: 9, scope: !3889)
!3889 = distinct !DILexicalBlock(scope: !3852, file: !157, line: 1735, column: 9)
!3890 = !DILocation(line: 0, scope: !2612, inlinedAt: !3891)
!3891 = distinct !DILocation(line: 1738, column: 5, scope: !3852)
!3892 = !DILocation(line: 1146, column: 44, scope: !2612, inlinedAt: !3891)
!3893 = !DILocation(line: 1146, column: 18, scope: !2612, inlinedAt: !3891, atomGroup: 3, atomRank: 2)
!3894 = !DILocation(line: 1146, column: 103, scope: !2612, inlinedAt: !3891)
!3895 = !DILocation(line: 1146, column: 86, scope: !2612, inlinedAt: !3891)
!3896 = !DILocation(line: 1146, column: 64, scope: !2612, inlinedAt: !3891, atomGroup: 4, atomRank: 2)
!3897 = !DILocation(line: 1147, column: 26, scope: !2626, inlinedAt: !3891, atomGroup: 7, atomRank: 1)
!3898 = !DILocation(line: 1148, column: 19, scope: !2630, inlinedAt: !3891)
!3899 = !DILocation(line: 1148, column: 19, scope: !2630, inlinedAt: !3891, atomGroup: 9, atomRank: 2)
!3900 = !DILocation(line: 1148, column: 19, scope: !2630, inlinedAt: !3891, atomGroup: 9, atomRank: 1)
!3901 = !DILocation(line: 1149, column: 5, scope: !2630, inlinedAt: !3891)
!3902 = !DILocation(line: 0, scope: !2636, inlinedAt: !3903)
!3903 = distinct !DILocation(line: 1739, column: 9, scope: !3904)
!3904 = distinct !DILexicalBlock(scope: !3852, file: !157, line: 1739, column: 9)
!3905 = !DILocation(line: 1159, column: 96, scope: !2636, inlinedAt: !3903)
!3906 = !DILocation(line: 1159, column: 104, scope: !2636, inlinedAt: !3903)
!3907 = !DILocation(line: 1159, column: 110, scope: !2636, inlinedAt: !3903)
!3908 = !DILocation(line: 1160, column: 41, scope: !2636, inlinedAt: !3903)
!3909 = !DILocation(line: 1160, column: 17, scope: !2636, inlinedAt: !3903, atomGroup: 2, atomRank: 2)
!3910 = !DILocation(line: 1161, column: 20, scope: !2636, inlinedAt: !3903)
!3911 = !DILocation(line: 1161, column: 15, scope: !2636, inlinedAt: !3903)
!3912 = !DILocation(line: 1161, column: 38, scope: !2636, inlinedAt: !3903, atomGroup: 3, atomRank: 3)
!3913 = !DILocation(line: 1162, column: 24, scope: !2636, inlinedAt: !3903)
!3914 = !DILocation(line: 1162, column: 19, scope: !2636, inlinedAt: !3903)
!3915 = !DILocation(line: 1163, column: 39, scope: !2636, inlinedAt: !3903)
!3916 = !DILocation(line: 1163, column: 13, scope: !2636, inlinedAt: !3903, atomGroup: 5, atomRank: 2)
!3917 = !DILocation(line: 1166, column: 9, scope: !2661, inlinedAt: !3903, atomGroup: 7, atomRank: 2)
!3918 = !DILocation(line: 1166, column: 9, scope: !2661, inlinedAt: !3903, atomGroup: 7, atomRank: 1)
!3919 = !DILocation(line: 1162, column: 15, scope: !2636, inlinedAt: !3903)
!3920 = !DILocation(line: 1162, column: 42, scope: !2636, inlinedAt: !3903, atomGroup: 4, atomRank: 2)
!3921 = !DILocation(line: 1169, column: 18, scope: !2666, inlinedAt: !3903, atomGroup: 9, atomRank: 2)
!3922 = !DILocation(line: 1169, column: 18, scope: !2666, inlinedAt: !3903, atomGroup: 9, atomRank: 1)
!3923 = !DILocation(line: 1170, column: 15, scope: !2669, inlinedAt: !3903, atomGroup: 10, atomRank: 2)
!3924 = !DILocation(line: 0, scope: !2670, inlinedAt: !3903)
!3925 = !DILocation(line: 1170, column: 15, scope: !2669, inlinedAt: !3903, atomGroup: 10, atomRank: 1)
!3926 = !DILocation(line: 1171, column: 27, scope: !2674, inlinedAt: !3903, atomGroup: 11, atomRank: 1)
!3927 = !DILocation(line: 1172, column: 13, scope: !2674, inlinedAt: !3903, atomGroup: 12, atomRank: 1)
!3928 = !DILocation(line: 1174, column: 13, scope: !2677, inlinedAt: !3903)
!3929 = !DILocation(line: 1174, column: 29, scope: !2677, inlinedAt: !3903, atomGroup: 14, atomRank: 2)
!3930 = !DILocation(line: 1174, column: 29, scope: !2677, inlinedAt: !3903, atomGroup: 14, atomRank: 1)
!3931 = !DILocation(line: 1739, column: 9, scope: !3904, atomGroup: 17, atomRank: 1)
!3932 = !DILocation(line: 1742, column: 5, scope: !3852)
!3933 = !DILocation(line: 1743, column: 5, scope: !3852)
!3934 = !DILocation(line: 1744, column: 1, scope: !3852)
!3935 = !DILocation(line: 1744, column: 1, scope: !3852, atomGroup: 19, atomRank: 1)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)
