; ModuleID = '/src/src/battle/eft_ab_b.c'
source_filename = "/src/src/battle/eft_ab_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.EftAbPart = type { i32, [3 x i32] }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.EftAbVec = type { float, float, float, float }
%struct.EftTransformArg = type { i32, i32 }

@gEftTransform = external local_unnamed_addr global i32, align 4
@gEftTransformList = external local_unnamed_addr global i32, align 4
@gEftTransformClass = external global [6 x i32], align 16

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTransform_SpawnParts(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef %2) local_unnamed_addr #0 !dbg !10 {
    #dbg_value(i32 %0, !73, !DIExpression(), !126)
    #dbg_value(ptr %1, !74, !DIExpression(), !126)
    #dbg_value(ptr %2, !75, !DIExpression(), !126)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !127
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !128
    #dbg_value(ptr addrspace(271) %5, !76, !DIExpression(), !126)
    #dbg_value(i32 0, !116, !DIExpression(), !126)
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 44
  %8 = addrspacecast ptr addrspace(271) %7 to ptr
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1360
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1368
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 768
  %12 = addrspacecast ptr addrspace(271) %11 to ptr
  %13 = addrspacecast ptr addrspace(271) %5 to ptr
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16
  %15 = addrspacecast ptr addrspace(271) %14 to ptr
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1364
  br label %17, !dbg !129

17:                                               ; preds = %3, %45
  %18 = phi i64 [ 0, %3 ], [ %46, %45 ]
    #dbg_value(i64 %18, !116, !DIExpression(), !126)
  %19 = load ptr addrspace(271), ptr %2, align 4, !dbg !130
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !131
  %21 = trunc nuw nsw i64 %18 to i32, !dbg !132
  %22 = shl nuw nsw i32 1, %21, !dbg !132
  %23 = and i32 %20, %22, !dbg !133
  %24 = icmp eq i32 %23, 0, !dbg !134
  br i1 %24, label %45, label %25, !dbg !135

25:                                               ; preds = %17
  %26 = getelementptr inbounds nuw %struct.EftAbPart, ptr %6, i64 %18, !dbg !136
  %27 = load ptr addrspace(271), ptr %26, align 4, !dbg !137
    #dbg_value(ptr addrspace(271) %27, !118, !DIExpression(), !138)
    #dbg_value(i32 0, !117, !DIExpression(), !126)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 1
  %29 = load i8, ptr addrspace(271) %28, align 1, !dbg !139
  %30 = icmp eq i8 %29, 0, !dbg !140
  br i1 %30, label %45, label %31, !dbg !141

31:                                               ; preds = %25, %40
  %32 = phi i32 [ %41, %40 ], [ 0, %25 ]
    #dbg_value(i32 %32, !117, !DIExpression(), !126)
  %33 = load i32, ptr addrspace(271) %9, align 16, !dbg !142
  %34 = and i32 %33, 1, !dbg !143
  %35 = load i32, ptr addrspace(271) %10, align 8, !dbg !144
  %36 = tail call i32 @EftEmit_GetFlagsFromMask(ptr noundef nonnull %2, ptr noundef %8, i32 noundef %0, i32 noundef %21, i32 noundef %32, i32 noundef %34, i32 noundef 0, i32 noundef %35) #6, !dbg !145
    #dbg_value(i32 %36, !123, !DIExpression(), !146)
  %37 = icmp eq i32 %36, 0, !dbg !147
  br i1 %37, label %40, label %38, !dbg !149

38:                                               ; preds = %31
  %39 = load float, ptr addrspace(271) %16, align 4, !dbg !150
  tail call void @EftEmit_Spawn(ptr noundef nonnull %2, ptr noundef %8, ptr noundef %12, ptr noundef %13, ptr noundef %15, i32 noundef %0, i32 noundef 0, i32 noundef 5, i32 noundef %21, i32 noundef %32, i32 noundef %36, float noundef %39) #6, !dbg !152
  br label %40, !dbg !153

40:                                               ; preds = %38, %31
  %41 = add nuw nsw i32 %32, 1, !dbg !154
    #dbg_value(i32 %41, !117, !DIExpression(), !126)
  %42 = load i8, ptr addrspace(271) %28, align 1, !dbg !139
  %43 = zext i8 %42 to i32, !dbg !155
  %44 = icmp samesign ult i32 %41, %43, !dbg !156
  br i1 %44, label %31, label %45, !dbg !157, !llvm.loop !158

45:                                               ; preds = %40, %25, %17
  %46 = add nuw nsw i64 %18, 1, !dbg !161
    #dbg_value(i64 %46, !116, !DIExpression(), !126)
  %47 = icmp eq i64 %46, 19, !dbg !162
  br i1 %47, label %48, label %17, !dbg !163, !llvm.loop !164

48:                                               ; preds = %45
  ret void, !dbg !167
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !168 dso_local i32 @EftEmit_GetFlagsFromMask(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !172 dso_local void @EftEmit_Spawn(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @EftTransform_GetSet(i32 noundef %0) local_unnamed_addr #3 !dbg !176 {
    #dbg_value(i32 %0, !180, !DIExpression(), !182)
    #dbg_value(ptr addrspace(271) null, !181, !DIExpression(), !182)
  switch i32 %0, label %25 [
    i32 0, label %2
    i32 1, label %4
    i32 2, label %4
    i32 3, label %4
    i32 4, label %4
    i32 5, label %7
    i32 6, label %10
    i32 7, label %13
    i32 8, label %16
    i32 9, label %19
    i32 10, label %22
  ], !dbg !183

2:                                                ; preds = %1
  %3 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !184
    #dbg_value(ptr addrspace(271) %3, !181, !DIExpression(), !182)
  br label %25, !dbg !186

4:                                                ; preds = %1, %1, %1, %1
  %5 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !187
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 800, !dbg !188
    #dbg_value(ptr addrspace(271) %6, !181, !DIExpression(), !182)
  br label %25, !dbg !189

7:                                                ; preds = %1
  %8 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !190
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 1600, !dbg !191
    #dbg_value(ptr addrspace(271) %9, !181, !DIExpression(), !182)
  br label %25, !dbg !192

10:                                               ; preds = %1
  %11 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !193
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 2400, !dbg !194
    #dbg_value(ptr addrspace(271) %12, !181, !DIExpression(), !182)
  br label %25, !dbg !195

13:                                               ; preds = %1
  %14 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !196
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 3200, !dbg !197
    #dbg_value(ptr addrspace(271) %15, !181, !DIExpression(), !182)
  br label %25, !dbg !198

16:                                               ; preds = %1
  %17 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !199
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4000, !dbg !200
    #dbg_value(ptr addrspace(271) %18, !181, !DIExpression(), !182)
  br label %25, !dbg !201

19:                                               ; preds = %1
  %20 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !202
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4800, !dbg !203
    #dbg_value(ptr addrspace(271) %21, !181, !DIExpression(), !182)
  br label %25, !dbg !204

22:                                               ; preds = %1
  %23 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !205
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 5600, !dbg !206
    #dbg_value(ptr addrspace(271) %24, !181, !DIExpression(), !182)
  br label %25, !dbg !207

25:                                               ; preds = %1, %22, %19, %16, %13, %10, %7, %4, %2
  %26 = phi ptr addrspace(271) [ null, %1 ], [ %3, %2 ], [ %6, %4 ], [ %9, %7 ], [ %12, %10 ], [ %15, %13 ], [ %18, %16 ], [ %21, %19 ], [ %24, %22 ], !dbg !182
    #dbg_value(ptr addrspace(271) %26, !181, !DIExpression(), !182)
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !208
  ret ptr %27, !dbg !209
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 2) i32 @EftTransform_HasStartGroup(i32 noundef %0) local_unnamed_addr #4 !dbg !210 {
    #dbg_value(i32 %0, !214, !DIExpression(), !215)
  %2 = add i32 %0, -7, !dbg !216
  %3 = icmp ult i32 %2, -5, !dbg !216
  %4 = zext i1 %3 to i32, !dbg !216
  ret i32 %4, !dbg !218
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTransform_UpdateNodes(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !219 {
  %3 = alloca %struct.Mtx44, align 4, !DIAssignID !260
    #dbg_assign(i1 poison, !225, !DIExpression(), !260, ptr %3, !DIExpression(), !261)
    #dbg_value(ptr %0, !223, !DIExpression(), !261)
    #dbg_value(i32 %1, !224, !DIExpression(), !261)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #7, !dbg !262
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !263
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !264
    #dbg_value(ptr addrspace(271) %5, !234, !DIExpression(), !261)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 32, !dbg !265
    #dbg_value(ptr addrspace(271) %6, !235, !DIExpression(), !261)
  switch i32 %1, label %161 [
    i32 5, label %7
    i32 6, label %18
    i32 2, label %89
    i32 3, label %125
  ], !dbg !266

7:                                                ; preds = %2
  %8 = load i32, ptr addrspace(271) %6, align 4, !dbg !267
  %9 = tail call i32 @BtlCharApi_ObjTestAttr(i32 noundef %8, i64 noundef 16384) #6, !dbg !269
  %10 = icmp eq i32 %9, 0, !dbg !270
  br i1 %10, label %15, label %11, !dbg !271

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1360, !dbg !272
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !272
  %14 = xor i32 %13, 512, !dbg !275
  store i32 %14, ptr addrspace(271) %12, align 16, !dbg !276
  br label %15, !dbg !277

15:                                               ; preds = %11, %7
  %16 = load i32, ptr addrspace(271) %6, align 4, !dbg !277
  %17 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !278
  tail call void @BtlCharApi_GetNodePos(i32 noundef %16, i32 noundef 54, ptr noundef %17) #6, !dbg !279
  br label %164, !dbg !280

18:                                               ; preds = %2
  %19 = load i32, ptr addrspace(271) %6, align 4, !dbg !281
  %20 = tail call i32 @BtlCharApi_ObjTestAttr(i32 noundef %19, i64 noundef 512) #6, !dbg !282
  %21 = icmp eq i32 %20, 0, !dbg !283
  br i1 %21, label %30, label %22, !dbg !284

22:                                               ; preds = %18
  %23 = load i32, ptr addrspace(271) %6, align 4, !dbg !285
  %24 = tail call i32 @BtlCharApi_ObjGetAttrKind(i32 noundef %23, i64 noundef 512) #6, !dbg !286
    #dbg_value(i32 %24, !237, !DIExpression(), !287)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 768, !dbg !288
    #dbg_value(ptr addrspace(271) %25, !242, !DIExpression(), !287)
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !289
  tail call void @EftEmit_SetNode(ptr noundef %26, i32 noundef 0, i32 noundef %24, ptr noundef null) #6, !dbg !290
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1368, !dbg !291
  %28 = load i32, ptr addrspace(271) %27, align 8, !dbg !292
  %29 = or i32 %28, 1, !dbg !293
  store i32 %29, ptr addrspace(271) %27, align 8, !dbg !294
  br label %30, !dbg !295

30:                                               ; preds = %22, %18
  %31 = load i32, ptr addrspace(271) %6, align 4, !dbg !296
  %32 = tail call i32 @BtlCharApi_ObjTestAttr(i32 noundef %31, i64 noundef 1024) #6, !dbg !297
  %33 = icmp eq i32 %32, 0, !dbg !298
  br i1 %33, label %59, label %34, !dbg !299

34:                                               ; preds = %30
  %35 = load i32, ptr addrspace(271) %6, align 4, !dbg !300
  %36 = tail call i32 @BtlCharApi_ObjGetAttrKind(i32 noundef %35, i64 noundef 1024) #6, !dbg !301
    #dbg_value(i32 %36, !244, !DIExpression(), !302)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 768, !dbg !303
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !304
  tail call void @EftEmit_SetNode(ptr noundef %38, i32 noundef 1, i32 noundef %36, ptr noundef null) #6, !dbg !305
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1368, !dbg !306
  %40 = load i32, ptr addrspace(271) %39, align 8, !dbg !307
  %41 = or i32 %40, 2, !dbg !308
  store i32 %41, ptr addrspace(271) %39, align 8, !dbg !309
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1360, !dbg !310
  %43 = load i32, ptr addrspace(271) %42, align 16, !dbg !311
  %44 = or i32 %43, 128, !dbg !312
  store i32 %44, ptr addrspace(271) %42, align 16, !dbg !313
  %45 = load i32, ptr addrspace(271) %6, align 16, !dbg !314
  %46 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !315
  tail call void @BtlCharApi_GetNodePos(i32 noundef %45, i32 noundef %36, ptr noundef %46) #6, !dbg !316
  %47 = load i32, ptr addrspace(271) %6, align 16, !dbg !317
  call void @BtlCharApi_GetNodeMtx(i32 noundef %47, i32 noundef %36, ptr noundef nonnull %3) #6, !dbg !318
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !319
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !320
  %50 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !321
  %51 = load float, ptr %50, align 4, !dbg !321
  %52 = fneg float %51, !dbg !322
  %53 = getelementptr inbounds nuw i8, ptr %3, i64 36, !dbg !323
  %54 = load float, ptr %53, align 4, !dbg !323
  %55 = fneg float %54, !dbg !324
  %56 = getelementptr inbounds nuw i8, ptr %3, i64 40, !dbg !325
  %57 = load float, ptr %56, align 4, !dbg !325
  %58 = fneg float %57, !dbg !326
  call void @Vec4_Set(ptr noundef %49, float noundef %52, float noundef %55, float noundef %58, float noundef 1.000000e+00) #6, !dbg !327
  call void @Vec3_Normalize(ptr noundef %49, ptr noundef %49) #6, !dbg !328
  br label %59, !dbg !329

59:                                               ; preds = %34, %30
  %60 = load i32, ptr addrspace(271) %6, align 4, !dbg !330
  %61 = call i32 @BtlCharApi_ObjTestAttr(i32 noundef %60, i64 noundef 4096) #6, !dbg !332
  %62 = icmp eq i32 %61, 0, !dbg !333
  br i1 %62, label %69, label %63, !dbg !334

63:                                               ; preds = %59
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 768, !dbg !335
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !337
  call void @EftEmit_SetNode(ptr noundef %65, i32 noundef 3, i32 noundef 46, ptr noundef null) #6, !dbg !338
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1368, !dbg !339
  %67 = load i32, ptr addrspace(271) %66, align 8, !dbg !340
  %68 = or i32 %67, 8, !dbg !341
  store i32 %68, ptr addrspace(271) %66, align 8, !dbg !342
  br label %69, !dbg !343

69:                                               ; preds = %63, %59
  %70 = load i32, ptr addrspace(271) %6, align 4, !dbg !344
  %71 = call i32 @BtlCharApi_ObjTestAttr(i32 noundef %70, i64 noundef 8192) #6, !dbg !345
  %72 = icmp eq i32 %71, 0, !dbg !346
  br i1 %72, label %81, label %73, !dbg !347

73:                                               ; preds = %69
  %74 = load i32, ptr addrspace(271) %6, align 4, !dbg !348
  %75 = call i32 @BtlCharApi_ObjGetAttrKind(i32 noundef %74, i64 noundef 8192) #6, !dbg !349
    #dbg_value(i32 %75, !247, !DIExpression(), !350)
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 768, !dbg !351
    #dbg_value(ptr addrspace(271) %76, !251, !DIExpression(), !350)
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !352
  call void @EftEmit_SetNode(ptr noundef %77, i32 noundef 4, i32 noundef %75, ptr noundef null) #6, !dbg !353
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1368, !dbg !354
  %79 = load i32, ptr addrspace(271) %78, align 8, !dbg !355
  %80 = or i32 %79, 16, !dbg !356
  store i32 %80, ptr addrspace(271) %78, align 8, !dbg !357
  br label %81, !dbg !358

81:                                               ; preds = %73, %69
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1360, !dbg !359
  %83 = load i32, ptr addrspace(271) %82, align 16, !dbg !359
  %84 = and i32 %83, 128, !dbg !361
  %85 = icmp eq i32 %84, 0, !dbg !362
  br i1 %85, label %164, label %86, !dbg !363

86:                                               ; preds = %81
  %87 = load i32, ptr addrspace(271) %6, align 4, !dbg !364
  %88 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !366
  call void @BtlCharApi_GetNodePos(i32 noundef %87, i32 noundef 54, ptr noundef %88) #6, !dbg !367
  br label %164, !dbg !368

89:                                               ; preds = %2
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1360, !dbg !369
  %91 = load i32, ptr addrspace(271) %90, align 16, !dbg !369
  %92 = and i32 %91, 2048, !dbg !370
  %93 = icmp eq i32 %92, 0, !dbg !371
  br i1 %93, label %94, label %164, !dbg !372

94:                                               ; preds = %89
  %95 = load i32, ptr addrspace(271) %6, align 4, !dbg !373
    #dbg_value(i32 %95, !252, !DIExpression(), !374)
  %96 = tail call i32 @BtlCharApi_GetPartnerObjId(i32 noundef %95) #6, !dbg !375
    #dbg_value(i32 %96, !255, !DIExpression(), !374)
  %97 = load i32, ptr addrspace(271) %6, align 4, !dbg !376
  %98 = tail call i32 @BtlCharApi_ObjTestAttr(i32 noundef %97, i64 noundef 4096) #6, !dbg !378
  %99 = icmp eq i32 %98, 0, !dbg !379
  br i1 %99, label %103, label %100, !dbg !380

100:                                              ; preds = %94
  %101 = load i32, ptr addrspace(271) %90, align 16, !dbg !381
  %102 = or i32 %101, 2048, !dbg !383
  store i32 %102, ptr addrspace(271) %90, align 16, !dbg !384
  br label %113, !dbg !385

103:                                              ; preds = %94
  %104 = icmp sgt i32 %96, -1, !dbg !386
  br i1 %104, label %107, label %105, !dbg !388

105:                                              ; preds = %103
  %106 = load i32, ptr addrspace(271) %90, align 16, !dbg !389
  br label %113, !dbg !388

107:                                              ; preds = %103
  %108 = tail call i32 @BtlCharApi_ObjTestAttr(i32 noundef %96, i64 noundef 4096) #6, !dbg !391
  %109 = icmp eq i32 %108, 0, !dbg !392
  %110 = load i32, ptr addrspace(271) %90, align 16, !dbg !389
  br i1 %109, label %113, label %111, !dbg !393

111:                                              ; preds = %107
    #dbg_value(i32 %96, !252, !DIExpression(), !374)
  %112 = or i32 %110, 2048, !dbg !394
  store i32 %112, ptr addrspace(271) %90, align 16, !dbg !396
  br label %113, !dbg !397

113:                                              ; preds = %105, %107, %111, %100
  %114 = phi i32 [ %102, %100 ], [ %112, %111 ], [ %110, %107 ], [ %106, %105 ], !dbg !389
  %115 = phi i32 [ %95, %100 ], [ %96, %111 ], [ %95, %107 ], [ %95, %105 ], !dbg !374
    #dbg_value(i32 %115, !252, !DIExpression(), !374)
  %116 = and i32 %114, 2048, !dbg !398
  %117 = icmp eq i32 %116, 0, !dbg !399
  br i1 %117, label %164, label %118, !dbg !400

118:                                              ; preds = %113
  %119 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !401
  tail call void @BtlCharApi_GetNodePos(i32 noundef %115, i32 noundef 54, ptr noundef %119) #6, !dbg !403
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 768, !dbg !404
  %121 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !405
  tail call void @EftEmit_SetNode(ptr noundef %121, i32 noundef 3, i32 noundef -1, ptr noundef %119) #6, !dbg !406
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1368, !dbg !407
  %123 = load i32, ptr addrspace(271) %122, align 8, !dbg !408
  %124 = or i32 %123, 8, !dbg !409
  store i32 %124, ptr addrspace(271) %122, align 8, !dbg !410
  br label %164, !dbg !411

125:                                              ; preds = %2
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1360, !dbg !412
  %127 = load i32, ptr addrspace(271) %126, align 16, !dbg !412
  %128 = and i32 %127, 2048, !dbg !413
  %129 = icmp eq i32 %128, 0, !dbg !414
  br i1 %129, label %130, label %164, !dbg !415

130:                                              ; preds = %125
  %131 = load i32, ptr addrspace(271) %6, align 4, !dbg !416
    #dbg_value(i32 %131, !256, !DIExpression(), !417)
  %132 = tail call i32 @BtlCharApi_GetPartnerObjId(i32 noundef %131) #6, !dbg !418
    #dbg_value(i32 %132, !259, !DIExpression(), !417)
  %133 = load i32, ptr addrspace(271) %6, align 4, !dbg !419
  %134 = tail call i32 @BtlCharApi_ObjTestAttr(i32 noundef %133, i64 noundef 4096) #6, !dbg !421
  %135 = icmp eq i32 %134, 0, !dbg !422
  br i1 %135, label %139, label %136, !dbg !423

136:                                              ; preds = %130
  %137 = load i32, ptr addrspace(271) %126, align 16, !dbg !424
  %138 = or i32 %137, 2048, !dbg !426
  store i32 %138, ptr addrspace(271) %126, align 16, !dbg !427
  br label %149, !dbg !428

139:                                              ; preds = %130
  %140 = icmp sgt i32 %132, -1, !dbg !429
  br i1 %140, label %143, label %141, !dbg !431

141:                                              ; preds = %139
  %142 = load i32, ptr addrspace(271) %126, align 16, !dbg !432
  br label %149, !dbg !431

143:                                              ; preds = %139
  %144 = tail call i32 @BtlCharApi_ObjTestAttr(i32 noundef %132, i64 noundef 4096) #6, !dbg !434
  %145 = icmp eq i32 %144, 0, !dbg !435
  %146 = load i32, ptr addrspace(271) %126, align 16, !dbg !432
  br i1 %145, label %149, label %147, !dbg !436

147:                                              ; preds = %143
    #dbg_value(i32 %132, !256, !DIExpression(), !417)
  %148 = or i32 %146, 2048, !dbg !437
  store i32 %148, ptr addrspace(271) %126, align 16, !dbg !439
  br label %149, !dbg !440

149:                                              ; preds = %141, %143, %147, %136
  %150 = phi i32 [ %138, %136 ], [ %148, %147 ], [ %146, %143 ], [ %142, %141 ], !dbg !432
  %151 = phi i32 [ %131, %136 ], [ %132, %147 ], [ %131, %143 ], [ %131, %141 ], !dbg !417
    #dbg_value(i32 %151, !256, !DIExpression(), !417)
  %152 = and i32 %150, 2048, !dbg !441
  %153 = icmp eq i32 %152, 0, !dbg !442
  br i1 %153, label %164, label %154, !dbg !443

154:                                              ; preds = %149
  %155 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !444
  tail call void @BtlCharApi_GetNodePos(i32 noundef %151, i32 noundef 54, ptr noundef %155) #6, !dbg !446
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 768, !dbg !447
  %157 = addrspacecast ptr addrspace(271) %156 to ptr, !dbg !448
  tail call void @EftEmit_SetNode(ptr noundef %157, i32 noundef 4, i32 noundef -1, ptr noundef %155) #6, !dbg !449
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1368, !dbg !450
  %159 = load i32, ptr addrspace(271) %158, align 8, !dbg !451
  %160 = or i32 %159, 16, !dbg !452
  store i32 %160, ptr addrspace(271) %158, align 8, !dbg !453
  br label %164, !dbg !454

161:                                              ; preds = %2
  %162 = load i32, ptr addrspace(271) %6, align 4, !dbg !455
  %163 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !456
  tail call void @BtlCharApi_GetNodePos(i32 noundef %162, i32 noundef 3, ptr noundef %163) #6, !dbg !457
  br label %164, !dbg !458

164:                                              ; preds = %149, %154, %113, %118, %125, %89, %81, %86, %161, %15
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #7, !dbg !459
  ret void, !dbg !460
}

; Function Attrs: noimplicitfloat
declare !dbg !461 dso_local i32 @BtlCharApi_ObjTestAttr(i32 noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !466 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !469 dso_local i32 @BtlCharApi_ObjGetAttrKind(i32 noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !470 dso_local void @EftEmit_SetNode(ptr noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !473 dso_local void @BtlCharApi_GetNodeMtx(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !477 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !480 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !483 dso_local i32 @BtlCharApi_GetPartnerObjId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTransform_OnFlash(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !484 {
    #dbg_value(ptr %0, !486, !DIExpression(), !489)
    #dbg_value(i32 %1, !487, !DIExpression(), !489)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !490
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !491
    #dbg_value(ptr addrspace(271) %4, !488, !DIExpression(), !489)
  switch i32 %1, label %17 [
    i32 6, label %5
    i32 4, label %11
  ], !dbg !492

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 40, !dbg !493
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 8, !dbg !493
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !495
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 44, !dbg !496
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !497
  tail call void @EftEmit_KillAll(ptr noundef %8, ptr noundef %10) #6, !dbg !498
  br label %17, !dbg !499

11:                                               ; preds = %2
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 768, !dbg !500
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !501
  tail call void @EftEmit_SetNode(ptr noundef %13, i32 noundef 3, i32 noundef 3, ptr noundef null) #6, !dbg !502
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1368, !dbg !503
  %15 = load i32, ptr addrspace(271) %14, align 8, !dbg !504
  %16 = or i32 %15, 8, !dbg !505
  store i32 %16, ptr addrspace(271) %14, align 8, !dbg !506
  br label %17, !dbg !507

17:                                               ; preds = %2, %11, %5
  ret void, !dbg !508
}

; Function Attrs: noimplicitfloat
declare !dbg !509 dso_local void @EftEmit_KillAll(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTransform_Init(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !512 {
    #dbg_value(ptr %0, !517, !DIExpression(), !521)
    #dbg_value(ptr %1, !518, !DIExpression(), !521)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !522
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !523
    #dbg_value(ptr addrspace(271) %4, !519, !DIExpression(), !521)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !524
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 1392) #6, !dbg !525
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !526
    #dbg_value(ptr addrspace(271) %7, !520, !DIExpression(), !521)
  %8 = load i64, ptr %1, align 4, !dbg !527
  store i64 %8, ptr addrspace(271) %7, align 4, !dbg !527
  %9 = trunc i64 %8 to i32, !dbg !528
  %10 = tail call float @BtlCharApi_GetHeight(i32 noundef %9) #6, !dbg !529
  %11 = fdiv float %10, 0x4033599980000000, !dbg !530
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1364, !dbg !531
  %13 = fcmp olt float %11, 5.000000e-01, !dbg !532
  %14 = select i1 %13, float 5.000000e-01, float %11, !dbg !534
  store float %14, ptr addrspace(271) %12, align 4, !dbg !521
  %15 = load i32, ptr addrspace(271) %7, align 4, !dbg !535
  tail call void @BtlCharApi_GetNodePos(i32 noundef %15, i32 noundef 3, ptr noundef %5) #6, !dbg !536
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !537
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !538
  tail call void @Vec4_Set(ptr noundef %17, float noundef 0.000000e+00, float noundef -1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #6, !dbg !539
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !540
  %19 = load i32, ptr %18, align 4, !dbg !540
    #dbg_value(i32 %19, !180, !DIExpression(), !541)
    #dbg_value(ptr addrspace(271) null, !181, !DIExpression(), !541)
  switch i32 %19, label %43 [
    i32 0, label %20
    i32 1, label %22
    i32 2, label %22
    i32 3, label %22
    i32 4, label %22
    i32 5, label %25
    i32 6, label %28
    i32 7, label %31
    i32 8, label %34
    i32 9, label %37
    i32 10, label %40
  ], !dbg !543

20:                                               ; preds = %2
  %21 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !544
    #dbg_value(ptr addrspace(271) %21, !181, !DIExpression(), !541)
  br label %43, !dbg !545

22:                                               ; preds = %2, %2, %2, %2
  %23 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !546
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 800, !dbg !547
    #dbg_value(ptr addrspace(271) %24, !181, !DIExpression(), !541)
  br label %43, !dbg !548

25:                                               ; preds = %2
  %26 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !549
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 1600, !dbg !550
    #dbg_value(ptr addrspace(271) %27, !181, !DIExpression(), !541)
  br label %43, !dbg !551

28:                                               ; preds = %2
  %29 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !552
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 2400, !dbg !553
    #dbg_value(ptr addrspace(271) %30, !181, !DIExpression(), !541)
  br label %43, !dbg !554

31:                                               ; preds = %2
  %32 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !555
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 3200, !dbg !556
    #dbg_value(ptr addrspace(271) %33, !181, !DIExpression(), !541)
  br label %43, !dbg !557

34:                                               ; preds = %2
  %35 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !558
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 4000, !dbg !559
    #dbg_value(ptr addrspace(271) %36, !181, !DIExpression(), !541)
  br label %43, !dbg !560

37:                                               ; preds = %2
  %38 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !561
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 4800, !dbg !562
    #dbg_value(ptr addrspace(271) %39, !181, !DIExpression(), !541)
  br label %43, !dbg !563

40:                                               ; preds = %2
  %41 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !564
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 5600, !dbg !565
    #dbg_value(ptr addrspace(271) %42, !181, !DIExpression(), !541)
  br label %43, !dbg !566

43:                                               ; preds = %2, %20, %22, %25, %28, %31, %34, %37, %40
  %44 = phi ptr addrspace(271) [ null, %2 ], [ %21, %20 ], [ %24, %22 ], [ %27, %25 ], [ %30, %28 ], [ %33, %31 ], [ %36, %34 ], [ %39, %37 ], [ %42, %40 ], !dbg !541
    #dbg_value(ptr addrspace(271) %44, !181, !DIExpression(), !541)
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !567
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 40, !dbg !568
  store ptr addrspace(271) %44, ptr addrspace(271) %46, align 8, !dbg !569
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 44, !dbg !570
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !571
  tail call void @EftEmit_InitState(ptr noundef %45, ptr noundef %48) #6, !dbg !572
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1384, !dbg !573
  store float 1.000000e+01, ptr addrspace(271) %49, align 8, !dbg !574
  %50 = load i32, ptr %18, align 4, !dbg !575
    #dbg_value(i32 %50, !214, !DIExpression(), !577)
  %51 = add i32 %50, -2, !dbg !579
  %52 = icmp ult i32 %51, 5, !dbg !579
  br i1 %52, label %59, label %53, !dbg !580

53:                                               ; preds = %43
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1368, !dbg !581
  %55 = load i32, ptr addrspace(271) %54, align 8, !dbg !583
  %56 = or i32 %55, 1, !dbg !584
  store i32 %56, ptr addrspace(271) %54, align 8, !dbg !585
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 768, !dbg !586
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !587
  tail call void @EftEmit_SetNode(ptr noundef %58, i32 noundef 0, i32 noundef 3, ptr noundef null) #6, !dbg !588
  br label %59, !dbg !589

59:                                               ; preds = %53, %43
  %60 = load i32, ptr addrspace(271) %7, align 4, !dbg !590
  tail call void @BtlCharApi_GetNodePos(i32 noundef %60, i32 noundef 3, ptr noundef %5) #6, !dbg !591
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1360, !dbg !592
  %62 = load i32, ptr addrspace(271) %61, align 16, !dbg !593
  %63 = or i32 %62, 8, !dbg !594
  store i32 %63, ptr addrspace(271) %61, align 16, !dbg !595
  %64 = load ptr addrspace(271), ptr addrspace(271) %46, align 8, !dbg !596
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !597
  %66 = tail call i32 @EftEmit_GetEndFrames(ptr noundef %65) #6, !dbg !598
  %67 = sitofp i32 %66 to float, !dbg !599
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1376, !dbg !600
  store float %67, ptr addrspace(271) %68, align 16, !dbg !601
  %69 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !602
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 6404, !dbg !603
  store i32 1, ptr addrspace(271) %70, align 4, !dbg !604
  ret void, !dbg !605
}

; Function Attrs: noimplicitfloat
declare !dbg !606 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !609 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !612 dso_local void @EftEmit_InitState(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !613 dso_local i32 @EftEmit_GetEndFrames(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTransform_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !616 {
  %2 = alloca %struct.EftAbVec, align 16, !DIAssignID !624
    #dbg_assign(i1 poison, !621, !DIExpression(), !624, ptr %2, !DIExpression(), !625)
    #dbg_value(ptr %0, !620, !DIExpression(), !625)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !626
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !627
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !628
    #dbg_value(ptr addrspace(271) %4, !622, !DIExpression(), !625)
    #dbg_value(ptr addrspace(271) %4, !623, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !625)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1360, !dbg !629
  %6 = load i32, ptr addrspace(271) %5, align 16, !dbg !629
  %7 = and i32 %6, 256, !dbg !631
  %8 = icmp eq i32 %7, 0, !dbg !632
  br i1 %8, label %17, label %9, !dbg !633

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !634
    #dbg_value(ptr addrspace(271) %10, !623, !DIExpression(), !625)
  tail call void @StgTint_Start(i32 noundef 1, i32 noundef 1, float noundef 0.000000e+00) #6, !dbg !635
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !637
  tail call void @BtlCharApi_ObjClearMaskBit3(i32 noundef %11) #6, !dbg !638
  %12 = load i32, ptr addrspace(271) %10, align 4, !dbg !639
  call void @BtlCharApi_GetNodePos(i32 noundef %12, i32 noundef 3, ptr noundef nonnull %2) #6, !dbg !640
  %13 = load i32, ptr addrspace(271) %10, align 4, !dbg !641
  %14 = call i32 @ScrWarp_Spawn(i32 noundef %13, ptr noundef nonnull %2, float noundef 0x3FE3333320000000, float noundef 1.000000e+01, float noundef 5.000000e+01, float noundef 1.000000e+01, float noundef 0x3FD9999980000000) #6, !dbg !642
  %15 = load i32, ptr addrspace(271) %10, align 4, !dbg !643
  %16 = call i32 @ScrWarp_Spawn(i32 noundef %15, ptr noundef nonnull %2, float noundef 0x3FE3333320000000, float noundef 1.000000e+01, float noundef 5.000000e+01, float noundef 1.000000e+01, float noundef 0x3FD9999980000000) #6, !dbg !644
  br label %17, !dbg !645

17:                                               ; preds = %9, %1
  call void @EftStage_SetDrawOn(i32 noundef 1) #6, !dbg !646
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 40, !dbg !647
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 8, !dbg !647
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !648
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 44, !dbg !649
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !650
  call void @EftEmit_TermState(ptr noundef %20, ptr noundef %22) #6, !dbg !651
  %23 = load i32, ptr addrspace(271) %5, align 16, !dbg !652
  %24 = and i32 %23, 2, !dbg !654
  %25 = icmp eq i32 %24, 0, !dbg !655
  br i1 %25, label %26, label %31, !dbg !656

26:                                               ; preds = %17
  %27 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !657
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 6400, !dbg !659
  store ptr addrspace(271) null, ptr addrspace(271) %28, align 4, !dbg !660
  %29 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !661
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 6404, !dbg !662
  store i32 0, ptr addrspace(271) %30, align 4, !dbg !663
  br label %31, !dbg !664

31:                                               ; preds = %26, %17
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !665
  ret void, !dbg !666
}

; Function Attrs: noimplicitfloat
declare !dbg !667 dso_local void @StgTint_Start(i32 noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !670 dso_local void @BtlCharApi_ObjClearMaskBit3(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !673 dso_local i32 @ScrWarp_Spawn(i32 noundef, ptr noundef, float noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !676 dso_local void @EftStage_SetDrawOn(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !677 dso_local void @EftEmit_TermState(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTransform_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !678 {
  %2 = alloca %struct.EftAbVec, align 16, !DIAssignID !684
    #dbg_assign(i1 poison, !681, !DIExpression(), !684, ptr %2, !DIExpression(), !685)
    #dbg_value(ptr %0, !680, !DIExpression(), !685)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !686
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !687
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !688
    #dbg_value(ptr addrspace(271) %4, !682, !DIExpression(), !685)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !689
    #dbg_value(ptr addrspace(271) %5, !683, !DIExpression(), !685)
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !690
  %7 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %6, i32 noundef 5) #6, !dbg !692
  %8 = icmp eq i32 %7, 0, !dbg !693
  br i1 %8, label %9, label %100, !dbg !694

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 36, !dbg !695
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !695
  tail call void @EftTransform_UpdateNodes(ptr noundef nonnull %0, i32 noundef %11) #8, !dbg !697
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !698
  %13 = load i8, ptr %12, align 1, !dbg !699
  switch i8 %13, label %67 [
    i8 0, label %65
    i8 1, label %14
    i8 2, label %38
  ], !dbg !700

14:                                               ; preds = %9
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1360, !dbg !701
  %16 = load i32, ptr addrspace(271) %15, align 16, !dbg !701
  %17 = and i32 %16, 16, !dbg !704
  %18 = icmp eq i32 %17, 0, !dbg !705
  br i1 %18, label %67, label %19, !dbg !706

19:                                               ; preds = %14
  %20 = load i32, ptr addrspace(271) %10, align 4, !dbg !707
    #dbg_value(ptr %0, !486, !DIExpression(), !709)
    #dbg_value(i32 %20, !487, !DIExpression(), !709)
  %21 = load ptr addrspace(271), ptr %3, align 4, !dbg !711
    #dbg_value(ptr addrspace(271) %21, !488, !DIExpression(), !709)
  switch i32 %20, label %34 [
    i32 6, label %22
    i32 4, label %28
  ], !dbg !712

22:                                               ; preds = %19
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 40, !dbg !713
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 8, !dbg !713
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !714
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 44, !dbg !715
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !716
  tail call void @EftEmit_KillAll(ptr noundef %25, ptr noundef %27) #6, !dbg !717
  br label %34, !dbg !718

28:                                               ; preds = %19
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 768, !dbg !719
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !720
  tail call void @EftEmit_SetNode(ptr noundef %30, i32 noundef 3, i32 noundef 3, ptr noundef null) #6, !dbg !721
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 1368, !dbg !722
  %32 = load i32, ptr addrspace(271) %31, align 8, !dbg !723
  %33 = or i32 %32, 8, !dbg !724
  store i32 %33, ptr addrspace(271) %31, align 8, !dbg !725
  br label %34, !dbg !726

34:                                               ; preds = %19, %22, %28
  tail call void @EftStage_SetDrawOn(i32 noundef 0) #6, !dbg !727
  tail call void @StgTint_Start(i32 noundef 1, i32 noundef 0, float noundef 0.000000e+00) #6, !dbg !728
  %35 = load i32, ptr addrspace(271) %15, align 16, !dbg !729
  %36 = or i32 %35, 256, !dbg !730
  store i32 %36, ptr addrspace(271) %15, align 16, !dbg !731
  %37 = load i32, ptr addrspace(271) %5, align 16, !dbg !732
  tail call void @BtlCharApi_ObjSetMaskBit3(i32 noundef %37) #6, !dbg !733
  br label %62, !dbg !734

38:                                               ; preds = %9
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1380, !dbg !735
  %40 = load float, ptr addrspace(271) %39, align 4, !dbg !736
  %41 = fadd float %40, 1.000000e+00, !dbg !737
  store float %41, ptr addrspace(271) %39, align 4, !dbg !738
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1384, !dbg !739
  %43 = load float, ptr addrspace(271) %42, align 8, !dbg !739
  %44 = fcmp olt float %43, %41, !dbg !741
  br i1 %44, label %45, label %67, !dbg !742

45:                                               ; preds = %38
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1360, !dbg !743
  %47 = load i32, ptr addrspace(271) %46, align 16, !dbg !743
  %48 = and i32 %47, 256, !dbg !746
  %49 = icmp eq i32 %48, 0, !dbg !747
  br i1 %49, label %59, label %50, !dbg !748

50:                                               ; preds = %45
  tail call void @StgTint_Start(i32 noundef 1, i32 noundef 1, float noundef 0.000000e+00) #6, !dbg !749
  %51 = load i32, ptr addrspace(271) %5, align 4, !dbg !751
  tail call void @BtlCharApi_ObjClearMaskBit3(i32 noundef %51) #6, !dbg !752
  %52 = load i32, ptr addrspace(271) %5, align 4, !dbg !753
  call void @BtlCharApi_GetNodePos(i32 noundef %52, i32 noundef 3, ptr noundef nonnull %2) #6, !dbg !754
  %53 = load i32, ptr addrspace(271) %5, align 4, !dbg !755
  %54 = call i32 @ScrWarp_Spawn(i32 noundef %53, ptr noundef nonnull %2, float noundef 0x3FE3333320000000, float noundef 1.000000e+01, float noundef 5.000000e+01, float noundef 1.000000e+01, float noundef 0x3FD9999980000000) #6, !dbg !756
  %55 = load i32, ptr addrspace(271) %5, align 4, !dbg !757
  %56 = call i32 @ScrWarp_Spawn(i32 noundef %55, ptr noundef nonnull %2, float noundef 0x3FE3333320000000, float noundef 1.000000e+01, float noundef 5.000000e+01, float noundef 1.000000e+01, float noundef 0x3FD9999980000000) #6, !dbg !758
  %57 = load i32, ptr addrspace(271) %46, align 16, !dbg !759
  %58 = and i32 %57, -257, !dbg !760
  br label %59, !dbg !761

59:                                               ; preds = %50, %45
  %60 = phi i32 [ %58, %50 ], [ %47, %45 ], !dbg !762
  %61 = or i32 %60, 32, !dbg !763
  store i32 %61, ptr addrspace(271) %46, align 16, !dbg !764
  br label %62, !dbg !765

62:                                               ; preds = %59, %34
  %63 = load i8, ptr %12, align 1, !dbg !766
  %64 = add i8 %63, 1, !dbg !766
  br label %65, !dbg !766

65:                                               ; preds = %62, %9
  %66 = phi i8 [ 1, %9 ], [ %64, %62 ]
  store i8 %66, ptr %12, align 1, !dbg !766
  br label %67, !dbg !767

67:                                               ; preds = %65, %38, %14, %9
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1360, !dbg !767
  %69 = load i32, ptr addrspace(271) %68, align 16, !dbg !767
  %70 = and i32 %69, 96, !dbg !769
  %71 = icmp eq i32 %70, 32, !dbg !769
  br i1 %71, label %72, label %80, !dbg !769

72:                                               ; preds = %67
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1368, !dbg !770
  %74 = load i32, ptr addrspace(271) %73, align 8, !dbg !774
  %75 = or i32 %74, 2, !dbg !775
  store i32 %75, ptr addrspace(271) %73, align 8, !dbg !776
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 768, !dbg !777
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !778
  call void @EftEmit_SetNode(ptr noundef %77, i32 noundef 1, i32 noundef 3, ptr noundef null) #6, !dbg !779
  %78 = load i32, ptr addrspace(271) %68, align 16, !dbg !780
  %79 = or i32 %78, 64, !dbg !781
  store i32 %79, ptr addrspace(271) %68, align 16, !dbg !782
  br label %80, !dbg !783

80:                                               ; preds = %67, %72
  %81 = load i32, ptr addrspace(271) %5, align 4, !dbg !784
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 768, !dbg !785
  %83 = addrspacecast ptr addrspace(271) %82 to ptr, !dbg !786
  call void @EftEmit_RefreshFixedNodes(i32 noundef %81, ptr noundef %83) #6, !dbg !787
  %84 = load i32, ptr addrspace(271) %5, align 4, !dbg !788
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 40, !dbg !789
  %86 = load ptr addrspace(271), ptr addrspace(271) %85, align 8, !dbg !789
  %87 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !790
  call void @EftTransform_SpawnParts(i32 noundef %84, ptr noundef nonnull %0, ptr noundef %87) #8, !dbg !791
  %88 = load i32, ptr addrspace(271) %68, align 16, !dbg !792
  %89 = and i32 %88, 1, !dbg !794
  %90 = icmp eq i32 %89, 0, !dbg !795
  br i1 %90, label %100, label %91, !dbg !796

91:                                               ; preds = %80
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1372, !dbg !797
  %93 = load float, ptr addrspace(271) %92, align 4, !dbg !799
  %94 = fadd float %93, 1.000000e+00, !dbg !800
  store float %94, ptr addrspace(271) %92, align 4, !dbg !801
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1376, !dbg !802
  %96 = load float, ptr addrspace(271) %95, align 16, !dbg !802
  %97 = fcmp ugt float %96, %94, !dbg !804
  br i1 %97, label %100, label %98, !dbg !805

98:                                               ; preds = %91
  %99 = or i32 %88, 4, !dbg !806
  store i32 %99, ptr addrspace(271) %68, align 16, !dbg !808
  br label %100, !dbg !809

100:                                              ; preds = %80, %98, %91, %1
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 36, !dbg !810
  %102 = load i32, ptr addrspace(271) %101, align 4, !dbg !810
  %103 = icmp eq i32 %102, 5, !dbg !812
  br i1 %103, label %104, label %105, !dbg !813

104:                                              ; preds = %100
  call void @EftStage_UpdateSprite() #6, !dbg !814
  br label %105, !dbg !816

105:                                              ; preds = %104, %100
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1360, !dbg !817
  %107 = load i32, ptr addrspace(271) %106, align 16, !dbg !817
  %108 = and i32 %107, 4, !dbg !819
  %109 = icmp eq i32 %108, 0, !dbg !820
  br i1 %109, label %111, label %110, !dbg !821

110:                                              ; preds = %105
  call void @BtlTask_SetDead(ptr noundef nonnull %0) #6, !dbg !822
  br label %111, !dbg !824

111:                                              ; preds = %110, %105
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !825
  ret void, !dbg !826
}

; Function Attrs: noimplicitfloat
declare !dbg !827 dso_local i32 @BtlScene_IsEffectStopped(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !830 dso_local void @BtlCharApi_ObjSetMaskBit3(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !831 dso_local void @EftEmit_RefreshFixedNodes(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !834 dso_local void @EftStage_UpdateSprite() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !837 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTransform_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !838 {
    #dbg_value(ptr %0, !840, !DIExpression(), !842)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !843
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !844
    #dbg_value(ptr addrspace(271) %3, !841, !DIExpression(), !842)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1360, !dbg !845
  %5 = load i32, ptr addrspace(271) %4, align 16, !dbg !845
  %6 = and i32 %5, 1024, !dbg !847
  %7 = icmp eq i32 %6, 0, !dbg !848
  br i1 %7, label %8, label %15, !dbg !849

8:                                                ; preds = %1
  %9 = or disjoint i32 %5, 1024, !dbg !850
  store i32 %9, ptr addrspace(271) %4, align 16, !dbg !852
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 40, !dbg !853
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 8, !dbg !853
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !854
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 44, !dbg !855
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !856
  tail call void @EftEmit_KillAll(ptr noundef %12, ptr noundef %14) #6, !dbg !857
  br label %15, !dbg !858

15:                                               ; preds = %8, %1
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #6, !dbg !859
  ret void, !dbg !860
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTransform_PostUpdate(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !861 {
    #dbg_value(ptr %0, !863, !DIExpression(), !865)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !866
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !867
    #dbg_value(ptr addrspace(271) %3, !864, !DIExpression(), !865)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 40, !dbg !868
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 8, !dbg !868
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !870
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 44, !dbg !871
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !872
  %9 = tail call i32 @EftEmit_UpdateAlive(ptr noundef %6, ptr noundef %8) #6, !dbg !873
  %10 = icmp eq i32 %9, 0, !dbg !874
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1360, !dbg !875
  %12 = load i32, ptr addrspace(271) %11, align 16, !dbg !875
  %13 = and i32 %12, -9, !dbg !876
  %14 = select i1 %10, i32 0, i32 8, !dbg !876
  %15 = or disjoint i32 %13, %14, !dbg !876
  store i32 %15, ptr addrspace(271) %11, align 16, !dbg !875
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1368, !dbg !877
  store i32 0, ptr addrspace(271) %16, align 8, !dbg !878
  ret void, !dbg !879
}

; Function Attrs: noimplicitfloat
declare !dbg !880 dso_local i32 @EftEmit_UpdateAlive(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTransform_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !883 {
    #dbg_value(ptr %0, !885, !DIExpression(), !887)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !888
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !889
    #dbg_value(ptr addrspace(271) %3, !886, !DIExpression(), !887)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 36, !dbg !890
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !890
  %6 = icmp eq i32 %5, 5, !dbg !892
  br i1 %6, label %7, label %14, !dbg !893

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1360, !dbg !894
  %9 = load i32, ptr addrspace(271) %8, align 16, !dbg !894
  %10 = and i32 %9, 512, !dbg !895
  %11 = icmp eq i32 %10, 0, !dbg !896
  br i1 %11, label %14, label %12, !dbg !897

12:                                               ; preds = %7
  %13 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !898
  tail call void @EftStage_DrawSprite(ptr noundef %13) #6, !dbg !900
  br label %14, !dbg !901

14:                                               ; preds = %12, %7, %1
  ret void, !dbg !902
}

; Function Attrs: noimplicitfloat
declare !dbg !903 dso_local void @EftStage_DrawSprite(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTransformMgr_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !906 {
    #dbg_assign(i1 poison, !913, !DIExpression(), !918, ptr poison, !DIExpression(), !919)
    #dbg_value(ptr %0, !908, !DIExpression(), !920)
    #dbg_value(i64 6408, !910, !DIExpression(), !921)
  %2 = tail call i32 @BtlPool_GetCurrent() #6, !dbg !922
    #dbg_value(i32 %2, !912, !DIExpression(), !921)
  %3 = tail call ptr @BtlPool_Alloc(i32 noundef %2, i32 noundef 6408) #6, !dbg !923
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !924
  store ptr addrspace(271) %4, ptr @gEftTransform, align 4, !dbg !925
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 6408) #6, !dbg !926
  %6 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 2, i32 noundef 1392) #6, !dbg !927
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !928
  store ptr addrspace(271) %7, ptr @gEftTransformList, align 4, !dbg !929
    #dbg_assign(i1 poison, !913, !DIExpression(), !930, ptr poison, !DIExpression(), !919)
    #dbg_value(i32 0, !909, !DIExpression(), !920)
    #dbg_value(i64 0, !909, !DIExpression(), !920)
  %8 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !931
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !934
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %9, i32 noundef 0, ptr noundef null, i32 noundef 1, i32 noundef 402) #6, !dbg !935
    #dbg_value(i64 1, !909, !DIExpression(), !920)
  %10 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !931
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 800, !dbg !931
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !934
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %12, i32 noundef 0, ptr noundef null, i32 noundef 1, i32 noundef 426) #6, !dbg !935
    #dbg_value(i64 2, !909, !DIExpression(), !920)
  %13 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !931
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 1600, !dbg !931
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !934
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %15, i32 noundef 0, ptr noundef null, i32 noundef 1, i32 noundef 448) #6, !dbg !935
    #dbg_value(i64 3, !909, !DIExpression(), !920)
  %16 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !931
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 2400, !dbg !931
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !934
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %18, i32 noundef 0, ptr noundef null, i32 noundef 1, i32 noundef 449) #6, !dbg !935
    #dbg_value(i64 4, !909, !DIExpression(), !920)
  %19 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !931
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 3200, !dbg !931
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !934
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %21, i32 noundef 0, ptr noundef null, i32 noundef 1, i32 noundef 459) #6, !dbg !935
    #dbg_value(i64 5, !909, !DIExpression(), !920)
  %22 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !931
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4000, !dbg !931
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !934
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %24, i32 noundef 0, ptr noundef null, i32 noundef 1, i32 noundef 486) #6, !dbg !935
    #dbg_value(i64 6, !909, !DIExpression(), !920)
  %25 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !931
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 4800, !dbg !931
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !934
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %27, i32 noundef 0, ptr noundef null, i32 noundef 1, i32 noundef 508) #6, !dbg !935
    #dbg_value(i64 7, !909, !DIExpression(), !920)
  %28 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !931
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 5600, !dbg !931
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !934
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %30, i32 noundef 0, ptr noundef null, i32 noundef 1, i32 noundef 535) #6, !dbg !935
    #dbg_value(i64 8, !909, !DIExpression(), !920)
  ret void, !dbg !936
}

; Function Attrs: noimplicitfloat
declare !dbg !937 dso_local i32 @BtlPool_GetCurrent() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !940 dso_local ptr @BtlPool_Alloc(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !943 dso_local ptr @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !946 dso_local void @EftEmit_LoadSet(ptr noundef, ptr noundef, i32 noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTransformMgr_Term() local_unnamed_addr #0 !dbg !950 {
    #dbg_value(i32 0, !952, !DIExpression(), !965)
    #dbg_value(i32 0, !952, !DIExpression(), !965)
  %1 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !966
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !969
  tail call void @EftEmit_FreeSet(ptr noundef %2) #6, !dbg !970
    #dbg_value(i32 1, !952, !DIExpression(), !965)
  %3 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !966
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 800, !dbg !966
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !969
  tail call void @EftEmit_FreeSet(ptr noundef %5) #6, !dbg !970
    #dbg_value(i32 2, !952, !DIExpression(), !965)
  %6 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !966
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1600, !dbg !966
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !969
  tail call void @EftEmit_FreeSet(ptr noundef %8) #6, !dbg !970
    #dbg_value(i32 3, !952, !DIExpression(), !965)
  %9 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !966
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 2400, !dbg !966
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !969
  tail call void @EftEmit_FreeSet(ptr noundef %11) #6, !dbg !970
    #dbg_value(i32 4, !952, !DIExpression(), !965)
  %12 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !966
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 3200, !dbg !966
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !969
  tail call void @EftEmit_FreeSet(ptr noundef %14) #6, !dbg !970
    #dbg_value(i32 5, !952, !DIExpression(), !965)
  %15 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !966
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 4000, !dbg !966
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !969
  tail call void @EftEmit_FreeSet(ptr noundef %17) #6, !dbg !970
    #dbg_value(i32 6, !952, !DIExpression(), !965)
  %18 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !966
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4800, !dbg !966
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !969
  tail call void @EftEmit_FreeSet(ptr noundef %20) #6, !dbg !970
    #dbg_value(i32 7, !952, !DIExpression(), !965)
  %21 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !966
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 5600, !dbg !966
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !969
  tail call void @EftEmit_FreeSet(ptr noundef %23) #6, !dbg !970
    #dbg_value(i32 8, !952, !DIExpression(), !965)
  %24 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !971
    #dbg_value(ptr addrspace(271) %24, !953, !DIExpression(), !972)
  %25 = tail call i32 @BtlPool_GetCurrent() #6, !dbg !973
    #dbg_value(i32 %25, !964, !DIExpression(), !972)
  %26 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !974
  tail call void @BtlPool_Free(i32 noundef %25, ptr noundef %26) #6, !dbg !975
  store ptr addrspace(271) null, ptr @gEftTransform, align 4, !dbg !976
  ret void, !dbg !977
}

; Function Attrs: noimplicitfloat
declare !dbg !978 dso_local void @EftEmit_FreeSet(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !981 dso_local void @BtlPool_Free(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTransformMgr_Update() local_unnamed_addr #0 !dbg !982 {
    #dbg_value(i32 0, !984, !DIExpression(), !985)
    #dbg_value(i32 0, !984, !DIExpression(), !985)
  %1 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !986
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !989
  tail call void @EftEmit_BeginFrame(ptr noundef %2) #6, !dbg !990
    #dbg_value(i32 1, !984, !DIExpression(), !985)
  %3 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !986
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 800, !dbg !986
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !989
  tail call void @EftEmit_BeginFrame(ptr noundef %5) #6, !dbg !990
    #dbg_value(i32 2, !984, !DIExpression(), !985)
  %6 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !986
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1600, !dbg !986
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !989
  tail call void @EftEmit_BeginFrame(ptr noundef %8) #6, !dbg !990
    #dbg_value(i32 3, !984, !DIExpression(), !985)
  %9 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !986
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 2400, !dbg !986
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !989
  tail call void @EftEmit_BeginFrame(ptr noundef %11) #6, !dbg !990
    #dbg_value(i32 4, !984, !DIExpression(), !985)
  %12 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !986
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 3200, !dbg !986
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !989
  tail call void @EftEmit_BeginFrame(ptr noundef %14) #6, !dbg !990
    #dbg_value(i32 5, !984, !DIExpression(), !985)
  %15 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !986
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 4000, !dbg !986
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !989
  tail call void @EftEmit_BeginFrame(ptr noundef %17) #6, !dbg !990
    #dbg_value(i32 6, !984, !DIExpression(), !985)
  %18 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !986
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4800, !dbg !986
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !989
  tail call void @EftEmit_BeginFrame(ptr noundef %20) #6, !dbg !990
    #dbg_value(i32 7, !984, !DIExpression(), !985)
  %21 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !986
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 5600, !dbg !986
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !989
  tail call void @EftEmit_BeginFrame(ptr noundef %23) #6, !dbg !990
    #dbg_value(i32 8, !984, !DIExpression(), !985)
  ret void, !dbg !991
}

; Function Attrs: noimplicitfloat
declare !dbg !992 dso_local void @EftEmit_BeginFrame(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftTransform_Start(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !993 {
  %2 = alloca %struct.EftTransformArg, align 8, !DIAssignID !1000
    #dbg_assign(i1 poison, !998, !DIExpression(), !1000, ptr %2, !DIExpression(), !1001)
    #dbg_value(ptr %0, !997, !DIExpression(), !1001)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !1002
  %3 = load i64, ptr %0, align 4, !dbg !1003
  store i64 %3, ptr %2, align 8, !dbg !1003, !DIAssignID !1004
    #dbg_assign(i1 poison, !998, !DIExpression(), !1004, ptr %2, !DIExpression(), !1001)
  %4 = trunc i64 %3 to i32, !dbg !1005
  %5 = tail call i32 @Port_StoryCh9QuietRevert(i32 noundef %4) #6, !dbg !1008
  %6 = icmp eq i32 %5, 0, !dbg !1009
  br i1 %6, label %7, label %21, !dbg !1010

7:                                                ; preds = %1
  %8 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !1011
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 6404, !dbg !1013
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1013
  %11 = icmp eq i32 %10, 0, !dbg !1014
  br i1 %11, label %12, label %21, !dbg !1015

12:                                               ; preds = %7
  %13 = load ptr addrspace(271), ptr @gEftTransformList, align 4, !dbg !1016
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !1016
  %15 = call ptr @BtlTaskList_AddTail(ptr noundef %14, ptr noundef nonnull @gEftTransformClass, ptr noundef nonnull %2) #6, !dbg !1017
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !1018
    #dbg_value(ptr addrspace(271) %16, !999, !DIExpression(), !1001)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !1019
  br i1 %17, label %21, label %18, !dbg !1021

18:                                               ; preds = %12
  %19 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !1022
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 6400, !dbg !1023
  store ptr addrspace(271) %16, ptr addrspace(271) %20, align 4, !dbg !1024
  br label %21, !dbg !1025

21:                                               ; preds = %12, %7, %1, %18
  %22 = phi i32 [ 1, %18 ], [ 0, %1 ], [ 0, %7 ], [ 0, %12 ], !dbg !1001
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !1026
  ret i32 %22, !dbg !1027
}

; Function Attrs: noimplicitfloat
declare !dbg !1028 dso_local i32 @Port_StoryCh9QuietRevert(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1031 dso_local ptr @BtlTaskList_AddTail(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftTransform_Flash() local_unnamed_addr #5 !dbg !1034 {
  %1 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !1038
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 6400, !dbg !1039
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !1040
    #dbg_value(ptr addrspace(271) %3, !1036, !DIExpression(), !1041)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1042
  br i1 %4, label %15, label %5, !dbg !1044

5:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) poison, !1037, !DIExpression(), !1041)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 6404, !dbg !1045
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1045
  %8 = icmp eq i32 %7, 0, !dbg !1047
  br i1 %8, label %15, label %9, !dbg !1048

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !1049
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !1050
    #dbg_value(ptr addrspace(271) %11, !1037, !DIExpression(), !1041)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1360, !dbg !1051
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !1052
  %14 = or i32 %13, 16, !dbg !1053
  store i32 %14, ptr addrspace(271) %12, align 16, !dbg !1054
  br label %15, !dbg !1055

15:                                               ; preds = %5, %0, %9
  %16 = phi i32 [ 1, %9 ], [ 0, %0 ], [ 0, %5 ], !dbg !1041
  ret i32 %16, !dbg !1056
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftTransform_End() local_unnamed_addr #5 !dbg !1057 {
  %1 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !1061
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 6400, !dbg !1062
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !1063
    #dbg_value(ptr addrspace(271) %3, !1059, !DIExpression(), !1064)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1065
  br i1 %4, label %19, label %5, !dbg !1067

5:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) poison, !1060, !DIExpression(), !1064)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 6404, !dbg !1068
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1068
  %8 = icmp eq i32 %7, 0, !dbg !1070
  br i1 %8, label %19, label %9, !dbg !1071

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !1072
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !1073
    #dbg_value(ptr addrspace(271) %11, !1060, !DIExpression(), !1064)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1360, !dbg !1074
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !1075
  %14 = or i32 %13, 3, !dbg !1076
  store i32 %14, ptr addrspace(271) %12, align 16, !dbg !1077
  %15 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !1078
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 6400, !dbg !1079
  store ptr addrspace(271) null, ptr addrspace(271) %16, align 4, !dbg !1080
  %17 = load ptr addrspace(271), ptr @gEftTransform, align 4, !dbg !1081
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 6404, !dbg !1082
  store i32 0, ptr addrspace(271) %18, align 4, !dbg !1083
  br label %19, !dbg !1084

19:                                               ; preds = %5, %0, %9
  %20 = phi i32 [ 1, %9 ], [ 0, %0 ], [ 0, %5 ], !dbg !1064
  ret i32 %20, !dbg !1085
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #7 = { nounwind }
attributes #8 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/eft_ab_b.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "EftTransform_SpawnParts", scope: !11, file: !11, line: 68, type: !12, scopeLine: 68, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !72, keyInstructions: true)
!11 = !DIFile(filename: "src/battle/eft_ab_b.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{null, !14, !17, !38}
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !15, line: 17, baseType: !16)
!15 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!16 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAbTask", file: !19, line: 34, baseType: !20)
!19 = !DIFile(filename: "include/battle/eft_ab.h", directory: "/src")
!20 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAbTask", file: !19, line: 27, size: 480, elements: !21)
!21 = !{!22, !25, !26, !30, !33, !37}
!22 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !20, file: !19, line: 28, baseType: !23, size: 8)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !15, line: 14, baseType: !24)
!24 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !20, file: !19, line: 29, baseType: !23, size: 8, offset: 8)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !20, file: !19, line: 30, baseType: !27, size: 304, offset: 16)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 304, elements: !28)
!28 = !{!29}
!29 = !DISubrange(count: 38)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !20, file: !19, line: 31, baseType: !31, size: 32, offset: 320)
!31 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 32)
!32 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !20, file: !19, line: 32, baseType: !34, size: 96, offset: 352)
!34 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 96, elements: !35)
!35 = !{!36}
!36 = !DISubrange(count: 12)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !20, file: !19, line: 33, baseType: !32, size: 32, offset: 448)
!38 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !39, size: 64)
!39 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAbSet", file: !19, line: 274, baseType: !40)
!40 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAbSet", file: !19, line: 269, size: 6400, elements: !41)
!41 = !{!42, !46, !50, !68}
!42 = !DIDerivedType(tag: DW_TAG_member, name: "mask", scope: !40, file: !19, line: 270, baseType: !43, size: 32)
!43 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !44, size: 32)
!44 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !15, line: 18, baseType: !45)
!45 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !40, file: !19, line: 271, baseType: !47, size: 64, offset: 32)
!47 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 64, elements: !48)
!48 = !{!49}
!49 = !DISubrange(count: 2)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "part", scope: !40, file: !19, line: 272, baseType: !51, size: 2432, offset: 96)
!51 = !DICompositeType(tag: DW_TAG_array_type, baseType: !52, size: 2432, elements: !66)
!52 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAbPart", file: !19, line: 267, baseType: !53)
!53 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAbPart", file: !19, line: 264, size: 128, elements: !54)
!54 = !{!55, !62}
!55 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !53, file: !19, line: 265, baseType: !56, size: 32)
!56 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 32)
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAbPartDef", file: !19, line: 262, baseType: !58)
!58 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAbPartDef", file: !19, line: 259, size: 16, elements: !59)
!59 = !{!60, !61}
!60 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !58, file: !19, line: 260, baseType: !23, size: 8)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !58, file: !19, line: 261, baseType: !23, size: 8, offset: 8)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !53, file: !19, line: 266, baseType: !63, size: 96, offset: 32)
!63 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 96, elements: !64)
!64 = !{!65}
!65 = !DISubrange(count: 3)
!66 = !{!67}
!67 = !DISubrange(count: 19)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "unk13C", scope: !40, file: !19, line: 273, baseType: !69, size: 3872, offset: 2528)
!69 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 3872, elements: !70)
!70 = !{!71}
!71 = !DISubrange(count: 484)
!72 = !{!73, !74, !75, !76, !116, !117, !118, !123}
!73 = !DILocalVariable(name: "objId", arg: 1, scope: !10, file: !11, line: 68, type: !14)
!74 = !DILocalVariable(name: "task", arg: 2, scope: !10, file: !11, line: 68, type: !17)
!75 = !DILocalVariable(name: "set", arg: 3, scope: !10, file: !11, line: 68, type: !38)
!76 = !DILocalVariable(name: "w", scope: !10, file: !11, line: 69, type: !77)
!77 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !78, size: 32)
!78 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTransform", file: !19, line: 312, baseType: !79)
!79 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTransform", file: !19, line: 297, size: 11136, elements: !80)
!80 = !{!81, !91, !92, !98, !100, !104, !108, !109, !110, !111, !112, !113, !114, !115}
!81 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !79, file: !19, line: 298, baseType: !82, size: 128, align: 128)
!82 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAbVec", file: !19, line: 24, baseType: !83)
!83 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAbVec", file: !19, line: 22, size: 128, align: 128, elements: !84)
!84 = !{!85, !88, !89, !90}
!85 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !83, file: !19, line: 23, baseType: !86, size: 32)
!86 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !15, line: 21, baseType: !87)
!87 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !83, file: !19, line: 23, baseType: !86, size: 32, offset: 32)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !83, file: !19, line: 23, baseType: !86, size: 32, offset: 64)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !83, file: !19, line: 23, baseType: !86, size: 32, offset: 96)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !79, file: !19, line: 299, baseType: !82, size: 128, align: 128, offset: 128)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !79, file: !19, line: 300, baseType: !93, size: 64, offset: 256)
!93 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTransformArg", file: !19, line: 280, baseType: !94)
!94 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTransformArg", file: !19, line: 277, size: 64, elements: !95)
!95 = !{!96, !97}
!96 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !94, file: !19, line: 278, baseType: !14, size: 32)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !94, file: !19, line: 279, baseType: !14, size: 32, offset: 32)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !79, file: !19, line: 301, baseType: !99, size: 32, offset: 320)
!99 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !39, size: 32)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !79, file: !19, line: 302, baseType: !101, size: 5792, offset: 352)
!101 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 5792, elements: !102)
!102 = !{!103}
!103 = !DISubrange(count: 724)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !79, file: !19, line: 303, baseType: !105, size: 4736, offset: 6144)
!105 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 4736, elements: !106)
!106 = !{!107}
!107 = !DISubrange(count: 592)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !79, file: !19, line: 304, baseType: !14, size: 32, offset: 10880)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !79, file: !19, line: 305, baseType: !86, size: 32, offset: 10912)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "groups", scope: !79, file: !19, line: 306, baseType: !14, size: 32, offset: 10944)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "endTimer", scope: !79, file: !19, line: 307, baseType: !86, size: 32, offset: 10976)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "endFrames", scope: !79, file: !19, line: 308, baseType: !86, size: 32, offset: 11008)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !79, file: !19, line: 309, baseType: !86, size: 32, offset: 11040)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !79, file: !19, line: 310, baseType: !86, size: 32, offset: 11072)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "unk56C", scope: !79, file: !19, line: 311, baseType: !14, size: 32, offset: 11104)
!116 = !DILocalVariable(name: "part", scope: !10, file: !11, line: 70, type: !14)
!117 = !DILocalVariable(name: "sub", scope: !10, file: !11, line: 71, type: !14)
!118 = !DILocalVariable(name: "def", scope: !119, file: !11, line: 75, type: !56)
!119 = distinct !DILexicalBlock(scope: !120, file: !11, line: 74, column: 39)
!120 = distinct !DILexicalBlock(scope: !121, file: !11, line: 74, column: 13)
!121 = distinct !DILexicalBlock(scope: !122, file: !11, line: 73, column: 41)
!122 = distinct !DILexicalBlock(scope: !10, file: !11, line: 73, column: 5)
!123 = !DILocalVariable(name: "spawn", scope: !124, file: !11, line: 78, type: !14)
!124 = distinct !DILexicalBlock(scope: !125, file: !11, line: 77, column: 52)
!125 = distinct !DILexicalBlock(scope: !119, file: !11, line: 77, column: 13)
!126 = !DILocation(line: 0, scope: !10)
!127 = !DILocation(line: 69, column: 45, scope: !10)
!128 = !DILocation(line: 69, column: 45, scope: !10, atomGroup: 1, atomRank: 2)
!129 = !DILocation(line: 73, column: 5, scope: !10, atomGroup: 54, atomRank: 1)
!130 = !DILocation(line: 74, column: 19, scope: !120)
!131 = !DILocation(line: 74, column: 13, scope: !120)
!132 = !DILocation(line: 74, column: 29, scope: !120)
!133 = !DILocation(line: 74, column: 24, scope: !120)
!134 = !DILocation(line: 74, column: 24, scope: !120, atomGroup: 5, atomRank: 2)
!135 = !DILocation(line: 74, column: 24, scope: !120, atomGroup: 5, atomRank: 1)
!136 = !DILocation(line: 75, column: 49, scope: !119)
!137 = !DILocation(line: 75, column: 65, scope: !119, atomGroup: 6, atomRank: 2)
!138 = !DILocation(line: 0, scope: !119)
!139 = !DILocation(line: 77, column: 38, scope: !125)
!140 = !DILocation(line: 77, column: 31, scope: !125, atomGroup: 51, atomRank: 1)
!141 = !DILocation(line: 77, column: 13, scope: !119, atomGroup: 52, atomRank: 1)
!142 = !DILocation(line: 78, column: 90, scope: !124)
!143 = !DILocation(line: 78, column: 96, scope: !124)
!144 = !DILocation(line: 78, column: 111, scope: !124)
!145 = !DILocation(line: 78, column: 29, scope: !124, atomGroup: 10, atomRank: 2)
!146 = !DILocation(line: 0, scope: !124)
!147 = !DILocation(line: 80, column: 27, scope: !148, atomGroup: 11, atomRank: 2)
!148 = distinct !DILexicalBlock(scope: !124, file: !11, line: 80, column: 21)
!149 = !DILocation(line: 80, column: 27, scope: !148, atomGroup: 11, atomRank: 1)
!150 = !DILocation(line: 81, column: 112, scope: !151)
!151 = distinct !DILexicalBlock(scope: !148, file: !11, line: 80, column: 33)
!152 = !DILocation(line: 81, column: 21, scope: !151)
!153 = !DILocation(line: 82, column: 17, scope: !151)
!154 = !DILocation(line: 77, column: 48, scope: !125, atomGroup: 12, atomRank: 2)
!155 = !DILocation(line: 77, column: 33, scope: !125)
!156 = !DILocation(line: 77, column: 31, scope: !125, atomGroup: 8, atomRank: 1)
!157 = !DILocation(line: 77, column: 13, scope: !119, atomGroup: 9, atomRank: 1)
!158 = distinct !{!158, !159, !160}
!159 = !DILocation(line: 77, column: 13, scope: !119)
!160 = !DILocation(line: 83, column: 13, scope: !119)
!161 = !DILocation(line: 73, column: 37, scope: !122, atomGroup: 14, atomRank: 2)
!162 = !DILocation(line: 73, column: 25, scope: !122, atomGroup: 3, atomRank: 1)
!163 = !DILocation(line: 73, column: 5, scope: !10, atomGroup: 4, atomRank: 1)
!164 = distinct !{!164, !165, !166}
!165 = !DILocation(line: 73, column: 5, scope: !10)
!166 = !DILocation(line: 85, column: 5, scope: !10)
!167 = !DILocation(line: 86, column: 1, scope: !10, atomGroup: 16, atomRank: 1)
!168 = !DISubprogram(name: "EftEmit_GetFlagsFromMask", scope: !11, file: !11, line: 52, type: !169, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!169 = !DISubroutineType(types: !170)
!170 = !{!14, !38, !171, !14, !14, !14, !14, !14, !14}
!171 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!172 = !DISubprogram(name: "EftEmit_Spawn", scope: !11, file: !11, line: 54, type: !173, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!173 = !DISubroutineType(types: !174)
!174 = !{null, !38, !171, !171, !175, !175, !14, !14, !14, !14, !14, !14, !86}
!175 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !82, size: 64)
!176 = distinct !DISubprogram(name: "EftTransform_GetSet", scope: !11, file: !11, line: 89, type: !177, scopeLine: 89, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !179, keyInstructions: true)
!177 = !DISubroutineType(types: !178)
!178 = !{!38, !14}
!179 = !{!180, !181}
!180 = !DILocalVariable(name: "kind", arg: 1, scope: !176, file: !11, line: 89, type: !14)
!181 = !DILocalVariable(name: "set", scope: !176, file: !11, line: 90, type: !99)
!182 = !DILocation(line: 0, scope: !176)
!183 = !DILocation(line: 92, column: 5, scope: !176, atomGroup: 2, atomRank: 1)
!184 = !DILocation(line: 94, column: 16, scope: !185)
!185 = distinct !DILexicalBlock(scope: !176, file: !11, line: 92, column: 19)
!186 = !DILocation(line: 95, column: 9, scope: !185, atomGroup: 4, atomRank: 1)
!187 = !DILocation(line: 100, column: 16, scope: !185)
!188 = !DILocation(line: 100, column: 16, scope: !185, atomGroup: 5, atomRank: 2)
!189 = !DILocation(line: 101, column: 9, scope: !185, atomGroup: 6, atomRank: 1)
!190 = !DILocation(line: 103, column: 16, scope: !185)
!191 = !DILocation(line: 103, column: 16, scope: !185, atomGroup: 7, atomRank: 2)
!192 = !DILocation(line: 104, column: 9, scope: !185, atomGroup: 8, atomRank: 1)
!193 = !DILocation(line: 106, column: 16, scope: !185)
!194 = !DILocation(line: 106, column: 16, scope: !185, atomGroup: 9, atomRank: 2)
!195 = !DILocation(line: 107, column: 9, scope: !185, atomGroup: 10, atomRank: 1)
!196 = !DILocation(line: 109, column: 16, scope: !185)
!197 = !DILocation(line: 109, column: 16, scope: !185, atomGroup: 11, atomRank: 2)
!198 = !DILocation(line: 110, column: 9, scope: !185, atomGroup: 12, atomRank: 1)
!199 = !DILocation(line: 112, column: 16, scope: !185)
!200 = !DILocation(line: 112, column: 16, scope: !185, atomGroup: 13, atomRank: 2)
!201 = !DILocation(line: 113, column: 9, scope: !185, atomGroup: 14, atomRank: 1)
!202 = !DILocation(line: 115, column: 16, scope: !185)
!203 = !DILocation(line: 115, column: 16, scope: !185, atomGroup: 15, atomRank: 2)
!204 = !DILocation(line: 116, column: 9, scope: !185, atomGroup: 16, atomRank: 1)
!205 = !DILocation(line: 118, column: 16, scope: !185)
!206 = !DILocation(line: 118, column: 16, scope: !185, atomGroup: 17, atomRank: 2)
!207 = !DILocation(line: 119, column: 9, scope: !185, atomGroup: 18, atomRank: 1)
!208 = !DILocation(line: 121, column: 12, scope: !176, atomGroup: 20, atomRank: 2)
!209 = !DILocation(line: 121, column: 5, scope: !176, atomGroup: 20, atomRank: 1)
!210 = distinct !DISubprogram(name: "EftTransform_HasStartGroup", scope: !11, file: !11, line: 125, type: !211, scopeLine: 125, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !213, keyInstructions: true)
!211 = !DISubroutineType(types: !212)
!212 = !{!14, !14}
!213 = !{!214}
!214 = !DILocalVariable(name: "kind", arg: 1, scope: !210, file: !11, line: 125, type: !14)
!215 = !DILocation(line: 0, scope: !210)
!216 = !DILocation(line: 126, column: 14, scope: !217, atomGroup: 1, atomRank: 1)
!217 = distinct !DILexicalBlock(scope: !210, file: !11, line: 126, column: 9)
!218 = !DILocation(line: 130, column: 1, scope: !210, atomGroup: 4, atomRank: 1)
!219 = distinct !DISubprogram(name: "EftTransform_UpdateNodes", scope: !11, file: !11, line: 133, type: !220, scopeLine: 133, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !222, keyInstructions: true)
!220 = !DISubroutineType(types: !221)
!221 = !{null, !17, !14}
!222 = !{!223, !224, !225, !234, !235, !237, !242, !244, !247, !251, !252, !255, !256, !259}
!223 = !DILocalVariable(name: "task", arg: 1, scope: !219, file: !11, line: 133, type: !17)
!224 = !DILocalVariable(name: "kind", arg: 2, scope: !219, file: !11, line: 133, type: !14)
!225 = !DILocalVariable(name: "m", scope: !219, file: !11, line: 134, type: !226)
!226 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !227, line: 27, baseType: !228)
!227 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!228 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !227, line: 25, size: 512, elements: !229)
!229 = !{!230}
!230 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !228, file: !227, line: 26, baseType: !231, size: 512)
!231 = !DICompositeType(tag: DW_TAG_array_type, baseType: !87, size: 512, elements: !232)
!232 = !{!233, !233}
!233 = !DISubrange(count: 4)
!234 = !DILocalVariable(name: "w", scope: !219, file: !11, line: 135, type: !77)
!235 = !DILocalVariable(name: "arg", scope: !219, file: !11, line: 136, type: !236)
!236 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !93, size: 32)
!237 = !DILocalVariable(name: "__r2l1", scope: !238, file: !11, line: 151, type: !14)
!238 = distinct !DILexicalBlock(scope: !239, file: !11, line: 151, column: 14)
!239 = distinct !DILexicalBlock(scope: !240, file: !11, line: 150, column: 56)
!240 = distinct !DILexicalBlock(scope: !241, file: !11, line: 150, column: 13)
!241 = distinct !DILexicalBlock(scope: !219, file: !11, line: 138, column: 19)
!242 = !DILocalVariable(name: "__r2l2", scope: !238, file: !11, line: 151, type: !243)
!243 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 32)
!244 = !DILocalVariable(name: "node", scope: !245, file: !11, line: 155, type: !14)
!245 = distinct !DILexicalBlock(scope: !246, file: !11, line: 154, column: 56)
!246 = distinct !DILexicalBlock(scope: !241, file: !11, line: 154, column: 13)
!247 = !DILocalVariable(name: "__r2l3", scope: !248, file: !11, line: 170, type: !14)
!248 = distinct !DILexicalBlock(scope: !249, file: !11, line: 170, column: 14)
!249 = distinct !DILexicalBlock(scope: !250, file: !11, line: 169, column: 57)
!250 = distinct !DILexicalBlock(scope: !241, file: !11, line: 169, column: 13)
!251 = !DILocalVariable(name: "__r2l4", scope: !248, file: !11, line: 170, type: !243)
!252 = !DILocalVariable(name: "objId", scope: !253, file: !11, line: 179, type: !14)
!253 = distinct !DILexicalBlock(scope: !254, file: !11, line: 178, column: 34)
!254 = distinct !DILexicalBlock(scope: !241, file: !11, line: 178, column: 13)
!255 = !DILocalVariable(name: "partner", scope: !253, file: !11, line: 180, type: !14)
!256 = !DILocalVariable(name: "objId", scope: !257, file: !11, line: 197, type: !14)
!257 = distinct !DILexicalBlock(scope: !258, file: !11, line: 196, column: 34)
!258 = distinct !DILexicalBlock(scope: !241, file: !11, line: 196, column: 13)
!259 = !DILocalVariable(name: "partner", scope: !257, file: !11, line: 198, type: !14)
!260 = distinct !DIAssignID()
!261 = !DILocation(line: 0, scope: !219)
!262 = !DILocation(line: 134, column: 5, scope: !219)
!263 = !DILocation(line: 135, column: 45, scope: !219)
!264 = !DILocation(line: 135, column: 45, scope: !219, atomGroup: 1, atomRank: 2)
!265 = !DILocation(line: 136, column: 48, scope: !219, atomGroup: 2, atomRank: 2)
!266 = !DILocation(line: 138, column: 5, scope: !219, atomGroup: 3, atomRank: 1)
!267 = !DILocation(line: 140, column: 41, scope: !268)
!268 = distinct !DILexicalBlock(scope: !241, file: !11, line: 140, column: 13)
!269 = !DILocation(line: 140, column: 13, scope: !268)
!270 = !DILocation(line: 140, column: 13, scope: !268, atomGroup: 4, atomRank: 2)
!271 = !DILocation(line: 140, column: 13, scope: !268, atomGroup: 4, atomRank: 1)
!272 = !DILocation(line: 141, column: 22, scope: !273)
!273 = distinct !DILexicalBlock(scope: !274, file: !11, line: 141, column: 17)
!274 = distinct !DILexicalBlock(scope: !268, file: !11, line: 140, column: 57)
!275 = !DILocation(line: 141, column: 17, scope: !273, atomGroup: 5, atomRank: 1)
!276 = !DILocation(line: 0, scope: !273)
!277 = !DILocation(line: 147, column: 36, scope: !241)
!278 = !DILocation(line: 147, column: 49, scope: !241)
!279 = !DILocation(line: 147, column: 9, scope: !241)
!280 = !DILocation(line: 148, column: 9, scope: !241, atomGroup: 8, atomRank: 1)
!281 = !DILocation(line: 150, column: 41, scope: !240)
!282 = !DILocation(line: 150, column: 13, scope: !240)
!283 = !DILocation(line: 150, column: 13, scope: !240, atomGroup: 9, atomRank: 2)
!284 = !DILocation(line: 150, column: 13, scope: !240, atomGroup: 9, atomRank: 1)
!285 = !DILocation(line: 151, column: 69, scope: !238)
!286 = !DILocation(line: 151, column: 38, scope: !238, atomGroup: 10, atomRank: 2)
!287 = !DILocation(line: 0, scope: !238)
!288 = !DILocation(line: 151, column: 110, scope: !238)
!289 = !DILocation(line: 151, column: 134, scope: !238)
!290 = !DILocation(line: 151, column: 118, scope: !238)
!291 = !DILocation(line: 152, column: 16, scope: !239)
!292 = !DILocation(line: 152, column: 23, scope: !239)
!293 = !DILocation(line: 152, column: 23, scope: !239, atomGroup: 12, atomRank: 2)
!294 = !DILocation(line: 152, column: 23, scope: !239, atomGroup: 12, atomRank: 1)
!295 = !DILocation(line: 153, column: 9, scope: !239)
!296 = !DILocation(line: 154, column: 41, scope: !246)
!297 = !DILocation(line: 154, column: 13, scope: !246)
!298 = !DILocation(line: 154, column: 13, scope: !246, atomGroup: 13, atomRank: 2)
!299 = !DILocation(line: 154, column: 13, scope: !246, atomGroup: 13, atomRank: 1)
!300 = !DILocation(line: 155, column: 55, scope: !245)
!301 = !DILocation(line: 155, column: 24, scope: !245, atomGroup: 14, atomRank: 2)
!302 = !DILocation(line: 0, scope: !245)
!303 = !DILocation(line: 157, column: 32, scope: !245)
!304 = !DILocation(line: 157, column: 29, scope: !245)
!305 = !DILocation(line: 157, column: 13, scope: !245)
!306 = !DILocation(line: 158, column: 16, scope: !245)
!307 = !DILocation(line: 158, column: 23, scope: !245)
!308 = !DILocation(line: 158, column: 23, scope: !245, atomGroup: 15, atomRank: 2)
!309 = !DILocation(line: 158, column: 23, scope: !245, atomGroup: 15, atomRank: 1)
!310 = !DILocation(line: 159, column: 16, scope: !245)
!311 = !DILocation(line: 159, column: 22, scope: !245)
!312 = !DILocation(line: 159, column: 22, scope: !245, atomGroup: 16, atomRank: 2)
!313 = !DILocation(line: 159, column: 22, scope: !245, atomGroup: 16, atomRank: 1)
!314 = !DILocation(line: 160, column: 40, scope: !245)
!315 = !DILocation(line: 160, column: 53, scope: !245)
!316 = !DILocation(line: 160, column: 13, scope: !245)
!317 = !DILocation(line: 161, column: 40, scope: !245)
!318 = !DILocation(line: 161, column: 13, scope: !245)
!319 = !DILocation(line: 162, column: 26, scope: !245)
!320 = !DILocation(line: 162, column: 22, scope: !245)
!321 = !DILocation(line: 162, column: 32, scope: !245)
!322 = !DILocation(line: 162, column: 31, scope: !245)
!323 = !DILocation(line: 162, column: 44, scope: !245)
!324 = !DILocation(line: 162, column: 43, scope: !245)
!325 = !DILocation(line: 162, column: 56, scope: !245)
!326 = !DILocation(line: 162, column: 55, scope: !245)
!327 = !DILocation(line: 162, column: 13, scope: !245)
!328 = !DILocation(line: 163, column: 13, scope: !245)
!329 = !DILocation(line: 164, column: 9, scope: !245)
!330 = !DILocation(line: 165, column: 41, scope: !331)
!331 = distinct !DILexicalBlock(scope: !241, file: !11, line: 165, column: 13)
!332 = !DILocation(line: 165, column: 13, scope: !331)
!333 = !DILocation(line: 165, column: 13, scope: !331, atomGroup: 17, atomRank: 2)
!334 = !DILocation(line: 165, column: 13, scope: !331, atomGroup: 17, atomRank: 1)
!335 = !DILocation(line: 166, column: 32, scope: !336)
!336 = distinct !DILexicalBlock(scope: !331, file: !11, line: 165, column: 57)
!337 = !DILocation(line: 166, column: 29, scope: !336)
!338 = !DILocation(line: 166, column: 13, scope: !336)
!339 = !DILocation(line: 167, column: 16, scope: !336)
!340 = !DILocation(line: 167, column: 23, scope: !336)
!341 = !DILocation(line: 167, column: 23, scope: !336, atomGroup: 18, atomRank: 2)
!342 = !DILocation(line: 167, column: 23, scope: !336, atomGroup: 18, atomRank: 1)
!343 = !DILocation(line: 168, column: 9, scope: !336)
!344 = !DILocation(line: 169, column: 41, scope: !250)
!345 = !DILocation(line: 169, column: 13, scope: !250)
!346 = !DILocation(line: 169, column: 13, scope: !250, atomGroup: 19, atomRank: 2)
!347 = !DILocation(line: 169, column: 13, scope: !250, atomGroup: 19, atomRank: 1)
!348 = !DILocation(line: 170, column: 69, scope: !248)
!349 = !DILocation(line: 170, column: 38, scope: !248, atomGroup: 20, atomRank: 2)
!350 = !DILocation(line: 0, scope: !248)
!351 = !DILocation(line: 170, column: 111, scope: !248)
!352 = !DILocation(line: 170, column: 135, scope: !248)
!353 = !DILocation(line: 170, column: 119, scope: !248)
!354 = !DILocation(line: 171, column: 16, scope: !249)
!355 = !DILocation(line: 171, column: 23, scope: !249)
!356 = !DILocation(line: 171, column: 23, scope: !249, atomGroup: 22, atomRank: 2)
!357 = !DILocation(line: 171, column: 23, scope: !249, atomGroup: 22, atomRank: 1)
!358 = !DILocation(line: 172, column: 9, scope: !249)
!359 = !DILocation(line: 173, column: 16, scope: !360)
!360 = distinct !DILexicalBlock(scope: !241, file: !11, line: 173, column: 13)
!361 = !DILocation(line: 173, column: 22, scope: !360)
!362 = !DILocation(line: 173, column: 22, scope: !360, atomGroup: 23, atomRank: 2)
!363 = !DILocation(line: 173, column: 22, scope: !360, atomGroup: 23, atomRank: 1)
!364 = !DILocation(line: 174, column: 40, scope: !365)
!365 = distinct !DILexicalBlock(scope: !360, file: !11, line: 173, column: 31)
!366 = !DILocation(line: 174, column: 53, scope: !365)
!367 = !DILocation(line: 174, column: 13, scope: !365)
!368 = !DILocation(line: 175, column: 9, scope: !365)
!369 = !DILocation(line: 178, column: 18, scope: !254)
!370 = !DILocation(line: 178, column: 24, scope: !254)
!371 = !DILocation(line: 178, column: 24, scope: !254, atomGroup: 25, atomRank: 2)
!372 = !DILocation(line: 178, column: 13, scope: !254, atomGroup: 25, atomRank: 1)
!373 = !DILocation(line: 179, column: 30, scope: !253, atomGroup: 26, atomRank: 2)
!374 = !DILocation(line: 0, scope: !253)
!375 = !DILocation(line: 180, column: 27, scope: !253, atomGroup: 27, atomRank: 2)
!376 = !DILocation(line: 182, column: 45, scope: !377)
!377 = distinct !DILexicalBlock(scope: !253, file: !11, line: 182, column: 17)
!378 = !DILocation(line: 182, column: 17, scope: !377)
!379 = !DILocation(line: 182, column: 17, scope: !377, atomGroup: 28, atomRank: 2)
!380 = !DILocation(line: 182, column: 17, scope: !377, atomGroup: 28, atomRank: 1)
!381 = !DILocation(line: 183, column: 26, scope: !382)
!382 = distinct !DILexicalBlock(scope: !377, file: !11, line: 182, column: 61)
!383 = !DILocation(line: 183, column: 26, scope: !382, atomGroup: 29, atomRank: 2)
!384 = !DILocation(line: 183, column: 26, scope: !382, atomGroup: 29, atomRank: 1)
!385 = !DILocation(line: 184, column: 13, scope: !382)
!386 = !DILocation(line: 184, column: 32, scope: !387, atomGroup: 30, atomRank: 2)
!387 = distinct !DILexicalBlock(scope: !377, file: !11, line: 184, column: 24)
!388 = !DILocation(line: 184, column: 37, scope: !387, atomGroup: 30, atomRank: 1)
!389 = !DILocation(line: 188, column: 20, scope: !390)
!390 = distinct !DILexicalBlock(scope: !253, file: !11, line: 188, column: 17)
!391 = !DILocation(line: 184, column: 40, scope: !387)
!392 = !DILocation(line: 184, column: 40, scope: !387, atomGroup: 31, atomRank: 2)
!393 = !DILocation(line: 184, column: 37, scope: !387, atomGroup: 31, atomRank: 1)
!394 = !DILocation(line: 186, column: 26, scope: !395, atomGroup: 33, atomRank: 2)
!395 = distinct !DILexicalBlock(scope: !387, file: !11, line: 184, column: 81)
!396 = !DILocation(line: 186, column: 26, scope: !395, atomGroup: 33, atomRank: 1)
!397 = !DILocation(line: 187, column: 13, scope: !395)
!398 = !DILocation(line: 188, column: 26, scope: !390)
!399 = !DILocation(line: 188, column: 26, scope: !390, atomGroup: 34, atomRank: 2)
!400 = !DILocation(line: 188, column: 26, scope: !390, atomGroup: 34, atomRank: 1)
!401 = !DILocation(line: 189, column: 52, scope: !402)
!402 = distinct !DILexicalBlock(scope: !390, file: !11, line: 188, column: 35)
!403 = !DILocation(line: 189, column: 17, scope: !402)
!404 = !DILocation(line: 190, column: 36, scope: !402)
!405 = !DILocation(line: 190, column: 33, scope: !402)
!406 = !DILocation(line: 190, column: 17, scope: !402)
!407 = !DILocation(line: 191, column: 20, scope: !402)
!408 = !DILocation(line: 191, column: 27, scope: !402)
!409 = !DILocation(line: 191, column: 27, scope: !402, atomGroup: 35, atomRank: 2)
!410 = !DILocation(line: 191, column: 27, scope: !402, atomGroup: 35, atomRank: 1)
!411 = !DILocation(line: 192, column: 13, scope: !402)
!412 = !DILocation(line: 196, column: 18, scope: !258)
!413 = !DILocation(line: 196, column: 24, scope: !258)
!414 = !DILocation(line: 196, column: 24, scope: !258, atomGroup: 37, atomRank: 2)
!415 = !DILocation(line: 196, column: 13, scope: !258, atomGroup: 37, atomRank: 1)
!416 = !DILocation(line: 197, column: 30, scope: !257, atomGroup: 38, atomRank: 2)
!417 = !DILocation(line: 0, scope: !257)
!418 = !DILocation(line: 198, column: 27, scope: !257, atomGroup: 39, atomRank: 2)
!419 = !DILocation(line: 200, column: 45, scope: !420)
!420 = distinct !DILexicalBlock(scope: !257, file: !11, line: 200, column: 17)
!421 = !DILocation(line: 200, column: 17, scope: !420)
!422 = !DILocation(line: 200, column: 17, scope: !420, atomGroup: 40, atomRank: 2)
!423 = !DILocation(line: 200, column: 17, scope: !420, atomGroup: 40, atomRank: 1)
!424 = !DILocation(line: 201, column: 26, scope: !425)
!425 = distinct !DILexicalBlock(scope: !420, file: !11, line: 200, column: 61)
!426 = !DILocation(line: 201, column: 26, scope: !425, atomGroup: 41, atomRank: 2)
!427 = !DILocation(line: 201, column: 26, scope: !425, atomGroup: 41, atomRank: 1)
!428 = !DILocation(line: 202, column: 13, scope: !425)
!429 = !DILocation(line: 202, column: 32, scope: !430, atomGroup: 42, atomRank: 2)
!430 = distinct !DILexicalBlock(scope: !420, file: !11, line: 202, column: 24)
!431 = !DILocation(line: 202, column: 37, scope: !430, atomGroup: 42, atomRank: 1)
!432 = !DILocation(line: 206, column: 20, scope: !433)
!433 = distinct !DILexicalBlock(scope: !257, file: !11, line: 206, column: 17)
!434 = !DILocation(line: 202, column: 40, scope: !430)
!435 = !DILocation(line: 202, column: 40, scope: !430, atomGroup: 43, atomRank: 2)
!436 = !DILocation(line: 202, column: 37, scope: !430, atomGroup: 43, atomRank: 1)
!437 = !DILocation(line: 204, column: 26, scope: !438, atomGroup: 45, atomRank: 2)
!438 = distinct !DILexicalBlock(scope: !430, file: !11, line: 202, column: 81)
!439 = !DILocation(line: 204, column: 26, scope: !438, atomGroup: 45, atomRank: 1)
!440 = !DILocation(line: 205, column: 13, scope: !438)
!441 = !DILocation(line: 206, column: 26, scope: !433)
!442 = !DILocation(line: 206, column: 26, scope: !433, atomGroup: 46, atomRank: 2)
!443 = !DILocation(line: 206, column: 26, scope: !433, atomGroup: 46, atomRank: 1)
!444 = !DILocation(line: 207, column: 52, scope: !445)
!445 = distinct !DILexicalBlock(scope: !433, file: !11, line: 206, column: 35)
!446 = !DILocation(line: 207, column: 17, scope: !445)
!447 = !DILocation(line: 208, column: 36, scope: !445)
!448 = !DILocation(line: 208, column: 33, scope: !445)
!449 = !DILocation(line: 208, column: 17, scope: !445)
!450 = !DILocation(line: 209, column: 20, scope: !445)
!451 = !DILocation(line: 209, column: 27, scope: !445)
!452 = !DILocation(line: 209, column: 27, scope: !445, atomGroup: 47, atomRank: 2)
!453 = !DILocation(line: 209, column: 27, scope: !445, atomGroup: 47, atomRank: 1)
!454 = !DILocation(line: 210, column: 13, scope: !445)
!455 = !DILocation(line: 214, column: 36, scope: !241)
!456 = !DILocation(line: 214, column: 46, scope: !241)
!457 = !DILocation(line: 214, column: 9, scope: !241)
!458 = !DILocation(line: 215, column: 9, scope: !241, atomGroup: 49, atomRank: 1)
!459 = !DILocation(line: 217, column: 1, scope: !219)
!460 = !DILocation(line: 217, column: 1, scope: !219, atomGroup: 50, atomRank: 1)
!461 = !DISubprogram(name: "BtlCharApi_ObjTestAttr", scope: !11, file: !11, line: 41, type: !462, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!462 = !DISubroutineType(types: !463)
!463 = !{!14, !14, !464}
!464 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !15, line: 20, baseType: !465)
!465 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!466 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !11, file: !11, line: 39, type: !467, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!467 = !DISubroutineType(types: !468)
!468 = !{null, !14, !14, !175}
!469 = !DISubprogram(name: "BtlCharApi_ObjGetAttrKind", scope: !11, file: !11, line: 42, type: !462, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!470 = !DISubprogram(name: "EftEmit_SetNode", scope: !11, file: !11, line: 58, type: !471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!471 = !DISubroutineType(types: !472)
!472 = !{null, !171, !14, !14, !175}
!473 = !DISubprogram(name: "BtlCharApi_GetNodeMtx", scope: !11, file: !11, line: 40, type: !474, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!474 = !DISubroutineType(types: !475)
!475 = !{null, !14, !14, !476}
!476 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !226, size: 64)
!477 = !DISubprogram(name: "Vec4_Set", scope: !11, file: !11, line: 26, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!478 = !DISubroutineType(types: !479)
!479 = !{null, !175, !86, !86, !86, !86}
!480 = !DISubprogram(name: "Vec3_Normalize", scope: !11, file: !11, line: 27, type: !481, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!481 = !DISubroutineType(types: !482)
!482 = !{null, !175, !175}
!483 = !DISubprogram(name: "BtlCharApi_GetPartnerObjId", scope: !11, file: !11, line: 38, type: !211, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!484 = distinct !DISubprogram(name: "EftTransform_OnFlash", scope: !11, file: !11, line: 220, type: !220, scopeLine: 220, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !485, keyInstructions: true)
!485 = !{!486, !487, !488}
!486 = !DILocalVariable(name: "task", arg: 1, scope: !484, file: !11, line: 220, type: !17)
!487 = !DILocalVariable(name: "kind", arg: 2, scope: !484, file: !11, line: 220, type: !14)
!488 = !DILocalVariable(name: "w", scope: !484, file: !11, line: 221, type: !77)
!489 = !DILocation(line: 0, scope: !484)
!490 = !DILocation(line: 221, column: 45, scope: !484)
!491 = !DILocation(line: 221, column: 45, scope: !484, atomGroup: 1, atomRank: 2)
!492 = !DILocation(line: 223, column: 5, scope: !484, atomGroup: 2, atomRank: 1)
!493 = !DILocation(line: 225, column: 28, scope: !494)
!494 = distinct !DILexicalBlock(scope: !484, file: !11, line: 223, column: 19)
!495 = !DILocation(line: 225, column: 25, scope: !494)
!496 = !DILocation(line: 225, column: 36, scope: !494)
!497 = !DILocation(line: 225, column: 33, scope: !494)
!498 = !DILocation(line: 225, column: 9, scope: !494)
!499 = !DILocation(line: 226, column: 9, scope: !494, atomGroup: 3, atomRank: 1)
!500 = !DILocation(line: 228, column: 28, scope: !494)
!501 = !DILocation(line: 228, column: 25, scope: !494)
!502 = !DILocation(line: 228, column: 9, scope: !494)
!503 = !DILocation(line: 229, column: 12, scope: !494)
!504 = !DILocation(line: 229, column: 19, scope: !494)
!505 = !DILocation(line: 229, column: 19, scope: !494, atomGroup: 4, atomRank: 2)
!506 = !DILocation(line: 229, column: 19, scope: !494, atomGroup: 4, atomRank: 1)
!507 = !DILocation(line: 230, column: 9, scope: !494, atomGroup: 5, atomRank: 1)
!508 = !DILocation(line: 232, column: 1, scope: !484, atomGroup: 6, atomRank: 1)
!509 = !DISubprogram(name: "EftEmit_KillAll", scope: !11, file: !11, line: 56, type: !510, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!510 = !DISubroutineType(types: !511)
!511 = !{null, !38, !171}
!512 = distinct !DISubprogram(name: "EftTransform_Init", scope: !11, file: !11, line: 235, type: !513, scopeLine: 235, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !516, keyInstructions: true)
!513 = !DISubroutineType(types: !514)
!514 = !{null, !17, !515}
!515 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !93, size: 64)
!516 = !{!517, !518, !519, !520}
!517 = !DILocalVariable(name: "task", arg: 1, scope: !512, file: !11, line: 235, type: !17)
!518 = !DILocalVariable(name: "req", arg: 2, scope: !512, file: !11, line: 235, type: !515)
!519 = !DILocalVariable(name: "w", scope: !512, file: !11, line: 236, type: !77)
!520 = !DILocalVariable(name: "arg", scope: !512, file: !11, line: 237, type: !236)
!521 = !DILocation(line: 0, scope: !512)
!522 = !DILocation(line: 236, column: 45, scope: !512)
!523 = !DILocation(line: 236, column: 45, scope: !512, atomGroup: 1, atomRank: 2)
!524 = !DILocation(line: 239, column: 12, scope: !512)
!525 = !DILocation(line: 239, column: 5, scope: !512)
!526 = !DILocation(line: 240, column: 15, scope: !512, atomGroup: 2, atomRank: 2)
!527 = !DILocation(line: 241, column: 12, scope: !512, atomGroup: 3, atomRank: 1)
!528 = !DILocation(line: 242, column: 42, scope: !512)
!529 = !DILocation(line: 242, column: 16, scope: !512)
!530 = !DILocation(line: 242, column: 49, scope: !512, atomGroup: 4, atomRank: 2)
!531 = !DILocation(line: 242, column: 8, scope: !512)
!532 = !DILocation(line: 243, column: 18, scope: !533, atomGroup: 5, atomRank: 2)
!533 = distinct !DILexicalBlock(scope: !512, file: !11, line: 243, column: 9)
!534 = !DILocation(line: 243, column: 18, scope: !533, atomGroup: 5, atomRank: 1)
!535 = !DILocation(line: 246, column: 32, scope: !512)
!536 = !DILocation(line: 246, column: 5, scope: !512)
!537 = !DILocation(line: 247, column: 18, scope: !512)
!538 = !DILocation(line: 247, column: 14, scope: !512)
!539 = !DILocation(line: 247, column: 5, scope: !512)
!540 = !DILocation(line: 248, column: 39, scope: !512)
!541 = !DILocation(line: 0, scope: !176, inlinedAt: !542)
!542 = distinct !DILocation(line: 248, column: 14, scope: !512)
!543 = !DILocation(line: 92, column: 5, scope: !176, inlinedAt: !542, atomGroup: 2, atomRank: 1)
!544 = !DILocation(line: 94, column: 16, scope: !185, inlinedAt: !542)
!545 = !DILocation(line: 95, column: 9, scope: !185, inlinedAt: !542, atomGroup: 4, atomRank: 1)
!546 = !DILocation(line: 100, column: 16, scope: !185, inlinedAt: !542)
!547 = !DILocation(line: 100, column: 16, scope: !185, inlinedAt: !542, atomGroup: 5, atomRank: 2)
!548 = !DILocation(line: 101, column: 9, scope: !185, inlinedAt: !542, atomGroup: 6, atomRank: 1)
!549 = !DILocation(line: 103, column: 16, scope: !185, inlinedAt: !542)
!550 = !DILocation(line: 103, column: 16, scope: !185, inlinedAt: !542, atomGroup: 7, atomRank: 2)
!551 = !DILocation(line: 104, column: 9, scope: !185, inlinedAt: !542, atomGroup: 8, atomRank: 1)
!552 = !DILocation(line: 106, column: 16, scope: !185, inlinedAt: !542)
!553 = !DILocation(line: 106, column: 16, scope: !185, inlinedAt: !542, atomGroup: 9, atomRank: 2)
!554 = !DILocation(line: 107, column: 9, scope: !185, inlinedAt: !542, atomGroup: 10, atomRank: 1)
!555 = !DILocation(line: 109, column: 16, scope: !185, inlinedAt: !542)
!556 = !DILocation(line: 109, column: 16, scope: !185, inlinedAt: !542, atomGroup: 11, atomRank: 2)
!557 = !DILocation(line: 110, column: 9, scope: !185, inlinedAt: !542, atomGroup: 12, atomRank: 1)
!558 = !DILocation(line: 112, column: 16, scope: !185, inlinedAt: !542)
!559 = !DILocation(line: 112, column: 16, scope: !185, inlinedAt: !542, atomGroup: 13, atomRank: 2)
!560 = !DILocation(line: 113, column: 9, scope: !185, inlinedAt: !542, atomGroup: 14, atomRank: 1)
!561 = !DILocation(line: 115, column: 16, scope: !185, inlinedAt: !542)
!562 = !DILocation(line: 115, column: 16, scope: !185, inlinedAt: !542, atomGroup: 15, atomRank: 2)
!563 = !DILocation(line: 116, column: 9, scope: !185, inlinedAt: !542, atomGroup: 16, atomRank: 1)
!564 = !DILocation(line: 118, column: 16, scope: !185, inlinedAt: !542)
!565 = !DILocation(line: 118, column: 16, scope: !185, inlinedAt: !542, atomGroup: 17, atomRank: 2)
!566 = !DILocation(line: 119, column: 9, scope: !185, inlinedAt: !542, atomGroup: 18, atomRank: 1)
!567 = !DILocation(line: 121, column: 12, scope: !176, inlinedAt: !542, atomGroup: 20, atomRank: 2)
!568 = !DILocation(line: 248, column: 8, scope: !512)
!569 = !DILocation(line: 248, column: 12, scope: !512, atomGroup: 7, atomRank: 1)
!570 = !DILocation(line: 249, column: 34, scope: !512)
!571 = !DILocation(line: 249, column: 31, scope: !512)
!572 = !DILocation(line: 249, column: 5, scope: !512)
!573 = !DILocation(line: 250, column: 8, scope: !512)
!574 = !DILocation(line: 250, column: 14, scope: !512, atomGroup: 8, atomRank: 1)
!575 = !DILocation(line: 251, column: 41, scope: !576)
!576 = distinct !DILexicalBlock(scope: !512, file: !11, line: 251, column: 9)
!577 = !DILocation(line: 0, scope: !210, inlinedAt: !578)
!578 = distinct !DILocation(line: 251, column: 9, scope: !576)
!579 = !DILocation(line: 126, column: 14, scope: !217, inlinedAt: !578, atomGroup: 1, atomRank: 1)
!580 = !DILocation(line: 251, column: 9, scope: !576, atomGroup: 9, atomRank: 1)
!581 = !DILocation(line: 252, column: 12, scope: !582)
!582 = distinct !DILexicalBlock(scope: !576, file: !11, line: 251, column: 48)
!583 = !DILocation(line: 252, column: 19, scope: !582)
!584 = !DILocation(line: 252, column: 19, scope: !582, atomGroup: 10, atomRank: 2)
!585 = !DILocation(line: 252, column: 19, scope: !582, atomGroup: 10, atomRank: 1)
!586 = !DILocation(line: 253, column: 28, scope: !582)
!587 = !DILocation(line: 253, column: 25, scope: !582)
!588 = !DILocation(line: 253, column: 9, scope: !582)
!589 = !DILocation(line: 254, column: 5, scope: !582)
!590 = !DILocation(line: 255, column: 32, scope: !512)
!591 = !DILocation(line: 255, column: 5, scope: !512)
!592 = !DILocation(line: 256, column: 8, scope: !512)
!593 = !DILocation(line: 256, column: 14, scope: !512)
!594 = !DILocation(line: 256, column: 14, scope: !512, atomGroup: 11, atomRank: 2)
!595 = !DILocation(line: 256, column: 14, scope: !512, atomGroup: 11, atomRank: 1)
!596 = !DILocation(line: 257, column: 44, scope: !512)
!597 = !DILocation(line: 257, column: 41, scope: !512)
!598 = !DILocation(line: 257, column: 20, scope: !512, atomGroup: 12, atomRank: 3)
!599 = !DILocation(line: 257, column: 20, scope: !512, atomGroup: 12, atomRank: 2)
!600 = !DILocation(line: 257, column: 8, scope: !512)
!601 = !DILocation(line: 257, column: 18, scope: !512, atomGroup: 12, atomRank: 1)
!602 = !DILocation(line: 258, column: 5, scope: !512)
!603 = !DILocation(line: 258, column: 20, scope: !512)
!604 = !DILocation(line: 258, column: 25, scope: !512, atomGroup: 13, atomRank: 1)
!605 = !DILocation(line: 259, column: 1, scope: !512, atomGroup: 14, atomRank: 1)
!606 = !DISubprogram(name: "memset", scope: !11, file: !11, line: 24, type: !607, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!607 = !DISubroutineType(types: !608)
!608 = !{!171, !171, !14, !44}
!609 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !11, file: !11, line: 37, type: !610, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!610 = !DISubroutineType(types: !611)
!611 = !{!86, !14}
!612 = !DISubprogram(name: "EftEmit_InitState", scope: !11, file: !11, line: 50, type: !510, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!613 = !DISubprogram(name: "EftEmit_GetEndFrames", scope: !11, file: !11, line: 49, type: !614, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!614 = !DISubroutineType(types: !615)
!615 = !{!14, !38}
!616 = distinct !DISubprogram(name: "EftTransform_Term", scope: !11, file: !11, line: 262, type: !617, scopeLine: 262, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !619, keyInstructions: true)
!617 = !DISubroutineType(types: !618)
!618 = !{null, !17}
!619 = !{!620, !621, !622, !623}
!620 = !DILocalVariable(name: "task", arg: 1, scope: !616, file: !11, line: 262, type: !17)
!621 = !DILocalVariable(name: "pos", scope: !616, file: !11, line: 263, type: !82)
!622 = !DILocalVariable(name: "w", scope: !616, file: !11, line: 264, type: !77)
!623 = !DILocalVariable(name: "arg", scope: !616, file: !11, line: 265, type: !236)
!624 = distinct !DIAssignID()
!625 = !DILocation(line: 0, scope: !616)
!626 = !DILocation(line: 263, column: 5, scope: !616)
!627 = !DILocation(line: 264, column: 45, scope: !616)
!628 = !DILocation(line: 264, column: 45, scope: !616, atomGroup: 1, atomRank: 2)
!629 = !DILocation(line: 267, column: 12, scope: !630)
!630 = distinct !DILexicalBlock(scope: !616, file: !11, line: 267, column: 9)
!631 = !DILocation(line: 267, column: 18, scope: !630)
!632 = !DILocation(line: 267, column: 18, scope: !630, atomGroup: 3, atomRank: 2)
!633 = !DILocation(line: 267, column: 18, scope: !630, atomGroup: 3, atomRank: 1)
!634 = !DILocation(line: 265, column: 48, scope: !616, atomGroup: 2, atomRank: 2)
!635 = !DILocation(line: 268, column: 9, scope: !636)
!636 = distinct !DILexicalBlock(scope: !630, file: !11, line: 267, column: 27)
!637 = !DILocation(line: 269, column: 42, scope: !636)
!638 = !DILocation(line: 269, column: 9, scope: !636)
!639 = !DILocation(line: 270, column: 36, scope: !636)
!640 = !DILocation(line: 270, column: 9, scope: !636)
!641 = !DILocation(line: 271, column: 28, scope: !636)
!642 = !DILocation(line: 271, column: 9, scope: !636)
!643 = !DILocation(line: 272, column: 28, scope: !636)
!644 = !DILocation(line: 272, column: 9, scope: !636)
!645 = !DILocation(line: 273, column: 5, scope: !636)
!646 = !DILocation(line: 274, column: 5, scope: !616)
!647 = !DILocation(line: 275, column: 26, scope: !616)
!648 = !DILocation(line: 275, column: 23, scope: !616)
!649 = !DILocation(line: 275, column: 34, scope: !616)
!650 = !DILocation(line: 275, column: 31, scope: !616)
!651 = !DILocation(line: 275, column: 5, scope: !616)
!652 = !DILocation(line: 276, column: 14, scope: !653)
!653 = distinct !DILexicalBlock(scope: !616, file: !11, line: 276, column: 9)
!654 = !DILocation(line: 276, column: 20, scope: !653)
!655 = !DILocation(line: 276, column: 20, scope: !653, atomGroup: 4, atomRank: 2)
!656 = !DILocation(line: 276, column: 9, scope: !653, atomGroup: 4, atomRank: 1)
!657 = !DILocation(line: 277, column: 9, scope: !658)
!658 = distinct !DILexicalBlock(scope: !653, file: !11, line: 276, column: 30)
!659 = !DILocation(line: 277, column: 24, scope: !658)
!660 = !DILocation(line: 277, column: 29, scope: !658, atomGroup: 5, atomRank: 1)
!661 = !DILocation(line: 278, column: 9, scope: !658)
!662 = !DILocation(line: 278, column: 24, scope: !658)
!663 = !DILocation(line: 278, column: 29, scope: !658, atomGroup: 6, atomRank: 1)
!664 = !DILocation(line: 279, column: 5, scope: !658)
!665 = !DILocation(line: 280, column: 1, scope: !616)
!666 = !DILocation(line: 280, column: 1, scope: !616, atomGroup: 7, atomRank: 1)
!667 = !DISubprogram(name: "StgTint_Start", scope: !11, file: !11, line: 64, type: !668, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!668 = !DISubroutineType(types: !669)
!669 = !{null, !44, !14, !86}
!670 = !DISubprogram(name: "BtlCharApi_ObjClearMaskBit3", scope: !11, file: !11, line: 44, type: !671, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!671 = !DISubroutineType(types: !672)
!672 = !{null, !14}
!673 = !DISubprogram(name: "ScrWarp_Spawn", scope: !11, file: !11, line: 65, type: !674, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!674 = !DISubroutineType(types: !675)
!675 = !{!14, !14, !175, !86, !86, !86, !86, !86}
!676 = !DISubprogram(name: "EftStage_SetDrawOn", scope: !11, file: !11, line: 61, type: !671, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!677 = !DISubprogram(name: "EftEmit_TermState", scope: !11, file: !11, line: 51, type: !510, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!678 = distinct !DISubprogram(name: "EftTransform_Update", scope: !11, file: !11, line: 283, type: !617, scopeLine: 283, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !679, keyInstructions: true)
!679 = !{!680, !681, !682, !683}
!680 = !DILocalVariable(name: "task", arg: 1, scope: !678, file: !11, line: 283, type: !17)
!681 = !DILocalVariable(name: "pos", scope: !678, file: !11, line: 284, type: !82)
!682 = !DILocalVariable(name: "w", scope: !678, file: !11, line: 285, type: !77)
!683 = !DILocalVariable(name: "arg", scope: !678, file: !11, line: 286, type: !236)
!684 = distinct !DIAssignID()
!685 = !DILocation(line: 0, scope: !678)
!686 = !DILocation(line: 284, column: 5, scope: !678)
!687 = !DILocation(line: 285, column: 45, scope: !678)
!688 = !DILocation(line: 285, column: 45, scope: !678, atomGroup: 1, atomRank: 2)
!689 = !DILocation(line: 286, column: 48, scope: !678, atomGroup: 2, atomRank: 2)
!690 = !DILocation(line: 288, column: 40, scope: !691)
!691 = distinct !DILexicalBlock(scope: !678, file: !11, line: 288, column: 9)
!692 = !DILocation(line: 288, column: 10, scope: !691)
!693 = !DILocation(line: 288, column: 10, scope: !691, atomGroup: 3, atomRank: 2)
!694 = !DILocation(line: 288, column: 9, scope: !691, atomGroup: 3, atomRank: 1)
!695 = !DILocation(line: 289, column: 45, scope: !696)
!696 = distinct !DILexicalBlock(scope: !691, file: !11, line: 288, column: 51)
!697 = !DILocation(line: 289, column: 9, scope: !696)
!698 = !DILocation(line: 290, column: 23, scope: !696)
!699 = !DILocation(line: 290, column: 23, scope: !696, atomGroup: 4, atomRank: 3)
!700 = !DILocation(line: 290, column: 9, scope: !696, atomGroup: 4, atomRank: 1)
!701 = !DILocation(line: 295, column: 20, scope: !702)
!702 = distinct !DILexicalBlock(scope: !703, file: !11, line: 295, column: 17)
!703 = distinct !DILexicalBlock(scope: !696, file: !11, line: 290, column: 29)
!704 = !DILocation(line: 295, column: 26, scope: !702)
!705 = !DILocation(line: 295, column: 26, scope: !702, atomGroup: 7, atomRank: 2)
!706 = !DILocation(line: 295, column: 26, scope: !702, atomGroup: 7, atomRank: 1)
!707 = !DILocation(line: 296, column: 49, scope: !708)
!708 = distinct !DILexicalBlock(scope: !702, file: !11, line: 295, column: 35)
!709 = !DILocation(line: 0, scope: !484, inlinedAt: !710)
!710 = distinct !DILocation(line: 296, column: 17, scope: !708)
!711 = !DILocation(line: 221, column: 45, scope: !484, inlinedAt: !710, atomGroup: 1, atomRank: 2)
!712 = !DILocation(line: 223, column: 5, scope: !484, inlinedAt: !710, atomGroup: 2, atomRank: 1)
!713 = !DILocation(line: 225, column: 28, scope: !494, inlinedAt: !710)
!714 = !DILocation(line: 225, column: 25, scope: !494, inlinedAt: !710)
!715 = !DILocation(line: 225, column: 36, scope: !494, inlinedAt: !710)
!716 = !DILocation(line: 225, column: 33, scope: !494, inlinedAt: !710)
!717 = !DILocation(line: 225, column: 9, scope: !494, inlinedAt: !710)
!718 = !DILocation(line: 226, column: 9, scope: !494, inlinedAt: !710, atomGroup: 3, atomRank: 1)
!719 = !DILocation(line: 228, column: 28, scope: !494, inlinedAt: !710)
!720 = !DILocation(line: 228, column: 25, scope: !494, inlinedAt: !710)
!721 = !DILocation(line: 228, column: 9, scope: !494, inlinedAt: !710)
!722 = !DILocation(line: 229, column: 12, scope: !494, inlinedAt: !710)
!723 = !DILocation(line: 229, column: 19, scope: !494, inlinedAt: !710)
!724 = !DILocation(line: 229, column: 19, scope: !494, inlinedAt: !710, atomGroup: 4, atomRank: 2)
!725 = !DILocation(line: 229, column: 19, scope: !494, inlinedAt: !710, atomGroup: 4, atomRank: 1)
!726 = !DILocation(line: 230, column: 9, scope: !494, inlinedAt: !710, atomGroup: 5, atomRank: 1)
!727 = !DILocation(line: 297, column: 17, scope: !708)
!728 = !DILocation(line: 298, column: 17, scope: !708)
!729 = !DILocation(line: 299, column: 26, scope: !708)
!730 = !DILocation(line: 299, column: 26, scope: !708, atomGroup: 8, atomRank: 2)
!731 = !DILocation(line: 299, column: 26, scope: !708, atomGroup: 8, atomRank: 1)
!732 = !DILocation(line: 300, column: 48, scope: !708)
!733 = !DILocation(line: 300, column: 17, scope: !708)
!734 = !DILocation(line: 302, column: 13, scope: !708)
!735 = !DILocation(line: 305, column: 16, scope: !703)
!736 = !DILocation(line: 305, column: 22, scope: !703)
!737 = !DILocation(line: 305, column: 22, scope: !703, atomGroup: 11, atomRank: 2)
!738 = !DILocation(line: 305, column: 22, scope: !703, atomGroup: 11, atomRank: 1)
!739 = !DILocation(line: 306, column: 20, scope: !740)
!740 = distinct !DILexicalBlock(scope: !703, file: !11, line: 306, column: 17)
!741 = !DILocation(line: 306, column: 26, scope: !740, atomGroup: 12, atomRank: 2)
!742 = !DILocation(line: 306, column: 26, scope: !740, atomGroup: 12, atomRank: 1)
!743 = !DILocation(line: 307, column: 24, scope: !744)
!744 = distinct !DILexicalBlock(scope: !745, file: !11, line: 307, column: 21)
!745 = distinct !DILexicalBlock(scope: !740, file: !11, line: 306, column: 38)
!746 = !DILocation(line: 307, column: 30, scope: !744)
!747 = !DILocation(line: 307, column: 30, scope: !744, atomGroup: 13, atomRank: 2)
!748 = !DILocation(line: 307, column: 30, scope: !744, atomGroup: 13, atomRank: 1)
!749 = !DILocation(line: 308, column: 21, scope: !750)
!750 = distinct !DILexicalBlock(scope: !744, file: !11, line: 307, column: 39)
!751 = !DILocation(line: 309, column: 54, scope: !750)
!752 = !DILocation(line: 309, column: 21, scope: !750)
!753 = !DILocation(line: 310, column: 48, scope: !750)
!754 = !DILocation(line: 310, column: 21, scope: !750)
!755 = !DILocation(line: 311, column: 40, scope: !750)
!756 = !DILocation(line: 311, column: 21, scope: !750)
!757 = !DILocation(line: 312, column: 40, scope: !750)
!758 = !DILocation(line: 312, column: 21, scope: !750)
!759 = !DILocation(line: 313, column: 30, scope: !750)
!760 = !DILocation(line: 313, column: 30, scope: !750, atomGroup: 14, atomRank: 2)
!761 = !DILocation(line: 314, column: 17, scope: !750)
!762 = !DILocation(line: 315, column: 26, scope: !745)
!763 = !DILocation(line: 315, column: 26, scope: !745, atomGroup: 15, atomRank: 2)
!764 = !DILocation(line: 315, column: 26, scope: !745, atomGroup: 15, atomRank: 1)
!765 = !DILocation(line: 317, column: 13, scope: !745)
!766 = !DILocation(line: 0, scope: !703)
!767 = !DILocation(line: 320, column: 16, scope: !768)
!768 = distinct !DILexicalBlock(scope: !696, file: !11, line: 320, column: 13)
!769 = !DILocation(line: 320, column: 22, scope: !768, atomGroup: 18, atomRank: 1)
!770 = !DILocation(line: 322, column: 20, scope: !771)
!771 = distinct !DILexicalBlock(scope: !772, file: !11, line: 321, column: 38)
!772 = distinct !DILexicalBlock(scope: !773, file: !11, line: 321, column: 17)
!773 = distinct !DILexicalBlock(scope: !768, file: !11, line: 320, column: 31)
!774 = !DILocation(line: 322, column: 27, scope: !771)
!775 = !DILocation(line: 322, column: 27, scope: !771, atomGroup: 20, atomRank: 2)
!776 = !DILocation(line: 322, column: 27, scope: !771, atomGroup: 20, atomRank: 1)
!777 = !DILocation(line: 323, column: 36, scope: !771)
!778 = !DILocation(line: 323, column: 33, scope: !771)
!779 = !DILocation(line: 323, column: 17, scope: !771)
!780 = !DILocation(line: 324, column: 26, scope: !771)
!781 = !DILocation(line: 324, column: 26, scope: !771, atomGroup: 21, atomRank: 2)
!782 = !DILocation(line: 324, column: 26, scope: !771, atomGroup: 21, atomRank: 1)
!783 = !DILocation(line: 325, column: 13, scope: !771)
!784 = !DILocation(line: 327, column: 40, scope: !696)
!785 = !DILocation(line: 327, column: 50, scope: !696)
!786 = !DILocation(line: 327, column: 47, scope: !696)
!787 = !DILocation(line: 327, column: 9, scope: !696)
!788 = !DILocation(line: 328, column: 38, scope: !696)
!789 = !DILocation(line: 328, column: 54, scope: !696)
!790 = !DILocation(line: 328, column: 51, scope: !696)
!791 = !DILocation(line: 328, column: 9, scope: !696)
!792 = !DILocation(line: 329, column: 16, scope: !793)
!793 = distinct !DILexicalBlock(scope: !696, file: !11, line: 329, column: 13)
!794 = !DILocation(line: 329, column: 22, scope: !793)
!795 = !DILocation(line: 329, column: 22, scope: !793, atomGroup: 22, atomRank: 2)
!796 = !DILocation(line: 329, column: 22, scope: !793, atomGroup: 22, atomRank: 1)
!797 = !DILocation(line: 330, column: 16, scope: !798)
!798 = distinct !DILexicalBlock(scope: !793, file: !11, line: 329, column: 31)
!799 = !DILocation(line: 330, column: 25, scope: !798)
!800 = !DILocation(line: 330, column: 25, scope: !798, atomGroup: 23, atomRank: 2)
!801 = !DILocation(line: 330, column: 25, scope: !798, atomGroup: 23, atomRank: 1)
!802 = !DILocation(line: 331, column: 20, scope: !803)
!803 = distinct !DILexicalBlock(scope: !798, file: !11, line: 331, column: 17)
!804 = !DILocation(line: 331, column: 30, scope: !803, atomGroup: 24, atomRank: 2)
!805 = !DILocation(line: 331, column: 30, scope: !803, atomGroup: 24, atomRank: 1)
!806 = !DILocation(line: 332, column: 26, scope: !807, atomGroup: 25, atomRank: 2)
!807 = distinct !DILexicalBlock(scope: !803, file: !11, line: 331, column: 46)
!808 = !DILocation(line: 332, column: 26, scope: !807, atomGroup: 25, atomRank: 1)
!809 = !DILocation(line: 333, column: 13, scope: !807)
!810 = !DILocation(line: 336, column: 14, scope: !811)
!811 = distinct !DILexicalBlock(scope: !678, file: !11, line: 336, column: 9)
!812 = !DILocation(line: 336, column: 19, scope: !811, atomGroup: 26, atomRank: 2)
!813 = !DILocation(line: 336, column: 19, scope: !811, atomGroup: 26, atomRank: 1)
!814 = !DILocation(line: 337, column: 9, scope: !815)
!815 = distinct !DILexicalBlock(scope: !811, file: !11, line: 336, column: 25)
!816 = !DILocation(line: 338, column: 5, scope: !815)
!817 = !DILocation(line: 339, column: 12, scope: !818)
!818 = distinct !DILexicalBlock(scope: !678, file: !11, line: 339, column: 9)
!819 = !DILocation(line: 339, column: 18, scope: !818)
!820 = !DILocation(line: 339, column: 18, scope: !818, atomGroup: 27, atomRank: 2)
!821 = !DILocation(line: 339, column: 18, scope: !818, atomGroup: 27, atomRank: 1)
!822 = !DILocation(line: 340, column: 9, scope: !823)
!823 = distinct !DILexicalBlock(scope: !818, file: !11, line: 339, column: 27)
!824 = !DILocation(line: 341, column: 5, scope: !823)
!825 = !DILocation(line: 342, column: 1, scope: !678)
!826 = !DILocation(line: 342, column: 1, scope: !678, atomGroup: 28, atomRank: 1)
!827 = !DISubprogram(name: "BtlScene_IsEffectStopped", scope: !11, file: !11, line: 32, type: !828, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!828 = !DISubroutineType(types: !829)
!829 = !{!14, !14, !14}
!830 = !DISubprogram(name: "BtlCharApi_ObjSetMaskBit3", scope: !11, file: !11, line: 43, type: !671, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!831 = !DISubprogram(name: "EftEmit_RefreshFixedNodes", scope: !11, file: !11, line: 59, type: !832, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!832 = !DISubroutineType(types: !833)
!833 = !{null, !14, !171}
!834 = !DISubprogram(name: "EftStage_UpdateSprite", scope: !11, file: !11, line: 62, type: !835, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!835 = !DISubroutineType(types: !836)
!836 = !{null}
!837 = !DISubprogram(name: "BtlTask_SetDead", scope: !11, file: !11, line: 35, type: !617, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!838 = distinct !DISubprogram(name: "EftTransform_Reset", scope: !11, file: !11, line: 345, type: !617, scopeLine: 345, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !839, keyInstructions: true)
!839 = !{!840, !841}
!840 = !DILocalVariable(name: "task", arg: 1, scope: !838, file: !11, line: 345, type: !17)
!841 = !DILocalVariable(name: "w", scope: !838, file: !11, line: 346, type: !77)
!842 = !DILocation(line: 0, scope: !838)
!843 = !DILocation(line: 346, column: 45, scope: !838)
!844 = !DILocation(line: 346, column: 45, scope: !838, atomGroup: 1, atomRank: 2)
!845 = !DILocation(line: 348, column: 14, scope: !846)
!846 = distinct !DILexicalBlock(scope: !838, file: !11, line: 348, column: 9)
!847 = !DILocation(line: 348, column: 20, scope: !846)
!848 = !DILocation(line: 348, column: 20, scope: !846, atomGroup: 2, atomRank: 2)
!849 = !DILocation(line: 348, column: 9, scope: !846, atomGroup: 2, atomRank: 1)
!850 = !DILocation(line: 349, column: 18, scope: !851, atomGroup: 3, atomRank: 2)
!851 = distinct !DILexicalBlock(scope: !846, file: !11, line: 348, column: 30)
!852 = !DILocation(line: 349, column: 18, scope: !851, atomGroup: 3, atomRank: 1)
!853 = !DILocation(line: 350, column: 28, scope: !851)
!854 = !DILocation(line: 350, column: 25, scope: !851)
!855 = !DILocation(line: 350, column: 36, scope: !851)
!856 = !DILocation(line: 350, column: 33, scope: !851)
!857 = !DILocation(line: 350, column: 9, scope: !851)
!858 = !DILocation(line: 351, column: 5, scope: !851)
!859 = !DILocation(line: 352, column: 5, scope: !838)
!860 = !DILocation(line: 353, column: 1, scope: !838, atomGroup: 4, atomRank: 1)
!861 = distinct !DISubprogram(name: "EftTransform_PostUpdate", scope: !11, file: !11, line: 356, type: !617, scopeLine: 356, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !862, keyInstructions: true)
!862 = !{!863, !864}
!863 = !DILocalVariable(name: "task", arg: 1, scope: !861, file: !11, line: 356, type: !17)
!864 = !DILocalVariable(name: "w", scope: !861, file: !11, line: 357, type: !77)
!865 = !DILocation(line: 0, scope: !861)
!866 = !DILocation(line: 357, column: 45, scope: !861)
!867 = !DILocation(line: 357, column: 45, scope: !861, atomGroup: 1, atomRank: 2)
!868 = !DILocation(line: 359, column: 33, scope: !869)
!869 = distinct !DILexicalBlock(scope: !861, file: !11, line: 359, column: 9)
!870 = !DILocation(line: 359, column: 30, scope: !869)
!871 = !DILocation(line: 359, column: 41, scope: !869)
!872 = !DILocation(line: 359, column: 38, scope: !869)
!873 = !DILocation(line: 359, column: 10, scope: !869)
!874 = !DILocation(line: 359, column: 10, scope: !869, atomGroup: 2, atomRank: 2)
!875 = !DILocation(line: 0, scope: !869)
!876 = !DILocation(line: 359, column: 9, scope: !869, atomGroup: 2, atomRank: 1)
!877 = !DILocation(line: 364, column: 8, scope: !861)
!878 = !DILocation(line: 364, column: 15, scope: !861, atomGroup: 5, atomRank: 1)
!879 = !DILocation(line: 365, column: 1, scope: !861, atomGroup: 6, atomRank: 1)
!880 = !DISubprogram(name: "EftEmit_UpdateAlive", scope: !11, file: !11, line: 57, type: !881, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!881 = !DISubroutineType(types: !882)
!882 = !{!14, !38, !171}
!883 = distinct !DISubprogram(name: "EftTransform_Draw", scope: !11, file: !11, line: 368, type: !617, scopeLine: 368, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !884, keyInstructions: true)
!884 = !{!885, !886}
!885 = !DILocalVariable(name: "task", arg: 1, scope: !883, file: !11, line: 368, type: !17)
!886 = !DILocalVariable(name: "w", scope: !883, file: !11, line: 369, type: !77)
!887 = !DILocation(line: 0, scope: !883)
!888 = !DILocation(line: 369, column: 45, scope: !883)
!889 = !DILocation(line: 369, column: 45, scope: !883, atomGroup: 1, atomRank: 2)
!890 = !DILocation(line: 371, column: 16, scope: !891)
!891 = distinct !DILexicalBlock(scope: !883, file: !11, line: 371, column: 9)
!892 = !DILocation(line: 371, column: 21, scope: !891, atomGroup: 2, atomRank: 2)
!893 = !DILocation(line: 371, column: 26, scope: !891, atomGroup: 2, atomRank: 1)
!894 = !DILocation(line: 371, column: 33, scope: !891)
!895 = !DILocation(line: 371, column: 39, scope: !891)
!896 = !DILocation(line: 371, column: 39, scope: !891, atomGroup: 3, atomRank: 2)
!897 = !DILocation(line: 371, column: 26, scope: !891, atomGroup: 3, atomRank: 1)
!898 = !DILocation(line: 372, column: 29, scope: !899)
!899 = distinct !DILexicalBlock(scope: !891, file: !11, line: 371, column: 49)
!900 = !DILocation(line: 372, column: 9, scope: !899)
!901 = !DILocation(line: 373, column: 5, scope: !899)
!902 = !DILocation(line: 374, column: 1, scope: !883, atomGroup: 4, atomRank: 1)
!903 = !DISubprogram(name: "EftStage_DrawSprite", scope: !11, file: !11, line: 63, type: !904, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!904 = !DISubroutineType(types: !905)
!905 = !{null, !175}
!906 = distinct !DISubprogram(name: "EftTransformMgr_Init", scope: !11, file: !11, line: 377, type: !617, scopeLine: 377, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !907, keyInstructions: true)
!907 = !{!908, !909, !910, !912, !913}
!908 = !DILocalVariable(name: "task", arg: 1, scope: !906, file: !11, line: 377, type: !17)
!909 = !DILocalVariable(name: "i", scope: !906, file: !11, line: 378, type: !14)
!910 = !DILocalVariable(name: "__r2l5", scope: !911, file: !11, line: 380, type: !465)
!911 = distinct !DILexicalBlock(scope: !906, file: !11, line: 380, column: 22)
!912 = !DILocalVariable(name: "__r2l6", scope: !911, file: !11, line: 380, type: !14)
!913 = !DILocalVariable(name: "ids", scope: !914, file: !11, line: 384, type: !915)
!914 = distinct !DILexicalBlock(scope: !906, file: !11, line: 383, column: 5)
!915 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 256, elements: !916)
!916 = !{!917}
!917 = !DISubrange(count: 8)
!918 = distinct !DIAssignID()
!919 = !DILocation(line: 0, scope: !914)
!920 = !DILocation(line: 0, scope: !906)
!921 = !DILocation(line: 0, scope: !911)
!922 = !DILocation(line: 380, column: 94, scope: !911, atomGroup: 3, atomRank: 2)
!923 = !DILocation(line: 380, column: 117, scope: !911, atomGroup: 1, atomRank: 2)
!924 = !DILocation(line: 380, column: 21, scope: !906, atomGroup: 1, atomRank: 2)
!925 = !DILocation(line: 380, column: 19, scope: !906, atomGroup: 1, atomRank: 1)
!926 = !DILocation(line: 381, column: 5, scope: !906)
!927 = !DILocation(line: 382, column: 25, scope: !906, atomGroup: 4, atomRank: 3)
!928 = !DILocation(line: 382, column: 25, scope: !906, atomGroup: 4, atomRank: 2)
!929 = !DILocation(line: 382, column: 23, scope: !906, atomGroup: 4, atomRank: 1)
!930 = distinct !DIAssignID()
!931 = !DILocation(line: 387, column: 33, scope: !932)
!932 = distinct !DILexicalBlock(scope: !933, file: !11, line: 386, column: 33)
!933 = distinct !DILexicalBlock(scope: !914, file: !11, line: 386, column: 9)
!934 = !DILocation(line: 387, column: 32, scope: !932)
!935 = !DILocation(line: 387, column: 13, scope: !932)
!936 = !DILocation(line: 390, column: 1, scope: !906, atomGroup: 11, atomRank: 1)
!937 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !11, file: !11, line: 29, type: !938, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!938 = !DISubroutineType(types: !939)
!939 = !{!14}
!940 = !DISubprogram(name: "BtlPool_Alloc", scope: !11, file: !11, line: 30, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!941 = !DISubroutineType(types: !942)
!942 = !{!171, !14, !14}
!943 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !11, file: !11, line: 33, type: !944, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!944 = !DISubroutineType(types: !945)
!945 = !{!171, !17, !14, !14}
!946 = !DISubprogram(name: "EftEmit_LoadSet", scope: !11, file: !11, line: 46, type: !947, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!947 = !DISubroutineType(types: !948)
!948 = !{null, !171, !38, !14, !949, !14, !14}
!949 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!950 = distinct !DISubprogram(name: "EftTransformMgr_Term", scope: !11, file: !11, line: 393, type: !835, scopeLine: 393, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !951, keyInstructions: true)
!951 = !{!952, !953, !964}
!952 = !DILocalVariable(name: "i", scope: !950, file: !11, line: 394, type: !14)
!953 = !DILocalVariable(name: "__r2l7", scope: !954, file: !11, line: 399, type: !955)
!954 = distinct !DILexicalBlock(scope: !950, file: !11, line: 399, column: 6)
!955 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !956, size: 32)
!956 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTransformMgr", file: !19, line: 321, baseType: !957)
!957 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTransformMgr", file: !19, line: 317, size: 51264, elements: !958)
!958 = !{!959, !961, !963}
!959 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !957, file: !19, line: 318, baseType: !960, size: 51200)
!960 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 51200, elements: !916)
!961 = !DIDerivedType(tag: DW_TAG_member, name: "task", scope: !957, file: !19, line: 319, baseType: !962, size: 32, offset: 51200)
!962 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 32)
!963 = !DIDerivedType(tag: DW_TAG_member, name: "busy", scope: !957, file: !19, line: 320, baseType: !14, size: 32, offset: 51232)
!964 = !DILocalVariable(name: "__r2l8", scope: !954, file: !11, line: 399, type: !14)
!965 = !DILocation(line: 0, scope: !950)
!966 = !DILocation(line: 397, column: 26, scope: !967)
!967 = distinct !DILexicalBlock(scope: !968, file: !11, line: 396, column: 29)
!968 = distinct !DILexicalBlock(scope: !950, file: !11, line: 396, column: 5)
!969 = !DILocation(line: 397, column: 25, scope: !967)
!970 = !DILocation(line: 397, column: 9, scope: !967)
!971 = !DILocation(line: 399, column: 30, scope: !954, atomGroup: 6, atomRank: 2)
!972 = !DILocation(line: 0, scope: !954)
!973 = !DILocation(line: 399, column: 68, scope: !954, atomGroup: 7, atomRank: 2)
!974 = !DILocation(line: 399, column: 112, scope: !954)
!975 = !DILocation(line: 399, column: 91, scope: !954)
!976 = !DILocation(line: 400, column: 19, scope: !950, atomGroup: 8, atomRank: 1)
!977 = !DILocation(line: 401, column: 1, scope: !950, atomGroup: 9, atomRank: 1)
!978 = !DISubprogram(name: "EftEmit_FreeSet", scope: !11, file: !11, line: 47, type: !979, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!979 = !DISubroutineType(types: !980)
!980 = !{null, !38}
!981 = !DISubprogram(name: "BtlPool_Free", scope: !11, file: !11, line: 31, type: !832, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!982 = distinct !DISubprogram(name: "EftTransformMgr_Update", scope: !11, file: !11, line: 404, type: !835, scopeLine: 404, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !983, keyInstructions: true)
!983 = !{!984}
!984 = !DILocalVariable(name: "i", scope: !982, file: !11, line: 405, type: !14)
!985 = !DILocation(line: 0, scope: !982)
!986 = !DILocation(line: 408, column: 29, scope: !987)
!987 = distinct !DILexicalBlock(scope: !988, file: !11, line: 407, column: 29)
!988 = distinct !DILexicalBlock(scope: !982, file: !11, line: 407, column: 5)
!989 = !DILocation(line: 408, column: 28, scope: !987)
!990 = !DILocation(line: 408, column: 9, scope: !987)
!991 = !DILocation(line: 410, column: 1, scope: !982, atomGroup: 6, atomRank: 1)
!992 = !DISubprogram(name: "EftEmit_BeginFrame", scope: !11, file: !11, line: 48, type: !979, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!993 = distinct !DISubprogram(name: "EftTransform_Start", scope: !11, file: !11, line: 413, type: !994, scopeLine: 413, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !996, keyInstructions: true)
!994 = !DISubroutineType(types: !995)
!995 = !{!14, !515}
!996 = !{!997, !998, !999}
!997 = !DILocalVariable(name: "req", arg: 1, scope: !993, file: !11, line: 413, type: !515)
!998 = !DILocalVariable(name: "arg", scope: !993, file: !11, line: 414, type: !93)
!999 = !DILocalVariable(name: "task", scope: !993, file: !11, line: 415, type: !962)
!1000 = distinct !DIAssignID()
!1001 = !DILocation(line: 0, scope: !993)
!1002 = !DILocation(line: 414, column: 5, scope: !993)
!1003 = !DILocation(line: 414, column: 27, scope: !993, atomGroup: 1, atomRank: 1)
!1004 = distinct !DIAssignID()
!1005 = !DILocation(line: 418, column: 79, scope: !1006)
!1006 = distinct !DILexicalBlock(scope: !1007, file: !11, line: 418, column: 50)
!1007 = distinct !DILexicalBlock(scope: !993, file: !11, line: 418, column: 5)
!1008 = !DILocation(line: 418, column: 50, scope: !1006)
!1009 = !DILocation(line: 418, column: 50, scope: !1006, atomGroup: 2, atomRank: 2)
!1010 = !DILocation(line: 418, column: 50, scope: !1006, atomGroup: 2, atomRank: 1)
!1011 = !DILocation(line: 421, column: 9, scope: !1012)
!1012 = distinct !DILexicalBlock(scope: !993, file: !11, line: 421, column: 9)
!1013 = !DILocation(line: 421, column: 24, scope: !1012)
!1014 = !DILocation(line: 421, column: 29, scope: !1012, atomGroup: 4, atomRank: 2)
!1015 = !DILocation(line: 421, column: 29, scope: !1012, atomGroup: 4, atomRank: 1)
!1016 = !DILocation(line: 424, column: 32, scope: !993)
!1017 = !DILocation(line: 424, column: 12, scope: !993, atomGroup: 6, atomRank: 3)
!1018 = !DILocation(line: 424, column: 12, scope: !993, atomGroup: 6, atomRank: 2)
!1019 = !DILocation(line: 425, column: 14, scope: !1020, atomGroup: 7, atomRank: 2)
!1020 = distinct !DILexicalBlock(scope: !993, file: !11, line: 425, column: 9)
!1021 = !DILocation(line: 425, column: 14, scope: !1020, atomGroup: 7, atomRank: 1)
!1022 = !DILocation(line: 428, column: 5, scope: !993)
!1023 = !DILocation(line: 428, column: 20, scope: !993)
!1024 = !DILocation(line: 428, column: 25, scope: !993, atomGroup: 9, atomRank: 1)
!1025 = !DILocation(line: 429, column: 5, scope: !993, atomGroup: 10, atomRank: 1)
!1026 = !DILocation(line: 430, column: 1, scope: !993)
!1027 = !DILocation(line: 430, column: 1, scope: !993, atomGroup: 11, atomRank: 1)
!1028 = !DISubprogram(name: "Port_StoryCh9QuietRevert", scope: !11, file: !11, line: 418, type: !1029, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1029 = !DISubroutineType(types: !1030)
!1030 = !{!16, !16}
!1031 = !DISubprogram(name: "BtlTaskList_AddTail", scope: !11, file: !11, line: 34, type: !1032, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1032 = !DISubroutineType(types: !1033)
!1033 = !{!17, !171, !171, !171}
!1034 = distinct !DISubprogram(name: "EftTransform_Flash", scope: !11, file: !11, line: 433, type: !938, scopeLine: 433, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1035, keyInstructions: true)
!1035 = !{!1036, !1037}
!1036 = !DILocalVariable(name: "task", scope: !1034, file: !11, line: 434, type: !962)
!1037 = !DILocalVariable(name: "w", scope: !1034, file: !11, line: 435, type: !77)
!1038 = !DILocation(line: 434, column: 39, scope: !1034)
!1039 = !DILocation(line: 434, column: 54, scope: !1034)
!1040 = !DILocation(line: 434, column: 54, scope: !1034, atomGroup: 1, atomRank: 2)
!1041 = !DILocation(line: 0, scope: !1034)
!1042 = !DILocation(line: 437, column: 14, scope: !1043, atomGroup: 2, atomRank: 2)
!1043 = distinct !DILexicalBlock(scope: !1034, file: !11, line: 437, column: 9)
!1044 = !DILocation(line: 437, column: 14, scope: !1043, atomGroup: 2, atomRank: 1)
!1045 = !DILocation(line: 441, column: 24, scope: !1046)
!1046 = distinct !DILexicalBlock(scope: !1034, file: !11, line: 441, column: 9)
!1047 = !DILocation(line: 441, column: 29, scope: !1046, atomGroup: 5, atomRank: 2)
!1048 = !DILocation(line: 441, column: 29, scope: !1046, atomGroup: 5, atomRank: 1)
!1049 = !DILocation(line: 440, column: 15, scope: !1034)
!1050 = !DILocation(line: 440, column: 15, scope: !1034, atomGroup: 4, atomRank: 2)
!1051 = !DILocation(line: 444, column: 8, scope: !1034)
!1052 = !DILocation(line: 444, column: 14, scope: !1034)
!1053 = !DILocation(line: 444, column: 14, scope: !1034, atomGroup: 7, atomRank: 2)
!1054 = !DILocation(line: 444, column: 14, scope: !1034, atomGroup: 7, atomRank: 1)
!1055 = !DILocation(line: 445, column: 5, scope: !1034, atomGroup: 8, atomRank: 1)
!1056 = !DILocation(line: 446, column: 1, scope: !1034, atomGroup: 9, atomRank: 1)
!1057 = distinct !DISubprogram(name: "EftTransform_End", scope: !11, file: !11, line: 449, type: !938, scopeLine: 449, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1058, keyInstructions: true)
!1058 = !{!1059, !1060}
!1059 = !DILocalVariable(name: "task", scope: !1057, file: !11, line: 450, type: !962)
!1060 = !DILocalVariable(name: "w", scope: !1057, file: !11, line: 451, type: !77)
!1061 = !DILocation(line: 450, column: 39, scope: !1057)
!1062 = !DILocation(line: 450, column: 54, scope: !1057)
!1063 = !DILocation(line: 450, column: 54, scope: !1057, atomGroup: 1, atomRank: 2)
!1064 = !DILocation(line: 0, scope: !1057)
!1065 = !DILocation(line: 453, column: 14, scope: !1066, atomGroup: 2, atomRank: 2)
!1066 = distinct !DILexicalBlock(scope: !1057, file: !11, line: 453, column: 9)
!1067 = !DILocation(line: 453, column: 14, scope: !1066, atomGroup: 2, atomRank: 1)
!1068 = !DILocation(line: 457, column: 24, scope: !1069)
!1069 = distinct !DILexicalBlock(scope: !1057, file: !11, line: 457, column: 9)
!1070 = !DILocation(line: 457, column: 29, scope: !1069, atomGroup: 5, atomRank: 2)
!1071 = !DILocation(line: 457, column: 29, scope: !1069, atomGroup: 5, atomRank: 1)
!1072 = !DILocation(line: 456, column: 15, scope: !1057)
!1073 = !DILocation(line: 456, column: 15, scope: !1057, atomGroup: 4, atomRank: 2)
!1074 = !DILocation(line: 460, column: 8, scope: !1057)
!1075 = !DILocation(line: 460, column: 14, scope: !1057)
!1076 = !DILocation(line: 460, column: 14, scope: !1057, atomGroup: 7, atomRank: 2)
!1077 = !DILocation(line: 460, column: 14, scope: !1057, atomGroup: 7, atomRank: 1)
!1078 = !DILocation(line: 461, column: 5, scope: !1057)
!1079 = !DILocation(line: 461, column: 20, scope: !1057)
!1080 = !DILocation(line: 461, column: 25, scope: !1057, atomGroup: 8, atomRank: 1)
!1081 = !DILocation(line: 462, column: 5, scope: !1057)
!1082 = !DILocation(line: 462, column: 20, scope: !1057)
!1083 = !DILocation(line: 462, column: 25, scope: !1057, atomGroup: 9, atomRank: 1)
!1084 = !DILocation(line: 463, column: 5, scope: !1057, atomGroup: 10, atomRank: 1)
!1085 = !DILocation(line: 464, column: 1, scope: !1057, atomGroup: 11, atomRank: 1)
