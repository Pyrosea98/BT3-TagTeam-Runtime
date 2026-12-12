; ModuleID = '/src/src/battle/eft_ad_b.c'
source_filename = "/src/src/battle/eft_ad_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.EftMeshOut = type { %struct.Vec4, %struct.Vec4, %struct.Vec4 }
%struct.Vec4 = type { float, float, float, float }
%struct.EftAdVec = type { float, float, float, float }
%struct.EftMeshTri = type { [3 x i32], i32 }
%struct.EftMeshVtx = type { %struct.Vec4, %struct.Vec4, %struct.Vec4 }
%struct.EftAdScr = type { i32, i32, i32, i32 }
%struct.EftAdOtSlot = type { [2 x %struct.EftAdOtEntry] }
%struct.EftAdOtEntry = type { i32, i32 }
%struct.EftMeshTexTriPkt = type { i32, i32, i32, i32, i64, i64, i64, i64, [3 x %struct.anon], i64 }
%struct.anon = type { %struct.EftAdRgbaq, %struct.EftAdSt, %struct.EftAdXyzf }
%struct.EftAdRgbaq = type { i8, i8, i8, i8, float }
%struct.EftAdSt = type { float, float }
%struct.EftAdXyzf = type { i64 }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.EftMeshGroup = type { i32, i32, i32, i32 }

@gBtlCamView = external local_unnamed_addr global i32, align 4
@gOtZ = external local_unnamed_addr global i32, align 4
@gOtCur = external local_unnamed_addr global i32, align 4
@Port_StoryFitDiscMesh.logged = internal unnamed_addr global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [37 x i8] c"story native disc actual mesh bounds\00", align 1, !dbg !147

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftMesh_Init(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !251 {
    #dbg_value(ptr %0, !257, !DIExpression(), !259)
    #dbg_value(ptr %1, !258, !DIExpression(), !259)
  %3 = tail call ptr @memset(ptr noundef %0, i32 noundef 0, i32 noundef 144) #10, !dbg !260
  %4 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !261
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 120, !dbg !262
  store ptr addrspace(271) %4, ptr %5, align 8, !dbg !263
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !264
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !265
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 124, !dbg !266
  store ptr addrspace(271) %7, ptr %8, align 4, !dbg !267
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !268
  %10 = load i32, ptr %9, align 4, !dbg !268
  %11 = getelementptr inbounds i8, ptr addrspace(271) %4, i32 %10, !dbg !269
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !270
  store ptr addrspace(271) %11, ptr %12, align 16, !dbg !271
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !272
  %14 = load i32, ptr %13, align 4, !dbg !272
  %15 = getelementptr inbounds i8, ptr addrspace(271) %4, i32 %14, !dbg !273
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !274
  store ptr addrspace(271) %15, ptr %16, align 4, !dbg !275
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !276
  store i8 -128, ptr %17, align 16, !dbg !277
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 65, !dbg !278
  store i8 -128, ptr %18, align 1, !dbg !279
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 66, !dbg !280
  store i8 -128, ptr %19, align 2, !dbg !281
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 67, !dbg !282
  store i8 -128, ptr %20, align 1, !dbg !283
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !284
  store float 1.000000e+00, ptr %21, align 16, !dbg !285
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !286
  store i32 -1, ptr %22, align 16, !dbg !287
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 116, !dbg !288
  store i32 -1, ptr %23, align 4, !dbg !289
  tail call void @Mtx_StoreIdentity(ptr noundef %0) #10, !dbg !290
  ret void, !dbg !291
}

; Function Attrs: noimplicitfloat
declare !dbg !292 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !295 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @EftMesh_SetTex(ptr noundef writeonly captures(none) initializes((72, 76)) %0, ptr noundef %1) local_unnamed_addr #2 !dbg !299 {
    #dbg_value(ptr %0, !304, !DIExpression(), !306)
    #dbg_value(ptr %1, !305, !DIExpression(), !306)
  %3 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !307
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !308
  store ptr addrspace(271) %3, ptr %4, align 8, !dbg !309
  ret void, !dbg !310
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftMesh_SetMtx(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !311 {
    #dbg_value(ptr %0, !315, !DIExpression(), !317)
    #dbg_value(ptr %1, !316, !DIExpression(), !317)
  tail call void @Mtx_Copy(ptr noundef %0, ptr noundef %1) #10, !dbg !318
  ret void, !dbg !319
}

; Function Attrs: noimplicitfloat
declare !dbg !320 dso_local void @Mtx_Copy(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @EftMesh_Copy(ptr noundef writeonly captures(none) initializes((0, 144)) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #3 !dbg !323 {
    #dbg_value(ptr %0, !327, !DIExpression(), !329)
    #dbg_value(ptr %1, !328, !DIExpression(), !329)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(144) %0, ptr noundef nonnull align 16 dereferenceable(144) %1, i64 144, i1 false), !dbg !330
  ret void, !dbg !331
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @EftMesh_SetLayer(ptr noundef writeonly captures(none) initializes((68, 72)) %0, i32 noundef %1) local_unnamed_addr #2 !dbg !332 {
    #dbg_value(ptr %0, !336, !DIExpression(), !338)
    #dbg_value(i32 %1, !337, !DIExpression(), !338)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !339
  store i32 %1, ptr %3, align 4, !dbg !340
  ret void, !dbg !341
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @EftMesh_SetTexBase(ptr noundef writeonly captures(none) initializes((100, 104)) %0, i32 noundef %1) local_unnamed_addr #2 !dbg !342 {
    #dbg_value(ptr %0, !344, !DIExpression(), !346)
    #dbg_value(i32 %1, !345, !DIExpression(), !346)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 100, !dbg !347
  store i32 %1, ptr %3, align 4, !dbg !348
  ret void, !dbg !349
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @EftMesh_SetClip(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #3 !dbg !350 {
    #dbg_value(ptr %0, !352, !DIExpression(), !354)
    #dbg_value(i32 %1, !353, !DIExpression(), !354)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 104, !dbg !355
  %4 = load i32, ptr %3, align 8, !dbg !356
  %5 = and i32 %4, -9, !dbg !357
  %6 = icmp eq i32 %1, 0, !dbg !358
  %7 = select i1 %6, i32 0, i32 8, !dbg !360
  %8 = or disjoint i32 %5, %7, !dbg !360
  store i32 %8, ptr %3, align 8, !dbg !354
  ret void, !dbg !361
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @EftMesh_SetRepeat(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #3 !dbg !362 {
    #dbg_value(ptr %0, !364, !DIExpression(), !366)
    #dbg_value(i32 %1, !365, !DIExpression(), !366)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 104, !dbg !367
  %4 = load i32, ptr %3, align 8, !dbg !368
  %5 = and i32 %4, -2, !dbg !369
  %6 = icmp ne i32 %1, 0, !dbg !370
  %7 = zext i1 %6 to i32, !dbg !372
  %8 = or disjoint i32 %5, %7, !dbg !372
  store i32 %8, ptr %3, align 8, !dbg !366
  ret void, !dbg !373
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @EftMesh_SetFlag2(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #3 !dbg !374 {
    #dbg_value(ptr %0, !376, !DIExpression(), !378)
    #dbg_value(i32 %1, !377, !DIExpression(), !378)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 104, !dbg !379
  %4 = load i32, ptr %3, align 8, !dbg !380
  %5 = and i32 %4, -3, !dbg !381
  %6 = icmp eq i32 %1, 0, !dbg !382
  %7 = select i1 %6, i32 0, i32 2, !dbg !384
  %8 = or disjoint i32 %5, %7, !dbg !384
  store i32 %8, ptr %3, align 8, !dbg !378
  ret void, !dbg !385
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @EftMesh_SetZFlip(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #3 !dbg !386 {
    #dbg_value(ptr %0, !388, !DIExpression(), !390)
    #dbg_value(i32 %1, !389, !DIExpression(), !390)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 104, !dbg !391
  %4 = load i32, ptr %3, align 8, !dbg !392
  %5 = and i32 %4, -5, !dbg !393
  %6 = icmp eq i32 %1, 0, !dbg !394
  %7 = select i1 %6, i32 0, i32 4, !dbg !396
  %8 = or disjoint i32 %5, %7, !dbg !396
  store i32 %8, ptr %3, align 8, !dbg !390
  ret void, !dbg !397
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @EftMesh_SetZOfs(ptr noundef writeonly captures(none) initializes((108, 112)) %0, i32 noundef %1) local_unnamed_addr #2 !dbg !398 {
    #dbg_value(ptr %0, !400, !DIExpression(), !402)
    #dbg_value(i32 %1, !401, !DIExpression(), !402)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 108, !dbg !403
  store i32 %1, ptr %3, align 4, !dbg !404
  ret void, !dbg !405
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @EftMesh_SetUvOfs(ptr noundef writeonly captures(none) initializes((80, 96)) %0, float noundef %1, float noundef %2) local_unnamed_addr #2 !dbg !406 {
    #dbg_value(ptr %0, !410, !DIExpression(), !413)
    #dbg_value(float %1, !411, !DIExpression(), !413)
    #dbg_value(float %2, !412, !DIExpression(), !413)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !414
  store float %1, ptr %4, align 16, !dbg !415
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !416
  store float %2, ptr %5, align 4, !dbg !417
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !418
  store float 1.000000e+00, ptr %6, align 8, !dbg !419
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 92, !dbg !420
  store float 0.000000e+00, ptr %7, align 4, !dbg !421
  ret void, !dbg !422
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @EftMesh_SetUvScale(ptr noundef writeonly captures(none) initializes((96, 100)) %0, float noundef %1) local_unnamed_addr #2 !dbg !423 {
    #dbg_value(ptr %0, !427, !DIExpression(), !429)
    #dbg_value(float %1, !428, !DIExpression(), !429)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !430
  store float %1, ptr %3, align 16, !dbg !431
  ret void, !dbg !432
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @EftMesh_SetColor(ptr noundef writeonly captures(none) initializes((64, 68)) %0, i8 noundef %1, i8 noundef %2, i8 noundef %3, i8 noundef %4) local_unnamed_addr #2 !dbg !433 {
    #dbg_value(ptr %0, !437, !DIExpression(), !442)
    #dbg_value(i8 %1, !438, !DIExpression(), !442)
    #dbg_value(i8 %2, !439, !DIExpression(), !442)
    #dbg_value(i8 %3, !440, !DIExpression(), !442)
    #dbg_value(i8 %4, !441, !DIExpression(), !442)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !443
  store i8 %1, ptr %6, align 16, !dbg !444
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 65, !dbg !445
  store i8 %2, ptr %7, align 1, !dbg !446
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 66, !dbg !447
  store i8 %3, ptr %8, align 2, !dbg !448
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 67, !dbg !449
  store i8 %4, ptr %9, align 1, !dbg !450
  ret void, !dbg !451
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @EftMesh_SetOwner(ptr noundef writeonly captures(none) initializes((112, 120)) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #2 !dbg !452 {
    #dbg_value(ptr %0, !456, !DIExpression(), !459)
    #dbg_value(i32 %1, !457, !DIExpression(), !459)
    #dbg_value(i32 %2, !458, !DIExpression(), !459)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 116, !dbg !460
  store i32 %1, ptr %4, align 4, !dbg !461
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !462
  store i32 %2, ptr %5, align 16, !dbg !463
  ret void, !dbg !464
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftMesh_Draw(ptr noundef %0) local_unnamed_addr #0 !dbg !465 {
    #dbg_value(ptr %0, !469, !DIExpression(), !470)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !471
  %3 = load i32, ptr %2, align 16, !dbg !471
  %4 = icmp sgt i32 %3, -1, !dbg !473
  br i1 %4, label %5, label %10, !dbg !474

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 116, !dbg !475
  %7 = load i32, ptr %6, align 4, !dbg !475
  %8 = tail call i32 @BtlScene_IsEffectHidden(i32 noundef %7, i32 noundef %3) #10, !dbg !476
  %9 = icmp eq i32 %8, 0, !dbg !477
  br i1 %9, label %10, label %17, !dbg !478

10:                                               ; preds = %5, %1
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 104, !dbg !479
  %12 = load i32, ptr %11, align 8, !dbg !479
  %13 = and i32 %12, 8, !dbg !481
  %14 = icmp eq i32 %13, 0, !dbg !482
  br i1 %14, label %16, label %15, !dbg !483

15:                                               ; preds = %10
  tail call void @EftMesh_DrawClip(ptr noundef nonnull %0) #11, !dbg !484
  br label %17, !dbg !486

16:                                               ; preds = %10
  tail call void @EftMesh_DrawPlain(ptr noundef nonnull %0) #11, !dbg !487
  br label %17

17:                                               ; preds = %5, %16, %15
  ret void, !dbg !489
}

; Function Attrs: noimplicitfloat
declare !dbg !490 dso_local i32 @BtlScene_IsEffectHidden(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftMesh_DrawClip(ptr noundef %0) local_unnamed_addr #0 !dbg !493 {
  %2 = alloca [9 x %struct.EftMeshOut], align 16, !DIAssignID !527
    #dbg_assign(i1 poison, !496, !DIExpression(), !527, ptr %2, !DIExpression(), !528)
  %3 = alloca %struct.EftAdVec, align 16, !DIAssignID !529
    #dbg_assign(i1 poison, !506, !DIExpression(), !529, ptr %3, !DIExpression(), !528)
  %4 = alloca %struct.EftAdVec, align 16, !DIAssignID !530
    #dbg_assign(i1 poison, !507, !DIExpression(), !530, ptr %4, !DIExpression(), !528)
    #dbg_value(ptr %0, !495, !DIExpression(), !528)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !531
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !532
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !533
    #dbg_value(i64 0, !515, !DIExpression(), !528)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !534
  %6 = load i8, ptr %5, align 16, !dbg !534
  %7 = uitofp i8 %6 to float, !dbg !535
  %8 = fmul float %7, 7.812500e-03, !dbg !536
  store float %8, ptr %3, align 16, !dbg !537, !DIAssignID !538
    #dbg_assign(float %8, !506, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !538, ptr %3, !DIExpression(), !528)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 65, !dbg !539
  %10 = load i8, ptr %9, align 1, !dbg !539
  %11 = uitofp i8 %10 to float, !dbg !540
  %12 = fmul float %11, 7.812500e-03, !dbg !541
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !542
  store float %12, ptr %13, align 4, !dbg !543, !DIAssignID !544
    #dbg_assign(float %12, !506, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !544, ptr %13, !DIExpression(), !528)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 66, !dbg !545
  %15 = load i8, ptr %14, align 2, !dbg !545
  %16 = uitofp i8 %15 to float, !dbg !546
  %17 = fmul float %16, 7.812500e-03, !dbg !547
  %18 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !548
  store float %17, ptr %18, align 8, !dbg !549, !DIAssignID !550
    #dbg_assign(float %17, !506, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !550, ptr %18, !DIExpression(), !528)
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 67, !dbg !551
  %20 = load i8, ptr %19, align 1, !dbg !551
  %21 = uitofp i8 %20 to float, !dbg !552
  %22 = fmul float %21, 7.812500e-03, !dbg !553
  %23 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !554
  store float %22, ptr %23, align 4, !dbg !555, !DIAssignID !556
    #dbg_assign(float %22, !506, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !556, ptr %23, !DIExpression(), !528)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !557
  %25 = load float, ptr %24, align 16, !dbg !558
  store float %25, ptr %4, align 16, !dbg !559, !DIAssignID !560
    #dbg_assign(float %25, !507, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !560, ptr %4, !DIExpression(), !528)
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !561
  %27 = load float, ptr %26, align 4, !dbg !562
  %28 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !563
  store float %27, ptr %28, align 4, !dbg !564, !DIAssignID !565
    #dbg_assign(float %27, !507, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !565, ptr %28, !DIExpression(), !528)
  %29 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !566
  store float 0.000000e+00, ptr %29, align 8, !dbg !567, !DIAssignID !568
    #dbg_assign(float 0.000000e+00, !507, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !568, ptr %29, !DIExpression(), !528)
  %30 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !569
  store float 0.000000e+00, ptr %30, align 4, !dbg !570, !DIAssignID !571
    #dbg_assign(float 0.000000e+00, !507, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !571, ptr %30, !DIExpression(), !528)
    #dbg_value(i32 0, !512, !DIExpression(), !528)
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 104, !dbg !572
  %32 = load i32, ptr %31, align 8, !dbg !572
  %33 = and i32 %32, 1, !dbg !574
    #dbg_value(i32 %33, !512, !DIExpression(), !528)
  %34 = lshr i32 %32, 1, !dbg !575
  %35 = and i32 %34, 1, !dbg !576
    #dbg_value(i32 %35, !513, !DIExpression(), !528)
  %36 = lshr i32 %32, 2, !dbg !577
  %37 = and i32 %36, 1, !dbg !578
    #dbg_value(i32 %37, !514, !DIExpression(), !528)
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 120, !dbg !579
  %39 = load ptr addrspace(271), ptr %38, align 8, !dbg !579
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 4, !dbg !580
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !581
    #dbg_value(i32 %41, !516, !DIExpression(), !528)
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 124, !dbg !582
  %43 = load ptr addrspace(271), ptr %42, align 4, !dbg !583
    #dbg_value(ptr addrspace(271) %43, !519, !DIExpression(), !528)
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !584
  %45 = load ptr addrspace(271), ptr %44, align 16, !dbg !585
    #dbg_value(ptr addrspace(271) %45, !508, !DIExpression(), !528)
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !586
  %47 = load ptr addrspace(271), ptr %46, align 4, !dbg !587
    #dbg_value(ptr addrspace(271) %47, !520, !DIExpression(), !528)
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !588
  %49 = load ptr addrspace(271), ptr %48, align 8, !dbg !589
    #dbg_value(ptr addrspace(271) %49, !509, !DIExpression(), !528)
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !590
  %51 = load i32, ptr %50, align 4, !dbg !591
    #dbg_value(i32 %51, !510, !DIExpression(), !528)
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 108, !dbg !592
  %53 = load i32, ptr %52, align 4, !dbg !593
    #dbg_value(i32 %53, !511, !DIExpression(), !528)
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !594
  %55 = load float, ptr %54, align 16, !dbg !595
    #dbg_value(float %55, !526, !DIExpression(), !528)
  tail call void @Vu0Cur_Push() #10, !dbg !596
  %56 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !597
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 320, !dbg !598
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !599
  tail call void @Vu0Cur_LoadMtx(ptr noundef %58) #10, !dbg !600
    #dbg_value(i32 0, !517, !DIExpression(), !528)
  %59 = icmp sgt i32 %41, 0, !dbg !601
  br i1 %59, label %60, label %136, !dbg !603

60:                                               ; preds = %1
  %61 = getelementptr inbounds nuw i8, ptr %2, i64 48
  %62 = getelementptr inbounds nuw i8, ptr %2, i64 96
  %63 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %64 = getelementptr inbounds nuw i8, ptr %2, i64 64
  %65 = getelementptr inbounds nuw i8, ptr %2, i64 112
  %66 = getelementptr inbounds nuw i8, ptr %2, i64 32
  %67 = getelementptr inbounds nuw i8, ptr %2, i64 80
  %68 = getelementptr inbounds nuw i8, ptr %2, i64 128
  %69 = icmp ne ptr addrspace(271) %49, null
  %70 = getelementptr inbounds nuw i8, ptr %0, i64 100
  %71 = getelementptr inbounds nuw i8, ptr %2, i64 24
  %72 = getelementptr inbounds nuw i8, ptr %2, i64 28
  %73 = getelementptr inbounds nuw i8, ptr %2, i64 72
  %74 = getelementptr inbounds nuw i8, ptr %2, i64 76
  %75 = getelementptr inbounds nuw i8, ptr %2, i64 120
  %76 = getelementptr inbounds nuw i8, ptr %2, i64 124
  br label %77, !dbg !603

77:                                               ; preds = %60, %131
  %78 = phi i64 [ 0, %60 ], [ %132, %131 ]
  %79 = phi i32 [ 0, %60 ], [ %134, %131 ]
  %80 = phi ptr addrspace(271) [ %43, %60 ], [ %133, %131 ]
    #dbg_value(i32 %79, !517, !DIExpression(), !528)
    #dbg_value(ptr addrspace(271) %80, !519, !DIExpression(), !528)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !521, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 16, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !528)
    #dbg_value(i32 0, !518, !DIExpression(), !528)
    #dbg_value(i64 %78, !515, !DIExpression(), !528)
  %81 = load i32, ptr addrspace(271) %80, align 4, !dbg !604
  %82 = icmp sgt i32 %81, 0, !dbg !607
  br i1 %82, label %83, label %131, !dbg !608

83:                                               ; preds = %77
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 8, !dbg !609
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !609
    #dbg_value(!DIArgList(ptr addrspace(271) %45, i32 %85), !521, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 16, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !528)
  %86 = getelementptr inbounds %struct.EftMeshTri, ptr addrspace(271) %45, i32 %85, !dbg !610
    #dbg_value(ptr addrspace(271) %86, !521, !DIExpression(), !528)
  br label %87, !dbg !611

87:                                               ; preds = %83, %124
  %88 = phi i64 [ %125, %124 ], [ %78, %83 ]
  %89 = phi i32 [ %128, %124 ], [ 0, %83 ]
  %90 = phi ptr addrspace(271) [ %127, %124 ], [ %86, %83 ]
    #dbg_value(i64 %88, !515, !DIExpression(), !528)
    #dbg_value(i32 %89, !518, !DIExpression(), !528)
    #dbg_value(ptr addrspace(271) %90, !521, !DIExpression(), !528)
  %91 = load i32, ptr addrspace(271) %90, align 4, !dbg !612
  %92 = getelementptr inbounds %struct.EftMeshVtx, ptr addrspace(271) %47, i32 %91, !dbg !614
    #dbg_value(ptr addrspace(271) %92, !522, !DIExpression(), !528)
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 4, !dbg !615
  %94 = load i32, ptr addrspace(271) %93, align 4, !dbg !615
  %95 = getelementptr inbounds %struct.EftMeshVtx, ptr addrspace(271) %47, i32 %94, !dbg !616
    #dbg_value(ptr addrspace(271) %95, !523, !DIExpression(), !528)
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 8, !dbg !617
  %97 = load i32, ptr addrspace(271) %96, align 4, !dbg !617
  %98 = getelementptr inbounds %struct.EftMeshVtx, ptr addrspace(271) %47, i32 %97, !dbg !618
    #dbg_value(ptr addrspace(271) %98, !524, !DIExpression(), !528)
  %99 = addrspacecast ptr addrspace(271) %92 to ptr, !dbg !619
  call void @Mtx_MulVec4(ptr noundef nonnull %2, ptr noundef %0, ptr noundef %99) #10, !dbg !620
  %100 = addrspacecast ptr addrspace(271) %95 to ptr, !dbg !621
  call void @Mtx_MulVec4(ptr noundef nonnull %61, ptr noundef %0, ptr noundef %100) #10, !dbg !622
  %101 = addrspacecast ptr addrspace(271) %98 to ptr, !dbg !623
  call void @Mtx_MulVec4(ptr noundef nonnull %62, ptr noundef %0, ptr noundef %101) #10, !dbg !624
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 32, !dbg !625
  %103 = addrspacecast ptr addrspace(271) %102 to ptr, !dbg !626
  call void @Vec4_Scale(ptr noundef nonnull %63, ptr noundef %103, float noundef %55) #10, !dbg !627
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 32, !dbg !628
  %105 = addrspacecast ptr addrspace(271) %104 to ptr, !dbg !629
  call void @Vec4_Scale(ptr noundef nonnull %64, ptr noundef %105, float noundef %55) #10, !dbg !630
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 32, !dbg !631
  %107 = addrspacecast ptr addrspace(271) %106 to ptr, !dbg !632
  call void @Vec4_Scale(ptr noundef nonnull %65, ptr noundef %107, float noundef %55) #10, !dbg !633
  call void @Vec4_Add(ptr noundef nonnull %63, ptr noundef nonnull %63, ptr noundef nonnull %4) #10, !dbg !634
  call void @Vec4_Add(ptr noundef nonnull %64, ptr noundef nonnull %64, ptr noundef nonnull %4) #10, !dbg !635
  call void @Vec4_Add(ptr noundef nonnull %65, ptr noundef nonnull %65, ptr noundef nonnull %4) #10, !dbg !636
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 16, !dbg !637
  %109 = addrspacecast ptr addrspace(271) %108 to ptr, !dbg !638
  call void @Vec4_Mul(ptr noundef nonnull %66, ptr noundef %109, ptr noundef nonnull %3) #10, !dbg !639
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 16, !dbg !640
  %111 = addrspacecast ptr addrspace(271) %110 to ptr, !dbg !641
  call void @Vec4_Mul(ptr noundef nonnull %67, ptr noundef %111, ptr noundef nonnull %3) #10, !dbg !642
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 16, !dbg !643
  %113 = addrspacecast ptr addrspace(271) %112 to ptr, !dbg !644
  call void @Vec4_Mul(ptr noundef nonnull %68, ptr noundef %113, ptr noundef nonnull %3) #10, !dbg !645
    #dbg_value(i32 0, !525, !DIExpression(), !528)
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 12, !dbg !646
  %115 = load i32, ptr addrspace(271) %114, align 4, !dbg !646
  %116 = icmp sgt i32 %115, -1, !dbg !648
  %117 = select i1 %116, i1 %69, i1 false, !dbg !649
  br i1 %117, label %118, label %124, !dbg !649

118:                                              ; preds = %87
  %119 = load i32, ptr %70, align 4, !dbg !650
  %120 = add nsw i32 %119, %115, !dbg !652
  %121 = shl i32 %120, 4, !dbg !653
  %122 = getelementptr inbounds i8, ptr addrspace(271) %49, i32 %121, !dbg !654
  %123 = load i64, ptr addrspace(271) %122, align 8, !dbg !655
    #dbg_value(i64 %123, !515, !DIExpression(), !528)
    #dbg_value(i32 1, !525, !DIExpression(), !528)
  br label %124, !dbg !656

124:                                              ; preds = %118, %87
  %125 = phi i64 [ %123, %118 ], [ %88, %87 ], !dbg !528
  %126 = phi i32 [ 1, %118 ], [ 0, %87 ], !dbg !657
    #dbg_value(i32 %126, !525, !DIExpression(), !528)
    #dbg_value(i64 %125, !515, !DIExpression(), !528)
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 16, !dbg !658
    #dbg_value(ptr addrspace(271) %127, !521, !DIExpression(), !528)
  store float 1.000000e+00, ptr %71, align 8, !dbg !659, !DIAssignID !660
    #dbg_assign(float 1.000000e+00, !496, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !660, ptr %71, !DIExpression(), !528)
  store float 0.000000e+00, ptr %72, align 4, !dbg !661, !DIAssignID !662
    #dbg_assign(float 0.000000e+00, !496, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !662, ptr %72, !DIExpression(), !528)
  store float 1.000000e+00, ptr %73, align 8, !dbg !663, !DIAssignID !664
    #dbg_assign(float 1.000000e+00, !496, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !664, ptr %73, !DIExpression(), !528)
  store float 0.000000e+00, ptr %74, align 4, !dbg !665, !DIAssignID !666
    #dbg_assign(float 0.000000e+00, !496, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !666, ptr %74, !DIExpression(), !528)
  store float 1.000000e+00, ptr %75, align 8, !dbg !667, !DIAssignID !668
    #dbg_assign(float 1.000000e+00, !496, !DIExpression(DW_OP_LLVM_fragment, 960, 32), !668, ptr %75, !DIExpression(), !528)
  store float 0.000000e+00, ptr %76, align 4, !dbg !669, !DIAssignID !670
    #dbg_assign(float 0.000000e+00, !496, !DIExpression(DW_OP_LLVM_fragment, 992, 32), !670, ptr %76, !DIExpression(), !528)
  call void @EftMesh_DrawTriClip(ptr noundef nonnull %2, i32 noundef %126, i32 noundef %51, i32 noundef %33, i32 noundef %35, i32 noundef %37, i64 noundef %125, i32 noundef %53) #11, !dbg !671
  %128 = add nuw nsw i32 %89, 1, !dbg !672
    #dbg_value(i32 %128, !518, !DIExpression(), !528)
  %129 = load i32, ptr addrspace(271) %80, align 4, !dbg !604
  %130 = icmp slt i32 %128, %129, !dbg !673
  br i1 %130, label %87, label %131, !dbg !674, !llvm.loop !675

131:                                              ; preds = %124, %77
  %132 = phi i64 [ %78, %77 ], [ %125, %124 ], !dbg !528
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 16, !dbg !677
    #dbg_value(ptr addrspace(271) %133, !519, !DIExpression(), !528)
  %134 = add nuw nsw i32 %79, 1, !dbg !678
    #dbg_value(i64 %132, !515, !DIExpression(), !528)
    #dbg_value(i32 %134, !517, !DIExpression(), !528)
  %135 = icmp eq i32 %134, %41, !dbg !679
  br i1 %135, label %136, label %77, !dbg !680, !llvm.loop !681

136:                                              ; preds = %131, %1
  call void @Vu0Cur_Pop() #10, !dbg !684
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !685
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !685
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !685
  ret void, !dbg !686
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftMesh_DrawPlain(ptr noundef %0) local_unnamed_addr #0 !dbg !687 {
  %2 = alloca [3 x %struct.EftAdScr], align 16, !DIAssignID !726
    #dbg_assign(i1 poison, !690, !DIExpression(), !726, ptr %2, !DIExpression(), !727)
  %3 = alloca [3 x %struct.EftAdVec], align 16, !DIAssignID !728
    #dbg_assign(i1 poison, !699, !DIExpression(), !728, ptr %3, !DIExpression(), !727)
  %4 = alloca %struct.EftAdVec, align 16, !DIAssignID !729
    #dbg_assign(i1 poison, !701, !DIExpression(), !729, ptr %4, !DIExpression(), !727)
  %5 = alloca [3 x %struct.EftAdVec], align 16, !DIAssignID !730
    #dbg_assign(i1 poison, !702, !DIExpression(), !730, ptr %5, !DIExpression(), !727)
  %6 = alloca [3 x %struct.EftAdVec], align 16, !DIAssignID !731
    #dbg_assign(i1 poison, !703, !DIExpression(), !731, ptr %6, !DIExpression(), !727)
  %7 = alloca [3 x %struct.EftAdVec], align 16, !DIAssignID !732
    #dbg_assign(i1 poison, !704, !DIExpression(), !732, ptr %7, !DIExpression(), !727)
  %8 = alloca %struct.EftAdVec, align 16, !DIAssignID !733
    #dbg_assign(i1 poison, !705, !DIExpression(), !733, ptr %8, !DIExpression(), !727)
    #dbg_value(ptr %0, !689, !DIExpression(), !727)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !734
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !735
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !736
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !737
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #12, !dbg !738
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #12, !dbg !739
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #12, !dbg !740
    #dbg_value(i64 0, !713, !DIExpression(), !727)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !741
  %10 = load i8, ptr %9, align 16, !dbg !741
  %11 = uitofp i8 %10 to float, !dbg !742
  %12 = fmul float %11, 7.812500e-03, !dbg !743
  store float %12, ptr %4, align 16, !dbg !744, !DIAssignID !745
    #dbg_assign(float %12, !701, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !745, ptr %4, !DIExpression(), !727)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 65, !dbg !746
  %14 = load i8, ptr %13, align 1, !dbg !746
  %15 = uitofp i8 %14 to float, !dbg !747
  %16 = fmul float %15, 7.812500e-03, !dbg !748
  %17 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !749
  store float %16, ptr %17, align 4, !dbg !750, !DIAssignID !751
    #dbg_assign(float %16, !701, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !751, ptr %17, !DIExpression(), !727)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 66, !dbg !752
  %19 = load i8, ptr %18, align 2, !dbg !752
  %20 = uitofp i8 %19 to float, !dbg !753
  %21 = fmul float %20, 7.812500e-03, !dbg !754
  %22 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !755
  store float %21, ptr %22, align 8, !dbg !756, !DIAssignID !757
    #dbg_assign(float %21, !701, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !757, ptr %22, !DIExpression(), !727)
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 67, !dbg !758
  %24 = load i8, ptr %23, align 1, !dbg !758
  %25 = uitofp i8 %24 to float, !dbg !759
  %26 = fmul float %25, 7.812500e-03, !dbg !760
  %27 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !761
  store float %26, ptr %27, align 4, !dbg !762, !DIAssignID !763
    #dbg_assign(float %26, !701, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !763, ptr %27, !DIExpression(), !727)
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !764
  %29 = load float, ptr %28, align 16, !dbg !765
  store float %29, ptr %8, align 16, !dbg !766, !DIAssignID !767
    #dbg_assign(float %29, !705, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !767, ptr %8, !DIExpression(), !727)
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !768
  %31 = load float, ptr %30, align 4, !dbg !769
  %32 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !770
  store float %31, ptr %32, align 4, !dbg !771, !DIAssignID !772
    #dbg_assign(float %31, !705, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !772, ptr %32, !DIExpression(), !727)
  %33 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !773
  store float 0.000000e+00, ptr %33, align 8, !dbg !774, !DIAssignID !775
    #dbg_assign(float 0.000000e+00, !705, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !775, ptr %33, !DIExpression(), !727)
  %34 = getelementptr inbounds nuw i8, ptr %8, i64 12, !dbg !776
  store float 0.000000e+00, ptr %34, align 4, !dbg !777, !DIAssignID !778
    #dbg_assign(float 0.000000e+00, !705, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !778, ptr %34, !DIExpression(), !727)
    #dbg_value(i32 0, !710, !DIExpression(), !727)
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 104, !dbg !779
  %36 = load i32, ptr %35, align 8, !dbg !779
  %37 = and i32 %36, 1, !dbg !781
    #dbg_value(i32 %37, !710, !DIExpression(), !727)
    #dbg_value(i32 %36, !711, !DIExpression(DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !727)
    #dbg_value(i32 %36, !712, !DIExpression(DW_OP_constu, 2, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !727)
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 120, !dbg !782
  %39 = load ptr addrspace(271), ptr %38, align 8, !dbg !782
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 4, !dbg !783
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !784
    #dbg_value(i32 %41, !714, !DIExpression(), !727)
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 124, !dbg !785
  %43 = load ptr addrspace(271), ptr %42, align 4, !dbg !786
    #dbg_value(ptr addrspace(271) %43, !717, !DIExpression(), !727)
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !787
  %45 = load ptr addrspace(271), ptr %44, align 16, !dbg !788
    #dbg_value(ptr addrspace(271) %45, !706, !DIExpression(), !727)
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !789
  %47 = load ptr addrspace(271), ptr %46, align 4, !dbg !790
    #dbg_value(ptr addrspace(271) %47, !718, !DIExpression(), !727)
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !791
  %49 = load ptr addrspace(271), ptr %48, align 8, !dbg !792
    #dbg_value(ptr addrspace(271) %49, !707, !DIExpression(), !727)
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !793
  %51 = load i32, ptr %50, align 4, !dbg !794
    #dbg_value(i32 %51, !708, !DIExpression(), !727)
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 108, !dbg !795
  %53 = load i32, ptr %52, align 4, !dbg !796
    #dbg_value(i32 %53, !709, !DIExpression(), !727)
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !797
  %55 = load float, ptr %54, align 16, !dbg !798
    #dbg_value(float %55, !725, !DIExpression(), !727)
  tail call void @Vu0Cur_Push() #10, !dbg !799
  %56 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !800
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 320, !dbg !801
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !802
  tail call void @Vu0Cur_LoadMtx(ptr noundef %58) #10, !dbg !803
    #dbg_value(i32 0, !715, !DIExpression(), !727)
  %59 = icmp sgt i32 %41, 0, !dbg !804
  br i1 %59, label %60, label %188, !dbg !806

60:                                               ; preds = %1
  %61 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %62 = getelementptr inbounds nuw i8, ptr %5, i64 32
  %63 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %64 = getelementptr inbounds nuw i8, ptr %6, i64 32
  %65 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %66 = getelementptr inbounds nuw i8, ptr %3, i64 32
  %67 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %68 = getelementptr inbounds nuw i8, ptr %6, i64 12
  %69 = getelementptr inbounds nuw i8, ptr %6, i64 24
  %70 = getelementptr inbounds nuw i8, ptr %6, i64 28
  %71 = getelementptr inbounds nuw i8, ptr %6, i64 40
  %72 = getelementptr inbounds nuw i8, ptr %6, i64 44
  %73 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %74 = and i32 %36, 4
  %75 = icmp eq i32 %74, 0
  %76 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %77 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %78 = getelementptr inbounds nuw i8, ptr %2, i64 20
  %79 = getelementptr inbounds nuw i8, ptr %2, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %2, i64 32
  %81 = getelementptr inbounds nuw i8, ptr %2, i64 36
  %82 = getelementptr inbounds nuw i8, ptr %2, i64 40
  %83 = icmp ne ptr addrspace(271) %49, null
  %84 = getelementptr inbounds nuw i8, ptr %0, i64 100
  %85 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %86 = getelementptr inbounds nuw i8, ptr %7, i64 32
  br label %87, !dbg !806

87:                                               ; preds = %60, %183
  %88 = phi i64 [ 0, %60 ], [ %184, %183 ]
  %89 = phi i32 [ 0, %60 ], [ %186, %183 ]
  %90 = phi ptr addrspace(271) [ %43, %60 ], [ %185, %183 ]
    #dbg_value(i32 %89, !715, !DIExpression(), !727)
    #dbg_value(ptr addrspace(271) %90, !717, !DIExpression(), !727)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !719, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 16, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !727)
    #dbg_value(i32 0, !716, !DIExpression(), !727)
    #dbg_value(i64 %88, !713, !DIExpression(), !727)
  %91 = load i32, ptr addrspace(271) %90, align 4, !dbg !807
  %92 = icmp sgt i32 %91, 0, !dbg !810
  br i1 %92, label %93, label %183, !dbg !811

93:                                               ; preds = %87
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 8, !dbg !812
  %95 = load i32, ptr addrspace(271) %94, align 4, !dbg !812
    #dbg_value(!DIArgList(ptr addrspace(271) %45, i32 %95), !719, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 16, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !727)
  %96 = getelementptr inbounds %struct.EftMeshTri, ptr addrspace(271) %45, i32 %95, !dbg !813
    #dbg_value(ptr addrspace(271) %96, !719, !DIExpression(), !727)
  br label %97, !dbg !814

97:                                               ; preds = %93, %177
  %98 = phi i64 [ %178, %177 ], [ %88, %93 ]
  %99 = phi i32 [ %180, %177 ], [ 0, %93 ]
  %100 = phi ptr addrspace(271) [ %179, %177 ], [ %96, %93 ]
    #dbg_value(i64 %98, !713, !DIExpression(), !727)
    #dbg_value(i32 %99, !716, !DIExpression(), !727)
    #dbg_value(ptr addrspace(271) %100, !719, !DIExpression(), !727)
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !815
  %102 = getelementptr inbounds %struct.EftMeshVtx, ptr addrspace(271) %47, i32 %101, !dbg !817
    #dbg_value(ptr addrspace(271) %102, !720, !DIExpression(), !727)
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 4, !dbg !818
  %104 = load i32, ptr addrspace(271) %103, align 4, !dbg !818
  %105 = getelementptr inbounds %struct.EftMeshVtx, ptr addrspace(271) %47, i32 %104, !dbg !819
    #dbg_value(ptr addrspace(271) %105, !721, !DIExpression(), !727)
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 8, !dbg !820
  %107 = load i32, ptr addrspace(271) %106, align 4, !dbg !820
  %108 = getelementptr inbounds %struct.EftMeshVtx, ptr addrspace(271) %47, i32 %107, !dbg !821
    #dbg_value(ptr addrspace(271) %108, !722, !DIExpression(), !727)
  %109 = addrspacecast ptr addrspace(271) %102 to ptr, !dbg !822
  call void @Mtx_MulVec4(ptr noundef nonnull %5, ptr noundef %0, ptr noundef %109) #10, !dbg !823
  %110 = addrspacecast ptr addrspace(271) %105 to ptr, !dbg !824
  call void @Mtx_MulVec4(ptr noundef nonnull %61, ptr noundef %0, ptr noundef %110) #10, !dbg !825
  %111 = addrspacecast ptr addrspace(271) %108 to ptr, !dbg !826
  call void @Mtx_MulVec4(ptr noundef nonnull %62, ptr noundef %0, ptr noundef %111) #10, !dbg !827
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 32, !dbg !828
  %113 = addrspacecast ptr addrspace(271) %112 to ptr, !dbg !829
  call void @Vec4_Scale(ptr noundef nonnull %6, ptr noundef %113, float noundef %55) #10, !dbg !830
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 32, !dbg !831
  %115 = addrspacecast ptr addrspace(271) %114 to ptr, !dbg !832
  call void @Vec4_Scale(ptr noundef nonnull %63, ptr noundef %115, float noundef %55) #10, !dbg !833
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 32, !dbg !834
  %117 = addrspacecast ptr addrspace(271) %116 to ptr, !dbg !835
  call void @Vec4_Scale(ptr noundef nonnull %64, ptr noundef %117, float noundef %55) #10, !dbg !836
  call void @Vec4_Add(ptr noundef nonnull %6, ptr noundef nonnull %6, ptr noundef nonnull %8) #10, !dbg !837
  call void @Vec4_Add(ptr noundef nonnull %63, ptr noundef nonnull %63, ptr noundef nonnull %8) #10, !dbg !838
  call void @Vec4_Add(ptr noundef nonnull %64, ptr noundef nonnull %64, ptr noundef nonnull %8) #10, !dbg !839
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 16, !dbg !840
  %119 = addrspacecast ptr addrspace(271) %118 to ptr, !dbg !841
  call void @Vec4_Mul(ptr noundef nonnull %3, ptr noundef %119, ptr noundef nonnull %4) #10, !dbg !842
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 16, !dbg !843
  %121 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !844
  call void @Vec4_Mul(ptr noundef nonnull %65, ptr noundef %121, ptr noundef nonnull %4) #10, !dbg !845
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 16, !dbg !846
  %123 = addrspacecast ptr addrspace(271) %122 to ptr, !dbg !847
  call void @Vec4_Mul(ptr noundef nonnull %66, ptr noundef %123, ptr noundef nonnull %4) #10, !dbg !848
  store float 1.000000e+00, ptr %67, align 8, !dbg !849, !DIAssignID !850
    #dbg_assign(float 1.000000e+00, !703, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !850, ptr %67, !DIExpression(), !727)
  store float 0.000000e+00, ptr %68, align 4, !dbg !851, !DIAssignID !852
    #dbg_assign(float 0.000000e+00, !703, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !852, ptr %68, !DIExpression(), !727)
  store float 1.000000e+00, ptr %69, align 8, !dbg !853, !DIAssignID !854
    #dbg_assign(float 1.000000e+00, !703, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !854, ptr %69, !DIExpression(), !727)
  store float 0.000000e+00, ptr %70, align 4, !dbg !855, !DIAssignID !856
    #dbg_assign(float 0.000000e+00, !703, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !856, ptr %70, !DIExpression(), !727)
  store float 1.000000e+00, ptr %71, align 8, !dbg !857, !DIAssignID !858
    #dbg_assign(float 1.000000e+00, !703, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !858, ptr %71, !DIExpression(), !727)
  store float 0.000000e+00, ptr %72, align 4, !dbg !859, !DIAssignID !860
    #dbg_assign(float 0.000000e+00, !703, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !860, ptr %72, !DIExpression(), !727)
  %124 = call i32 @Vu0Cur_ProjectPointsStq(ptr noundef nonnull %2, ptr noundef nonnull %7, ptr noundef nonnull %5, ptr noundef nonnull %6, i32 noundef 3) #10, !dbg !861
  %125 = load i32, ptr %73, align 8, !dbg !862
  %126 = ashr i32 %125, 8, !dbg !863
    #dbg_value(i32 %126, !724, !DIExpression(), !727)
  %127 = sub nsw i32 4096, %126
  %128 = select i1 %75, i32 %126, i32 %127, !dbg !864
    #dbg_value(i32 %128, !724, !DIExpression(), !727)
  %129 = icmp ult i32 %128, 4096, !dbg !866
  br i1 %129, label %130, label %177, !dbg !868

130:                                              ; preds = %97
  %131 = load i32, ptr %2, align 16, !dbg !869
    #dbg_value(i32 %131, !870, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !875)
  %132 = load i32, ptr %76, align 4, !dbg !869
    #dbg_value(i32 %132, !870, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !875)
    #dbg_value(i32 %125, !870, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !875)
    #dbg_value(i32 poison, !870, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !875)
    #dbg_value(ptr undef, !870, !DIExpression(DW_OP_deref), !875)
  %133 = icmp sgt i32 %125, 0, !dbg !877
  %134 = add i32 %131, -1
  %135 = icmp ult i32 %134, 65519
  %136 = select i1 %133, i1 %135, i1 false
  %137 = add i32 %132, -1, !dbg !879
  %138 = icmp ult i32 %137, 65519, !dbg !879
  %139 = select i1 %136, i1 %138, i1 false, !dbg !879
  br i1 %139, label %140, label %177, !dbg !879

140:                                              ; preds = %130
  %141 = load i32, ptr %77, align 16, !dbg !880
    #dbg_value(i32 %141, !870, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !881)
  %142 = load i32, ptr %78, align 4, !dbg !880
    #dbg_value(i32 %142, !870, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !881)
  %143 = load i32, ptr %79, align 8, !dbg !880
    #dbg_value(i32 %143, !870, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !881)
    #dbg_value(i32 poison, !870, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !881)
    #dbg_value(ptr undef, !870, !DIExpression(DW_OP_deref), !881)
  %144 = icmp sgt i32 %143, 0, !dbg !883
  %145 = add i32 %141, -1
  %146 = icmp ult i32 %145, 65519
  %147 = select i1 %144, i1 %146, i1 false
  %148 = add i32 %142, -1, !dbg !884
  %149 = icmp ult i32 %148, 65519, !dbg !884
  %150 = select i1 %147, i1 %149, i1 false, !dbg !884
  br i1 %150, label %151, label %177, !dbg !884

151:                                              ; preds = %140
  %152 = load i32, ptr %80, align 16, !dbg !885
    #dbg_value(i32 %152, !870, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !886)
  %153 = load i32, ptr %81, align 4, !dbg !885
    #dbg_value(i32 %153, !870, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !886)
  %154 = load i32, ptr %82, align 8, !dbg !885
    #dbg_value(i32 %154, !870, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !886)
    #dbg_value(i32 poison, !870, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !886)
    #dbg_value(ptr undef, !870, !DIExpression(DW_OP_deref), !886)
  %155 = icmp sgt i32 %154, 0, !dbg !888
  %156 = add i32 %152, -1
  %157 = icmp ult i32 %156, 65519
  %158 = select i1 %155, i1 %157, i1 false
  %159 = add i32 %153, -1, !dbg !889
  %160 = icmp ult i32 %159, 65519, !dbg !889
  %161 = select i1 %158, i1 %160, i1 false, !dbg !889
  br i1 %161, label %162, label %177, !dbg !889

162:                                              ; preds = %151
    #dbg_value(i32 0, !723, !DIExpression(), !727)
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 12, !dbg !890
  %164 = load i32, ptr addrspace(271) %163, align 4, !dbg !890
  %165 = icmp sgt i32 %164, -1, !dbg !893
  %166 = select i1 %165, i1 %83, i1 false, !dbg !894
  br i1 %166, label %167, label %173, !dbg !894

167:                                              ; preds = %162
  %168 = load i32, ptr %84, align 4, !dbg !895
  %169 = add nsw i32 %168, %164, !dbg !897
  %170 = shl i32 %169, 4, !dbg !898
  %171 = getelementptr inbounds i8, ptr addrspace(271) %49, i32 %170, !dbg !899
  %172 = load i64, ptr addrspace(271) %171, align 8, !dbg !900
    #dbg_value(i64 %172, !713, !DIExpression(), !727)
    #dbg_value(i32 1, !723, !DIExpression(), !727)
  br label %173, !dbg !901

173:                                              ; preds = %167, %162
  %174 = phi i64 [ %172, %167 ], [ %98, %162 ], !dbg !727
  %175 = phi i32 [ 1, %167 ], [ 0, %162 ], !dbg !902
    #dbg_value(i32 %175, !723, !DIExpression(), !727)
    #dbg_value(i64 %174, !713, !DIExpression(), !727)
  %176 = add nsw i32 %128, %53, !dbg !903
  call void @EftMesh_QueueTri(ptr noundef nonnull %2, ptr noundef nonnull %77, ptr noundef nonnull %80, ptr noundef nonnull %3, ptr noundef nonnull %65, ptr noundef nonnull %66, ptr noundef nonnull %7, ptr noundef nonnull %85, ptr noundef nonnull %86, i32 noundef %37, i32 poison, i32 noundef %175, i32 noundef %51, i32 noundef %176, i64 noundef %174) #11, !dbg !904
  br label %177, !dbg !905

177:                                              ; preds = %151, %140, %130, %173, %97
  %178 = phi i64 [ %98, %151 ], [ %98, %140 ], [ %98, %130 ], [ %174, %173 ], [ %98, %97 ], !dbg !727
    #dbg_value(i64 %178, !713, !DIExpression(), !727)
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 16, !dbg !906
    #dbg_value(ptr addrspace(271) %179, !719, !DIExpression(), !727)
  %180 = add nuw nsw i32 %99, 1, !dbg !907
    #dbg_value(i32 %180, !716, !DIExpression(), !727)
  %181 = load i32, ptr addrspace(271) %90, align 4, !dbg !807
  %182 = icmp slt i32 %180, %181, !dbg !908
  br i1 %182, label %97, label %183, !dbg !909, !llvm.loop !910

183:                                              ; preds = %177, %87
  %184 = phi i64 [ %88, %87 ], [ %178, %177 ], !dbg !912
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 16, !dbg !913
    #dbg_value(ptr addrspace(271) %185, !717, !DIExpression(), !727)
  %186 = add nuw nsw i32 %89, 1, !dbg !914
    #dbg_value(i64 %184, !713, !DIExpression(), !727)
    #dbg_value(i32 %186, !715, !DIExpression(), !727)
  %187 = icmp eq i32 %186, %41, !dbg !915
  br i1 %187, label %188, label %87, !dbg !916, !llvm.loop !917

188:                                              ; preds = %183, %1
  call void @Vu0Cur_Pop() #10, !dbg !920
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #12, !dbg !921
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #12, !dbg !921
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #12, !dbg !921
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !921
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !921
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !921
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !921
  ret void, !dbg !922
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftMesh_DrawNow(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !923 {
    #dbg_value(ptr %0, !925, !DIExpression(), !927)
    #dbg_value(i32 %1, !926, !DIExpression(), !927)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !928
  %4 = load i32, ptr %3, align 16, !dbg !928
  %5 = icmp sgt i32 %4, -1, !dbg !930
  br i1 %5, label %6, label %11, !dbg !931

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 116, !dbg !932
  %8 = load i32, ptr %7, align 4, !dbg !932
  %9 = tail call i32 @BtlScene_IsEffectHidden(i32 noundef %8, i32 noundef %4) #10, !dbg !933
  %10 = icmp eq i32 %9, 0, !dbg !934
  br i1 %10, label %11, label %18, !dbg !935

11:                                               ; preds = %6, %2
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 104, !dbg !936
  %13 = load i32, ptr %12, align 8, !dbg !936
  %14 = and i32 %13, 8, !dbg !938
  %15 = icmp eq i32 %14, 0, !dbg !939
  br i1 %15, label %17, label %16, !dbg !940

16:                                               ; preds = %11
  tail call void @EftMesh_DrawNowClip(ptr noundef nonnull %0, i32 noundef %1) #11, !dbg !941
  br label %18, !dbg !943

17:                                               ; preds = %11
  tail call void @EftMesh_DrawNowPlain(ptr noundef nonnull %0, i32 noundef %1) #11, !dbg !944
  br label %18

18:                                               ; preds = %6, %17, %16
  ret void, !dbg !946
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftMesh_DrawNowClip(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !947 {
  %3 = alloca [9 x %struct.EftMeshOut], align 16, !DIAssignID !967
    #dbg_assign(i1 poison, !951, !DIExpression(), !967, ptr %3, !DIExpression(), !968)
  %4 = alloca %struct.EftAdVec, align 16, !DIAssignID !969
    #dbg_assign(i1 poison, !952, !DIExpression(), !969, ptr %4, !DIExpression(), !968)
  %5 = alloca %struct.EftAdVec, align 16, !DIAssignID !970
    #dbg_assign(i1 poison, !953, !DIExpression(), !970, ptr %5, !DIExpression(), !968)
    #dbg_value(ptr %0, !949, !DIExpression(), !968)
    #dbg_value(i32 %1, !950, !DIExpression(), !968)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !971
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !972
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !973
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !974
  %7 = load i8, ptr %6, align 16, !dbg !974
  %8 = uitofp i8 %7 to float, !dbg !975
  %9 = fmul float %8, 7.812500e-03, !dbg !976
  store float %9, ptr %4, align 16, !dbg !977, !DIAssignID !978
    #dbg_assign(float %9, !952, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !978, ptr %4, !DIExpression(), !968)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 65, !dbg !979
  %11 = load i8, ptr %10, align 1, !dbg !979
  %12 = uitofp i8 %11 to float, !dbg !980
  %13 = fmul float %12, 7.812500e-03, !dbg !981
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !982
  store float %13, ptr %14, align 4, !dbg !983, !DIAssignID !984
    #dbg_assign(float %13, !952, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !984, ptr %14, !DIExpression(), !968)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 66, !dbg !985
  %16 = load i8, ptr %15, align 2, !dbg !985
  %17 = uitofp i8 %16 to float, !dbg !986
  %18 = fmul float %17, 7.812500e-03, !dbg !987
  %19 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !988
  store float %18, ptr %19, align 8, !dbg !989, !DIAssignID !990
    #dbg_assign(float %18, !952, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !990, ptr %19, !DIExpression(), !968)
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 67, !dbg !991
  %21 = load i8, ptr %20, align 1, !dbg !991
  %22 = uitofp i8 %21 to float, !dbg !992
  %23 = fmul float %22, 7.812500e-03, !dbg !993
  %24 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !994
  store float %23, ptr %24, align 4, !dbg !995, !DIAssignID !996
    #dbg_assign(float %23, !952, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !996, ptr %24, !DIExpression(), !968)
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !997
  %26 = load float, ptr %25, align 16, !dbg !998
  store float %26, ptr %5, align 16, !dbg !999, !DIAssignID !1000
    #dbg_assign(float %26, !953, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1000, ptr %5, !DIExpression(), !968)
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !1001
  %28 = load float, ptr %27, align 4, !dbg !1002
  %29 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1003
  store float %28, ptr %29, align 4, !dbg !1004, !DIAssignID !1005
    #dbg_assign(float %28, !953, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1005, ptr %29, !DIExpression(), !968)
  %30 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !1006
  store float 0.000000e+00, ptr %30, align 8, !dbg !1007, !DIAssignID !1008
    #dbg_assign(float 0.000000e+00, !953, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1008, ptr %30, !DIExpression(), !968)
  %31 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !1009
  store float 0.000000e+00, ptr %31, align 4, !dbg !1010, !DIAssignID !1011
    #dbg_assign(float 0.000000e+00, !953, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1011, ptr %31, !DIExpression(), !968)
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 120, !dbg !1012
  %33 = load ptr addrspace(271), ptr %32, align 8, !dbg !1012
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 4, !dbg !1013
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !1014
    #dbg_value(i32 %35, !956, !DIExpression(), !968)
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 124, !dbg !1015
  %37 = load ptr addrspace(271), ptr %36, align 4, !dbg !1016
    #dbg_value(ptr addrspace(271) %37, !959, !DIExpression(), !968)
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !1017
  %39 = load ptr addrspace(271), ptr %38, align 16, !dbg !1018
    #dbg_value(ptr addrspace(271) %39, !954, !DIExpression(), !968)
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !1019
  %41 = load ptr addrspace(271), ptr %40, align 4, !dbg !1020
    #dbg_value(ptr addrspace(271) %41, !960, !DIExpression(), !968)
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !1021
  %43 = load ptr addrspace(271), ptr %42, align 8, !dbg !1022
    #dbg_value(ptr addrspace(271) %43, !955, !DIExpression(), !968)
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !1023
  %45 = load float, ptr %44, align 16, !dbg !1024
    #dbg_value(float %45, !966, !DIExpression(), !968)
  tail call void @Vu0Cur_Push() #10, !dbg !1025
  %46 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1026
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 320, !dbg !1027
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !1028
  tail call void @Vu0Cur_LoadMtx(ptr noundef %48) #10, !dbg !1029
    #dbg_value(i32 0, !957, !DIExpression(), !968)
  %49 = icmp sgt i32 %35, 0, !dbg !1030
  br i1 %49, label %50, label %116, !dbg !1032

50:                                               ; preds = %2
  %51 = getelementptr inbounds nuw i8, ptr %3, i64 48
  %52 = getelementptr inbounds nuw i8, ptr %3, i64 96
  %53 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %54 = getelementptr inbounds nuw i8, ptr %3, i64 64
  %55 = getelementptr inbounds nuw i8, ptr %3, i64 112
  %56 = getelementptr inbounds nuw i8, ptr %3, i64 32
  %57 = getelementptr inbounds nuw i8, ptr %3, i64 80
  %58 = getelementptr inbounds nuw i8, ptr %3, i64 128
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 100
  %60 = getelementptr inbounds nuw i8, ptr %3, i64 24
  %61 = getelementptr inbounds nuw i8, ptr %3, i64 28
  %62 = getelementptr inbounds nuw i8, ptr %3, i64 72
  %63 = getelementptr inbounds nuw i8, ptr %3, i64 76
  %64 = getelementptr inbounds nuw i8, ptr %3, i64 120
  %65 = getelementptr inbounds nuw i8, ptr %3, i64 124
  br label %66, !dbg !1032

66:                                               ; preds = %50, %112
  %67 = phi i32 [ 0, %50 ], [ %114, %112 ]
  %68 = phi ptr addrspace(271) [ %37, %50 ], [ %113, %112 ]
    #dbg_value(i32 %67, !957, !DIExpression(), !968)
    #dbg_value(ptr addrspace(271) %68, !959, !DIExpression(), !968)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !961, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 16, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !968)
    #dbg_value(i32 0, !958, !DIExpression(), !968)
  %69 = load i32, ptr addrspace(271) %68, align 4, !dbg !1033
  %70 = icmp sgt i32 %69, 0, !dbg !1036
  br i1 %70, label %71, label %112, !dbg !1037

71:                                               ; preds = %66
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 8, !dbg !1038
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !1038
    #dbg_value(!DIArgList(ptr addrspace(271) %39, i32 %73), !961, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 16, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !968)
  %74 = getelementptr inbounds %struct.EftMeshTri, ptr addrspace(271) %39, i32 %73, !dbg !1039
    #dbg_value(ptr addrspace(271) %74, !961, !DIExpression(), !968)
  br label %75, !dbg !1040

75:                                               ; preds = %71, %75
  %76 = phi i32 [ %109, %75 ], [ 0, %71 ]
  %77 = phi ptr addrspace(271) [ %108, %75 ], [ %74, %71 ]
    #dbg_value(i32 %76, !958, !DIExpression(), !968)
    #dbg_value(ptr addrspace(271) %77, !961, !DIExpression(), !968)
  %78 = load i32, ptr addrspace(271) %77, align 4, !dbg !1041
  %79 = getelementptr inbounds %struct.EftMeshVtx, ptr addrspace(271) %41, i32 %78, !dbg !1043
    #dbg_value(ptr addrspace(271) %79, !962, !DIExpression(), !968)
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 4, !dbg !1044
  %81 = load i32, ptr addrspace(271) %80, align 4, !dbg !1044
  %82 = getelementptr inbounds %struct.EftMeshVtx, ptr addrspace(271) %41, i32 %81, !dbg !1045
    #dbg_value(ptr addrspace(271) %82, !963, !DIExpression(), !968)
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 8, !dbg !1046
  %84 = load i32, ptr addrspace(271) %83, align 4, !dbg !1046
  %85 = getelementptr inbounds %struct.EftMeshVtx, ptr addrspace(271) %41, i32 %84, !dbg !1047
    #dbg_value(ptr addrspace(271) %85, !964, !DIExpression(), !968)
  %86 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !1048
  call void @Mtx_MulVec4(ptr noundef nonnull %3, ptr noundef %0, ptr noundef %86) #10, !dbg !1049
  %87 = addrspacecast ptr addrspace(271) %82 to ptr, !dbg !1050
  call void @Mtx_MulVec4(ptr noundef nonnull %51, ptr noundef %0, ptr noundef %87) #10, !dbg !1051
  %88 = addrspacecast ptr addrspace(271) %85 to ptr, !dbg !1052
  call void @Mtx_MulVec4(ptr noundef nonnull %52, ptr noundef %0, ptr noundef %88) #10, !dbg !1053
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 32, !dbg !1054
  %90 = addrspacecast ptr addrspace(271) %89 to ptr, !dbg !1055
  call void @Vec4_Scale(ptr noundef nonnull %53, ptr noundef %90, float noundef %45) #10, !dbg !1056
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 32, !dbg !1057
  %92 = addrspacecast ptr addrspace(271) %91 to ptr, !dbg !1058
  call void @Vec4_Scale(ptr noundef nonnull %54, ptr noundef %92, float noundef %45) #10, !dbg !1059
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 32, !dbg !1060
  %94 = addrspacecast ptr addrspace(271) %93 to ptr, !dbg !1061
  call void @Vec4_Scale(ptr noundef nonnull %55, ptr noundef %94, float noundef %45) #10, !dbg !1062
  call void @Vec4_Add(ptr noundef nonnull %53, ptr noundef nonnull %53, ptr noundef nonnull %5) #10, !dbg !1063
  call void @Vec4_Add(ptr noundef nonnull %54, ptr noundef nonnull %54, ptr noundef nonnull %5) #10, !dbg !1064
  call void @Vec4_Add(ptr noundef nonnull %55, ptr noundef nonnull %55, ptr noundef nonnull %5) #10, !dbg !1065
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 16, !dbg !1066
  %96 = addrspacecast ptr addrspace(271) %95 to ptr, !dbg !1067
  call void @Vec4_Mul(ptr noundef nonnull %56, ptr noundef %96, ptr noundef nonnull %4) #10, !dbg !1068
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 16, !dbg !1069
  %98 = addrspacecast ptr addrspace(271) %97 to ptr, !dbg !1070
  call void @Vec4_Mul(ptr noundef nonnull %57, ptr noundef %98, ptr noundef nonnull %4) #10, !dbg !1071
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 16, !dbg !1072
  %100 = addrspacecast ptr addrspace(271) %99 to ptr, !dbg !1073
  call void @Vec4_Mul(ptr noundef nonnull %58, ptr noundef %100, ptr noundef nonnull %4) #10, !dbg !1074
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 12, !dbg !1075
  %102 = load i32, ptr addrspace(271) %101, align 4, !dbg !1075
  %103 = load i32, ptr %59, align 4, !dbg !1076
  %104 = add nsw i32 %103, %102, !dbg !1077
  %105 = shl i32 %104, 4, !dbg !1078
  %106 = getelementptr inbounds i8, ptr addrspace(271) %43, i32 %105, !dbg !1079
  %107 = load i64, ptr addrspace(271) %106, align 8, !dbg !1080
    #dbg_value(i64 %107, !965, !DIExpression(), !968)
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 16, !dbg !1081
    #dbg_value(ptr addrspace(271) %108, !961, !DIExpression(), !968)
  store float 1.000000e+00, ptr %60, align 8, !dbg !1082, !DIAssignID !1083
    #dbg_assign(float 1.000000e+00, !951, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1083, ptr %60, !DIExpression(), !968)
  store float 0.000000e+00, ptr %61, align 4, !dbg !1084, !DIAssignID !1085
    #dbg_assign(float 0.000000e+00, !951, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1085, ptr %61, !DIExpression(), !968)
  store float 1.000000e+00, ptr %62, align 8, !dbg !1086, !DIAssignID !1087
    #dbg_assign(float 1.000000e+00, !951, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !1087, ptr %62, !DIExpression(), !968)
  store float 0.000000e+00, ptr %63, align 4, !dbg !1088, !DIAssignID !1089
    #dbg_assign(float 0.000000e+00, !951, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !1089, ptr %63, !DIExpression(), !968)
  store float 1.000000e+00, ptr %64, align 8, !dbg !1090, !DIAssignID !1091
    #dbg_assign(float 1.000000e+00, !951, !DIExpression(DW_OP_LLVM_fragment, 960, 32), !1091, ptr %64, !DIExpression(), !968)
  store float 0.000000e+00, ptr %65, align 4, !dbg !1092, !DIAssignID !1093
    #dbg_assign(float 0.000000e+00, !951, !DIExpression(DW_OP_LLVM_fragment, 992, 32), !1093, ptr %65, !DIExpression(), !968)
  call void @EftMesh_DrawNowTriClip(ptr noundef nonnull %3, i64 noundef %107, i32 noundef %1) #11, !dbg !1094
  %109 = add nuw nsw i32 %76, 1, !dbg !1095
    #dbg_value(i32 %109, !958, !DIExpression(), !968)
  %110 = load i32, ptr addrspace(271) %68, align 4, !dbg !1033
  %111 = icmp slt i32 %109, %110, !dbg !1096
  br i1 %111, label %75, label %112, !dbg !1097, !llvm.loop !1098

112:                                              ; preds = %75, %66
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 16, !dbg !1100
    #dbg_value(ptr addrspace(271) %113, !959, !DIExpression(), !968)
  %114 = add nuw nsw i32 %67, 1, !dbg !1101
    #dbg_value(i32 %114, !957, !DIExpression(), !968)
  %115 = icmp eq i32 %114, %35, !dbg !1102
  br i1 %115, label %116, label %66, !dbg !1103, !llvm.loop !1104

116:                                              ; preds = %112, %2
  call void @Vu0Cur_Pop() #10, !dbg !1107
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !1108
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !1108
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !1108
  ret void, !dbg !1109
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftMesh_DrawNowPlain(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1110 {
  %3 = alloca [3 x %struct.EftAdScr], align 16, !DIAssignID !1134
    #dbg_assign(i1 poison, !1114, !DIExpression(), !1134, ptr %3, !DIExpression(), !1135)
  %4 = alloca [3 x %struct.EftAdVec], align 16, !DIAssignID !1136
    #dbg_assign(i1 poison, !1115, !DIExpression(), !1136, ptr %4, !DIExpression(), !1135)
  %5 = alloca %struct.EftAdVec, align 16, !DIAssignID !1137
    #dbg_assign(i1 poison, !1116, !DIExpression(), !1137, ptr %5, !DIExpression(), !1135)
  %6 = alloca [3 x %struct.EftAdVec], align 16, !DIAssignID !1138
    #dbg_assign(i1 poison, !1117, !DIExpression(), !1138, ptr %6, !DIExpression(), !1135)
  %7 = alloca [3 x %struct.EftAdVec], align 16, !DIAssignID !1139
    #dbg_assign(i1 poison, !1118, !DIExpression(), !1139, ptr %7, !DIExpression(), !1135)
  %8 = alloca [3 x %struct.EftAdVec], align 16, !DIAssignID !1140
    #dbg_assign(i1 poison, !1119, !DIExpression(), !1140, ptr %8, !DIExpression(), !1135)
  %9 = alloca %struct.EftAdVec, align 16, !DIAssignID !1141
    #dbg_assign(i1 poison, !1120, !DIExpression(), !1141, ptr %9, !DIExpression(), !1135)
    #dbg_value(ptr %0, !1112, !DIExpression(), !1135)
    #dbg_value(i32 %1, !1113, !DIExpression(), !1135)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !1142
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !1143
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !1144
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #12, !dbg !1145
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #12, !dbg !1146
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #12, !dbg !1147
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #12, !dbg !1148
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1149
  %11 = load i8, ptr %10, align 16, !dbg !1149
  %12 = uitofp i8 %11 to float, !dbg !1150
  %13 = fmul float %12, 7.812500e-03, !dbg !1151
  store float %13, ptr %5, align 16, !dbg !1152, !DIAssignID !1153
    #dbg_assign(float %13, !1116, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1153, ptr %5, !DIExpression(), !1135)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 65, !dbg !1154
  %15 = load i8, ptr %14, align 1, !dbg !1154
  %16 = uitofp i8 %15 to float, !dbg !1155
  %17 = fmul float %16, 7.812500e-03, !dbg !1156
  %18 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1157
  store float %17, ptr %18, align 4, !dbg !1158, !DIAssignID !1159
    #dbg_assign(float %17, !1116, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1159, ptr %18, !DIExpression(), !1135)
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 66, !dbg !1160
  %20 = load i8, ptr %19, align 2, !dbg !1160
  %21 = uitofp i8 %20 to float, !dbg !1161
  %22 = fmul float %21, 7.812500e-03, !dbg !1162
  %23 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !1163
  store float %22, ptr %23, align 8, !dbg !1164, !DIAssignID !1165
    #dbg_assign(float %22, !1116, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1165, ptr %23, !DIExpression(), !1135)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 67, !dbg !1166
  %25 = load i8, ptr %24, align 1, !dbg !1166
  %26 = uitofp i8 %25 to float, !dbg !1167
  %27 = fmul float %26, 7.812500e-03, !dbg !1168
  %28 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !1169
  store float %27, ptr %28, align 4, !dbg !1170, !DIAssignID !1171
    #dbg_assign(float %27, !1116, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1171, ptr %28, !DIExpression(), !1135)
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !1172
  %30 = load float, ptr %29, align 16, !dbg !1173
  store float %30, ptr %9, align 16, !dbg !1174, !DIAssignID !1175
    #dbg_assign(float %30, !1120, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1175, ptr %9, !DIExpression(), !1135)
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !1176
  %32 = load float, ptr %31, align 4, !dbg !1177
  %33 = getelementptr inbounds nuw i8, ptr %9, i64 4, !dbg !1178
  store float %32, ptr %33, align 4, !dbg !1179, !DIAssignID !1180
    #dbg_assign(float %32, !1120, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1180, ptr %33, !DIExpression(), !1135)
  %34 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !1181
  store float 0.000000e+00, ptr %34, align 8, !dbg !1182, !DIAssignID !1183
    #dbg_assign(float 0.000000e+00, !1120, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1183, ptr %34, !DIExpression(), !1135)
  %35 = getelementptr inbounds nuw i8, ptr %9, i64 12, !dbg !1184
  store float 0.000000e+00, ptr %35, align 4, !dbg !1185, !DIAssignID !1186
    #dbg_assign(float 0.000000e+00, !1120, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1186, ptr %35, !DIExpression(), !1135)
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 120, !dbg !1187
  %37 = load ptr addrspace(271), ptr %36, align 8, !dbg !1187
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 4, !dbg !1188
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !1189
    #dbg_value(i32 %39, !1123, !DIExpression(), !1135)
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 124, !dbg !1190
  %41 = load ptr addrspace(271), ptr %40, align 4, !dbg !1191
    #dbg_value(ptr addrspace(271) %41, !1126, !DIExpression(), !1135)
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !1192
  %43 = load ptr addrspace(271), ptr %42, align 16, !dbg !1193
    #dbg_value(ptr addrspace(271) %43, !1121, !DIExpression(), !1135)
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !1194
  %45 = load ptr addrspace(271), ptr %44, align 4, !dbg !1195
    #dbg_value(ptr addrspace(271) %45, !1127, !DIExpression(), !1135)
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !1196
  %47 = load ptr addrspace(271), ptr %46, align 8, !dbg !1197
    #dbg_value(ptr addrspace(271) %47, !1122, !DIExpression(), !1135)
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !1198
  %49 = load float, ptr %48, align 16, !dbg !1199
    #dbg_value(float %49, !1133, !DIExpression(), !1135)
  tail call void @Vu0Cur_Push() #10, !dbg !1200
  %50 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1201
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 320, !dbg !1202
  %52 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !1203
  tail call void @Vu0Cur_LoadMtx(ptr noundef %52) #10, !dbg !1204
    #dbg_value(i32 0, !1124, !DIExpression(), !1135)
  %53 = icmp sgt i32 %39, 0, !dbg !1205
  br i1 %53, label %54, label %163, !dbg !1207

54:                                               ; preds = %2
  %55 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %56 = getelementptr inbounds nuw i8, ptr %6, i64 32
  %57 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %58 = getelementptr inbounds nuw i8, ptr %7, i64 32
  %59 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %60 = getelementptr inbounds nuw i8, ptr %4, i64 32
  %61 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %62 = getelementptr inbounds nuw i8, ptr %7, i64 12
  %63 = getelementptr inbounds nuw i8, ptr %7, i64 24
  %64 = getelementptr inbounds nuw i8, ptr %7, i64 28
  %65 = getelementptr inbounds nuw i8, ptr %7, i64 40
  %66 = getelementptr inbounds nuw i8, ptr %7, i64 44
  %67 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %68 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %69 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %70 = getelementptr inbounds nuw i8, ptr %3, i64 20
  %71 = getelementptr inbounds nuw i8, ptr %3, i64 24
  %72 = getelementptr inbounds nuw i8, ptr %3, i64 32
  %73 = getelementptr inbounds nuw i8, ptr %3, i64 36
  %74 = getelementptr inbounds nuw i8, ptr %3, i64 40
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 100
  %76 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %77 = getelementptr inbounds nuw i8, ptr %8, i64 32
  br label %78, !dbg !1207

78:                                               ; preds = %54, %159
  %79 = phi i32 [ 0, %54 ], [ %161, %159 ]
  %80 = phi ptr addrspace(271) [ %41, %54 ], [ %160, %159 ]
    #dbg_value(i32 %79, !1124, !DIExpression(), !1135)
    #dbg_value(ptr addrspace(271) %80, !1126, !DIExpression(), !1135)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !1128, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 16, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1135)
    #dbg_value(i32 0, !1125, !DIExpression(), !1135)
  %81 = load i32, ptr addrspace(271) %80, align 4, !dbg !1208
  %82 = icmp sgt i32 %81, 0, !dbg !1211
  br i1 %82, label %83, label %159, !dbg !1212

83:                                               ; preds = %78
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 8, !dbg !1213
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !1213
    #dbg_value(!DIArgList(ptr addrspace(271) %43, i32 %85), !1128, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 16, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1135)
  %86 = getelementptr inbounds %struct.EftMeshTri, ptr addrspace(271) %43, i32 %85, !dbg !1214
    #dbg_value(ptr addrspace(271) %86, !1128, !DIExpression(), !1135)
  br label %87, !dbg !1215

87:                                               ; preds = %83, %154
  %88 = phi i32 [ %156, %154 ], [ 0, %83 ]
  %89 = phi ptr addrspace(271) [ %155, %154 ], [ %86, %83 ]
    #dbg_value(i32 %88, !1125, !DIExpression(), !1135)
    #dbg_value(ptr addrspace(271) %89, !1128, !DIExpression(), !1135)
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !1216
  %91 = getelementptr inbounds %struct.EftMeshVtx, ptr addrspace(271) %45, i32 %90, !dbg !1218
    #dbg_value(ptr addrspace(271) %91, !1129, !DIExpression(), !1135)
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 4, !dbg !1219
  %93 = load i32, ptr addrspace(271) %92, align 4, !dbg !1219
  %94 = getelementptr inbounds %struct.EftMeshVtx, ptr addrspace(271) %45, i32 %93, !dbg !1220
    #dbg_value(ptr addrspace(271) %94, !1130, !DIExpression(), !1135)
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 8, !dbg !1221
  %96 = load i32, ptr addrspace(271) %95, align 4, !dbg !1221
  %97 = getelementptr inbounds %struct.EftMeshVtx, ptr addrspace(271) %45, i32 %96, !dbg !1222
    #dbg_value(ptr addrspace(271) %97, !1131, !DIExpression(), !1135)
  %98 = addrspacecast ptr addrspace(271) %91 to ptr, !dbg !1223
  call void @Mtx_MulVec4(ptr noundef nonnull %6, ptr noundef %0, ptr noundef %98) #10, !dbg !1224
  %99 = addrspacecast ptr addrspace(271) %94 to ptr, !dbg !1225
  call void @Mtx_MulVec4(ptr noundef nonnull %55, ptr noundef %0, ptr noundef %99) #10, !dbg !1226
  %100 = addrspacecast ptr addrspace(271) %97 to ptr, !dbg !1227
  call void @Mtx_MulVec4(ptr noundef nonnull %56, ptr noundef %0, ptr noundef %100) #10, !dbg !1228
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 32, !dbg !1229
  %102 = addrspacecast ptr addrspace(271) %101 to ptr, !dbg !1230
  call void @Vec4_Scale(ptr noundef nonnull %7, ptr noundef %102, float noundef %49) #10, !dbg !1231
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 32, !dbg !1232
  %104 = addrspacecast ptr addrspace(271) %103 to ptr, !dbg !1233
  call void @Vec4_Scale(ptr noundef nonnull %57, ptr noundef %104, float noundef %49) #10, !dbg !1234
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 32, !dbg !1235
  %106 = addrspacecast ptr addrspace(271) %105 to ptr, !dbg !1236
  call void @Vec4_Scale(ptr noundef nonnull %58, ptr noundef %106, float noundef %49) #10, !dbg !1237
  call void @Vec4_Add(ptr noundef nonnull %7, ptr noundef nonnull %7, ptr noundef nonnull %9) #10, !dbg !1238
  call void @Vec4_Add(ptr noundef nonnull %57, ptr noundef nonnull %57, ptr noundef nonnull %9) #10, !dbg !1239
  call void @Vec4_Add(ptr noundef nonnull %58, ptr noundef nonnull %58, ptr noundef nonnull %9) #10, !dbg !1240
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 16, !dbg !1241
  %108 = addrspacecast ptr addrspace(271) %107 to ptr, !dbg !1242
  call void @Vec4_Mul(ptr noundef nonnull %4, ptr noundef %108, ptr noundef nonnull %5) #10, !dbg !1243
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 16, !dbg !1244
  %110 = addrspacecast ptr addrspace(271) %109 to ptr, !dbg !1245
  call void @Vec4_Mul(ptr noundef nonnull %59, ptr noundef %110, ptr noundef nonnull %5) #10, !dbg !1246
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 16, !dbg !1247
  %112 = addrspacecast ptr addrspace(271) %111 to ptr, !dbg !1248
  call void @Vec4_Mul(ptr noundef nonnull %60, ptr noundef %112, ptr noundef nonnull %5) #10, !dbg !1249
  store float 1.000000e+00, ptr %61, align 8, !dbg !1250, !DIAssignID !1251
    #dbg_assign(float 1.000000e+00, !1118, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1251, ptr %61, !DIExpression(), !1135)
  store float 0.000000e+00, ptr %62, align 4, !dbg !1252, !DIAssignID !1253
    #dbg_assign(float 0.000000e+00, !1118, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1253, ptr %62, !DIExpression(), !1135)
  store float 1.000000e+00, ptr %63, align 8, !dbg !1254, !DIAssignID !1255
    #dbg_assign(float 1.000000e+00, !1118, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1255, ptr %63, !DIExpression(), !1135)
  store float 0.000000e+00, ptr %64, align 4, !dbg !1256, !DIAssignID !1257
    #dbg_assign(float 0.000000e+00, !1118, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1257, ptr %64, !DIExpression(), !1135)
  store float 1.000000e+00, ptr %65, align 8, !dbg !1258, !DIAssignID !1259
    #dbg_assign(float 1.000000e+00, !1118, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1259, ptr %65, !DIExpression(), !1135)
  store float 0.000000e+00, ptr %66, align 4, !dbg !1260, !DIAssignID !1261
    #dbg_assign(float 0.000000e+00, !1118, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1261, ptr %66, !DIExpression(), !1135)
  %113 = call i32 @Vu0Cur_ProjectPointsStq(ptr noundef nonnull %3, ptr noundef nonnull %8, ptr noundef nonnull %6, ptr noundef nonnull %7, i32 noundef 3) #10, !dbg !1262
  %114 = load i32, ptr %3, align 16, !dbg !1263
    #dbg_value(i32 %114, !870, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1265)
  %115 = load i32, ptr %67, align 4, !dbg !1263
    #dbg_value(i32 %115, !870, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1265)
  %116 = load i32, ptr %68, align 8, !dbg !1263
    #dbg_value(i32 %116, !870, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1265)
    #dbg_value(i32 poison, !870, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1265)
    #dbg_value(ptr undef, !870, !DIExpression(DW_OP_deref), !1265)
  %117 = icmp sgt i32 %116, 0, !dbg !1267
  %118 = add i32 %114, -1
  %119 = icmp ult i32 %118, 65519
  %120 = select i1 %117, i1 %119, i1 false
  %121 = add i32 %115, -1, !dbg !1268
  %122 = icmp ult i32 %121, 65519, !dbg !1268
  %123 = select i1 %120, i1 %122, i1 false, !dbg !1268
  br i1 %123, label %124, label %154, !dbg !1268

124:                                              ; preds = %87
  %125 = load i32, ptr %69, align 16, !dbg !1269
    #dbg_value(i32 %125, !870, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1270)
  %126 = load i32, ptr %70, align 4, !dbg !1269
    #dbg_value(i32 %126, !870, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1270)
  %127 = load i32, ptr %71, align 8, !dbg !1269
    #dbg_value(i32 %127, !870, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1270)
    #dbg_value(i32 poison, !870, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1270)
    #dbg_value(ptr undef, !870, !DIExpression(DW_OP_deref), !1270)
  %128 = icmp sgt i32 %127, 0, !dbg !1272
  %129 = add i32 %125, -1
  %130 = icmp ult i32 %129, 65519
  %131 = select i1 %128, i1 %130, i1 false
  %132 = add i32 %126, -1, !dbg !1273
  %133 = icmp ult i32 %132, 65519, !dbg !1273
  %134 = select i1 %131, i1 %133, i1 false, !dbg !1273
  br i1 %134, label %135, label %154, !dbg !1273

135:                                              ; preds = %124
  %136 = load i32, ptr %72, align 16, !dbg !1274
    #dbg_value(i32 %136, !870, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1275)
  %137 = load i32, ptr %73, align 4, !dbg !1274
    #dbg_value(i32 %137, !870, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1275)
  %138 = load i32, ptr %74, align 8, !dbg !1274
    #dbg_value(i32 %138, !870, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1275)
    #dbg_value(i32 poison, !870, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1275)
    #dbg_value(ptr undef, !870, !DIExpression(DW_OP_deref), !1275)
  %139 = icmp sgt i32 %138, 0, !dbg !1277
  %140 = add i32 %136, -1
  %141 = icmp ult i32 %140, 65519
  %142 = select i1 %139, i1 %141, i1 false
  %143 = add i32 %137, -1, !dbg !1278
  %144 = icmp ult i32 %143, 65519, !dbg !1278
  %145 = select i1 %142, i1 %144, i1 false, !dbg !1278
  br i1 %145, label %146, label %154, !dbg !1278

146:                                              ; preds = %135
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 12, !dbg !1279
  %148 = load i32, ptr addrspace(271) %147, align 4, !dbg !1279
  %149 = load i32, ptr %75, align 4, !dbg !1281
  %150 = add nsw i32 %149, %148, !dbg !1282
  %151 = shl i32 %150, 4, !dbg !1283
  %152 = getelementptr inbounds i8, ptr addrspace(271) %47, i32 %151, !dbg !1284
  %153 = load i64, ptr addrspace(271) %152, align 8, !dbg !1285
    #dbg_value(i64 %153, !1132, !DIExpression(), !1135)
  call void @EftMesh_SendTri(ptr noundef nonnull %3, ptr noundef nonnull %69, ptr noundef nonnull %72, ptr noundef nonnull %4, ptr noundef nonnull %59, ptr noundef nonnull %60, ptr noundef nonnull %8, ptr noundef nonnull %76, ptr noundef nonnull %77, i64 noundef %153, i32 noundef %1) #11, !dbg !1286
  br label %154, !dbg !1287

154:                                              ; preds = %135, %124, %87, %146
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 16, !dbg !1288
    #dbg_value(ptr addrspace(271) %155, !1128, !DIExpression(), !1135)
  %156 = add nuw nsw i32 %88, 1, !dbg !1289
    #dbg_value(i32 %156, !1125, !DIExpression(), !1135)
  %157 = load i32, ptr addrspace(271) %80, align 4, !dbg !1208
  %158 = icmp slt i32 %156, %157, !dbg !1290
  br i1 %158, label %87, label %159, !dbg !1291, !llvm.loop !1292

159:                                              ; preds = %154, %78
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 16, !dbg !1294
    #dbg_value(ptr addrspace(271) %160, !1126, !DIExpression(), !1135)
  %161 = add nuw nsw i32 %79, 1, !dbg !1295
    #dbg_value(i32 %161, !1124, !DIExpression(), !1135)
  %162 = icmp eq i32 %161, %39, !dbg !1296
  br i1 %162, label %163, label %78, !dbg !1297, !llvm.loop !1298

163:                                              ; preds = %159, %2
  call void @Vu0Cur_Pop() #10, !dbg !1301
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #12, !dbg !1302
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #12, !dbg !1302
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #12, !dbg !1302
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #12, !dbg !1302
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !1302
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !1302
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !1302
  ret void, !dbg !1303
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #5

; Function Attrs: noimplicitfloat
declare !dbg !1304 dso_local void @Vu0Cur_Push() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1307 dso_local void @Vu0Cur_LoadMtx(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1308 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1312 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1315 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1318 dso_local void @Vec4_Mul(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftMesh_DrawTriClip(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i64 noundef %6, i32 noundef %7) local_unnamed_addr #0 !dbg !1319 {
  %9 = alloca [16 x %struct.EftMeshOut], align 16, !DIAssignID !1345
    #dbg_assign(i1 poison, !1332, !DIExpression(), !1345, ptr %9, !DIExpression(), !1346)
  %10 = alloca [9 x %struct.EftAdScr], align 16, !DIAssignID !1347
    #dbg_assign(i1 poison, !1336, !DIExpression(), !1347, ptr %10, !DIExpression(), !1346)
  %11 = alloca [9 x %struct.EftAdVec], align 16, !DIAssignID !1348
    #dbg_assign(i1 poison, !1338, !DIExpression(), !1348, ptr %11, !DIExpression(), !1346)
    #dbg_value(ptr %0, !1324, !DIExpression(), !1346)
    #dbg_value(i32 %1, !1325, !DIExpression(), !1346)
    #dbg_value(i32 %2, !1326, !DIExpression(), !1346)
    #dbg_value(i32 %3, !1327, !DIExpression(), !1346)
    #dbg_value(i32 %4, !1328, !DIExpression(), !1346)
    #dbg_value(i32 %5, !1329, !DIExpression(), !1346)
    #dbg_value(i64 %6, !1330, !DIExpression(), !1346)
    #dbg_value(i32 %7, !1331, !DIExpression(), !1346)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #12, !dbg !1349
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(144) %9, ptr noundef nonnull align 4 dereferenceable(144) %0, i64 144, i1 false), !dbg !1350, !DIAssignID !1351
    #dbg_assign(i1 poison, !1332, !DIExpression(DW_OP_LLVM_fragment, 0, 1152), !1351, ptr %9, !DIExpression(), !1346)
    #dbg_value(ptr %9, !1324, !DIExpression(), !1346)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #12, !dbg !1352
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #12, !dbg !1353
  %12 = tail call ptr @EftGfx_GetClipPlanes() #10, !dbg !1354
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !1355
    #dbg_value(i32 0, !1342, !DIExpression(), !1346)
    #dbg_value(i32 3, !1341, !DIExpression(), !1346)
    #dbg_value(ptr addrspace(271) %13, !1340, !DIExpression(), !1346)
  %14 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %9, ptr noundef %12, i32 noundef 3) #10, !dbg !1356
    #dbg_value(i32 %14, !1341, !DIExpression(), !1346)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 16, !dbg !1359
    #dbg_value(ptr addrspace(271) %15, !1340, !DIExpression(), !1346)
    #dbg_value(i32 1, !1342, !DIExpression(), !1346)
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !1360
  %17 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %9, ptr noundef %16, i32 noundef %14) #10, !dbg !1361
    #dbg_value(i32 %17, !1341, !DIExpression(), !1346)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 32, !dbg !1362
    #dbg_value(ptr addrspace(271) %18, !1340, !DIExpression(), !1346)
    #dbg_value(i32 2, !1342, !DIExpression(), !1346)
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1360
  %20 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %9, ptr noundef %19, i32 noundef %17) #10, !dbg !1363
    #dbg_value(i32 %20, !1341, !DIExpression(), !1346)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 48, !dbg !1364
    #dbg_value(ptr addrspace(271) %21, !1340, !DIExpression(), !1346)
    #dbg_value(i32 3, !1342, !DIExpression(), !1346)
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !1360
  %23 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %9, ptr noundef %22, i32 noundef %20) #10, !dbg !1365
    #dbg_value(i32 %23, !1341, !DIExpression(), !1346)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 64, !dbg !1366
    #dbg_value(ptr addrspace(271) %24, !1340, !DIExpression(), !1346)
    #dbg_value(i32 4, !1342, !DIExpression(), !1346)
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !1360
  %26 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %9, ptr noundef %25, i32 noundef %23) #10, !dbg !1367
    #dbg_value(i32 %26, !1341, !DIExpression(), !1346)
    #dbg_value(ptr addrspace(271) %24, !1340, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !1346)
    #dbg_value(i32 5, !1342, !DIExpression(), !1346)
  %27 = icmp eq i32 %26, 0, !dbg !1368
  br i1 %27, label %118, label %28, !dbg !1370

28:                                               ; preds = %8
  call void @ClipPoly_ProjectCur(ptr noundef nonnull %10, ptr noundef nonnull %11, ptr noundef nonnull %9, i32 noundef %26) #10, !dbg !1371
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 8, !dbg !1372
  %30 = addrspacecast ptr %29 to ptr addrspace(271), !dbg !1373
    #dbg_value(ptr addrspace(271) %30, !1344, !DIExpression(), !1346)
    #dbg_value(i32 2, !1342, !DIExpression(), !1346)
  %31 = icmp sgt i32 %26, 2, !dbg !1374
  br i1 %31, label %32, label %118, !dbg !1376

32:                                               ; preds = %28
  %33 = icmp eq i32 %5, 0
  %34 = getelementptr inbounds nuw i8, ptr %10, i64 4
  %35 = getelementptr inbounds nuw i8, ptr %9, i64 32
  %36 = zext nneg i32 %26 to i64, !dbg !1377
  br label %37, !dbg !1376

37:                                               ; preds = %32, %115
  %38 = phi i64 [ 2, %32 ], [ %116, %115 ]
    #dbg_value(i64 %38, !1342, !DIExpression(), !1346)
  %39 = load i32, ptr %29, align 8, !dbg !1378
  %40 = add nsw i64 %38, -1, !dbg !1380
  %41 = trunc nuw nsw i64 %40 to i32, !dbg !1381
  %42 = shl i32 %41, 4, !dbg !1381
  %43 = getelementptr inbounds i8, ptr addrspace(271) %30, i32 %42, !dbg !1382
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !1382
  %45 = add nsw i32 %44, %39, !dbg !1383
  %46 = trunc nuw nsw i64 %38 to i32, !dbg !1384
  %47 = shl i32 %46, 4, !dbg !1384
  %48 = getelementptr inbounds i8, ptr addrspace(271) %30, i32 %47, !dbg !1385
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !1385
  %50 = add nsw i32 %45, %49, !dbg !1386
  %51 = sdiv i32 %50, 3, !dbg !1387
  %52 = ashr i32 %51, 8, !dbg !1388
    #dbg_value(i32 %52, !1343, !DIExpression(), !1346)
  %53 = sub nsw i32 4096, %52
  %54 = select i1 %33, i32 %52, i32 %53, !dbg !1389
    #dbg_value(i32 %54, !1343, !DIExpression(), !1346)
  %55 = icmp sgt i32 %39, 16777215, !dbg !1391
  br i1 %55, label %56, label %58, !dbg !1393

56:                                               ; preds = %37
  store i32 16777215, ptr %29, align 8, !dbg !1394, !DIAssignID !1396
    #dbg_assign(i32 16777215, !1336, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1396, ptr %29, !DIExpression(), !1346)
  %57 = load i32, ptr addrspace(271) %43, align 4, !dbg !1397
  br label %58, !dbg !1399

58:                                               ; preds = %56, %37
  %59 = phi i32 [ %57, %56 ], [ %44, %37 ], !dbg !1397
  %60 = icmp sgt i32 %59, 16777215, !dbg !1400
  br i1 %60, label %61, label %62, !dbg !1401

61:                                               ; preds = %58
  store i32 16777215, ptr addrspace(271) %43, align 4, !dbg !1402
  br label %62, !dbg !1404

62:                                               ; preds = %61, %58
  %63 = load i32, ptr addrspace(271) %48, align 4, !dbg !1405
  %64 = icmp sgt i32 %63, 16777215, !dbg !1407
  br i1 %64, label %65, label %66, !dbg !1408

65:                                               ; preds = %62
  store i32 16777215, ptr addrspace(271) %48, align 4, !dbg !1409
  br label %66, !dbg !1411

66:                                               ; preds = %65, %62
  %67 = load i32, ptr %10, align 16, !dbg !1412
    #dbg_value(i32 %67, !870, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1414)
  %68 = load i32, ptr %34, align 4, !dbg !1412
    #dbg_value(i32 %68, !870, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1414)
  %69 = load i32, ptr %29, align 8, !dbg !1412
    #dbg_value(i32 %69, !870, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1414)
    #dbg_value(i32 poison, !870, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1414)
    #dbg_value(ptr undef, !870, !DIExpression(DW_OP_deref), !1414)
  %70 = icmp sgt i32 %69, 0, !dbg !1416
  %71 = add i32 %67, -1
  %72 = icmp ult i32 %71, 65519
  %73 = select i1 %70, i1 %72, i1 false
  %74 = add i32 %68, -1, !dbg !1417
  %75 = icmp ult i32 %74, 65519, !dbg !1417
  %76 = select i1 %73, i1 %75, i1 false, !dbg !1417
  br i1 %76, label %105, label %77, !dbg !1417

77:                                               ; preds = %66
  %78 = getelementptr inbounds %struct.EftAdScr, ptr %10, i64 %40, !dbg !1418
  %79 = load i32, ptr %78, align 16, !dbg !1419
    #dbg_value(i32 %79, !870, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1420)
  %80 = getelementptr inbounds nuw i8, ptr %78, i64 4, !dbg !1419
  %81 = load i32, ptr %80, align 4, !dbg !1419
    #dbg_value(i32 %81, !870, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1420)
  %82 = getelementptr inbounds nuw i8, ptr %78, i64 8, !dbg !1419
  %83 = load i32, ptr %82, align 8, !dbg !1419
    #dbg_value(i32 %83, !870, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1420)
    #dbg_value(i32 poison, !870, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1420)
    #dbg_value(ptr undef, !870, !DIExpression(DW_OP_deref), !1420)
  %84 = icmp sgt i32 %83, 0, !dbg !1422
  %85 = add i32 %79, -1
  %86 = icmp ult i32 %85, 65519
  %87 = select i1 %84, i1 %86, i1 false
  %88 = add i32 %81, -1, !dbg !1423
  %89 = icmp ult i32 %88, 65519, !dbg !1423
  %90 = select i1 %87, i1 %89, i1 false, !dbg !1423
  br i1 %90, label %105, label %91, !dbg !1423

91:                                               ; preds = %77
  %92 = getelementptr inbounds nuw %struct.EftAdScr, ptr %10, i64 %38, !dbg !1424
  %93 = load i32, ptr %92, align 16, !dbg !1425
    #dbg_value(i32 %93, !870, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1426)
  %94 = getelementptr inbounds nuw i8, ptr %92, i64 4, !dbg !1425
  %95 = load i32, ptr %94, align 4, !dbg !1425
    #dbg_value(i32 %95, !870, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1426)
  %96 = getelementptr inbounds nuw i8, ptr %92, i64 8, !dbg !1425
  %97 = load i32, ptr %96, align 8, !dbg !1425
    #dbg_value(i32 %97, !870, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1426)
    #dbg_value(i32 poison, !870, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1426)
    #dbg_value(ptr undef, !870, !DIExpression(DW_OP_deref), !1426)
  %98 = icmp sgt i32 %97, 0, !dbg !1428
  %99 = add i32 %93, -1
  %100 = icmp ult i32 %99, 65519
  %101 = select i1 %98, i1 %100, i1 false
  %102 = add i32 %95, -1, !dbg !1429
  %103 = icmp ult i32 %102, 65519, !dbg !1429
  %104 = select i1 %101, i1 %103, i1 false, !dbg !1429
  br i1 %104, label %105, label %115, !dbg !1429

105:                                              ; preds = %91, %77, %66
  %106 = getelementptr inbounds %struct.EftAdScr, ptr %10, i64 %40, !dbg !1430
  %107 = getelementptr inbounds nuw %struct.EftAdScr, ptr %10, i64 %38, !dbg !1431
  %108 = getelementptr inbounds %struct.EftMeshOut, ptr %9, i64 %40, !dbg !1432
  %109 = getelementptr inbounds nuw i8, ptr %108, i64 32, !dbg !1433
  %110 = getelementptr inbounds nuw %struct.EftMeshOut, ptr %9, i64 %38, !dbg !1434
  %111 = getelementptr inbounds nuw i8, ptr %110, i64 32, !dbg !1435
  %112 = getelementptr inbounds %struct.EftAdVec, ptr %11, i64 %40, !dbg !1436
  %113 = getelementptr inbounds nuw %struct.EftAdVec, ptr %11, i64 %38, !dbg !1437
  %114 = add nsw i32 %54, %7, !dbg !1438
  call void @EftMesh_QueueTri(ptr noundef nonnull %10, ptr noundef nonnull %106, ptr noundef nonnull %107, ptr noundef nonnull %35, ptr noundef nonnull %109, ptr noundef nonnull %111, ptr noundef nonnull %11, ptr noundef nonnull %112, ptr noundef nonnull %113, i32 noundef %3, i32 poison, i32 noundef %1, i32 noundef %2, i32 noundef %114, i64 noundef %6) #11, !dbg !1439
  br label %115, !dbg !1440

115:                                              ; preds = %91, %105
  %116 = add nuw nsw i64 %38, 1, !dbg !1441
    #dbg_value(i64 %116, !1342, !DIExpression(), !1346)
  %117 = icmp eq i64 %116, %36, !dbg !1377
  br i1 %117, label %118, label %37, !dbg !1442, !llvm.loop !1443

118:                                              ; preds = %115, %28, %8
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #12, !dbg !1446
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #12, !dbg !1446
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #12, !dbg !1446
  ret void, !dbg !1447
}

; Function Attrs: noimplicitfloat
declare !dbg !1448 dso_local void @Vu0Cur_Pop() local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftMesh_DrawNowTriClip(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1449 {
  %4 = alloca [16 x %struct.EftMeshOut], align 16, !DIAssignID !1463
    #dbg_assign(i1 poison, !1456, !DIExpression(), !1463, ptr %4, !DIExpression(), !1464)
  %5 = alloca [9 x %struct.EftAdScr], align 16, !DIAssignID !1465
    #dbg_assign(i1 poison, !1457, !DIExpression(), !1465, ptr %5, !DIExpression(), !1464)
  %6 = alloca [9 x %struct.EftAdVec], align 16, !DIAssignID !1466
    #dbg_assign(i1 poison, !1458, !DIExpression(), !1466, ptr %6, !DIExpression(), !1464)
    #dbg_value(ptr %0, !1453, !DIExpression(), !1464)
    #dbg_value(i64 %1, !1454, !DIExpression(), !1464)
    #dbg_value(i32 %2, !1455, !DIExpression(), !1464)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !1467
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(144) %4, ptr noundef nonnull align 4 dereferenceable(144) %0, i64 144, i1 false), !dbg !1468, !DIAssignID !1469
    #dbg_assign(i1 poison, !1456, !DIExpression(DW_OP_LLVM_fragment, 0, 1152), !1469, ptr %4, !DIExpression(), !1464)
    #dbg_value(ptr %4, !1453, !DIExpression(), !1464)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !1470
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #12, !dbg !1471
  %7 = tail call ptr @EftGfx_GetClipPlanes() #10, !dbg !1472
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !1473
    #dbg_value(i32 0, !1461, !DIExpression(), !1464)
    #dbg_value(i32 3, !1460, !DIExpression(), !1464)
    #dbg_value(ptr addrspace(271) %8, !1459, !DIExpression(), !1464)
  %9 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %4, ptr noundef %7, i32 noundef 3) #10, !dbg !1474
    #dbg_value(i32 %9, !1460, !DIExpression(), !1464)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !1477
    #dbg_value(ptr addrspace(271) %10, !1459, !DIExpression(), !1464)
    #dbg_value(i32 1, !1461, !DIExpression(), !1464)
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1478
  %12 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %4, ptr noundef %11, i32 noundef %9) #10, !dbg !1479
    #dbg_value(i32 %12, !1460, !DIExpression(), !1464)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 32, !dbg !1480
    #dbg_value(ptr addrspace(271) %13, !1459, !DIExpression(), !1464)
    #dbg_value(i32 2, !1461, !DIExpression(), !1464)
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !1478
  %15 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %4, ptr noundef %14, i32 noundef %12) #10, !dbg !1481
    #dbg_value(i32 %15, !1460, !DIExpression(), !1464)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 48, !dbg !1482
    #dbg_value(ptr addrspace(271) %16, !1459, !DIExpression(), !1464)
    #dbg_value(i32 3, !1461, !DIExpression(), !1464)
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1478
  %18 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %4, ptr noundef %17, i32 noundef %15) #10, !dbg !1483
    #dbg_value(i32 %18, !1460, !DIExpression(), !1464)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 64, !dbg !1484
    #dbg_value(ptr addrspace(271) %19, !1459, !DIExpression(), !1464)
    #dbg_value(i32 4, !1461, !DIExpression(), !1464)
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !1478
  %21 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %4, ptr noundef %20, i32 noundef %18) #10, !dbg !1485
    #dbg_value(i32 %21, !1460, !DIExpression(), !1464)
    #dbg_value(ptr addrspace(271) %19, !1459, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !1464)
    #dbg_value(i32 5, !1461, !DIExpression(), !1464)
  %22 = icmp eq i32 %21, 0, !dbg !1486
  br i1 %22, label %100, label %23, !dbg !1488

23:                                               ; preds = %3
  call void @ClipPoly_ProjectCur(ptr noundef nonnull %5, ptr noundef nonnull %6, ptr noundef nonnull %4, i32 noundef %21) #10, !dbg !1489
  %24 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !1490
  %25 = addrspacecast ptr %24 to ptr addrspace(271), !dbg !1491
    #dbg_value(ptr addrspace(271) %25, !1462, !DIExpression(), !1464)
    #dbg_value(i32 2, !1461, !DIExpression(), !1464)
  %26 = icmp sgt i32 %21, 2, !dbg !1492
  br i1 %26, label %27, label %100, !dbg !1494

27:                                               ; preds = %23
  %28 = getelementptr inbounds nuw i8, ptr %5, i64 4
  %29 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %30 = getelementptr inbounds nuw i8, ptr %5, i64 20
  %31 = getelementptr inbounds nuw i8, ptr %5, i64 24
  %32 = getelementptr inbounds nuw i8, ptr %5, i64 32
  %33 = getelementptr inbounds nuw i8, ptr %5, i64 36
  %34 = getelementptr inbounds nuw i8, ptr %5, i64 40
  %35 = getelementptr inbounds nuw i8, ptr %4, i64 32
  %36 = zext nneg i32 %21 to i64, !dbg !1495
  br label %37, !dbg !1494

37:                                               ; preds = %27, %97
  %38 = phi i64 [ 2, %27 ], [ %98, %97 ]
    #dbg_value(i64 %38, !1461, !DIExpression(), !1464)
  %39 = load i32, ptr %24, align 8, !dbg !1496
  %40 = icmp sgt i32 %39, 16777215, !dbg !1499
  br i1 %40, label %41, label %42, !dbg !1500

41:                                               ; preds = %37
  store i32 16777215, ptr %24, align 8, !dbg !1501, !DIAssignID !1503
    #dbg_assign(i32 16777215, !1457, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1503, ptr %24, !DIExpression(), !1464)
  br label %42, !dbg !1504

42:                                               ; preds = %41, %37
  %43 = add nsw i64 %38, -1, !dbg !1505
  %44 = getelementptr inbounds %struct.EftAdScr, ptr %5, i64 %43, !dbg !1507
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 8, !dbg !1508
  %46 = load i32, ptr %45, align 8, !dbg !1509
  %47 = icmp sgt i32 %46, 16777215, !dbg !1510
  br i1 %47, label %48, label %49, !dbg !1511

48:                                               ; preds = %42
  store i32 16777215, ptr %45, align 8, !dbg !1512
  br label %49, !dbg !1514

49:                                               ; preds = %48, %42
  %50 = trunc nuw nsw i64 %38 to i32, !dbg !1515
  %51 = shl i32 %50, 4, !dbg !1515
  %52 = getelementptr inbounds i8, ptr addrspace(271) %25, i32 %51, !dbg !1517
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !1517
  %54 = icmp sgt i32 %53, 16777215, !dbg !1518
  br i1 %54, label %55, label %56, !dbg !1519

55:                                               ; preds = %49
  store i32 16777215, ptr addrspace(271) %52, align 4, !dbg !1520
  br label %56, !dbg !1522

56:                                               ; preds = %55, %49
  %57 = load i32, ptr %5, align 16, !dbg !1523
    #dbg_value(i32 %57, !870, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1525)
  %58 = load i32, ptr %28, align 4, !dbg !1523
    #dbg_value(i32 %58, !870, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1525)
  %59 = load i32, ptr %24, align 8, !dbg !1523
    #dbg_value(i32 %59, !870, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1525)
    #dbg_value(i32 poison, !870, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1525)
    #dbg_value(ptr undef, !870, !DIExpression(DW_OP_deref), !1525)
  %60 = icmp sgt i32 %59, 0, !dbg !1527
  %61 = add i32 %57, -1
  %62 = icmp ult i32 %61, 65519
  %63 = select i1 %60, i1 %62, i1 false
  %64 = add i32 %58, -1, !dbg !1528
  %65 = icmp ult i32 %64, 65519, !dbg !1528
  %66 = select i1 %63, i1 %65, i1 false, !dbg !1528
  br i1 %66, label %89, label %67, !dbg !1528

67:                                               ; preds = %56
  %68 = load i32, ptr %29, align 16, !dbg !1529
    #dbg_value(i32 %68, !870, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1530)
  %69 = load i32, ptr %30, align 4, !dbg !1529
    #dbg_value(i32 %69, !870, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1530)
  %70 = load i32, ptr %31, align 8, !dbg !1529
    #dbg_value(i32 %70, !870, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1530)
    #dbg_value(i32 poison, !870, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1530)
    #dbg_value(ptr undef, !870, !DIExpression(DW_OP_deref), !1530)
  %71 = icmp sgt i32 %70, 0, !dbg !1532
  %72 = add i32 %68, -1
  %73 = icmp ult i32 %72, 65519
  %74 = select i1 %71, i1 %73, i1 false
  %75 = add i32 %69, -1, !dbg !1533
  %76 = icmp ult i32 %75, 65519, !dbg !1533
  %77 = select i1 %74, i1 %76, i1 false, !dbg !1533
  br i1 %77, label %89, label %78, !dbg !1533

78:                                               ; preds = %67
  %79 = load i32, ptr %32, align 16, !dbg !1534
    #dbg_value(i32 %79, !870, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1535)
  %80 = load i32, ptr %33, align 4, !dbg !1534
    #dbg_value(i32 %80, !870, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1535)
  %81 = load i32, ptr %34, align 8, !dbg !1534
    #dbg_value(i32 %81, !870, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1535)
    #dbg_value(i32 poison, !870, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1535)
    #dbg_value(ptr undef, !870, !DIExpression(DW_OP_deref), !1535)
  %82 = icmp sgt i32 %81, 0, !dbg !1537
  %83 = add i32 %79, -1
  %84 = icmp ult i32 %83, 65519
  %85 = select i1 %82, i1 %84, i1 false
  %86 = add i32 %80, -1, !dbg !1538
  %87 = icmp ult i32 %86, 65519, !dbg !1538
  %88 = select i1 %85, i1 %87, i1 false, !dbg !1538
  br i1 %88, label %89, label %97, !dbg !1538

89:                                               ; preds = %78, %67, %56
  %90 = getelementptr inbounds nuw %struct.EftAdScr, ptr %5, i64 %38, !dbg !1539
  %91 = getelementptr inbounds %struct.EftMeshOut, ptr %4, i64 %43, !dbg !1540
  %92 = getelementptr inbounds nuw i8, ptr %91, i64 32, !dbg !1541
  %93 = getelementptr inbounds nuw %struct.EftMeshOut, ptr %4, i64 %38, !dbg !1542
  %94 = getelementptr inbounds nuw i8, ptr %93, i64 32, !dbg !1543
  %95 = getelementptr inbounds %struct.EftAdVec, ptr %6, i64 %43, !dbg !1544
  %96 = getelementptr inbounds nuw %struct.EftAdVec, ptr %6, i64 %38, !dbg !1545
  call void @EftMesh_SendTri(ptr noundef nonnull %5, ptr noundef nonnull %44, ptr noundef nonnull %90, ptr noundef nonnull %35, ptr noundef nonnull %92, ptr noundef nonnull %94, ptr noundef nonnull %6, ptr noundef nonnull %95, ptr noundef nonnull %96, i64 noundef %1, i32 noundef %2) #11, !dbg !1546
  br label %97, !dbg !1547

97:                                               ; preds = %78, %89
  %98 = add nuw nsw i64 %38, 1, !dbg !1548
    #dbg_value(i64 %98, !1461, !DIExpression(), !1464)
  %99 = icmp eq i64 %98, %36, !dbg !1495
  br i1 %99, label %100, label %37, !dbg !1549, !llvm.loop !1550

100:                                              ; preds = %97, %23, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #12, !dbg !1553
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !1553
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !1553
  ret void, !dbg !1554
}

; Function Attrs: noimplicitfloat
declare !dbg !1555 dso_local i32 @Vu0Cur_ProjectPointsStq(ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: inlinehint mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @EftMesh_IsOffScreen(ptr dead_on_return noundef readonly captures(none) %0) local_unnamed_addr #6 !dbg !871 {
    #dbg_value(ptr %0, !870, !DIExpression(DW_OP_deref), !1559)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1560
  %3 = load i32, ptr %2, align 8, !dbg !1560
  %4 = icmp slt i32 %3, 1, !dbg !1561
  br i1 %4, label %16, label %5, !dbg !1562

5:                                                ; preds = %1
  %6 = load i32, ptr %0, align 16, !dbg !1563
  %7 = add i32 %6, -65520, !dbg !1565
  %8 = icmp ult i32 %7, -65519, !dbg !1565
  br i1 %8, label %16, label %9, !dbg !1565

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1566
  %11 = load i32, ptr %10, align 4, !dbg !1566
  %12 = icmp sgt i32 %11, 65519, !dbg !1568
  br i1 %12, label %16, label %13, !dbg !1569

13:                                               ; preds = %9
  %14 = icmp slt i32 %11, 1, !dbg !1570
  %15 = zext i1 %14 to i32, !dbg !1559
  br label %16, !dbg !1559

16:                                               ; preds = %13, %9, %5, %1
  %17 = phi i32 [ 1, %9 ], [ 1, %1 ], [ 1, %5 ], [ %15, %13 ], !dbg !1559
  ret i32 %17, !dbg !1572
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftMesh_QueueTri(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4, ptr noundef readonly captures(none) %5, ptr noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, ptr noundef readonly captures(none) %8, i32 noundef %9, i32 %10, i32 noundef %11, i32 noundef %12, i32 noundef %13, i64 noundef %14) local_unnamed_addr #7 !dbg !1573 {
    #dbg_value(ptr %0, !1578, !DIExpression(), !1615)
    #dbg_value(ptr %1, !1579, !DIExpression(), !1615)
    #dbg_value(ptr %2, !1580, !DIExpression(), !1615)
    #dbg_value(ptr %3, !1581, !DIExpression(), !1615)
    #dbg_value(ptr %4, !1582, !DIExpression(), !1615)
    #dbg_value(ptr %5, !1583, !DIExpression(), !1615)
    #dbg_value(ptr %6, !1584, !DIExpression(), !1615)
    #dbg_value(ptr %7, !1585, !DIExpression(), !1615)
    #dbg_value(ptr %8, !1586, !DIExpression(), !1615)
    #dbg_value(i32 %9, !1587, !DIExpression(), !1615)
    #dbg_value(i32 poison, !1588, !DIExpression(), !1615)
    #dbg_value(i32 %11, !1589, !DIExpression(), !1615)
    #dbg_value(i32 %12, !1590, !DIExpression(), !1615)
    #dbg_value(i32 %13, !1591, !DIExpression(), !1615)
    #dbg_value(i64 %14, !1592, !DIExpression(), !1615)
    #dbg_value(i64 1, !1593, !DIExpression(), !1615)
  %16 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !1616
  %17 = load float, ptr %16, align 4, !dbg !1616
  %18 = fcmp olt float %17, 0x3FB9999980000000, !dbg !1618
  br i1 %18, label %19, label %27, !dbg !1619

19:                                               ; preds = %15
  %20 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !1620
  %21 = load float, ptr %20, align 4, !dbg !1620
  %22 = fcmp olt float %21, 0x3FB9999980000000, !dbg !1621
  br i1 %22, label %23, label %27, !dbg !1622

23:                                               ; preds = %19
  %24 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !1623
  %25 = load float, ptr %24, align 4, !dbg !1623
  %26 = fcmp olt float %25, 0x3FB9999980000000, !dbg !1624
  br i1 %26, label %366, label %27, !dbg !1625

27:                                               ; preds = %23, %19, %15
  %28 = icmp slt i32 %12, 0, !dbg !1626
  %29 = select i1 %28, i64 0, i64 64, !dbg !1628
  %30 = tail call i32 @llvm.smax.i32(i32 %12, i32 0), !dbg !1628
    #dbg_value(i32 %30, !1590, !DIExpression(), !1615)
    #dbg_value(i64 %29, !1593, !DIExpression(), !1615)
  %31 = icmp eq i32 %9, 0, !dbg !1629
  br i1 %31, label %63, label %32, !dbg !1630

32:                                               ; preds = %27
    #dbg_value(i32 %30, !1597, !DIExpression(), !1631)
  %33 = icmp sgt i32 %12, 1, !dbg !1632
  %34 = add nsw i32 %30, -2
  %35 = select i1 %33, i32 %34, i32 %30, !dbg !1634
    #dbg_value(i32 %35, !1597, !DIExpression(), !1631)
  %36 = icmp slt i32 %13, 0, !dbg !1635
  br i1 %36, label %37, label %39, !dbg !1637

37:                                               ; preds = %32
  %38 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1638
    #dbg_value(ptr addrspace(271) %48, !1598, !DIExpression(), !1631)
  br label %46, !dbg !1640

39:                                               ; preds = %32
  %40 = icmp samesign ugt i32 %13, 4095, !dbg !1641
  %41 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1643
    #dbg_value(ptr addrspace(271) %48, !1598, !DIExpression(), !1631)
    #dbg_value(ptr addrspace(271) %48, !1598, !DIExpression(), !1631)
  br i1 %40, label %42, label %44, !dbg !1644

42:                                               ; preds = %39
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 65520, !dbg !1645
  br label %46, !dbg !1647

44:                                               ; preds = %39
  %45 = getelementptr inbounds nuw %struct.EftAdOtSlot, ptr addrspace(271) %41, i32 %13, !dbg !1648
  br label %46

46:                                               ; preds = %42, %44, %37
  %47 = phi ptr addrspace(271) [ %43, %42 ], [ %45, %44 ], [ %38, %37 ]
  %48 = getelementptr inbounds %struct.EftAdOtEntry, ptr addrspace(271) %47, i32 %35, !dbg !1650
    #dbg_value(ptr addrspace(271) %48, !1598, !DIExpression(), !1631)
  %49 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !1651
    #dbg_value(ptr addrspace(271) %49, !1594, !DIExpression(), !1631)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 64, !dbg !1652
  store ptr addrspace(271) %50, ptr @gOtCur, align 4, !dbg !1653
  store i32 536870915, ptr addrspace(271) %49, align 8, !dbg !1654
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 8, !dbg !1655
  store i32 268435456, ptr addrspace(271) %51, align 8, !dbg !1656
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 12, !dbg !1657
  store i32 1342177283, ptr addrspace(271) %52, align 4, !dbg !1658
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 16, !dbg !1659
  store i64 1152921504606879746, ptr addrspace(271) %53, align 8, !dbg !1660
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 24, !dbg !1661
  store i64 14, ptr addrspace(271) %54, align 8, !dbg !1662
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 40, !dbg !1663
  store i64 8, ptr addrspace(271) %55, align 8, !dbg !1664
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 56, !dbg !1665
  store i64 9, ptr addrspace(271) %56, align 8, !dbg !1666
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 4, !dbg !1667
  store ptr addrspace(271) null, ptr addrspace(271) %57, align 4, !dbg !1668
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 32, !dbg !1669
  store i64 0, ptr addrspace(271) %58, align 8, !dbg !1670
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 48, !dbg !1671
  store i64 0, ptr addrspace(271) %59, align 8, !dbg !1672
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 4, !dbg !1673
  %61 = load ptr addrspace(271), ptr addrspace(271) %60, align 4, !dbg !1673
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 4, !dbg !1674
  store ptr addrspace(271) %49, ptr addrspace(271) %62, align 4, !dbg !1675
  store ptr addrspace(271) %49, ptr addrspace(271) %60, align 4, !dbg !1676
  br label %63, !dbg !1677

63:                                               ; preds = %46, %27
  %64 = icmp eq i32 %11, 0, !dbg !1678
  %65 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !1679
  br i1 %64, label %226, label %66, !dbg !1680

66:                                               ; preds = %63
    #dbg_value(ptr addrspace(271) %65, !1605, !DIExpression(), !1681)
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 128, !dbg !1682
  store ptr addrspace(271) %67, ptr @gOtCur, align 4, !dbg !1683
  %68 = icmp sgt i32 %12, 1, !dbg !1684
    #dbg_value(i1 %68, !1608, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1681)
  %69 = select i1 %68, i64 539, i64 27, !dbg !1685
  %70 = or disjoint i64 %69, %29, !dbg !1686
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 32, !dbg !1687
  store i64 %70, ptr addrspace(271) %71, align 8, !dbg !1688
  store i32 536870919, ptr addrspace(271) %65, align 8, !dbg !1689
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 8, !dbg !1690
  store i32 268435456, ptr addrspace(271) %72, align 8, !dbg !1691
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 12, !dbg !1692
  store i32 1342177287, ptr addrspace(271) %73, align 4, !dbg !1693
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 16, !dbg !1694
  store i64 -4323455642275643391, ptr addrspace(271) %74, align 8, !dbg !1695
  %75 = select i1 %68, i64 268423679713648, i64 268423679713632, !dbg !1696
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 24, !dbg !1697
  store i64 %75, ptr addrspace(271) %76, align 8, !dbg !1698
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 4, !dbg !1699
  store ptr addrspace(271) null, ptr addrspace(271) %77, align 4, !dbg !1700
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 120, !dbg !1701
  store i64 0, ptr addrspace(271) %78, align 8, !dbg !1702
  %79 = load float, ptr %3, align 16, !dbg !1703
  %80 = fptoui float %79 to i8, !dbg !1704
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 48, !dbg !1705
  store i8 %80, ptr addrspace(271) %81, align 8, !dbg !1706
  %82 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1707
  %83 = load float, ptr %82, align 4, !dbg !1708
  %84 = fptoui float %83 to i8, !dbg !1709
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 49, !dbg !1710
  store i8 %84, ptr addrspace(271) %85, align 1, !dbg !1711
  %86 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1712
  %87 = load float, ptr %86, align 8, !dbg !1713
  %88 = fptoui float %87 to i8, !dbg !1714
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 50, !dbg !1715
  store i8 %88, ptr addrspace(271) %89, align 2, !dbg !1716
  %90 = load float, ptr %16, align 4, !dbg !1717
  %91 = fptoui float %90 to i8, !dbg !1718
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 51, !dbg !1719
  store i8 %91, ptr addrspace(271) %92, align 1, !dbg !1720
  %93 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !1721
  %94 = load float, ptr %93, align 8, !dbg !1722
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 52, !dbg !1723
  store float %94, ptr addrspace(271) %95, align 4, !dbg !1724
  %96 = load float, ptr %4, align 16, !dbg !1725
  %97 = fptoui float %96 to i8, !dbg !1726
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 72, !dbg !1727
  store i8 %97, ptr addrspace(271) %98, align 8, !dbg !1728
  %99 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1729
  %100 = load float, ptr %99, align 4, !dbg !1730
  %101 = fptoui float %100 to i8, !dbg !1731
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 73, !dbg !1732
  store i8 %101, ptr addrspace(271) %102, align 1, !dbg !1733
  %103 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1734
  %104 = load float, ptr %103, align 8, !dbg !1735
  %105 = fptoui float %104 to i8, !dbg !1736
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 74, !dbg !1737
  store i8 %105, ptr addrspace(271) %106, align 2, !dbg !1738
  %107 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !1739
  %108 = load float, ptr %107, align 4, !dbg !1740
  %109 = fptoui float %108 to i8, !dbg !1741
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 75, !dbg !1742
  store i8 %109, ptr addrspace(271) %110, align 1, !dbg !1743
  %111 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !1744
  %112 = load float, ptr %111, align 8, !dbg !1745
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 76, !dbg !1746
  store float %112, ptr addrspace(271) %113, align 4, !dbg !1747
  %114 = load float, ptr %5, align 16, !dbg !1748
  %115 = fptoui float %114 to i8, !dbg !1749
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 96, !dbg !1750
  store i8 %115, ptr addrspace(271) %116, align 8, !dbg !1751
  %117 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1752
  %118 = load float, ptr %117, align 4, !dbg !1753
  %119 = fptoui float %118 to i8, !dbg !1754
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 97, !dbg !1755
  store i8 %119, ptr addrspace(271) %120, align 1, !dbg !1756
  %121 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !1757
  %122 = load float, ptr %121, align 8, !dbg !1758
  %123 = fptoui float %122 to i8, !dbg !1759
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 98, !dbg !1760
  store i8 %123, ptr addrspace(271) %124, align 2, !dbg !1761
  %125 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !1762
  %126 = load float, ptr %125, align 4, !dbg !1763
  %127 = fptoui float %126 to i8, !dbg !1764
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 99, !dbg !1765
  store i8 %127, ptr addrspace(271) %128, align 1, !dbg !1766
  %129 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !1767
  %130 = load float, ptr %129, align 8, !dbg !1768
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 100, !dbg !1769
  store float %130, ptr addrspace(271) %131, align 4, !dbg !1770
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 40, !dbg !1771
  store i64 %14, ptr addrspace(271) %132, align 8, !dbg !1772
  %133 = load float, ptr %6, align 16, !dbg !1773
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 56, !dbg !1774
  store float %133, ptr addrspace(271) %134, align 8, !dbg !1775
  %135 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !1776
  %136 = load float, ptr %135, align 4, !dbg !1777
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 60, !dbg !1778
  store float %136, ptr addrspace(271) %137, align 4, !dbg !1779
  %138 = load float, ptr %7, align 16, !dbg !1780
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 80, !dbg !1781
  store float %138, ptr addrspace(271) %139, align 8, !dbg !1782
  %140 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !1783
  %141 = load float, ptr %140, align 4, !dbg !1784
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 84, !dbg !1785
  store float %141, ptr addrspace(271) %142, align 4, !dbg !1786
  %143 = load float, ptr %8, align 16, !dbg !1787
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 104, !dbg !1788
  store float %143, ptr addrspace(271) %144, align 8, !dbg !1789
  %145 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !1790
  %146 = load float, ptr %145, align 4, !dbg !1791
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 108, !dbg !1792
  store float %146, ptr addrspace(271) %147, align 4, !dbg !1793
  %148 = load i32, ptr %0, align 16, !dbg !1794
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 64, !dbg !1795
  %150 = load i64, ptr addrspace(271) %149, align 8, !dbg !1796
  %151 = and i32 %148, 65535, !dbg !1796
  %152 = zext nneg i32 %151 to i64, !dbg !1796
  %153 = and i64 %150, -65536, !dbg !1796
  %154 = or disjoint i64 %153, %152, !dbg !1797
  store i64 %154, ptr addrspace(271) %149, align 8, !dbg !1798
  %155 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1799
  %156 = load i32, ptr %155, align 4, !dbg !1799
  %157 = shl i32 %156, 16, !dbg !1800
  %158 = zext i32 %157 to i64, !dbg !1800
  %159 = and i64 %154, -4294901761, !dbg !1800
  %160 = or disjoint i64 %159, %158, !dbg !1801
  store i64 %160, ptr addrspace(271) %149, align 8, !dbg !1802
  %161 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1803
  %162 = load i32, ptr %161, align 8, !dbg !1803
  %163 = and i32 %162, 16777215, !dbg !1804
  %164 = zext nneg i32 %163 to i64, !dbg !1804
  %165 = shl nuw nsw i64 %164, 32, !dbg !1804
  %166 = and i64 %160, 4294967295, !dbg !1804
  %167 = or disjoint i64 %165, %166, !dbg !1805
  %168 = or disjoint i64 %167, -72057594037927936, !dbg !1806
  store i64 %168, ptr addrspace(271) %149, align 8, !dbg !1807
  %169 = load i32, ptr %1, align 16, !dbg !1808
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 88, !dbg !1809
  %171 = load i64, ptr addrspace(271) %170, align 8, !dbg !1810
  %172 = and i32 %169, 65535, !dbg !1810
  %173 = zext nneg i32 %172 to i64, !dbg !1810
  %174 = and i64 %171, -65536, !dbg !1810
  %175 = or disjoint i64 %174, %173, !dbg !1811
  store i64 %175, ptr addrspace(271) %170, align 8, !dbg !1812
  %176 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1813
  %177 = load i32, ptr %176, align 4, !dbg !1813
  %178 = shl i32 %177, 16, !dbg !1814
  %179 = zext i32 %178 to i64, !dbg !1814
  %180 = and i64 %175, -4294901761, !dbg !1814
  %181 = or disjoint i64 %180, %179, !dbg !1815
  store i64 %181, ptr addrspace(271) %170, align 8, !dbg !1816
  %182 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1817
  %183 = load i32, ptr %182, align 8, !dbg !1817
  %184 = and i32 %183, 16777215, !dbg !1818
  %185 = zext nneg i32 %184 to i64, !dbg !1818
  %186 = shl nuw nsw i64 %185, 32, !dbg !1818
  %187 = and i64 %181, 4294967295, !dbg !1818
  %188 = or disjoint i64 %186, %187, !dbg !1819
  %189 = or disjoint i64 %188, -72057594037927936, !dbg !1820
  store i64 %189, ptr addrspace(271) %170, align 8, !dbg !1821
  %190 = load i32, ptr %2, align 16, !dbg !1822
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 112, !dbg !1823
  %192 = load i64, ptr addrspace(271) %191, align 8, !dbg !1824
  %193 = and i32 %190, 65535, !dbg !1824
  %194 = zext nneg i32 %193 to i64, !dbg !1824
  %195 = and i64 %192, -65536, !dbg !1824
  %196 = or disjoint i64 %195, %194, !dbg !1825
  store i64 %196, ptr addrspace(271) %191, align 8, !dbg !1826
  %197 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1827
  %198 = load i32, ptr %197, align 4, !dbg !1827
  %199 = shl i32 %198, 16, !dbg !1828
  %200 = zext i32 %199 to i64, !dbg !1828
  %201 = and i64 %196, -4294901761, !dbg !1828
  %202 = or disjoint i64 %201, %200, !dbg !1829
  store i64 %202, ptr addrspace(271) %191, align 8, !dbg !1830
  %203 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1831
  %204 = load i32, ptr %203, align 8, !dbg !1831
  %205 = and i32 %204, 16777215, !dbg !1832
  %206 = zext nneg i32 %205 to i64, !dbg !1832
  %207 = shl nuw nsw i64 %206, 32, !dbg !1832
  %208 = and i64 %202, 4294967295, !dbg !1832
  %209 = or disjoint i64 %207, %208, !dbg !1833
  %210 = or disjoint i64 %209, -72057594037927936, !dbg !1834
  store i64 %210, ptr addrspace(271) %191, align 8, !dbg !1835
    #dbg_value(i32 %30, !1609, !DIExpression(), !1681)
  %211 = add nsw i32 %30, -2
  %212 = select i1 %68, i32 %211, i32 %30, !dbg !1836
    #dbg_value(i32 %212, !1609, !DIExpression(), !1681)
  %213 = icmp slt i32 %13, 0, !dbg !1838
  br i1 %213, label %214, label %216, !dbg !1840

214:                                              ; preds = %66
  %215 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1841
    #dbg_value(ptr addrspace(271) %225, !1610, !DIExpression(), !1681)
  br label %223, !dbg !1843

216:                                              ; preds = %66
  %217 = icmp samesign ugt i32 %13, 4095, !dbg !1844
  %218 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1846
    #dbg_value(ptr addrspace(271) %225, !1610, !DIExpression(), !1681)
    #dbg_value(ptr addrspace(271) %225, !1610, !DIExpression(), !1681)
  br i1 %217, label %219, label %221, !dbg !1847

219:                                              ; preds = %216
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 65520, !dbg !1848
  br label %223, !dbg !1850

221:                                              ; preds = %216
  %222 = getelementptr inbounds nuw %struct.EftAdOtSlot, ptr addrspace(271) %218, i32 %13, !dbg !1851
  br label %223

223:                                              ; preds = %219, %221, %214
  %224 = phi ptr addrspace(271) [ %220, %219 ], [ %222, %221 ], [ %215, %214 ]
  %225 = getelementptr inbounds %struct.EftAdOtEntry, ptr addrspace(271) %224, i32 %212, !dbg !1853
    #dbg_value(ptr addrspace(271) %225, !1610, !DIExpression(), !1681)
  br label %361, !dbg !1854

226:                                              ; preds = %63
    #dbg_value(ptr addrspace(271) %65, !1611, !DIExpression(), !1855)
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 96, !dbg !1856
  store ptr addrspace(271) %227, ptr @gOtCur, align 4, !dbg !1857
  %228 = or disjoint i64 %29, 11, !dbg !1858
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 32, !dbg !1859
  store i64 %228, ptr addrspace(271) %229, align 8, !dbg !1860
  store i32 536870917, ptr addrspace(271) %65, align 8, !dbg !1861
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 8, !dbg !1862
  store i32 268435456, ptr addrspace(271) %230, align 8, !dbg !1863
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 12, !dbg !1864
  store i32 1342177285, ptr addrspace(271) %231, align 4, !dbg !1865
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 16, !dbg !1866
  store i64 -8935141660703031295, ptr addrspace(271) %232, align 8, !dbg !1867
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 24, !dbg !1868
  store i64 4094956560, ptr addrspace(271) %233, align 8, !dbg !1869
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 4, !dbg !1870
  store ptr addrspace(271) null, ptr addrspace(271) %234, align 4, !dbg !1871
  %235 = load float, ptr %3, align 16, !dbg !1872
  %236 = fptoui float %235 to i8, !dbg !1873
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 40, !dbg !1874
  store i8 %236, ptr addrspace(271) %237, align 8, !dbg !1875
  %238 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1876
  %239 = load float, ptr %238, align 4, !dbg !1877
  %240 = fptoui float %239 to i8, !dbg !1878
  %241 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 41, !dbg !1879
  store i8 %240, ptr addrspace(271) %241, align 1, !dbg !1880
  %242 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1881
  %243 = load float, ptr %242, align 8, !dbg !1882
  %244 = fptoui float %243 to i8, !dbg !1883
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 42, !dbg !1884
  store i8 %244, ptr addrspace(271) %245, align 2, !dbg !1885
  %246 = load float, ptr %16, align 4, !dbg !1886
  %247 = fptoui float %246 to i8, !dbg !1887
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 43, !dbg !1888
  store i8 %247, ptr addrspace(271) %248, align 1, !dbg !1889
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 44, !dbg !1890
  store float 1.000000e+00, ptr addrspace(271) %249, align 4, !dbg !1891
  %250 = load float, ptr %4, align 16, !dbg !1892
  %251 = fptoui float %250 to i8, !dbg !1893
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 56, !dbg !1894
  store i8 %251, ptr addrspace(271) %252, align 8, !dbg !1895
  %253 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1896
  %254 = load float, ptr %253, align 4, !dbg !1897
  %255 = fptoui float %254 to i8, !dbg !1898
  %256 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 57, !dbg !1899
  store i8 %255, ptr addrspace(271) %256, align 1, !dbg !1900
  %257 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1901
  %258 = load float, ptr %257, align 8, !dbg !1902
  %259 = fptoui float %258 to i8, !dbg !1903
  %260 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 58, !dbg !1904
  store i8 %259, ptr addrspace(271) %260, align 2, !dbg !1905
  %261 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !1906
  %262 = load float, ptr %261, align 4, !dbg !1907
  %263 = fptoui float %262 to i8, !dbg !1908
  %264 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 59, !dbg !1909
  store i8 %263, ptr addrspace(271) %264, align 1, !dbg !1910
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 60, !dbg !1911
  store float 1.000000e+00, ptr addrspace(271) %265, align 4, !dbg !1912
  %266 = load float, ptr %5, align 16, !dbg !1913
  %267 = fptoui float %266 to i8, !dbg !1914
  %268 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 72, !dbg !1915
  store i8 %267, ptr addrspace(271) %268, align 8, !dbg !1916
  %269 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1917
  %270 = load float, ptr %269, align 4, !dbg !1918
  %271 = fptoui float %270 to i8, !dbg !1919
  %272 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 73, !dbg !1920
  store i8 %271, ptr addrspace(271) %272, align 1, !dbg !1921
  %273 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !1922
  %274 = load float, ptr %273, align 8, !dbg !1923
  %275 = fptoui float %274 to i8, !dbg !1924
  %276 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 74, !dbg !1925
  store i8 %275, ptr addrspace(271) %276, align 2, !dbg !1926
  %277 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !1927
  %278 = load float, ptr %277, align 4, !dbg !1928
  %279 = fptoui float %278 to i8, !dbg !1929
  %280 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 75, !dbg !1930
  store i8 %279, ptr addrspace(271) %280, align 1, !dbg !1931
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 76, !dbg !1932
  store float 1.000000e+00, ptr addrspace(271) %281, align 4, !dbg !1933
  %282 = load i32, ptr %0, align 16, !dbg !1934
  %283 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 48, !dbg !1935
  %284 = load i64, ptr addrspace(271) %283, align 8, !dbg !1936
  %285 = and i32 %282, 65535, !dbg !1936
  %286 = zext nneg i32 %285 to i64, !dbg !1936
  %287 = and i64 %284, -65536, !dbg !1936
  %288 = or disjoint i64 %287, %286, !dbg !1937
  store i64 %288, ptr addrspace(271) %283, align 8, !dbg !1938
  %289 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1939
  %290 = load i32, ptr %289, align 4, !dbg !1939
  %291 = shl i32 %290, 16, !dbg !1940
  %292 = zext i32 %291 to i64, !dbg !1940
  %293 = and i64 %288, -4294901761, !dbg !1940
  %294 = or disjoint i64 %293, %292, !dbg !1941
  store i64 %294, ptr addrspace(271) %283, align 8, !dbg !1942
  %295 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1943
  %296 = load i32, ptr %295, align 8, !dbg !1943
  %297 = and i32 %296, 16777215, !dbg !1944
  %298 = zext nneg i32 %297 to i64, !dbg !1944
  %299 = shl nuw nsw i64 %298, 32, !dbg !1944
  %300 = and i64 %294, 4294967295, !dbg !1944
  %301 = or disjoint i64 %299, %300, !dbg !1945
  %302 = or disjoint i64 %301, -72057594037927936, !dbg !1946
  store i64 %302, ptr addrspace(271) %283, align 8, !dbg !1947
  %303 = load i32, ptr %1, align 16, !dbg !1948
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 64, !dbg !1949
  %305 = load i64, ptr addrspace(271) %304, align 8, !dbg !1950
  %306 = and i32 %303, 65535, !dbg !1950
  %307 = zext nneg i32 %306 to i64, !dbg !1950
  %308 = and i64 %305, -65536, !dbg !1950
  %309 = or disjoint i64 %308, %307, !dbg !1951
  store i64 %309, ptr addrspace(271) %304, align 8, !dbg !1952
  %310 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1953
  %311 = load i32, ptr %310, align 4, !dbg !1953
  %312 = shl i32 %311, 16, !dbg !1954
  %313 = zext i32 %312 to i64, !dbg !1954
  %314 = and i64 %309, -4294901761, !dbg !1954
  %315 = or disjoint i64 %314, %313, !dbg !1955
  store i64 %315, ptr addrspace(271) %304, align 8, !dbg !1956
  %316 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1957
  %317 = load i32, ptr %316, align 8, !dbg !1957
  %318 = and i32 %317, 16777215, !dbg !1958
  %319 = zext nneg i32 %318 to i64, !dbg !1958
  %320 = shl nuw nsw i64 %319, 32, !dbg !1958
  %321 = and i64 %315, 4294967295, !dbg !1958
  %322 = or disjoint i64 %320, %321, !dbg !1959
  %323 = or disjoint i64 %322, -72057594037927936, !dbg !1960
  store i64 %323, ptr addrspace(271) %304, align 8, !dbg !1961
  %324 = load i32, ptr %2, align 16, !dbg !1962
  %325 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 80, !dbg !1963
  %326 = load i64, ptr addrspace(271) %325, align 8, !dbg !1964
  %327 = and i32 %324, 65535, !dbg !1964
  %328 = zext nneg i32 %327 to i64, !dbg !1964
  %329 = and i64 %326, -65536, !dbg !1964
  %330 = or disjoint i64 %329, %328, !dbg !1965
  store i64 %330, ptr addrspace(271) %325, align 8, !dbg !1966
  %331 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1967
  %332 = load i32, ptr %331, align 4, !dbg !1967
  %333 = shl i32 %332, 16, !dbg !1968
  %334 = zext i32 %333 to i64, !dbg !1968
  %335 = and i64 %330, -4294901761, !dbg !1968
  %336 = or disjoint i64 %335, %334, !dbg !1969
  store i64 %336, ptr addrspace(271) %325, align 8, !dbg !1970
  %337 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1971
  %338 = load i32, ptr %337, align 8, !dbg !1971
  %339 = and i32 %338, 16777215, !dbg !1972
  %340 = zext nneg i32 %339 to i64, !dbg !1972
  %341 = shl nuw nsw i64 %340, 32, !dbg !1972
  %342 = and i64 %336, 4294967295, !dbg !1972
  %343 = or disjoint i64 %341, %342, !dbg !1973
  %344 = or disjoint i64 %343, -72057594037927936, !dbg !1974
  store i64 %344, ptr addrspace(271) %325, align 8, !dbg !1975
    #dbg_value(i32 %30, !1613, !DIExpression(), !1855)
  %345 = icmp sgt i32 %12, 1, !dbg !1976
  %346 = add nsw i32 %30, -2
  %347 = select i1 %345, i32 %346, i32 %30, !dbg !1978
    #dbg_value(i32 %347, !1613, !DIExpression(), !1855)
  %348 = icmp slt i32 %13, 0, !dbg !1979
  br i1 %348, label %349, label %351, !dbg !1981

349:                                              ; preds = %226
  %350 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1982
    #dbg_value(ptr addrspace(271) %360, !1614, !DIExpression(), !1855)
  br label %358, !dbg !1984

351:                                              ; preds = %226
  %352 = icmp samesign ugt i32 %13, 4095, !dbg !1985
  %353 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1987
    #dbg_value(ptr addrspace(271) %360, !1614, !DIExpression(), !1855)
    #dbg_value(ptr addrspace(271) %360, !1614, !DIExpression(), !1855)
  br i1 %352, label %354, label %356, !dbg !1988

354:                                              ; preds = %351
  %355 = getelementptr inbounds nuw i8, ptr addrspace(271) %353, i32 65520, !dbg !1989
  br label %358, !dbg !1991

356:                                              ; preds = %351
  %357 = getelementptr inbounds nuw %struct.EftAdOtSlot, ptr addrspace(271) %353, i32 %13, !dbg !1992
  br label %358

358:                                              ; preds = %354, %356, %349
  %359 = phi ptr addrspace(271) [ %355, %354 ], [ %357, %356 ], [ %350, %349 ]
  %360 = getelementptr inbounds %struct.EftAdOtEntry, ptr addrspace(271) %359, i32 %347, !dbg !1994
    #dbg_value(ptr addrspace(271) %360, !1614, !DIExpression(), !1855)
  br label %361

361:                                              ; preds = %358, %223
  %362 = phi ptr addrspace(271) [ %225, %223 ], [ %360, %358 ]
  %363 = getelementptr inbounds nuw i8, ptr addrspace(271) %362, i32 4, !dbg !1679
  %364 = load ptr addrspace(271), ptr addrspace(271) %363, align 4, !dbg !1679
  %365 = getelementptr inbounds nuw i8, ptr addrspace(271) %364, i32 4, !dbg !1679
  store ptr addrspace(271) %65, ptr addrspace(271) %365, align 4, !dbg !1679
  store ptr addrspace(271) %65, ptr addrspace(271) %363, align 4, !dbg !1679
  br label %366, !dbg !1995

366:                                              ; preds = %361, %23
  ret void, !dbg !1995
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftMesh_SendTri(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4, ptr noundef readonly captures(none) %5, ptr noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, ptr noundef readonly captures(none) %8, i64 noundef %9, i32 noundef %10) local_unnamed_addr #0 !dbg !1996 {
  %12 = alloca %struct.EftMeshTexTriPkt, align 8, !DIAssignID !2014
    #dbg_assign(i1 poison, !2011, !DIExpression(), !2014, ptr %12, !DIExpression(), !2015)
    #dbg_value(ptr %0, !2000, !DIExpression(), !2015)
    #dbg_value(ptr %1, !2001, !DIExpression(), !2015)
    #dbg_value(ptr %2, !2002, !DIExpression(), !2015)
    #dbg_value(ptr %3, !2003, !DIExpression(), !2015)
    #dbg_value(ptr %4, !2004, !DIExpression(), !2015)
    #dbg_value(ptr %5, !2005, !DIExpression(), !2015)
    #dbg_value(ptr %6, !2006, !DIExpression(), !2015)
    #dbg_value(ptr %7, !2007, !DIExpression(), !2015)
    #dbg_value(ptr %8, !2008, !DIExpression(), !2015)
    #dbg_value(i64 %9, !2009, !DIExpression(), !2015)
    #dbg_value(i32 %10, !2010, !DIExpression(), !2015)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #12, !dbg !2016
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !2017
  %14 = load float, ptr %13, align 4, !dbg !2017
  %15 = fcmp olt float %14, 0x3FB9999980000000, !dbg !2019
  br i1 %15, label %16, label %24, !dbg !2020

16:                                               ; preds = %11
  %17 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !2021
  %18 = load float, ptr %17, align 4, !dbg !2021
  %19 = fcmp olt float %18, 0x3FB9999980000000, !dbg !2022
  br i1 %19, label %20, label %24, !dbg !2023

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !2024
  %22 = load float, ptr %21, align 4, !dbg !2024
  %23 = fcmp olt float %22, 0x3FB9999980000000, !dbg !2025
  br i1 %23, label %158, label %24, !dbg !2026

24:                                               ; preds = %20, %16, %11
  %25 = tail call ptr @Dma_BeginDirect() #10, !dbg !2027
  %26 = addrspacecast ptr %25 to ptr addrspace(271), !dbg !2028
    #dbg_value(ptr addrspace(271) %26, !2012, !DIExpression(), !2015)
  %27 = zext i32 %10 to i64, !dbg !2029
    #dbg_value(i32 %10, !2013, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !2015)
  %28 = shl i64 %27, 56, !dbg !2030
  %29 = ashr exact i64 %28, 50, !dbg !2031
  %30 = or disjoint i64 %29, 27, !dbg !2032
  %31 = getelementptr inbounds nuw i8, ptr %12, i64 32, !dbg !2033
  store i64 %30, ptr %31, align 8, !dbg !2034, !DIAssignID !2035
    #dbg_assign(i64 %30, !2011, !DIExpression(DW_OP_LLVM_fragment, 256, 64), !2035, ptr %31, !DIExpression(), !2015)
  store i32 536870919, ptr %12, align 8, !dbg !2036, !DIAssignID !2037
    #dbg_assign(i32 536870919, !2011, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2037, ptr %12, !DIExpression(), !2015)
  %32 = getelementptr inbounds nuw i8, ptr %12, i64 8, !dbg !2038
  store i32 268435456, ptr %32, align 8, !dbg !2039, !DIAssignID !2040
    #dbg_assign(i32 268435456, !2011, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2040, ptr %32, !DIExpression(), !2015)
  %33 = getelementptr inbounds nuw i8, ptr %12, i64 12, !dbg !2041
  store i32 1342177287, ptr %33, align 4, !dbg !2042, !DIAssignID !2043
    #dbg_assign(i32 1342177287, !2011, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2043, ptr %33, !DIExpression(), !2015)
  %34 = getelementptr inbounds nuw i8, ptr %12, i64 16, !dbg !2044
  store i64 -4323455642275643391, ptr %34, align 8, !dbg !2045, !DIAssignID !2046
    #dbg_assign(i64 -4323455642275643391, !2011, !DIExpression(DW_OP_LLVM_fragment, 128, 64), !2046, ptr %34, !DIExpression(), !2015)
  %35 = getelementptr inbounds nuw i8, ptr %12, i64 24, !dbg !2047
  store i64 268423679713632, ptr %35, align 8, !dbg !2048, !DIAssignID !2049
    #dbg_assign(i64 268423679713632, !2011, !DIExpression(DW_OP_LLVM_fragment, 192, 64), !2049, ptr %35, !DIExpression(), !2015)
  %36 = getelementptr inbounds nuw i8, ptr %12, i64 4, !dbg !2050
  store ptr addrspace(271) null, ptr %36, align 4, !dbg !2051, !DIAssignID !2052
    #dbg_assign(ptr addrspace(271) null, !2011, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2052, ptr %36, !DIExpression(), !2015)
  %37 = getelementptr inbounds nuw i8, ptr %12, i64 120, !dbg !2053
  store i64 0, ptr %37, align 8, !dbg !2054, !DIAssignID !2055
    #dbg_assign(i64 0, !2011, !DIExpression(DW_OP_LLVM_fragment, 960, 64), !2055, ptr %37, !DIExpression(), !2015)
  %38 = load float, ptr %3, align 16, !dbg !2056
  %39 = fptoui float %38 to i8, !dbg !2057
  %40 = getelementptr inbounds nuw i8, ptr %12, i64 48, !dbg !2058
  store i8 %39, ptr %40, align 8, !dbg !2059, !DIAssignID !2060
    #dbg_assign(i8 %39, !2011, !DIExpression(DW_OP_LLVM_fragment, 384, 8), !2060, ptr %40, !DIExpression(), !2015)
  %41 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2061
  %42 = load float, ptr %41, align 4, !dbg !2062
  %43 = fptoui float %42 to i8, !dbg !2063
  %44 = getelementptr inbounds nuw i8, ptr %12, i64 49, !dbg !2064
  store i8 %43, ptr %44, align 1, !dbg !2065, !DIAssignID !2066
    #dbg_assign(i8 %43, !2011, !DIExpression(DW_OP_LLVM_fragment, 392, 8), !2066, ptr %44, !DIExpression(), !2015)
  %45 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !2067
  %46 = load float, ptr %45, align 8, !dbg !2068
  %47 = fptoui float %46 to i8, !dbg !2069
  %48 = getelementptr inbounds nuw i8, ptr %12, i64 50, !dbg !2070
  store i8 %47, ptr %48, align 2, !dbg !2071, !DIAssignID !2072
    #dbg_assign(i8 %47, !2011, !DIExpression(DW_OP_LLVM_fragment, 400, 8), !2072, ptr %48, !DIExpression(), !2015)
  %49 = load float, ptr %13, align 4, !dbg !2073
  %50 = fptoui float %49 to i8, !dbg !2074
  %51 = getelementptr inbounds nuw i8, ptr %12, i64 51, !dbg !2075
  store i8 %50, ptr %51, align 1, !dbg !2076, !DIAssignID !2077
    #dbg_assign(i8 %50, !2011, !DIExpression(DW_OP_LLVM_fragment, 408, 8), !2077, ptr %51, !DIExpression(), !2015)
  %52 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !2078
  %53 = load float, ptr %52, align 8, !dbg !2079
  %54 = getelementptr inbounds nuw i8, ptr %12, i64 52, !dbg !2080
  store float %53, ptr %54, align 4, !dbg !2081, !DIAssignID !2082
    #dbg_assign(float %53, !2011, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2082, ptr %54, !DIExpression(), !2015)
  %55 = load float, ptr %4, align 16, !dbg !2083
  %56 = fptoui float %55 to i8, !dbg !2084
  %57 = getelementptr inbounds nuw i8, ptr %12, i64 72, !dbg !2085
  store i8 %56, ptr %57, align 8, !dbg !2086, !DIAssignID !2087
    #dbg_assign(i8 %56, !2011, !DIExpression(DW_OP_LLVM_fragment, 576, 8), !2087, ptr %57, !DIExpression(), !2015)
  %58 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !2088
  %59 = load float, ptr %58, align 4, !dbg !2089
  %60 = fptoui float %59 to i8, !dbg !2090
  %61 = getelementptr inbounds nuw i8, ptr %12, i64 73, !dbg !2091
  store i8 %60, ptr %61, align 1, !dbg !2092, !DIAssignID !2093
    #dbg_assign(i8 %60, !2011, !DIExpression(DW_OP_LLVM_fragment, 584, 8), !2093, ptr %61, !DIExpression(), !2015)
  %62 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !2094
  %63 = load float, ptr %62, align 8, !dbg !2095
  %64 = fptoui float %63 to i8, !dbg !2096
  %65 = getelementptr inbounds nuw i8, ptr %12, i64 74, !dbg !2097
  store i8 %64, ptr %65, align 2, !dbg !2098, !DIAssignID !2099
    #dbg_assign(i8 %64, !2011, !DIExpression(DW_OP_LLVM_fragment, 592, 8), !2099, ptr %65, !DIExpression(), !2015)
  %66 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !2100
  %67 = load float, ptr %66, align 4, !dbg !2101
  %68 = fptoui float %67 to i8, !dbg !2102
  %69 = getelementptr inbounds nuw i8, ptr %12, i64 75, !dbg !2103
  store i8 %68, ptr %69, align 1, !dbg !2104, !DIAssignID !2105
    #dbg_assign(i8 %68, !2011, !DIExpression(DW_OP_LLVM_fragment, 600, 8), !2105, ptr %69, !DIExpression(), !2015)
  %70 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !2106
  %71 = load float, ptr %70, align 8, !dbg !2107
  %72 = getelementptr inbounds nuw i8, ptr %12, i64 76, !dbg !2108
  store float %71, ptr %72, align 4, !dbg !2109, !DIAssignID !2110
    #dbg_assign(float %71, !2011, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !2110, ptr %72, !DIExpression(), !2015)
  %73 = load float, ptr %5, align 16, !dbg !2111
  %74 = fptoui float %73 to i8, !dbg !2112
  %75 = getelementptr inbounds nuw i8, ptr %12, i64 96, !dbg !2113
  store i8 %74, ptr %75, align 8, !dbg !2114, !DIAssignID !2115
    #dbg_assign(i8 %74, !2011, !DIExpression(DW_OP_LLVM_fragment, 768, 8), !2115, ptr %75, !DIExpression(), !2015)
  %76 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !2116
  %77 = load float, ptr %76, align 4, !dbg !2117
  %78 = fptoui float %77 to i8, !dbg !2118
  %79 = getelementptr inbounds nuw i8, ptr %12, i64 97, !dbg !2119
  store i8 %78, ptr %79, align 1, !dbg !2120, !DIAssignID !2121
    #dbg_assign(i8 %78, !2011, !DIExpression(DW_OP_LLVM_fragment, 776, 8), !2121, ptr %79, !DIExpression(), !2015)
  %80 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !2122
  %81 = load float, ptr %80, align 8, !dbg !2123
  %82 = fptoui float %81 to i8, !dbg !2124
  %83 = getelementptr inbounds nuw i8, ptr %12, i64 98, !dbg !2125
  store i8 %82, ptr %83, align 2, !dbg !2126, !DIAssignID !2127
    #dbg_assign(i8 %82, !2011, !DIExpression(DW_OP_LLVM_fragment, 784, 8), !2127, ptr %83, !DIExpression(), !2015)
  %84 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !2128
  %85 = load float, ptr %84, align 4, !dbg !2129
  %86 = fptoui float %85 to i8, !dbg !2130
  %87 = getelementptr inbounds nuw i8, ptr %12, i64 99, !dbg !2131
  store i8 %86, ptr %87, align 1, !dbg !2132, !DIAssignID !2133
    #dbg_assign(i8 %86, !2011, !DIExpression(DW_OP_LLVM_fragment, 792, 8), !2133, ptr %87, !DIExpression(), !2015)
  %88 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !2134
  %89 = load float, ptr %88, align 8, !dbg !2135
  %90 = getelementptr inbounds nuw i8, ptr %12, i64 100, !dbg !2136
  store float %89, ptr %90, align 4, !dbg !2137, !DIAssignID !2138
    #dbg_assign(float %89, !2011, !DIExpression(DW_OP_LLVM_fragment, 800, 32), !2138, ptr %90, !DIExpression(), !2015)
  %91 = getelementptr inbounds nuw i8, ptr %12, i64 40, !dbg !2139
  store i64 %9, ptr %91, align 8, !dbg !2140, !DIAssignID !2141
    #dbg_assign(i64 %9, !2011, !DIExpression(DW_OP_LLVM_fragment, 320, 64), !2141, ptr %91, !DIExpression(), !2015)
  %92 = load float, ptr %6, align 16, !dbg !2142
  %93 = getelementptr inbounds nuw i8, ptr %12, i64 56, !dbg !2143
  store float %92, ptr %93, align 8, !dbg !2144, !DIAssignID !2145
    #dbg_assign(float %92, !2011, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2145, ptr %93, !DIExpression(), !2015)
  %94 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !2146
  %95 = load float, ptr %94, align 4, !dbg !2147
  %96 = getelementptr inbounds nuw i8, ptr %12, i64 60, !dbg !2148
  store float %95, ptr %96, align 4, !dbg !2149, !DIAssignID !2150
    #dbg_assign(float %95, !2011, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2150, ptr %96, !DIExpression(), !2015)
  %97 = load float, ptr %7, align 16, !dbg !2151
  %98 = getelementptr inbounds nuw i8, ptr %12, i64 80, !dbg !2152
  store float %97, ptr %98, align 8, !dbg !2153, !DIAssignID !2154
    #dbg_assign(float %97, !2011, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !2154, ptr %98, !DIExpression(), !2015)
  %99 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !2155
  %100 = load float, ptr %99, align 4, !dbg !2156
  %101 = getelementptr inbounds nuw i8, ptr %12, i64 84, !dbg !2157
  store float %100, ptr %101, align 4, !dbg !2158, !DIAssignID !2159
    #dbg_assign(float %100, !2011, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !2159, ptr %101, !DIExpression(), !2015)
  %102 = load float, ptr %8, align 16, !dbg !2160
  %103 = getelementptr inbounds nuw i8, ptr %12, i64 104, !dbg !2161
  store float %102, ptr %103, align 8, !dbg !2162, !DIAssignID !2163
    #dbg_assign(float %102, !2011, !DIExpression(DW_OP_LLVM_fragment, 832, 32), !2163, ptr %103, !DIExpression(), !2015)
  %104 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !2164
  %105 = load float, ptr %104, align 4, !dbg !2165
  %106 = getelementptr inbounds nuw i8, ptr %12, i64 108, !dbg !2166
  store float %105, ptr %106, align 4, !dbg !2167, !DIAssignID !2168
    #dbg_assign(float %105, !2011, !DIExpression(DW_OP_LLVM_fragment, 864, 32), !2168, ptr %106, !DIExpression(), !2015)
  %107 = load i32, ptr %0, align 16, !dbg !2169
  %108 = getelementptr inbounds nuw i8, ptr %12, i64 64, !dbg !2170
    #dbg_assign(!DIArgList(i64 poison, i64 poison), !2011, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18446744069414584320, DW_OP_and, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 512, 64), !2171, ptr %108, !DIExpression(), !2015)
  %109 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2172
  %110 = load i32, ptr %109, align 4, !dbg !2172
  %111 = shl i32 %110, 16, !dbg !2173
  %112 = and i32 %107, 65535, !dbg !2173
  %113 = or disjoint i32 %112, %111, !dbg !2174
  %114 = zext i32 %113 to i64, !dbg !2174
    #dbg_assign(!DIArgList(i64 poison, i64 poison), !2011, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 512, 64), !2175, ptr %108, !DIExpression(), !2015)
  %115 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2176
  %116 = load i32, ptr %115, align 8, !dbg !2176
  %117 = and i32 %116, 16777215, !dbg !2177
  %118 = zext nneg i32 %117 to i64, !dbg !2177
  %119 = shl nuw nsw i64 %118, 32, !dbg !2177
  %120 = or disjoint i64 %119, %114, !dbg !2178
    #dbg_assign(!DIArgList(i64 %114, i64 %119), !2011, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 512, 64), !2179, ptr %108, !DIExpression(), !2015)
  %121 = or disjoint i64 %120, -72057594037927936, !dbg !2180
  store i64 %121, ptr %108, align 8, !dbg !2181, !DIAssignID !2182
    #dbg_assign(i64 %121, !2011, !DIExpression(DW_OP_LLVM_fragment, 512, 64), !2182, ptr %108, !DIExpression(), !2015)
  %122 = load i32, ptr %1, align 16, !dbg !2183
  %123 = getelementptr inbounds nuw i8, ptr %12, i64 88, !dbg !2184
    #dbg_assign(!DIArgList(i64 poison, i64 poison), !2011, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18446744069414584320, DW_OP_and, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 704, 64), !2185, ptr %123, !DIExpression(), !2015)
  %124 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !2186
  %125 = load i32, ptr %124, align 4, !dbg !2186
  %126 = shl i32 %125, 16, !dbg !2187
  %127 = and i32 %122, 65535, !dbg !2187
  %128 = or disjoint i32 %127, %126, !dbg !2188
  %129 = zext i32 %128 to i64, !dbg !2188
    #dbg_assign(!DIArgList(i64 poison, i64 poison), !2011, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 704, 64), !2189, ptr %123, !DIExpression(), !2015)
  %130 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !2190
  %131 = load i32, ptr %130, align 8, !dbg !2190
  %132 = and i32 %131, 16777215, !dbg !2191
  %133 = zext nneg i32 %132 to i64, !dbg !2191
  %134 = shl nuw nsw i64 %133, 32, !dbg !2191
  %135 = or disjoint i64 %134, %129, !dbg !2192
    #dbg_assign(!DIArgList(i64 %129, i64 %134), !2011, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 704, 64), !2193, ptr %123, !DIExpression(), !2015)
  %136 = or disjoint i64 %135, -72057594037927936, !dbg !2194
  store i64 %136, ptr %123, align 8, !dbg !2195, !DIAssignID !2196
    #dbg_assign(i64 %136, !2011, !DIExpression(DW_OP_LLVM_fragment, 704, 64), !2196, ptr %123, !DIExpression(), !2015)
  %137 = load i32, ptr %2, align 16, !dbg !2197
  %138 = getelementptr inbounds nuw i8, ptr %12, i64 112, !dbg !2198
    #dbg_assign(!DIArgList(i64 poison, i64 poison), !2011, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18446744069414584320, DW_OP_and, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 896, 64), !2199, ptr %138, !DIExpression(), !2015)
  %139 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2200
  %140 = load i32, ptr %139, align 4, !dbg !2200
  %141 = shl i32 %140, 16, !dbg !2201
  %142 = and i32 %137, 65535, !dbg !2201
  %143 = or disjoint i32 %142, %141, !dbg !2202
  %144 = zext i32 %143 to i64, !dbg !2202
    #dbg_assign(!DIArgList(i64 poison, i64 poison), !2011, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 896, 64), !2203, ptr %138, !DIExpression(), !2015)
  %145 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !2204
  %146 = load i32, ptr %145, align 8, !dbg !2204
  %147 = and i32 %146, 16777215, !dbg !2205
  %148 = zext nneg i32 %147 to i64, !dbg !2205
  %149 = shl nuw nsw i64 %148, 32, !dbg !2205
  %150 = or disjoint i64 %149, %144, !dbg !2206
    #dbg_assign(!DIArgList(i64 %144, i64 %149), !2011, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 896, 64), !2207, ptr %138, !DIExpression(), !2015)
  %151 = or disjoint i64 %150, -72057594037927936, !dbg !2208
  store i64 %151, ptr %138, align 8, !dbg !2209, !DIAssignID !2210
    #dbg_assign(i64 %151, !2011, !DIExpression(DW_OP_LLVM_fragment, 896, 64), !2210, ptr %138, !DIExpression(), !2015)
  %152 = call ptr @memcpy(ptr noundef %25, ptr noundef nonnull %34, i32 noundef 112) #10, !dbg !2211
  %153 = load i32, ptr %12, align 8, !dbg !2212
  %154 = shl i32 %153, 4, !dbg !2213
  %155 = and i32 %154, 1048560, !dbg !2213
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 %155, !dbg !2214
  %157 = addrspacecast ptr addrspace(271) %156 to ptr, !dbg !2215
  call void @Dma_EndDirect(ptr noundef %157) #10, !dbg !2216
  br label %158, !dbg !2217

158:                                              ; preds = %20, %24
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #12, !dbg !2217
  ret void, !dbg !2218
}

; Function Attrs: noimplicitfloat
declare !dbg !2219 dso_local ptr @EftGfx_GetClipPlanes() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2222 dso_local i32 @ClipPoly_ClipPlane(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2225 dso_local void @ClipPoly_ProjectCur(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -1, -2147483648) i32 @EftObj_Create(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2228 {
    #dbg_value(ptr %0, !2242, !DIExpression(), !2245)
    #dbg_value(ptr %1, !2243, !DIExpression(), !2245)
  %3 = icmp ne ptr %0, null, !dbg !2246
  %4 = icmp ne ptr %1, null
  %5 = and i1 %3, %4, !dbg !2248
  br i1 %5, label %6, label %12, !dbg !2248

6:                                                ; preds = %2
  %7 = tail call ptr @memset(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 48) #10, !dbg !2249
  %8 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !2250
  store ptr addrspace(271) %8, ptr %0, align 4, !dbg !2251
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2252
  store i32 32, ptr %9, align 4, !dbg !2253
  %10 = tail call i32 @BtlObj_Create(i32 noundef 1, ptr noundef nonnull %0, i32 noundef 1) #10, !dbg !2254
    #dbg_value(i32 %10, !2244, !DIExpression(), !2245)
  %11 = tail call i32 @llvm.smax.i32(i32 %10, i32 -1), !dbg !2255
    #dbg_value(i32 %11, !2244, !DIExpression(), !2245)
  br label %12, !dbg !2257

12:                                               ; preds = %2, %6
  %13 = phi i32 [ %11, %6 ], [ -1, %2 ], !dbg !2245
  ret i32 %13, !dbg !2258
}

; Function Attrs: noimplicitfloat
declare !dbg !2259 dso_local i32 @BtlObj_Create(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @EftObj_Destroy(i32 noundef %0) local_unnamed_addr #0 !dbg !2262 {
    #dbg_value(i32 %0, !2266, !DIExpression(), !2267)
  %2 = tail call i32 @BtlObj_Destroy(i32 noundef %0) #10, !dbg !2268
  ret i32 %2, !dbg !2269
}

; Function Attrs: noimplicitfloat
declare !dbg !2270 dso_local i32 @BtlObj_Destroy(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftObj_SetPos(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2271 {
    #dbg_value(i32 %0, !2275, !DIExpression(), !2280)
    #dbg_value(ptr %1, !2276, !DIExpression(), !2280)
    #dbg_value(ptr %1, !2277, !DIExpression(), !2281)
  %3 = tail call ptr @BtlObj_Get(i32 noundef %0) #10, !dbg !2282
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 2384, !dbg !2283
    #dbg_value(ptr %4, !2279, !DIExpression(), !2281)
  tail call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef %1) #10, !dbg !2284
  ret void, !dbg !2285
}

; Function Attrs: noimplicitfloat
declare !dbg !2286 dso_local ptr @BtlObj_Get(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2304 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftObj_UpdateMtx(i32 noundef %0) local_unnamed_addr #0 !dbg !2307 {
    #dbg_value(i32 %0, !2311, !DIExpression(), !2312)
  %2 = tail call ptr @BtlObj_Get(i32 noundef %0) #10, !dbg !2313
  tail call void @BtlObjXf_Update(ptr noundef %2) #10, !dbg !2314
  ret void, !dbg !2315
}

; Function Attrs: noimplicitfloat
declare !dbg !2316 dso_local void @BtlObjXf_Update(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftObj_PlayAnim(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !2319 {
    #dbg_value(i32 %0, !2323, !DIExpression(), !2330)
    #dbg_value(i32 %1, !2324, !DIExpression(), !2330)
    #dbg_value(i32 %2, !2325, !DIExpression(), !2330)
    #dbg_value(i32 %2, !2326, !DIExpression(), !2331)
    #dbg_value(i32 %1, !2328, !DIExpression(), !2331)
  %4 = tail call ptr @BtlObj_Get(i32 noundef %0) #10, !dbg !2332
    #dbg_value(ptr %4, !2329, !DIExpression(), !2331)
  tail call void @BtlObjAnim_PlayModel(ptr noundef %4, i32 noundef %1, i32 noundef %2) #10, !dbg !2333
  ret void, !dbg !2334
}

; Function Attrs: noimplicitfloat
declare !dbg !2335 dso_local void @BtlObjAnim_PlayModel(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftObj_IsAnimPlaying(i32 noundef %0) local_unnamed_addr #0 !dbg !2338 {
    #dbg_value(i32 %0, !2340, !DIExpression(), !2341)
  %2 = tail call ptr @BtlObj_Get(i32 noundef %0) #10, !dbg !2342
  %3 = tail call i32 @BtlObjAnim_GetMode(ptr noundef %2) #10, !dbg !2343
  %4 = icmp ne i32 %3, 0, !dbg !2344
  %5 = zext i1 %4 to i32, !dbg !2345
  ret i32 %5, !dbg !2346
}

; Function Attrs: noimplicitfloat
declare !dbg !2347 dso_local i32 @BtlObjAnim_GetMode(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftObj_SetRot(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2350 {
    #dbg_value(i32 %0, !2352, !DIExpression(), !2357)
    #dbg_value(ptr %1, !2353, !DIExpression(), !2357)
    #dbg_value(ptr %1, !2354, !DIExpression(), !2358)
  %3 = tail call ptr @BtlObj_Get(i32 noundef %0) #10, !dbg !2359
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 2400, !dbg !2360
    #dbg_value(ptr %4, !2356, !DIExpression(), !2358)
  tail call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef %1) #10, !dbg !2361
  ret void, !dbg !2362
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftObj_SetMtx(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2363 {
    #dbg_value(i32 %0, !2367, !DIExpression(), !2372)
    #dbg_value(ptr %1, !2368, !DIExpression(), !2372)
    #dbg_value(ptr %1, !2369, !DIExpression(), !2373)
  %3 = tail call ptr @BtlObj_Get(i32 noundef %0) #10, !dbg !2374
    #dbg_value(ptr %3, !2371, !DIExpression(), !2373)
  tail call void @BtlObjXf_SetMtx(ptr noundef %3, ptr noundef %1) #10, !dbg !2375
  ret void, !dbg !2376
}

; Function Attrs: noimplicitfloat
declare !dbg !2377 dso_local void @BtlObjXf_SetMtx(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftObj_SetVisible(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2380 {
    #dbg_value(i32 %0, !2384, !DIExpression(), !2388)
    #dbg_value(i32 %1, !2385, !DIExpression(), !2388)
  %3 = tail call ptr @BtlObj_Get(i32 noundef %0) #10, !dbg !2389
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2390
    #dbg_value(ptr addrspace(271) %4, !2386, !DIExpression(), !2388)
  %5 = icmp eq i32 %1, 0, !dbg !2391
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 2624, !dbg !2393
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !2393
  %8 = and i32 %7, -3, !dbg !2394
  %9 = select i1 %5, i32 0, i32 2, !dbg !2394
  %10 = or disjoint i32 %8, %9, !dbg !2394
  store i32 %10, ptr addrspace(271) %6, align 4, !dbg !2393
  ret void, !dbg !2395
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftObj_Nop() local_unnamed_addr #8 !dbg !2396 {
  ret void, !dbg !2397
}

; Function Attrs: noimplicitfloat
declare !dbg !2398 dso_local ptr @Dma_BeginDirect() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2402 dso_local ptr @memcpy(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2407 dso_local void @Dma_EndDirect(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryFitDiscMesh(ptr noundef %0, ptr noundef readonly captures(none) %1, float noundef %2, float noundef %3) local_unnamed_addr #0 !dbg !2 {
  %5 = alloca %struct.Mtx44, align 4, !DIAssignID !2410
    #dbg_assign(i1 poison, !229, !DIExpression(), !2410, ptr %5, !DIExpression(), !2411)
    #dbg_value(ptr %0, !154, !DIExpression(), !2411)
    #dbg_value(ptr %1, !155, !DIExpression(), !2411)
    #dbg_value(float %2, !156, !DIExpression(), !2411)
    #dbg_value(float %3, !157, !DIExpression(), !2411)
  %6 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !2412
    #dbg_value(ptr addrspace(271) %6, !158, !DIExpression(), !2411)
    #dbg_value(float 0x4415AF1D60000000, !219, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2411)
    #dbg_value(float 0x4415AF1D60000000, !219, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2411)
    #dbg_value(float 0x4415AF1D60000000, !219, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2411)
    #dbg_value(float 0xC415AF1D60000000, !221, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2411)
    #dbg_value(float 0xC415AF1D60000000, !221, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2411)
    #dbg_value(float 0xC415AF1D60000000, !221, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2411)
    #dbg_value(float 0.000000e+00, !223, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2411)
    #dbg_value(float 0.000000e+00, !223, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2411)
    #dbg_value(float 0.000000e+00, !223, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2411)
    #dbg_value(float 0.000000e+00, !223, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2411)
    #dbg_value(float 0.000000e+00, !223, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2411)
    #dbg_value(float 0.000000e+00, !223, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2411)
    #dbg_value(float 1.000000e+00, !223, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2411)
    #dbg_value(float 1.000000e+00, !223, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2411)
    #dbg_value(float 1.000000e+00, !223, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2411)
    #dbg_value(float 0.000000e+00, !228, !DIExpression(), !2411)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !2413
    #dbg_value(i32 0, !234, !DIExpression(), !2411)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !2414
  br i1 %7, label %334, label %8, !dbg !2416

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 120, !dbg !2417
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 8, !dbg !2417
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !2418
  br i1 %11, label %334, label %12, !dbg !2419

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 124, !dbg !2420
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !2420
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !2421
  br i1 %15, label %334, label %16, !dbg !2422

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 128, !dbg !2423
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 16, !dbg !2423
  %19 = icmp eq ptr addrspace(271) %18, null, !dbg !2424
  br i1 %19, label %334, label %20, !dbg !2425

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 132, !dbg !2426
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !2426
  %23 = icmp eq ptr addrspace(271) %22, null, !dbg !2427
  br i1 %23, label %334, label %24, !dbg !2428

24:                                               ; preds = %20
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4
  %26 = load i32, ptr addrspace(271) %25, align 4
    #dbg_value(i32 0, !230, !DIExpression(), !2411)
  %27 = icmp sgt i32 %26, 0, !dbg !2429
  br i1 %27, label %28, label %55, !dbg !2430

28:                                               ; preds = %24, %199
  %29 = phi float [ %200, %199 ], [ 0xC415AF1D60000000, %24 ]
  %30 = phi float [ %201, %199 ], [ 0x4415AF1D60000000, %24 ]
  %31 = phi float [ %202, %199 ], [ 0xC415AF1D60000000, %24 ]
  %32 = phi float [ %203, %199 ], [ 0x4415AF1D60000000, %24 ]
  %33 = phi float [ %204, %199 ], [ 0xC415AF1D60000000, %24 ]
  %34 = phi float [ %205, %199 ], [ 0x4415AF1D60000000, %24 ]
  %35 = phi float [ %206, %199 ], [ 0xC415AF1D60000000, %24 ]
  %36 = phi float [ %207, %199 ], [ 0x4415AF1D60000000, %24 ]
  %37 = phi float [ %208, %199 ], [ 0xC415AF1D60000000, %24 ]
  %38 = phi float [ %209, %199 ], [ 0x4415AF1D60000000, %24 ]
  %39 = phi float [ %210, %199 ], [ 0xC415AF1D60000000, %24 ]
  %40 = phi float [ %211, %199 ], [ 0x4415AF1D60000000, %24 ]
  %41 = phi float [ %212, %199 ], [ 0xC415AF1D60000000, %24 ]
  %42 = phi float [ %213, %199 ], [ 0x4415AF1D60000000, %24 ]
  %43 = phi float [ %214, %199 ], [ 0xC415AF1D60000000, %24 ]
  %44 = phi float [ %215, %199 ], [ 0x4415AF1D60000000, %24 ]
  %45 = phi float [ %216, %199 ], [ 0xC415AF1D60000000, %24 ]
  %46 = phi float [ %217, %199 ], [ 0x4415AF1D60000000, %24 ]
  %47 = phi i32 [ %218, %199 ], [ 0, %24 ]
    #dbg_value(i32 %47, !230, !DIExpression(), !2411)
  %48 = getelementptr inbounds nuw %struct.EftMeshGroup, ptr addrspace(271) %14, i32 %47
  %49 = load i32, ptr addrspace(271) %48, align 4
    #dbg_value(i32 0, !231, !DIExpression(), !2411)
  %50 = icmp sgt i32 %49, 0, !dbg !2431
  br i1 %50, label %51, label %199, !dbg !2432

51:                                               ; preds = %28
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 8
  %53 = load i32, ptr addrspace(271) %52, align 4
  %54 = getelementptr %struct.EftMeshTri, ptr addrspace(271) %18, i32 %53
  br label %93, !dbg !2432

55:                                               ; preds = %199, %24
  %56 = phi float [ 0x4415AF1D60000000, %24 ], [ %205, %199 ]
  %57 = phi float [ 0x4415AF1D60000000, %24 ], [ %203, %199 ]
  %58 = phi float [ 0x4415AF1D60000000, %24 ], [ %201, %199 ]
  %59 = phi float [ 0xC415AF1D60000000, %24 ], [ %204, %199 ]
  %60 = phi float [ 0xC415AF1D60000000, %24 ], [ %202, %199 ]
  %61 = phi float [ 0xC415AF1D60000000, %24 ], [ %200, %199 ]
  %62 = phi float [ 0x4415AF1D60000000, %24 ], [ %207, %199 ], !dbg !2433
  %63 = phi float [ 0xC415AF1D60000000, %24 ], [ %206, %199 ], !dbg !2436
  %64 = phi float [ 0x4415AF1D60000000, %24 ], [ %209, %199 ], !dbg !2433
  %65 = phi float [ 0xC415AF1D60000000, %24 ], [ %208, %199 ], !dbg !2436
  %66 = phi float [ 0x4415AF1D60000000, %24 ], [ %211, %199 ], !dbg !2437
  %67 = phi float [ 0xC415AF1D60000000, %24 ], [ %210, %199 ], !dbg !2439
    #dbg_value(float %61, !221, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2411)
    #dbg_value(float %60, !221, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2411)
    #dbg_value(float %59, !221, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2411)
    #dbg_value(float %58, !219, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2411)
    #dbg_value(float %57, !219, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2411)
    #dbg_value(float %56, !219, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2411)
    #dbg_value(float 0.000000e+00, !228, !DIExpression(), !2411)
    #dbg_value(i32 0, !234, !DIExpression(), !2411)
    #dbg_value(i64 0, !232, !DIExpression(), !2411)
  %68 = fsub float %67, %66, !dbg !2440
    #dbg_value(float %68, !226, !DIExpression(), !2411)
  %69 = fadd float %67, %66, !dbg !2441
  %70 = fmul float %69, 5.000000e-01, !dbg !2442
    #dbg_value(float %70, !222, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2411)
  %71 = fcmp ogt float %68, 0.000000e+00, !dbg !2443
  %72 = select i1 %71, float %68, float 0.000000e+00, !dbg !2445
    #dbg_value(float %72, !228, !DIExpression(), !2411)
    #dbg_value(i64 1, !232, !DIExpression(), !2411)
  %73 = fsub float %65, %64, !dbg !2446
    #dbg_value(float %73, !226, !DIExpression(), !2411)
  %74 = fadd float %65, %64, !dbg !2441
  %75 = fmul float %74, 5.000000e-01, !dbg !2447
    #dbg_value(float %75, !222, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2411)
  %76 = fcmp ogt float %73, %72, !dbg !2448
  %77 = select i1 %76, float %73, float %72, !dbg !2449
    #dbg_value(float %77, !228, !DIExpression(), !2411)
  %78 = fcmp olt float %73, %68, !dbg !2450
  %79 = zext i1 %78 to i32, !dbg !2451
    #dbg_value(i32 %79, !234, !DIExpression(), !2411)
    #dbg_value(i64 2, !232, !DIExpression(), !2411)
  %80 = fsub float %63, %62, !dbg !2452
    #dbg_value(float %80, !226, !DIExpression(), !2411)
  %81 = fadd float %63, %62, !dbg !2441
  %82 = fmul float %81, 5.000000e-01, !dbg !2453
    #dbg_value(float %82, !222, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2411)
  %83 = fcmp ogt float %80, %77, !dbg !2454
  %84 = select i1 %83, float %80, float %77, !dbg !2455
    #dbg_value(float %84, !228, !DIExpression(), !2411)
  %85 = select i1 %78, float %60, float %59, !dbg !2439
  %86 = select i1 %78, float %57, float %56, !dbg !2437
  %87 = fsub float %85, %86, !dbg !2456
  %88 = fcmp olt float %80, %87, !dbg !2457
  %89 = select i1 %88, i32 2, i32 %79, !dbg !2458
    #dbg_value(i32 %89, !234, !DIExpression(), !2411)
    #dbg_value(i64 3, !232, !DIExpression(), !2411)
  %90 = fcmp ogt float %84, 0x3F50624DC0000000, !dbg !2459
  %91 = fcmp olt float %84, 1.000000e+08
  %92 = and i1 %90, %91, !dbg !2461
  br i1 %92, label %220, label %334, !dbg !2461

93:                                               ; preds = %51, %93
  %94 = phi float [ %29, %51 ], [ %195, %93 ]
  %95 = phi float [ %30, %51 ], [ %192, %93 ]
  %96 = phi float [ %31, %51 ], [ %187, %93 ]
  %97 = phi float [ %32, %51 ], [ %184, %93 ]
  %98 = phi float [ %33, %51 ], [ %179, %93 ]
  %99 = phi float [ %34, %51 ], [ %176, %93 ]
  %100 = phi float [ %35, %51 ], [ %196, %93 ]
  %101 = phi float [ %36, %51 ], [ %193, %93 ]
  %102 = phi float [ %37, %51 ], [ %188, %93 ]
  %103 = phi float [ %38, %51 ], [ %185, %93 ]
  %104 = phi float [ %39, %51 ], [ %180, %93 ]
  %105 = phi float [ %40, %51 ], [ %177, %93 ]
  %106 = phi float [ %41, %51 ], [ %196, %93 ]
  %107 = phi float [ %42, %51 ], [ %193, %93 ]
  %108 = phi float [ %43, %51 ], [ %188, %93 ]
  %109 = phi float [ %44, %51 ], [ %185, %93 ]
  %110 = phi float [ %45, %51 ], [ %180, %93 ]
  %111 = phi float [ %46, %51 ], [ %177, %93 ], !dbg !2462
  %112 = phi i32 [ 0, %51 ], [ %197, %93 ]
    #dbg_value(i32 %112, !231, !DIExpression(), !2411)
  %113 = getelementptr %struct.EftMeshTri, ptr addrspace(271) %54, i32 %112
    #dbg_value(i32 0, !233, !DIExpression(), !2411)
  %114 = load i32, ptr addrspace(271) %113, align 4, !dbg !2464
  %115 = getelementptr inbounds %struct.EftMeshVtx, ptr addrspace(271) %22, i32 %114, !dbg !2465
    #dbg_value(ptr addrspace(271) %115, !235, !DIExpression(), !2466)
    #dbg_value(i64 0, !232, !DIExpression(), !2411)
  %116 = load float, ptr addrspace(271) %115, align 4, !dbg !2467
    #dbg_value(float %116, !240, !DIExpression(), !2468)
  %117 = fcmp olt float %116, %111, !dbg !2469
  %118 = select i1 %117, float %116, float %99, !dbg !2470
  %119 = select i1 %117, float %116, float %105, !dbg !2470
  %120 = select i1 %117, float %116, float %111, !dbg !2470
  %121 = fcmp ogt float %116, %110, !dbg !2471
  %122 = select i1 %121, float %116, float %98, !dbg !2473
  %123 = select i1 %121, float %116, float %104, !dbg !2473
  %124 = select i1 %121, float %116, float %110, !dbg !2473
    #dbg_value(i64 1, !232, !DIExpression(), !2411)
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 4, !dbg !2474
  %126 = load float, ptr addrspace(271) %125, align 4, !dbg !2475
    #dbg_value(float %126, !240, !DIExpression(), !2468)
  %127 = fcmp olt float %126, %109, !dbg !2476
  %128 = select i1 %127, float %126, float %97, !dbg !2477
  %129 = select i1 %127, float %126, float %103, !dbg !2477
  %130 = select i1 %127, float %126, float %109, !dbg !2477
  %131 = fcmp ogt float %126, %108, !dbg !2478
  %132 = select i1 %131, float %126, float %96, !dbg !2479
  %133 = select i1 %131, float %126, float %102, !dbg !2479
  %134 = select i1 %131, float %126, float %108, !dbg !2479
    #dbg_value(i64 2, !232, !DIExpression(), !2411)
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 8, !dbg !2474
  %136 = load float, ptr addrspace(271) %135, align 4, !dbg !2480
    #dbg_value(float %136, !240, !DIExpression(), !2468)
  %137 = fcmp olt float %136, %107, !dbg !2481
  %138 = select i1 %137, float %136, float %95, !dbg !2482
  %139 = select i1 %137, float %136, float %101, !dbg !2482
  %140 = select i1 %137, float %136, float %107, !dbg !2482
  %141 = fcmp ogt float %136, %106, !dbg !2483
  %142 = select i1 %141, float %136, float %94, !dbg !2484
  %143 = select i1 %141, float %136, float %100, !dbg !2484
  %144 = select i1 %141, float %136, float %106, !dbg !2484
    #dbg_value(i64 3, !232, !DIExpression(), !2411)
    #dbg_value(i32 1, !233, !DIExpression(), !2411)
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 4, !dbg !2464
  %146 = load i32, ptr addrspace(271) %145, align 4, !dbg !2464
  %147 = getelementptr inbounds %struct.EftMeshVtx, ptr addrspace(271) %22, i32 %146, !dbg !2485
    #dbg_value(ptr addrspace(271) %147, !235, !DIExpression(), !2466)
    #dbg_value(i64 0, !232, !DIExpression(), !2411)
  %148 = load float, ptr addrspace(271) %147, align 4, !dbg !2486
    #dbg_value(float %148, !240, !DIExpression(), !2468)
  %149 = fcmp olt float %148, %120, !dbg !2487
  %150 = select i1 %149, float %148, float %118, !dbg !2488
  %151 = select i1 %149, float %148, float %119, !dbg !2488
  %152 = fcmp ogt float %148, %124, !dbg !2489
  %153 = select i1 %152, float %148, float %122, !dbg !2490
  %154 = select i1 %152, float %148, float %123, !dbg !2490
    #dbg_value(i64 1, !232, !DIExpression(), !2411)
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 4, !dbg !2474
  %156 = load float, ptr addrspace(271) %155, align 4, !dbg !2491
    #dbg_value(float %156, !240, !DIExpression(), !2468)
  %157 = fcmp olt float %156, %130, !dbg !2492
  %158 = select i1 %157, float %156, float %128, !dbg !2493
  %159 = select i1 %157, float %156, float %129, !dbg !2493
  %160 = fcmp ogt float %156, %134, !dbg !2494
  %161 = select i1 %160, float %156, float %132, !dbg !2495
  %162 = select i1 %160, float %156, float %133, !dbg !2495
    #dbg_value(i64 2, !232, !DIExpression(), !2411)
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 8, !dbg !2474
  %164 = load float, ptr addrspace(271) %163, align 4, !dbg !2496
    #dbg_value(float %164, !240, !DIExpression(), !2468)
  %165 = fcmp olt float %164, %140, !dbg !2497
  %166 = select i1 %165, float %164, float %138, !dbg !2498
  %167 = select i1 %165, float %164, float %139, !dbg !2498
  %168 = fcmp ogt float %164, %144, !dbg !2499
  %169 = select i1 %168, float %164, float %142, !dbg !2500
  %170 = select i1 %168, float %164, float %143, !dbg !2500
    #dbg_value(i64 3, !232, !DIExpression(), !2411)
    #dbg_value(i32 2, !233, !DIExpression(), !2411)
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 8, !dbg !2464
  %172 = load i32, ptr addrspace(271) %171, align 4, !dbg !2464
  %173 = getelementptr inbounds %struct.EftMeshVtx, ptr addrspace(271) %22, i32 %172, !dbg !2501
    #dbg_value(ptr addrspace(271) %173, !235, !DIExpression(), !2466)
    #dbg_value(i64 0, !232, !DIExpression(), !2411)
  %174 = load float, ptr addrspace(271) %173, align 4, !dbg !2502
    #dbg_value(float %174, !240, !DIExpression(), !2468)
  %175 = fcmp olt float %174, %151, !dbg !2503
  %176 = select i1 %175, float %174, float %150, !dbg !2504
  %177 = select i1 %175, float %174, float %151, !dbg !2504
  %178 = fcmp ogt float %174, %154, !dbg !2505
  %179 = select i1 %178, float %174, float %153, !dbg !2506
  %180 = select i1 %178, float %174, float %154, !dbg !2506
    #dbg_value(i64 1, !232, !DIExpression(), !2411)
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 4, !dbg !2474
  %182 = load float, ptr addrspace(271) %181, align 4, !dbg !2507
    #dbg_value(float %182, !240, !DIExpression(), !2468)
  %183 = fcmp olt float %182, %159, !dbg !2508
  %184 = select i1 %183, float %182, float %158, !dbg !2509
  %185 = select i1 %183, float %182, float %159, !dbg !2509
  %186 = fcmp ogt float %182, %162, !dbg !2510
  %187 = select i1 %186, float %182, float %161, !dbg !2511
  %188 = select i1 %186, float %182, float %162, !dbg !2511
    #dbg_value(i64 2, !232, !DIExpression(), !2411)
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 8, !dbg !2474
  %190 = load float, ptr addrspace(271) %189, align 4, !dbg !2512
    #dbg_value(float %190, !240, !DIExpression(), !2468)
  %191 = fcmp olt float %190, %167, !dbg !2513
  %192 = select i1 %191, float %190, float %166, !dbg !2514
  %193 = select i1 %191, float %190, float %167, !dbg !2514
  %194 = fcmp ogt float %190, %170, !dbg !2515
  %195 = select i1 %194, float %190, float %169, !dbg !2516
  %196 = select i1 %194, float %190, float %170, !dbg !2516
    #dbg_value(i64 3, !232, !DIExpression(), !2411)
    #dbg_value(i32 3, !233, !DIExpression(), !2411)
  %197 = add nuw nsw i32 %112, 1, !dbg !2517
    #dbg_value(i32 %197, !231, !DIExpression(), !2411)
  %198 = icmp eq i32 %197, %49, !dbg !2518
  br i1 %198, label %199, label %93, !dbg !2519, !llvm.loop !2520

199:                                              ; preds = %93, %28
  %200 = phi float [ %29, %28 ], [ %195, %93 ]
  %201 = phi float [ %30, %28 ], [ %192, %93 ]
  %202 = phi float [ %31, %28 ], [ %187, %93 ]
  %203 = phi float [ %32, %28 ], [ %184, %93 ]
  %204 = phi float [ %33, %28 ], [ %179, %93 ]
  %205 = phi float [ %34, %28 ], [ %176, %93 ]
  %206 = phi float [ %35, %28 ], [ %196, %93 ]
  %207 = phi float [ %36, %28 ], [ %193, %93 ]
  %208 = phi float [ %37, %28 ], [ %188, %93 ]
  %209 = phi float [ %38, %28 ], [ %185, %93 ]
  %210 = phi float [ %39, %28 ], [ %180, %93 ]
  %211 = phi float [ %40, %28 ], [ %177, %93 ]
  %212 = phi float [ %41, %28 ], [ %196, %93 ]
  %213 = phi float [ %42, %28 ], [ %193, %93 ]
  %214 = phi float [ %43, %28 ], [ %188, %93 ]
  %215 = phi float [ %44, %28 ], [ %185, %93 ]
  %216 = phi float [ %45, %28 ], [ %180, %93 ]
  %217 = phi float [ %46, %28 ], [ %177, %93 ]
  %218 = add nuw nsw i32 %47, 1, !dbg !2523
    #dbg_value(i32 %218, !230, !DIExpression(), !2411)
  %219 = icmp eq i32 %218, %26, !dbg !2524
  br i1 %219, label %55, label %28, !dbg !2525, !llvm.loop !2526

220:                                              ; preds = %55
  %221 = fmul float %2, 2.000000e+00, !dbg !2529
  %222 = fdiv float %221, %84, !dbg !2530
    #dbg_value(float %222, !227, !DIExpression(), !2411)
  switch i32 %89, label %225 [
    i32 2, label %223
    i32 0, label %224
  ], !dbg !2531

223:                                              ; preds = %220
    #dbg_value(float 0.000000e+00, !223, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2411)
    #dbg_value(float 0.000000e+00, !223, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2411)
    #dbg_value(float 1.000000e+00, !223, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2411)
    #dbg_value(float -1.000000e+00, !223, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2411)
  br label %225, !dbg !2533

224:                                              ; preds = %220
    #dbg_value(float 0.000000e+00, !223, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2411)
    #dbg_value(float 0.000000e+00, !223, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2411)
    #dbg_value(float 1.000000e+00, !223, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2411)
    #dbg_value(float 1.000000e+00, !223, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2411)
    #dbg_value(float -1.000000e+00, !223, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2411)
  br label %225, !dbg !2535

225:                                              ; preds = %220, %224, %223
  %226 = phi float [ 0.000000e+00, %220 ], [ 0.000000e+00, %223 ], [ 1.000000e+00, %224 ], !dbg !2411
  %227 = phi float [ 1.000000e+00, %220 ], [ 0.000000e+00, %223 ], [ 0.000000e+00, %224 ], !dbg !2411
  %228 = phi float [ 0.000000e+00, %220 ], [ 1.000000e+00, %223 ], [ 0.000000e+00, %224 ], !dbg !2411
  %229 = phi float [ 1.000000e+00, %220 ], [ 1.000000e+00, %223 ], [ 0.000000e+00, %224 ], !dbg !2411
  %230 = phi float [ 0.000000e+00, %220 ], [ -1.000000e+00, %223 ], [ 0.000000e+00, %224 ], !dbg !2411
  %231 = phi float [ 1.000000e+00, %220 ], [ 0.000000e+00, %223 ], [ -1.000000e+00, %224 ], !dbg !2411
    #dbg_value(float %231, !223, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2411)
    #dbg_value(float %230, !223, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2411)
    #dbg_value(float %229, !223, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2411)
    #dbg_value(float %228, !223, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2411)
    #dbg_value(float %227, !223, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2411)
    #dbg_value(float %226, !223, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2411)
    #dbg_value(float %226, !223, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2411)
  %232 = call ptr @memset(ptr noundef nonnull %5, i32 noundef 0, i32 noundef 64) #10, !dbg !2538
    #dbg_value(i64 0, !233, !DIExpression(), !2411)
  %233 = call float @Port_cosf(float noundef %3) #10, !dbg !2539
  %234 = fmul float %229, %233, !dbg !2542
  %235 = call float @Port_sinf(float noundef %3) #10, !dbg !2543
  %236 = fmul float %235, 0.000000e+00, !dbg !2544
  %237 = fadd float %234, %236, !dbg !2545
  %238 = fmul float %222, %237, !dbg !2546
  store float %238, ptr %5, align 4, !dbg !2547
  %239 = fmul float %222, %226, !dbg !2548
  %240 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !2549
  store float %239, ptr %240, align 4, !dbg !2550
  %241 = call float @Port_sinf(float noundef %3) #10, !dbg !2551
  %242 = call float @Port_cosf(float noundef %3) #10, !dbg !2552
  %243 = fmul float %242, 0.000000e+00, !dbg !2553
  %244 = fmul float %229, %241, !dbg !2554
  %245 = fsub float %243, %244, !dbg !2554
  %246 = fmul float %222, %245, !dbg !2555
  %247 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !2556
  store float %246, ptr %247, align 4, !dbg !2557
    #dbg_value(i64 1, !233, !DIExpression(), !2411)
  %248 = call float @Port_cosf(float noundef %3) #10, !dbg !2539
  %249 = fmul float %226, %248, !dbg !2542
  %250 = call float @Port_sinf(float noundef %3) #10, !dbg !2543
  %251 = fmul float %228, %250, !dbg !2544
  %252 = fadd float %249, %251, !dbg !2545
  %253 = fmul float %222, %252, !dbg !2558
  %254 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !2559
  store float %253, ptr %254, align 4, !dbg !2560
  %255 = fmul float %222, %227, !dbg !2561
  %256 = getelementptr inbounds nuw i8, ptr %5, i64 20, !dbg !2549
  store float %255, ptr %256, align 4, !dbg !2562
  %257 = call float @Port_sinf(float noundef %3) #10, !dbg !2551
  %258 = call float @Port_cosf(float noundef %3) #10, !dbg !2552
  %259 = fmul float %228, %258, !dbg !2553
  %260 = fmul float %226, %257, !dbg !2554
  %261 = fsub float %259, %260, !dbg !2554
  %262 = fmul float %222, %261, !dbg !2563
  %263 = getelementptr inbounds nuw i8, ptr %5, i64 24, !dbg !2556
  store float %262, ptr %263, align 4, !dbg !2564
    #dbg_value(i64 2, !233, !DIExpression(), !2411)
  %264 = call float @Port_cosf(float noundef %3) #10, !dbg !2539
  %265 = fmul float %264, 0.000000e+00, !dbg !2542
  %266 = call float @Port_sinf(float noundef %3) #10, !dbg !2543
  %267 = fmul float %231, %266, !dbg !2544
  %268 = fadd float %265, %267, !dbg !2545
  %269 = fmul float %222, %268, !dbg !2565
  %270 = getelementptr inbounds nuw i8, ptr %5, i64 32, !dbg !2559
  store float %269, ptr %270, align 4, !dbg !2566
  %271 = fmul float %222, %230, !dbg !2567
  %272 = getelementptr inbounds nuw i8, ptr %5, i64 36, !dbg !2549
  store float %271, ptr %272, align 4, !dbg !2568
  %273 = call float @Port_sinf(float noundef %3) #10, !dbg !2551
  %274 = call float @Port_cosf(float noundef %3) #10, !dbg !2552
  %275 = fmul float %231, %274, !dbg !2553
  %276 = fmul float %273, 0.000000e+00, !dbg !2554
  %277 = fsub float %275, %276, !dbg !2554
  %278 = fmul float %222, %277, !dbg !2569
  %279 = getelementptr inbounds nuw i8, ptr %5, i64 40, !dbg !2556
  store float %278, ptr %279, align 4, !dbg !2570
    #dbg_value(i64 3, !233, !DIExpression(), !2411)
  %280 = addrspacecast ptr %1 to ptr addrspace(271)
  %281 = getelementptr inbounds nuw i8, ptr %5, i64 48
    #dbg_value(i64 0, !232, !DIExpression(), !2411)
  %282 = load float, ptr addrspace(271) %280, align 4, !dbg !2571
    #dbg_value(i64 0, !233, !DIExpression(), !2411)
  %283 = load float, ptr %5, align 4, !dbg !2574
  %284 = fmul float %70, %283, !dbg !2576
  %285 = fsub float %282, %284, !dbg !2577
    #dbg_value(i64 1, !233, !DIExpression(), !2411)
  %286 = load float, ptr %254, align 4, !dbg !2574
  %287 = fmul float %75, %286, !dbg !2576
  %288 = fsub float %285, %287, !dbg !2578
    #dbg_value(i64 2, !233, !DIExpression(), !2411)
  %289 = load float, ptr %270, align 4, !dbg !2574
  %290 = fmul float %82, %289, !dbg !2576
  %291 = fsub float %288, %290, !dbg !2579
  store float %291, ptr %281, align 4, !dbg !2580
    #dbg_value(i64 3, !233, !DIExpression(), !2411)
    #dbg_value(i64 1, !232, !DIExpression(), !2411)
  %292 = getelementptr inbounds nuw i8, ptr addrspace(271) %280, i32 4, !dbg !2581
  %293 = load float, ptr addrspace(271) %292, align 4, !dbg !2582
  %294 = getelementptr inbounds nuw i8, ptr %5, i64 52, !dbg !2583
    #dbg_value(i64 0, !233, !DIExpression(), !2411)
  %295 = load float, ptr %240, align 4, !dbg !2574
  %296 = fmul float %70, %295, !dbg !2576
  %297 = fsub float %293, %296, !dbg !2584
    #dbg_value(i64 1, !233, !DIExpression(), !2411)
  %298 = getelementptr inbounds nuw i8, ptr %5, i64 20, !dbg !2574
  %299 = load float, ptr %298, align 4, !dbg !2574
  %300 = fmul float %75, %299, !dbg !2576
  %301 = fsub float %297, %300, !dbg !2585
    #dbg_value(i64 2, !233, !DIExpression(), !2411)
  %302 = getelementptr inbounds nuw i8, ptr %5, i64 36, !dbg !2574
  %303 = load float, ptr %302, align 4, !dbg !2574
  %304 = fmul float %82, %303, !dbg !2576
  %305 = fsub float %301, %304, !dbg !2586
  store float %305, ptr %294, align 4, !dbg !2587
    #dbg_value(i64 3, !233, !DIExpression(), !2411)
    #dbg_value(i64 2, !232, !DIExpression(), !2411)
  %306 = getelementptr inbounds nuw i8, ptr addrspace(271) %280, i32 8, !dbg !2581
  %307 = load float, ptr addrspace(271) %306, align 4, !dbg !2588
  %308 = getelementptr inbounds nuw i8, ptr %5, i64 56, !dbg !2583
    #dbg_value(i64 0, !233, !DIExpression(), !2411)
  %309 = load float, ptr %247, align 4, !dbg !2574
  %310 = fmul float %70, %309, !dbg !2576
  %311 = fsub float %307, %310, !dbg !2589
    #dbg_value(i64 1, !233, !DIExpression(), !2411)
  %312 = getelementptr inbounds nuw i8, ptr %5, i64 24, !dbg !2574
  %313 = load float, ptr %312, align 4, !dbg !2574
  %314 = fmul float %75, %313, !dbg !2576
  %315 = fsub float %311, %314, !dbg !2590
    #dbg_value(i64 2, !233, !DIExpression(), !2411)
  %316 = fmul float %82, %278, !dbg !2576
  %317 = fsub float %315, %316, !dbg !2591
  store float %317, ptr %308, align 4, !dbg !2592
    #dbg_value(i64 3, !233, !DIExpression(), !2411)
    #dbg_value(i64 3, !232, !DIExpression(), !2411)
  %318 = getelementptr inbounds nuw i8, ptr %5, i64 60, !dbg !2593
  store float 1.000000e+00, ptr %318, align 4, !dbg !2594, !DIAssignID !2595
    #dbg_assign(float 1.000000e+00, !229, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2595, ptr %318, !DIExpression(), !2411)
    #dbg_value(ptr %0, !315, !DIExpression(), !2596)
    #dbg_value(ptr %5, !316, !DIExpression(), !2596)
  call void @Mtx_Copy(ptr noundef %0, ptr noundef nonnull %5) #10, !dbg !2598
    #dbg_value(ptr %0, !456, !DIExpression(), !2599)
    #dbg_value(i32 -1, !457, !DIExpression(), !2599)
    #dbg_value(i32 -1, !458, !DIExpression(), !2599)
  %319 = getelementptr inbounds nuw i8, ptr %0, i64 116, !dbg !2601
  store i32 -1, ptr %319, align 4, !dbg !2602
  %320 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !2603
  store i32 -1, ptr %320, align 16, !dbg !2604
    #dbg_value(ptr %0, !352, !DIExpression(), !2605)
    #dbg_value(i32 1, !353, !DIExpression(), !2605)
  %321 = getelementptr inbounds nuw i8, ptr %0, i64 104, !dbg !2607
  %322 = load i32, ptr %321, align 8, !dbg !2608
  %323 = or i32 %322, 8, !dbg !2609
  store i32 %323, ptr %321, align 8, !dbg !2605
  %324 = load i32, ptr @Port_StoryFitDiscMesh.logged, align 4, !dbg !2610
  %325 = add nsw i32 %324, 1, !dbg !2612
  store i32 %325, ptr @Port_StoryFitDiscMesh.logged, align 4, !dbg !2613
  %326 = icmp eq i32 %324, 0, !dbg !2614
  br i1 %326, label %327, label %334, !dbg !2615

327:                                              ; preds = %225
  %328 = fsub float %59, %56, !dbg !2616
  %329 = fptosi float %328 to i32, !dbg !2618
  %330 = fsub float %60, %57, !dbg !2619
  %331 = fptosi float %330 to i32, !dbg !2620
  %332 = fsub float %61, %58, !dbg !2621
  %333 = fptosi float %332 to i32, !dbg !2622
  call void @Port_Dbg3(ptr noundef nonnull @.str, i32 noundef %329, i32 noundef %331, i32 noundef %333, i32 noundef %89) #10, !dbg !2623
  br label %334, !dbg !2624

334:                                              ; preds = %225, %327, %55, %4, %8, %12, %16, %20
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !2625
  ret void, !dbg !2626
}

; Function Attrs: noimplicitfloat
declare !dbg !2627 dso_local float @Port_cosf(float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2631 dso_local float @Port_sinf(float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2632 dso_local void @Port_Dbg3(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #9

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { inlinehint mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #11 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #12 = { nounwind }

!llvm.dbg.cu = !{!18}
!llvm.module.flags = !{!243, !244, !245, !246, !247, !248, !249}
!llvm.ident = !{!250}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "logged", scope: !2, file: !3, line: 1053, type: !30, isLocal: true, isDefinition: true)
!2 = distinct !DISubprogram(name: "Port_StoryFitDiscMesh", scope: !3, file: !3, line: 1053, type: !4, scopeLine: 1053, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !153, keyInstructions: true)
!3 = !DIFile(filename: "src/battle/eft_ad_b.c", directory: "/src")
!4 = !DISubroutineType(types: !5)
!5 = !{null, !6, !7, !14, !14}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!7 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 64)
!8 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !9)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !10, line: 13, baseType: !11)
!10 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!11 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !10, line: 8, size: 128, elements: !12)
!12 = !{!13, !15, !16, !17}
!13 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !11, file: !10, line: 9, baseType: !14, size: 32)
!14 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !11, file: !10, line: 10, baseType: !14, size: 32, offset: 32)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !11, file: !10, line: 11, baseType: !14, size: 32, offset: 64)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !11, file: !10, line: 12, baseType: !14, size: 32, offset: 96)
!18 = distinct !DICompileUnit(language: DW_LANG_C89, file: !19, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !20, globals: !146, splitDebugInlining: false, nameTableKind: None)
!19 = !DIFile(filename: "/src/src/battle/eft_ad_b.c", directory: "/src")
!20 = !{!21, !34, !37, !44, !45, !48, !50, !51, !60, !75, !81, !121, !123, !141, !143, !145, !30}
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 32)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftMeshTri", file: !23, line: 240, baseType: !24)
!23 = !DIFile(filename: "include/battle/eft_ad.h", directory: "/src")
!24 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftMeshTri", file: !23, line: 237, size: 128, elements: !25)
!25 = !{!26, !33}
!26 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !24, file: !23, line: 238, baseType: !27, size: 96)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 96, elements: !31)
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !29, line: 17, baseType: !30)
!29 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!30 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!31 = !{!32}
!32 = !DISubrange(count: 3)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !24, file: !23, line: 239, baseType: !28, size: 32, offset: 96)
!34 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 32)
!35 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !29, line: 14, baseType: !36)
!36 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!37 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 32)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftMeshVtx", file: !23, line: 246, baseType: !39)
!39 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftMeshVtx", file: !23, line: 242, size: 384, elements: !40)
!40 = !{!41, !42, !43}
!41 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !39, file: !23, line: 243, baseType: !9, size: 128)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !39, file: !23, line: 244, baseType: !9, size: 128, offset: 128)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !39, file: !23, line: 245, baseType: !9, size: 128, offset: 256)
!44 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 32)
!45 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 32)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !29, line: 20, baseType: !47)
!47 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!48 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !29, line: 18, baseType: !49)
!49 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!50 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 32)
!51 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 32)
!52 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAdVec", file: !23, line: 20, baseType: !53)
!53 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAdVec", file: !23, line: 18, size: 128, align: 128, elements: !54)
!54 = !{!55, !57, !58, !59}
!55 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !53, file: !23, line: 19, baseType: !56, size: 32)
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !29, line: 21, baseType: !14)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !53, file: !23, line: 19, baseType: !56, size: 32, offset: 32)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !53, file: !23, line: 19, baseType: !56, size: 32, offset: 64)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !53, file: !23, line: 19, baseType: !56, size: 32, offset: 96)
!60 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !61, size: 32)
!61 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftMeshClampPkt", file: !3, line: 71, baseType: !62)
!62 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftMeshClampPkt", file: !3, line: 60, size: 512, elements: !63)
!63 = !{!64, !65, !67, !68, !69, !70, !71, !72, !73, !74}
!64 = !DIDerivedType(tag: DW_TAG_member, name: "dmaTag", scope: !62, file: !3, line: 61, baseType: !48, size: 32)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !62, file: !3, line: 62, baseType: !66, size: 32, offset: 32)
!66 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !62, file: !3, line: 63, baseType: !48, size: 32, offset: 64)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !62, file: !3, line: 64, baseType: !48, size: 32, offset: 96)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "gifTag", scope: !62, file: !3, line: 65, baseType: !46, size: 64, offset: 128)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "regs", scope: !62, file: !3, line: 66, baseType: !46, size: 64, offset: 192)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "data0", scope: !62, file: !3, line: 67, baseType: !46, size: 64, offset: 256)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "addr0", scope: !62, file: !3, line: 68, baseType: !46, size: 64, offset: 320)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "data1", scope: !62, file: !3, line: 69, baseType: !46, size: 64, offset: 384)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "addr1", scope: !62, file: !3, line: 70, baseType: !46, size: 64, offset: 448)
!75 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !76, size: 32)
!76 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAdOtPrim", file: !3, line: 32, baseType: !77)
!77 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAdOtPrim", file: !3, line: 29, size: 64, elements: !78)
!78 = !{!79, !80}
!79 = !DIDerivedType(tag: DW_TAG_member, name: "tag", scope: !77, file: !3, line: 30, baseType: !48, size: 32)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !77, file: !3, line: 31, baseType: !66, size: 32, offset: 32)
!81 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !82, size: 32)
!82 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftMeshTexTriPkt", file: !3, line: 89, baseType: !83)
!83 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftMeshTexTriPkt", file: !3, line: 74, size: 1024, elements: !84)
!84 = !{!85, !86, !87, !88, !89, !90, !91, !92, !93, !120}
!85 = !DIDerivedType(tag: DW_TAG_member, name: "dmaTag", scope: !83, file: !3, line: 75, baseType: !48, size: 32)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !83, file: !3, line: 76, baseType: !66, size: 32, offset: 32)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !83, file: !3, line: 77, baseType: !48, size: 32, offset: 64)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !83, file: !3, line: 78, baseType: !48, size: 32, offset: 96)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "gifTag", scope: !83, file: !3, line: 79, baseType: !46, size: 64, offset: 128)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "regs", scope: !83, file: !3, line: 80, baseType: !46, size: 64, offset: 192)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !83, file: !3, line: 81, baseType: !46, size: 64, offset: 256)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !83, file: !3, line: 82, baseType: !46, size: 64, offset: 320)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !83, file: !3, line: 87, baseType: !94, size: 576, offset: 384)
!94 = !DICompositeType(tag: DW_TAG_array_type, baseType: !95, size: 576, elements: !31)
!95 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !83, file: !3, line: 83, size: 192, elements: !96)
!96 = !{!97, !106, !112}
!97 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq", scope: !95, file: !3, line: 84, baseType: !98, size: 64)
!98 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAdRgbaq", file: !3, line: 53, baseType: !99)
!99 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAdRgbaq", file: !3, line: 50, size: 64, elements: !100)
!100 = !{!101, !102, !103, !104, !105}
!101 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !99, file: !3, line: 51, baseType: !35, size: 8)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !99, file: !3, line: 51, baseType: !35, size: 8, offset: 8)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !99, file: !3, line: 51, baseType: !35, size: 8, offset: 16)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !99, file: !3, line: 51, baseType: !35, size: 8, offset: 24)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !99, file: !3, line: 52, baseType: !56, size: 32, offset: 32)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "st", scope: !95, file: !3, line: 85, baseType: !107, size: 64, offset: 64)
!107 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAdSt", file: !3, line: 57, baseType: !108)
!108 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAdSt", file: !3, line: 55, size: 64, elements: !109)
!109 = !{!110, !111}
!110 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !108, file: !3, line: 56, baseType: !56, size: 32)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !108, file: !3, line: 56, baseType: !56, size: 32, offset: 32)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "xyz", scope: !95, file: !3, line: 86, baseType: !113, size: 64, offset: 128)
!113 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAdXyzf", file: !3, line: 48, baseType: !114)
!114 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAdXyzf", file: !3, line: 43, size: 64, elements: !115)
!115 = !{!116, !117, !118, !119}
!116 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !114, file: !3, line: 44, baseType: !46, size: 16, flags: DIFlagBitField, extraData: i64 0)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !114, file: !3, line: 45, baseType: !46, size: 16, offset: 16, flags: DIFlagBitField, extraData: i64 0)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !114, file: !3, line: 46, baseType: !46, size: 24, offset: 32, flags: DIFlagBitField, extraData: i64 0)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !114, file: !3, line: 47, baseType: !46, size: 8, offset: 56, flags: DIFlagBitField, extraData: i64 0)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "nop", scope: !83, file: !3, line: 88, baseType: !46, size: 64, offset: 960)
!121 = !DIDerivedType(tag: DW_TAG_typedef, name: "s64", file: !29, line: 19, baseType: !122)
!122 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!123 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !124, size: 32)
!124 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftMeshTriPkt", file: !3, line: 105, baseType: !125)
!125 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftMeshTriPkt", file: !3, line: 92, size: 768, elements: !126)
!126 = !{!127, !128, !129, !130, !131, !132, !133, !134, !140}
!127 = !DIDerivedType(tag: DW_TAG_member, name: "dmaTag", scope: !125, file: !3, line: 93, baseType: !48, size: 32)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !125, file: !3, line: 94, baseType: !66, size: 32, offset: 32)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !125, file: !3, line: 95, baseType: !48, size: 32, offset: 64)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !125, file: !3, line: 96, baseType: !48, size: 32, offset: 96)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "gifTag", scope: !125, file: !3, line: 97, baseType: !46, size: 64, offset: 128)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "regs", scope: !125, file: !3, line: 98, baseType: !46, size: 64, offset: 192)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !125, file: !3, line: 99, baseType: !46, size: 64, offset: 256)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !125, file: !3, line: 103, baseType: !135, size: 384, offset: 320)
!135 = !DICompositeType(tag: DW_TAG_array_type, baseType: !136, size: 384, elements: !31)
!136 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !125, file: !3, line: 100, size: 128, elements: !137)
!137 = !{!138, !139}
!138 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq", scope: !136, file: !3, line: 101, baseType: !98, size: 64)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "xyz", scope: !136, file: !3, line: 102, baseType: !113, size: 64, offset: 64)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "nop", scope: !125, file: !3, line: 104, baseType: !46, size: 64, offset: 704)
!141 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !29, line: 13, baseType: !142)
!142 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!143 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !29, line: 16, baseType: !144)
!144 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!145 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 32)
!146 = !{!0, !147}
!147 = !DIGlobalVariableExpression(var: !148, expr: !DIExpression())
!148 = distinct !DIGlobalVariable(scope: null, file: !3, line: 1060, type: !149, isLocal: true, isDefinition: true)
!149 = !DICompositeType(tag: DW_TAG_array_type, baseType: !150, size: 296, elements: !151)
!150 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!151 = !{!152}
!152 = !DISubrange(count: 37)
!153 = !{!154, !155, !156, !157, !158, !219, !221, !222, !223, !226, !227, !228, !229, !230, !231, !232, !233, !234, !235, !240}
!154 = !DILocalVariable(name: "raw", arg: 1, scope: !2, file: !3, line: 1053, type: !6)
!155 = !DILocalVariable(name: "pos", arg: 2, scope: !2, file: !3, line: 1053, type: !7)
!156 = !DILocalVariable(name: "radius", arg: 3, scope: !2, file: !3, line: 1053, type: !14)
!157 = !DILocalVariable(name: "angle", arg: 4, scope: !2, file: !3, line: 1053, type: !14)
!158 = !DILocalVariable(name: "m", scope: !2, file: !3, line: 1053, type: !159)
!159 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !160, size: 32)
!160 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftMesh", file: !23, line: 275, baseType: !161)
!161 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftMesh", file: !23, line: 257, size: 1152, align: 128, elements: !162)
!162 = !{!163, !171, !172, !173, !174, !175, !176, !183, !184, !185, !186, !187, !188, !189, !190, !191, !211, !213, !214, !215}
!163 = !DIDerivedType(tag: DW_TAG_member, name: "mtx", scope: !161, file: !23, line: 258, baseType: !164, size: 512)
!164 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !10, line: 27, baseType: !165)
!165 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !10, line: 25, size: 512, elements: !166)
!166 = !{!167}
!167 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !165, file: !10, line: 26, baseType: !168, size: 512)
!168 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 512, elements: !169)
!169 = !{!170, !170}
!170 = !DISubrange(count: 4)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !161, file: !23, line: 259, baseType: !35, size: 8, offset: 512)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !161, file: !23, line: 259, baseType: !35, size: 8, offset: 520)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !161, file: !23, line: 259, baseType: !35, size: 8, offset: 528)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !161, file: !23, line: 259, baseType: !35, size: 8, offset: 536)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "blend", scope: !161, file: !23, line: 260, baseType: !28, size: 32, offset: 544)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !161, file: !23, line: 261, baseType: !177, size: 32, offset: 576)
!177 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !178, size: 32)
!178 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAdTex", file: !23, line: 35, baseType: !179)
!179 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAdTex", file: !23, line: 32, size: 128, elements: !180)
!180 = !{!181, !182}
!181 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !179, file: !23, line: 33, baseType: !46, size: 64)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !179, file: !23, line: 34, baseType: !46, size: 64, offset: 64)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "pad4C", scope: !161, file: !23, line: 262, baseType: !28, size: 32, offset: 608)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "uvOfs", scope: !161, file: !23, line: 263, baseType: !9, size: 128, offset: 640)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "uvScale", scope: !161, file: !23, line: 264, baseType: !56, size: 32, offset: 768)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "texBase", scope: !161, file: !23, line: 265, baseType: !28, size: 32, offset: 800)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !161, file: !23, line: 266, baseType: !28, size: 32, offset: 832)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "zOfs", scope: !161, file: !23, line: 267, baseType: !28, size: 32, offset: 864)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !161, file: !23, line: 268, baseType: !28, size: 32, offset: 896)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !161, file: !23, line: 269, baseType: !28, size: 32, offset: 928)
!191 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !161, file: !23, line: 270, baseType: !192, size: 32, offset: 960)
!192 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !193, size: 32)
!193 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftMeshData", file: !23, line: 254, baseType: !194)
!194 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftMeshData", file: !23, line: 248, size: 256, elements: !195)
!195 = !{!196, !197, !198, !199, !200}
!196 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !194, file: !23, line: 249, baseType: !28, size: 32)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "numGroups", scope: !194, file: !23, line: 250, baseType: !28, size: 32, offset: 32)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "trisOfs", scope: !194, file: !23, line: 251, baseType: !28, size: 32, offset: 64)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "vtxOfs", scope: !194, file: !23, line: 252, baseType: !28, size: 32, offset: 96)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "groups", scope: !194, file: !23, line: 253, baseType: !201, size: 128, offset: 128)
!201 = !DICompositeType(tag: DW_TAG_array_type, baseType: !202, size: 128, elements: !209)
!202 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftMeshGroup", file: !23, line: 235, baseType: !203)
!203 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftMeshGroup", file: !23, line: 230, size: 128, elements: !204)
!204 = !{!205, !206, !207, !208}
!205 = !DIDerivedType(tag: DW_TAG_member, name: "numTris", scope: !203, file: !23, line: 231, baseType: !28, size: 32)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !203, file: !23, line: 232, baseType: !28, size: 32, offset: 32)
!207 = !DIDerivedType(tag: DW_TAG_member, name: "firstTri", scope: !203, file: !23, line: 233, baseType: !28, size: 32, offset: 64)
!208 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !203, file: !23, line: 234, baseType: !28, size: 32, offset: 96)
!209 = !{!210}
!210 = !DISubrange(count: 1)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "groups", scope: !161, file: !23, line: 271, baseType: !212, size: 32, offset: 992)
!212 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !202, size: 32)
!213 = !DIDerivedType(tag: DW_TAG_member, name: "tris", scope: !161, file: !23, line: 272, baseType: !21, size: 32, offset: 1024)
!214 = !DIDerivedType(tag: DW_TAG_member, name: "verts", scope: !161, file: !23, line: 273, baseType: !37, size: 32, offset: 1056)
!215 = !DIDerivedType(tag: DW_TAG_member, name: "pad88", scope: !161, file: !23, line: 274, baseType: !216, size: 64, offset: 1088)
!216 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 64, elements: !217)
!217 = !{!218}
!218 = !DISubrange(count: 8)
!219 = !DILocalVariable(name: "lo", scope: !2, file: !3, line: 1053, type: !220)
!220 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 96, elements: !31)
!221 = !DILocalVariable(name: "hi", scope: !2, file: !3, line: 1053, type: !220)
!222 = !DILocalVariable(name: "c", scope: !2, file: !3, line: 1053, type: !220)
!223 = !DILocalVariable(name: "base", scope: !2, file: !3, line: 1053, type: !224)
!224 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 288, elements: !225)
!225 = !{!32, !32}
!226 = !DILocalVariable(name: "span", scope: !2, file: !3, line: 1053, type: !14)
!227 = !DILocalVariable(name: "k", scope: !2, file: !3, line: 1053, type: !14)
!228 = !DILocalVariable(name: "big", scope: !2, file: !3, line: 1053, type: !14)
!229 = !DILocalVariable(name: "out", scope: !2, file: !3, line: 1053, type: !164)
!230 = !DILocalVariable(name: "g", scope: !2, file: !3, line: 1053, type: !30)
!231 = !DILocalVariable(name: "t", scope: !2, file: !3, line: 1053, type: !30)
!232 = !DILocalVariable(name: "j", scope: !2, file: !3, line: 1053, type: !30)
!233 = !DILocalVariable(name: "n", scope: !2, file: !3, line: 1053, type: !30)
!234 = !DILocalVariable(name: "thin", scope: !2, file: !3, line: 1053, type: !30)
!235 = !DILocalVariable(name: "v", scope: !236, file: !3, line: 1055, type: !37)
!236 = distinct !DILexicalBlock(scope: !237, file: !3, line: 1055, column: 86)
!237 = distinct !DILexicalBlock(scope: !238, file: !3, line: 1055, column: 70)
!238 = distinct !DILexicalBlock(scope: !239, file: !3, line: 1055, column: 35)
!239 = distinct !DILexicalBlock(scope: !2, file: !3, line: 1055, column: 2)
!240 = !DILocalVariable(name: "q", scope: !241, file: !3, line: 1055, type: !14)
!241 = distinct !DILexicalBlock(scope: !242, file: !3, line: 1055, column: 179)
!242 = distinct !DILexicalBlock(scope: !236, file: !3, line: 1055, column: 163)
!243 = !{i32 7, !"Dwarf Version", i32 4}
!244 = !{i32 2, !"Debug Info Version", i32 3}
!245 = !{i32 1, !"wchar_size", i32 2}
!246 = !{i32 8, !"PIC Level", i32 2}
!247 = !{i32 7, !"uwtable", i32 2}
!248 = !{i32 1, !"MaxTLSAlign", i32 65536}
!249 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!250 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!251 = distinct !DISubprogram(name: "EftMesh_Init", scope: !3, file: !3, line: 160, type: !252, scopeLine: 160, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !256, keyInstructions: true)
!252 = !DISubroutineType(types: !253)
!253 = !{null, !254, !255}
!254 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !160, size: 64)
!255 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !193, size: 64)
!256 = !{!257, !258}
!257 = !DILocalVariable(name: "mesh", arg: 1, scope: !251, file: !3, line: 160, type: !254)
!258 = !DILocalVariable(name: "data", arg: 2, scope: !251, file: !3, line: 160, type: !255)
!259 = !DILocation(line: 0, scope: !251)
!260 = !DILocation(line: 161, column: 5, scope: !251)
!261 = !DILocation(line: 162, column: 18, scope: !251, atomGroup: 1, atomRank: 2)
!262 = !DILocation(line: 162, column: 11, scope: !251)
!263 = !DILocation(line: 162, column: 16, scope: !251, atomGroup: 1, atomRank: 1)
!264 = !DILocation(line: 163, column: 26, scope: !251)
!265 = !DILocation(line: 163, column: 20, scope: !251, atomGroup: 2, atomRank: 2)
!266 = !DILocation(line: 163, column: 11, scope: !251)
!267 = !DILocation(line: 163, column: 18, scope: !251, atomGroup: 2, atomRank: 1)
!268 = !DILocation(line: 164, column: 84, scope: !251)
!269 = !DILocation(line: 164, column: 76, scope: !251, atomGroup: 3, atomRank: 2)
!270 = !DILocation(line: 164, column: 11, scope: !251)
!271 = !DILocation(line: 164, column: 16, scope: !251, atomGroup: 3, atomRank: 1)
!272 = !DILocation(line: 165, column: 85, scope: !251)
!273 = !DILocation(line: 165, column: 77, scope: !251, atomGroup: 4, atomRank: 2)
!274 = !DILocation(line: 165, column: 11, scope: !251)
!275 = !DILocation(line: 165, column: 17, scope: !251, atomGroup: 4, atomRank: 1)
!276 = !DILocation(line: 166, column: 11, scope: !251)
!277 = !DILocation(line: 166, column: 13, scope: !251, atomGroup: 5, atomRank: 1)
!278 = !DILocation(line: 167, column: 11, scope: !251)
!279 = !DILocation(line: 167, column: 13, scope: !251, atomGroup: 6, atomRank: 1)
!280 = !DILocation(line: 168, column: 11, scope: !251)
!281 = !DILocation(line: 168, column: 13, scope: !251, atomGroup: 7, atomRank: 1)
!282 = !DILocation(line: 169, column: 11, scope: !251)
!283 = !DILocation(line: 169, column: 13, scope: !251, atomGroup: 8, atomRank: 1)
!284 = !DILocation(line: 170, column: 11, scope: !251)
!285 = !DILocation(line: 170, column: 19, scope: !251, atomGroup: 9, atomRank: 1)
!286 = !DILocation(line: 171, column: 11, scope: !251)
!287 = !DILocation(line: 171, column: 16, scope: !251, atomGroup: 10, atomRank: 1)
!288 = !DILocation(line: 172, column: 11, scope: !251)
!289 = !DILocation(line: 172, column: 17, scope: !251, atomGroup: 11, atomRank: 1)
!290 = !DILocation(line: 173, column: 5, scope: !251)
!291 = !DILocation(line: 174, column: 1, scope: !251, atomGroup: 12, atomRank: 1)
!292 = !DISubprogram(name: "memset", scope: !3, file: !3, line: 115, type: !293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!293 = !DISubroutineType(types: !294)
!294 = !{!6, !6, !28, !48}
!295 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !3, file: !3, line: 119, type: !296, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!296 = !DISubroutineType(types: !297)
!297 = !{null, !298}
!298 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !164, size: 64)
!299 = distinct !DISubprogram(name: "EftMesh_SetTex", scope: !3, file: !3, line: 177, type: !300, scopeLine: 177, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !303, keyInstructions: true)
!300 = !DISubroutineType(types: !301)
!301 = !{null, !254, !302}
!302 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !178, size: 64)
!303 = !{!304, !305}
!304 = !DILocalVariable(name: "mesh", arg: 1, scope: !299, file: !3, line: 177, type: !254)
!305 = !DILocalVariable(name: "tex", arg: 2, scope: !299, file: !3, line: 177, type: !302)
!306 = !DILocation(line: 0, scope: !299)
!307 = !DILocation(line: 178, column: 17, scope: !299, atomGroup: 1, atomRank: 2)
!308 = !DILocation(line: 178, column: 11, scope: !299)
!309 = !DILocation(line: 178, column: 15, scope: !299, atomGroup: 1, atomRank: 1)
!310 = !DILocation(line: 179, column: 1, scope: !299, atomGroup: 2, atomRank: 1)
!311 = distinct !DISubprogram(name: "EftMesh_SetMtx", scope: !3, file: !3, line: 182, type: !312, scopeLine: 182, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !314, keyInstructions: true)
!312 = !DISubroutineType(types: !313)
!313 = !{null, !254, !298}
!314 = !{!315, !316}
!315 = !DILocalVariable(name: "mesh", arg: 1, scope: !311, file: !3, line: 182, type: !254)
!316 = !DILocalVariable(name: "m", arg: 2, scope: !311, file: !3, line: 182, type: !298)
!317 = !DILocation(line: 0, scope: !311)
!318 = !DILocation(line: 183, column: 5, scope: !311)
!319 = !DILocation(line: 184, column: 1, scope: !311, atomGroup: 1, atomRank: 1)
!320 = !DISubprogram(name: "Mtx_Copy", scope: !3, file: !3, line: 121, type: !321, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!321 = !DISubroutineType(types: !322)
!322 = !{null, !298, !298}
!323 = distinct !DISubprogram(name: "EftMesh_Copy", scope: !3, file: !3, line: 187, type: !324, scopeLine: 187, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !326, keyInstructions: true)
!324 = !DISubroutineType(types: !325)
!325 = !{null, !254, !254}
!326 = !{!327, !328}
!327 = !DILocalVariable(name: "dst", arg: 1, scope: !323, file: !3, line: 187, type: !254)
!328 = !DILocalVariable(name: "src", arg: 2, scope: !323, file: !3, line: 187, type: !254)
!329 = !DILocation(line: 0, scope: !323)
!330 = !DILocation(line: 188, column: 12, scope: !323, atomGroup: 1, atomRank: 1)
!331 = !DILocation(line: 189, column: 1, scope: !323, atomGroup: 2, atomRank: 1)
!332 = distinct !DISubprogram(name: "EftMesh_SetLayer", scope: !3, file: !3, line: 193, type: !333, scopeLine: 193, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !335, keyInstructions: true)
!333 = !DISubroutineType(types: !334)
!334 = !{null, !254, !28}
!335 = !{!336, !337}
!336 = !DILocalVariable(name: "mesh", arg: 1, scope: !332, file: !3, line: 193, type: !254)
!337 = !DILocalVariable(name: "blend", arg: 2, scope: !332, file: !3, line: 193, type: !28)
!338 = !DILocation(line: 0, scope: !332)
!339 = !DILocation(line: 194, column: 11, scope: !332)
!340 = !DILocation(line: 194, column: 17, scope: !332, atomGroup: 1, atomRank: 1)
!341 = !DILocation(line: 195, column: 1, scope: !332, atomGroup: 2, atomRank: 1)
!342 = distinct !DISubprogram(name: "EftMesh_SetTexBase", scope: !3, file: !3, line: 198, type: !333, scopeLine: 198, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !343, keyInstructions: true)
!343 = !{!344, !345}
!344 = !DILocalVariable(name: "mesh", arg: 1, scope: !342, file: !3, line: 198, type: !254)
!345 = !DILocalVariable(name: "base", arg: 2, scope: !342, file: !3, line: 198, type: !28)
!346 = !DILocation(line: 0, scope: !342)
!347 = !DILocation(line: 199, column: 11, scope: !342)
!348 = !DILocation(line: 199, column: 19, scope: !342, atomGroup: 1, atomRank: 1)
!349 = !DILocation(line: 200, column: 1, scope: !342, atomGroup: 2, atomRank: 1)
!350 = distinct !DISubprogram(name: "EftMesh_SetClip", scope: !3, file: !3, line: 203, type: !333, scopeLine: 203, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !351, keyInstructions: true)
!351 = !{!352, !353}
!352 = !DILocalVariable(name: "mesh", arg: 1, scope: !350, file: !3, line: 203, type: !254)
!353 = !DILocalVariable(name: "on", arg: 2, scope: !350, file: !3, line: 203, type: !28)
!354 = !DILocation(line: 0, scope: !350)
!355 = !DILocation(line: 204, column: 11, scope: !350)
!356 = !DILocation(line: 204, column: 17, scope: !350)
!357 = !DILocation(line: 204, column: 17, scope: !350, atomGroup: 1, atomRank: 2)
!358 = !DILocation(line: 205, column: 9, scope: !359, atomGroup: 2, atomRank: 2)
!359 = distinct !DILexicalBlock(scope: !350, file: !3, line: 205, column: 9)
!360 = !DILocation(line: 205, column: 9, scope: !359, atomGroup: 2, atomRank: 1)
!361 = !DILocation(line: 208, column: 1, scope: !350, atomGroup: 4, atomRank: 1)
!362 = distinct !DISubprogram(name: "EftMesh_SetRepeat", scope: !3, file: !3, line: 211, type: !333, scopeLine: 211, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !363, keyInstructions: true)
!363 = !{!364, !365}
!364 = !DILocalVariable(name: "mesh", arg: 1, scope: !362, file: !3, line: 211, type: !254)
!365 = !DILocalVariable(name: "on", arg: 2, scope: !362, file: !3, line: 211, type: !28)
!366 = !DILocation(line: 0, scope: !362)
!367 = !DILocation(line: 212, column: 11, scope: !362)
!368 = !DILocation(line: 212, column: 17, scope: !362)
!369 = !DILocation(line: 212, column: 17, scope: !362, atomGroup: 1, atomRank: 2)
!370 = !DILocation(line: 213, column: 9, scope: !371, atomGroup: 2, atomRank: 2)
!371 = distinct !DILexicalBlock(scope: !362, file: !3, line: 213, column: 9)
!372 = !DILocation(line: 213, column: 9, scope: !371, atomGroup: 2, atomRank: 1)
!373 = !DILocation(line: 216, column: 1, scope: !362, atomGroup: 4, atomRank: 1)
!374 = distinct !DISubprogram(name: "EftMesh_SetFlag2", scope: !3, file: !3, line: 219, type: !333, scopeLine: 219, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !375, keyInstructions: true)
!375 = !{!376, !377}
!376 = !DILocalVariable(name: "mesh", arg: 1, scope: !374, file: !3, line: 219, type: !254)
!377 = !DILocalVariable(name: "on", arg: 2, scope: !374, file: !3, line: 219, type: !28)
!378 = !DILocation(line: 0, scope: !374)
!379 = !DILocation(line: 220, column: 11, scope: !374)
!380 = !DILocation(line: 220, column: 17, scope: !374)
!381 = !DILocation(line: 220, column: 17, scope: !374, atomGroup: 1, atomRank: 2)
!382 = !DILocation(line: 221, column: 9, scope: !383, atomGroup: 2, atomRank: 2)
!383 = distinct !DILexicalBlock(scope: !374, file: !3, line: 221, column: 9)
!384 = !DILocation(line: 221, column: 9, scope: !383, atomGroup: 2, atomRank: 1)
!385 = !DILocation(line: 224, column: 1, scope: !374, atomGroup: 4, atomRank: 1)
!386 = distinct !DISubprogram(name: "EftMesh_SetZFlip", scope: !3, file: !3, line: 227, type: !333, scopeLine: 227, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !387, keyInstructions: true)
!387 = !{!388, !389}
!388 = !DILocalVariable(name: "mesh", arg: 1, scope: !386, file: !3, line: 227, type: !254)
!389 = !DILocalVariable(name: "on", arg: 2, scope: !386, file: !3, line: 227, type: !28)
!390 = !DILocation(line: 0, scope: !386)
!391 = !DILocation(line: 228, column: 11, scope: !386)
!392 = !DILocation(line: 228, column: 17, scope: !386)
!393 = !DILocation(line: 228, column: 17, scope: !386, atomGroup: 1, atomRank: 2)
!394 = !DILocation(line: 229, column: 9, scope: !395, atomGroup: 2, atomRank: 2)
!395 = distinct !DILexicalBlock(scope: !386, file: !3, line: 229, column: 9)
!396 = !DILocation(line: 229, column: 9, scope: !395, atomGroup: 2, atomRank: 1)
!397 = !DILocation(line: 232, column: 1, scope: !386, atomGroup: 4, atomRank: 1)
!398 = distinct !DISubprogram(name: "EftMesh_SetZOfs", scope: !3, file: !3, line: 235, type: !333, scopeLine: 235, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !399, keyInstructions: true)
!399 = !{!400, !401}
!400 = !DILocalVariable(name: "mesh", arg: 1, scope: !398, file: !3, line: 235, type: !254)
!401 = !DILocalVariable(name: "ofs", arg: 2, scope: !398, file: !3, line: 235, type: !28)
!402 = !DILocation(line: 0, scope: !398)
!403 = !DILocation(line: 236, column: 11, scope: !398)
!404 = !DILocation(line: 236, column: 16, scope: !398, atomGroup: 1, atomRank: 1)
!405 = !DILocation(line: 237, column: 1, scope: !398, atomGroup: 2, atomRank: 1)
!406 = distinct !DISubprogram(name: "EftMesh_SetUvOfs", scope: !3, file: !3, line: 240, type: !407, scopeLine: 240, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !409, keyInstructions: true)
!407 = !DISubroutineType(types: !408)
!408 = !{null, !254, !56, !56}
!409 = !{!410, !411, !412}
!410 = !DILocalVariable(name: "mesh", arg: 1, scope: !406, file: !3, line: 240, type: !254)
!411 = !DILocalVariable(name: "u", arg: 2, scope: !406, file: !3, line: 240, type: !56)
!412 = !DILocalVariable(name: "v", arg: 3, scope: !406, file: !3, line: 240, type: !56)
!413 = !DILocation(line: 0, scope: !406)
!414 = !DILocation(line: 241, column: 11, scope: !406)
!415 = !DILocation(line: 241, column: 19, scope: !406, atomGroup: 1, atomRank: 1)
!416 = !DILocation(line: 242, column: 17, scope: !406)
!417 = !DILocation(line: 242, column: 19, scope: !406, atomGroup: 2, atomRank: 1)
!418 = !DILocation(line: 243, column: 17, scope: !406)
!419 = !DILocation(line: 243, column: 19, scope: !406, atomGroup: 3, atomRank: 1)
!420 = !DILocation(line: 244, column: 17, scope: !406)
!421 = !DILocation(line: 244, column: 19, scope: !406, atomGroup: 4, atomRank: 1)
!422 = !DILocation(line: 245, column: 1, scope: !406, atomGroup: 5, atomRank: 1)
!423 = distinct !DISubprogram(name: "EftMesh_SetUvScale", scope: !3, file: !3, line: 248, type: !424, scopeLine: 248, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !426, keyInstructions: true)
!424 = !DISubroutineType(types: !425)
!425 = !{null, !254, !56}
!426 = !{!427, !428}
!427 = !DILocalVariable(name: "mesh", arg: 1, scope: !423, file: !3, line: 248, type: !254)
!428 = !DILocalVariable(name: "scale", arg: 2, scope: !423, file: !3, line: 248, type: !56)
!429 = !DILocation(line: 0, scope: !423)
!430 = !DILocation(line: 249, column: 11, scope: !423)
!431 = !DILocation(line: 249, column: 19, scope: !423, atomGroup: 1, atomRank: 1)
!432 = !DILocation(line: 250, column: 1, scope: !423, atomGroup: 2, atomRank: 1)
!433 = distinct !DISubprogram(name: "EftMesh_SetColor", scope: !3, file: !3, line: 253, type: !434, scopeLine: 253, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !436, keyInstructions: true)
!434 = !DISubroutineType(types: !435)
!435 = !{null, !254, !35, !35, !35, !35}
!436 = !{!437, !438, !439, !440, !441}
!437 = !DILocalVariable(name: "mesh", arg: 1, scope: !433, file: !3, line: 253, type: !254)
!438 = !DILocalVariable(name: "r", arg: 2, scope: !433, file: !3, line: 253, type: !35)
!439 = !DILocalVariable(name: "g", arg: 3, scope: !433, file: !3, line: 253, type: !35)
!440 = !DILocalVariable(name: "b", arg: 4, scope: !433, file: !3, line: 253, type: !35)
!441 = !DILocalVariable(name: "a", arg: 5, scope: !433, file: !3, line: 253, type: !35)
!442 = !DILocation(line: 0, scope: !433)
!443 = !DILocation(line: 254, column: 11, scope: !433)
!444 = !DILocation(line: 254, column: 13, scope: !433, atomGroup: 1, atomRank: 1)
!445 = !DILocation(line: 255, column: 11, scope: !433)
!446 = !DILocation(line: 255, column: 13, scope: !433, atomGroup: 2, atomRank: 1)
!447 = !DILocation(line: 256, column: 11, scope: !433)
!448 = !DILocation(line: 256, column: 13, scope: !433, atomGroup: 3, atomRank: 1)
!449 = !DILocation(line: 257, column: 11, scope: !433)
!450 = !DILocation(line: 257, column: 13, scope: !433, atomGroup: 4, atomRank: 1)
!451 = !DILocation(line: 258, column: 1, scope: !433, atomGroup: 5, atomRank: 1)
!452 = distinct !DISubprogram(name: "EftMesh_SetOwner", scope: !3, file: !3, line: 261, type: !453, scopeLine: 261, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !455, keyInstructions: true)
!453 = !DISubroutineType(types: !454)
!454 = !{null, !254, !28, !28}
!455 = !{!456, !457, !458}
!456 = !DILocalVariable(name: "mesh", arg: 1, scope: !452, file: !3, line: 261, type: !254)
!457 = !DILocalVariable(name: "objId", arg: 2, scope: !452, file: !3, line: 261, type: !28)
!458 = !DILocalVariable(name: "type", arg: 3, scope: !452, file: !3, line: 261, type: !28)
!459 = !DILocation(line: 0, scope: !452)
!460 = !DILocation(line: 262, column: 11, scope: !452)
!461 = !DILocation(line: 262, column: 17, scope: !452, atomGroup: 1, atomRank: 1)
!462 = !DILocation(line: 263, column: 11, scope: !452)
!463 = !DILocation(line: 263, column: 16, scope: !452, atomGroup: 2, atomRank: 1)
!464 = !DILocation(line: 264, column: 1, scope: !452, atomGroup: 3, atomRank: 1)
!465 = distinct !DISubprogram(name: "EftMesh_Draw", scope: !3, file: !3, line: 267, type: !466, scopeLine: 267, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !468, keyInstructions: true)
!466 = !DISubroutineType(types: !467)
!467 = !{null, !254}
!468 = !{!469}
!469 = !DILocalVariable(name: "mesh", arg: 1, scope: !465, file: !3, line: 267, type: !254)
!470 = !DILocation(line: 0, scope: !465)
!471 = !DILocation(line: 268, column: 15, scope: !472)
!472 = distinct !DILexicalBlock(scope: !465, file: !3, line: 268, column: 9)
!473 = !DILocation(line: 268, column: 20, scope: !472, atomGroup: 1, atomRank: 2)
!474 = !DILocation(line: 268, column: 25, scope: !472, atomGroup: 1, atomRank: 1)
!475 = !DILocation(line: 268, column: 58, scope: !472)
!476 = !DILocation(line: 268, column: 28, scope: !472)
!477 = !DILocation(line: 268, column: 28, scope: !472, atomGroup: 2, atomRank: 2)
!478 = !DILocation(line: 268, column: 25, scope: !472, atomGroup: 2, atomRank: 1)
!479 = !DILocation(line: 271, column: 15, scope: !480)
!480 = distinct !DILexicalBlock(scope: !465, file: !3, line: 271, column: 9)
!481 = !DILocation(line: 271, column: 21, scope: !480)
!482 = !DILocation(line: 271, column: 21, scope: !480, atomGroup: 4, atomRank: 2)
!483 = !DILocation(line: 271, column: 21, scope: !480, atomGroup: 4, atomRank: 1)
!484 = !DILocation(line: 272, column: 9, scope: !485)
!485 = distinct !DILexicalBlock(scope: !480, file: !3, line: 271, column: 26)
!486 = !DILocation(line: 273, column: 5, scope: !485)
!487 = !DILocation(line: 274, column: 9, scope: !488)
!488 = distinct !DILexicalBlock(scope: !480, file: !3, line: 273, column: 12)
!489 = !DILocation(line: 276, column: 1, scope: !465, atomGroup: 5, atomRank: 1)
!490 = !DISubprogram(name: "BtlScene_IsEffectHidden", scope: !3, file: !3, line: 130, type: !491, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!491 = !DISubroutineType(types: !492)
!492 = !{!28, !28, !28}
!493 = distinct !DISubprogram(name: "EftMesh_DrawClip", scope: !3, file: !3, line: 291, type: !466, scopeLine: 291, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !494, keyInstructions: true)
!494 = !{!495, !496, !506, !507, !508, !509, !510, !511, !512, !513, !514, !515, !516, !517, !518, !519, !520, !521, !522, !523, !524, !525, !526}
!495 = !DILocalVariable(name: "mesh", arg: 1, scope: !493, file: !3, line: 291, type: !254)
!496 = !DILocalVariable(name: "v", scope: !493, file: !3, line: 292, type: !497)
!497 = !DICompositeType(tag: DW_TAG_array_type, baseType: !498, size: 3456, elements: !504)
!498 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftMeshOut", file: !3, line: 144, baseType: !499)
!499 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftMeshOut", file: !3, line: 140, size: 384, elements: !500)
!500 = !{!501, !502, !503}
!501 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !499, file: !3, line: 141, baseType: !9, size: 128)
!502 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !499, file: !3, line: 142, baseType: !9, size: 128, offset: 128)
!503 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !499, file: !3, line: 143, baseType: !9, size: 128, offset: 256)
!504 = !{!505}
!505 = !DISubrange(count: 9)
!506 = !DILocalVariable(name: "color", scope: !493, file: !3, line: 293, type: !52)
!507 = !DILocalVariable(name: "ofs", scope: !493, file: !3, line: 294, type: !52)
!508 = !DILocalVariable(name: "tris", scope: !493, file: !3, line: 295, type: !21)
!509 = !DILocalVariable(name: "tex", scope: !493, file: !3, line: 296, type: !177)
!510 = !DILocalVariable(name: "blend", scope: !493, file: !3, line: 297, type: !28)
!511 = !DILocalVariable(name: "zOfs", scope: !493, file: !3, line: 298, type: !28)
!512 = !DILocalVariable(name: "flag1", scope: !493, file: !3, line: 299, type: !28)
!513 = !DILocalVariable(name: "flag2", scope: !493, file: !3, line: 300, type: !28)
!514 = !DILocalVariable(name: "zflip", scope: !493, file: !3, line: 301, type: !28)
!515 = !DILocalVariable(name: "tex0", scope: !493, file: !3, line: 302, type: !46)
!516 = !DILocalVariable(name: "n", scope: !493, file: !3, line: 303, type: !28)
!517 = !DILocalVariable(name: "g", scope: !493, file: !3, line: 304, type: !28)
!518 = !DILocalVariable(name: "i", scope: !493, file: !3, line: 305, type: !28)
!519 = !DILocalVariable(name: "group", scope: !493, file: !3, line: 306, type: !212)
!520 = !DILocalVariable(name: "verts", scope: !493, file: !3, line: 307, type: !37)
!521 = !DILocalVariable(name: "tri", scope: !493, file: !3, line: 308, type: !21)
!522 = !DILocalVariable(name: "a", scope: !493, file: !3, line: 309, type: !37)
!523 = !DILocalVariable(name: "b", scope: !493, file: !3, line: 310, type: !37)
!524 = !DILocalVariable(name: "c", scope: !493, file: !3, line: 311, type: !37)
!525 = !DILocalVariable(name: "hasTex", scope: !493, file: !3, line: 312, type: !28)
!526 = !DILocalVariable(name: "scale", scope: !493, file: !3, line: 313, type: !56)
!527 = distinct !DIAssignID()
!528 = !DILocation(line: 0, scope: !493)
!529 = distinct !DIAssignID()
!530 = distinct !DIAssignID()
!531 = !DILocation(line: 292, column: 5, scope: !493)
!532 = !DILocation(line: 293, column: 5, scope: !493)
!533 = !DILocation(line: 294, column: 5, scope: !493)
!534 = !DILocation(line: 315, column: 21, scope: !493)
!535 = !DILocation(line: 315, column: 15, scope: !493)
!536 = !DILocation(line: 315, column: 23, scope: !493, atomGroup: 2, atomRank: 2)
!537 = !DILocation(line: 315, column: 13, scope: !493, atomGroup: 2, atomRank: 1)
!538 = distinct !DIAssignID()
!539 = !DILocation(line: 316, column: 21, scope: !493)
!540 = !DILocation(line: 316, column: 15, scope: !493)
!541 = !DILocation(line: 316, column: 23, scope: !493, atomGroup: 3, atomRank: 2)
!542 = !DILocation(line: 316, column: 11, scope: !493)
!543 = !DILocation(line: 316, column: 13, scope: !493, atomGroup: 3, atomRank: 1)
!544 = distinct !DIAssignID()
!545 = !DILocation(line: 317, column: 21, scope: !493)
!546 = !DILocation(line: 317, column: 15, scope: !493)
!547 = !DILocation(line: 317, column: 23, scope: !493, atomGroup: 4, atomRank: 2)
!548 = !DILocation(line: 317, column: 11, scope: !493)
!549 = !DILocation(line: 317, column: 13, scope: !493, atomGroup: 4, atomRank: 1)
!550 = distinct !DIAssignID()
!551 = !DILocation(line: 318, column: 21, scope: !493)
!552 = !DILocation(line: 318, column: 15, scope: !493)
!553 = !DILocation(line: 318, column: 23, scope: !493, atomGroup: 5, atomRank: 2)
!554 = !DILocation(line: 318, column: 11, scope: !493)
!555 = !DILocation(line: 318, column: 13, scope: !493, atomGroup: 5, atomRank: 1)
!556 = distinct !DIAssignID()
!557 = !DILocation(line: 319, column: 19, scope: !493)
!558 = !DILocation(line: 319, column: 25, scope: !493, atomGroup: 6, atomRank: 2)
!559 = !DILocation(line: 319, column: 11, scope: !493, atomGroup: 6, atomRank: 1)
!560 = distinct !DIAssignID()
!561 = !DILocation(line: 320, column: 25, scope: !493)
!562 = !DILocation(line: 320, column: 25, scope: !493, atomGroup: 7, atomRank: 2)
!563 = !DILocation(line: 320, column: 9, scope: !493)
!564 = !DILocation(line: 320, column: 11, scope: !493, atomGroup: 7, atomRank: 1)
!565 = distinct !DIAssignID()
!566 = !DILocation(line: 321, column: 9, scope: !493)
!567 = !DILocation(line: 321, column: 11, scope: !493, atomGroup: 8, atomRank: 1)
!568 = distinct !DIAssignID()
!569 = !DILocation(line: 322, column: 9, scope: !493)
!570 = !DILocation(line: 322, column: 11, scope: !493, atomGroup: 9, atomRank: 1)
!571 = distinct !DIAssignID()
!572 = !DILocation(line: 324, column: 15, scope: !573)
!573 = distinct !DILexicalBlock(scope: !493, file: !3, line: 324, column: 9)
!574 = !DILocation(line: 324, column: 21, scope: !573)
!575 = !DILocation(line: 327, column: 26, scope: !493)
!576 = !DILocation(line: 327, column: 32, scope: !493, atomGroup: 13, atomRank: 2)
!577 = !DILocation(line: 328, column: 26, scope: !493)
!578 = !DILocation(line: 328, column: 32, scope: !493, atomGroup: 14, atomRank: 2)
!579 = !DILocation(line: 329, column: 15, scope: !493)
!580 = !DILocation(line: 329, column: 21, scope: !493)
!581 = !DILocation(line: 329, column: 21, scope: !493, atomGroup: 15, atomRank: 2)
!582 = !DILocation(line: 330, column: 19, scope: !493)
!583 = !DILocation(line: 330, column: 19, scope: !493, atomGroup: 16, atomRank: 2)
!584 = !DILocation(line: 331, column: 18, scope: !493)
!585 = !DILocation(line: 331, column: 18, scope: !493, atomGroup: 17, atomRank: 2)
!586 = !DILocation(line: 332, column: 19, scope: !493)
!587 = !DILocation(line: 332, column: 19, scope: !493, atomGroup: 18, atomRank: 2)
!588 = !DILocation(line: 333, column: 17, scope: !493)
!589 = !DILocation(line: 333, column: 17, scope: !493, atomGroup: 19, atomRank: 2)
!590 = !DILocation(line: 334, column: 19, scope: !493)
!591 = !DILocation(line: 334, column: 19, scope: !493, atomGroup: 20, atomRank: 2)
!592 = !DILocation(line: 335, column: 18, scope: !493)
!593 = !DILocation(line: 335, column: 18, scope: !493, atomGroup: 21, atomRank: 2)
!594 = !DILocation(line: 336, column: 19, scope: !493)
!595 = !DILocation(line: 336, column: 19, scope: !493, atomGroup: 22, atomRank: 2)
!596 = !DILocation(line: 337, column: 5, scope: !493)
!597 = !DILocation(line: 338, column: 21, scope: !493)
!598 = !DILocation(line: 338, column: 34, scope: !493)
!599 = !DILocation(line: 338, column: 20, scope: !493)
!600 = !DILocation(line: 338, column: 5, scope: !493)
!601 = !DILocation(line: 339, column: 19, scope: !602, atomGroup: 164, atomRank: 1)
!602 = distinct !DILexicalBlock(scope: !493, file: !3, line: 339, column: 5)
!603 = !DILocation(line: 339, column: 5, scope: !493, atomGroup: 165, atomRank: 1)
!604 = !DILocation(line: 341, column: 32, scope: !605)
!605 = distinct !DILexicalBlock(scope: !606, file: !3, line: 341, column: 9)
!606 = distinct !DILexicalBlock(scope: !602, file: !3, line: 339, column: 29)
!607 = !DILocation(line: 341, column: 23, scope: !605, atomGroup: 162, atomRank: 1)
!608 = !DILocation(line: 341, column: 9, scope: !606, atomGroup: 163, atomRank: 1)
!609 = !DILocation(line: 340, column: 28, scope: !606)
!610 = !DILocation(line: 340, column: 16, scope: !606, atomGroup: 26, atomRank: 2)
!611 = !DILocation(line: 341, column: 9, scope: !606)
!612 = !DILocation(line: 342, column: 24, scope: !613)
!613 = distinct !DILexicalBlock(scope: !605, file: !3, line: 341, column: 46)
!614 = !DILocation(line: 342, column: 18, scope: !613, atomGroup: 30, atomRank: 2)
!615 = !DILocation(line: 343, column: 24, scope: !613)
!616 = !DILocation(line: 343, column: 18, scope: !613, atomGroup: 31, atomRank: 2)
!617 = !DILocation(line: 344, column: 24, scope: !613)
!618 = !DILocation(line: 344, column: 18, scope: !613, atomGroup: 32, atomRank: 2)
!619 = !DILocation(line: 345, column: 48, scope: !613)
!620 = !DILocation(line: 345, column: 13, scope: !613)
!621 = !DILocation(line: 346, column: 48, scope: !613)
!622 = !DILocation(line: 346, column: 13, scope: !613)
!623 = !DILocation(line: 347, column: 48, scope: !613)
!624 = !DILocation(line: 347, column: 13, scope: !613)
!625 = !DILocation(line: 348, column: 38, scope: !613)
!626 = !DILocation(line: 348, column: 34, scope: !613)
!627 = !DILocation(line: 348, column: 13, scope: !613)
!628 = !DILocation(line: 349, column: 38, scope: !613)
!629 = !DILocation(line: 349, column: 34, scope: !613)
!630 = !DILocation(line: 349, column: 13, scope: !613)
!631 = !DILocation(line: 350, column: 38, scope: !613)
!632 = !DILocation(line: 350, column: 34, scope: !613)
!633 = !DILocation(line: 350, column: 13, scope: !613)
!634 = !DILocation(line: 351, column: 13, scope: !613)
!635 = !DILocation(line: 352, column: 13, scope: !613)
!636 = !DILocation(line: 353, column: 13, scope: !613)
!637 = !DILocation(line: 354, column: 39, scope: !613)
!638 = !DILocation(line: 354, column: 35, scope: !613)
!639 = !DILocation(line: 354, column: 13, scope: !613)
!640 = !DILocation(line: 355, column: 39, scope: !613)
!641 = !DILocation(line: 355, column: 35, scope: !613)
!642 = !DILocation(line: 355, column: 13, scope: !613)
!643 = !DILocation(line: 356, column: 39, scope: !613)
!644 = !DILocation(line: 356, column: 35, scope: !613)
!645 = !DILocation(line: 356, column: 13, scope: !613)
!646 = !DILocation(line: 358, column: 22, scope: !647)
!647 = distinct !DILexicalBlock(scope: !613, file: !3, line: 358, column: 17)
!648 = !DILocation(line: 358, column: 26, scope: !647, atomGroup: 34, atomRank: 2)
!649 = !DILocation(line: 358, column: 31, scope: !647, atomGroup: 34, atomRank: 1)
!650 = !DILocation(line: 359, column: 96, scope: !651)
!651 = distinct !DILexicalBlock(scope: !647, file: !3, line: 358, column: 44)
!652 = !DILocation(line: 359, column: 88, scope: !651)
!653 = !DILocation(line: 359, column: 105, scope: !651)
!654 = !DILocation(line: 359, column: 24, scope: !651)
!655 = !DILocation(line: 359, column: 24, scope: !651, atomGroup: 36, atomRank: 2)
!656 = !DILocation(line: 361, column: 13, scope: !651)
!657 = !DILocation(line: 0, scope: !613)
!658 = !DILocation(line: 362, column: 16, scope: !613, atomGroup: 38, atomRank: 2)
!659 = !DILocation(line: 363, column: 23, scope: !613, atomGroup: 39, atomRank: 1)
!660 = distinct !DIAssignID()
!661 = !DILocation(line: 364, column: 23, scope: !613, atomGroup: 40, atomRank: 1)
!662 = distinct !DIAssignID()
!663 = !DILocation(line: 365, column: 23, scope: !613, atomGroup: 41, atomRank: 1)
!664 = distinct !DIAssignID()
!665 = !DILocation(line: 366, column: 23, scope: !613, atomGroup: 42, atomRank: 1)
!666 = distinct !DIAssignID()
!667 = !DILocation(line: 367, column: 23, scope: !613, atomGroup: 43, atomRank: 1)
!668 = distinct !DIAssignID()
!669 = !DILocation(line: 368, column: 23, scope: !613, atomGroup: 44, atomRank: 1)
!670 = distinct !DIAssignID()
!671 = !DILocation(line: 369, column: 13, scope: !613)
!672 = !DILocation(line: 341, column: 42, scope: !605, atomGroup: 45, atomRank: 2)
!673 = !DILocation(line: 341, column: 23, scope: !605, atomGroup: 28, atomRank: 1)
!674 = !DILocation(line: 341, column: 9, scope: !606, atomGroup: 29, atomRank: 1)
!675 = distinct !{!675, !611, !676}
!676 = !DILocation(line: 370, column: 9, scope: !606)
!677 = !DILocation(line: 371, column: 14, scope: !606, atomGroup: 47, atomRank: 2)
!678 = !DILocation(line: 339, column: 25, scope: !602, atomGroup: 48, atomRank: 2)
!679 = !DILocation(line: 339, column: 19, scope: !602, atomGroup: 24, atomRank: 1)
!680 = !DILocation(line: 339, column: 5, scope: !493, atomGroup: 25, atomRank: 1)
!681 = distinct !{!681, !682, !683}
!682 = !DILocation(line: 339, column: 5, scope: !493)
!683 = !DILocation(line: 372, column: 5, scope: !493)
!684 = !DILocation(line: 373, column: 5, scope: !493)
!685 = !DILocation(line: 374, column: 1, scope: !493)
!686 = !DILocation(line: 374, column: 1, scope: !493, atomGroup: 50, atomRank: 1)
!687 = distinct !DISubprogram(name: "EftMesh_DrawPlain", scope: !3, file: !3, line: 446, type: !466, scopeLine: 446, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !688, keyInstructions: true)
!688 = !{!689, !690, !699, !701, !702, !703, !704, !705, !706, !707, !708, !709, !710, !711, !712, !713, !714, !715, !716, !717, !718, !719, !720, !721, !722, !723, !724, !725}
!689 = !DILocalVariable(name: "mesh", arg: 1, scope: !687, file: !3, line: 446, type: !254)
!690 = !DILocalVariable(name: "scr", scope: !687, file: !3, line: 447, type: !691)
!691 = !DICompositeType(tag: DW_TAG_array_type, baseType: !692, size: 384, align: 128, elements: !31)
!692 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAdScr", file: !23, line: 40, baseType: !693)
!693 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAdScr", file: !23, line: 38, size: 128, align: 128, elements: !694)
!694 = !{!695, !696, !697, !698}
!695 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !693, file: !23, line: 39, baseType: !28, size: 32)
!696 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !693, file: !23, line: 39, baseType: !28, size: 32, offset: 32)
!697 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !693, file: !23, line: 39, baseType: !28, size: 32, offset: 64)
!698 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !693, file: !23, line: 39, baseType: !28, size: 32, offset: 96)
!699 = !DILocalVariable(name: "col", scope: !687, file: !3, line: 448, type: !700)
!700 = !DICompositeType(tag: DW_TAG_array_type, baseType: !52, size: 384, align: 128, elements: !31)
!701 = !DILocalVariable(name: "color", scope: !687, file: !3, line: 449, type: !52)
!702 = !DILocalVariable(name: "pos", scope: !687, file: !3, line: 450, type: !700)
!703 = !DILocalVariable(name: "uv", scope: !687, file: !3, line: 451, type: !700)
!704 = !DILocalVariable(name: "stq", scope: !687, file: !3, line: 452, type: !700)
!705 = !DILocalVariable(name: "ofs", scope: !687, file: !3, line: 453, type: !52)
!706 = !DILocalVariable(name: "tris", scope: !687, file: !3, line: 454, type: !21)
!707 = !DILocalVariable(name: "tex", scope: !687, file: !3, line: 455, type: !177)
!708 = !DILocalVariable(name: "blend", scope: !687, file: !3, line: 456, type: !28)
!709 = !DILocalVariable(name: "zOfs", scope: !687, file: !3, line: 457, type: !28)
!710 = !DILocalVariable(name: "flag1", scope: !687, file: !3, line: 458, type: !28)
!711 = !DILocalVariable(name: "flag2", scope: !687, file: !3, line: 459, type: !28)
!712 = !DILocalVariable(name: "zflip", scope: !687, file: !3, line: 460, type: !28)
!713 = !DILocalVariable(name: "tex0", scope: !687, file: !3, line: 461, type: !46)
!714 = !DILocalVariable(name: "n", scope: !687, file: !3, line: 462, type: !28)
!715 = !DILocalVariable(name: "g", scope: !687, file: !3, line: 463, type: !28)
!716 = !DILocalVariable(name: "i", scope: !687, file: !3, line: 464, type: !28)
!717 = !DILocalVariable(name: "group", scope: !687, file: !3, line: 465, type: !212)
!718 = !DILocalVariable(name: "verts", scope: !687, file: !3, line: 466, type: !37)
!719 = !DILocalVariable(name: "tri", scope: !687, file: !3, line: 467, type: !21)
!720 = !DILocalVariable(name: "a", scope: !687, file: !3, line: 468, type: !37)
!721 = !DILocalVariable(name: "b", scope: !687, file: !3, line: 469, type: !37)
!722 = !DILocalVariable(name: "c", scope: !687, file: !3, line: 470, type: !37)
!723 = !DILocalVariable(name: "hasTex", scope: !687, file: !3, line: 471, type: !28)
!724 = !DILocalVariable(name: "z", scope: !687, file: !3, line: 472, type: !28)
!725 = !DILocalVariable(name: "scale", scope: !687, file: !3, line: 473, type: !56)
!726 = distinct !DIAssignID()
!727 = !DILocation(line: 0, scope: !687)
!728 = distinct !DIAssignID()
!729 = distinct !DIAssignID()
!730 = distinct !DIAssignID()
!731 = distinct !DIAssignID()
!732 = distinct !DIAssignID()
!733 = distinct !DIAssignID()
!734 = !DILocation(line: 447, column: 5, scope: !687)
!735 = !DILocation(line: 448, column: 5, scope: !687)
!736 = !DILocation(line: 449, column: 5, scope: !687)
!737 = !DILocation(line: 450, column: 5, scope: !687)
!738 = !DILocation(line: 451, column: 5, scope: !687)
!739 = !DILocation(line: 452, column: 5, scope: !687)
!740 = !DILocation(line: 453, column: 5, scope: !687)
!741 = !DILocation(line: 475, column: 21, scope: !687)
!742 = !DILocation(line: 475, column: 15, scope: !687)
!743 = !DILocation(line: 475, column: 23, scope: !687, atomGroup: 2, atomRank: 2)
!744 = !DILocation(line: 475, column: 13, scope: !687, atomGroup: 2, atomRank: 1)
!745 = distinct !DIAssignID()
!746 = !DILocation(line: 476, column: 21, scope: !687)
!747 = !DILocation(line: 476, column: 15, scope: !687)
!748 = !DILocation(line: 476, column: 23, scope: !687, atomGroup: 3, atomRank: 2)
!749 = !DILocation(line: 476, column: 11, scope: !687)
!750 = !DILocation(line: 476, column: 13, scope: !687, atomGroup: 3, atomRank: 1)
!751 = distinct !DIAssignID()
!752 = !DILocation(line: 477, column: 21, scope: !687)
!753 = !DILocation(line: 477, column: 15, scope: !687)
!754 = !DILocation(line: 477, column: 23, scope: !687, atomGroup: 4, atomRank: 2)
!755 = !DILocation(line: 477, column: 11, scope: !687)
!756 = !DILocation(line: 477, column: 13, scope: !687, atomGroup: 4, atomRank: 1)
!757 = distinct !DIAssignID()
!758 = !DILocation(line: 478, column: 21, scope: !687)
!759 = !DILocation(line: 478, column: 15, scope: !687)
!760 = !DILocation(line: 478, column: 23, scope: !687, atomGroup: 5, atomRank: 2)
!761 = !DILocation(line: 478, column: 11, scope: !687)
!762 = !DILocation(line: 478, column: 13, scope: !687, atomGroup: 5, atomRank: 1)
!763 = distinct !DIAssignID()
!764 = !DILocation(line: 479, column: 19, scope: !687)
!765 = !DILocation(line: 479, column: 25, scope: !687, atomGroup: 6, atomRank: 2)
!766 = !DILocation(line: 479, column: 11, scope: !687, atomGroup: 6, atomRank: 1)
!767 = distinct !DIAssignID()
!768 = !DILocation(line: 480, column: 25, scope: !687)
!769 = !DILocation(line: 480, column: 25, scope: !687, atomGroup: 7, atomRank: 2)
!770 = !DILocation(line: 480, column: 9, scope: !687)
!771 = !DILocation(line: 480, column: 11, scope: !687, atomGroup: 7, atomRank: 1)
!772 = distinct !DIAssignID()
!773 = !DILocation(line: 481, column: 9, scope: !687)
!774 = !DILocation(line: 481, column: 11, scope: !687, atomGroup: 8, atomRank: 1)
!775 = distinct !DIAssignID()
!776 = !DILocation(line: 482, column: 9, scope: !687)
!777 = !DILocation(line: 482, column: 11, scope: !687, atomGroup: 9, atomRank: 1)
!778 = distinct !DIAssignID()
!779 = !DILocation(line: 484, column: 15, scope: !780)
!780 = distinct !DILexicalBlock(scope: !687, file: !3, line: 484, column: 9)
!781 = !DILocation(line: 484, column: 21, scope: !780)
!782 = !DILocation(line: 489, column: 15, scope: !687)
!783 = !DILocation(line: 489, column: 21, scope: !687)
!784 = !DILocation(line: 489, column: 21, scope: !687, atomGroup: 15, atomRank: 2)
!785 = !DILocation(line: 490, column: 19, scope: !687)
!786 = !DILocation(line: 490, column: 19, scope: !687, atomGroup: 16, atomRank: 2)
!787 = !DILocation(line: 491, column: 18, scope: !687)
!788 = !DILocation(line: 491, column: 18, scope: !687, atomGroup: 17, atomRank: 2)
!789 = !DILocation(line: 492, column: 19, scope: !687)
!790 = !DILocation(line: 492, column: 19, scope: !687, atomGroup: 18, atomRank: 2)
!791 = !DILocation(line: 493, column: 17, scope: !687)
!792 = !DILocation(line: 493, column: 17, scope: !687, atomGroup: 19, atomRank: 2)
!793 = !DILocation(line: 494, column: 19, scope: !687)
!794 = !DILocation(line: 494, column: 19, scope: !687, atomGroup: 20, atomRank: 2)
!795 = !DILocation(line: 495, column: 18, scope: !687)
!796 = !DILocation(line: 495, column: 18, scope: !687, atomGroup: 21, atomRank: 2)
!797 = !DILocation(line: 496, column: 19, scope: !687)
!798 = !DILocation(line: 496, column: 19, scope: !687, atomGroup: 22, atomRank: 2)
!799 = !DILocation(line: 497, column: 5, scope: !687)
!800 = !DILocation(line: 498, column: 21, scope: !687)
!801 = !DILocation(line: 498, column: 34, scope: !687)
!802 = !DILocation(line: 498, column: 20, scope: !687)
!803 = !DILocation(line: 498, column: 5, scope: !687)
!804 = !DILocation(line: 499, column: 19, scope: !805, atomGroup: 171, atomRank: 1)
!805 = distinct !DILexicalBlock(scope: !687, file: !3, line: 499, column: 5)
!806 = !DILocation(line: 499, column: 5, scope: !687, atomGroup: 172, atomRank: 1)
!807 = !DILocation(line: 501, column: 32, scope: !808)
!808 = distinct !DILexicalBlock(scope: !809, file: !3, line: 501, column: 9)
!809 = distinct !DILexicalBlock(scope: !805, file: !3, line: 499, column: 29)
!810 = !DILocation(line: 501, column: 23, scope: !808, atomGroup: 169, atomRank: 1)
!811 = !DILocation(line: 501, column: 9, scope: !809, atomGroup: 170, atomRank: 1)
!812 = !DILocation(line: 500, column: 28, scope: !809)
!813 = !DILocation(line: 500, column: 16, scope: !809, atomGroup: 26, atomRank: 2)
!814 = !DILocation(line: 501, column: 9, scope: !809)
!815 = !DILocation(line: 502, column: 24, scope: !816)
!816 = distinct !DILexicalBlock(scope: !808, file: !3, line: 501, column: 46)
!817 = !DILocation(line: 502, column: 18, scope: !816, atomGroup: 30, atomRank: 2)
!818 = !DILocation(line: 503, column: 24, scope: !816)
!819 = !DILocation(line: 503, column: 18, scope: !816, atomGroup: 31, atomRank: 2)
!820 = !DILocation(line: 504, column: 24, scope: !816)
!821 = !DILocation(line: 504, column: 18, scope: !816, atomGroup: 32, atomRank: 2)
!822 = !DILocation(line: 505, column: 70, scope: !816)
!823 = !DILocation(line: 505, column: 13, scope: !816)
!824 = !DILocation(line: 506, column: 70, scope: !816)
!825 = !DILocation(line: 506, column: 13, scope: !816)
!826 = !DILocation(line: 507, column: 70, scope: !816)
!827 = !DILocation(line: 507, column: 13, scope: !816)
!828 = !DILocation(line: 508, column: 60, scope: !816)
!829 = !DILocation(line: 508, column: 56, scope: !816)
!830 = !DILocation(line: 508, column: 13, scope: !816)
!831 = !DILocation(line: 509, column: 60, scope: !816)
!832 = !DILocation(line: 509, column: 56, scope: !816)
!833 = !DILocation(line: 509, column: 13, scope: !816)
!834 = !DILocation(line: 510, column: 60, scope: !816)
!835 = !DILocation(line: 510, column: 56, scope: !816)
!836 = !DILocation(line: 510, column: 13, scope: !816)
!837 = !DILocation(line: 511, column: 13, scope: !816)
!838 = !DILocation(line: 512, column: 13, scope: !816)
!839 = !DILocation(line: 513, column: 13, scope: !816)
!840 = !DILocation(line: 514, column: 59, scope: !816)
!841 = !DILocation(line: 514, column: 55, scope: !816)
!842 = !DILocation(line: 514, column: 13, scope: !816)
!843 = !DILocation(line: 515, column: 59, scope: !816)
!844 = !DILocation(line: 515, column: 55, scope: !816)
!845 = !DILocation(line: 515, column: 13, scope: !816)
!846 = !DILocation(line: 516, column: 59, scope: !816)
!847 = !DILocation(line: 516, column: 55, scope: !816)
!848 = !DILocation(line: 516, column: 13, scope: !816)
!849 = !DILocation(line: 517, column: 21, scope: !816, atomGroup: 33, atomRank: 1)
!850 = distinct !DIAssignID()
!851 = !DILocation(line: 518, column: 21, scope: !816, atomGroup: 34, atomRank: 1)
!852 = distinct !DIAssignID()
!853 = !DILocation(line: 519, column: 21, scope: !816, atomGroup: 35, atomRank: 1)
!854 = distinct !DIAssignID()
!855 = !DILocation(line: 520, column: 21, scope: !816, atomGroup: 36, atomRank: 1)
!856 = distinct !DIAssignID()
!857 = !DILocation(line: 521, column: 21, scope: !816, atomGroup: 37, atomRank: 1)
!858 = distinct !DIAssignID()
!859 = !DILocation(line: 522, column: 21, scope: !816, atomGroup: 38, atomRank: 1)
!860 = distinct !DIAssignID()
!861 = !DILocation(line: 523, column: 13, scope: !816)
!862 = !DILocation(line: 524, column: 24, scope: !816)
!863 = !DILocation(line: 524, column: 26, scope: !816, atomGroup: 39, atomRank: 2)
!864 = !DILocation(line: 525, column: 17, scope: !865, atomGroup: 40, atomRank: 1)
!865 = distinct !DILexicalBlock(scope: !816, file: !3, line: 525, column: 17)
!866 = !DILocation(line: 528, column: 24, scope: !867, atomGroup: 42, atomRank: 2)
!867 = distinct !DILexicalBlock(scope: !816, file: !3, line: 528, column: 17)
!868 = !DILocation(line: 528, column: 33, scope: !867, atomGroup: 42, atomRank: 1)
!869 = !DILocation(line: 528, column: 37, scope: !867)
!870 = !DILocalVariable(name: "p", arg: 1, scope: !871, file: !3, line: 624, type: !692)
!871 = distinct !DISubprogram(name: "EftMesh_IsOffScreen", scope: !3, file: !3, line: 624, type: !872, scopeLine: 624, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !874, keyInstructions: true)
!872 = !DISubroutineType(types: !873)
!873 = !{!28, !692}
!874 = !{!870}
!875 = !DILocation(line: 0, scope: !871, inlinedAt: !876)
!876 = distinct !DILocation(line: 528, column: 37, scope: !867)
!877 = !DILocation(line: 625, column: 13, scope: !878, inlinedAt: !876, atomGroup: 1, atomRank: 2)
!878 = distinct !DILexicalBlock(scope: !871, file: !3, line: 625, column: 9)
!879 = !DILocation(line: 625, column: 13, scope: !878, inlinedAt: !876, atomGroup: 1, atomRank: 1)
!880 = !DILocation(line: 528, column: 69, scope: !867)
!881 = !DILocation(line: 0, scope: !871, inlinedAt: !882)
!882 = distinct !DILocation(line: 528, column: 69, scope: !867)
!883 = !DILocation(line: 625, column: 13, scope: !878, inlinedAt: !882, atomGroup: 1, atomRank: 2)
!884 = !DILocation(line: 625, column: 13, scope: !878, inlinedAt: !882, atomGroup: 1, atomRank: 1)
!885 = !DILocation(line: 529, column: 18, scope: !867)
!886 = !DILocation(line: 0, scope: !871, inlinedAt: !887)
!887 = distinct !DILocation(line: 529, column: 18, scope: !867)
!888 = !DILocation(line: 625, column: 13, scope: !878, inlinedAt: !887, atomGroup: 1, atomRank: 2)
!889 = !DILocation(line: 625, column: 13, scope: !878, inlinedAt: !887, atomGroup: 1, atomRank: 1)
!890 = !DILocation(line: 531, column: 26, scope: !891)
!891 = distinct !DILexicalBlock(scope: !892, file: !3, line: 531, column: 21)
!892 = distinct !DILexicalBlock(scope: !867, file: !3, line: 529, column: 47)
!893 = !DILocation(line: 531, column: 30, scope: !891, atomGroup: 47, atomRank: 2)
!894 = !DILocation(line: 531, column: 35, scope: !891, atomGroup: 47, atomRank: 1)
!895 = !DILocation(line: 532, column: 100, scope: !896)
!896 = distinct !DILexicalBlock(scope: !891, file: !3, line: 531, column: 48)
!897 = !DILocation(line: 532, column: 92, scope: !896)
!898 = !DILocation(line: 532, column: 109, scope: !896)
!899 = !DILocation(line: 532, column: 28, scope: !896)
!900 = !DILocation(line: 532, column: 28, scope: !896, atomGroup: 49, atomRank: 2)
!901 = !DILocation(line: 534, column: 17, scope: !896)
!902 = !DILocation(line: 0, scope: !892)
!903 = !DILocation(line: 536, column: 65, scope: !892)
!904 = !DILocation(line: 535, column: 17, scope: !892)
!905 = !DILocation(line: 537, column: 13, scope: !892)
!906 = !DILocation(line: 538, column: 16, scope: !816, atomGroup: 51, atomRank: 2)
!907 = !DILocation(line: 501, column: 42, scope: !808, atomGroup: 52, atomRank: 2)
!908 = !DILocation(line: 501, column: 23, scope: !808, atomGroup: 28, atomRank: 1)
!909 = !DILocation(line: 501, column: 9, scope: !809, atomGroup: 29, atomRank: 1)
!910 = distinct !{!910, !814, !911}
!911 = !DILocation(line: 539, column: 9, scope: !809)
!912 = !DILocation(line: 461, column: 9, scope: !687, atomGroup: 1, atomRank: 1)
!913 = !DILocation(line: 540, column: 14, scope: !809, atomGroup: 54, atomRank: 2)
!914 = !DILocation(line: 499, column: 25, scope: !805, atomGroup: 55, atomRank: 2)
!915 = !DILocation(line: 499, column: 19, scope: !805, atomGroup: 24, atomRank: 1)
!916 = !DILocation(line: 499, column: 5, scope: !687, atomGroup: 25, atomRank: 1)
!917 = distinct !{!917, !918, !919}
!918 = !DILocation(line: 499, column: 5, scope: !687)
!919 = !DILocation(line: 541, column: 5, scope: !687)
!920 = !DILocation(line: 542, column: 5, scope: !687)
!921 = !DILocation(line: 543, column: 1, scope: !687)
!922 = !DILocation(line: 543, column: 1, scope: !687, atomGroup: 57, atomRank: 1)
!923 = distinct !DISubprogram(name: "EftMesh_DrawNow", scope: !3, file: !3, line: 279, type: !333, scopeLine: 279, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !924, keyInstructions: true)
!924 = !{!925, !926}
!925 = !DILocalVariable(name: "mesh", arg: 1, scope: !923, file: !3, line: 279, type: !254)
!926 = !DILocalVariable(name: "abe", arg: 2, scope: !923, file: !3, line: 279, type: !28)
!927 = !DILocation(line: 0, scope: !923)
!928 = !DILocation(line: 280, column: 15, scope: !929)
!929 = distinct !DILexicalBlock(scope: !923, file: !3, line: 280, column: 9)
!930 = !DILocation(line: 280, column: 20, scope: !929, atomGroup: 1, atomRank: 2)
!931 = !DILocation(line: 280, column: 25, scope: !929, atomGroup: 1, atomRank: 1)
!932 = !DILocation(line: 280, column: 58, scope: !929)
!933 = !DILocation(line: 280, column: 28, scope: !929)
!934 = !DILocation(line: 280, column: 28, scope: !929, atomGroup: 2, atomRank: 2)
!935 = !DILocation(line: 280, column: 25, scope: !929, atomGroup: 2, atomRank: 1)
!936 = !DILocation(line: 283, column: 15, scope: !937)
!937 = distinct !DILexicalBlock(scope: !923, file: !3, line: 283, column: 9)
!938 = !DILocation(line: 283, column: 21, scope: !937)
!939 = !DILocation(line: 283, column: 21, scope: !937, atomGroup: 4, atomRank: 2)
!940 = !DILocation(line: 283, column: 21, scope: !937, atomGroup: 4, atomRank: 1)
!941 = !DILocation(line: 284, column: 9, scope: !942)
!942 = distinct !DILexicalBlock(scope: !937, file: !3, line: 283, column: 26)
!943 = !DILocation(line: 285, column: 5, scope: !942)
!944 = !DILocation(line: 286, column: 9, scope: !945)
!945 = distinct !DILexicalBlock(scope: !937, file: !3, line: 285, column: 12)
!946 = !DILocation(line: 288, column: 1, scope: !923, atomGroup: 5, atomRank: 1)
!947 = distinct !DISubprogram(name: "EftMesh_DrawNowClip", scope: !3, file: !3, line: 377, type: !333, scopeLine: 377, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !948, keyInstructions: true)
!948 = !{!949, !950, !951, !952, !953, !954, !955, !956, !957, !958, !959, !960, !961, !962, !963, !964, !965, !966}
!949 = !DILocalVariable(name: "mesh", arg: 1, scope: !947, file: !3, line: 377, type: !254)
!950 = !DILocalVariable(name: "abe", arg: 2, scope: !947, file: !3, line: 377, type: !28)
!951 = !DILocalVariable(name: "v", scope: !947, file: !3, line: 378, type: !497)
!952 = !DILocalVariable(name: "color", scope: !947, file: !3, line: 379, type: !52)
!953 = !DILocalVariable(name: "ofs", scope: !947, file: !3, line: 380, type: !52)
!954 = !DILocalVariable(name: "tris", scope: !947, file: !3, line: 381, type: !21)
!955 = !DILocalVariable(name: "tex", scope: !947, file: !3, line: 382, type: !177)
!956 = !DILocalVariable(name: "n", scope: !947, file: !3, line: 383, type: !28)
!957 = !DILocalVariable(name: "g", scope: !947, file: !3, line: 384, type: !28)
!958 = !DILocalVariable(name: "i", scope: !947, file: !3, line: 385, type: !28)
!959 = !DILocalVariable(name: "group", scope: !947, file: !3, line: 386, type: !212)
!960 = !DILocalVariable(name: "verts", scope: !947, file: !3, line: 387, type: !37)
!961 = !DILocalVariable(name: "tri", scope: !947, file: !3, line: 388, type: !21)
!962 = !DILocalVariable(name: "a", scope: !947, file: !3, line: 389, type: !37)
!963 = !DILocalVariable(name: "b", scope: !947, file: !3, line: 390, type: !37)
!964 = !DILocalVariable(name: "c", scope: !947, file: !3, line: 391, type: !37)
!965 = !DILocalVariable(name: "tex0", scope: !947, file: !3, line: 392, type: !46)
!966 = !DILocalVariable(name: "scale", scope: !947, file: !3, line: 393, type: !56)
!967 = distinct !DIAssignID()
!968 = !DILocation(line: 0, scope: !947)
!969 = distinct !DIAssignID()
!970 = distinct !DIAssignID()
!971 = !DILocation(line: 378, column: 5, scope: !947)
!972 = !DILocation(line: 379, column: 5, scope: !947)
!973 = !DILocation(line: 380, column: 5, scope: !947)
!974 = !DILocation(line: 395, column: 21, scope: !947)
!975 = !DILocation(line: 395, column: 15, scope: !947)
!976 = !DILocation(line: 395, column: 23, scope: !947, atomGroup: 1, atomRank: 2)
!977 = !DILocation(line: 395, column: 13, scope: !947, atomGroup: 1, atomRank: 1)
!978 = distinct !DIAssignID()
!979 = !DILocation(line: 396, column: 21, scope: !947)
!980 = !DILocation(line: 396, column: 15, scope: !947)
!981 = !DILocation(line: 396, column: 23, scope: !947, atomGroup: 2, atomRank: 2)
!982 = !DILocation(line: 396, column: 11, scope: !947)
!983 = !DILocation(line: 396, column: 13, scope: !947, atomGroup: 2, atomRank: 1)
!984 = distinct !DIAssignID()
!985 = !DILocation(line: 397, column: 21, scope: !947)
!986 = !DILocation(line: 397, column: 15, scope: !947)
!987 = !DILocation(line: 397, column: 23, scope: !947, atomGroup: 3, atomRank: 2)
!988 = !DILocation(line: 397, column: 11, scope: !947)
!989 = !DILocation(line: 397, column: 13, scope: !947, atomGroup: 3, atomRank: 1)
!990 = distinct !DIAssignID()
!991 = !DILocation(line: 398, column: 21, scope: !947)
!992 = !DILocation(line: 398, column: 15, scope: !947)
!993 = !DILocation(line: 398, column: 23, scope: !947, atomGroup: 4, atomRank: 2)
!994 = !DILocation(line: 398, column: 11, scope: !947)
!995 = !DILocation(line: 398, column: 13, scope: !947, atomGroup: 4, atomRank: 1)
!996 = distinct !DIAssignID()
!997 = !DILocation(line: 399, column: 19, scope: !947)
!998 = !DILocation(line: 399, column: 25, scope: !947, atomGroup: 5, atomRank: 2)
!999 = !DILocation(line: 399, column: 11, scope: !947, atomGroup: 5, atomRank: 1)
!1000 = distinct !DIAssignID()
!1001 = !DILocation(line: 400, column: 25, scope: !947)
!1002 = !DILocation(line: 400, column: 25, scope: !947, atomGroup: 6, atomRank: 2)
!1003 = !DILocation(line: 400, column: 9, scope: !947)
!1004 = !DILocation(line: 400, column: 11, scope: !947, atomGroup: 6, atomRank: 1)
!1005 = distinct !DIAssignID()
!1006 = !DILocation(line: 401, column: 9, scope: !947)
!1007 = !DILocation(line: 401, column: 11, scope: !947, atomGroup: 7, atomRank: 1)
!1008 = distinct !DIAssignID()
!1009 = !DILocation(line: 402, column: 9, scope: !947)
!1010 = !DILocation(line: 402, column: 11, scope: !947, atomGroup: 8, atomRank: 1)
!1011 = distinct !DIAssignID()
!1012 = !DILocation(line: 403, column: 15, scope: !947)
!1013 = !DILocation(line: 403, column: 21, scope: !947)
!1014 = !DILocation(line: 403, column: 21, scope: !947, atomGroup: 9, atomRank: 2)
!1015 = !DILocation(line: 404, column: 19, scope: !947)
!1016 = !DILocation(line: 404, column: 19, scope: !947, atomGroup: 10, atomRank: 2)
!1017 = !DILocation(line: 405, column: 18, scope: !947)
!1018 = !DILocation(line: 405, column: 18, scope: !947, atomGroup: 11, atomRank: 2)
!1019 = !DILocation(line: 406, column: 19, scope: !947)
!1020 = !DILocation(line: 406, column: 19, scope: !947, atomGroup: 12, atomRank: 2)
!1021 = !DILocation(line: 407, column: 17, scope: !947)
!1022 = !DILocation(line: 407, column: 17, scope: !947, atomGroup: 13, atomRank: 2)
!1023 = !DILocation(line: 408, column: 19, scope: !947)
!1024 = !DILocation(line: 408, column: 19, scope: !947, atomGroup: 14, atomRank: 2)
!1025 = !DILocation(line: 409, column: 5, scope: !947)
!1026 = !DILocation(line: 410, column: 21, scope: !947)
!1027 = !DILocation(line: 410, column: 34, scope: !947)
!1028 = !DILocation(line: 410, column: 20, scope: !947)
!1029 = !DILocation(line: 410, column: 5, scope: !947)
!1030 = !DILocation(line: 411, column: 19, scope: !1031, atomGroup: 202, atomRank: 1)
!1031 = distinct !DILexicalBlock(scope: !947, file: !3, line: 411, column: 5)
!1032 = !DILocation(line: 411, column: 5, scope: !947, atomGroup: 203, atomRank: 1)
!1033 = !DILocation(line: 413, column: 32, scope: !1034)
!1034 = distinct !DILexicalBlock(scope: !1035, file: !3, line: 413, column: 9)
!1035 = distinct !DILexicalBlock(scope: !1031, file: !3, line: 411, column: 29)
!1036 = !DILocation(line: 413, column: 23, scope: !1034, atomGroup: 200, atomRank: 1)
!1037 = !DILocation(line: 413, column: 9, scope: !1035, atomGroup: 201, atomRank: 1)
!1038 = !DILocation(line: 412, column: 28, scope: !1035)
!1039 = !DILocation(line: 412, column: 16, scope: !1035, atomGroup: 18, atomRank: 2)
!1040 = !DILocation(line: 413, column: 9, scope: !1035)
!1041 = !DILocation(line: 414, column: 24, scope: !1042)
!1042 = distinct !DILexicalBlock(scope: !1034, file: !3, line: 413, column: 46)
!1043 = !DILocation(line: 414, column: 18, scope: !1042, atomGroup: 22, atomRank: 2)
!1044 = !DILocation(line: 415, column: 24, scope: !1042)
!1045 = !DILocation(line: 415, column: 18, scope: !1042, atomGroup: 23, atomRank: 2)
!1046 = !DILocation(line: 416, column: 24, scope: !1042)
!1047 = !DILocation(line: 416, column: 18, scope: !1042, atomGroup: 24, atomRank: 2)
!1048 = !DILocation(line: 417, column: 48, scope: !1042)
!1049 = !DILocation(line: 417, column: 13, scope: !1042)
!1050 = !DILocation(line: 418, column: 48, scope: !1042)
!1051 = !DILocation(line: 418, column: 13, scope: !1042)
!1052 = !DILocation(line: 419, column: 48, scope: !1042)
!1053 = !DILocation(line: 419, column: 13, scope: !1042)
!1054 = !DILocation(line: 420, column: 38, scope: !1042)
!1055 = !DILocation(line: 420, column: 34, scope: !1042)
!1056 = !DILocation(line: 420, column: 13, scope: !1042)
!1057 = !DILocation(line: 421, column: 38, scope: !1042)
!1058 = !DILocation(line: 421, column: 34, scope: !1042)
!1059 = !DILocation(line: 421, column: 13, scope: !1042)
!1060 = !DILocation(line: 422, column: 38, scope: !1042)
!1061 = !DILocation(line: 422, column: 34, scope: !1042)
!1062 = !DILocation(line: 422, column: 13, scope: !1042)
!1063 = !DILocation(line: 423, column: 13, scope: !1042)
!1064 = !DILocation(line: 424, column: 13, scope: !1042)
!1065 = !DILocation(line: 425, column: 13, scope: !1042)
!1066 = !DILocation(line: 426, column: 39, scope: !1042)
!1067 = !DILocation(line: 426, column: 35, scope: !1042)
!1068 = !DILocation(line: 426, column: 13, scope: !1042)
!1069 = !DILocation(line: 427, column: 39, scope: !1042)
!1070 = !DILocation(line: 427, column: 35, scope: !1042)
!1071 = !DILocation(line: 427, column: 13, scope: !1042)
!1072 = !DILocation(line: 428, column: 39, scope: !1042)
!1073 = !DILocation(line: 428, column: 35, scope: !1042)
!1074 = !DILocation(line: 428, column: 13, scope: !1042)
!1075 = !DILocation(line: 429, column: 80, scope: !1042)
!1076 = !DILocation(line: 429, column: 92, scope: !1042)
!1077 = !DILocation(line: 429, column: 84, scope: !1042)
!1078 = !DILocation(line: 429, column: 101, scope: !1042)
!1079 = !DILocation(line: 429, column: 20, scope: !1042)
!1080 = !DILocation(line: 429, column: 20, scope: !1042, atomGroup: 25, atomRank: 2)
!1081 = !DILocation(line: 430, column: 16, scope: !1042, atomGroup: 26, atomRank: 2)
!1082 = !DILocation(line: 431, column: 23, scope: !1042, atomGroup: 27, atomRank: 1)
!1083 = distinct !DIAssignID()
!1084 = !DILocation(line: 432, column: 23, scope: !1042, atomGroup: 28, atomRank: 1)
!1085 = distinct !DIAssignID()
!1086 = !DILocation(line: 433, column: 23, scope: !1042, atomGroup: 29, atomRank: 1)
!1087 = distinct !DIAssignID()
!1088 = !DILocation(line: 434, column: 23, scope: !1042, atomGroup: 30, atomRank: 1)
!1089 = distinct !DIAssignID()
!1090 = !DILocation(line: 435, column: 23, scope: !1042, atomGroup: 31, atomRank: 1)
!1091 = distinct !DIAssignID()
!1092 = !DILocation(line: 436, column: 23, scope: !1042, atomGroup: 32, atomRank: 1)
!1093 = distinct !DIAssignID()
!1094 = !DILocation(line: 437, column: 13, scope: !1042)
!1095 = !DILocation(line: 413, column: 42, scope: !1034, atomGroup: 33, atomRank: 2)
!1096 = !DILocation(line: 413, column: 23, scope: !1034, atomGroup: 20, atomRank: 1)
!1097 = !DILocation(line: 413, column: 9, scope: !1035, atomGroup: 21, atomRank: 1)
!1098 = distinct !{!1098, !1040, !1099}
!1099 = !DILocation(line: 438, column: 9, scope: !1035)
!1100 = !DILocation(line: 439, column: 14, scope: !1035, atomGroup: 35, atomRank: 2)
!1101 = !DILocation(line: 411, column: 25, scope: !1031, atomGroup: 36, atomRank: 2)
!1102 = !DILocation(line: 411, column: 19, scope: !1031, atomGroup: 16, atomRank: 1)
!1103 = !DILocation(line: 411, column: 5, scope: !947, atomGroup: 17, atomRank: 1)
!1104 = distinct !{!1104, !1105, !1106}
!1105 = !DILocation(line: 411, column: 5, scope: !947)
!1106 = !DILocation(line: 440, column: 5, scope: !947)
!1107 = !DILocation(line: 441, column: 5, scope: !947)
!1108 = !DILocation(line: 442, column: 1, scope: !947)
!1109 = !DILocation(line: 442, column: 1, scope: !947, atomGroup: 38, atomRank: 1)
!1110 = distinct !DISubprogram(name: "EftMesh_DrawNowPlain", scope: !3, file: !3, line: 546, type: !333, scopeLine: 546, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !1111, keyInstructions: true)
!1111 = !{!1112, !1113, !1114, !1115, !1116, !1117, !1118, !1119, !1120, !1121, !1122, !1123, !1124, !1125, !1126, !1127, !1128, !1129, !1130, !1131, !1132, !1133}
!1112 = !DILocalVariable(name: "mesh", arg: 1, scope: !1110, file: !3, line: 546, type: !254)
!1113 = !DILocalVariable(name: "abe", arg: 2, scope: !1110, file: !3, line: 546, type: !28)
!1114 = !DILocalVariable(name: "scr", scope: !1110, file: !3, line: 547, type: !691)
!1115 = !DILocalVariable(name: "col", scope: !1110, file: !3, line: 548, type: !700)
!1116 = !DILocalVariable(name: "color", scope: !1110, file: !3, line: 549, type: !52)
!1117 = !DILocalVariable(name: "pos", scope: !1110, file: !3, line: 550, type: !700)
!1118 = !DILocalVariable(name: "uv", scope: !1110, file: !3, line: 551, type: !700)
!1119 = !DILocalVariable(name: "stq", scope: !1110, file: !3, line: 552, type: !700)
!1120 = !DILocalVariable(name: "ofs", scope: !1110, file: !3, line: 553, type: !52)
!1121 = !DILocalVariable(name: "tris", scope: !1110, file: !3, line: 554, type: !21)
!1122 = !DILocalVariable(name: "tex", scope: !1110, file: !3, line: 555, type: !177)
!1123 = !DILocalVariable(name: "n", scope: !1110, file: !3, line: 556, type: !28)
!1124 = !DILocalVariable(name: "g", scope: !1110, file: !3, line: 557, type: !28)
!1125 = !DILocalVariable(name: "i", scope: !1110, file: !3, line: 558, type: !28)
!1126 = !DILocalVariable(name: "group", scope: !1110, file: !3, line: 559, type: !212)
!1127 = !DILocalVariable(name: "verts", scope: !1110, file: !3, line: 560, type: !37)
!1128 = !DILocalVariable(name: "tri", scope: !1110, file: !3, line: 561, type: !21)
!1129 = !DILocalVariable(name: "a", scope: !1110, file: !3, line: 562, type: !37)
!1130 = !DILocalVariable(name: "b", scope: !1110, file: !3, line: 563, type: !37)
!1131 = !DILocalVariable(name: "c", scope: !1110, file: !3, line: 564, type: !37)
!1132 = !DILocalVariable(name: "tex0", scope: !1110, file: !3, line: 565, type: !46)
!1133 = !DILocalVariable(name: "scale", scope: !1110, file: !3, line: 566, type: !56)
!1134 = distinct !DIAssignID()
!1135 = !DILocation(line: 0, scope: !1110)
!1136 = distinct !DIAssignID()
!1137 = distinct !DIAssignID()
!1138 = distinct !DIAssignID()
!1139 = distinct !DIAssignID()
!1140 = distinct !DIAssignID()
!1141 = distinct !DIAssignID()
!1142 = !DILocation(line: 547, column: 5, scope: !1110)
!1143 = !DILocation(line: 548, column: 5, scope: !1110)
!1144 = !DILocation(line: 549, column: 5, scope: !1110)
!1145 = !DILocation(line: 550, column: 5, scope: !1110)
!1146 = !DILocation(line: 551, column: 5, scope: !1110)
!1147 = !DILocation(line: 552, column: 5, scope: !1110)
!1148 = !DILocation(line: 553, column: 5, scope: !1110)
!1149 = !DILocation(line: 568, column: 21, scope: !1110)
!1150 = !DILocation(line: 568, column: 15, scope: !1110)
!1151 = !DILocation(line: 568, column: 23, scope: !1110, atomGroup: 1, atomRank: 2)
!1152 = !DILocation(line: 568, column: 13, scope: !1110, atomGroup: 1, atomRank: 1)
!1153 = distinct !DIAssignID()
!1154 = !DILocation(line: 569, column: 21, scope: !1110)
!1155 = !DILocation(line: 569, column: 15, scope: !1110)
!1156 = !DILocation(line: 569, column: 23, scope: !1110, atomGroup: 2, atomRank: 2)
!1157 = !DILocation(line: 569, column: 11, scope: !1110)
!1158 = !DILocation(line: 569, column: 13, scope: !1110, atomGroup: 2, atomRank: 1)
!1159 = distinct !DIAssignID()
!1160 = !DILocation(line: 570, column: 21, scope: !1110)
!1161 = !DILocation(line: 570, column: 15, scope: !1110)
!1162 = !DILocation(line: 570, column: 23, scope: !1110, atomGroup: 3, atomRank: 2)
!1163 = !DILocation(line: 570, column: 11, scope: !1110)
!1164 = !DILocation(line: 570, column: 13, scope: !1110, atomGroup: 3, atomRank: 1)
!1165 = distinct !DIAssignID()
!1166 = !DILocation(line: 571, column: 21, scope: !1110)
!1167 = !DILocation(line: 571, column: 15, scope: !1110)
!1168 = !DILocation(line: 571, column: 23, scope: !1110, atomGroup: 4, atomRank: 2)
!1169 = !DILocation(line: 571, column: 11, scope: !1110)
!1170 = !DILocation(line: 571, column: 13, scope: !1110, atomGroup: 4, atomRank: 1)
!1171 = distinct !DIAssignID()
!1172 = !DILocation(line: 572, column: 19, scope: !1110)
!1173 = !DILocation(line: 572, column: 25, scope: !1110, atomGroup: 5, atomRank: 2)
!1174 = !DILocation(line: 572, column: 11, scope: !1110, atomGroup: 5, atomRank: 1)
!1175 = distinct !DIAssignID()
!1176 = !DILocation(line: 573, column: 25, scope: !1110)
!1177 = !DILocation(line: 573, column: 25, scope: !1110, atomGroup: 6, atomRank: 2)
!1178 = !DILocation(line: 573, column: 9, scope: !1110)
!1179 = !DILocation(line: 573, column: 11, scope: !1110, atomGroup: 6, atomRank: 1)
!1180 = distinct !DIAssignID()
!1181 = !DILocation(line: 574, column: 9, scope: !1110)
!1182 = !DILocation(line: 574, column: 11, scope: !1110, atomGroup: 7, atomRank: 1)
!1183 = distinct !DIAssignID()
!1184 = !DILocation(line: 575, column: 9, scope: !1110)
!1185 = !DILocation(line: 575, column: 11, scope: !1110, atomGroup: 8, atomRank: 1)
!1186 = distinct !DIAssignID()
!1187 = !DILocation(line: 576, column: 15, scope: !1110)
!1188 = !DILocation(line: 576, column: 21, scope: !1110)
!1189 = !DILocation(line: 576, column: 21, scope: !1110, atomGroup: 9, atomRank: 2)
!1190 = !DILocation(line: 577, column: 19, scope: !1110)
!1191 = !DILocation(line: 577, column: 19, scope: !1110, atomGroup: 10, atomRank: 2)
!1192 = !DILocation(line: 578, column: 18, scope: !1110)
!1193 = !DILocation(line: 578, column: 18, scope: !1110, atomGroup: 11, atomRank: 2)
!1194 = !DILocation(line: 579, column: 19, scope: !1110)
!1195 = !DILocation(line: 579, column: 19, scope: !1110, atomGroup: 12, atomRank: 2)
!1196 = !DILocation(line: 580, column: 17, scope: !1110)
!1197 = !DILocation(line: 580, column: 17, scope: !1110, atomGroup: 13, atomRank: 2)
!1198 = !DILocation(line: 581, column: 19, scope: !1110)
!1199 = !DILocation(line: 581, column: 19, scope: !1110, atomGroup: 14, atomRank: 2)
!1200 = !DILocation(line: 582, column: 5, scope: !1110)
!1201 = !DILocation(line: 583, column: 21, scope: !1110)
!1202 = !DILocation(line: 583, column: 34, scope: !1110)
!1203 = !DILocation(line: 583, column: 20, scope: !1110)
!1204 = !DILocation(line: 583, column: 5, scope: !1110)
!1205 = !DILocation(line: 584, column: 19, scope: !1206, atomGroup: 209, atomRank: 1)
!1206 = distinct !DILexicalBlock(scope: !1110, file: !3, line: 584, column: 5)
!1207 = !DILocation(line: 584, column: 5, scope: !1110, atomGroup: 210, atomRank: 1)
!1208 = !DILocation(line: 586, column: 32, scope: !1209)
!1209 = distinct !DILexicalBlock(scope: !1210, file: !3, line: 586, column: 9)
!1210 = distinct !DILexicalBlock(scope: !1206, file: !3, line: 584, column: 29)
!1211 = !DILocation(line: 586, column: 23, scope: !1209, atomGroup: 207, atomRank: 1)
!1212 = !DILocation(line: 586, column: 9, scope: !1210, atomGroup: 208, atomRank: 1)
!1213 = !DILocation(line: 585, column: 28, scope: !1210)
!1214 = !DILocation(line: 585, column: 16, scope: !1210, atomGroup: 18, atomRank: 2)
!1215 = !DILocation(line: 586, column: 9, scope: !1210)
!1216 = !DILocation(line: 587, column: 24, scope: !1217)
!1217 = distinct !DILexicalBlock(scope: !1209, file: !3, line: 586, column: 46)
!1218 = !DILocation(line: 587, column: 18, scope: !1217, atomGroup: 22, atomRank: 2)
!1219 = !DILocation(line: 588, column: 24, scope: !1217)
!1220 = !DILocation(line: 588, column: 18, scope: !1217, atomGroup: 23, atomRank: 2)
!1221 = !DILocation(line: 589, column: 24, scope: !1217)
!1222 = !DILocation(line: 589, column: 18, scope: !1217, atomGroup: 24, atomRank: 2)
!1223 = !DILocation(line: 590, column: 70, scope: !1217)
!1224 = !DILocation(line: 590, column: 13, scope: !1217)
!1225 = !DILocation(line: 591, column: 70, scope: !1217)
!1226 = !DILocation(line: 591, column: 13, scope: !1217)
!1227 = !DILocation(line: 592, column: 70, scope: !1217)
!1228 = !DILocation(line: 592, column: 13, scope: !1217)
!1229 = !DILocation(line: 593, column: 60, scope: !1217)
!1230 = !DILocation(line: 593, column: 56, scope: !1217)
!1231 = !DILocation(line: 593, column: 13, scope: !1217)
!1232 = !DILocation(line: 594, column: 60, scope: !1217)
!1233 = !DILocation(line: 594, column: 56, scope: !1217)
!1234 = !DILocation(line: 594, column: 13, scope: !1217)
!1235 = !DILocation(line: 595, column: 60, scope: !1217)
!1236 = !DILocation(line: 595, column: 56, scope: !1217)
!1237 = !DILocation(line: 595, column: 13, scope: !1217)
!1238 = !DILocation(line: 596, column: 13, scope: !1217)
!1239 = !DILocation(line: 597, column: 13, scope: !1217)
!1240 = !DILocation(line: 598, column: 13, scope: !1217)
!1241 = !DILocation(line: 599, column: 59, scope: !1217)
!1242 = !DILocation(line: 599, column: 55, scope: !1217)
!1243 = !DILocation(line: 599, column: 13, scope: !1217)
!1244 = !DILocation(line: 600, column: 59, scope: !1217)
!1245 = !DILocation(line: 600, column: 55, scope: !1217)
!1246 = !DILocation(line: 600, column: 13, scope: !1217)
!1247 = !DILocation(line: 601, column: 59, scope: !1217)
!1248 = !DILocation(line: 601, column: 55, scope: !1217)
!1249 = !DILocation(line: 601, column: 13, scope: !1217)
!1250 = !DILocation(line: 602, column: 21, scope: !1217, atomGroup: 25, atomRank: 1)
!1251 = distinct !DIAssignID()
!1252 = !DILocation(line: 603, column: 21, scope: !1217, atomGroup: 26, atomRank: 1)
!1253 = distinct !DIAssignID()
!1254 = !DILocation(line: 604, column: 21, scope: !1217, atomGroup: 27, atomRank: 1)
!1255 = distinct !DIAssignID()
!1256 = !DILocation(line: 605, column: 21, scope: !1217, atomGroup: 28, atomRank: 1)
!1257 = distinct !DIAssignID()
!1258 = !DILocation(line: 606, column: 21, scope: !1217, atomGroup: 29, atomRank: 1)
!1259 = distinct !DIAssignID()
!1260 = !DILocation(line: 607, column: 21, scope: !1217, atomGroup: 30, atomRank: 1)
!1261 = distinct !DIAssignID()
!1262 = !DILocation(line: 608, column: 13, scope: !1217)
!1263 = !DILocation(line: 609, column: 18, scope: !1264)
!1264 = distinct !DILexicalBlock(scope: !1217, file: !3, line: 609, column: 17)
!1265 = !DILocation(line: 0, scope: !871, inlinedAt: !1266)
!1266 = distinct !DILocation(line: 609, column: 18, scope: !1264)
!1267 = !DILocation(line: 625, column: 13, scope: !878, inlinedAt: !1266, atomGroup: 1, atomRank: 2)
!1268 = !DILocation(line: 625, column: 13, scope: !878, inlinedAt: !1266, atomGroup: 1, atomRank: 1)
!1269 = !DILocation(line: 609, column: 50, scope: !1264)
!1270 = !DILocation(line: 0, scope: !871, inlinedAt: !1271)
!1271 = distinct !DILocation(line: 609, column: 50, scope: !1264)
!1272 = !DILocation(line: 625, column: 13, scope: !878, inlinedAt: !1271, atomGroup: 1, atomRank: 2)
!1273 = !DILocation(line: 625, column: 13, scope: !878, inlinedAt: !1271, atomGroup: 1, atomRank: 1)
!1274 = !DILocation(line: 609, column: 82, scope: !1264)
!1275 = !DILocation(line: 0, scope: !871, inlinedAt: !1276)
!1276 = distinct !DILocation(line: 609, column: 82, scope: !1264)
!1277 = !DILocation(line: 625, column: 13, scope: !878, inlinedAt: !1276, atomGroup: 1, atomRank: 2)
!1278 = !DILocation(line: 625, column: 13, scope: !878, inlinedAt: !1276, atomGroup: 1, atomRank: 1)
!1279 = !DILocation(line: 610, column: 84, scope: !1280)
!1280 = distinct !DILexicalBlock(scope: !1264, file: !3, line: 609, column: 111)
!1281 = !DILocation(line: 610, column: 96, scope: !1280)
!1282 = !DILocation(line: 610, column: 88, scope: !1280)
!1283 = !DILocation(line: 610, column: 105, scope: !1280)
!1284 = !DILocation(line: 610, column: 24, scope: !1280)
!1285 = !DILocation(line: 610, column: 24, scope: !1280, atomGroup: 34, atomRank: 2)
!1286 = !DILocation(line: 611, column: 17, scope: !1280)
!1287 = !DILocation(line: 613, column: 13, scope: !1280)
!1288 = !DILocation(line: 614, column: 16, scope: !1217, atomGroup: 35, atomRank: 2)
!1289 = !DILocation(line: 586, column: 42, scope: !1209, atomGroup: 36, atomRank: 2)
!1290 = !DILocation(line: 586, column: 23, scope: !1209, atomGroup: 20, atomRank: 1)
!1291 = !DILocation(line: 586, column: 9, scope: !1210, atomGroup: 21, atomRank: 1)
!1292 = distinct !{!1292, !1215, !1293}
!1293 = !DILocation(line: 615, column: 9, scope: !1210)
!1294 = !DILocation(line: 616, column: 14, scope: !1210, atomGroup: 38, atomRank: 2)
!1295 = !DILocation(line: 584, column: 25, scope: !1206, atomGroup: 39, atomRank: 2)
!1296 = !DILocation(line: 584, column: 19, scope: !1206, atomGroup: 16, atomRank: 1)
!1297 = !DILocation(line: 584, column: 5, scope: !1110, atomGroup: 17, atomRank: 1)
!1298 = distinct !{!1298, !1299, !1300}
!1299 = !DILocation(line: 584, column: 5, scope: !1110)
!1300 = !DILocation(line: 617, column: 5, scope: !1110)
!1301 = !DILocation(line: 618, column: 5, scope: !1110)
!1302 = !DILocation(line: 619, column: 1, scope: !1110)
!1303 = !DILocation(line: 619, column: 1, scope: !1110, atomGroup: 41, atomRank: 1)
!1304 = !DISubprogram(name: "Vu0Cur_Push", scope: !3, file: !3, line: 122, type: !1305, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1305 = !DISubroutineType(types: !1306)
!1306 = !{null}
!1307 = !DISubprogram(name: "Vu0Cur_LoadMtx", scope: !3, file: !3, line: 123, type: !296, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1308 = !DISubprogram(name: "Mtx_MulVec4", scope: !3, file: !3, line: 120, type: !1309, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1309 = !DISubroutineType(types: !1310)
!1310 = !{null, !1311, !298, !1311}
!1311 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 64)
!1312 = !DISubprogram(name: "Vec4_Scale", scope: !3, file: !3, line: 118, type: !1313, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1313 = !DISubroutineType(types: !1314)
!1314 = !{null, !1311, !1311, !56}
!1315 = !DISubprogram(name: "Vec4_Add", scope: !3, file: !3, line: 117, type: !1316, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1316 = !DISubroutineType(types: !1317)
!1317 = !{null, !1311, !1311, !1311}
!1318 = !DISubprogram(name: "Vec4_Mul", scope: !3, file: !3, line: 125, type: !1316, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1319 = distinct !DISubprogram(name: "EftMesh_DrawTriClip", scope: !3, file: !3, line: 648, type: !1320, scopeLine: 648, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !1323, keyInstructions: true)
!1320 = !DISubroutineType(types: !1321)
!1321 = !{null, !1322, !28, !28, !28, !28, !28, !46, !28}
!1322 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !498, size: 64)
!1323 = !{!1324, !1325, !1326, !1327, !1328, !1329, !1330, !1331, !1332, !1336, !1338, !1340, !1341, !1342, !1343, !1344}
!1324 = !DILocalVariable(name: "v", arg: 1, scope: !1319, file: !3, line: 648, type: !1322)
!1325 = !DILocalVariable(name: "hasTex", arg: 2, scope: !1319, file: !3, line: 648, type: !28)
!1326 = !DILocalVariable(name: "blend", arg: 3, scope: !1319, file: !3, line: 648, type: !28)
!1327 = !DILocalVariable(name: "flag1", arg: 4, scope: !1319, file: !3, line: 648, type: !28)
!1328 = !DILocalVariable(name: "flag2", arg: 5, scope: !1319, file: !3, line: 648, type: !28)
!1329 = !DILocalVariable(name: "zflip", arg: 6, scope: !1319, file: !3, line: 648, type: !28)
!1330 = !DILocalVariable(name: "tex0", arg: 7, scope: !1319, file: !3, line: 648, type: !46)
!1331 = !DILocalVariable(name: "zOfs", arg: 8, scope: !1319, file: !3, line: 648, type: !28)
!1332 = !DILocalVariable(name: "portPoly", scope: !1319, file: !3, line: 653, type: !1333)
!1333 = !DICompositeType(tag: DW_TAG_array_type, baseType: !498, size: 6144, elements: !1334)
!1334 = !{!1335}
!1335 = !DISubrange(count: 16)
!1336 = !DILocalVariable(name: "scr", scope: !1319, file: !3, line: 657, type: !1337)
!1337 = !DICompositeType(tag: DW_TAG_array_type, baseType: !692, size: 1152, align: 128, elements: !504)
!1338 = !DILocalVariable(name: "stq", scope: !1319, file: !3, line: 658, type: !1339)
!1339 = !DICompositeType(tag: DW_TAG_array_type, baseType: !52, size: 1152, align: 128, elements: !504)
!1340 = !DILocalVariable(name: "plane", scope: !1319, file: !3, line: 659, type: !51)
!1341 = !DILocalVariable(name: "n", scope: !1319, file: !3, line: 660, type: !28)
!1342 = !DILocalVariable(name: "i", scope: !1319, file: !3, line: 661, type: !28)
!1343 = !DILocalVariable(name: "z", scope: !1319, file: !3, line: 662, type: !28)
!1344 = !DILocalVariable(name: "zp", scope: !1319, file: !3, line: 663, type: !50)
!1345 = distinct !DIAssignID()
!1346 = !DILocation(line: 0, scope: !1319)
!1347 = distinct !DIAssignID()
!1348 = distinct !DIAssignID()
!1349 = !DILocation(line: 653, column: 5, scope: !1319)
!1350 = !DILocation(line: 654, column: 5, scope: !1319, atomGroup: 1, atomRank: 1)
!1351 = distinct !DIAssignID()
!1352 = !DILocation(line: 657, column: 5, scope: !1319)
!1353 = !DILocation(line: 658, column: 5, scope: !1319)
!1354 = !DILocation(line: 665, column: 13, scope: !1319, atomGroup: 3, atomRank: 3)
!1355 = !DILocation(line: 665, column: 13, scope: !1319, atomGroup: 3, atomRank: 2)
!1356 = !DILocation(line: 668, column: 13, scope: !1357, atomGroup: 8, atomRank: 2)
!1357 = distinct !DILexicalBlock(scope: !1358, file: !3, line: 667, column: 29)
!1358 = distinct !DILexicalBlock(scope: !1319, file: !3, line: 667, column: 5)
!1359 = !DILocation(line: 669, column: 14, scope: !1357, atomGroup: 9, atomRank: 2)
!1360 = !DILocation(line: 668, column: 35, scope: !1357)
!1361 = !DILocation(line: 668, column: 13, scope: !1357, atomGroup: 142, atomRank: 2)
!1362 = !DILocation(line: 669, column: 14, scope: !1357, atomGroup: 143, atomRank: 2)
!1363 = !DILocation(line: 668, column: 13, scope: !1357, atomGroup: 147, atomRank: 2)
!1364 = !DILocation(line: 669, column: 14, scope: !1357, atomGroup: 148, atomRank: 2)
!1365 = !DILocation(line: 668, column: 13, scope: !1357, atomGroup: 152, atomRank: 2)
!1366 = !DILocation(line: 669, column: 14, scope: !1357, atomGroup: 153, atomRank: 2)
!1367 = !DILocation(line: 668, column: 13, scope: !1357, atomGroup: 157, atomRank: 2)
!1368 = !DILocation(line: 671, column: 11, scope: !1369, atomGroup: 12, atomRank: 2)
!1369 = distinct !DILexicalBlock(scope: !1319, file: !3, line: 671, column: 9)
!1370 = !DILocation(line: 671, column: 11, scope: !1369, atomGroup: 12, atomRank: 1)
!1371 = !DILocation(line: 674, column: 5, scope: !1319)
!1372 = !DILocation(line: 675, column: 18, scope: !1319, atomGroup: 14, atomRank: 3)
!1373 = !DILocation(line: 675, column: 10, scope: !1319, atomGroup: 14, atomRank: 2)
!1374 = !DILocation(line: 676, column: 19, scope: !1375, atomGroup: 140, atomRank: 1)
!1375 = distinct !DILexicalBlock(scope: !1319, file: !3, line: 676, column: 5)
!1376 = !DILocation(line: 676, column: 5, scope: !1319, atomGroup: 141, atomRank: 1)
!1377 = !DILocation(line: 676, column: 19, scope: !1375, atomGroup: 16, atomRank: 1)
!1378 = !DILocation(line: 677, column: 22, scope: !1379)
!1379 = distinct !DILexicalBlock(scope: !1375, file: !3, line: 676, column: 29)
!1380 = !DILocation(line: 677, column: 85, scope: !1379)
!1381 = !DILocation(line: 677, column: 90, scope: !1379)
!1382 = !DILocation(line: 677, column: 27, scope: !1379)
!1383 = !DILocation(line: 677, column: 24, scope: !1379)
!1384 = !DILocation(line: 677, column: 160, scope: !1379)
!1385 = !DILocation(line: 677, column: 101, scope: !1379)
!1386 = !DILocation(line: 677, column: 98, scope: !1379)
!1387 = !DILocation(line: 677, column: 169, scope: !1379)
!1388 = !DILocation(line: 677, column: 174, scope: !1379, atomGroup: 18, atomRank: 2)
!1389 = !DILocation(line: 678, column: 13, scope: !1390, atomGroup: 19, atomRank: 1)
!1390 = distinct !DILexicalBlock(scope: !1379, file: !3, line: 678, column: 13)
!1391 = !DILocation(line: 681, column: 22, scope: !1392, atomGroup: 21, atomRank: 2)
!1392 = distinct !DILexicalBlock(scope: !1379, file: !3, line: 681, column: 13)
!1393 = !DILocation(line: 681, column: 22, scope: !1392, atomGroup: 21, atomRank: 1)
!1394 = !DILocation(line: 682, column: 22, scope: !1395, atomGroup: 22, atomRank: 1)
!1395 = distinct !DILexicalBlock(scope: !1392, file: !3, line: 681, column: 34)
!1396 = distinct !DIAssignID()
!1397 = !DILocation(line: 684, column: 14, scope: !1398)
!1398 = distinct !DILexicalBlock(scope: !1379, file: !3, line: 684, column: 13)
!1399 = !DILocation(line: 683, column: 9, scope: !1395)
!1400 = !DILocation(line: 684, column: 85, scope: !1398, atomGroup: 23, atomRank: 2)
!1401 = !DILocation(line: 684, column: 85, scope: !1398, atomGroup: 23, atomRank: 1)
!1402 = !DILocation(line: 685, column: 85, scope: !1403, atomGroup: 24, atomRank: 1)
!1403 = distinct !DILexicalBlock(scope: !1398, file: !3, line: 684, column: 97)
!1404 = !DILocation(line: 686, column: 9, scope: !1403)
!1405 = !DILocation(line: 687, column: 14, scope: !1406)
!1406 = distinct !DILexicalBlock(scope: !1379, file: !3, line: 687, column: 13)
!1407 = !DILocation(line: 687, column: 81, scope: !1406, atomGroup: 25, atomRank: 2)
!1408 = !DILocation(line: 687, column: 81, scope: !1406, atomGroup: 25, atomRank: 1)
!1409 = !DILocation(line: 688, column: 81, scope: !1410, atomGroup: 26, atomRank: 1)
!1410 = distinct !DILexicalBlock(scope: !1406, file: !3, line: 687, column: 93)
!1411 = !DILocation(line: 689, column: 9, scope: !1410)
!1412 = !DILocation(line: 690, column: 13, scope: !1413)
!1413 = distinct !DILexicalBlock(scope: !1379, file: !3, line: 690, column: 13)
!1414 = !DILocation(line: 0, scope: !871, inlinedAt: !1415)
!1415 = distinct !DILocation(line: 690, column: 13, scope: !1413)
!1416 = !DILocation(line: 625, column: 13, scope: !878, inlinedAt: !1415, atomGroup: 1, atomRank: 2)
!1417 = !DILocation(line: 625, column: 13, scope: !878, inlinedAt: !1415, atomGroup: 1, atomRank: 1)
!1418 = !DILocation(line: 690, column: 64, scope: !1413)
!1419 = !DILocation(line: 690, column: 44, scope: !1413)
!1420 = !DILocation(line: 0, scope: !871, inlinedAt: !1421)
!1421 = distinct !DILocation(line: 690, column: 44, scope: !1413)
!1422 = !DILocation(line: 625, column: 13, scope: !878, inlinedAt: !1421, atomGroup: 1, atomRank: 2)
!1423 = !DILocation(line: 625, column: 13, scope: !878, inlinedAt: !1421, atomGroup: 1, atomRank: 1)
!1424 = !DILocation(line: 690, column: 99, scope: !1413)
!1425 = !DILocation(line: 690, column: 79, scope: !1413)
!1426 = !DILocation(line: 0, scope: !871, inlinedAt: !1427)
!1427 = distinct !DILocation(line: 690, column: 79, scope: !1413)
!1428 = !DILocation(line: 625, column: 13, scope: !878, inlinedAt: !1427, atomGroup: 1, atomRank: 2)
!1429 = !DILocation(line: 625, column: 13, scope: !878, inlinedAt: !1427, atomGroup: 1, atomRank: 1)
!1430 = !DILocation(line: 693, column: 36, scope: !1379)
!1431 = !DILocation(line: 693, column: 49, scope: !1379)
!1432 = !DILocation(line: 693, column: 127, scope: !1379)
!1433 = !DILocation(line: 693, column: 136, scope: !1379)
!1434 = !DILocation(line: 694, column: 55, scope: !1379)
!1435 = !DILocation(line: 694, column: 60, scope: !1379)
!1436 = !DILocation(line: 694, column: 77, scope: !1379)
!1437 = !DILocation(line: 694, column: 90, scope: !1379)
!1438 = !DILocation(line: 695, column: 28, scope: !1379)
!1439 = !DILocation(line: 693, column: 9, scope: !1379)
!1440 = !DILocation(line: 696, column: 5, scope: !1379, atomGroup: 32, atomRank: 1)
!1441 = !DILocation(line: 676, column: 25, scope: !1375, atomGroup: 31, atomRank: 2)
!1442 = !DILocation(line: 676, column: 5, scope: !1319, atomGroup: 17, atomRank: 1)
!1443 = distinct !{!1443, !1444, !1445}
!1444 = !DILocation(line: 676, column: 5, scope: !1319)
!1445 = !DILocation(line: 696, column: 5, scope: !1319)
!1446 = !DILocation(line: 697, column: 1, scope: !1319)
!1447 = !DILocation(line: 697, column: 1, scope: !1319, atomGroup: 33, atomRank: 1)
!1448 = !DISubprogram(name: "Vu0Cur_Pop", scope: !3, file: !3, line: 124, type: !1305, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1449 = distinct !DISubprogram(name: "EftMesh_DrawNowTriClip", scope: !3, file: !3, line: 702, type: !1450, scopeLine: 702, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !1452, keyInstructions: true)
!1450 = !DISubroutineType(types: !1451)
!1451 = !{null, !1322, !46, !28}
!1452 = !{!1453, !1454, !1455, !1456, !1457, !1458, !1459, !1460, !1461, !1462}
!1453 = !DILocalVariable(name: "v", arg: 1, scope: !1449, file: !3, line: 702, type: !1322)
!1454 = !DILocalVariable(name: "tex0", arg: 2, scope: !1449, file: !3, line: 702, type: !46)
!1455 = !DILocalVariable(name: "abe", arg: 3, scope: !1449, file: !3, line: 702, type: !28)
!1456 = !DILocalVariable(name: "portPoly", scope: !1449, file: !3, line: 707, type: !1333)
!1457 = !DILocalVariable(name: "scr", scope: !1449, file: !3, line: 711, type: !1337)
!1458 = !DILocalVariable(name: "stq", scope: !1449, file: !3, line: 712, type: !1339)
!1459 = !DILocalVariable(name: "plane", scope: !1449, file: !3, line: 713, type: !51)
!1460 = !DILocalVariable(name: "n", scope: !1449, file: !3, line: 714, type: !28)
!1461 = !DILocalVariable(name: "i", scope: !1449, file: !3, line: 715, type: !28)
!1462 = !DILocalVariable(name: "zp", scope: !1449, file: !3, line: 716, type: !50)
!1463 = distinct !DIAssignID()
!1464 = !DILocation(line: 0, scope: !1449)
!1465 = distinct !DIAssignID()
!1466 = distinct !DIAssignID()
!1467 = !DILocation(line: 707, column: 5, scope: !1449)
!1468 = !DILocation(line: 708, column: 5, scope: !1449, atomGroup: 1, atomRank: 1)
!1469 = distinct !DIAssignID()
!1470 = !DILocation(line: 711, column: 5, scope: !1449)
!1471 = !DILocation(line: 712, column: 5, scope: !1449)
!1472 = !DILocation(line: 718, column: 13, scope: !1449, atomGroup: 3, atomRank: 3)
!1473 = !DILocation(line: 718, column: 13, scope: !1449, atomGroup: 3, atomRank: 2)
!1474 = !DILocation(line: 721, column: 13, scope: !1475, atomGroup: 8, atomRank: 2)
!1475 = distinct !DILexicalBlock(scope: !1476, file: !3, line: 720, column: 29)
!1476 = distinct !DILexicalBlock(scope: !1449, file: !3, line: 720, column: 5)
!1477 = !DILocation(line: 722, column: 14, scope: !1475, atomGroup: 9, atomRank: 2)
!1478 = !DILocation(line: 721, column: 35, scope: !1475)
!1479 = !DILocation(line: 721, column: 13, scope: !1475, atomGroup: 180, atomRank: 2)
!1480 = !DILocation(line: 722, column: 14, scope: !1475, atomGroup: 181, atomRank: 2)
!1481 = !DILocation(line: 721, column: 13, scope: !1475, atomGroup: 185, atomRank: 2)
!1482 = !DILocation(line: 722, column: 14, scope: !1475, atomGroup: 186, atomRank: 2)
!1483 = !DILocation(line: 721, column: 13, scope: !1475, atomGroup: 190, atomRank: 2)
!1484 = !DILocation(line: 722, column: 14, scope: !1475, atomGroup: 191, atomRank: 2)
!1485 = !DILocation(line: 721, column: 13, scope: !1475, atomGroup: 195, atomRank: 2)
!1486 = !DILocation(line: 724, column: 11, scope: !1487, atomGroup: 12, atomRank: 2)
!1487 = distinct !DILexicalBlock(scope: !1449, file: !3, line: 724, column: 9)
!1488 = !DILocation(line: 724, column: 11, scope: !1487, atomGroup: 12, atomRank: 1)
!1489 = !DILocation(line: 727, column: 5, scope: !1449)
!1490 = !DILocation(line: 728, column: 18, scope: !1449, atomGroup: 14, atomRank: 3)
!1491 = !DILocation(line: 728, column: 10, scope: !1449, atomGroup: 14, atomRank: 2)
!1492 = !DILocation(line: 729, column: 19, scope: !1493, atomGroup: 178, atomRank: 1)
!1493 = distinct !DILexicalBlock(scope: !1449, file: !3, line: 729, column: 5)
!1494 = !DILocation(line: 729, column: 5, scope: !1449, atomGroup: 179, atomRank: 1)
!1495 = !DILocation(line: 729, column: 19, scope: !1493, atomGroup: 16, atomRank: 1)
!1496 = !DILocation(line: 730, column: 20, scope: !1497)
!1497 = distinct !DILexicalBlock(scope: !1498, file: !3, line: 730, column: 13)
!1498 = distinct !DILexicalBlock(scope: !1493, file: !3, line: 729, column: 29)
!1499 = !DILocation(line: 730, column: 22, scope: !1497, atomGroup: 18, atomRank: 2)
!1500 = !DILocation(line: 730, column: 22, scope: !1497, atomGroup: 18, atomRank: 1)
!1501 = !DILocation(line: 731, column: 22, scope: !1502, atomGroup: 19, atomRank: 1)
!1502 = distinct !DILexicalBlock(scope: !1497, file: !3, line: 730, column: 34)
!1503 = distinct !DIAssignID()
!1504 = !DILocation(line: 732, column: 9, scope: !1502)
!1505 = !DILocation(line: 733, column: 21, scope: !1506)
!1506 = distinct !DILexicalBlock(scope: !1498, file: !3, line: 733, column: 13)
!1507 = !DILocation(line: 733, column: 15, scope: !1506)
!1508 = !DILocation(line: 733, column: 26, scope: !1506)
!1509 = !DILocation(line: 733, column: 13, scope: !1506)
!1510 = !DILocation(line: 733, column: 32, scope: !1506, atomGroup: 20, atomRank: 2)
!1511 = !DILocation(line: 733, column: 32, scope: !1506, atomGroup: 20, atomRank: 1)
!1512 = !DILocation(line: 734, column: 32, scope: !1513, atomGroup: 21, atomRank: 1)
!1513 = distinct !DILexicalBlock(scope: !1506, file: !3, line: 733, column: 44)
!1514 = !DILocation(line: 735, column: 9, scope: !1513)
!1515 = !DILocation(line: 736, column: 73, scope: !1516)
!1516 = distinct !DILexicalBlock(scope: !1498, file: !3, line: 736, column: 13)
!1517 = !DILocation(line: 736, column: 14, scope: !1516)
!1518 = !DILocation(line: 736, column: 81, scope: !1516, atomGroup: 22, atomRank: 2)
!1519 = !DILocation(line: 736, column: 81, scope: !1516, atomGroup: 22, atomRank: 1)
!1520 = !DILocation(line: 737, column: 81, scope: !1521, atomGroup: 23, atomRank: 1)
!1521 = distinct !DILexicalBlock(scope: !1516, file: !3, line: 736, column: 93)
!1522 = !DILocation(line: 738, column: 9, scope: !1521)
!1523 = !DILocation(line: 739, column: 13, scope: !1524)
!1524 = distinct !DILexicalBlock(scope: !1498, file: !3, line: 739, column: 13)
!1525 = !DILocation(line: 0, scope: !871, inlinedAt: !1526)
!1526 = distinct !DILocation(line: 739, column: 13, scope: !1524)
!1527 = !DILocation(line: 625, column: 13, scope: !878, inlinedAt: !1526, atomGroup: 1, atomRank: 2)
!1528 = !DILocation(line: 625, column: 13, scope: !878, inlinedAt: !1526, atomGroup: 1, atomRank: 1)
!1529 = !DILocation(line: 739, column: 44, scope: !1524)
!1530 = !DILocation(line: 0, scope: !871, inlinedAt: !1531)
!1531 = distinct !DILocation(line: 739, column: 44, scope: !1524)
!1532 = !DILocation(line: 625, column: 13, scope: !878, inlinedAt: !1531, atomGroup: 1, atomRank: 2)
!1533 = !DILocation(line: 625, column: 13, scope: !878, inlinedAt: !1531, atomGroup: 1, atomRank: 1)
!1534 = !DILocation(line: 739, column: 75, scope: !1524)
!1535 = !DILocation(line: 0, scope: !871, inlinedAt: !1536)
!1536 = distinct !DILocation(line: 739, column: 75, scope: !1524)
!1537 = !DILocation(line: 625, column: 13, scope: !878, inlinedAt: !1536, atomGroup: 1, atomRank: 2)
!1538 = !DILocation(line: 625, column: 13, scope: !878, inlinedAt: !1536, atomGroup: 1, atomRank: 1)
!1539 = !DILocation(line: 742, column: 48, scope: !1498)
!1540 = !DILocation(line: 742, column: 126, scope: !1498)
!1541 = !DILocation(line: 742, column: 135, scope: !1498)
!1542 = !DILocation(line: 743, column: 54, scope: !1498)
!1543 = !DILocation(line: 743, column: 59, scope: !1498)
!1544 = !DILocation(line: 743, column: 76, scope: !1498)
!1545 = !DILocation(line: 743, column: 89, scope: !1498)
!1546 = !DILocation(line: 742, column: 9, scope: !1498)
!1547 = !DILocation(line: 744, column: 5, scope: !1498, atomGroup: 29, atomRank: 1)
!1548 = !DILocation(line: 729, column: 25, scope: !1493, atomGroup: 28, atomRank: 2)
!1549 = !DILocation(line: 729, column: 5, scope: !1449, atomGroup: 17, atomRank: 1)
!1550 = distinct !{!1550, !1551, !1552}
!1551 = !DILocation(line: 729, column: 5, scope: !1449)
!1552 = !DILocation(line: 744, column: 5, scope: !1449)
!1553 = !DILocation(line: 745, column: 1, scope: !1449)
!1554 = !DILocation(line: 745, column: 1, scope: !1449, atomGroup: 30, atomRank: 1)
!1555 = !DISubprogram(name: "Vu0Cur_ProjectPointsStq", scope: !3, file: !3, line: 126, type: !1556, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1556 = !DISubroutineType(types: !1557)
!1557 = !{!28, !1558, !1311, !1311, !1311, !28}
!1558 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !692, size: 64)
!1559 = !DILocation(line: 0, scope: !871)
!1560 = !DILocation(line: 625, column: 11, scope: !878)
!1561 = !DILocation(line: 625, column: 13, scope: !878, atomGroup: 1, atomRank: 2)
!1562 = !DILocation(line: 625, column: 13, scope: !878, atomGroup: 1, atomRank: 1)
!1563 = !DILocation(line: 628, column: 11, scope: !1564)
!1564 = distinct !DILexicalBlock(scope: !871, file: !3, line: 628, column: 9)
!1565 = !DILocation(line: 628, column: 13, scope: !1564, atomGroup: 3, atomRank: 1)
!1566 = !DILocation(line: 634, column: 11, scope: !1567)
!1567 = distinct !DILexicalBlock(scope: !871, file: !3, line: 634, column: 9)
!1568 = !DILocation(line: 634, column: 13, scope: !1567, atomGroup: 7, atomRank: 2)
!1569 = !DILocation(line: 634, column: 13, scope: !1567, atomGroup: 7, atomRank: 1)
!1570 = !DILocation(line: 637, column: 13, scope: !1571, atomGroup: 9, atomRank: 2)
!1571 = distinct !DILexicalBlock(scope: !871, file: !3, line: 637, column: 9)
!1572 = !DILocation(line: 641, column: 1, scope: !871, atomGroup: 12, atomRank: 1)
!1573 = distinct !DISubprogram(name: "EftMesh_QueueTri", scope: !3, file: !3, line: 827, type: !1574, scopeLine: 829, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !1577, keyInstructions: true)
!1574 = !DISubroutineType(types: !1575)
!1575 = !{null, !1558, !1558, !1558, !1576, !1576, !1576, !1576, !1576, !1576, !28, !28, !28, !28, !28, !46}
!1576 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 64)
!1577 = !{!1578, !1579, !1580, !1581, !1582, !1583, !1584, !1585, !1586, !1587, !1588, !1589, !1590, !1591, !1592, !1593, !1594, !1597, !1598, !1605, !1608, !1609, !1610, !1611, !1613, !1614}
!1578 = !DILocalVariable(name: "p0", arg: 1, scope: !1573, file: !3, line: 827, type: !1558)
!1579 = !DILocalVariable(name: "p1", arg: 2, scope: !1573, file: !3, line: 827, type: !1558)
!1580 = !DILocalVariable(name: "p2", arg: 3, scope: !1573, file: !3, line: 827, type: !1558)
!1581 = !DILocalVariable(name: "c0", arg: 4, scope: !1573, file: !3, line: 827, type: !1576)
!1582 = !DILocalVariable(name: "c1", arg: 5, scope: !1573, file: !3, line: 827, type: !1576)
!1583 = !DILocalVariable(name: "c2", arg: 6, scope: !1573, file: !3, line: 827, type: !1576)
!1584 = !DILocalVariable(name: "t0", arg: 7, scope: !1573, file: !3, line: 828, type: !1576)
!1585 = !DILocalVariable(name: "t1", arg: 8, scope: !1573, file: !3, line: 828, type: !1576)
!1586 = !DILocalVariable(name: "t2", arg: 9, scope: !1573, file: !3, line: 828, type: !1576)
!1587 = !DILocalVariable(name: "repeat", arg: 10, scope: !1573, file: !3, line: 828, type: !28)
!1588 = !DILocalVariable(name: "flag2", arg: 11, scope: !1573, file: !3, line: 828, type: !28)
!1589 = !DILocalVariable(name: "hasTex", arg: 12, scope: !1573, file: !3, line: 828, type: !28)
!1590 = !DILocalVariable(name: "layer", arg: 13, scope: !1573, file: !3, line: 828, type: !28)
!1591 = !DILocalVariable(name: "z", arg: 14, scope: !1573, file: !3, line: 828, type: !28)
!1592 = !DILocalVariable(name: "tex0", arg: 15, scope: !1573, file: !3, line: 829, type: !46)
!1593 = !DILocalVariable(name: "abe", scope: !1573, file: !3, line: 830, type: !121)
!1594 = !DILocalVariable(name: "p", scope: !1595, file: !3, line: 840, type: !60)
!1595 = distinct !DILexicalBlock(scope: !1596, file: !3, line: 839, column: 17)
!1596 = distinct !DILexicalBlock(scope: !1573, file: !3, line: 839, column: 9)
!1597 = !DILocalVariable(name: "l", scope: !1595, file: !3, line: 841, type: !28)
!1598 = !DILocalVariable(name: "e", scope: !1595, file: !3, line: 842, type: !1599)
!1599 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1600, size: 32)
!1600 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAdOtEntry", file: !3, line: 37, baseType: !1601)
!1601 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAdOtEntry", file: !3, line: 34, size: 64, elements: !1602)
!1602 = !{!1603, !1604}
!1603 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !1601, file: !3, line: 35, baseType: !75, size: 32)
!1604 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !1601, file: !3, line: 36, baseType: !75, size: 32, offset: 32)
!1605 = !DILocalVariable(name: "p", scope: !1606, file: !3, line: 871, type: !81)
!1606 = distinct !DILexicalBlock(scope: !1607, file: !3, line: 870, column: 17)
!1607 = distinct !DILexicalBlock(scope: !1573, file: !3, line: 870, column: 9)
!1608 = !DILocalVariable(name: "ctx", scope: !1606, file: !3, line: 872, type: !28)
!1609 = !DILocalVariable(name: "l", scope: !1606, file: !3, line: 873, type: !28)
!1610 = !DILocalVariable(name: "e", scope: !1606, file: !3, line: 874, type: !1599)
!1611 = !DILocalVariable(name: "p", scope: !1612, file: !3, line: 934, type: !123)
!1612 = distinct !DILexicalBlock(scope: !1607, file: !3, line: 933, column: 12)
!1613 = !DILocalVariable(name: "l", scope: !1612, file: !3, line: 935, type: !28)
!1614 = !DILocalVariable(name: "e", scope: !1612, file: !3, line: 936, type: !1599)
!1615 = !DILocation(line: 0, scope: !1573)
!1616 = !DILocation(line: 832, column: 13, scope: !1617)
!1617 = distinct !DILexicalBlock(scope: !1573, file: !3, line: 832, column: 9)
!1618 = !DILocation(line: 832, column: 15, scope: !1617, atomGroup: 2, atomRank: 2)
!1619 = !DILocation(line: 832, column: 31, scope: !1617, atomGroup: 2, atomRank: 1)
!1620 = !DILocation(line: 832, column: 38, scope: !1617)
!1621 = !DILocation(line: 832, column: 40, scope: !1617, atomGroup: 3, atomRank: 2)
!1622 = !DILocation(line: 832, column: 56, scope: !1617, atomGroup: 3, atomRank: 1)
!1623 = !DILocation(line: 832, column: 63, scope: !1617)
!1624 = !DILocation(line: 832, column: 65, scope: !1617, atomGroup: 4, atomRank: 2)
!1625 = !DILocation(line: 832, column: 56, scope: !1617, atomGroup: 4, atomRank: 1)
!1626 = !DILocation(line: 835, column: 15, scope: !1627, atomGroup: 6, atomRank: 2)
!1627 = distinct !DILexicalBlock(scope: !1573, file: !3, line: 835, column: 9)
!1628 = !DILocation(line: 835, column: 15, scope: !1627, atomGroup: 6, atomRank: 1)
!1629 = !DILocation(line: 839, column: 9, scope: !1596, atomGroup: 9, atomRank: 2)
!1630 = !DILocation(line: 839, column: 9, scope: !1596, atomGroup: 9, atomRank: 1)
!1631 = !DILocation(line: 0, scope: !1595)
!1632 = !DILocation(line: 845, column: 15, scope: !1633, atomGroup: 11, atomRank: 2)
!1633 = distinct !DILexicalBlock(scope: !1595, file: !3, line: 845, column: 13)
!1634 = !DILocation(line: 845, column: 15, scope: !1633, atomGroup: 11, atomRank: 1)
!1635 = !DILocation(line: 848, column: 15, scope: !1636, atomGroup: 13, atomRank: 2)
!1636 = distinct !DILexicalBlock(scope: !1595, file: !3, line: 848, column: 13)
!1637 = !DILocation(line: 848, column: 15, scope: !1636, atomGroup: 13, atomRank: 1)
!1638 = !DILocation(line: 849, column: 18, scope: !1639)
!1639 = distinct !DILexicalBlock(scope: !1636, file: !3, line: 848, column: 20)
!1640 = !DILocation(line: 850, column: 9, scope: !1639)
!1641 = !DILocation(line: 850, column: 22, scope: !1642, atomGroup: 15, atomRank: 2)
!1642 = distinct !DILexicalBlock(scope: !1636, file: !3, line: 850, column: 20)
!1643 = !DILocation(line: 0, scope: !1642)
!1644 = !DILocation(line: 850, column: 22, scope: !1642, atomGroup: 15, atomRank: 1)
!1645 = !DILocation(line: 851, column: 18, scope: !1646)
!1646 = distinct !DILexicalBlock(scope: !1642, file: !3, line: 850, column: 33)
!1647 = !DILocation(line: 852, column: 9, scope: !1646)
!1648 = !DILocation(line: 853, column: 18, scope: !1649)
!1649 = distinct !DILexicalBlock(scope: !1642, file: !3, line: 852, column: 16)
!1650 = !DILocation(line: 0, scope: !1636)
!1651 = !DILocation(line: 855, column: 48, scope: !1595, atomGroup: 18, atomRank: 2)
!1652 = !DILocation(line: 856, column: 43, scope: !1595, atomGroup: 19, atomRank: 2)
!1653 = !DILocation(line: 856, column: 16, scope: !1595, atomGroup: 19, atomRank: 1)
!1654 = !DILocation(line: 857, column: 19, scope: !1595, atomGroup: 20, atomRank: 1)
!1655 = !DILocation(line: 858, column: 12, scope: !1595)
!1656 = !DILocation(line: 858, column: 17, scope: !1595, atomGroup: 21, atomRank: 1)
!1657 = !DILocation(line: 859, column: 12, scope: !1595)
!1658 = !DILocation(line: 859, column: 17, scope: !1595, atomGroup: 22, atomRank: 1)
!1659 = !DILocation(line: 860, column: 12, scope: !1595)
!1660 = !DILocation(line: 860, column: 19, scope: !1595, atomGroup: 23, atomRank: 1)
!1661 = !DILocation(line: 861, column: 12, scope: !1595)
!1662 = !DILocation(line: 861, column: 17, scope: !1595, atomGroup: 24, atomRank: 1)
!1663 = !DILocation(line: 862, column: 12, scope: !1595)
!1664 = !DILocation(line: 862, column: 18, scope: !1595, atomGroup: 25, atomRank: 1)
!1665 = !DILocation(line: 863, column: 12, scope: !1595)
!1666 = !DILocation(line: 863, column: 18, scope: !1595, atomGroup: 26, atomRank: 1)
!1667 = !DILocation(line: 864, column: 12, scope: !1595)
!1668 = !DILocation(line: 864, column: 17, scope: !1595, atomGroup: 27, atomRank: 1)
!1669 = !DILocation(line: 865, column: 12, scope: !1595)
!1670 = !DILocation(line: 865, column: 18, scope: !1595, atomGroup: 28, atomRank: 1)
!1671 = !DILocation(line: 866, column: 12, scope: !1595)
!1672 = !DILocation(line: 866, column: 18, scope: !1595, atomGroup: 29, atomRank: 1)
!1673 = !DILocation(line: 867, column: 12, scope: !1595)
!1674 = !DILocation(line: 867, column: 18, scope: !1595)
!1675 = !DILocation(line: 867, column: 23, scope: !1595, atomGroup: 30, atomRank: 1)
!1676 = !DILocation(line: 868, column: 17, scope: !1595, atomGroup: 31, atomRank: 1)
!1677 = !DILocation(line: 869, column: 5, scope: !1595)
!1678 = !DILocation(line: 870, column: 9, scope: !1607, atomGroup: 32, atomRank: 2)
!1679 = !DILocation(line: 0, scope: !1607)
!1680 = !DILocation(line: 870, column: 9, scope: !1607, atomGroup: 32, atomRank: 1)
!1681 = !DILocation(line: 0, scope: !1606)
!1682 = !DILocation(line: 876, column: 43, scope: !1606, atomGroup: 34, atomRank: 2)
!1683 = !DILocation(line: 876, column: 16, scope: !1606, atomGroup: 34, atomRank: 1)
!1684 = !DILocation(line: 877, column: 21, scope: !1606, atomGroup: 35, atomRank: 3)
!1685 = !DILocation(line: 878, column: 35, scope: !1606)
!1686 = !DILocation(line: 878, column: 53, scope: !1606, atomGroup: 36, atomRank: 2)
!1687 = !DILocation(line: 878, column: 12, scope: !1606)
!1688 = !DILocation(line: 878, column: 17, scope: !1606, atomGroup: 36, atomRank: 1)
!1689 = !DILocation(line: 879, column: 19, scope: !1606, atomGroup: 37, atomRank: 1)
!1690 = !DILocation(line: 880, column: 12, scope: !1606)
!1691 = !DILocation(line: 880, column: 17, scope: !1606, atomGroup: 38, atomRank: 1)
!1692 = !DILocation(line: 881, column: 12, scope: !1606)
!1693 = !DILocation(line: 881, column: 17, scope: !1606, atomGroup: 39, atomRank: 1)
!1694 = !DILocation(line: 882, column: 12, scope: !1606)
!1695 = !DILocation(line: 882, column: 19, scope: !1606, atomGroup: 40, atomRank: 1)
!1696 = !DILocation(line: 883, column: 35, scope: !1606, atomGroup: 41, atomRank: 2)
!1697 = !DILocation(line: 883, column: 12, scope: !1606)
!1698 = !DILocation(line: 883, column: 17, scope: !1606, atomGroup: 41, atomRank: 1)
!1699 = !DILocation(line: 884, column: 12, scope: !1606)
!1700 = !DILocation(line: 884, column: 17, scope: !1606, atomGroup: 42, atomRank: 1)
!1701 = !DILocation(line: 885, column: 12, scope: !1606)
!1702 = !DILocation(line: 885, column: 16, scope: !1606, atomGroup: 43, atomRank: 1)
!1703 = !DILocation(line: 886, column: 31, scope: !1606, atomGroup: 44, atomRank: 3)
!1704 = !DILocation(line: 886, column: 27, scope: !1606, atomGroup: 44, atomRank: 2)
!1705 = !DILocation(line: 886, column: 12, scope: !1606)
!1706 = !DILocation(line: 886, column: 25, scope: !1606, atomGroup: 44, atomRank: 1)
!1707 = !DILocation(line: 887, column: 31, scope: !1606)
!1708 = !DILocation(line: 887, column: 31, scope: !1606, atomGroup: 45, atomRank: 3)
!1709 = !DILocation(line: 887, column: 27, scope: !1606, atomGroup: 45, atomRank: 2)
!1710 = !DILocation(line: 887, column: 23, scope: !1606)
!1711 = !DILocation(line: 887, column: 25, scope: !1606, atomGroup: 45, atomRank: 1)
!1712 = !DILocation(line: 888, column: 31, scope: !1606)
!1713 = !DILocation(line: 888, column: 31, scope: !1606, atomGroup: 46, atomRank: 3)
!1714 = !DILocation(line: 888, column: 27, scope: !1606, atomGroup: 46, atomRank: 2)
!1715 = !DILocation(line: 888, column: 23, scope: !1606)
!1716 = !DILocation(line: 888, column: 25, scope: !1606, atomGroup: 46, atomRank: 1)
!1717 = !DILocation(line: 889, column: 31, scope: !1606, atomGroup: 47, atomRank: 3)
!1718 = !DILocation(line: 889, column: 27, scope: !1606, atomGroup: 47, atomRank: 2)
!1719 = !DILocation(line: 889, column: 23, scope: !1606)
!1720 = !DILocation(line: 889, column: 25, scope: !1606, atomGroup: 47, atomRank: 1)
!1721 = !DILocation(line: 890, column: 31, scope: !1606)
!1722 = !DILocation(line: 890, column: 31, scope: !1606, atomGroup: 48, atomRank: 2)
!1723 = !DILocation(line: 890, column: 23, scope: !1606)
!1724 = !DILocation(line: 890, column: 25, scope: !1606, atomGroup: 48, atomRank: 1)
!1725 = !DILocation(line: 891, column: 31, scope: !1606, atomGroup: 49, atomRank: 3)
!1726 = !DILocation(line: 891, column: 27, scope: !1606, atomGroup: 49, atomRank: 2)
!1727 = !DILocation(line: 891, column: 9, scope: !1606)
!1728 = !DILocation(line: 891, column: 25, scope: !1606, atomGroup: 49, atomRank: 1)
!1729 = !DILocation(line: 892, column: 31, scope: !1606)
!1730 = !DILocation(line: 892, column: 31, scope: !1606, atomGroup: 50, atomRank: 3)
!1731 = !DILocation(line: 892, column: 27, scope: !1606, atomGroup: 50, atomRank: 2)
!1732 = !DILocation(line: 892, column: 23, scope: !1606)
!1733 = !DILocation(line: 892, column: 25, scope: !1606, atomGroup: 50, atomRank: 1)
!1734 = !DILocation(line: 893, column: 31, scope: !1606)
!1735 = !DILocation(line: 893, column: 31, scope: !1606, atomGroup: 51, atomRank: 3)
!1736 = !DILocation(line: 893, column: 27, scope: !1606, atomGroup: 51, atomRank: 2)
!1737 = !DILocation(line: 893, column: 23, scope: !1606)
!1738 = !DILocation(line: 893, column: 25, scope: !1606, atomGroup: 51, atomRank: 1)
!1739 = !DILocation(line: 894, column: 31, scope: !1606)
!1740 = !DILocation(line: 894, column: 31, scope: !1606, atomGroup: 52, atomRank: 3)
!1741 = !DILocation(line: 894, column: 27, scope: !1606, atomGroup: 52, atomRank: 2)
!1742 = !DILocation(line: 894, column: 23, scope: !1606)
!1743 = !DILocation(line: 894, column: 25, scope: !1606, atomGroup: 52, atomRank: 1)
!1744 = !DILocation(line: 895, column: 31, scope: !1606)
!1745 = !DILocation(line: 895, column: 31, scope: !1606, atomGroup: 53, atomRank: 2)
!1746 = !DILocation(line: 895, column: 23, scope: !1606)
!1747 = !DILocation(line: 895, column: 25, scope: !1606, atomGroup: 53, atomRank: 1)
!1748 = !DILocation(line: 896, column: 31, scope: !1606, atomGroup: 54, atomRank: 3)
!1749 = !DILocation(line: 896, column: 27, scope: !1606, atomGroup: 54, atomRank: 2)
!1750 = !DILocation(line: 896, column: 9, scope: !1606)
!1751 = !DILocation(line: 896, column: 25, scope: !1606, atomGroup: 54, atomRank: 1)
!1752 = !DILocation(line: 897, column: 31, scope: !1606)
!1753 = !DILocation(line: 897, column: 31, scope: !1606, atomGroup: 55, atomRank: 3)
!1754 = !DILocation(line: 897, column: 27, scope: !1606, atomGroup: 55, atomRank: 2)
!1755 = !DILocation(line: 897, column: 23, scope: !1606)
!1756 = !DILocation(line: 897, column: 25, scope: !1606, atomGroup: 55, atomRank: 1)
!1757 = !DILocation(line: 898, column: 31, scope: !1606)
!1758 = !DILocation(line: 898, column: 31, scope: !1606, atomGroup: 56, atomRank: 3)
!1759 = !DILocation(line: 898, column: 27, scope: !1606, atomGroup: 56, atomRank: 2)
!1760 = !DILocation(line: 898, column: 23, scope: !1606)
!1761 = !DILocation(line: 898, column: 25, scope: !1606, atomGroup: 56, atomRank: 1)
!1762 = !DILocation(line: 899, column: 31, scope: !1606)
!1763 = !DILocation(line: 899, column: 31, scope: !1606, atomGroup: 57, atomRank: 3)
!1764 = !DILocation(line: 899, column: 27, scope: !1606, atomGroup: 57, atomRank: 2)
!1765 = !DILocation(line: 899, column: 23, scope: !1606)
!1766 = !DILocation(line: 899, column: 25, scope: !1606, atomGroup: 57, atomRank: 1)
!1767 = !DILocation(line: 900, column: 31, scope: !1606)
!1768 = !DILocation(line: 900, column: 31, scope: !1606, atomGroup: 58, atomRank: 2)
!1769 = !DILocation(line: 900, column: 23, scope: !1606)
!1770 = !DILocation(line: 900, column: 25, scope: !1606, atomGroup: 58, atomRank: 1)
!1771 = !DILocation(line: 901, column: 12, scope: !1606)
!1772 = !DILocation(line: 901, column: 17, scope: !1606, atomGroup: 59, atomRank: 1)
!1773 = !DILocation(line: 902, column: 28, scope: !1606, atomGroup: 60, atomRank: 2)
!1774 = !DILocation(line: 902, column: 17, scope: !1606)
!1775 = !DILocation(line: 902, column: 22, scope: !1606, atomGroup: 60, atomRank: 1)
!1776 = !DILocation(line: 903, column: 28, scope: !1606)
!1777 = !DILocation(line: 903, column: 28, scope: !1606, atomGroup: 61, atomRank: 2)
!1778 = !DILocation(line: 903, column: 20, scope: !1606)
!1779 = !DILocation(line: 903, column: 22, scope: !1606, atomGroup: 61, atomRank: 1)
!1780 = !DILocation(line: 904, column: 28, scope: !1606, atomGroup: 62, atomRank: 2)
!1781 = !DILocation(line: 904, column: 17, scope: !1606)
!1782 = !DILocation(line: 904, column: 22, scope: !1606, atomGroup: 62, atomRank: 1)
!1783 = !DILocation(line: 905, column: 28, scope: !1606)
!1784 = !DILocation(line: 905, column: 28, scope: !1606, atomGroup: 63, atomRank: 2)
!1785 = !DILocation(line: 905, column: 20, scope: !1606)
!1786 = !DILocation(line: 905, column: 22, scope: !1606, atomGroup: 63, atomRank: 1)
!1787 = !DILocation(line: 906, column: 28, scope: !1606, atomGroup: 64, atomRank: 2)
!1788 = !DILocation(line: 906, column: 17, scope: !1606)
!1789 = !DILocation(line: 906, column: 22, scope: !1606, atomGroup: 64, atomRank: 1)
!1790 = !DILocation(line: 907, column: 28, scope: !1606)
!1791 = !DILocation(line: 907, column: 28, scope: !1606, atomGroup: 65, atomRank: 2)
!1792 = !DILocation(line: 907, column: 20, scope: !1606)
!1793 = !DILocation(line: 907, column: 22, scope: !1606, atomGroup: 65, atomRank: 1)
!1794 = !DILocation(line: 908, column: 29, scope: !1606)
!1795 = !DILocation(line: 908, column: 17, scope: !1606)
!1796 = !DILocation(line: 908, column: 23, scope: !1606)
!1797 = !DILocation(line: 908, column: 23, scope: !1606, atomGroup: 66, atomRank: 2)
!1798 = !DILocation(line: 908, column: 23, scope: !1606, atomGroup: 66, atomRank: 1)
!1799 = !DILocation(line: 909, column: 29, scope: !1606)
!1800 = !DILocation(line: 909, column: 23, scope: !1606)
!1801 = !DILocation(line: 909, column: 23, scope: !1606, atomGroup: 67, atomRank: 2)
!1802 = !DILocation(line: 909, column: 23, scope: !1606, atomGroup: 67, atomRank: 1)
!1803 = !DILocation(line: 910, column: 29, scope: !1606)
!1804 = !DILocation(line: 910, column: 23, scope: !1606)
!1805 = !DILocation(line: 910, column: 23, scope: !1606, atomGroup: 68, atomRank: 2)
!1806 = !DILocation(line: 911, column: 23, scope: !1606, atomGroup: 69, atomRank: 2)
!1807 = !DILocation(line: 911, column: 23, scope: !1606, atomGroup: 69, atomRank: 1)
!1808 = !DILocation(line: 912, column: 29, scope: !1606)
!1809 = !DILocation(line: 912, column: 17, scope: !1606)
!1810 = !DILocation(line: 912, column: 23, scope: !1606)
!1811 = !DILocation(line: 912, column: 23, scope: !1606, atomGroup: 70, atomRank: 2)
!1812 = !DILocation(line: 912, column: 23, scope: !1606, atomGroup: 70, atomRank: 1)
!1813 = !DILocation(line: 913, column: 29, scope: !1606)
!1814 = !DILocation(line: 913, column: 23, scope: !1606)
!1815 = !DILocation(line: 913, column: 23, scope: !1606, atomGroup: 71, atomRank: 2)
!1816 = !DILocation(line: 913, column: 23, scope: !1606, atomGroup: 71, atomRank: 1)
!1817 = !DILocation(line: 914, column: 29, scope: !1606)
!1818 = !DILocation(line: 914, column: 23, scope: !1606)
!1819 = !DILocation(line: 914, column: 23, scope: !1606, atomGroup: 72, atomRank: 2)
!1820 = !DILocation(line: 915, column: 23, scope: !1606, atomGroup: 73, atomRank: 2)
!1821 = !DILocation(line: 915, column: 23, scope: !1606, atomGroup: 73, atomRank: 1)
!1822 = !DILocation(line: 916, column: 29, scope: !1606)
!1823 = !DILocation(line: 916, column: 17, scope: !1606)
!1824 = !DILocation(line: 916, column: 23, scope: !1606)
!1825 = !DILocation(line: 916, column: 23, scope: !1606, atomGroup: 74, atomRank: 2)
!1826 = !DILocation(line: 916, column: 23, scope: !1606, atomGroup: 74, atomRank: 1)
!1827 = !DILocation(line: 917, column: 29, scope: !1606)
!1828 = !DILocation(line: 917, column: 23, scope: !1606)
!1829 = !DILocation(line: 917, column: 23, scope: !1606, atomGroup: 75, atomRank: 2)
!1830 = !DILocation(line: 917, column: 23, scope: !1606, atomGroup: 75, atomRank: 1)
!1831 = !DILocation(line: 918, column: 29, scope: !1606)
!1832 = !DILocation(line: 918, column: 23, scope: !1606)
!1833 = !DILocation(line: 918, column: 23, scope: !1606, atomGroup: 76, atomRank: 2)
!1834 = !DILocation(line: 919, column: 23, scope: !1606, atomGroup: 77, atomRank: 2)
!1835 = !DILocation(line: 919, column: 23, scope: !1606, atomGroup: 77, atomRank: 1)
!1836 = !DILocation(line: 921, column: 15, scope: !1837, atomGroup: 79, atomRank: 1)
!1837 = distinct !DILexicalBlock(scope: !1606, file: !3, line: 921, column: 13)
!1838 = !DILocation(line: 924, column: 15, scope: !1839, atomGroup: 81, atomRank: 2)
!1839 = distinct !DILexicalBlock(scope: !1606, file: !3, line: 924, column: 13)
!1840 = !DILocation(line: 924, column: 15, scope: !1839, atomGroup: 81, atomRank: 1)
!1841 = !DILocation(line: 925, column: 18, scope: !1842)
!1842 = distinct !DILexicalBlock(scope: !1839, file: !3, line: 924, column: 20)
!1843 = !DILocation(line: 926, column: 9, scope: !1842)
!1844 = !DILocation(line: 926, column: 22, scope: !1845, atomGroup: 83, atomRank: 2)
!1845 = distinct !DILexicalBlock(scope: !1839, file: !3, line: 926, column: 20)
!1846 = !DILocation(line: 0, scope: !1845)
!1847 = !DILocation(line: 926, column: 22, scope: !1845, atomGroup: 83, atomRank: 1)
!1848 = !DILocation(line: 927, column: 18, scope: !1849)
!1849 = distinct !DILexicalBlock(scope: !1845, file: !3, line: 926, column: 33)
!1850 = !DILocation(line: 928, column: 9, scope: !1849)
!1851 = !DILocation(line: 929, column: 18, scope: !1852)
!1852 = distinct !DILexicalBlock(scope: !1845, file: !3, line: 928, column: 16)
!1853 = !DILocation(line: 0, scope: !1839)
!1854 = !DILocation(line: 933, column: 5, scope: !1606)
!1855 = !DILocation(line: 0, scope: !1612)
!1856 = !DILocation(line: 938, column: 43, scope: !1612, atomGroup: 89, atomRank: 2)
!1857 = !DILocation(line: 938, column: 16, scope: !1612, atomGroup: 89, atomRank: 1)
!1858 = !DILocation(line: 939, column: 35, scope: !1612, atomGroup: 90, atomRank: 2)
!1859 = !DILocation(line: 939, column: 12, scope: !1612)
!1860 = !DILocation(line: 939, column: 17, scope: !1612, atomGroup: 90, atomRank: 1)
!1861 = !DILocation(line: 940, column: 19, scope: !1612, atomGroup: 91, atomRank: 1)
!1862 = !DILocation(line: 941, column: 12, scope: !1612)
!1863 = !DILocation(line: 941, column: 17, scope: !1612, atomGroup: 92, atomRank: 1)
!1864 = !DILocation(line: 942, column: 12, scope: !1612)
!1865 = !DILocation(line: 942, column: 17, scope: !1612, atomGroup: 93, atomRank: 1)
!1866 = !DILocation(line: 943, column: 12, scope: !1612)
!1867 = !DILocation(line: 943, column: 19, scope: !1612, atomGroup: 94, atomRank: 1)
!1868 = !DILocation(line: 944, column: 12, scope: !1612)
!1869 = !DILocation(line: 944, column: 17, scope: !1612, atomGroup: 95, atomRank: 1)
!1870 = !DILocation(line: 945, column: 12, scope: !1612)
!1871 = !DILocation(line: 945, column: 17, scope: !1612, atomGroup: 96, atomRank: 1)
!1872 = !DILocation(line: 946, column: 31, scope: !1612, atomGroup: 97, atomRank: 3)
!1873 = !DILocation(line: 946, column: 27, scope: !1612, atomGroup: 97, atomRank: 2)
!1874 = !DILocation(line: 946, column: 12, scope: !1612)
!1875 = !DILocation(line: 946, column: 25, scope: !1612, atomGroup: 97, atomRank: 1)
!1876 = !DILocation(line: 947, column: 31, scope: !1612)
!1877 = !DILocation(line: 947, column: 31, scope: !1612, atomGroup: 98, atomRank: 3)
!1878 = !DILocation(line: 947, column: 27, scope: !1612, atomGroup: 98, atomRank: 2)
!1879 = !DILocation(line: 947, column: 23, scope: !1612)
!1880 = !DILocation(line: 947, column: 25, scope: !1612, atomGroup: 98, atomRank: 1)
!1881 = !DILocation(line: 948, column: 31, scope: !1612)
!1882 = !DILocation(line: 948, column: 31, scope: !1612, atomGroup: 99, atomRank: 3)
!1883 = !DILocation(line: 948, column: 27, scope: !1612, atomGroup: 99, atomRank: 2)
!1884 = !DILocation(line: 948, column: 23, scope: !1612)
!1885 = !DILocation(line: 948, column: 25, scope: !1612, atomGroup: 99, atomRank: 1)
!1886 = !DILocation(line: 949, column: 31, scope: !1612, atomGroup: 100, atomRank: 3)
!1887 = !DILocation(line: 949, column: 27, scope: !1612, atomGroup: 100, atomRank: 2)
!1888 = !DILocation(line: 949, column: 23, scope: !1612)
!1889 = !DILocation(line: 949, column: 25, scope: !1612, atomGroup: 100, atomRank: 1)
!1890 = !DILocation(line: 950, column: 23, scope: !1612)
!1891 = !DILocation(line: 950, column: 25, scope: !1612, atomGroup: 101, atomRank: 1)
!1892 = !DILocation(line: 951, column: 31, scope: !1612, atomGroup: 102, atomRank: 3)
!1893 = !DILocation(line: 951, column: 27, scope: !1612, atomGroup: 102, atomRank: 2)
!1894 = !DILocation(line: 951, column: 9, scope: !1612)
!1895 = !DILocation(line: 951, column: 25, scope: !1612, atomGroup: 102, atomRank: 1)
!1896 = !DILocation(line: 952, column: 31, scope: !1612)
!1897 = !DILocation(line: 952, column: 31, scope: !1612, atomGroup: 103, atomRank: 3)
!1898 = !DILocation(line: 952, column: 27, scope: !1612, atomGroup: 103, atomRank: 2)
!1899 = !DILocation(line: 952, column: 23, scope: !1612)
!1900 = !DILocation(line: 952, column: 25, scope: !1612, atomGroup: 103, atomRank: 1)
!1901 = !DILocation(line: 953, column: 31, scope: !1612)
!1902 = !DILocation(line: 953, column: 31, scope: !1612, atomGroup: 104, atomRank: 3)
!1903 = !DILocation(line: 953, column: 27, scope: !1612, atomGroup: 104, atomRank: 2)
!1904 = !DILocation(line: 953, column: 23, scope: !1612)
!1905 = !DILocation(line: 953, column: 25, scope: !1612, atomGroup: 104, atomRank: 1)
!1906 = !DILocation(line: 954, column: 31, scope: !1612)
!1907 = !DILocation(line: 954, column: 31, scope: !1612, atomGroup: 105, atomRank: 3)
!1908 = !DILocation(line: 954, column: 27, scope: !1612, atomGroup: 105, atomRank: 2)
!1909 = !DILocation(line: 954, column: 23, scope: !1612)
!1910 = !DILocation(line: 954, column: 25, scope: !1612, atomGroup: 105, atomRank: 1)
!1911 = !DILocation(line: 955, column: 23, scope: !1612)
!1912 = !DILocation(line: 955, column: 25, scope: !1612, atomGroup: 106, atomRank: 1)
!1913 = !DILocation(line: 956, column: 31, scope: !1612, atomGroup: 107, atomRank: 3)
!1914 = !DILocation(line: 956, column: 27, scope: !1612, atomGroup: 107, atomRank: 2)
!1915 = !DILocation(line: 956, column: 9, scope: !1612)
!1916 = !DILocation(line: 956, column: 25, scope: !1612, atomGroup: 107, atomRank: 1)
!1917 = !DILocation(line: 957, column: 31, scope: !1612)
!1918 = !DILocation(line: 957, column: 31, scope: !1612, atomGroup: 108, atomRank: 3)
!1919 = !DILocation(line: 957, column: 27, scope: !1612, atomGroup: 108, atomRank: 2)
!1920 = !DILocation(line: 957, column: 23, scope: !1612)
!1921 = !DILocation(line: 957, column: 25, scope: !1612, atomGroup: 108, atomRank: 1)
!1922 = !DILocation(line: 958, column: 31, scope: !1612)
!1923 = !DILocation(line: 958, column: 31, scope: !1612, atomGroup: 109, atomRank: 3)
!1924 = !DILocation(line: 958, column: 27, scope: !1612, atomGroup: 109, atomRank: 2)
!1925 = !DILocation(line: 958, column: 23, scope: !1612)
!1926 = !DILocation(line: 958, column: 25, scope: !1612, atomGroup: 109, atomRank: 1)
!1927 = !DILocation(line: 959, column: 31, scope: !1612)
!1928 = !DILocation(line: 959, column: 31, scope: !1612, atomGroup: 110, atomRank: 3)
!1929 = !DILocation(line: 959, column: 27, scope: !1612, atomGroup: 110, atomRank: 2)
!1930 = !DILocation(line: 959, column: 23, scope: !1612)
!1931 = !DILocation(line: 959, column: 25, scope: !1612, atomGroup: 110, atomRank: 1)
!1932 = !DILocation(line: 960, column: 23, scope: !1612)
!1933 = !DILocation(line: 960, column: 25, scope: !1612, atomGroup: 111, atomRank: 1)
!1934 = !DILocation(line: 961, column: 29, scope: !1612)
!1935 = !DILocation(line: 961, column: 17, scope: !1612)
!1936 = !DILocation(line: 961, column: 23, scope: !1612)
!1937 = !DILocation(line: 961, column: 23, scope: !1612, atomGroup: 112, atomRank: 2)
!1938 = !DILocation(line: 961, column: 23, scope: !1612, atomGroup: 112, atomRank: 1)
!1939 = !DILocation(line: 962, column: 29, scope: !1612)
!1940 = !DILocation(line: 962, column: 23, scope: !1612)
!1941 = !DILocation(line: 962, column: 23, scope: !1612, atomGroup: 113, atomRank: 2)
!1942 = !DILocation(line: 962, column: 23, scope: !1612, atomGroup: 113, atomRank: 1)
!1943 = !DILocation(line: 963, column: 29, scope: !1612)
!1944 = !DILocation(line: 963, column: 23, scope: !1612)
!1945 = !DILocation(line: 963, column: 23, scope: !1612, atomGroup: 114, atomRank: 2)
!1946 = !DILocation(line: 964, column: 23, scope: !1612, atomGroup: 115, atomRank: 2)
!1947 = !DILocation(line: 964, column: 23, scope: !1612, atomGroup: 115, atomRank: 1)
!1948 = !DILocation(line: 965, column: 29, scope: !1612)
!1949 = !DILocation(line: 965, column: 17, scope: !1612)
!1950 = !DILocation(line: 965, column: 23, scope: !1612)
!1951 = !DILocation(line: 965, column: 23, scope: !1612, atomGroup: 116, atomRank: 2)
!1952 = !DILocation(line: 965, column: 23, scope: !1612, atomGroup: 116, atomRank: 1)
!1953 = !DILocation(line: 966, column: 29, scope: !1612)
!1954 = !DILocation(line: 966, column: 23, scope: !1612)
!1955 = !DILocation(line: 966, column: 23, scope: !1612, atomGroup: 117, atomRank: 2)
!1956 = !DILocation(line: 966, column: 23, scope: !1612, atomGroup: 117, atomRank: 1)
!1957 = !DILocation(line: 967, column: 29, scope: !1612)
!1958 = !DILocation(line: 967, column: 23, scope: !1612)
!1959 = !DILocation(line: 967, column: 23, scope: !1612, atomGroup: 118, atomRank: 2)
!1960 = !DILocation(line: 968, column: 23, scope: !1612, atomGroup: 119, atomRank: 2)
!1961 = !DILocation(line: 968, column: 23, scope: !1612, atomGroup: 119, atomRank: 1)
!1962 = !DILocation(line: 969, column: 29, scope: !1612)
!1963 = !DILocation(line: 969, column: 17, scope: !1612)
!1964 = !DILocation(line: 969, column: 23, scope: !1612)
!1965 = !DILocation(line: 969, column: 23, scope: !1612, atomGroup: 120, atomRank: 2)
!1966 = !DILocation(line: 969, column: 23, scope: !1612, atomGroup: 120, atomRank: 1)
!1967 = !DILocation(line: 970, column: 29, scope: !1612)
!1968 = !DILocation(line: 970, column: 23, scope: !1612)
!1969 = !DILocation(line: 970, column: 23, scope: !1612, atomGroup: 121, atomRank: 2)
!1970 = !DILocation(line: 970, column: 23, scope: !1612, atomGroup: 121, atomRank: 1)
!1971 = !DILocation(line: 971, column: 29, scope: !1612)
!1972 = !DILocation(line: 971, column: 23, scope: !1612)
!1973 = !DILocation(line: 971, column: 23, scope: !1612, atomGroup: 122, atomRank: 2)
!1974 = !DILocation(line: 972, column: 23, scope: !1612, atomGroup: 123, atomRank: 2)
!1975 = !DILocation(line: 972, column: 23, scope: !1612, atomGroup: 123, atomRank: 1)
!1976 = !DILocation(line: 974, column: 15, scope: !1977, atomGroup: 125, atomRank: 2)
!1977 = distinct !DILexicalBlock(scope: !1612, file: !3, line: 974, column: 13)
!1978 = !DILocation(line: 974, column: 15, scope: !1977, atomGroup: 125, atomRank: 1)
!1979 = !DILocation(line: 977, column: 15, scope: !1980, atomGroup: 127, atomRank: 2)
!1980 = distinct !DILexicalBlock(scope: !1612, file: !3, line: 977, column: 13)
!1981 = !DILocation(line: 977, column: 15, scope: !1980, atomGroup: 127, atomRank: 1)
!1982 = !DILocation(line: 978, column: 18, scope: !1983)
!1983 = distinct !DILexicalBlock(scope: !1980, file: !3, line: 977, column: 20)
!1984 = !DILocation(line: 979, column: 9, scope: !1983)
!1985 = !DILocation(line: 979, column: 22, scope: !1986, atomGroup: 129, atomRank: 2)
!1986 = distinct !DILexicalBlock(scope: !1980, file: !3, line: 979, column: 20)
!1987 = !DILocation(line: 0, scope: !1986)
!1988 = !DILocation(line: 979, column: 22, scope: !1986, atomGroup: 129, atomRank: 1)
!1989 = !DILocation(line: 980, column: 18, scope: !1990)
!1990 = distinct !DILexicalBlock(scope: !1986, file: !3, line: 979, column: 33)
!1991 = !DILocation(line: 981, column: 9, scope: !1990)
!1992 = !DILocation(line: 982, column: 18, scope: !1993)
!1993 = distinct !DILexicalBlock(scope: !1986, file: !3, line: 981, column: 16)
!1994 = !DILocation(line: 0, scope: !1980)
!1995 = !DILocation(line: 987, column: 1, scope: !1573, atomGroup: 134, atomRank: 1)
!1996 = distinct !DISubprogram(name: "EftMesh_SendTri", scope: !3, file: !3, line: 993, type: !1997, scopeLine: 994, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !1999, keyInstructions: true)
!1997 = !DISubroutineType(types: !1998)
!1998 = !{null, !1558, !1558, !1558, !1576, !1576, !1576, !1576, !1576, !1576, !46, !28}
!1999 = !{!2000, !2001, !2002, !2003, !2004, !2005, !2006, !2007, !2008, !2009, !2010, !2011, !2012, !2013}
!2000 = !DILocalVariable(name: "p0", arg: 1, scope: !1996, file: !3, line: 993, type: !1558)
!2001 = !DILocalVariable(name: "p1", arg: 2, scope: !1996, file: !3, line: 993, type: !1558)
!2002 = !DILocalVariable(name: "p2", arg: 3, scope: !1996, file: !3, line: 993, type: !1558)
!2003 = !DILocalVariable(name: "c0", arg: 4, scope: !1996, file: !3, line: 993, type: !1576)
!2004 = !DILocalVariable(name: "c1", arg: 5, scope: !1996, file: !3, line: 993, type: !1576)
!2005 = !DILocalVariable(name: "c2", arg: 6, scope: !1996, file: !3, line: 993, type: !1576)
!2006 = !DILocalVariable(name: "t0", arg: 7, scope: !1996, file: !3, line: 994, type: !1576)
!2007 = !DILocalVariable(name: "t1", arg: 8, scope: !1996, file: !3, line: 994, type: !1576)
!2008 = !DILocalVariable(name: "t2", arg: 9, scope: !1996, file: !3, line: 994, type: !1576)
!2009 = !DILocalVariable(name: "tex0", arg: 10, scope: !1996, file: !3, line: 994, type: !46)
!2010 = !DILocalVariable(name: "abe", arg: 11, scope: !1996, file: !3, line: 994, type: !28)
!2011 = !DILocalVariable(name: "pkt", scope: !1996, file: !3, line: 995, type: !82)
!2012 = !DILocalVariable(name: "dst", scope: !1996, file: !3, line: 996, type: !34)
!2013 = !DILocalVariable(name: "a", scope: !1996, file: !3, line: 997, type: !141)
!2014 = distinct !DIAssignID()
!2015 = !DILocation(line: 0, scope: !1996)
!2016 = !DILocation(line: 995, column: 5, scope: !1996)
!2017 = !DILocation(line: 999, column: 13, scope: !2018)
!2018 = distinct !DILexicalBlock(scope: !1996, file: !3, line: 999, column: 9)
!2019 = !DILocation(line: 999, column: 15, scope: !2018, atomGroup: 1, atomRank: 2)
!2020 = !DILocation(line: 999, column: 31, scope: !2018, atomGroup: 1, atomRank: 1)
!2021 = !DILocation(line: 999, column: 38, scope: !2018)
!2022 = !DILocation(line: 999, column: 40, scope: !2018, atomGroup: 2, atomRank: 2)
!2023 = !DILocation(line: 999, column: 56, scope: !2018, atomGroup: 2, atomRank: 1)
!2024 = !DILocation(line: 999, column: 63, scope: !2018)
!2025 = !DILocation(line: 999, column: 65, scope: !2018, atomGroup: 3, atomRank: 2)
!2026 = !DILocation(line: 999, column: 56, scope: !2018, atomGroup: 3, atomRank: 1)
!2027 = !DILocation(line: 1002, column: 11, scope: !1996, atomGroup: 5, atomRank: 3)
!2028 = !DILocation(line: 1002, column: 11, scope: !1996, atomGroup: 5, atomRank: 2)
!2029 = !DILocation(line: 1003, column: 9, scope: !1996, atomGroup: 6, atomRank: 2)
!2030 = !DILocation(line: 1004, column: 17, scope: !1996)
!2031 = !DILocation(line: 1004, column: 28, scope: !1996)
!2032 = !DILocation(line: 1004, column: 34, scope: !1996, atomGroup: 7, atomRank: 2)
!2033 = !DILocation(line: 1004, column: 9, scope: !1996)
!2034 = !DILocation(line: 1004, column: 14, scope: !1996, atomGroup: 7, atomRank: 1)
!2035 = distinct !DIAssignID()
!2036 = !DILocation(line: 1005, column: 16, scope: !1996, atomGroup: 8, atomRank: 1)
!2037 = distinct !DIAssignID()
!2038 = !DILocation(line: 1006, column: 9, scope: !1996)
!2039 = !DILocation(line: 1006, column: 14, scope: !1996, atomGroup: 9, atomRank: 1)
!2040 = distinct !DIAssignID()
!2041 = !DILocation(line: 1007, column: 9, scope: !1996)
!2042 = !DILocation(line: 1007, column: 14, scope: !1996, atomGroup: 10, atomRank: 1)
!2043 = distinct !DIAssignID()
!2044 = !DILocation(line: 1008, column: 9, scope: !1996)
!2045 = !DILocation(line: 1008, column: 16, scope: !1996, atomGroup: 11, atomRank: 1)
!2046 = distinct !DIAssignID()
!2047 = !DILocation(line: 1009, column: 9, scope: !1996)
!2048 = !DILocation(line: 1009, column: 14, scope: !1996, atomGroup: 12, atomRank: 1)
!2049 = distinct !DIAssignID()
!2050 = !DILocation(line: 1010, column: 9, scope: !1996)
!2051 = !DILocation(line: 1010, column: 14, scope: !1996, atomGroup: 13, atomRank: 1)
!2052 = distinct !DIAssignID()
!2053 = !DILocation(line: 1011, column: 9, scope: !1996)
!2054 = !DILocation(line: 1011, column: 13, scope: !1996, atomGroup: 14, atomRank: 1)
!2055 = distinct !DIAssignID()
!2056 = !DILocation(line: 1012, column: 28, scope: !1996, atomGroup: 15, atomRank: 3)
!2057 = !DILocation(line: 1012, column: 24, scope: !1996, atomGroup: 15, atomRank: 2)
!2058 = !DILocation(line: 1012, column: 9, scope: !1996)
!2059 = !DILocation(line: 1012, column: 22, scope: !1996, atomGroup: 15, atomRank: 1)
!2060 = distinct !DIAssignID()
!2061 = !DILocation(line: 1013, column: 28, scope: !1996)
!2062 = !DILocation(line: 1013, column: 28, scope: !1996, atomGroup: 16, atomRank: 3)
!2063 = !DILocation(line: 1013, column: 24, scope: !1996, atomGroup: 16, atomRank: 2)
!2064 = !DILocation(line: 1013, column: 20, scope: !1996)
!2065 = !DILocation(line: 1013, column: 22, scope: !1996, atomGroup: 16, atomRank: 1)
!2066 = distinct !DIAssignID()
!2067 = !DILocation(line: 1014, column: 28, scope: !1996)
!2068 = !DILocation(line: 1014, column: 28, scope: !1996, atomGroup: 17, atomRank: 3)
!2069 = !DILocation(line: 1014, column: 24, scope: !1996, atomGroup: 17, atomRank: 2)
!2070 = !DILocation(line: 1014, column: 20, scope: !1996)
!2071 = !DILocation(line: 1014, column: 22, scope: !1996, atomGroup: 17, atomRank: 1)
!2072 = distinct !DIAssignID()
!2073 = !DILocation(line: 1015, column: 28, scope: !1996, atomGroup: 18, atomRank: 3)
!2074 = !DILocation(line: 1015, column: 24, scope: !1996, atomGroup: 18, atomRank: 2)
!2075 = !DILocation(line: 1015, column: 20, scope: !1996)
!2076 = !DILocation(line: 1015, column: 22, scope: !1996, atomGroup: 18, atomRank: 1)
!2077 = distinct !DIAssignID()
!2078 = !DILocation(line: 1016, column: 28, scope: !1996)
!2079 = !DILocation(line: 1016, column: 28, scope: !1996, atomGroup: 19, atomRank: 2)
!2080 = !DILocation(line: 1016, column: 20, scope: !1996)
!2081 = !DILocation(line: 1016, column: 22, scope: !1996, atomGroup: 19, atomRank: 1)
!2082 = distinct !DIAssignID()
!2083 = !DILocation(line: 1017, column: 28, scope: !1996, atomGroup: 20, atomRank: 3)
!2084 = !DILocation(line: 1017, column: 24, scope: !1996, atomGroup: 20, atomRank: 2)
!2085 = !DILocation(line: 1017, column: 5, scope: !1996)
!2086 = !DILocation(line: 1017, column: 22, scope: !1996, atomGroup: 20, atomRank: 1)
!2087 = distinct !DIAssignID()
!2088 = !DILocation(line: 1018, column: 28, scope: !1996)
!2089 = !DILocation(line: 1018, column: 28, scope: !1996, atomGroup: 21, atomRank: 3)
!2090 = !DILocation(line: 1018, column: 24, scope: !1996, atomGroup: 21, atomRank: 2)
!2091 = !DILocation(line: 1018, column: 20, scope: !1996)
!2092 = !DILocation(line: 1018, column: 22, scope: !1996, atomGroup: 21, atomRank: 1)
!2093 = distinct !DIAssignID()
!2094 = !DILocation(line: 1019, column: 28, scope: !1996)
!2095 = !DILocation(line: 1019, column: 28, scope: !1996, atomGroup: 22, atomRank: 3)
!2096 = !DILocation(line: 1019, column: 24, scope: !1996, atomGroup: 22, atomRank: 2)
!2097 = !DILocation(line: 1019, column: 20, scope: !1996)
!2098 = !DILocation(line: 1019, column: 22, scope: !1996, atomGroup: 22, atomRank: 1)
!2099 = distinct !DIAssignID()
!2100 = !DILocation(line: 1020, column: 28, scope: !1996)
!2101 = !DILocation(line: 1020, column: 28, scope: !1996, atomGroup: 23, atomRank: 3)
!2102 = !DILocation(line: 1020, column: 24, scope: !1996, atomGroup: 23, atomRank: 2)
!2103 = !DILocation(line: 1020, column: 20, scope: !1996)
!2104 = !DILocation(line: 1020, column: 22, scope: !1996, atomGroup: 23, atomRank: 1)
!2105 = distinct !DIAssignID()
!2106 = !DILocation(line: 1021, column: 28, scope: !1996)
!2107 = !DILocation(line: 1021, column: 28, scope: !1996, atomGroup: 24, atomRank: 2)
!2108 = !DILocation(line: 1021, column: 20, scope: !1996)
!2109 = !DILocation(line: 1021, column: 22, scope: !1996, atomGroup: 24, atomRank: 1)
!2110 = distinct !DIAssignID()
!2111 = !DILocation(line: 1022, column: 28, scope: !1996, atomGroup: 25, atomRank: 3)
!2112 = !DILocation(line: 1022, column: 24, scope: !1996, atomGroup: 25, atomRank: 2)
!2113 = !DILocation(line: 1022, column: 5, scope: !1996)
!2114 = !DILocation(line: 1022, column: 22, scope: !1996, atomGroup: 25, atomRank: 1)
!2115 = distinct !DIAssignID()
!2116 = !DILocation(line: 1023, column: 28, scope: !1996)
!2117 = !DILocation(line: 1023, column: 28, scope: !1996, atomGroup: 26, atomRank: 3)
!2118 = !DILocation(line: 1023, column: 24, scope: !1996, atomGroup: 26, atomRank: 2)
!2119 = !DILocation(line: 1023, column: 20, scope: !1996)
!2120 = !DILocation(line: 1023, column: 22, scope: !1996, atomGroup: 26, atomRank: 1)
!2121 = distinct !DIAssignID()
!2122 = !DILocation(line: 1024, column: 28, scope: !1996)
!2123 = !DILocation(line: 1024, column: 28, scope: !1996, atomGroup: 27, atomRank: 3)
!2124 = !DILocation(line: 1024, column: 24, scope: !1996, atomGroup: 27, atomRank: 2)
!2125 = !DILocation(line: 1024, column: 20, scope: !1996)
!2126 = !DILocation(line: 1024, column: 22, scope: !1996, atomGroup: 27, atomRank: 1)
!2127 = distinct !DIAssignID()
!2128 = !DILocation(line: 1025, column: 28, scope: !1996)
!2129 = !DILocation(line: 1025, column: 28, scope: !1996, atomGroup: 28, atomRank: 3)
!2130 = !DILocation(line: 1025, column: 24, scope: !1996, atomGroup: 28, atomRank: 2)
!2131 = !DILocation(line: 1025, column: 20, scope: !1996)
!2132 = !DILocation(line: 1025, column: 22, scope: !1996, atomGroup: 28, atomRank: 1)
!2133 = distinct !DIAssignID()
!2134 = !DILocation(line: 1026, column: 28, scope: !1996)
!2135 = !DILocation(line: 1026, column: 28, scope: !1996, atomGroup: 29, atomRank: 2)
!2136 = !DILocation(line: 1026, column: 20, scope: !1996)
!2137 = !DILocation(line: 1026, column: 22, scope: !1996, atomGroup: 29, atomRank: 1)
!2138 = distinct !DIAssignID()
!2139 = !DILocation(line: 1027, column: 9, scope: !1996)
!2140 = !DILocation(line: 1027, column: 14, scope: !1996, atomGroup: 30, atomRank: 1)
!2141 = distinct !DIAssignID()
!2142 = !DILocation(line: 1028, column: 25, scope: !1996, atomGroup: 31, atomRank: 2)
!2143 = !DILocation(line: 1028, column: 14, scope: !1996)
!2144 = !DILocation(line: 1028, column: 19, scope: !1996, atomGroup: 31, atomRank: 1)
!2145 = distinct !DIAssignID()
!2146 = !DILocation(line: 1029, column: 25, scope: !1996)
!2147 = !DILocation(line: 1029, column: 25, scope: !1996, atomGroup: 32, atomRank: 2)
!2148 = !DILocation(line: 1029, column: 17, scope: !1996)
!2149 = !DILocation(line: 1029, column: 19, scope: !1996, atomGroup: 32, atomRank: 1)
!2150 = distinct !DIAssignID()
!2151 = !DILocation(line: 1030, column: 25, scope: !1996, atomGroup: 33, atomRank: 2)
!2152 = !DILocation(line: 1030, column: 14, scope: !1996)
!2153 = !DILocation(line: 1030, column: 19, scope: !1996, atomGroup: 33, atomRank: 1)
!2154 = distinct !DIAssignID()
!2155 = !DILocation(line: 1031, column: 25, scope: !1996)
!2156 = !DILocation(line: 1031, column: 25, scope: !1996, atomGroup: 34, atomRank: 2)
!2157 = !DILocation(line: 1031, column: 17, scope: !1996)
!2158 = !DILocation(line: 1031, column: 19, scope: !1996, atomGroup: 34, atomRank: 1)
!2159 = distinct !DIAssignID()
!2160 = !DILocation(line: 1032, column: 25, scope: !1996, atomGroup: 35, atomRank: 2)
!2161 = !DILocation(line: 1032, column: 14, scope: !1996)
!2162 = !DILocation(line: 1032, column: 19, scope: !1996, atomGroup: 35, atomRank: 1)
!2163 = distinct !DIAssignID()
!2164 = !DILocation(line: 1033, column: 25, scope: !1996)
!2165 = !DILocation(line: 1033, column: 25, scope: !1996, atomGroup: 36, atomRank: 2)
!2166 = !DILocation(line: 1033, column: 17, scope: !1996)
!2167 = !DILocation(line: 1033, column: 19, scope: !1996, atomGroup: 36, atomRank: 1)
!2168 = distinct !DIAssignID()
!2169 = !DILocation(line: 1034, column: 26, scope: !1996)
!2170 = !DILocation(line: 1034, column: 14, scope: !1996)
!2171 = distinct !DIAssignID()
!2172 = !DILocation(line: 1035, column: 26, scope: !1996)
!2173 = !DILocation(line: 1035, column: 20, scope: !1996)
!2174 = !DILocation(line: 1035, column: 20, scope: !1996, atomGroup: 38, atomRank: 2)
!2175 = distinct !DIAssignID()
!2176 = !DILocation(line: 1036, column: 26, scope: !1996)
!2177 = !DILocation(line: 1036, column: 20, scope: !1996)
!2178 = !DILocation(line: 1036, column: 20, scope: !1996, atomGroup: 39, atomRank: 2)
!2179 = distinct !DIAssignID()
!2180 = !DILocation(line: 1037, column: 20, scope: !1996, atomGroup: 40, atomRank: 2)
!2181 = !DILocation(line: 1037, column: 20, scope: !1996, atomGroup: 40, atomRank: 1)
!2182 = distinct !DIAssignID()
!2183 = !DILocation(line: 1038, column: 26, scope: !1996)
!2184 = !DILocation(line: 1038, column: 14, scope: !1996)
!2185 = distinct !DIAssignID()
!2186 = !DILocation(line: 1039, column: 26, scope: !1996)
!2187 = !DILocation(line: 1039, column: 20, scope: !1996)
!2188 = !DILocation(line: 1039, column: 20, scope: !1996, atomGroup: 42, atomRank: 2)
!2189 = distinct !DIAssignID()
!2190 = !DILocation(line: 1040, column: 26, scope: !1996)
!2191 = !DILocation(line: 1040, column: 20, scope: !1996)
!2192 = !DILocation(line: 1040, column: 20, scope: !1996, atomGroup: 43, atomRank: 2)
!2193 = distinct !DIAssignID()
!2194 = !DILocation(line: 1041, column: 20, scope: !1996, atomGroup: 44, atomRank: 2)
!2195 = !DILocation(line: 1041, column: 20, scope: !1996, atomGroup: 44, atomRank: 1)
!2196 = distinct !DIAssignID()
!2197 = !DILocation(line: 1042, column: 26, scope: !1996)
!2198 = !DILocation(line: 1042, column: 14, scope: !1996)
!2199 = distinct !DIAssignID()
!2200 = !DILocation(line: 1043, column: 26, scope: !1996)
!2201 = !DILocation(line: 1043, column: 20, scope: !1996)
!2202 = !DILocation(line: 1043, column: 20, scope: !1996, atomGroup: 46, atomRank: 2)
!2203 = distinct !DIAssignID()
!2204 = !DILocation(line: 1044, column: 26, scope: !1996)
!2205 = !DILocation(line: 1044, column: 20, scope: !1996)
!2206 = !DILocation(line: 1044, column: 20, scope: !1996, atomGroup: 47, atomRank: 2)
!2207 = distinct !DIAssignID()
!2208 = !DILocation(line: 1045, column: 20, scope: !1996, atomGroup: 48, atomRank: 2)
!2209 = !DILocation(line: 1045, column: 20, scope: !1996, atomGroup: 48, atomRank: 1)
!2210 = distinct !DIAssignID()
!2211 = !DILocation(line: 1046, column: 5, scope: !1996)
!2212 = !DILocation(line: 1047, column: 35, scope: !1996)
!2213 = !DILocation(line: 1047, column: 42, scope: !1996)
!2214 = !DILocation(line: 1047, column: 23, scope: !1996)
!2215 = !DILocation(line: 1047, column: 19, scope: !1996)
!2216 = !DILocation(line: 1047, column: 5, scope: !1996)
!2217 = !DILocation(line: 1048, column: 1, scope: !1996)
!2218 = !DILocation(line: 1048, column: 1, scope: !1996, atomGroup: 49, atomRank: 1)
!2219 = !DISubprogram(name: "EftGfx_GetClipPlanes", scope: !3, file: !3, line: 127, type: !2220, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2220 = !DISubroutineType(types: !2221)
!2221 = !{!1576}
!2222 = !DISubprogram(name: "ClipPoly_ClipPlane", scope: !3, file: !3, line: 128, type: !2223, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2223 = !DISubroutineType(types: !2224)
!2224 = !{!28, !6, !1576, !28}
!2225 = !DISubprogram(name: "ClipPoly_ProjectCur", scope: !3, file: !3, line: 129, type: !2226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2226 = !DISubroutineType(types: !2227)
!2227 = !{null, !1558, !1576, !6, !28}
!2228 = distinct !DISubprogram(name: "EftObj_Create", scope: !3, file: !3, line: 752, type: !2229, scopeLine: 752, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !2241, keyInstructions: true)
!2229 = !DISubroutineType(types: !2230)
!2230 = !{!28, !2231, !6}
!2231 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2232, size: 64)
!2232 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftObjRes", file: !23, line: 308, baseType: !2233)
!2233 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftObjRes", file: !23, line: 304, size: 384, elements: !2234)
!2234 = !{!2235, !2236, !2237}
!2235 = !DIDerivedType(tag: DW_TAG_member, name: "model", scope: !2233, file: !23, line: 305, baseType: !66, size: 32)
!2236 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !2233, file: !23, line: 306, baseType: !28, size: 32, offset: 32)
!2237 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !2233, file: !23, line: 307, baseType: !2238, size: 320, offset: 64)
!2238 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 320, elements: !2239)
!2239 = !{!2240}
!2240 = !DISubrange(count: 40)
!2241 = !{!2242, !2243, !2244}
!2242 = !DILocalVariable(name: "res", arg: 1, scope: !2228, file: !3, line: 752, type: !2231)
!2243 = !DILocalVariable(name: "model", arg: 2, scope: !2228, file: !3, line: 752, type: !6)
!2244 = !DILocalVariable(name: "id", scope: !2228, file: !3, line: 753, type: !28)
!2245 = !DILocation(line: 0, scope: !2228)
!2246 = !DILocation(line: 758, column: 10, scope: !2247, atomGroup: 1, atomRank: 2)
!2247 = distinct !DILexicalBlock(scope: !2228, file: !3, line: 758, column: 9)
!2248 = !DILocation(line: 758, column: 14, scope: !2247, atomGroup: 1, atomRank: 1)
!2249 = !DILocation(line: 760, column: 5, scope: !2228)
!2250 = !DILocation(line: 761, column: 18, scope: !2228, atomGroup: 4, atomRank: 2)
!2251 = !DILocation(line: 761, column: 16, scope: !2228, atomGroup: 4, atomRank: 1)
!2252 = !DILocation(line: 762, column: 10, scope: !2228)
!2253 = !DILocation(line: 762, column: 15, scope: !2228, atomGroup: 5, atomRank: 1)
!2254 = !DILocation(line: 763, column: 10, scope: !2228, atomGroup: 6, atomRank: 2)
!2255 = !DILocation(line: 764, column: 12, scope: !2256, atomGroup: 7, atomRank: 1)
!2256 = distinct !DILexicalBlock(scope: !2228, file: !3, line: 764, column: 9)
!2257 = !DILocation(line: 767, column: 5, scope: !2228, atomGroup: 9, atomRank: 1)
!2258 = !DILocation(line: 768, column: 1, scope: !2228, atomGroup: 10, atomRank: 1)
!2259 = !DISubprogram(name: "BtlObj_Create", scope: !3, file: !3, line: 131, type: !2260, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2260 = !DISubroutineType(types: !2261)
!2261 = !{!28, !28, !6, !28}
!2262 = distinct !DISubprogram(name: "EftObj_Destroy", scope: !3, file: !3, line: 771, type: !2263, scopeLine: 771, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !2265, keyInstructions: true)
!2263 = !DISubroutineType(types: !2264)
!2264 = !{!28, !28}
!2265 = !{!2266}
!2266 = !DILocalVariable(name: "id", arg: 1, scope: !2262, file: !3, line: 771, type: !28)
!2267 = !DILocation(line: 0, scope: !2262)
!2268 = !DILocation(line: 772, column: 12, scope: !2262, atomGroup: 1, atomRank: 2)
!2269 = !DILocation(line: 772, column: 5, scope: !2262, atomGroup: 1, atomRank: 1)
!2270 = !DISubprogram(name: "BtlObj_Destroy", scope: !3, file: !3, line: 132, type: !2263, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2271 = distinct !DISubprogram(name: "EftObj_SetPos", scope: !3, file: !3, line: 776, type: !2272, scopeLine: 776, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !2274, keyInstructions: true)
!2272 = !DISubroutineType(types: !2273)
!2273 = !{null, !28, !1311}
!2274 = !{!2275, !2276, !2277, !2279}
!2275 = !DILocalVariable(name: "id", arg: 1, scope: !2271, file: !3, line: 776, type: !28)
!2276 = !DILocalVariable(name: "pos", arg: 2, scope: !2271, file: !3, line: 776, type: !1311)
!2277 = !DILocalVariable(name: "__r2l1", scope: !2278, file: !3, line: 777, type: !1311)
!2278 = distinct !DILexicalBlock(scope: !2271, file: !3, line: 777, column: 6)
!2279 = !DILocalVariable(name: "__r2l2", scope: !2278, file: !3, line: 777, type: !1311)
!2280 = !DILocation(line: 0, scope: !2271)
!2281 = !DILocation(line: 0, scope: !2278)
!2282 = !DILocation(line: 777, column: 59, scope: !2278)
!2283 = !DILocation(line: 777, column: 75, scope: !2278, atomGroup: 2, atomRank: 2)
!2284 = !DILocation(line: 777, column: 81, scope: !2278)
!2285 = !DILocation(line: 778, column: 1, scope: !2271, atomGroup: 3, atomRank: 1)
!2286 = !DISubprogram(name: "BtlObj_Get", scope: !3, file: !3, line: 133, type: !2287, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2287 = !DISubroutineType(types: !2288)
!2288 = !{!2289, !28}
!2289 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2290, size: 64)
!2290 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAdObj", file: !3, line: 26, baseType: !2291)
!2291 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAdObj", file: !3, line: 20, size: 21024, elements: !2292)
!2292 = !{!2293, !2297, !2298, !2299, !2303}
!2293 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !2291, file: !3, line: 21, baseType: !2294, size: 19072)
!2294 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 19072, elements: !2295)
!2295 = !{!2296}
!2296 = !DISubrange(count: 2384)
!2297 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !2291, file: !3, line: 22, baseType: !9, size: 128, offset: 19072)
!2298 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !2291, file: !3, line: 23, baseType: !9, size: 128, offset: 19200)
!2299 = !DIDerivedType(tag: DW_TAG_member, name: "unk970", scope: !2291, file: !3, line: 24, baseType: !2300, size: 1664, offset: 19328)
!2300 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 1664, elements: !2301)
!2301 = !{!2302}
!2302 = !DISubrange(count: 208)
!2303 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2291, file: !3, line: 25, baseType: !48, size: 32, offset: 20992)
!2304 = !DISubprogram(name: "Vec4_Copy", scope: !3, file: !3, line: 116, type: !2305, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2305 = !DISubroutineType(types: !2306)
!2306 = !{null, !1311, !1311}
!2307 = distinct !DISubprogram(name: "EftObj_UpdateMtx", scope: !3, file: !3, line: 781, type: !2308, scopeLine: 781, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !2310, keyInstructions: true)
!2308 = !DISubroutineType(types: !2309)
!2309 = !{null, !28}
!2310 = !{!2311}
!2311 = !DILocalVariable(name: "id", arg: 1, scope: !2307, file: !3, line: 781, type: !28)
!2312 = !DILocation(line: 0, scope: !2307)
!2313 = !DILocation(line: 782, column: 21, scope: !2307)
!2314 = !DILocation(line: 782, column: 5, scope: !2307)
!2315 = !DILocation(line: 783, column: 1, scope: !2307, atomGroup: 1, atomRank: 1)
!2316 = !DISubprogram(name: "BtlObjXf_Update", scope: !3, file: !3, line: 134, type: !2317, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2317 = !DISubroutineType(types: !2318)
!2318 = !{null, !2289}
!2319 = distinct !DISubprogram(name: "EftObj_PlayAnim", scope: !3, file: !3, line: 786, type: !2320, scopeLine: 786, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !2322, keyInstructions: true)
!2320 = !DISubroutineType(types: !2321)
!2321 = !{null, !28, !28, !28}
!2322 = !{!2323, !2324, !2325, !2326, !2328, !2329}
!2323 = !DILocalVariable(name: "id", arg: 1, scope: !2319, file: !3, line: 786, type: !28)
!2324 = !DILocalVariable(name: "anim", arg: 2, scope: !2319, file: !3, line: 786, type: !28)
!2325 = !DILocalVariable(name: "mode", arg: 3, scope: !2319, file: !3, line: 786, type: !28)
!2326 = !DILocalVariable(name: "__r2l3", scope: !2327, file: !3, line: 787, type: !28)
!2327 = distinct !DILexicalBlock(scope: !2319, file: !3, line: 787, column: 6)
!2328 = !DILocalVariable(name: "__r2l4", scope: !2327, file: !3, line: 787, type: !28)
!2329 = !DILocalVariable(name: "__r2l5", scope: !2327, file: !3, line: 787, type: !2289)
!2330 = !DILocation(line: 0, scope: !2319)
!2331 = !DILocation(line: 0, scope: !2327)
!2332 = !DILocation(line: 787, column: 88, scope: !2327, atomGroup: 3, atomRank: 2)
!2333 = !DILocation(line: 787, column: 105, scope: !2327)
!2334 = !DILocation(line: 788, column: 1, scope: !2319, atomGroup: 4, atomRank: 1)
!2335 = !DISubprogram(name: "BtlObjAnim_PlayModel", scope: !3, file: !3, line: 135, type: !2336, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2336 = !DISubroutineType(types: !2337)
!2337 = !{null, !2289, !28, !28}
!2338 = distinct !DISubprogram(name: "EftObj_IsAnimPlaying", scope: !3, file: !3, line: 791, type: !2263, scopeLine: 791, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !2339, keyInstructions: true)
!2339 = !{!2340}
!2340 = !DILocalVariable(name: "id", arg: 1, scope: !2338, file: !3, line: 791, type: !28)
!2341 = !DILocation(line: 0, scope: !2338)
!2342 = !DILocation(line: 792, column: 31, scope: !2338)
!2343 = !DILocation(line: 792, column: 12, scope: !2338)
!2344 = !DILocation(line: 792, column: 47, scope: !2338, atomGroup: 1, atomRank: 3)
!2345 = !DILocation(line: 792, column: 47, scope: !2338, atomGroup: 1, atomRank: 2)
!2346 = !DILocation(line: 792, column: 5, scope: !2338, atomGroup: 1, atomRank: 1)
!2347 = !DISubprogram(name: "BtlObjAnim_GetMode", scope: !3, file: !3, line: 136, type: !2348, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2348 = !DISubroutineType(types: !2349)
!2349 = !{!28, !2289}
!2350 = distinct !DISubprogram(name: "EftObj_SetRot", scope: !3, file: !3, line: 796, type: !2272, scopeLine: 796, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !2351, keyInstructions: true)
!2351 = !{!2352, !2353, !2354, !2356}
!2352 = !DILocalVariable(name: "id", arg: 1, scope: !2350, file: !3, line: 796, type: !28)
!2353 = !DILocalVariable(name: "rot", arg: 2, scope: !2350, file: !3, line: 796, type: !1311)
!2354 = !DILocalVariable(name: "__r2l6", scope: !2355, file: !3, line: 797, type: !1311)
!2355 = distinct !DILexicalBlock(scope: !2350, file: !3, line: 797, column: 6)
!2356 = !DILocalVariable(name: "__r2l7", scope: !2355, file: !3, line: 797, type: !1311)
!2357 = !DILocation(line: 0, scope: !2350)
!2358 = !DILocation(line: 0, scope: !2355)
!2359 = !DILocation(line: 797, column: 59, scope: !2355)
!2360 = !DILocation(line: 797, column: 75, scope: !2355, atomGroup: 2, atomRank: 2)
!2361 = !DILocation(line: 797, column: 81, scope: !2355)
!2362 = !DILocation(line: 798, column: 1, scope: !2350, atomGroup: 3, atomRank: 1)
!2363 = distinct !DISubprogram(name: "EftObj_SetMtx", scope: !3, file: !3, line: 801, type: !2364, scopeLine: 801, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !2366, keyInstructions: true)
!2364 = !DISubroutineType(types: !2365)
!2365 = !{null, !28, !298}
!2366 = !{!2367, !2368, !2369, !2371}
!2367 = !DILocalVariable(name: "id", arg: 1, scope: !2363, file: !3, line: 801, type: !28)
!2368 = !DILocalVariable(name: "m", arg: 2, scope: !2363, file: !3, line: 801, type: !298)
!2369 = !DILocalVariable(name: "__r2l8", scope: !2370, file: !3, line: 802, type: !298)
!2370 = distinct !DILexicalBlock(scope: !2363, file: !3, line: 802, column: 6)
!2371 = !DILocalVariable(name: "__r2l9", scope: !2370, file: !3, line: 802, type: !2289)
!2372 = !DILocation(line: 0, scope: !2363)
!2373 = !DILocation(line: 0, scope: !2370)
!2374 = !DILocation(line: 802, column: 56, scope: !2370, atomGroup: 2, atomRank: 2)
!2375 = !DILocation(line: 802, column: 73, scope: !2370)
!2376 = !DILocation(line: 803, column: 1, scope: !2363, atomGroup: 3, atomRank: 1)
!2377 = !DISubprogram(name: "BtlObjXf_SetMtx", scope: !3, file: !3, line: 137, type: !2378, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2378 = !DISubroutineType(types: !2379)
!2379 = !{null, !2289, !298}
!2380 = distinct !DISubprogram(name: "EftObj_SetVisible", scope: !3, file: !3, line: 806, type: !2381, scopeLine: 806, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, retainedNodes: !2383, keyInstructions: true)
!2381 = !DISubroutineType(types: !2382)
!2382 = !{null, !28, !28}
!2383 = !{!2384, !2385, !2386}
!2384 = !DILocalVariable(name: "id", arg: 1, scope: !2380, file: !3, line: 806, type: !28)
!2385 = !DILocalVariable(name: "on", arg: 2, scope: !2380, file: !3, line: 806, type: !28)
!2386 = !DILocalVariable(name: "obj", scope: !2380, file: !3, line: 807, type: !2387)
!2387 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2290, size: 32)
!2388 = !DILocation(line: 0, scope: !2380)
!2389 = !DILocation(line: 807, column: 37, scope: !2380, atomGroup: 1, atomRank: 3)
!2390 = !DILocation(line: 807, column: 37, scope: !2380, atomGroup: 1, atomRank: 2)
!2391 = !DILocation(line: 809, column: 9, scope: !2392, atomGroup: 2, atomRank: 2)
!2392 = distinct !DILexicalBlock(scope: !2380, file: !3, line: 809, column: 9)
!2393 = !DILocation(line: 0, scope: !2392)
!2394 = !DILocation(line: 809, column: 9, scope: !2392, atomGroup: 2, atomRank: 1)
!2395 = !DILocation(line: 814, column: 1, scope: !2380, atomGroup: 5, atomRank: 1)
!2396 = distinct !DISubprogram(name: "EftObj_Nop", scope: !3, file: !3, line: 817, type: !1305, scopeLine: 817, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !18, keyInstructions: true)
!2397 = !DILocation(line: 818, column: 1, scope: !2396, atomGroup: 1, atomRank: 1)
!2398 = !DISubprogram(name: "Dma_BeginDirect", scope: !3, file: !3, line: 110, type: !2399, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2399 = !DISubroutineType(types: !2400)
!2400 = !{!2401}
!2401 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 64)
!2402 = !DISubprogram(name: "memcpy", scope: !3, file: !3, line: 109, type: !2403, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2403 = !DISubroutineType(types: !2404)
!2404 = !{!6, !6, !2405, !48}
!2405 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2406, size: 64)
!2406 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!2407 = !DISubprogram(name: "Dma_EndDirect", scope: !3, file: !3, line: 111, type: !2408, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2408 = !DISubroutineType(types: !2409)
!2409 = !{null, !2401}
!2410 = distinct !DIAssignID()
!2411 = !DILocation(line: 0, scope: !2)
!2412 = !DILocation(line: 1053, column: 104, scope: !2, atomGroup: 1, atomRank: 2)
!2413 = !DILocation(line: 1053, column: 272, scope: !2)
!2414 = !DILocation(line: 1054, column: 6, scope: !2415, atomGroup: 7, atomRank: 2)
!2415 = distinct !DILexicalBlock(scope: !2, file: !3, line: 1054, column: 5)
!2416 = !DILocation(line: 1054, column: 7, scope: !2415, atomGroup: 7, atomRank: 1)
!2417 = !DILocation(line: 1054, column: 13, scope: !2415)
!2418 = !DILocation(line: 1054, column: 10, scope: !2415, atomGroup: 8, atomRank: 2)
!2419 = !DILocation(line: 1054, column: 17, scope: !2415, atomGroup: 8, atomRank: 1)
!2420 = !DILocation(line: 1054, column: 23, scope: !2415)
!2421 = !DILocation(line: 1054, column: 20, scope: !2415, atomGroup: 9, atomRank: 2)
!2422 = !DILocation(line: 1054, column: 29, scope: !2415, atomGroup: 9, atomRank: 1)
!2423 = !DILocation(line: 1054, column: 35, scope: !2415)
!2424 = !DILocation(line: 1054, column: 32, scope: !2415, atomGroup: 10, atomRank: 2)
!2425 = !DILocation(line: 1054, column: 39, scope: !2415, atomGroup: 10, atomRank: 1)
!2426 = !DILocation(line: 1054, column: 45, scope: !2415)
!2427 = !DILocation(line: 1054, column: 42, scope: !2415, atomGroup: 11, atomRank: 2)
!2428 = !DILocation(line: 1054, column: 39, scope: !2415, atomGroup: 11, atomRank: 1)
!2429 = !DILocation(line: 1055, column: 11, scope: !239, atomGroup: 217, atomRank: 1)
!2430 = !DILocation(line: 1055, column: 2, scope: !2, atomGroup: 218, atomRank: 1)
!2431 = !DILocation(line: 1055, column: 44, scope: !238, atomGroup: 215, atomRank: 1)
!2432 = !DILocation(line: 1055, column: 35, scope: !239, atomGroup: 216, atomRank: 1)
!2433 = !DILocation(line: 1056, column: 30, scope: !2434)
!2434 = distinct !DILexicalBlock(scope: !2435, file: !3, line: 1056, column: 18)
!2435 = distinct !DILexicalBlock(scope: !2, file: !3, line: 1056, column: 2)
!2436 = !DILocation(line: 1056, column: 24, scope: !2434)
!2437 = !DILocation(line: 1056, column: 107, scope: !2438)
!2438 = distinct !DILexicalBlock(scope: !2434, file: !3, line: 1056, column: 93)
!2439 = !DILocation(line: 1056, column: 98, scope: !2438)
!2440 = !DILocation(line: 1056, column: 29, scope: !2434, atomGroup: 42, atomRank: 2)
!2441 = !DILocation(line: 1056, column: 47, scope: !2434)
!2442 = !DILocation(line: 1056, column: 54, scope: !2434, atomGroup: 43, atomRank: 2)
!2443 = !DILocation(line: 1056, column: 76, scope: !2444, atomGroup: 44, atomRank: 2)
!2444 = distinct !DILexicalBlock(scope: !2434, file: !3, line: 1056, column: 72)
!2445 = !DILocation(line: 1056, column: 76, scope: !2444, atomGroup: 44, atomRank: 1)
!2446 = !DILocation(line: 1056, column: 29, scope: !2434, atomGroup: 283, atomRank: 2)
!2447 = !DILocation(line: 1056, column: 54, scope: !2434, atomGroup: 284, atomRank: 2)
!2448 = !DILocation(line: 1056, column: 76, scope: !2444, atomGroup: 285, atomRank: 2)
!2449 = !DILocation(line: 1056, column: 76, scope: !2444, atomGroup: 285, atomRank: 1)
!2450 = !DILocation(line: 1056, column: 97, scope: !2438, atomGroup: 286, atomRank: 2)
!2451 = !DILocation(line: 1056, column: 97, scope: !2438, atomGroup: 286, atomRank: 1)
!2452 = !DILocation(line: 1056, column: 29, scope: !2434, atomGroup: 290, atomRank: 2)
!2453 = !DILocation(line: 1056, column: 54, scope: !2434, atomGroup: 291, atomRank: 2)
!2454 = !DILocation(line: 1056, column: 76, scope: !2444, atomGroup: 292, atomRank: 2)
!2455 = !DILocation(line: 1056, column: 76, scope: !2444, atomGroup: 292, atomRank: 1)
!2456 = !DILocation(line: 1056, column: 106, scope: !2438)
!2457 = !DILocation(line: 1056, column: 97, scope: !2438, atomGroup: 293, atomRank: 2)
!2458 = !DILocation(line: 1056, column: 97, scope: !2438, atomGroup: 293, atomRank: 1)
!2459 = !DILocation(line: 1056, column: 132, scope: !2460, atomGroup: 50, atomRank: 2)
!2460 = distinct !DILexicalBlock(scope: !2, file: !3, line: 1056, column: 127)
!2461 = !DILocation(line: 1056, column: 146, scope: !2460, atomGroup: 50, atomRank: 1)
!2462 = !DILocation(line: 1055, column: 230, scope: !2463)
!2463 = distinct !DILexicalBlock(scope: !241, file: !3, line: 1055, column: 228)
!2464 = !DILocation(line: 1055, column: 125, scope: !236)
!2465 = !DILocation(line: 1055, column: 124, scope: !236, atomGroup: 22, atomRank: 2)
!2466 = !DILocation(line: 0, scope: !236)
!2467 = !DILocation(line: 1055, column: 188, scope: !241, atomGroup: 26, atomRank: 2)
!2468 = !DILocation(line: 0, scope: !241)
!2469 = !DILocation(line: 1055, column: 229, scope: !2463, atomGroup: 27, atomRank: 2)
!2470 = !DILocation(line: 1055, column: 229, scope: !2463, atomGroup: 27, atomRank: 1)
!2471 = !DILocation(line: 1055, column: 248, scope: !2472, atomGroup: 29, atomRank: 2)
!2472 = distinct !DILexicalBlock(scope: !241, file: !3, line: 1055, column: 247)
!2473 = !DILocation(line: 1055, column: 248, scope: !2472, atomGroup: 29, atomRank: 1)
!2474 = !DILocation(line: 1055, column: 188, scope: !241)
!2475 = !DILocation(line: 1055, column: 188, scope: !241, atomGroup: 227, atomRank: 2)
!2476 = !DILocation(line: 1055, column: 229, scope: !2463, atomGroup: 228, atomRank: 2)
!2477 = !DILocation(line: 1055, column: 229, scope: !2463, atomGroup: 228, atomRank: 1)
!2478 = !DILocation(line: 1055, column: 248, scope: !2472, atomGroup: 230, atomRank: 2)
!2479 = !DILocation(line: 1055, column: 248, scope: !2472, atomGroup: 230, atomRank: 1)
!2480 = !DILocation(line: 1055, column: 188, scope: !241, atomGroup: 235, atomRank: 2)
!2481 = !DILocation(line: 1055, column: 229, scope: !2463, atomGroup: 236, atomRank: 2)
!2482 = !DILocation(line: 1055, column: 229, scope: !2463, atomGroup: 236, atomRank: 1)
!2483 = !DILocation(line: 1055, column: 248, scope: !2472, atomGroup: 238, atomRank: 2)
!2484 = !DILocation(line: 1055, column: 248, scope: !2472, atomGroup: 238, atomRank: 1)
!2485 = !DILocation(line: 1055, column: 124, scope: !236, atomGroup: 243, atomRank: 2)
!2486 = !DILocation(line: 1055, column: 188, scope: !241, atomGroup: 245, atomRank: 2)
!2487 = !DILocation(line: 1055, column: 229, scope: !2463, atomGroup: 246, atomRank: 2)
!2488 = !DILocation(line: 1055, column: 229, scope: !2463, atomGroup: 246, atomRank: 1)
!2489 = !DILocation(line: 1055, column: 248, scope: !2472, atomGroup: 248, atomRank: 2)
!2490 = !DILocation(line: 1055, column: 248, scope: !2472, atomGroup: 248, atomRank: 1)
!2491 = !DILocation(line: 1055, column: 188, scope: !241, atomGroup: 250, atomRank: 2)
!2492 = !DILocation(line: 1055, column: 229, scope: !2463, atomGroup: 251, atomRank: 2)
!2493 = !DILocation(line: 1055, column: 229, scope: !2463, atomGroup: 251, atomRank: 1)
!2494 = !DILocation(line: 1055, column: 248, scope: !2472, atomGroup: 253, atomRank: 2)
!2495 = !DILocation(line: 1055, column: 248, scope: !2472, atomGroup: 253, atomRank: 1)
!2496 = !DILocation(line: 1055, column: 188, scope: !241, atomGroup: 255, atomRank: 2)
!2497 = !DILocation(line: 1055, column: 229, scope: !2463, atomGroup: 256, atomRank: 2)
!2498 = !DILocation(line: 1055, column: 229, scope: !2463, atomGroup: 256, atomRank: 1)
!2499 = !DILocation(line: 1055, column: 248, scope: !2472, atomGroup: 258, atomRank: 2)
!2500 = !DILocation(line: 1055, column: 248, scope: !2472, atomGroup: 258, atomRank: 1)
!2501 = !DILocation(line: 1055, column: 124, scope: !236, atomGroup: 263, atomRank: 2)
!2502 = !DILocation(line: 1055, column: 188, scope: !241, atomGroup: 265, atomRank: 2)
!2503 = !DILocation(line: 1055, column: 229, scope: !2463, atomGroup: 266, atomRank: 2)
!2504 = !DILocation(line: 1055, column: 229, scope: !2463, atomGroup: 266, atomRank: 1)
!2505 = !DILocation(line: 1055, column: 248, scope: !2472, atomGroup: 268, atomRank: 2)
!2506 = !DILocation(line: 1055, column: 248, scope: !2472, atomGroup: 268, atomRank: 1)
!2507 = !DILocation(line: 1055, column: 188, scope: !241, atomGroup: 270, atomRank: 2)
!2508 = !DILocation(line: 1055, column: 229, scope: !2463, atomGroup: 271, atomRank: 2)
!2509 = !DILocation(line: 1055, column: 229, scope: !2463, atomGroup: 271, atomRank: 1)
!2510 = !DILocation(line: 1055, column: 248, scope: !2472, atomGroup: 273, atomRank: 2)
!2511 = !DILocation(line: 1055, column: 248, scope: !2472, atomGroup: 273, atomRank: 1)
!2512 = !DILocation(line: 1055, column: 188, scope: !241, atomGroup: 275, atomRank: 2)
!2513 = !DILocation(line: 1055, column: 229, scope: !2463, atomGroup: 276, atomRank: 2)
!2514 = !DILocation(line: 1055, column: 229, scope: !2463, atomGroup: 276, atomRank: 1)
!2515 = !DILocation(line: 1055, column: 248, scope: !2472, atomGroup: 278, atomRank: 2)
!2516 = !DILocation(line: 1055, column: 248, scope: !2472, atomGroup: 278, atomRank: 1)
!2517 = !DILocation(line: 1055, column: 67, scope: !238, atomGroup: 35, atomRank: 2)
!2518 = !DILocation(line: 1055, column: 44, scope: !238, atomGroup: 17, atomRank: 1)
!2519 = !DILocation(line: 1055, column: 35, scope: !239, atomGroup: 18, atomRank: 1)
!2520 = distinct !{!2520, !2521, !2522}
!2521 = !DILocation(line: 1055, column: 35, scope: !239)
!2522 = !DILocation(line: 1055, column: 264, scope: !239)
!2523 = !DILocation(line: 1055, column: 32, scope: !239, atomGroup: 37, atomRank: 2)
!2524 = !DILocation(line: 1055, column: 11, scope: !239, atomGroup: 14, atomRank: 1)
!2525 = !DILocation(line: 1055, column: 2, scope: !2, atomGroup: 15, atomRank: 1)
!2526 = distinct !{!2526, !2527, !2528}
!2527 = !DILocation(line: 1055, column: 2, scope: !2)
!2528 = !DILocation(line: 1055, column: 264, scope: !2)
!2529 = !DILocation(line: 1056, column: 180, scope: !2)
!2530 = !DILocation(line: 1056, column: 182, scope: !2, atomGroup: 53, atomRank: 2)
!2531 = !DILocation(line: 1057, column: 9, scope: !2532, atomGroup: 54, atomRank: 1)
!2532 = distinct !DILexicalBlock(scope: !2, file: !3, line: 1057, column: 5)
!2533 = !DILocation(line: 1057, column: 65, scope: !2534)
!2534 = distinct !DILexicalBlock(scope: !2532, file: !3, line: 1057, column: 13)
!2535 = !DILocation(line: 1057, column: 147, scope: !2536)
!2536 = distinct !DILexicalBlock(scope: !2537, file: !3, line: 1057, column: 82)
!2537 = distinct !DILexicalBlock(scope: !2532, file: !3, line: 1057, column: 74)
!2538 = !DILocation(line: 1058, column: 2, scope: !2)
!2539 = !DILocation(line: 1058, column: 70, scope: !2540)
!2540 = distinct !DILexicalBlock(scope: !2541, file: !3, line: 1058, column: 45)
!2541 = distinct !DILexicalBlock(scope: !2, file: !3, line: 1058, column: 29)
!2542 = !DILocation(line: 1058, column: 69, scope: !2540)
!2543 = !DILocation(line: 1058, column: 98, scope: !2540)
!2544 = !DILocation(line: 1058, column: 97, scope: !2540)
!2545 = !DILocation(line: 1058, column: 86, scope: !2540)
!2546 = !DILocation(line: 1058, column: 115, scope: !2540, atomGroup: 68, atomRank: 2)
!2547 = !DILocation(line: 1058, column: 57, scope: !2540, atomGroup: 68, atomRank: 1)
!2548 = !DILocation(line: 1058, column: 140, scope: !2540, atomGroup: 69, atomRank: 2)
!2549 = !DILocation(line: 1058, column: 118, scope: !2540)
!2550 = !DILocation(line: 1058, column: 129, scope: !2540, atomGroup: 69, atomRank: 1)
!2551 = !DILocation(line: 1058, column: 168, scope: !2540)
!2552 = !DILocation(line: 1058, column: 196, scope: !2540)
!2553 = !DILocation(line: 1058, column: 195, scope: !2540)
!2554 = !DILocation(line: 1058, column: 184, scope: !2540)
!2555 = !DILocation(line: 1058, column: 213, scope: !2540, atomGroup: 70, atomRank: 2)
!2556 = !DILocation(line: 1058, column: 143, scope: !2540)
!2557 = !DILocation(line: 1058, column: 154, scope: !2540, atomGroup: 70, atomRank: 1)
!2558 = !DILocation(line: 1058, column: 115, scope: !2540, atomGroup: 297, atomRank: 2)
!2559 = !DILocation(line: 1058, column: 46, scope: !2540)
!2560 = !DILocation(line: 1058, column: 57, scope: !2540, atomGroup: 297, atomRank: 1)
!2561 = !DILocation(line: 1058, column: 140, scope: !2540, atomGroup: 298, atomRank: 2)
!2562 = !DILocation(line: 1058, column: 129, scope: !2540, atomGroup: 298, atomRank: 1)
!2563 = !DILocation(line: 1058, column: 213, scope: !2540, atomGroup: 299, atomRank: 2)
!2564 = !DILocation(line: 1058, column: 154, scope: !2540, atomGroup: 299, atomRank: 1)
!2565 = !DILocation(line: 1058, column: 115, scope: !2540, atomGroup: 303, atomRank: 2)
!2566 = !DILocation(line: 1058, column: 57, scope: !2540, atomGroup: 303, atomRank: 1)
!2567 = !DILocation(line: 1058, column: 140, scope: !2540, atomGroup: 304, atomRank: 2)
!2568 = !DILocation(line: 1058, column: 129, scope: !2540, atomGroup: 304, atomRank: 1)
!2569 = !DILocation(line: 1058, column: 213, scope: !2540, atomGroup: 305, atomRank: 2)
!2570 = !DILocation(line: 1058, column: 154, scope: !2540, atomGroup: 305, atomRank: 1)
!2571 = !DILocation(line: 1059, column: 31, scope: !2572, atomGroup: 76, atomRank: 2)
!2572 = distinct !DILexicalBlock(scope: !2573, file: !3, line: 1059, column: 18)
!2573 = distinct !DILexicalBlock(scope: !2, file: !3, line: 1059, column: 2)
!2574 = !DILocation(line: 1059, column: 98, scope: !2575)
!2575 = distinct !DILexicalBlock(scope: !2572, file: !3, line: 1059, column: 64)
!2576 = !DILocation(line: 1059, column: 97, scope: !2575)
!2577 = !DILocation(line: 1059, column: 91, scope: !2575, atomGroup: 80, atomRank: 2)
!2578 = !DILocation(line: 1059, column: 91, scope: !2575, atomGroup: 309, atomRank: 2)
!2579 = !DILocation(line: 1059, column: 91, scope: !2575, atomGroup: 313, atomRank: 2)
!2580 = !DILocation(line: 1059, column: 91, scope: !2575, atomGroup: 313, atomRank: 1)
!2581 = !DILocation(line: 1059, column: 31, scope: !2572)
!2582 = !DILocation(line: 1059, column: 31, scope: !2572, atomGroup: 317, atomRank: 2)
!2583 = !DILocation(line: 1059, column: 19, scope: !2572)
!2584 = !DILocation(line: 1059, column: 91, scope: !2575, atomGroup: 319, atomRank: 2)
!2585 = !DILocation(line: 1059, column: 91, scope: !2575, atomGroup: 320, atomRank: 2)
!2586 = !DILocation(line: 1059, column: 91, scope: !2575, atomGroup: 321, atomRank: 2)
!2587 = !DILocation(line: 1059, column: 91, scope: !2575, atomGroup: 321, atomRank: 1)
!2588 = !DILocation(line: 1059, column: 31, scope: !2572, atomGroup: 325, atomRank: 2)
!2589 = !DILocation(line: 1059, column: 91, scope: !2575, atomGroup: 327, atomRank: 2)
!2590 = !DILocation(line: 1059, column: 91, scope: !2575, atomGroup: 328, atomRank: 2)
!2591 = !DILocation(line: 1059, column: 91, scope: !2575, atomGroup: 329, atomRank: 2)
!2592 = !DILocation(line: 1059, column: 91, scope: !2575, atomGroup: 329, atomRank: 1)
!2593 = !DILocation(line: 1059, column: 111, scope: !2)
!2594 = !DILocation(line: 1059, column: 122, scope: !2, atomGroup: 85, atomRank: 1)
!2595 = distinct !DIAssignID()
!2596 = !DILocation(line: 0, scope: !311, inlinedAt: !2597)
!2597 = distinct !DILocation(line: 1059, column: 125, scope: !2)
!2598 = !DILocation(line: 183, column: 5, scope: !311, inlinedAt: !2597)
!2599 = !DILocation(line: 0, scope: !452, inlinedAt: !2600)
!2600 = distinct !DILocation(line: 1059, column: 148, scope: !2)
!2601 = !DILocation(line: 262, column: 11, scope: !452, inlinedAt: !2600)
!2602 = !DILocation(line: 262, column: 17, scope: !452, inlinedAt: !2600, atomGroup: 1, atomRank: 1)
!2603 = !DILocation(line: 263, column: 11, scope: !452, inlinedAt: !2600)
!2604 = !DILocation(line: 263, column: 16, scope: !452, inlinedAt: !2600, atomGroup: 2, atomRank: 1)
!2605 = !DILocation(line: 0, scope: !350, inlinedAt: !2606)
!2606 = distinct !DILocation(line: 1059, column: 174, scope: !2)
!2607 = !DILocation(line: 204, column: 11, scope: !350, inlinedAt: !2606)
!2608 = !DILocation(line: 204, column: 17, scope: !350, inlinedAt: !2606)
!2609 = !DILocation(line: 205, column: 9, scope: !359, inlinedAt: !2606, atomGroup: 2, atomRank: 1)
!2610 = !DILocation(line: 1060, column: 12, scope: !2611)
!2611 = distinct !DILexicalBlock(scope: !2, file: !3, line: 1060, column: 5)
!2612 = !DILocation(line: 1060, column: 12, scope: !2611, atomGroup: 86, atomRank: 2)
!2613 = !DILocation(line: 1060, column: 12, scope: !2611, atomGroup: 86, atomRank: 1)
!2614 = !DILocation(line: 1060, column: 12, scope: !2611, atomGroup: 87, atomRank: 2)
!2615 = !DILocation(line: 1060, column: 5, scope: !2611, atomGroup: 87, atomRank: 1)
!2616 = !DILocation(line: 1060, column: 127, scope: !2617)
!2617 = distinct !DILexicalBlock(scope: !2611, file: !3, line: 1060, column: 15)
!2618 = !DILocation(line: 1060, column: 116, scope: !2617)
!2619 = !DILocation(line: 1060, column: 146, scope: !2617)
!2620 = !DILocation(line: 1060, column: 135, scope: !2617)
!2621 = !DILocation(line: 1060, column: 165, scope: !2617)
!2622 = !DILocation(line: 1060, column: 154, scope: !2617)
!2623 = !DILocation(line: 1060, column: 67, scope: !2617)
!2624 = !DILocation(line: 1060, column: 179, scope: !2617)
!2625 = !DILocation(line: 1061, column: 1, scope: !2)
!2626 = !DILocation(line: 1061, column: 1, scope: !2, atomGroup: 88, atomRank: 1)
!2627 = !DISubprogram(name: "Port_cosf", scope: !2628, file: !2628, line: 6, type: !2629, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2628 = !DIFile(filename: "port/include/port_libm.h", directory: "/src")
!2629 = !DISubroutineType(types: !2630)
!2630 = !{!14, !14}
!2631 = !DISubprogram(name: "Port_sinf", scope: !2628, file: !2628, line: 5, type: !2629, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2632 = !DISubprogram(name: "Port_Dbg3", scope: !3, file: !3, line: 1060, type: !2633, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2633 = !DISubroutineType(types: !2634)
!2634 = !{null, !2635, !30, !30, !30, !30}
!2635 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2636, size: 64)
!2636 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !150)
