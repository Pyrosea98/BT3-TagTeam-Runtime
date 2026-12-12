; ModuleID = '/tmp/bt3/port/build/gen/src/src/battle/eft_g.c'
source_filename = "/tmp/bt3/port/build/gen/src/src/battle/eft_g.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.EftStorm = type { %struct.EftTexSet, [2 x i32], [4 x %struct.EftStormBolt], [33792 x i8], [64 x %struct.EftStormDrop], [2 x %struct.Vec4] }
%struct.EftTexSet = type { [32 x %struct.EftTexEntry], i32, i32 }
%struct.EftTexEntry = type { i64, i64 }
%struct.EftStormBolt = type { %struct.Vec4, i32, i32, i32, i32, i32, i32, [2 x i32] }
%struct.Vec4 = type { float, float, float, float }
%struct.EftStormDrop = type { %struct.Vec4, %struct.Vec4 }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.OtSlot = type { [2 x %struct.OtEntry] }
%struct.OtEntry = type { i32, i32 }
%struct.EftScrXyz = type { i32, i32, i32, i32 }
%struct.EftSmokeArg = type { %struct.Vec4, %struct.Vec4, %struct.Vec4, float, float, float, float, i32, i32, i32, i32 }
%struct.EftSmokeSrc = type { [3 x float], float, float, float, i16, i16, [4 x i8], [4 x i8], [12 x i8] }
%struct.anon = type { %struct.Vec4, %struct.EftBoundIdx }
%struct.EftBoundIdx = type { [4 x i32] }
%struct.EftBoundVtx = type { %struct.EftVecArg, %struct.EftVecArg, %struct.EftVecArg, %struct.EftVecArg }
%struct.EftVecArg = type { [4 x float] }
%struct.EftClipVtx = type { [4 x float], [4 x float], [4 x float] }
%struct.EftBoundQuad = type { %struct.EftBoundIdx, %struct.Vec4 }
%struct.EftShotChar = type { [5 x %struct.EftShotSlot], [80 x i8], [5 x %struct.EftShotDef], [140 x i8], i32, i32, i32, [3 x i32] }
%struct.EftShotSlot = type { [28 x i8], i32, i32, i32, [40 x i8] }
%struct.EftShotDef = type { i16, i16, i8, i8, [54 x i8], i32, [76 x i8] }

@gBtlCamView = external local_unnamed_addr global i32, align 4
@gOtCur = external local_unnamed_addr global i32, align 4
@gEftStorm = external local_unnamed_addr global i32, align 4
@sChargeBolts = internal global %struct.EftStorm zeroinitializer, align 8, !dbg !0
@sChargeBoltRng = internal global i32 0, align 4, !dbg !248
@sChargeBoltsLive = internal unnamed_addr global i1 false, align 4, !dbg !314
@sChargeBoltTrace = internal unnamed_addr global i32 0, align 4, !dbg !254
@sChargeBoltsBound = internal unnamed_addr global i32 0, align 4, !dbg !250
@islandBoltsBound = internal unnamed_addr global i1 false, align 4, !dbg !315
@.str = private unnamed_addr constant [21 x i8] c"%s/pak3us1/01156.bin\00", align 1, !dbg !215
@.str.1 = private unnamed_addr constant [3 x i8] c"rb\00", align 1, !dbg !221
@islandBoltSheet = internal global [100672 x i8] zeroinitializer, align 16, !dbg !256
@.str.2 = private unnamed_addr constant [34 x i8] c"isla-bolts(stage,bytes,bound,pad)\00", align 1, !dbg !224
@gBtlCam = external local_unnamed_addr global i32, align 4
@gEftSmokeMgr = external local_unnamed_addr global i32, align 4
@gEftSmokeClass = external global [6 x i32], align 16
@gBtlStage = external local_unnamed_addr global i32, align 4
@gEftBound = external local_unnamed_addr global i32, align 4
@gEftBoundList = external local_unnamed_addr global i32, align 4
@gEftBoundClass = external global [6 x i32], align 16
@gEftShot = external local_unnamed_addr global i32, align 4
@gEftTechEvtClass = external global [6 x i32], align 16
@gEftShotCharClass = external global [6 x i32], align 16
@sStoryNimbusSmoke = internal unnamed_addr global [2 x i32] zeroinitializer, align 4, !dbg !229
@gOtZ = external local_unnamed_addr global i32, align 4
@D_002FE9E4 = external local_unnamed_addr global [0 x float], align 4
@.str.3 = private unnamed_addr constant [40 x i8] c"ruined-bolt(frame,life,opacity,texture)\00", align 1, !dbg !263
@gGsFrame = external local_unnamed_addr global i32, align 4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 5) i32 @EftRec_GetDefClass(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !324 {
    #dbg_value(ptr %0, !369, !DIExpression(), !374)
    #dbg_value(i32 0, !370, !DIExpression(), !374)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 100, !dbg !375
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !375
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !377
  br i1 %4, label %20, label %5, !dbg !378

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 36, !dbg !379
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !380
    #dbg_value(ptr addrspace(271) %7, !371, !DIExpression(), !374)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 5, !dbg !381
  %9 = load i8, ptr addrspace(271) %8, align 1, !dbg !382
    #dbg_value(i8 %9, !372, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !374)
  %10 = load i16, ptr addrspace(271) %7, align 4, !dbg !383
    #dbg_value(i16 %10, !373, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !374)
  %11 = icmp eq i8 %9, 4, !dbg !384
  %12 = select i1 %11, i32 2, i32 0, !dbg !384
  %13 = icmp eq i8 %9, 3, !dbg !384
  %14 = select i1 %13, i32 3, i32 %12, !dbg !384
    #dbg_value(i32 %14, !370, !DIExpression(), !374)
  switch i16 %10, label %16 [
    i16 624, label %15
    i16 456, label %15
    i16 345, label %15
  ], !dbg !386

15:                                               ; preds = %5, %5, %5
    #dbg_value(i32 3, !370, !DIExpression(), !374)
  br label %16, !dbg !388

16:                                               ; preds = %5, %15
  %17 = phi i32 [ 3, %15 ], [ %14, %5 ], !dbg !374
    #dbg_value(i32 %17, !370, !DIExpression(), !374)
  %18 = icmp eq i16 %10, 367, !dbg !390
  %19 = select i1 %18, i32 4, i32 %17, !dbg !392
    #dbg_value(i32 %19, !370, !DIExpression(), !374)
  br label %20, !dbg !393

20:                                               ; preds = %1, %16
  %21 = phi i32 [ %19, %16 ], [ 0, %1 ], !dbg !374
  ret i32 %21, !dbg !394
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftUtil_MakeFacingMtx(ptr noundef %0, ptr noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #2 !dbg !395 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !416
    #dbg_assign(i1 poison, !409, !DIExpression(), !416, ptr %4, !DIExpression(), !417)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !418
    #dbg_assign(i1 poison, !410, !DIExpression(), !418, ptr %5, !DIExpression(), !417)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !419
    #dbg_assign(i1 poison, !411, !DIExpression(), !419, ptr %6, !DIExpression(), !417)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !420
    #dbg_assign(i1 poison, !412, !DIExpression(), !420, ptr %7, !DIExpression(), !417)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !421
    #dbg_assign(i1 poison, !413, !DIExpression(), !421, ptr %8, !DIExpression(), !417)
    #dbg_value(ptr %0, !406, !DIExpression(), !417)
    #dbg_value(ptr %1, !407, !DIExpression(), !417)
    #dbg_value(ptr %2, !408, !DIExpression(), !417)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !422
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !423
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !424
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #13, !dbg !425
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #13, !dbg !426
    #dbg_value(float 0.000000e+00, !415, !DIExpression(), !417)
  %9 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !427
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 72, !dbg !427
  %11 = load float, ptr addrspace(271) %10, align 4, !dbg !428
  store float %11, ptr %8, align 4, !dbg !429, !DIAssignID !430
    #dbg_assign(float %11, !413, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !430, ptr %8, !DIExpression(), !417)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 88, !dbg !431
  %13 = load float, ptr addrspace(271) %12, align 4, !dbg !432
  %14 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !433
  store float %13, ptr %14, align 4, !dbg !434, !DIAssignID !435
    #dbg_assign(float %13, !413, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !435, ptr %14, !DIExpression(), !417)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 104, !dbg !436
  %16 = load float, ptr addrspace(271) %15, align 4, !dbg !437
  %17 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !438
  store float %16, ptr %17, align 4, !dbg !439, !DIAssignID !440
    #dbg_assign(float %16, !413, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !440, ptr %17, !DIExpression(), !417)
  %18 = getelementptr inbounds nuw i8, ptr %8, i64 12, !dbg !441
  store float 1.000000e+00, ptr %18, align 4, !dbg !442, !DIAssignID !443
    #dbg_assign(float 1.000000e+00, !413, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !443, ptr %18, !DIExpression(), !417)
  %19 = call float @Vec3_Dot(ptr noundef nonnull %8, ptr noundef %1) #14, !dbg !444
    #dbg_value(float %19, !414, !DIExpression(), !417)
  %20 = fcmp olt float %19, 0.000000e+00, !dbg !445
  %21 = load float, ptr %14, align 4, !dbg !447
  br i1 %20, label %22, label %29, !dbg !448

22:                                               ; preds = %3
    #dbg_value(float poison, !414, !DIExpression(), !417)
  %23 = load float, ptr %8, align 4, !dbg !449
  %24 = fneg float %23, !dbg !451
    #dbg_assign(float %24, !409, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !452, ptr %4, !DIExpression(), !417)
  %25 = fneg float %21, !dbg !453
    #dbg_assign(float %25, !409, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !454, ptr %38, !DIExpression(), !417)
  %26 = load float, ptr %17, align 4, !dbg !455
  %27 = fneg float %26, !dbg !456
    #dbg_assign(float %27, !409, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !457, ptr %39, !DIExpression(), !417)
    #dbg_assign(float 1.000000e+00, !409, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !458, ptr %40, !DIExpression(), !417)
  %28 = fmul float %19, -5.000000e-01, !dbg !459
    #dbg_value(float %28, !415, !DIExpression(), !417)
  br label %33, !dbg !460

29:                                               ; preds = %3
  %30 = fmul float %19, 5.000000e-01, !dbg !461
    #dbg_value(float %30, !415, !DIExpression(), !417)
  %31 = load float, ptr %8, align 4, !dbg !463
    #dbg_assign(float %31, !409, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !452, ptr %4, !DIExpression(), !417)
    #dbg_assign(float %21, !409, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !454, ptr %38, !DIExpression(), !417)
  %32 = load float, ptr %17, align 4, !dbg !464
    #dbg_assign(float %32, !409, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !457, ptr %39, !DIExpression(), !417)
    #dbg_assign(float 1.000000e+00, !409, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !458, ptr %40, !DIExpression(), !417)
  br label %33

33:                                               ; preds = %29, %22
  %34 = phi float [ %24, %22 ], [ %31, %29 ], !dbg !447
  %35 = phi float [ %25, %22 ], [ %21, %29 ], !dbg !447
  %36 = phi float [ %27, %22 ], [ %32, %29 ], !dbg !447
  %37 = phi float [ %28, %22 ], [ %30, %29 ], !dbg !447
  store float %34, ptr %4, align 4, !dbg !447, !DIAssignID !452
  %38 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !447
  store float %35, ptr %38, align 4, !dbg !447, !DIAssignID !454
  %39 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !447
  store float %36, ptr %39, align 4, !dbg !447, !DIAssignID !457
  %40 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !447
  store float 1.000000e+00, ptr %40, align 4, !dbg !447, !DIAssignID !458
    #dbg_value(float %37, !415, !DIExpression(), !417)
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef %1, ptr noundef nonnull %4) #14, !dbg !465
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #14, !dbg !466
  call void @Vec4_Scale(ptr noundef nonnull %4, ptr noundef nonnull %4, float noundef %37) #14, !dbg !467
  %41 = load float, ptr %1, align 4, !dbg !468
  %42 = load float, ptr %4, align 4, !dbg !469
  %43 = fadd float %41, %42, !dbg !470
  store float %43, ptr %7, align 4, !dbg !471, !DIAssignID !472
    #dbg_assign(float %43, !412, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !472, ptr %7, !DIExpression(), !417)
  %44 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !473
  %45 = load float, ptr %44, align 4, !dbg !473
  %46 = load float, ptr %38, align 4, !dbg !474
  %47 = fadd float %45, %46, !dbg !475
  %48 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !476
  store float %47, ptr %48, align 4, !dbg !477, !DIAssignID !478
    #dbg_assign(float %47, !412, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !478, ptr %48, !DIExpression(), !417)
  %49 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !479
  %50 = load float, ptr %49, align 4, !dbg !479
  %51 = load float, ptr %39, align 4, !dbg !480
  %52 = fadd float %50, %51, !dbg !481
  %53 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !482
  store float %52, ptr %53, align 4, !dbg !483, !DIAssignID !484
    #dbg_assign(float %52, !412, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !484, ptr %53, !DIExpression(), !417)
  %54 = getelementptr inbounds nuw i8, ptr %7, i64 12, !dbg !485
  store float 1.000000e+00, ptr %54, align 4, !dbg !486, !DIAssignID !487
    #dbg_assign(float 1.000000e+00, !412, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !487, ptr %54, !DIExpression(), !417)
  call void @Vec3_Normalize(ptr noundef nonnull %7, ptr noundef nonnull %7) #14, !dbg !488
  call void @Vec3_Cross(ptr noundef nonnull %5, ptr noundef nonnull %8, ptr noundef nonnull %7) #14, !dbg !489
  call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef nonnull %5) #14, !dbg !490
  call void @Vec3_Cross(ptr noundef nonnull %6, ptr noundef nonnull %5, ptr noundef nonnull %7) #14, !dbg !491
  call void @Vec3_Normalize(ptr noundef nonnull %6, ptr noundef nonnull %6) #14, !dbg !492
  call void @Mtx_StoreIdentity(ptr noundef %0) #14, !dbg !493
  %55 = load float, ptr %5, align 4, !dbg !494
  store float %55, ptr %0, align 4, !dbg !495
  %56 = load float, ptr %6, align 4, !dbg !496
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !497
  store float %56, ptr %57, align 4, !dbg !498
  %58 = load float, ptr %7, align 4, !dbg !499
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !500
  store float %58, ptr %59, align 4, !dbg !501
  %60 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !502
  %61 = load float, ptr %60, align 4, !dbg !503
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !504
  store float %61, ptr %62, align 4, !dbg !505
  %63 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !506
  %64 = load float, ptr %63, align 4, !dbg !507
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !508
  store float %64, ptr %65, align 4, !dbg !509
  %66 = load float, ptr %48, align 4, !dbg !510
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !511
  store float %66, ptr %67, align 4, !dbg !512
  %68 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !513
  %69 = load float, ptr %68, align 4, !dbg !514
  %70 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !515
  store float %69, ptr %70, align 4, !dbg !516
  %71 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !517
  %72 = load float, ptr %71, align 4, !dbg !518
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !519
  store float %72, ptr %73, align 4, !dbg !520
  %74 = load float, ptr %53, align 4, !dbg !521
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !522
  store float %74, ptr %75, align 4, !dbg !523
  %76 = load float, ptr %2, align 4, !dbg !524
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !525
  store float %76, ptr %77, align 4, !dbg !526
  %78 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !527
  %79 = load float, ptr %78, align 4, !dbg !528
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !529
  store float %79, ptr %80, align 4, !dbg !530
  %81 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !531
  %82 = load float, ptr %81, align 4, !dbg !532
  %83 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !533
  store float %82, ptr %83, align 4, !dbg !534
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #13, !dbg !535
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #13, !dbg !535
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !535
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !535
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !535
  ret void, !dbg !536
}

; Function Attrs: noimplicitfloat
declare !dbg !537 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !540 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !543 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !546 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !549 dso_local void @Vec3_Cross(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !550 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftUtil_ClipSegToWater(ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #2 !dbg !553 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !563
    #dbg_assign(i1 poison, !558, !DIExpression(), !563, ptr %4, !DIExpression(), !564)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !565
    #dbg_assign(i1 poison, !559, !DIExpression(), !565, ptr %5, !DIExpression(), !564)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !566
    #dbg_assign(i1 poison, !560, !DIExpression(), !566, ptr %6, !DIExpression(), !564)
    #dbg_value(ptr %0, !555, !DIExpression(), !564)
    #dbg_value(ptr %1, !556, !DIExpression(), !564)
    #dbg_value(ptr %2, !557, !DIExpression(), !564)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !567
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !568
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !569
  %7 = call ptr @memset(ptr noundef nonnull %6, i32 noundef 0, i32 noundef 16) #14, !dbg !570
  %8 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !571
  store float 1.000000e+00, ptr %8, align 4, !dbg !572, !DIAssignID !573
    #dbg_assign(float 1.000000e+00, !560, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !573, ptr %8, !DIExpression(), !564)
  %9 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !574
  call void @EftWater_GetSurfaceY(ptr noundef nonnull %9) #14, !dbg !575
  store float 0.000000e+00, ptr %4, align 4, !dbg !576, !DIAssignID !577
    #dbg_assign(float 0.000000e+00, !558, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !577, ptr %4, !DIExpression(), !564)
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !578
  store float -1.000000e+00, ptr %10, align 4, !dbg !579, !DIAssignID !580
    #dbg_assign(float -1.000000e+00, !558, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !580, ptr %10, !DIExpression(), !564)
  %11 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !581
  store float 0.000000e+00, ptr %11, align 4, !dbg !582, !DIAssignID !583
    #dbg_assign(float 0.000000e+00, !558, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !583, ptr %11, !DIExpression(), !564)
  %12 = call float @Vec3_Dot(ptr noundef nonnull %4, ptr noundef nonnull %6) #14, !dbg !584
  %13 = fneg float %12, !dbg !585
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !586
  store float %13, ptr %14, align 4, !dbg !587, !DIAssignID !588
    #dbg_assign(float %13, !558, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !588, ptr %14, !DIExpression(), !564)
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef %1, ptr noundef %2) #14, !dbg !589
  %15 = call float @Vec3_Dot(ptr noundef nonnull %4, ptr noundef %1) #14, !dbg !590
    #dbg_value(float %15, !561, !DIExpression(), !564)
  %16 = call float @Vec3_Dot(ptr noundef nonnull %4, ptr noundef nonnull %5) #14, !dbg !591
    #dbg_value(float %16, !562, !DIExpression(), !564)
  %17 = load float, ptr %14, align 4, !dbg !592
  %18 = fadd float %15, %17, !dbg !593
  %19 = fdiv float %18, %16, !dbg !594
  %20 = fsub float 1.000000e+00, %19, !dbg !595
  call void @Vec4_Lerp(ptr noundef %0, ptr noundef %1, ptr noundef %2, float noundef %20) #14, !dbg !596
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !597
  store float 1.000000e+00, ptr %21, align 4, !dbg !598
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !599
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !599
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !599
  ret void, !dbg !600
}

; Function Attrs: noimplicitfloat
declare !dbg !601 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !604 dso_local void @EftWater_GetSurfaceY(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !608 dso_local void @Vec4_Lerp(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftUtil_IsCamUnderWater() local_unnamed_addr #2 !dbg !611 {
  %1 = alloca %struct.Mtx44, align 4, !DIAssignID !617
    #dbg_assign(i1 poison, !615, !DIExpression(), !617, ptr %1, !DIExpression(), !618)
  %2 = alloca float, align 4, !DIAssignID !619
    #dbg_assign(i1 poison, !616, !DIExpression(), !619, ptr %2, !DIExpression(), !618)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #13, !dbg !620
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !621
  store float 0.000000e+00, ptr %2, align 4, !dbg !622, !DIAssignID !623
    #dbg_assign(float 0.000000e+00, !616, !DIExpression(), !623, ptr %2, !DIExpression(), !618)
  %3 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !624
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !625
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !626
  call void @Mtx_InverseRT(ptr noundef nonnull %1, ptr noundef %5) #14, !dbg !627
  call void @BtlStage_GetWaterLevel(ptr noundef nonnull %2) #14, !dbg !628
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !629
  %7 = load float, ptr %6, align 4, !dbg !629
  %8 = load float, ptr %2, align 4, !dbg !630
  %9 = fcmp oge float %7, %8, !dbg !631
  %10 = zext i1 %9 to i32, !dbg !632
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !633
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #13, !dbg !633
  ret i32 %10, !dbg !634
}

; Function Attrs: noimplicitfloat
declare !dbg !635 dso_local void @Mtx_InverseRT(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !638 dso_local void @BtlStage_GetWaterLevel(ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @EftUtil_IsScreenPosClipped(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !639 {
    #dbg_value(ptr %0, !651, !DIExpression(), !653)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !654
  %3 = load i32, ptr %2, align 4, !dbg !654
  %4 = icmp slt i32 %3, 1, !dbg !656
  br i1 %4, label %15, label %5, !dbg !657

5:                                                ; preds = %1
  %6 = load i32, ptr %0, align 4, !dbg !658
  %7 = add i32 %6, -65520, !dbg !660
  %8 = icmp ult i32 %7, -65519, !dbg !660
  br i1 %8, label %15, label %9, !dbg !660

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !661
  %11 = load i32, ptr %10, align 4, !dbg !661
    #dbg_value(i32 %11, !652, !DIExpression(DW_OP_consts, 1, DW_OP_lt, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !653)
  %12 = add i32 %11, -65520, !dbg !662
  %13 = icmp ult i32 %12, -65519, !dbg !662
  %14 = zext i1 %13 to i32, !dbg !662
    #dbg_value(i32 %14, !652, !DIExpression(), !653)
  br label %15, !dbg !664

15:                                               ; preds = %5, %1, %9
  %16 = phi i32 [ %14, %9 ], [ 1, %1 ], [ 1, %5 ], !dbg !653
  ret i32 %16, !dbg !665
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftUtil_DrawTri(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4, ptr noundef readonly captures(none) %5, ptr noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, ptr noundef readonly captures(none) %8, i32 noundef %9, i32 noundef %10, i64 noundef %11) local_unnamed_addr #5 !dbg !666 {
    #dbg_value(ptr %0, !670, !DIExpression(), !684)
    #dbg_value(ptr %1, !671, !DIExpression(), !684)
    #dbg_value(ptr %2, !672, !DIExpression(), !684)
    #dbg_value(ptr %3, !673, !DIExpression(), !684)
    #dbg_value(ptr %4, !674, !DIExpression(), !684)
    #dbg_value(ptr %5, !675, !DIExpression(), !684)
    #dbg_value(ptr %6, !676, !DIExpression(), !684)
    #dbg_value(ptr %7, !677, !DIExpression(), !684)
    #dbg_value(ptr %8, !678, !DIExpression(), !684)
    #dbg_value(i32 %9, !679, !DIExpression(), !684)
    #dbg_value(i32 %10, !680, !DIExpression(), !684)
    #dbg_value(i64 %11, !681, !DIExpression(), !684)
    #dbg_value(i64 268423679713632, !682, !DIExpression(), !684)
  %13 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !685
    #dbg_value(ptr addrspace(271) %13, !683, !DIExpression(), !684)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 128, !dbg !686
  store ptr addrspace(271) %14, ptr @gOtCur, align 4, !dbg !687
  store i32 536870919, ptr addrspace(271) %13, align 8, !dbg !688
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 12, !dbg !689
  store i32 1342177287, ptr addrspace(271) %15, align 4, !dbg !690
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 32, !dbg !691
  store i64 91, ptr addrspace(271) %16, align 8, !dbg !692
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 8, !dbg !693
  store i32 268435456, ptr addrspace(271) %17, align 8, !dbg !694
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 16, !dbg !695
  store i64 -4323455642275643391, ptr addrspace(271) %18, align 8, !dbg !696
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 24, !dbg !697
  store i64 268423679713632, ptr addrspace(271) %19, align 8, !dbg !698
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !699
  store i32 0, ptr addrspace(271) %20, align 4, !dbg !700
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 120, !dbg !701
  store i64 0, ptr addrspace(271) %21, align 8, !dbg !702
  %22 = load float, ptr %3, align 4, !dbg !703
  %23 = fptoui float %22 to i32, !dbg !704
  %24 = trunc i32 %23 to i8, !dbg !705
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 48, !dbg !706
  store i8 %24, ptr addrspace(271) %25, align 8, !dbg !707
  %26 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !708
  %27 = load float, ptr %26, align 4, !dbg !709
  %28 = fptoui float %27 to i32, !dbg !710
  %29 = trunc i32 %28 to i8, !dbg !711
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 49, !dbg !712
  store i8 %29, ptr addrspace(271) %30, align 1, !dbg !713
  %31 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !714
  %32 = load float, ptr %31, align 4, !dbg !715
  %33 = fptoui float %32 to i32, !dbg !716
  %34 = trunc i32 %33 to i8, !dbg !717
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 50, !dbg !718
  store i8 %34, ptr addrspace(271) %35, align 2, !dbg !719
  %36 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !720
  %37 = load float, ptr %36, align 4, !dbg !721
  %38 = fptoui float %37 to i32, !dbg !722
  %39 = trunc i32 %38 to i8, !dbg !723
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 51, !dbg !724
  store i8 %39, ptr addrspace(271) %40, align 1, !dbg !725
  %41 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !726
  %42 = load float, ptr %41, align 4, !dbg !727
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 52, !dbg !728
  store float %42, ptr addrspace(271) %43, align 4, !dbg !729
  %44 = load float, ptr %4, align 4, !dbg !730
  %45 = fptoui float %44 to i32, !dbg !731
  %46 = trunc i32 %45 to i8, !dbg !732
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 72, !dbg !733
  store i8 %46, ptr addrspace(271) %47, align 8, !dbg !734
  %48 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !735
  %49 = load float, ptr %48, align 4, !dbg !736
  %50 = fptoui float %49 to i32, !dbg !737
  %51 = trunc i32 %50 to i8, !dbg !738
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 73, !dbg !739
  store i8 %51, ptr addrspace(271) %52, align 1, !dbg !740
  %53 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !741
  %54 = load float, ptr %53, align 4, !dbg !742
  %55 = fptoui float %54 to i32, !dbg !743
  %56 = trunc i32 %55 to i8, !dbg !744
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 74, !dbg !745
  store i8 %56, ptr addrspace(271) %57, align 2, !dbg !746
  %58 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !747
  %59 = load float, ptr %58, align 4, !dbg !748
  %60 = fptoui float %59 to i32, !dbg !749
  %61 = trunc i32 %60 to i8, !dbg !750
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 75, !dbg !751
  store i8 %61, ptr addrspace(271) %62, align 1, !dbg !752
  %63 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !753
  %64 = load float, ptr %63, align 4, !dbg !754
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 76, !dbg !755
  store float %64, ptr addrspace(271) %65, align 4, !dbg !756
  %66 = load float, ptr %5, align 4, !dbg !757
  %67 = fptoui float %66 to i32, !dbg !758
  %68 = trunc i32 %67 to i8, !dbg !759
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 96, !dbg !760
  store i8 %68, ptr addrspace(271) %69, align 8, !dbg !761
  %70 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !762
  %71 = load float, ptr %70, align 4, !dbg !763
  %72 = fptoui float %71 to i32, !dbg !764
  %73 = trunc i32 %72 to i8, !dbg !765
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 97, !dbg !766
  store i8 %73, ptr addrspace(271) %74, align 1, !dbg !767
  %75 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !768
  %76 = load float, ptr %75, align 4, !dbg !769
  %77 = fptoui float %76 to i32, !dbg !770
  %78 = trunc i32 %77 to i8, !dbg !771
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 98, !dbg !772
  store i8 %78, ptr addrspace(271) %79, align 2, !dbg !773
  %80 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !774
  %81 = load float, ptr %80, align 4, !dbg !775
  %82 = fptoui float %81 to i32, !dbg !776
  %83 = trunc i32 %82 to i8, !dbg !777
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 99, !dbg !778
  store i8 %83, ptr addrspace(271) %84, align 1, !dbg !779
  %85 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !780
  %86 = load float, ptr %85, align 4, !dbg !781
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 100, !dbg !782
  store float %86, ptr addrspace(271) %87, align 4, !dbg !783
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 40, !dbg !784
  store i64 %11, ptr addrspace(271) %88, align 8, !dbg !785
  %89 = load float, ptr %6, align 4, !dbg !786
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 56, !dbg !787
  store float %89, ptr addrspace(271) %90, align 8, !dbg !788
  %91 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !789
  %92 = load float, ptr %91, align 4, !dbg !790
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 60, !dbg !791
  store float %92, ptr addrspace(271) %93, align 4, !dbg !792
  %94 = load float, ptr %7, align 4, !dbg !793
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 80, !dbg !794
  store float %94, ptr addrspace(271) %95, align 8, !dbg !795
  %96 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !796
  %97 = load float, ptr %96, align 4, !dbg !797
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 84, !dbg !798
  store float %97, ptr addrspace(271) %98, align 4, !dbg !799
  %99 = load float, ptr %8, align 4, !dbg !800
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 104, !dbg !801
  store float %99, ptr addrspace(271) %100, align 8, !dbg !802
  %101 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !803
  %102 = load float, ptr %101, align 4, !dbg !804
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 108, !dbg !805
  store float %102, ptr addrspace(271) %103, align 4, !dbg !806
  %104 = load i32, ptr %0, align 4, !dbg !807
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 64, !dbg !808
  %106 = load i64, ptr addrspace(271) %105, align 8, !dbg !809
  %107 = and i32 %104, 65535, !dbg !809
  %108 = zext nneg i32 %107 to i64, !dbg !809
  %109 = and i64 %106, -65536, !dbg !809
  %110 = or disjoint i64 %109, %108, !dbg !810
  store i64 %110, ptr addrspace(271) %105, align 8, !dbg !811
  %111 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !812
  %112 = load i32, ptr %111, align 4, !dbg !812
  %113 = shl i32 %112, 16, !dbg !813
  %114 = zext i32 %113 to i64, !dbg !813
  %115 = and i64 %110, -4294901761, !dbg !813
  %116 = or disjoint i64 %115, %114, !dbg !814
  store i64 %116, ptr addrspace(271) %105, align 8, !dbg !815
  %117 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !816
  %118 = load i32, ptr %117, align 4, !dbg !816
  %119 = and i32 %118, 16777215, !dbg !817
  %120 = zext nneg i32 %119 to i64, !dbg !817
  %121 = shl nuw nsw i64 %120, 32, !dbg !817
  %122 = and i64 %116, 4294967295, !dbg !817
  %123 = or disjoint i64 %121, %122, !dbg !818
  %124 = or disjoint i64 %123, -72057594037927936, !dbg !819
  store i64 %124, ptr addrspace(271) %105, align 8, !dbg !820
  %125 = load i32, ptr %1, align 4, !dbg !821
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 88, !dbg !822
  %127 = load i64, ptr addrspace(271) %126, align 8, !dbg !823
  %128 = and i32 %125, 65535, !dbg !823
  %129 = zext nneg i32 %128 to i64, !dbg !823
  %130 = and i64 %127, -65536, !dbg !823
  %131 = or disjoint i64 %130, %129, !dbg !824
  store i64 %131, ptr addrspace(271) %126, align 8, !dbg !825
  %132 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !826
  %133 = load i32, ptr %132, align 4, !dbg !826
  %134 = shl i32 %133, 16, !dbg !827
  %135 = zext i32 %134 to i64, !dbg !827
  %136 = and i64 %131, -4294901761, !dbg !827
  %137 = or disjoint i64 %136, %135, !dbg !828
  store i64 %137, ptr addrspace(271) %126, align 8, !dbg !829
  %138 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !830
  %139 = load i32, ptr %138, align 4, !dbg !830
  %140 = and i32 %139, 16777215, !dbg !831
  %141 = zext nneg i32 %140 to i64, !dbg !831
  %142 = shl nuw nsw i64 %141, 32, !dbg !831
  %143 = and i64 %137, 4294967295, !dbg !831
  %144 = or disjoint i64 %142, %143, !dbg !832
  %145 = or disjoint i64 %144, -72057594037927936, !dbg !833
  store i64 %145, ptr addrspace(271) %126, align 8, !dbg !834
  %146 = load i32, ptr %2, align 4, !dbg !835
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 112, !dbg !836
  %148 = load i64, ptr addrspace(271) %147, align 8, !dbg !837
  %149 = and i32 %146, 65535, !dbg !837
  %150 = zext nneg i32 %149 to i64, !dbg !837
  %151 = and i64 %148, -65536, !dbg !837
  %152 = or disjoint i64 %151, %150, !dbg !838
  store i64 %152, ptr addrspace(271) %147, align 8, !dbg !839
  %153 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !840
  %154 = load i32, ptr %153, align 4, !dbg !840
  %155 = shl i32 %154, 16, !dbg !841
  %156 = zext i32 %155 to i64, !dbg !841
  %157 = and i64 %152, -4294901761, !dbg !841
  %158 = or disjoint i64 %157, %156, !dbg !842
  store i64 %158, ptr addrspace(271) %147, align 8, !dbg !843
  %159 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !844
  %160 = load i32, ptr %159, align 4, !dbg !844
  %161 = and i32 %160, 16777215, !dbg !845
  %162 = zext nneg i32 %161 to i64, !dbg !845
  %163 = shl nuw nsw i64 %162, 32, !dbg !845
  %164 = and i64 %158, 4294967295, !dbg !845
  %165 = or disjoint i64 %163, %164, !dbg !846
  %166 = or disjoint i64 %165, -72057594037927936, !dbg !847
  store i64 %166, ptr addrspace(271) %147, align 8, !dbg !848
    #dbg_value(ptr poison, !849, !DIExpression(), !864)
    #dbg_value(i32 %10, !855, !DIExpression(), !864)
    #dbg_value(i32 %9, !856, !DIExpression(), !864)
    #dbg_value(i32 poison, !856, !DIExpression(), !864)
  %167 = icmp slt i32 %10, 0, !dbg !866
  br i1 %167, label %168, label %170, !dbg !868

168:                                              ; preds = %12
  %169 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !869
    #dbg_value(ptr addrspace(271) %182, !857, !DIExpression(), !864)
  br label %177, !dbg !871

170:                                              ; preds = %12
  %171 = icmp samesign ugt i32 %10, 4095, !dbg !872
  %172 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !874
    #dbg_value(ptr addrspace(271) %182, !857, !DIExpression(), !864)
    #dbg_value(ptr addrspace(271) %182, !857, !DIExpression(), !864)
  br i1 %171, label %173, label %175, !dbg !875

173:                                              ; preds = %170
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 65520, !dbg !876
  br label %177, !dbg !878

175:                                              ; preds = %170
  %176 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %172, i32 %10, !dbg !879
  br label %177

177:                                              ; preds = %168, %173, %175
  %178 = phi ptr addrspace(271) [ %174, %173 ], [ %176, %175 ], [ %169, %168 ]
  %179 = icmp sgt i32 %9, 1, !dbg !881
  %180 = add nsw i32 %9, -2
  %181 = select i1 %179, i32 %180, i32 %9, !dbg !883
    #dbg_value(i32 %181, !856, !DIExpression(), !864)
  %182 = getelementptr inbounds %struct.OtEntry, ptr addrspace(271) %178, i32 %181, !dbg !884
    #dbg_value(ptr addrspace(271) %182, !857, !DIExpression(), !864)
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 4, !dbg !885
  %184 = load ptr addrspace(271), ptr addrspace(271) %183, align 4, !dbg !885
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 4, !dbg !886
  store ptr addrspace(271) %13, ptr addrspace(271) %185, align 4, !dbg !887
  store ptr addrspace(271) %13, ptr addrspace(271) %183, align 4, !dbg !888
  ret void, !dbg !889
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStorm_Init(ptr noundef readnone captures(none) %0) local_unnamed_addr #2 !dbg !890 {
    #dbg_value(ptr %0, !895, !DIExpression(), !910)
  %2 = tail call i32 @BtlScene_GetStageData() #14, !dbg !911
    #dbg_value(i32 %2, !896, !DIExpression(), !910)
  %3 = load ptr addrspace(271), ptr @gEftStorm, align 4, !dbg !912
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !913
  br i1 %4, label %8, label %5, !dbg !914

5:                                                ; preds = %1
    #dbg_value(ptr addrspace(271) %3, !897, !DIExpression(), !915)
  %6 = tail call i32 @BtlPool_GetCurrent() #14, !dbg !916
    #dbg_value(i32 %6, !902, !DIExpression(), !915)
  %7 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !917
  tail call void @BtlPool_Free(i32 noundef %6, ptr noundef %7) #14, !dbg !918
  store ptr addrspace(271) null, ptr @gEftStorm, align 4, !dbg !919
  br label %8, !dbg !920

8:                                                ; preds = %5, %1
    #dbg_value(i64 36592, !903, !DIExpression(), !921)
  %9 = tail call i32 @BtlPool_GetCurrent() #14, !dbg !922
    #dbg_value(i32 %9, !905, !DIExpression(), !921)
  %10 = tail call ptr @BtlPool_Alloc(i32 noundef %9, i32 noundef 36592) #14, !dbg !923
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !924
  store ptr addrspace(271) %11, ptr @gEftStorm, align 4, !dbg !925
  %12 = tail call ptr @memset(ptr noundef %10, i32 noundef 0, i32 noundef 36592) #14, !dbg !926
  %13 = inttoptr i32 %2 to ptr addrspace(271), !dbg !927
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !927
  %15 = tail call ptr @BtlScene_GetPackEntry(ptr noundef %14, i32 noundef 14) #14, !dbg !928
    #dbg_value(ptr %15, !906, !DIExpression(), !929)
  %16 = load ptr addrspace(271), ptr @gEftStorm, align 4, !dbg !930
    #dbg_value(ptr addrspace(271) %16, !909, !DIExpression(), !929)
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !931
  tail call void @EftTexSet_Load32(ptr noundef %17, ptr noundef %15) #14, !dbg !932
    #dbg_value(ptr %0, !933, !DIExpression(), !939)
  %18 = load ptr addrspace(271), ptr @gEftStorm, align 4, !dbg !941
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 528, !dbg !942
    #dbg_value(ptr addrspace(271) %19, !936, !DIExpression(), !939)
    #dbg_value(i32 0, !938, !DIExpression(), !939)
    #dbg_value(i32 0, !938, !DIExpression(), !939)
    #dbg_value(ptr addrspace(271) %19, !936, !DIExpression(), !939)
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !943
    #dbg_value(ptr %20, !946, !DIExpression(), !952)
  %21 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !954
  tail call fastcc void @storm_spawn_bolt(ptr noundef %21, ptr noundef %20, ptr noundef null) #15, !dbg !955
    #dbg_value(i32 1, !938, !DIExpression(), !939)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 576, !dbg !956
    #dbg_value(ptr addrspace(271) %22, !936, !DIExpression(), !939)
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !943
    #dbg_value(ptr %23, !946, !DIExpression(), !952)
  %24 = load ptr addrspace(271), ptr @gEftStorm, align 4, !dbg !954
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !954
  tail call fastcc void @storm_spawn_bolt(ptr noundef %25, ptr noundef %23, ptr noundef null) #15, !dbg !955
    #dbg_value(i32 2, !938, !DIExpression(), !939)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 624, !dbg !957
    #dbg_value(ptr addrspace(271) %26, !936, !DIExpression(), !939)
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !943
    #dbg_value(ptr %27, !946, !DIExpression(), !952)
  %28 = load ptr addrspace(271), ptr @gEftStorm, align 4, !dbg !954
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !954
  tail call fastcc void @storm_spawn_bolt(ptr noundef %29, ptr noundef %27, ptr noundef null) #15, !dbg !955
    #dbg_value(i32 3, !938, !DIExpression(), !939)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 672, !dbg !958
    #dbg_value(ptr addrspace(271) %30, !936, !DIExpression(), !939)
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !943
    #dbg_value(ptr %31, !946, !DIExpression(), !952)
  %32 = load ptr addrspace(271), ptr @gEftStorm, align 4, !dbg !954
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !954
  tail call fastcc void @storm_spawn_bolt(ptr noundef %33, ptr noundef %31, ptr noundef null) #15, !dbg !955
    #dbg_value(i32 4, !938, !DIExpression(), !939)
    #dbg_value(ptr addrspace(271) %30, !936, !DIExpression(DW_OP_plus_uconst, 48, DW_OP_stack_value), !939)
  tail call void @EftStorm_InitRain() #15, !dbg !959
  ret void, !dbg !960
}

; Function Attrs: noimplicitfloat
declare !dbg !961 dso_local i32 @BtlScene_GetStageData() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !962 dso_local i32 @BtlPool_GetCurrent() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !964 dso_local void @BtlPool_Free(i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !967 dso_local ptr @BtlPool_Alloc(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !970 dso_local ptr @BtlScene_GetPackEntry(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !973 dso_local void @EftTexSet_Load32(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStorm_Reset(ptr noundef readnone captures(none) %0) local_unnamed_addr #2 !dbg !934 {
    #dbg_value(ptr %0, !933, !DIExpression(), !976)
  %2 = load ptr addrspace(271), ptr @gEftStorm, align 4, !dbg !977
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 528, !dbg !978
    #dbg_value(ptr addrspace(271) %3, !936, !DIExpression(), !976)
    #dbg_value(i32 0, !938, !DIExpression(), !976)
    #dbg_value(i32 0, !938, !DIExpression(), !976)
    #dbg_value(ptr addrspace(271) %3, !936, !DIExpression(), !976)
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !979
    #dbg_value(ptr %4, !946, !DIExpression(), !980)
  %5 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !982
  tail call fastcc void @storm_spawn_bolt(ptr noundef %5, ptr noundef %4, ptr noundef null) #15, !dbg !983
    #dbg_value(i32 1, !938, !DIExpression(), !976)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 576, !dbg !984
    #dbg_value(ptr addrspace(271) %6, !936, !DIExpression(), !976)
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !979
    #dbg_value(ptr %7, !946, !DIExpression(), !980)
  %8 = load ptr addrspace(271), ptr @gEftStorm, align 4, !dbg !982
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !982
  tail call fastcc void @storm_spawn_bolt(ptr noundef %9, ptr noundef %7, ptr noundef null) #15, !dbg !983
    #dbg_value(i32 2, !938, !DIExpression(), !976)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 624, !dbg !985
    #dbg_value(ptr addrspace(271) %10, !936, !DIExpression(), !976)
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !979
    #dbg_value(ptr %11, !946, !DIExpression(), !980)
  %12 = load ptr addrspace(271), ptr @gEftStorm, align 4, !dbg !982
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !982
  tail call fastcc void @storm_spawn_bolt(ptr noundef %13, ptr noundef %11, ptr noundef null) #15, !dbg !983
    #dbg_value(i32 3, !938, !DIExpression(), !976)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 672, !dbg !986
    #dbg_value(ptr addrspace(271) %14, !936, !DIExpression(), !976)
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !979
    #dbg_value(ptr %15, !946, !DIExpression(), !980)
  %16 = load ptr addrspace(271), ptr @gEftStorm, align 4, !dbg !982
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !982
  tail call fastcc void @storm_spawn_bolt(ptr noundef %17, ptr noundef %15, ptr noundef null) #15, !dbg !983
    #dbg_value(i32 4, !938, !DIExpression(), !976)
    #dbg_value(ptr addrspace(271) %14, !936, !DIExpression(DW_OP_plus_uconst, 48, DW_OP_stack_value), !976)
  ret void, !dbg !987
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStorm_InitRain() local_unnamed_addr #2 !dbg !988 {
  %1 = load ptr addrspace(271), ptr @gEftStorm, align 4, !dbg !995
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 34512, !dbg !996
    #dbg_value(ptr addrspace(271) %2, !992, !DIExpression(), !997)
    #dbg_value(i32 0, !994, !DIExpression(), !997)
  br label %3, !dbg !998

3:                                                ; preds = %0, %3
  %4 = phi i32 [ 0, %0 ], [ %25, %3 ]
  %5 = phi ptr addrspace(271) [ %2, %0 ], [ %26, %3 ]
    #dbg_value(i32 %4, !994, !DIExpression(), !997)
    #dbg_value(ptr addrspace(271) %5, !992, !DIExpression(), !997)
  %6 = tail call i32 @Port_Rand() #14, !dbg !999
  %7 = and i32 %6, 1023, !dbg !1002
  %8 = add nsw i32 %7, -511, !dbg !1003
  %9 = sitofp i32 %8 to float, !dbg !1004
  store float %9, ptr addrspace(271) %5, align 4, !dbg !1005
  %10 = tail call i32 @Port_Rand() #14, !dbg !1006
  %11 = and i32 %10, 1023, !dbg !1007
  %12 = add nsw i32 %11, -511, !dbg !1008
  %13 = sitofp i32 %12 to float, !dbg !1009
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !1010
  store float %13, ptr addrspace(271) %14, align 4, !dbg !1011
  %15 = tail call i32 @Port_Rand() #14, !dbg !1012
  %16 = and i32 %15, 1023, !dbg !1013
  %17 = add nsw i32 %16, -511, !dbg !1014
  %18 = sitofp i32 %17 to float, !dbg !1015
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !1016
  store float %18, ptr addrspace(271) %19, align 4, !dbg !1017
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !1018
  store float 1.000000e+00, ptr addrspace(271) %20, align 4, !dbg !1019
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !1020
  store float 0.000000e+00, ptr addrspace(271) %21, align 4, !dbg !1021
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 20, !dbg !1022
  store float 0x4033999980000000, ptr addrspace(271) %22, align 4, !dbg !1023
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 24, !dbg !1024
  store float 0.000000e+00, ptr addrspace(271) %23, align 4, !dbg !1025
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 28, !dbg !1026
  store float 0.000000e+00, ptr addrspace(271) %24, align 4, !dbg !1027
  %25 = add nuw nsw i32 %4, 1, !dbg !1028
    #dbg_value(i32 %25, !994, !DIExpression(), !997)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 32, !dbg !1029
    #dbg_value(ptr addrspace(271) %26, !992, !DIExpression(), !997)
  %27 = icmp eq i32 %25, 64, !dbg !1030
  br i1 %27, label %28, label %3, !dbg !1031, !llvm.loop !1032

28:                                               ; preds = %3
  ret void, !dbg !1035
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStorm_Term() local_unnamed_addr #2 !dbg !1036 {
  %1 = load ptr addrspace(271), ptr @gEftStorm, align 4, !dbg !1041
    #dbg_value(ptr addrspace(271) %1, !1038, !DIExpression(), !1042)
  %2 = tail call i32 @BtlPool_GetCurrent() #14, !dbg !1043
    #dbg_value(i32 %2, !1040, !DIExpression(), !1042)
  %3 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !1044
  tail call void @BtlPool_Free(i32 noundef %2, ptr noundef %3) #14, !dbg !1045
  ret void, !dbg !1046
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStorm_Update() local_unnamed_addr #2 !dbg !1047 {
  %1 = load ptr addrspace(271), ptr @gEftStorm, align 4, !dbg !1051
    #dbg_value(ptr addrspace(271) %1, !1049, !DIExpression(DW_OP_plus_uconst, 528, DW_OP_stack_value), !1052)
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !1053
  tail call void @EftTexSet_Keep32(ptr noundef %2, i32 noundef 1, i32 noundef 0) #14, !dbg !1054
  %3 = tail call ptr @Battle_GetWork() #14, !dbg !1055
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1057
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 6640, !dbg !1058
  %6 = load i64, ptr addrspace(271) %5, align 8, !dbg !1058
  %7 = and i64 %6, 256, !dbg !1059
  %8 = icmp eq i64 %7, 0, !dbg !1060
  br i1 %8, label %9, label %89, !dbg !1061

9:                                                ; preds = %0
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 528, !dbg !1062
    #dbg_value(i32 0, !1050, !DIExpression(), !1052)
    #dbg_value(ptr addrspace(271) %10, !1049, !DIExpression(), !1052)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 560, !dbg !1063
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1063
  %13 = icmp eq i32 %12, 0, !dbg !1067
  br i1 %13, label %16, label %14, !dbg !1068

14:                                               ; preds = %9
  %15 = add nsw i32 %12, -1, !dbg !1069
  store i32 %15, ptr addrspace(271) %11, align 4, !dbg !1071
  br label %26, !dbg !1072

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 544, !dbg !1073
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !1073
  %19 = icmp eq i32 %18, 0, !dbg !1075
  br i1 %19, label %22, label %20, !dbg !1076

20:                                               ; preds = %16
  %21 = add nsw i32 %18, -1, !dbg !1077
  store i32 %21, ptr addrspace(271) %17, align 4, !dbg !1079
  br label %26, !dbg !1080

22:                                               ; preds = %16
  %23 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1081
    #dbg_value(ptr %23, !946, !DIExpression(), !1083)
  %24 = load ptr addrspace(271), ptr @gEftStorm, align 4, !dbg !1085
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !1085
  tail call fastcc void @storm_spawn_bolt(ptr noundef %25, ptr noundef %23, ptr noundef null) #15, !dbg !1086
  br label %26

26:                                               ; preds = %14, %22, %20
    #dbg_value(i32 1, !1050, !DIExpression(), !1052)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 576, !dbg !1087
    #dbg_value(ptr addrspace(271) %27, !1049, !DIExpression(), !1052)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 608, !dbg !1063
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !1063
  %30 = icmp eq i32 %29, 0, !dbg !1088
  br i1 %30, label %33, label %31, !dbg !1089

31:                                               ; preds = %26
  %32 = add nsw i32 %29, -1, !dbg !1090
  store i32 %32, ptr addrspace(271) %28, align 4, !dbg !1091
  br label %43, !dbg !1072

33:                                               ; preds = %26
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 592, !dbg !1073
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !1073
  %36 = icmp eq i32 %35, 0, !dbg !1092
  br i1 %36, label %39, label %37, !dbg !1093

37:                                               ; preds = %33
  %38 = add nsw i32 %35, -1, !dbg !1094
  store i32 %38, ptr addrspace(271) %34, align 4, !dbg !1095
  br label %43, !dbg !1080

39:                                               ; preds = %33
  %40 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !1081
    #dbg_value(ptr %40, !946, !DIExpression(), !1083)
  %41 = load ptr addrspace(271), ptr @gEftStorm, align 4, !dbg !1085
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !1085
  tail call fastcc void @storm_spawn_bolt(ptr noundef %42, ptr noundef %40, ptr noundef null) #15, !dbg !1086
  br label %43

43:                                               ; preds = %39, %37, %31
    #dbg_value(i32 2, !1050, !DIExpression(), !1052)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 624, !dbg !1096
    #dbg_value(ptr addrspace(271) %44, !1049, !DIExpression(), !1052)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 656, !dbg !1063
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !1063
  %47 = icmp eq i32 %46, 0, !dbg !1097
  br i1 %47, label %50, label %48, !dbg !1098

48:                                               ; preds = %43
  %49 = add nsw i32 %46, -1, !dbg !1099
  store i32 %49, ptr addrspace(271) %45, align 4, !dbg !1100
  br label %60, !dbg !1072

50:                                               ; preds = %43
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 640, !dbg !1073
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !1073
  %53 = icmp eq i32 %52, 0, !dbg !1101
  br i1 %53, label %56, label %54, !dbg !1102

54:                                               ; preds = %50
  %55 = add nsw i32 %52, -1, !dbg !1103
  store i32 %55, ptr addrspace(271) %51, align 4, !dbg !1104
  br label %60, !dbg !1080

56:                                               ; preds = %50
  %57 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !1081
    #dbg_value(ptr %57, !946, !DIExpression(), !1083)
  %58 = load ptr addrspace(271), ptr @gEftStorm, align 4, !dbg !1085
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !1085
  tail call fastcc void @storm_spawn_bolt(ptr noundef %59, ptr noundef %57, ptr noundef null) #15, !dbg !1086
  br label %60

60:                                               ; preds = %56, %54, %48
    #dbg_value(i32 3, !1050, !DIExpression(), !1052)
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 672, !dbg !1105
    #dbg_value(ptr addrspace(271) %61, !1049, !DIExpression(), !1052)
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 704, !dbg !1063
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !1063
  %64 = icmp eq i32 %63, 0, !dbg !1106
  br i1 %64, label %67, label %65, !dbg !1107

65:                                               ; preds = %60
  %66 = add nsw i32 %63, -1, !dbg !1108
  store i32 %66, ptr addrspace(271) %62, align 4, !dbg !1109
  br label %77, !dbg !1072

67:                                               ; preds = %60
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 688, !dbg !1073
  %69 = load i32, ptr addrspace(271) %68, align 4, !dbg !1073
  %70 = icmp eq i32 %69, 0, !dbg !1110
  br i1 %70, label %73, label %71, !dbg !1111

71:                                               ; preds = %67
  %72 = add nsw i32 %69, -1, !dbg !1112
  store i32 %72, ptr addrspace(271) %68, align 4, !dbg !1113
  br label %77, !dbg !1080

73:                                               ; preds = %67
  %74 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !1081
    #dbg_value(ptr %74, !946, !DIExpression(), !1083)
  %75 = load ptr addrspace(271), ptr @gEftStorm, align 4, !dbg !1085
  %76 = addrspacecast ptr addrspace(271) %75 to ptr, !dbg !1085
  tail call fastcc void @storm_spawn_bolt(ptr noundef %76, ptr noundef %74, ptr noundef null) #15, !dbg !1086
  br label %77

77:                                               ; preds = %73, %71, %65
    #dbg_value(i32 4, !1050, !DIExpression(), !1052)
    #dbg_value(ptr addrspace(271) %61, !1049, !DIExpression(DW_OP_plus_uconst, 48, DW_OP_stack_value), !1052)
  %78 = load ptr addrspace(271), ptr @gEftStorm, align 4, !dbg !1114
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 34512, !dbg !1120
    #dbg_value(ptr addrspace(271) %79, !1117, !DIExpression(), !1121)
    #dbg_value(i32 0, !1118, !DIExpression(), !1121)
  br label %80, !dbg !1122

80:                                               ; preds = %80, %77
  %81 = phi i32 [ 0, %77 ], [ %86, %80 ]
  %82 = phi ptr addrspace(271) [ %79, %77 ], [ %87, %80 ]
    #dbg_value(i32 %81, !1118, !DIExpression(), !1121)
    #dbg_value(ptr addrspace(271) %82, !1117, !DIExpression(), !1121)
  %83 = addrspacecast ptr addrspace(271) %82 to ptr, !dbg !1123
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 16, !dbg !1126
  %85 = addrspacecast ptr addrspace(271) %84 to ptr, !dbg !1127
  tail call void @Vec4_Add(ptr noundef %83, ptr noundef %83, ptr noundef %85) #14, !dbg !1128
  %86 = add nuw nsw i32 %81, 1, !dbg !1129
    #dbg_value(i32 %86, !1118, !DIExpression(), !1121)
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 32, !dbg !1130
    #dbg_value(ptr addrspace(271) %87, !1117, !DIExpression(), !1121)
  %88 = icmp eq i32 %86, 64, !dbg !1131
  br i1 %88, label %89, label %80, !dbg !1132, !llvm.loop !1133

89:                                               ; preds = %80, %0
  ret void, !dbg !1136
}

; Function Attrs: noimplicitfloat
declare !dbg !1137 dso_local void @EftTexSet_Keep32(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1140 dso_local ptr @Battle_GetWork() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStorm_SpawnBolt(ptr noundef initializes((0, 8)) %0) local_unnamed_addr #2 !dbg !947 {
    #dbg_value(ptr %0, !946, !DIExpression(), !1143)
  %2 = load ptr addrspace(271), ptr @gEftStorm, align 4, !dbg !1144
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1144
  tail call fastcc void @storm_spawn_bolt(ptr noundef %3, ptr noundef %0, ptr noundef null) #15, !dbg !1145
  ret void, !dbg !1146
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStorm_MoveRain() local_unnamed_addr #2 !dbg !1115 {
  %1 = load ptr addrspace(271), ptr @gEftStorm, align 4, !dbg !1147
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 34512, !dbg !1148
    #dbg_value(ptr addrspace(271) %2, !1117, !DIExpression(), !1149)
    #dbg_value(i32 0, !1118, !DIExpression(), !1149)
  br label %3, !dbg !1150

3:                                                ; preds = %0, %3
  %4 = phi i32 [ 0, %0 ], [ %9, %3 ]
  %5 = phi ptr addrspace(271) [ %2, %0 ], [ %10, %3 ]
    #dbg_value(i32 %4, !1118, !DIExpression(), !1149)
    #dbg_value(ptr addrspace(271) %5, !1117, !DIExpression(), !1149)
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1151
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !1152
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1153
  tail call void @Vec4_Add(ptr noundef %6, ptr noundef %6, ptr noundef %8) #14, !dbg !1154
  %9 = add nuw nsw i32 %4, 1, !dbg !1155
    #dbg_value(i32 %9, !1118, !DIExpression(), !1149)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 32, !dbg !1156
    #dbg_value(ptr addrspace(271) %10, !1117, !DIExpression(), !1149)
  %11 = icmp eq i32 %9, 64, !dbg !1157
  br i1 %11, label %12, label %3, !dbg !1158, !llvm.loop !1159

12:                                               ; preds = %3
  ret void, !dbg !1162
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStorm_DrawBolts(ptr noundef %0) local_unnamed_addr #2 !dbg !1163 {
    #dbg_value(ptr %0, !1165, !DIExpression(), !1166)
  %2 = load ptr addrspace(271), ptr @gEftStorm, align 4, !dbg !1167
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1167
  tail call fastcc void @storm_draw_bolts(ptr noundef %3, ptr noundef %0, i32 noundef 128) #15, !dbg !1168
  ret void, !dbg !1169
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @storm_draw_bolts(ptr noundef readonly captures(address) %0, ptr noundef %1, i32 noundef range(i32 -9544371, 9544372) %2) unnamed_addr #2 !dbg !1170 {
  %4 = alloca %struct.Mtx44, align 4, !DIAssignID !1212
    #dbg_assign(i1 poison, !1178, !DIExpression(), !1212, ptr %4, !DIExpression(), !1213)
  %5 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !1214
    #dbg_assign(i1 poison, !1179, !DIExpression(), !1214, ptr %5, !DIExpression(), !1213)
  %6 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !1215
    #dbg_assign(i1 poison, !1181, !DIExpression(), !1215, ptr %6, !DIExpression(), !1213)
  %7 = alloca [4 x %struct.EftScrXyz], align 16, !DIAssignID !1216
    #dbg_assign(i1 poison, !1182, !DIExpression(), !1216, ptr %7, !DIExpression(), !1213)
    #dbg_value(ptr %0, !1175, !DIExpression(), !1213)
    #dbg_value(ptr %1, !1176, !DIExpression(), !1213)
    #dbg_value(i32 %2, !1177, !DIExpression(), !1213)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !1217
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !1218
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !1219
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #13, !dbg !1220
  call void @Vec4_Set(ptr noundef nonnull %5, float noundef -4.000000e+00, float noundef -1.500000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00) #14, !dbg !1221
  %8 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !1222
  call void @Vec4_Set(ptr noundef nonnull %8, float noundef 4.000000e+00, float noundef 8.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00) #14, !dbg !1223
  %9 = getelementptr inbounds nuw i8, ptr %5, i64 32, !dbg !1224
  call void @Vec4_Set(ptr noundef nonnull %9, float noundef -8.000000e+00, float noundef -3.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00) #14, !dbg !1225
  %10 = getelementptr inbounds nuw i8, ptr %5, i64 48, !dbg !1226
  %11 = load float, ptr @D_002FE9E4, align 4, !dbg !1227
  call void @Vec4_Set(ptr noundef nonnull %10, float noundef 8.000000e+00, float noundef %11, float noundef 0.000000e+00, float noundef 0.000000e+00) #14, !dbg !1228
  %12 = call float @EftStage_GetTintScale() #14, !dbg !1229
  %13 = fmul float %12, 1.280000e+02, !dbg !1230
    #dbg_value(float %13, !1210, !DIExpression(), !1213)
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %5, float noundef 1.500000e+02) #14, !dbg !1231
  call void @Vec4_Scale(ptr noundef nonnull %8, ptr noundef nonnull %8, float noundef 1.500000e+02) #14, !dbg !1232
  call void @Vec4_Scale(ptr noundef nonnull %9, ptr noundef nonnull %9, float noundef 1.500000e+02) #14, !dbg !1233
  call void @Vec4_Scale(ptr noundef nonnull %10, ptr noundef nonnull %10, float noundef 1.500000e+02) #14, !dbg !1234
  call void @Mtx_StoreIdentity(ptr noundef nonnull %4) #14, !dbg !1235
  %14 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1236
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !1238
  br i1 %15, label %19, label %16, !dbg !1239

16:                                               ; preds = %3
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 64, !dbg !1240
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !1242
  call void @Mtx_InverseRT(ptr noundef nonnull %4, ptr noundef %18) #14, !dbg !1243
  br label %19, !dbg !1244

19:                                               ; preds = %16, %3
    #dbg_value(i32 536870912, !1185, !DIExpression(), !1213)
  call void @Mtx_MulVec4(ptr noundef nonnull %5, ptr noundef nonnull %4, ptr noundef nonnull %5) #14, !dbg !1245
    #dbg_value(i32 1342177280, !1186, !DIExpression(), !1213)
  call void @Mtx_MulVec4(ptr noundef nonnull %8, ptr noundef nonnull %4, ptr noundef nonnull %8) #14, !dbg !1246
  call void @Mtx_MulVec4(ptr noundef nonnull %9, ptr noundef nonnull %4, ptr noundef nonnull %9) #14, !dbg !1247
  call void @Mtx_MulVec4(ptr noundef nonnull %10, ptr noundef nonnull %4, ptr noundef nonnull %10) #14, !dbg !1248
  call void @Vu0Cur_Push() #14, !dbg !1249
    #dbg_value(i32 536870919, !1185, !DIExpression(), !1213)
    #dbg_value(i32 1342177287, !1186, !DIExpression(), !1213)
  %20 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1250
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 320, !dbg !1251
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !1252
  call void @Vu0Cur_LoadMtx(ptr noundef %22) #14, !dbg !1253
    #dbg_value(i32 3, !1184, !DIExpression(), !1213)
    #dbg_value(ptr %1, !1176, !DIExpression(), !1213)
  %23 = icmp eq ptr %0, @sChargeBolts
  %24 = fptoui float %13 to i32
  %25 = trunc i32 %24 to i8
  %26 = getelementptr inbounds nuw i8, ptr %7, i64 32
  %27 = getelementptr inbounds nuw i8, ptr %7, i64 36
  %28 = getelementptr inbounds nuw i8, ptr %7, i64 40
  %29 = getelementptr inbounds nuw i8, ptr %7, i64 48
  %30 = getelementptr inbounds nuw i8, ptr %7, i64 52
  %31 = getelementptr inbounds nuw i8, ptr %7, i64 4
  %32 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %33 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %34 = getelementptr inbounds nuw i8, ptr %7, i64 20
  %35 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %36 = getelementptr inbounds nuw i8, ptr %7, i64 24
  %37 = getelementptr inbounds nuw i8, ptr %7, i64 20
  %38 = getelementptr inbounds nuw i8, ptr %6, i64 32
  %39 = getelementptr inbounds nuw i8, ptr %7, i64 40
  %40 = getelementptr inbounds nuw i8, ptr %7, i64 36
  %41 = getelementptr inbounds nuw i8, ptr %6, i64 48
  %42 = getelementptr inbounds nuw i8, ptr %7, i64 56
  %43 = getelementptr inbounds nuw i8, ptr %7, i64 52
  br label %44, !dbg !1254

44:                                               ; preds = %19, %471
  %45 = phi ptr [ %1, %19 ], [ %473, %471 ]
  %46 = phi i32 [ 3, %19 ], [ %472, %471 ]
    #dbg_value(ptr %45, !1176, !DIExpression(), !1213)
    #dbg_value(i32 %46, !1184, !DIExpression(), !1213)
  %47 = getelementptr inbounds nuw i8, ptr %45, i64 16, !dbg !1255
  %48 = load i32, ptr %47, align 4, !dbg !1255
  %49 = icmp eq i32 %48, 0, !dbg !1259
  br i1 %49, label %471, label %50, !dbg !1260

50:                                               ; preds = %44
  %51 = getelementptr inbounds nuw i8, ptr %45, i64 32, !dbg !1261
  %52 = load i32, ptr %51, align 4, !dbg !1261
  %53 = icmp eq i32 %52, 0, !dbg !1262
  br i1 %53, label %54, label %471, !dbg !1263

54:                                               ; preds = %50
  %55 = getelementptr inbounds nuw i8, ptr %45, i64 12
    #dbg_value(i64 0, !1211, !DIExpression(), !1213)
  store float 1.000000e+00, ptr %55, align 4, !dbg !1264
  call void @Vec4_Add(ptr noundef nonnull %6, ptr noundef nonnull %5, ptr noundef nonnull %45) #14, !dbg !1267
  %56 = call i32 @Vu0Cur_ProjectPoint(ptr noundef nonnull %7, ptr noundef nonnull %6) #14, !dbg !1268
    #dbg_value(ptr %7, !1269, !DIExpression(), !1273)
    #dbg_value(i32 0, !1272, !DIExpression(), !1273)
  %57 = load i32, ptr %32, align 8, !dbg !1276
  %58 = icmp sgt i32 %57, 0, !dbg !1278
  br i1 %58, label %59, label %471, !dbg !1279

59:                                               ; preds = %54
  %60 = load i32, ptr %7, align 16, !dbg !1280
  %61 = add i32 %60, -1, !dbg !1281
  %62 = icmp ult i32 %61, 65535, !dbg !1281
  br i1 %62, label %63, label %471, !dbg !1281

63:                                               ; preds = %59
  %64 = load i32, ptr %31, align 4, !dbg !1282
    #dbg_value(i32 %64, !1272, !DIExpression(DW_OP_consts, 1, DW_OP_lt, DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1273)
  %65 = add i32 %64, -65536, !dbg !1285
  %66 = icmp ult i32 %65, -65535, !dbg !1285
  br i1 %66, label %471, label %67, !dbg !1285

67:                                               ; preds = %63
    #dbg_value(i64 1, !1211, !DIExpression(), !1213)
  store float 1.000000e+00, ptr %55, align 4, !dbg !1286
  call void @Vec4_Add(ptr noundef nonnull %35, ptr noundef nonnull %8, ptr noundef nonnull %45) #14, !dbg !1267
  %68 = call i32 @Vu0Cur_ProjectPoint(ptr noundef nonnull %33, ptr noundef nonnull %35) #14, !dbg !1268
    #dbg_value(ptr %33, !1269, !DIExpression(), !1273)
    #dbg_value(i32 0, !1272, !DIExpression(), !1273)
  %69 = load i32, ptr %36, align 8, !dbg !1276
  %70 = icmp sgt i32 %69, 0, !dbg !1287
  br i1 %70, label %71, label %471, !dbg !1288

71:                                               ; preds = %67
  %72 = load i32, ptr %33, align 16, !dbg !1280
  %73 = add i32 %72, -1, !dbg !1289
  %74 = icmp ult i32 %73, 65535, !dbg !1289
  br i1 %74, label %75, label %471, !dbg !1289

75:                                               ; preds = %71
  %76 = load i32, ptr %37, align 4, !dbg !1282
    #dbg_value(i32 %76, !1272, !DIExpression(DW_OP_consts, 1, DW_OP_lt, DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1273)
  %77 = add i32 %76, -65536, !dbg !1290
  %78 = icmp ult i32 %77, -65535, !dbg !1290
  br i1 %78, label %471, label %79, !dbg !1290

79:                                               ; preds = %75
    #dbg_value(i64 2, !1211, !DIExpression(), !1213)
  store float 1.000000e+00, ptr %55, align 4, !dbg !1291
  call void @Vec4_Add(ptr noundef nonnull %38, ptr noundef nonnull %9, ptr noundef nonnull %45) #14, !dbg !1267
  %80 = call i32 @Vu0Cur_ProjectPoint(ptr noundef nonnull %26, ptr noundef nonnull %38) #14, !dbg !1268
    #dbg_value(ptr %26, !1269, !DIExpression(), !1273)
    #dbg_value(i32 0, !1272, !DIExpression(), !1273)
  %81 = load i32, ptr %39, align 8, !dbg !1276
  %82 = icmp sgt i32 %81, 0, !dbg !1292
  br i1 %82, label %83, label %471, !dbg !1293

83:                                               ; preds = %79
  %84 = load i32, ptr %26, align 16, !dbg !1280
  %85 = add i32 %84, -1, !dbg !1294
  %86 = icmp ult i32 %85, 65535, !dbg !1294
  br i1 %86, label %87, label %471, !dbg !1294

87:                                               ; preds = %83
  %88 = load i32, ptr %40, align 4, !dbg !1282
    #dbg_value(i32 %88, !1272, !DIExpression(DW_OP_consts, 1, DW_OP_lt, DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1273)
  %89 = add i32 %88, -65536, !dbg !1295
  %90 = icmp ult i32 %89, -65535, !dbg !1295
  br i1 %90, label %471, label %91, !dbg !1295

91:                                               ; preds = %87
    #dbg_value(i64 3, !1211, !DIExpression(), !1213)
  store float 1.000000e+00, ptr %55, align 4, !dbg !1296
  call void @Vec4_Add(ptr noundef nonnull %41, ptr noundef nonnull %10, ptr noundef nonnull %45) #14, !dbg !1267
  %92 = call i32 @Vu0Cur_ProjectPoint(ptr noundef nonnull %29, ptr noundef nonnull %41) #14, !dbg !1268
    #dbg_value(ptr %29, !1269, !DIExpression(), !1273)
    #dbg_value(i32 0, !1272, !DIExpression(), !1273)
  %93 = load i32, ptr %42, align 8, !dbg !1276
  %94 = icmp sgt i32 %93, 0, !dbg !1297
  br i1 %94, label %95, label %471, !dbg !1298

95:                                               ; preds = %91
  %96 = load i32, ptr %29, align 16, !dbg !1280
  %97 = add i32 %96, -1, !dbg !1299
  %98 = icmp ult i32 %97, 65535, !dbg !1299
  br i1 %98, label %99, label %471, !dbg !1299

99:                                               ; preds = %95
  %100 = load i32, ptr %43, align 4, !dbg !1282
    #dbg_value(i32 %100, !1272, !DIExpression(DW_OP_consts, 1, DW_OP_lt, DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1273)
  %101 = add i32 %100, -65536, !dbg !1300
  %102 = icmp ult i32 %101, -65535, !dbg !1300
  br i1 %102, label %471, label %103, !dbg !1300

103:                                              ; preds = %99
    #dbg_value(i64 4, !1211, !DIExpression(), !1213)
  %104 = load i32, ptr @sChargeBoltTrace, align 4
  %105 = icmp slt i32 %104, 12
  %106 = select i1 %23, i1 %105, i1 false, !dbg !1301
  br i1 %106, label %107, label %113, !dbg !1301

107:                                              ; preds = %103
  %108 = add nsw i32 %104, 1, !dbg !1303
  store i32 %108, ptr @sChargeBoltTrace, align 4, !dbg !1305
  %109 = load i32, ptr @gGsFrame, align 4, !dbg !1306
  %110 = load i32, ptr %47, align 4, !dbg !1307
  %111 = getelementptr inbounds nuw i8, ptr %45, i64 28, !dbg !1308
  %112 = load i32, ptr %111, align 4, !dbg !1308
  call void @Port_GroundTrace(ptr noundef nonnull @.str.3, i32 noundef %109, i32 noundef %110, i32 noundef %2, i32 noundef %112) #14, !dbg !1309
  br label %113, !dbg !1310

113:                                              ; preds = %107, %103
  %114 = getelementptr inbounds nuw i8, ptr %45, i64 36, !dbg !1311
  %115 = load i32, ptr %114, align 4, !dbg !1311
  %116 = icmp eq i32 %115, 0, !dbg !1313
    #dbg_value(i32 128, !1314, !DIExpression(), !1320)
    #dbg_value(i32 128, !1314, !DIExpression(), !1324)
  %117 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !1328
    #dbg_value(ptr addrspace(271) %117, !1319, !DIExpression(), !1320)
    #dbg_value(ptr addrspace(271) %117, !1319, !DIExpression(), !1324)
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 128, !dbg !1330
  store ptr addrspace(271) %118, ptr @gOtCur, align 4, !dbg !1331
    #dbg_value(ptr addrspace(271) %117, !1187, !DIExpression(), !1213)
    #dbg_value(ptr addrspace(271) %117, !1187, !DIExpression(), !1213)
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 24, !dbg !1329
  store i64 268436062347616, ptr addrspace(271) %119, align 8, !dbg !1329
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 8, !dbg !1329
  store i32 268435456, ptr addrspace(271) %120, align 8, !dbg !1329
  store i32 536870919, ptr addrspace(271) %117, align 8, !dbg !1329
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 4, !dbg !1329
  store i32 0, ptr addrspace(271) %121, align 4, !dbg !1329
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 16, !dbg !1329
  store i64 -4323455642275643391, ptr addrspace(271) %122, align 8, !dbg !1329
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 12, !dbg !1329
  store i32 1342177287, ptr addrspace(271) %123, align 4, !dbg !1329
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 32, !dbg !1329
  store i64 84, ptr addrspace(271) %124, align 8, !dbg !1329
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 48, !dbg !1329
  store i8 %25, ptr addrspace(271) %125, align 8, !dbg !1329
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 49, !dbg !1329
  store i8 %25, ptr addrspace(271) %126, align 1, !dbg !1329
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 50, !dbg !1329
  store i8 %25, ptr addrspace(271) %127, align 2, !dbg !1329
  %128 = load i32, ptr %47, align 4, !dbg !1329
  %129 = shl i32 %128, 7, !dbg !1329
  %130 = getelementptr inbounds nuw i8, ptr %45, i64 20, !dbg !1329
  %131 = load i32, ptr %130, align 4, !dbg !1329
  %132 = sdiv i32 %129, %131, !dbg !1329
  %133 = mul nsw i32 %132, %2, !dbg !1329
  %134 = sdiv i32 %133, 128, !dbg !1329
  %135 = trunc i32 %134 to i8, !dbg !1329
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 51, !dbg !1329
  store i8 %135, ptr addrspace(271) %136, align 1, !dbg !1329
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 52, !dbg !1329
  store float 1.000000e+00, ptr addrspace(271) %137, align 4, !dbg !1329
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 56, !dbg !1329
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 64, !dbg !1329
  %140 = load i64, ptr addrspace(271) %139, align 8, !dbg !1329
  %141 = and i64 %140, -65536, !dbg !1329
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 72, !dbg !1329
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 80, !dbg !1329
  br i1 %116, label %241, label %144, !dbg !1332

144:                                              ; preds = %113
  %145 = load i32, ptr %26, align 16, !dbg !1333
  %146 = and i32 %145, 65535, !dbg !1334
  %147 = zext nneg i32 %146 to i64, !dbg !1334
  %148 = or disjoint i64 %141, %147, !dbg !1335
  store i64 %148, ptr addrspace(271) %139, align 8, !dbg !1336
  %149 = load i32, ptr %27, align 4, !dbg !1337
  %150 = shl i32 %149, 16, !dbg !1338
  %151 = zext i32 %150 to i64, !dbg !1338
  %152 = and i64 %148, -4294901761, !dbg !1338
  %153 = or disjoint i64 %152, %151, !dbg !1339
  store i64 %153, ptr addrspace(271) %139, align 8, !dbg !1340
  %154 = load i32, ptr %28, align 8, !dbg !1341
  %155 = and i32 %154, 16777215, !dbg !1342
  %156 = zext nneg i32 %155 to i64, !dbg !1342
  %157 = shl nuw nsw i64 %156, 32, !dbg !1342
  %158 = and i64 %153, 4294967295, !dbg !1342
  %159 = or disjoint i64 %157, %158, !dbg !1343
  %160 = or disjoint i64 %159, -72057594037927936, !dbg !1344
  store i64 %160, ptr addrspace(271) %139, align 8, !dbg !1345
  %161 = load i32, ptr %29, align 16, !dbg !1346
  %162 = load i64, ptr addrspace(271) %143, align 8, !dbg !1347
  %163 = and i32 %161, 65535, !dbg !1347
  %164 = zext nneg i32 %163 to i64, !dbg !1347
  %165 = and i64 %162, -65536, !dbg !1347
  %166 = or disjoint i64 %165, %164, !dbg !1348
  store i64 %166, ptr addrspace(271) %143, align 8, !dbg !1349
  %167 = load i32, ptr %27, align 4, !dbg !1350
  %168 = shl i32 %167, 16, !dbg !1351
  %169 = zext i32 %168 to i64, !dbg !1351
  %170 = and i64 %166, -4294901761, !dbg !1351
  %171 = or disjoint i64 %170, %169, !dbg !1352
  store i64 %171, ptr addrspace(271) %143, align 8, !dbg !1353
  %172 = load i32, ptr %28, align 8, !dbg !1354
  %173 = and i32 %172, 16777215, !dbg !1355
  %174 = zext nneg i32 %173 to i64, !dbg !1355
  %175 = shl nuw nsw i64 %174, 32, !dbg !1355
  %176 = and i64 %171, 4294967295, !dbg !1355
  %177 = or disjoint i64 %175, %176, !dbg !1356
  %178 = or disjoint i64 %177, -72057594037927936, !dbg !1357
  store i64 %178, ptr addrspace(271) %143, align 8, !dbg !1358
  %179 = load i32, ptr %26, align 16, !dbg !1359
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 88, !dbg !1360
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 96, !dbg !1361
  %182 = load i64, ptr addrspace(271) %181, align 8, !dbg !1362
  %183 = and i32 %179, 65535, !dbg !1362
  %184 = zext nneg i32 %183 to i64, !dbg !1362
  %185 = and i64 %182, -65536, !dbg !1362
  %186 = or disjoint i64 %185, %184, !dbg !1363
  store i64 %186, ptr addrspace(271) %181, align 8, !dbg !1364
  %187 = load i32, ptr %30, align 4, !dbg !1365
  %188 = shl i32 %187, 16, !dbg !1366
  %189 = zext i32 %188 to i64, !dbg !1366
  %190 = and i64 %186, -4294901761, !dbg !1366
  %191 = or disjoint i64 %190, %189, !dbg !1367
  store i64 %191, ptr addrspace(271) %181, align 8, !dbg !1368
  %192 = load i32, ptr %28, align 8, !dbg !1369
  %193 = and i32 %192, 16777215, !dbg !1370
  %194 = zext nneg i32 %193 to i64, !dbg !1370
  %195 = shl nuw nsw i64 %194, 32, !dbg !1370
  %196 = and i64 %191, 4294967295, !dbg !1370
  %197 = or disjoint i64 %195, %196, !dbg !1371
  %198 = or disjoint i64 %197, -72057594037927936, !dbg !1372
  store i64 %198, ptr addrspace(271) %181, align 8, !dbg !1373
  %199 = load i32, ptr %29, align 16, !dbg !1374
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 104, !dbg !1375
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 112, !dbg !1376
  %202 = load i64, ptr addrspace(271) %201, align 8, !dbg !1377
  %203 = and i32 %199, 65535, !dbg !1377
  %204 = zext nneg i32 %203 to i64, !dbg !1377
  %205 = and i64 %202, -65536, !dbg !1377
  %206 = or disjoint i64 %205, %204, !dbg !1378
  store i64 %206, ptr addrspace(271) %201, align 8, !dbg !1379
  %207 = load i32, ptr %30, align 4, !dbg !1380
  %208 = shl i32 %207, 16, !dbg !1381
  %209 = zext i32 %208 to i64, !dbg !1381
  %210 = and i64 %206, -4294901761, !dbg !1381
  %211 = or disjoint i64 %210, %209, !dbg !1382
  store i64 %211, ptr addrspace(271) %201, align 8, !dbg !1383
  %212 = load i32, ptr %28, align 8, !dbg !1384
  %213 = and i32 %212, 16777215, !dbg !1385
  %214 = zext nneg i32 %213 to i64, !dbg !1385
  %215 = shl nuw nsw i64 %214, 32, !dbg !1385
  %216 = and i64 %211, 4294967295, !dbg !1385
  %217 = or disjoint i64 %215, %216, !dbg !1386
  %218 = or disjoint i64 %217, -72057594037927936, !dbg !1387
  store i64 %218, ptr addrspace(271) %201, align 8, !dbg !1388
  store float 0.000000e+00, ptr addrspace(271) %138, align 8, !dbg !1389
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 60, !dbg !1390
  store float 0.000000e+00, ptr addrspace(271) %219, align 4, !dbg !1391
  store float 1.000000e+00, ptr addrspace(271) %142, align 8, !dbg !1392
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 76, !dbg !1393
  store float 0.000000e+00, ptr addrspace(271) %220, align 4, !dbg !1394
  store float 0.000000e+00, ptr addrspace(271) %180, align 8, !dbg !1395
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 92, !dbg !1396
  store float 1.000000e+00, ptr addrspace(271) %221, align 4, !dbg !1397
  store float 1.000000e+00, ptr addrspace(271) %200, align 8, !dbg !1398
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 108, !dbg !1399
  store float 1.000000e+00, ptr addrspace(271) %222, align 4, !dbg !1400
  %223 = getelementptr inbounds nuw i8, ptr %45, i64 28, !dbg !1401
  %224 = load i32, ptr %223, align 4, !dbg !1401
  %225 = sext i32 %224 to i64, !dbg !1402
  %226 = getelementptr inbounds %struct.EftTexEntry, ptr %0, i64 %225, !dbg !1402
  %227 = load i64, ptr %226, align 8, !dbg !1403
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 40, !dbg !1404
  store i64 %227, ptr addrspace(271) %228, align 8, !dbg !1405
  %229 = load i32, ptr %28, align 8, !dbg !1406
  %230 = ashr i32 %229, 8, !dbg !1407
    #dbg_value(ptr poison, !849, !DIExpression(), !1408)
    #dbg_value(i32 %230, !855, !DIExpression(), !1408)
    #dbg_value(i32 poison, !856, !DIExpression(), !1408)
  %231 = icmp slt i32 %230, 0, !dbg !1410
  br i1 %231, label %232, label %234, !dbg !1411

232:                                              ; preds = %144
  %233 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1412
    #dbg_value(ptr addrspace(271) poison, !857, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !1408)
  br label %465, !dbg !1413

234:                                              ; preds = %144
  %235 = icmp samesign ugt i32 %230, 4095, !dbg !1414
  %236 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1415
    #dbg_value(ptr addrspace(271) poison, !857, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !1408)
  br i1 %235, label %237, label %239, !dbg !1416

237:                                              ; preds = %234
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %236, i32 65520, !dbg !1417
  br label %465, !dbg !1418

239:                                              ; preds = %234
  %240 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %236, i32 %230, !dbg !1419
  br label %465

241:                                              ; preds = %113
  %242 = load i32, ptr %7, align 16, !dbg !1420
  %243 = and i32 %242, 65535, !dbg !1421
  %244 = zext nneg i32 %243 to i64, !dbg !1421
  %245 = or disjoint i64 %141, %244, !dbg !1422
  store i64 %245, ptr addrspace(271) %139, align 8, !dbg !1423
  %246 = load i32, ptr %31, align 4, !dbg !1424
  %247 = shl i32 %246, 16, !dbg !1425
  %248 = zext i32 %247 to i64, !dbg !1425
  %249 = and i64 %245, -4294901761, !dbg !1425
  %250 = or disjoint i64 %249, %248, !dbg !1426
  store i64 %250, ptr addrspace(271) %139, align 8, !dbg !1427
  %251 = load i32, ptr %32, align 8, !dbg !1428
  %252 = and i32 %251, 16777215, !dbg !1429
  %253 = zext nneg i32 %252 to i64, !dbg !1429
  %254 = shl nuw nsw i64 %253, 32, !dbg !1429
  %255 = and i64 %250, 4294967295, !dbg !1429
  %256 = or disjoint i64 %254, %255, !dbg !1430
  %257 = or disjoint i64 %256, -72057594037927936, !dbg !1431
  store i64 %257, ptr addrspace(271) %139, align 8, !dbg !1432
  %258 = load i32, ptr %33, align 16, !dbg !1433
  %259 = load i64, ptr addrspace(271) %143, align 8, !dbg !1434
  %260 = and i32 %258, 65535, !dbg !1434
  %261 = zext nneg i32 %260 to i64, !dbg !1434
  %262 = and i64 %259, -65536, !dbg !1434
  %263 = or disjoint i64 %262, %261, !dbg !1435
  store i64 %263, ptr addrspace(271) %143, align 8, !dbg !1436
  %264 = load i32, ptr %31, align 4, !dbg !1437
  %265 = shl i32 %264, 16, !dbg !1438
  %266 = zext i32 %265 to i64, !dbg !1438
  %267 = and i64 %263, -4294901761, !dbg !1438
  %268 = or disjoint i64 %267, %266, !dbg !1439
  store i64 %268, ptr addrspace(271) %143, align 8, !dbg !1440
  %269 = load i32, ptr %32, align 8, !dbg !1441
  %270 = and i32 %269, 16777215, !dbg !1442
  %271 = zext nneg i32 %270 to i64, !dbg !1442
  %272 = shl nuw nsw i64 %271, 32, !dbg !1442
  %273 = and i64 %268, 4294967295, !dbg !1442
  %274 = or disjoint i64 %272, %273, !dbg !1443
  %275 = or disjoint i64 %274, -72057594037927936, !dbg !1444
  store i64 %275, ptr addrspace(271) %143, align 8, !dbg !1445
  %276 = load i32, ptr %7, align 16, !dbg !1446
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 88, !dbg !1447
  %278 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 96, !dbg !1448
  %279 = load i64, ptr addrspace(271) %278, align 8, !dbg !1449
  %280 = and i32 %276, 65535, !dbg !1449
  %281 = zext nneg i32 %280 to i64, !dbg !1449
  %282 = and i64 %279, -65536, !dbg !1449
  %283 = or disjoint i64 %282, %281, !dbg !1450
  store i64 %283, ptr addrspace(271) %278, align 8, !dbg !1451
  %284 = load i32, ptr %34, align 4, !dbg !1452
  %285 = shl i32 %284, 16, !dbg !1453
  %286 = zext i32 %285 to i64, !dbg !1453
  %287 = and i64 %283, -4294901761, !dbg !1453
  %288 = or disjoint i64 %287, %286, !dbg !1454
  store i64 %288, ptr addrspace(271) %278, align 8, !dbg !1455
  %289 = load i32, ptr %32, align 8, !dbg !1456
  %290 = and i32 %289, 16777215, !dbg !1457
  %291 = zext nneg i32 %290 to i64, !dbg !1457
  %292 = shl nuw nsw i64 %291, 32, !dbg !1457
  %293 = and i64 %288, 4294967295, !dbg !1457
  %294 = or disjoint i64 %292, %293, !dbg !1458
  %295 = or disjoint i64 %294, -72057594037927936, !dbg !1459
  store i64 %295, ptr addrspace(271) %278, align 8, !dbg !1460
  %296 = load i32, ptr %33, align 16, !dbg !1461
  %297 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 104, !dbg !1462
  %298 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 112, !dbg !1463
  %299 = load i64, ptr addrspace(271) %298, align 8, !dbg !1464
  %300 = and i32 %296, 65535, !dbg !1464
  %301 = zext nneg i32 %300 to i64, !dbg !1464
  %302 = and i64 %299, -65536, !dbg !1464
  %303 = or disjoint i64 %302, %301, !dbg !1465
  store i64 %303, ptr addrspace(271) %298, align 8, !dbg !1466
  %304 = load i32, ptr %34, align 4, !dbg !1467
  %305 = shl i32 %304, 16, !dbg !1468
  %306 = zext i32 %305 to i64, !dbg !1468
  %307 = and i64 %303, -4294901761, !dbg !1468
  %308 = or disjoint i64 %307, %306, !dbg !1469
  store i64 %308, ptr addrspace(271) %298, align 8, !dbg !1470
  %309 = load i32, ptr %32, align 8, !dbg !1471
  %310 = and i32 %309, 16777215, !dbg !1472
  %311 = zext nneg i32 %310 to i64, !dbg !1472
  %312 = shl nuw nsw i64 %311, 32, !dbg !1472
  %313 = and i64 %308, 4294967295, !dbg !1472
  %314 = or disjoint i64 %312, %313, !dbg !1473
  %315 = or disjoint i64 %314, -72057594037927936, !dbg !1474
  store i64 %315, ptr addrspace(271) %298, align 8, !dbg !1475
  store float 0.000000e+00, ptr addrspace(271) %138, align 8, !dbg !1476
  %316 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 60, !dbg !1477
  store float 0.000000e+00, ptr addrspace(271) %316, align 4, !dbg !1478
  store float 1.000000e+00, ptr addrspace(271) %142, align 8, !dbg !1479
  %317 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 76, !dbg !1480
  store float 0.000000e+00, ptr addrspace(271) %317, align 4, !dbg !1481
  store float 0.000000e+00, ptr addrspace(271) %277, align 8, !dbg !1482
  %318 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 92, !dbg !1483
  store float 1.000000e+00, ptr addrspace(271) %318, align 4, !dbg !1484
  store float 1.000000e+00, ptr addrspace(271) %297, align 8, !dbg !1485
  %319 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 108, !dbg !1486
  store float 1.000000e+00, ptr addrspace(271) %319, align 4, !dbg !1487
  %320 = getelementptr inbounds nuw i8, ptr %45, i64 24, !dbg !1488
  %321 = load i32, ptr %320, align 4, !dbg !1488
  %322 = sext i32 %321 to i64, !dbg !1489
  %323 = getelementptr inbounds %struct.EftTexEntry, ptr %0, i64 %322, !dbg !1489
  %324 = load i64, ptr %323, align 8, !dbg !1490
  %325 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 40, !dbg !1491
  store i64 %324, ptr addrspace(271) %325, align 8, !dbg !1492
  %326 = load i32, ptr %32, align 8, !dbg !1493
  %327 = ashr i32 %326, 8, !dbg !1494
    #dbg_value(ptr poison, !849, !DIExpression(), !1495)
    #dbg_value(i32 %327, !855, !DIExpression(), !1495)
    #dbg_value(i32 poison, !856, !DIExpression(), !1495)
  %328 = icmp slt i32 %327, 0, !dbg !1497
  br i1 %328, label %329, label %331, !dbg !1498

329:                                              ; preds = %241
  %330 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1499
    #dbg_value(ptr addrspace(271) %339, !857, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !1495)
  br label %338, !dbg !1500

331:                                              ; preds = %241
  %332 = icmp samesign ugt i32 %327, 4095, !dbg !1501
  %333 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1502
    #dbg_value(ptr addrspace(271) %339, !857, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !1495)
  br i1 %332, label %334, label %336, !dbg !1503

334:                                              ; preds = %331
  %335 = getelementptr inbounds nuw i8, ptr addrspace(271) %333, i32 65520, !dbg !1504
  br label %338, !dbg !1505

336:                                              ; preds = %331
  %337 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %333, i32 %327, !dbg !1506
  br label %338

338:                                              ; preds = %329, %334, %336
  %339 = phi ptr addrspace(271) [ %335, %334 ], [ %337, %336 ], [ %330, %329 ]
    #dbg_value(i32 1, !856, !DIExpression(), !1495)
    #dbg_value(ptr addrspace(271) %339, !857, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !1495)
  %340 = getelementptr inbounds nuw i8, ptr addrspace(271) %339, i32 12, !dbg !1507
  %341 = load ptr addrspace(271), ptr addrspace(271) %340, align 4, !dbg !1507
  %342 = getelementptr inbounds nuw i8, ptr addrspace(271) %341, i32 4, !dbg !1508
  store ptr addrspace(271) %117, ptr addrspace(271) %342, align 4, !dbg !1509
  store ptr addrspace(271) %117, ptr addrspace(271) %340, align 4, !dbg !1510
    #dbg_value(i32 128, !1314, !DIExpression(), !1511)
  %343 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !1514
    #dbg_value(ptr addrspace(271) %343, !1319, !DIExpression(), !1511)
  %344 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 128, !dbg !1515
  store ptr addrspace(271) %344, ptr @gOtCur, align 4, !dbg !1516
    #dbg_value(ptr addrspace(271) %343, !1187, !DIExpression(), !1213)
  %345 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 24, !dbg !1517
  store i64 268436062347616, ptr addrspace(271) %345, align 8, !dbg !1518
  %346 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 8, !dbg !1519
  store i32 268435456, ptr addrspace(271) %346, align 8, !dbg !1520
  store i32 536870919, ptr addrspace(271) %343, align 8, !dbg !1521
  %347 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 4, !dbg !1522
  store i32 0, ptr addrspace(271) %347, align 4, !dbg !1523
  %348 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 16, !dbg !1524
  store i64 -4323455642275643391, ptr addrspace(271) %348, align 8, !dbg !1525
  %349 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 12, !dbg !1526
  store i32 1342177287, ptr addrspace(271) %349, align 4, !dbg !1527
  %350 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 32, !dbg !1528
  store i64 84, ptr addrspace(271) %350, align 8, !dbg !1529
  %351 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 48, !dbg !1530
  store i8 %25, ptr addrspace(271) %351, align 8, !dbg !1531
  %352 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 49, !dbg !1532
  store i8 %25, ptr addrspace(271) %352, align 1, !dbg !1533
  %353 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 50, !dbg !1534
  store i8 %25, ptr addrspace(271) %353, align 2, !dbg !1535
  %354 = load i32, ptr %47, align 4, !dbg !1536
  %355 = shl i32 %354, 7, !dbg !1537
  %356 = load i32, ptr %130, align 4, !dbg !1538
  %357 = sdiv i32 %355, %356, !dbg !1539
  %358 = mul nsw i32 %357, %2, !dbg !1540
  %359 = sdiv i32 %358, 128, !dbg !1541
  %360 = trunc i32 %359 to i8, !dbg !1542
  %361 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 51, !dbg !1543
  store i8 %360, ptr addrspace(271) %361, align 1, !dbg !1544
  %362 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 52, !dbg !1545
  store float 1.000000e+00, ptr addrspace(271) %362, align 4, !dbg !1546
  %363 = load i32, ptr %26, align 16, !dbg !1547
  %364 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 56, !dbg !1548
  %365 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 64, !dbg !1549
  %366 = load i64, ptr addrspace(271) %365, align 8, !dbg !1550
  %367 = and i32 %363, 65535, !dbg !1550
  %368 = zext nneg i32 %367 to i64, !dbg !1550
  %369 = and i64 %366, -65536, !dbg !1550
  %370 = or disjoint i64 %369, %368, !dbg !1551
  store i64 %370, ptr addrspace(271) %365, align 8, !dbg !1552
  %371 = load i32, ptr %27, align 4, !dbg !1553
  %372 = shl i32 %371, 16, !dbg !1554
  %373 = zext i32 %372 to i64, !dbg !1554
  %374 = and i64 %370, -4294901761, !dbg !1554
  %375 = or disjoint i64 %374, %373, !dbg !1555
  store i64 %375, ptr addrspace(271) %365, align 8, !dbg !1556
  %376 = load i32, ptr %28, align 8, !dbg !1557
  %377 = and i32 %376, 16777215, !dbg !1558
  %378 = zext nneg i32 %377 to i64, !dbg !1558
  %379 = shl nuw nsw i64 %378, 32, !dbg !1558
  %380 = and i64 %375, 4294967295, !dbg !1558
  %381 = or disjoint i64 %379, %380, !dbg !1559
  %382 = or disjoint i64 %381, -72057594037927936, !dbg !1560
  store i64 %382, ptr addrspace(271) %365, align 8, !dbg !1561
  %383 = load i32, ptr %29, align 16, !dbg !1562
  %384 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 72, !dbg !1563
  %385 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 80, !dbg !1564
  %386 = load i64, ptr addrspace(271) %385, align 8, !dbg !1565
  %387 = and i32 %383, 65535, !dbg !1565
  %388 = zext nneg i32 %387 to i64, !dbg !1565
  %389 = and i64 %386, -65536, !dbg !1565
  %390 = or disjoint i64 %389, %388, !dbg !1566
  store i64 %390, ptr addrspace(271) %385, align 8, !dbg !1567
  %391 = load i32, ptr %27, align 4, !dbg !1568
  %392 = shl i32 %391, 16, !dbg !1569
  %393 = zext i32 %392 to i64, !dbg !1569
  %394 = and i64 %390, -4294901761, !dbg !1569
  %395 = or disjoint i64 %394, %393, !dbg !1570
  store i64 %395, ptr addrspace(271) %385, align 8, !dbg !1571
  %396 = load i32, ptr %28, align 8, !dbg !1572
  %397 = and i32 %396, 16777215, !dbg !1573
  %398 = zext nneg i32 %397 to i64, !dbg !1573
  %399 = shl nuw nsw i64 %398, 32, !dbg !1573
  %400 = and i64 %395, 4294967295, !dbg !1573
  %401 = or disjoint i64 %399, %400, !dbg !1574
  %402 = or disjoint i64 %401, -72057594037927936, !dbg !1575
  store i64 %402, ptr addrspace(271) %385, align 8, !dbg !1576
  %403 = load i32, ptr %26, align 16, !dbg !1577
  %404 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 88, !dbg !1578
  %405 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 96, !dbg !1579
  %406 = load i64, ptr addrspace(271) %405, align 8, !dbg !1580
  %407 = and i32 %403, 65535, !dbg !1580
  %408 = zext nneg i32 %407 to i64, !dbg !1580
  %409 = and i64 %406, -65536, !dbg !1580
  %410 = or disjoint i64 %409, %408, !dbg !1581
  store i64 %410, ptr addrspace(271) %405, align 8, !dbg !1582
  %411 = load i32, ptr %30, align 4, !dbg !1583
  %412 = shl i32 %411, 16, !dbg !1584
  %413 = zext i32 %412 to i64, !dbg !1584
  %414 = and i64 %410, -4294901761, !dbg !1584
  %415 = or disjoint i64 %414, %413, !dbg !1585
  store i64 %415, ptr addrspace(271) %405, align 8, !dbg !1586
  %416 = load i32, ptr %28, align 8, !dbg !1587
  %417 = and i32 %416, 16777215, !dbg !1588
  %418 = zext nneg i32 %417 to i64, !dbg !1588
  %419 = shl nuw nsw i64 %418, 32, !dbg !1588
  %420 = and i64 %415, 4294967295, !dbg !1588
  %421 = or disjoint i64 %419, %420, !dbg !1589
  %422 = or disjoint i64 %421, -72057594037927936, !dbg !1590
  store i64 %422, ptr addrspace(271) %405, align 8, !dbg !1591
  %423 = load i32, ptr %29, align 16, !dbg !1592
  %424 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 104, !dbg !1593
  %425 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 112, !dbg !1594
  %426 = load i64, ptr addrspace(271) %425, align 8, !dbg !1595
  %427 = and i32 %423, 65535, !dbg !1595
  %428 = zext nneg i32 %427 to i64, !dbg !1595
  %429 = and i64 %426, -65536, !dbg !1595
  %430 = or disjoint i64 %429, %428, !dbg !1596
  store i64 %430, ptr addrspace(271) %425, align 8, !dbg !1597
  %431 = load i32, ptr %30, align 4, !dbg !1598
  %432 = shl i32 %431, 16, !dbg !1599
  %433 = zext i32 %432 to i64, !dbg !1599
  %434 = and i64 %430, -4294901761, !dbg !1599
  %435 = or disjoint i64 %434, %433, !dbg !1600
  store i64 %435, ptr addrspace(271) %425, align 8, !dbg !1601
  %436 = load i32, ptr %28, align 8, !dbg !1602
  %437 = and i32 %436, 16777215, !dbg !1603
  %438 = zext nneg i32 %437 to i64, !dbg !1603
  %439 = shl nuw nsw i64 %438, 32, !dbg !1603
  %440 = and i64 %435, 4294967295, !dbg !1603
  %441 = or disjoint i64 %439, %440, !dbg !1604
  %442 = or disjoint i64 %441, -72057594037927936, !dbg !1605
  store i64 %442, ptr addrspace(271) %425, align 8, !dbg !1606
  store float 0.000000e+00, ptr addrspace(271) %364, align 8, !dbg !1607
  %443 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 60, !dbg !1608
  store float 0.000000e+00, ptr addrspace(271) %443, align 4, !dbg !1609
  store float 1.000000e+00, ptr addrspace(271) %384, align 8, !dbg !1610
  %444 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 76, !dbg !1611
  store float 0.000000e+00, ptr addrspace(271) %444, align 4, !dbg !1612
  store float 0.000000e+00, ptr addrspace(271) %404, align 8, !dbg !1613
  %445 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 92, !dbg !1614
  store float 1.000000e+00, ptr addrspace(271) %445, align 4, !dbg !1615
  store float 1.000000e+00, ptr addrspace(271) %424, align 8, !dbg !1616
  %446 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 108, !dbg !1617
  store float 1.000000e+00, ptr addrspace(271) %446, align 4, !dbg !1618
  %447 = getelementptr inbounds nuw i8, ptr %45, i64 28, !dbg !1619
  %448 = load i32, ptr %447, align 4, !dbg !1619
  %449 = sext i32 %448 to i64, !dbg !1620
  %450 = getelementptr inbounds %struct.EftTexEntry, ptr %0, i64 %449, !dbg !1620
  %451 = load i64, ptr %450, align 8, !dbg !1621
  %452 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 40, !dbg !1622
  store i64 %451, ptr addrspace(271) %452, align 8, !dbg !1623
  %453 = load i32, ptr %28, align 8, !dbg !1624
  %454 = ashr i32 %453, 8, !dbg !1625
    #dbg_value(ptr poison, !849, !DIExpression(), !1626)
    #dbg_value(i32 %454, !855, !DIExpression(), !1626)
    #dbg_value(i32 poison, !856, !DIExpression(), !1626)
  %455 = icmp slt i32 %454, 0, !dbg !1628
  br i1 %455, label %456, label %458, !dbg !1629

456:                                              ; preds = %338
  %457 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1630
    #dbg_value(ptr addrspace(271) poison, !857, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !1626)
  br label %465, !dbg !1631

458:                                              ; preds = %338
  %459 = icmp samesign ugt i32 %454, 4095, !dbg !1632
  %460 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1633
    #dbg_value(ptr addrspace(271) poison, !857, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !1626)
  br i1 %459, label %461, label %463, !dbg !1634

461:                                              ; preds = %458
  %462 = getelementptr inbounds nuw i8, ptr addrspace(271) %460, i32 65520, !dbg !1635
  br label %465, !dbg !1636

463:                                              ; preds = %458
  %464 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %460, i32 %454, !dbg !1637
  br label %465

465:                                              ; preds = %463, %461, %456, %239, %237, %232
  %466 = phi ptr addrspace(271) [ %233, %232 ], [ %238, %237 ], [ %240, %239 ], [ %462, %461 ], [ %464, %463 ], [ %457, %456 ]
  %467 = phi ptr addrspace(271) [ %117, %232 ], [ %117, %237 ], [ %117, %239 ], [ %343, %461 ], [ %343, %463 ], [ %343, %456 ]
  %468 = getelementptr inbounds nuw i8, ptr addrspace(271) %466, i32 12, !dbg !1638
  %469 = load ptr addrspace(271), ptr addrspace(271) %468, align 4, !dbg !1638
  %470 = getelementptr inbounds nuw i8, ptr addrspace(271) %469, i32 4, !dbg !1639
  store ptr addrspace(271) %467, ptr addrspace(271) %470, align 4, !dbg !1640
  store ptr addrspace(271) %467, ptr addrspace(271) %468, align 4, !dbg !1641
  br label %471, !dbg !1642

471:                                              ; preds = %465, %54, %63, %59, %67, %71, %75, %79, %83, %87, %91, %95, %99, %44, %50
  %472 = add nsw i32 %46, -1, !dbg !1642
    #dbg_value(i32 %472, !1184, !DIExpression(), !1213)
  %473 = getelementptr inbounds nuw i8, ptr %45, i64 48, !dbg !1643
    #dbg_value(ptr %473, !1176, !DIExpression(), !1213)
  %474 = icmp eq i32 %46, 0, !dbg !1644
  br i1 %474, label %475, label %44, !dbg !1645, !llvm.loop !1646

475:                                              ; preds = %471
  call void @Vu0Cur_Pop() #14, !dbg !1649
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #13, !dbg !1650
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !1650
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !1650
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !1650
  ret void, !dbg !1651
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_ChargeBoltsBind(ptr noundef %0) local_unnamed_addr #2 !dbg !1652 {
    #dbg_value(ptr %0, !1656, !DIExpression(), !1657)
  %2 = tail call ptr @memset(ptr noundef nonnull @sChargeBolts, i32 noundef 0, i32 noundef 36592) #14, !dbg !1658
  store i32 -1800658434, ptr @sChargeBoltRng, align 4, !dbg !1659
  store i1 false, ptr @sChargeBoltsLive, align 4, !dbg !1660
  store i32 0, ptr @sChargeBoltTrace, align 4, !dbg !1661
  %3 = icmp ne ptr %0, null, !dbg !1662
  %4 = zext i1 %3 to i32, !dbg !1663
  store i32 %4, ptr @sChargeBoltsBound, align 4, !dbg !1664
  br i1 %3, label %5, label %6, !dbg !1665

5:                                                ; preds = %1
  tail call void @EftTexSet_Load32(ptr noundef nonnull @sChargeBolts, ptr noundef nonnull %0) #14, !dbg !1667
  br label %6, !dbg !1667

6:                                                ; preds = %5, %1
  ret void, !dbg !1668
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_ChargeBoltsUpdate(i32 noundef %0, i32 noundef %1) local_unnamed_addr #2 !dbg !1669 {
    #dbg_value(i32 %0, !1673, !DIExpression(), !1679)
    #dbg_value(i32 %1, !1674, !DIExpression(), !1679)
  %3 = load i32, ptr @sChargeBoltsBound, align 4, !dbg !1680
  %4 = icmp ne i32 %3, 0, !dbg !1682
  %5 = icmp ne i32 %0, 0
  %6 = and i1 %5, %4, !dbg !1683
  br i1 %6, label %11, label %7, !dbg !1683

7:                                                ; preds = %2
  %8 = load i1, ptr @sChargeBoltsLive, align 4, !dbg !1684
  br i1 %8, label %9, label %57, !dbg !1687

9:                                                ; preds = %7
  %10 = tail call ptr @memset(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sChargeBolts, i64 528), i32 noundef 0, i32 noundef 192) #14, !dbg !1688
  store i1 false, ptr @sChargeBoltsLive, align 4, !dbg !1690
  br label %57, !dbg !1691

11:                                               ; preds = %2
  tail call void @EftTexSet_Keep32(ptr noundef nonnull @sChargeBolts, i32 noundef 1, i32 noundef 0) #14, !dbg !1692
  %12 = icmp eq i32 %1, 0, !dbg !1693
  br i1 %12, label %13, label %57, !dbg !1695

13:                                               ; preds = %11
  store i1 true, ptr @sChargeBoltsLive, align 4, !dbg !1696
    #dbg_value(i64 0, !1675, !DIExpression(), !1679)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @sChargeBolts, i64 528) to ptr addrspace(271)), !1676, !DIExpression(), !1697)
  %14 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @sChargeBolts, i64 528) to ptr addrspace(271)), i32 32), align 4, !dbg !1698
  %15 = icmp eq i32 %14, 0, !dbg !1700
  br i1 %15, label %18, label %16, !dbg !1701

16:                                               ; preds = %13
  %17 = add nsw i32 %14, -1, !dbg !1702
  store i32 %17, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @sChargeBolts, i64 528) to ptr addrspace(271)), i32 32), align 4, !dbg !1703
  br label %24, !dbg !1704

18:                                               ; preds = %13
  %19 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @sChargeBolts, i64 528) to ptr addrspace(271)), i32 16), align 4, !dbg !1705
  %20 = icmp eq i32 %19, 0, !dbg !1707
  br i1 %20, label %23, label %21, !dbg !1708

21:                                               ; preds = %18
  %22 = add nsw i32 %19, -1, !dbg !1709
  store i32 %22, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @sChargeBolts, i64 528) to ptr addrspace(271)), i32 16), align 4, !dbg !1710
  br label %24, !dbg !1711

23:                                               ; preds = %18
  tail call fastcc void @storm_spawn_bolt(ptr noundef nonnull @sChargeBolts, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sChargeBolts, i64 528), ptr noundef nonnull @sChargeBoltRng) #15, !dbg !1712
  br label %24

24:                                               ; preds = %21, %23, %16
    #dbg_value(i64 1, !1675, !DIExpression(), !1679)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @sChargeBolts, i64 576) to ptr addrspace(271)), !1676, !DIExpression(), !1697)
  %25 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @sChargeBolts, i64 576) to ptr addrspace(271)), i32 32), align 4, !dbg !1698
  %26 = icmp eq i32 %25, 0, !dbg !1713
  br i1 %26, label %29, label %27, !dbg !1714

27:                                               ; preds = %24
  %28 = add nsw i32 %25, -1, !dbg !1715
  store i32 %28, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @sChargeBolts, i64 576) to ptr addrspace(271)), i32 32), align 4, !dbg !1716
  br label %35, !dbg !1704

29:                                               ; preds = %24
  %30 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @sChargeBolts, i64 576) to ptr addrspace(271)), i32 16), align 4, !dbg !1705
  %31 = icmp eq i32 %30, 0, !dbg !1717
  br i1 %31, label %34, label %32, !dbg !1718

32:                                               ; preds = %29
  %33 = add nsw i32 %30, -1, !dbg !1719
  store i32 %33, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @sChargeBolts, i64 576) to ptr addrspace(271)), i32 16), align 4, !dbg !1720
  br label %35, !dbg !1711

34:                                               ; preds = %29
  tail call fastcc void @storm_spawn_bolt(ptr noundef nonnull @sChargeBolts, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sChargeBolts, i64 576), ptr noundef nonnull @sChargeBoltRng) #15, !dbg !1712
  br label %35

35:                                               ; preds = %34, %32, %27
    #dbg_value(i64 2, !1675, !DIExpression(), !1679)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @sChargeBolts, i64 624) to ptr addrspace(271)), !1676, !DIExpression(), !1697)
  %36 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @sChargeBolts, i64 624) to ptr addrspace(271)), i32 32), align 4, !dbg !1698
  %37 = icmp eq i32 %36, 0, !dbg !1721
  br i1 %37, label %40, label %38, !dbg !1722

38:                                               ; preds = %35
  %39 = add nsw i32 %36, -1, !dbg !1723
  store i32 %39, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @sChargeBolts, i64 624) to ptr addrspace(271)), i32 32), align 4, !dbg !1724
  br label %46, !dbg !1704

40:                                               ; preds = %35
  %41 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @sChargeBolts, i64 624) to ptr addrspace(271)), i32 16), align 4, !dbg !1705
  %42 = icmp eq i32 %41, 0, !dbg !1725
  br i1 %42, label %45, label %43, !dbg !1726

43:                                               ; preds = %40
  %44 = add nsw i32 %41, -1, !dbg !1727
  store i32 %44, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @sChargeBolts, i64 624) to ptr addrspace(271)), i32 16), align 4, !dbg !1728
  br label %46, !dbg !1711

45:                                               ; preds = %40
  tail call fastcc void @storm_spawn_bolt(ptr noundef nonnull @sChargeBolts, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sChargeBolts, i64 624), ptr noundef nonnull @sChargeBoltRng) #15, !dbg !1712
  br label %46

46:                                               ; preds = %45, %43, %38
    #dbg_value(i64 3, !1675, !DIExpression(), !1679)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @sChargeBolts, i64 672) to ptr addrspace(271)), !1676, !DIExpression(), !1697)
  %47 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @sChargeBolts, i64 672) to ptr addrspace(271)), i32 32), align 4, !dbg !1698
  %48 = icmp eq i32 %47, 0, !dbg !1729
  br i1 %48, label %51, label %49, !dbg !1730

49:                                               ; preds = %46
  %50 = add nsw i32 %47, -1, !dbg !1731
  store i32 %50, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @sChargeBolts, i64 672) to ptr addrspace(271)), i32 32), align 4, !dbg !1732
  br label %57, !dbg !1704

51:                                               ; preds = %46
  %52 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @sChargeBolts, i64 672) to ptr addrspace(271)), i32 16), align 4, !dbg !1705
  %53 = icmp eq i32 %52, 0, !dbg !1733
  br i1 %53, label %56, label %54, !dbg !1734

54:                                               ; preds = %51
  %55 = add nsw i32 %52, -1, !dbg !1735
  store i32 %55, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @sChargeBolts, i64 672) to ptr addrspace(271)), i32 16), align 4, !dbg !1736
  br label %57, !dbg !1711

56:                                               ; preds = %51
  tail call fastcc void @storm_spawn_bolt(ptr noundef nonnull @sChargeBolts, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sChargeBolts, i64 672), ptr noundef nonnull @sChargeBoltRng) #15, !dbg !1712
  br label %57

57:                                               ; preds = %49, %54, %56, %11, %7, %9
  ret void, !dbg !1737
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @storm_spawn_bolt(ptr noundef %0, ptr noundef initializes((0, 8)) %1, ptr noundef captures(address_is_null) %2) unnamed_addr #2 !dbg !1738 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1752
    #dbg_assign(i1 poison, !1746, !DIExpression(), !1752, ptr %4, !DIExpression(), !1753)
    #dbg_value(ptr %0, !1743, !DIExpression(), !1753)
    #dbg_value(ptr %1, !1744, !DIExpression(), !1753)
    #dbg_value(ptr %2, !1745, !DIExpression(), !1753)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !1754
    #dbg_value(ptr %2, !1755, !DIExpression(), !1760)
  %5 = icmp eq ptr %2, null, !dbg !1762
  br i1 %5, label %6, label %14, !dbg !1764

6:                                                ; preds = %3
  %7 = tail call i32 @Port_Rand() #14, !dbg !1765
    #dbg_value(float poison, !1747, !DIExpression(), !1753)
    #dbg_value(ptr %2, !1755, !DIExpression(), !1766)
  %8 = tail call i32 @Port_Rand() #14, !dbg !1768
  %9 = and i32 %8, 511, !dbg !1769
  %10 = add nsw i32 %9, -255, !dbg !1770
  %11 = sitofp i32 %10 to float, !dbg !1771
  store float %11, ptr %1, align 4, !dbg !1772
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1773
  store float 0.000000e+00, ptr %12, align 4, !dbg !1774
    #dbg_value(ptr %2, !1755, !DIExpression(), !1775)
  %13 = tail call i32 @Port_Rand() #14, !dbg !1777
  br label %39, !dbg !1778

14:                                               ; preds = %3
  %15 = load i32, ptr %2, align 4, !dbg !1779
  %16 = shl i32 %15, 13, !dbg !1780
  %17 = xor i32 %16, %15, !dbg !1781
  %18 = lshr i32 %17, 17, !dbg !1782
  %19 = xor i32 %18, %17, !dbg !1783
  %20 = shl i32 %19, 5, !dbg !1784
  %21 = xor i32 %20, %19, !dbg !1785
    #dbg_value(float poison, !1747, !DIExpression(), !1753)
    #dbg_value(ptr %2, !1755, !DIExpression(), !1766)
  %22 = shl i32 %21, 13, !dbg !1786
  %23 = xor i32 %22, %21, !dbg !1787
  %24 = lshr i32 %23, 17, !dbg !1788
  %25 = xor i32 %24, %23, !dbg !1789
  %26 = shl i32 %25, 5, !dbg !1790
  %27 = xor i32 %26, %25, !dbg !1791
  store i32 %27, ptr %2, align 4, !dbg !1792
  %28 = and i32 %27, 511, !dbg !1769
  %29 = add nsw i32 %28, -255, !dbg !1793
  %30 = sitofp i32 %29 to float, !dbg !1794
  store float %30, ptr %1, align 4, !dbg !1795
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1773
  store float 0.000000e+00, ptr %31, align 4, !dbg !1796
    #dbg_value(ptr %2, !1755, !DIExpression(), !1775)
  %32 = load i32, ptr %2, align 4, !dbg !1797
  %33 = shl i32 %32, 13, !dbg !1798
  %34 = xor i32 %33, %32, !dbg !1799
  %35 = lshr i32 %34, 17, !dbg !1800
  %36 = xor i32 %35, %34, !dbg !1801
  %37 = shl i32 %36, 5, !dbg !1802
  %38 = xor i32 %37, %36, !dbg !1803
  store i32 %38, ptr %2, align 4, !dbg !1804
  br label %39, !dbg !1805

39:                                               ; preds = %6, %14
  %40 = phi ptr [ %31, %14 ], [ %12, %6 ]
  %41 = phi i32 [ %21, %14 ], [ %7, %6 ]
  %42 = phi i32 [ %38, %14 ], [ %13, %6 ], !dbg !1775
  %43 = and i32 %41, 1023, !dbg !1806
  %44 = add nuw nsw i32 %43, 4489, !dbg !1807
  %45 = uitofp nneg i32 %44 to float, !dbg !1807
  %46 = and i32 %42, 255, !dbg !1808
  %47 = add nsw i32 %46, -31, !dbg !1809
  %48 = sitofp i32 %47 to float, !dbg !1810
  %49 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1811
  store float %48, ptr %49, align 4, !dbg !1812
  %50 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !1813
  store float 1.000000e+00, ptr %50, align 4, !dbg !1814
  %51 = load float, ptr %1, align 4, !dbg !1815
  %52 = fcmp oeq float %51, 0.000000e+00, !dbg !1817
  %53 = icmp eq i32 %47, 0
  %54 = select i1 %52, i1 %53, i1 false, !dbg !1818
  br i1 %54, label %55, label %56, !dbg !1818

55:                                               ; preds = %39
  store float 1.000000e+00, ptr %1, align 4, !dbg !1819
  br label %56, !dbg !1821

56:                                               ; preds = %55, %39
  tail call void @Vec3_Normalize(ptr noundef nonnull %1, ptr noundef nonnull %1) #14, !dbg !1822
  tail call void @Vec4_Scale(ptr noundef nonnull %1, ptr noundef nonnull %1, float noundef %45) #14, !dbg !1823
    #dbg_value(ptr %2, !1755, !DIExpression(), !1824)
  br i1 %5, label %57, label %77, !dbg !1826

57:                                               ; preds = %56
  %58 = tail call i32 @Port_Rand() #14, !dbg !1827
  %59 = lshr i32 %58, 1, !dbg !1828
  %60 = and i32 %59, 15, !dbg !1828
  %61 = or disjoint i32 %60, 16, !dbg !1828
  %62 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1829
  store i32 %61, ptr %62, align 4, !dbg !1830
  %63 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !1831
  store i32 %61, ptr %63, align 4, !dbg !1832
    #dbg_value(ptr %2, !1755, !DIExpression(), !1833)
  %64 = tail call i32 @Port_Rand() #14, !dbg !1835
  %65 = urem i32 %64, 3, !dbg !1836
  %66 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !1837
  store i32 %65, ptr %66, align 4, !dbg !1838
    #dbg_value(ptr %2, !1755, !DIExpression(), !1839)
  %67 = tail call i32 @Port_Rand() #14, !dbg !1841
    #dbg_value(i32 %67, !1750, !DIExpression(), !1753)
    #dbg_value(ptr %2, !1755, !DIExpression(), !1842)
  %68 = tail call i32 @Port_Rand() #14, !dbg !1844
  %69 = and i32 %68, 1, !dbg !1845
    #dbg_value(i32 %69, !1751, !DIExpression(), !1753)
  store float -7.000000e+02, ptr %40, align 4, !dbg !1846
  %70 = and i32 %67, 1, !dbg !1847
  %71 = add nuw nsw i32 %70, 3, !dbg !1848
  %72 = add nuw nsw i32 %71, %69, !dbg !1849
  %73 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !1850
  store i32 %72, ptr %73, align 4, !dbg !1851
    #dbg_value(ptr %2, !1755, !DIExpression(), !1852)
  %74 = tail call i32 @Port_Rand() #14, !dbg !1854
  %75 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !1855
  store i32 1, ptr %75, align 4, !dbg !1856
  %76 = icmp samesign ult i32 %43, 511, !dbg !1857
  br i1 %76, label %141, label %127, !dbg !1859

77:                                               ; preds = %56
  %78 = load i32, ptr %2, align 4, !dbg !1860
  %79 = shl i32 %78, 13, !dbg !1861
  %80 = xor i32 %79, %78, !dbg !1862
  %81 = lshr i32 %80, 17, !dbg !1863
  %82 = xor i32 %81, %80, !dbg !1864
  %83 = shl i32 %82, 5, !dbg !1865
  %84 = xor i32 %83, %82, !dbg !1866
  store i32 %84, ptr %2, align 4, !dbg !1867
  %85 = lshr i32 %82, 1, !dbg !1868
  %86 = and i32 %85, 15, !dbg !1868
  %87 = or disjoint i32 %86, 16, !dbg !1868
  %88 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1829
  store i32 %87, ptr %88, align 4, !dbg !1869
  %89 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !1831
  store i32 %87, ptr %89, align 4, !dbg !1870
    #dbg_value(ptr %2, !1755, !DIExpression(), !1833)
  %90 = load i32, ptr %2, align 4, !dbg !1871
  %91 = shl i32 %90, 13, !dbg !1872
  %92 = xor i32 %91, %90, !dbg !1873
  %93 = lshr i32 %92, 17, !dbg !1874
  %94 = xor i32 %93, %92, !dbg !1875
  %95 = shl i32 %94, 5, !dbg !1876
  %96 = xor i32 %95, %94, !dbg !1877
  store i32 %96, ptr %2, align 4, !dbg !1878
  %97 = and i32 %96, 2147483647, !dbg !1879
  %98 = urem i32 %97, 3, !dbg !1880
  %99 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !1837
  store i32 %98, ptr %99, align 4, !dbg !1881
    #dbg_value(ptr %2, !1755, !DIExpression(), !1839)
  %100 = load i32, ptr %2, align 4, !dbg !1882
  %101 = shl i32 %100, 13, !dbg !1883
  %102 = xor i32 %101, %100, !dbg !1884
  %103 = lshr i32 %102, 17, !dbg !1885
  %104 = xor i32 %103, %102, !dbg !1886
  %105 = shl i32 %104, 5, !dbg !1887
  %106 = xor i32 %105, %104, !dbg !1888
    #dbg_value(!DIArgList(i32 %105, i32 %104), !1750, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_xor, DW_OP_constu, 2147483647, DW_OP_and, DW_OP_stack_value), !1753)
    #dbg_value(ptr %2, !1755, !DIExpression(), !1842)
  %107 = shl i32 %106, 13, !dbg !1889
  %108 = xor i32 %107, %106, !dbg !1890
  %109 = lshr i32 %108, 17, !dbg !1891
  %110 = xor i32 %109, %108, !dbg !1892
  %111 = shl i32 %110, 5, !dbg !1893
  %112 = xor i32 %111, %110, !dbg !1894
  store i32 %112, ptr %2, align 4, !dbg !1895
  %113 = and i32 %110, 1, !dbg !1896
    #dbg_value(i32 %113, !1751, !DIExpression(), !1753)
  store float -7.000000e+02, ptr %40, align 4, !dbg !1897
  %114 = and i32 %104, 1, !dbg !1847
  %115 = add nuw nsw i32 %114, 3, !dbg !1848
  %116 = add nuw nsw i32 %115, %113, !dbg !1898
  %117 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !1850
  store i32 %116, ptr %117, align 4, !dbg !1899
    #dbg_value(ptr %2, !1755, !DIExpression(), !1852)
  %118 = load i32, ptr %2, align 4, !dbg !1900
  %119 = shl i32 %118, 13, !dbg !1901
  %120 = xor i32 %119, %118, !dbg !1902
  %121 = lshr i32 %120, 17, !dbg !1903
  %122 = xor i32 %121, %120, !dbg !1904
  %123 = shl i32 %122, 5, !dbg !1905
  %124 = xor i32 %123, %122, !dbg !1906
  store i32 %124, ptr %2, align 4, !dbg !1907
  %125 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !1855
  store i32 1, ptr %125, align 4, !dbg !1908
  %126 = icmp samesign ult i32 %43, 511, !dbg !1909
  br i1 %126, label %141, label %129, !dbg !1910

127:                                              ; preds = %57
    #dbg_value(ptr %2, !1755, !DIExpression(), !1911)
  %128 = tail call i32 @Port_Rand() #14, !dbg !1914
  br label %137, !dbg !1915

129:                                              ; preds = %77
  %130 = load i32, ptr %2, align 4, !dbg !1916
  %131 = shl i32 %130, 13, !dbg !1917
  %132 = xor i32 %131, %130, !dbg !1918
  %133 = lshr i32 %132, 17, !dbg !1919
  %134 = xor i32 %133, %132, !dbg !1920
  %135 = shl i32 %134, 5, !dbg !1921
  %136 = xor i32 %135, %134, !dbg !1922
  store i32 %136, ptr %2, align 4, !dbg !1923
  br label %137, !dbg !1924

137:                                              ; preds = %127, %129
  %138 = phi ptr [ %88, %129 ], [ %62, %127 ]
  %139 = phi i32 [ %136, %129 ], [ %128, %127 ], !dbg !1911
  %140 = and i32 %139, 1, !dbg !1925
    #dbg_value(i32 %140, !1751, !DIExpression(), !1753)
  br label %141

141:                                              ; preds = %57, %77, %137
  %142 = phi i32 [ %140, %137 ], [ 1, %77 ], [ 1, %57 ]
  %143 = phi ptr [ %138, %137 ], [ %88, %77 ], [ %62, %57 ]
  %144 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !1926
  store i32 %142, ptr %144, align 4, !dbg !1926
  %145 = getelementptr inbounds nuw i8, ptr %0, i64 528, !dbg !1927
  %146 = addrspacecast ptr %145 to ptr addrspace(271), !dbg !1928
    #dbg_value(ptr addrspace(271) %146, !1748, !DIExpression(), !1753)
    #dbg_value(i32 0, !1749, !DIExpression(), !1753)
  %147 = addrspacecast ptr %1 to ptr addrspace(271)
    #dbg_value(i32 1, !1749, !DIExpression(), !1753)
  %148 = icmp eq ptr addrspace(271) %146, %147, !dbg !1929
  br i1 %148, label %157, label %149, !dbg !1933

149:                                              ; preds = %141
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 16, !dbg !1934
  %151 = load i32, ptr addrspace(271) %150, align 4, !dbg !1934
  %152 = icmp eq i32 %151, 0, !dbg !1936
  br i1 %152, label %157, label %153, !dbg !1937

153:                                              ; preds = %149
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef nonnull %145, ptr noundef nonnull %1) #14, !dbg !1938
  %154 = call float @Vec3_Dot(ptr noundef nonnull %4, ptr noundef nonnull %4) #14, !dbg !1939
  %155 = fcmp olt float %154, 4.900000e+05, !dbg !1941
  br i1 %155, label %156, label %157, !dbg !1942

156:                                              ; preds = %186, %175, %164, %153
  store i32 0, ptr %143, align 4, !dbg !1943
  br label %190, !dbg !1945

157:                                              ; preds = %153, %149, %141
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 48, !dbg !1946
    #dbg_value(ptr addrspace(271) %158, !1748, !DIExpression(), !1753)
    #dbg_value(i32 2, !1749, !DIExpression(), !1753)
  %159 = icmp eq ptr addrspace(271) %158, %147, !dbg !1947
  br i1 %159, label %168, label %160, !dbg !1948

160:                                              ; preds = %157
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 64, !dbg !1934
  %162 = load i32, ptr addrspace(271) %161, align 4, !dbg !1934
  %163 = icmp eq i32 %162, 0, !dbg !1949
  br i1 %163, label %168, label %164, !dbg !1950

164:                                              ; preds = %160
  %165 = addrspacecast ptr addrspace(271) %158 to ptr, !dbg !1951
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef %165, ptr noundef nonnull %1) #14, !dbg !1938
  %166 = call float @Vec3_Dot(ptr noundef nonnull %4, ptr noundef nonnull %4) #14, !dbg !1939
  %167 = fcmp olt float %166, 4.900000e+05, !dbg !1952
  br i1 %167, label %156, label %168, !dbg !1953

168:                                              ; preds = %164, %160, %157
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 96, !dbg !1954
    #dbg_value(ptr addrspace(271) %169, !1748, !DIExpression(), !1753)
    #dbg_value(i32 3, !1749, !DIExpression(), !1753)
  %170 = icmp eq ptr addrspace(271) %169, %147, !dbg !1955
  br i1 %170, label %179, label %171, !dbg !1956

171:                                              ; preds = %168
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 112, !dbg !1934
  %173 = load i32, ptr addrspace(271) %172, align 4, !dbg !1934
  %174 = icmp eq i32 %173, 0, !dbg !1957
  br i1 %174, label %179, label %175, !dbg !1958

175:                                              ; preds = %171
  %176 = addrspacecast ptr addrspace(271) %169 to ptr, !dbg !1951
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef %176, ptr noundef nonnull %1) #14, !dbg !1938
  %177 = call float @Vec3_Dot(ptr noundef nonnull %4, ptr noundef nonnull %4) #14, !dbg !1939
  %178 = fcmp olt float %177, 4.900000e+05, !dbg !1959
  br i1 %178, label %156, label %179, !dbg !1960

179:                                              ; preds = %175, %171, %168
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 144, !dbg !1961
    #dbg_value(ptr addrspace(271) %180, !1748, !DIExpression(), !1753)
    #dbg_value(i32 4, !1749, !DIExpression(), !1753)
  %181 = icmp eq ptr addrspace(271) %180, %147, !dbg !1962
  br i1 %181, label %190, label %182, !dbg !1963

182:                                              ; preds = %179
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 160, !dbg !1934
  %184 = load i32, ptr addrspace(271) %183, align 4, !dbg !1934
  %185 = icmp eq i32 %184, 0, !dbg !1964
  br i1 %185, label %190, label %186, !dbg !1965

186:                                              ; preds = %182
  %187 = addrspacecast ptr addrspace(271) %180 to ptr, !dbg !1951
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef %187, ptr noundef nonnull %1) #14, !dbg !1938
  %188 = call float @Vec3_Dot(ptr noundef nonnull %4, ptr noundef nonnull %4) #14, !dbg !1939
  %189 = fcmp olt float %188, 4.900000e+05, !dbg !1966
  br i1 %189, label %156, label %190, !dbg !1967

190:                                              ; preds = %179, %182, %186, %156
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !1968
  ret void, !dbg !1969
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_ChargeBoltsDraw(i32 noundef %0) local_unnamed_addr #2 !dbg !1970 {
    #dbg_value(i32 %0, !1974, !DIExpression(), !1976)
    #dbg_value(i32 %0, !1975, !DIExpression(DW_OP_constu, 7, DW_OP_shl, DW_OP_constu, 225, DW_OP_div, DW_OP_stack_value), !1976)
  %2 = icmp ne i32 %0, 0, !dbg !1977
  %3 = load i1, ptr @sChargeBoltsLive, align 4
  %4 = select i1 %2, i1 %3, i1 false, !dbg !1979
  %5 = load ptr addrspace(271), ptr @gBtlCamView, align 4
  %6 = icmp ne ptr addrspace(271) %5, null
  %7 = select i1 %4, i1 %6, i1 false, !dbg !1979
  br i1 %7, label %8, label %12, !dbg !1979

8:                                                ; preds = %1
  %9 = shl nsw i32 %0, 7, !dbg !1980
    #dbg_value(i32 %9, !1975, !DIExpression(DW_OP_constu, 225, DW_OP_div, DW_OP_stack_value), !1976)
  %10 = sdiv i32 %9, 225, !dbg !1981
    #dbg_value(i32 %10, !1975, !DIExpression(), !1976)
  %11 = tail call i32 @llvm.smin.i32(i32 %10, i32 128), !dbg !1982
    #dbg_value(i32 %11, !1975, !DIExpression(), !1976)
  tail call fastcc void @storm_draw_bolts(ptr noundef nonnull @sChargeBolts, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sChargeBolts, i64 528), i32 noundef %11) #15, !dbg !1984
  br label %12, !dbg !1985

12:                                               ; preds = %1, %8
  ret void, !dbg !1986
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @IslandBoltsStart() local_unnamed_addr #2 !dbg !1987 {
  %1 = alloca [1024 x i8], align 16, !DIAssignID !2017
    #dbg_assign(i1 poison, !2004, !DIExpression(), !2017, ptr %1, !DIExpression(), !2018)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #13, !dbg !2019
    #dbg_value(i32 -2128831035, !2008, !DIExpression(), !2018)
  %2 = tail call i32 @Battle_GetStage() #14, !dbg !2020
    #dbg_value(i32 %2, !2009, !DIExpression(), !2018)
  store i1 false, ptr @islandBoltsBound, align 4, !dbg !2021
  %3 = icmp slt i32 %2, 0, !dbg !2022
  br i1 %3, label %52, label %4, !dbg !2024

4:                                                ; preds = %0
  %5 = tail call i32 @PortStages_GrandTournamentIsland() #14, !dbg !2025
  %6 = icmp eq i32 %2, %5, !dbg !2026
  br i1 %6, label %7, label %52, !dbg !2027

7:                                                ; preds = %4
  %8 = tail call ptr @Port_FileRoot() #14, !dbg !2028
    #dbg_value(ptr %8, !2010, !DIExpression(), !2029)
    #dbg_value(ptr @.str, !2012, !DIExpression(), !2029)
    #dbg_value(i64 1024, !2013, !DIExpression(), !2029)
    #dbg_value(ptr %1, !2014, !DIExpression(), !2029)
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef %1, i64 poison, ptr poison, ptr noundef %8) #15, !dbg !2030
  %9 = call ptr @fopen(ptr noundef nonnull %1, ptr noundef nonnull @.str.1) #14, !dbg !2031
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !2032
    #dbg_value(ptr addrspace(271) %10, !1989, !DIExpression(), !2018)
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !2033
  br i1 %11, label %52, label %12, !dbg !2035

12:                                               ; preds = %7
  %13 = call i32 @fseek(ptr noundef %9, i32 noundef 3139968, i32 noundef 0) #14, !dbg !2036
  %14 = icmp eq i32 %13, 0, !dbg !2037
  br i1 %14, label %15, label %19, !dbg !2038

15:                                               ; preds = %12
  %16 = call i64 @fread(ptr noundef nonnull @islandBoltSheet, i64 noundef 1, i64 noundef 100672, ptr noundef %9) #14, !dbg !2039
  %17 = icmp eq i64 %16, 100672, !dbg !2040
    #dbg_value(i1 %17, !2015, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2018)
  %18 = call i32 @fclose(ptr noundef %9) #14, !dbg !2041
  br i1 %17, label %21, label %52, !dbg !2042

19:                                               ; preds = %12
    #dbg_value(i1 %17, !2015, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2018)
  %20 = call i32 @fclose(ptr noundef %9) #14, !dbg !2041
  br label %52, !dbg !2042

21:                                               ; preds = %15, %21
  %22 = phi i64 [ %47, %21 ], [ 0, %15 ]
  %23 = phi i32 [ %46, %21 ], [ -2128831035, %15 ]
    #dbg_value(i64 %22, !2016, !DIExpression(), !2018)
    #dbg_value(i32 %23, !2008, !DIExpression(), !2018)
  %24 = getelementptr inbounds nuw i8, ptr @islandBoltSheet, i64 %22, !dbg !2044
  %25 = load i8, ptr %24, align 4, !dbg !2044
  %26 = zext i8 %25 to i32, !dbg !2044
  %27 = xor i32 %23, %26, !dbg !2046
  %28 = mul i32 %27, 16777619, !dbg !2047
    #dbg_value(i32 %28, !2008, !DIExpression(), !2018)
    #dbg_value(i64 %22, !2016, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !2018)
  %29 = getelementptr inbounds nuw i8, ptr @islandBoltSheet, i64 %22, !dbg !2044
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 1, !dbg !2044
  %31 = load i8, ptr %30, align 1, !dbg !2044
  %32 = zext i8 %31 to i32, !dbg !2044
  %33 = xor i32 %28, %32, !dbg !2046
  %34 = mul i32 %33, 16777619, !dbg !2048
    #dbg_value(i32 %34, !2008, !DIExpression(), !2018)
    #dbg_value(i64 %22, !2016, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !2018)
  %35 = getelementptr inbounds nuw i8, ptr @islandBoltSheet, i64 %22, !dbg !2044
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 2, !dbg !2044
  %37 = load i8, ptr %36, align 2, !dbg !2044
  %38 = zext i8 %37 to i32, !dbg !2044
  %39 = xor i32 %34, %38, !dbg !2046
  %40 = mul i32 %39, 16777619, !dbg !2049
    #dbg_value(i32 %40, !2008, !DIExpression(), !2018)
    #dbg_value(i64 %22, !2016, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !2018)
  %41 = getelementptr inbounds nuw i8, ptr @islandBoltSheet, i64 %22, !dbg !2044
  %42 = getelementptr inbounds nuw i8, ptr %41, i64 3, !dbg !2044
  %43 = load i8, ptr %42, align 1, !dbg !2044
  %44 = zext i8 %43 to i32, !dbg !2044
  %45 = xor i32 %40, %44, !dbg !2046
  %46 = mul i32 %45, 16777619, !dbg !2050
    #dbg_value(i32 %46, !2008, !DIExpression(), !2018)
  %47 = add nuw nsw i64 %22, 4, !dbg !2051
    #dbg_value(i64 %47, !2016, !DIExpression(), !2018)
  %48 = icmp eq i64 %47, 100672, !dbg !2052
  br i1 %48, label %49, label %21, !dbg !2053, !llvm.loop !2054

49:                                               ; preds = %21
  %50 = icmp eq i32 %46, 1832134380, !dbg !2057
  br i1 %50, label %51, label %52, !dbg !2059

51:                                               ; preds = %49
  call void @Port_ChargeBoltsBind(ptr noundef nonnull @islandBoltSheet) #15, !dbg !2060
  store i1 true, ptr @islandBoltsBound, align 4, !dbg !2061
  call void @Port_GroundTrace(ptr noundef nonnull @.str.2, i32 noundef %2, i32 noundef 100672, i32 noundef 1, i32 noundef 0) #14, !dbg !2062
  br label %52, !dbg !2063

52:                                               ; preds = %19, %15, %49, %51, %7, %0, %4
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #13, !dbg !2063
  ret void, !dbg !2064
}

; Function Attrs: noimplicitfloat
declare !dbg !2065 dso_local i32 @Battle_GetStage() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2068 dso_local i32 @PortStages_GrandTournamentIsland() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2069 dso_local ptr @Port_FileRoot() local_unnamed_addr #3

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal void @snprintf(ptr noalias noundef nonnull %0, i64 %1, ptr noalias nonnull readnone captures(none) %2, ...) unnamed_addr #6 !dbg !2074 {
  %4 = alloca ptr, align 8, !DIAssignID !2088
    #dbg_assign(i1 poison, !2086, !DIExpression(), !2088, ptr %4, !DIExpression(), !2089)
    #dbg_value(ptr %0, !2082, !DIExpression(), !2089)
    #dbg_value(i64 1024, !2083, !DIExpression(), !2089)
    #dbg_value(ptr @.str, !2084, !DIExpression(), !2089)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !2090
  call void @llvm.va_start.p0(ptr nonnull %4), !dbg !2091
  %5 = load ptr, ptr %4, align 8, !dbg !2092
  %6 = call i32 @__ms_vsnprintf(ptr noundef nonnull %0, i64 noundef 1024, ptr noundef nonnull @.str, ptr noundef %5) #14, !dbg !2093
    #dbg_value(i32 %6, !2085, !DIExpression(), !2089)
  call void @llvm.va_end.p0(ptr nonnull %4), !dbg !2094
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !2095
  ret void, !dbg !2096
}

; Function Attrs: noimplicitfloat
declare !dbg !2097 dso_local ptr @fopen(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2101 dso_local i32 @fseek(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2105 dso_local i64 @fread(ptr noundef, i64 noundef, i64 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2110 dso_local i32 @fclose(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2113 dso_local void @Port_GroundTrace(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @IslandBoltsTick() local_unnamed_addr #2 !dbg !2116 {
  %1 = load i1, ptr @islandBoltsBound, align 4, !dbg !2121
  br i1 %1, label %2, label %4, !dbg !2122

2:                                                ; preds = %0
  %3 = tail call i32 @Port_GroundChargeSkyLevel() #14, !dbg !2123
    #dbg_value(i32 %3, !2118, !DIExpression(), !2124)
  tail call void @Port_ChargeBoltsUpdate(i32 noundef %3, i32 noundef 0) #15, !dbg !2125
  br label %4, !dbg !2126

4:                                                ; preds = %2, %0
  ret void, !dbg !2127
}

; Function Attrs: noimplicitfloat
declare !dbg !2128 dso_local i32 @Port_GroundChargeSkyLevel() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @IslandBoltsRender() local_unnamed_addr #2 !dbg !2129 {
  %1 = load i1, ptr @islandBoltsBound, align 4, !dbg !2130
  br i1 %1, label %2, label %14, !dbg !2132

2:                                                ; preds = %0
  %3 = tail call i32 @Port_GroundChargeSkyLevel() #14, !dbg !2133
    #dbg_value(i32 %3, !1974, !DIExpression(), !2134)
    #dbg_value(i32 %3, !1975, !DIExpression(DW_OP_constu, 7, DW_OP_shl, DW_OP_constu, 225, DW_OP_div, DW_OP_stack_value), !2134)
  %4 = icmp ne i32 %3, 0, !dbg !2136
  %5 = load i1, ptr @sChargeBoltsLive, align 4
  %6 = select i1 %4, i1 %5, i1 false, !dbg !2137
  %7 = load ptr addrspace(271), ptr @gBtlCamView, align 4
  %8 = icmp ne ptr addrspace(271) %7, null
  %9 = select i1 %6, i1 %8, i1 false, !dbg !2137
  br i1 %9, label %10, label %14, !dbg !2137

10:                                               ; preds = %2
  %11 = shl nsw i32 %3, 7, !dbg !2138
    #dbg_value(i32 %11, !1975, !DIExpression(DW_OP_constu, 225, DW_OP_div, DW_OP_stack_value), !2134)
  %12 = sdiv i32 %11, 225, !dbg !2139
    #dbg_value(i32 %12, !1975, !DIExpression(), !2134)
  %13 = tail call i32 @llvm.smin.i32(i32 %12, i32 128), !dbg !2140
    #dbg_value(i32 %13, !1975, !DIExpression(), !2134)
  tail call fastcc void @storm_draw_bolts(ptr noundef nonnull @sChargeBolts, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sChargeBolts, i64 528), i32 noundef %13) #15, !dbg !2141
  br label %14, !dbg !2142

14:                                               ; preds = %10, %2, %0
  ret void, !dbg !2143
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @IslandBoltsStop() local_unnamed_addr #2 !dbg !2144 {
  %1 = load i1, ptr @islandBoltsBound, align 4, !dbg !2145
  br i1 %1, label %2, label %4, !dbg !2147

2:                                                ; preds = %0
    #dbg_value(ptr null, !1656, !DIExpression(), !2148)
  %3 = tail call ptr @memset(ptr noundef nonnull @sChargeBolts, i32 noundef 0, i32 noundef 36592) #14, !dbg !2150
  store i32 -1800658434, ptr @sChargeBoltRng, align 4, !dbg !2151
  store i1 false, ptr @sChargeBoltsLive, align 4, !dbg !2152
  store i32 0, ptr @sChargeBoltTrace, align 4, !dbg !2153
  store i32 0, ptr @sChargeBoltsBound, align 4, !dbg !2154
  br label %4, !dbg !2155

4:                                                ; preds = %2, %0
  store i1 false, ptr @islandBoltsBound, align 4, !dbg !2156
  ret void, !dbg !2157
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStorm_Draw() local_unnamed_addr #2 !dbg !2158 {
  %1 = load ptr addrspace(271), ptr @gEftStorm, align 4, !dbg !2159
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 528, !dbg !2160
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !2159
    #dbg_value(ptr %3, !1165, !DIExpression(), !2161)
  %4 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !2163
  tail call fastcc void @storm_draw_bolts(ptr noundef %4, ptr noundef %3, i32 noundef 128) #15, !dbg !2164
  tail call void @EftStorm_DrawRain() #15, !dbg !2165
  ret void, !dbg !2166
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStorm_DrawRain() local_unnamed_addr #2 !dbg !2167 {
  %1 = alloca %struct.Vec4, align 4, !DIAssignID !2174
    #dbg_assign(i1 poison, !2169, !DIExpression(), !2174, ptr %1, !DIExpression(), !2175)
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !2176
    #dbg_assign(i1 poison, !2170, !DIExpression(), !2176, ptr %2, !DIExpression(), !2175)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !2177
    #dbg_assign(i1 poison, !2171, !DIExpression(), !2177, ptr %3, !DIExpression(), !2175)
  %4 = alloca %struct.Mtx44, align 4, !DIAssignID !2178
    #dbg_assign(i1 poison, !2172, !DIExpression(), !2178, ptr %4, !DIExpression(), !2175)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #13, !dbg !2179
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !2180
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !2181
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !2182
  %5 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !2183
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !2185
  br i1 %6, label %52, label %7, !dbg !2186

7:                                                ; preds = %0
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 3136, !dbg !2187
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2187
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !2188
  %11 = load ptr addrspace(271), ptr @gBtlCamView, align 4
  %12 = icmp eq ptr addrspace(271) %11, null
  %13 = select i1 %10, i1 true, i1 %12, !dbg !2189
  br i1 %13, label %52, label %14, !dbg !2189

14:                                               ; preds = %7
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 644, !dbg !2190
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !2191
    #dbg_value(i32 %16, !2173, !DIExpression(), !2175)
  call void @Vec4_Set(ptr noundef nonnull %1, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.500000e+02, float noundef 1.000000e+00) #14, !dbg !2192
  call void @Vec4_Set(ptr noundef nonnull %2, float noundef 0.000000e+00, float noundef 1.000000e+02, float noundef 0.000000e+00, float noundef 0.000000e+00) #14, !dbg !2193
  %17 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !2194
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 64, !dbg !2195
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !2196
  call void @Mtx_InverseRT(ptr noundef nonnull %4, ptr noundef %19) #14, !dbg !2197
  call void @Mtx_MulVec4(ptr noundef nonnull %1, ptr noundef nonnull %4, ptr noundef nonnull %1) #14, !dbg !2198
  %20 = load ptr addrspace(271), ptr @gEftStorm, align 4, !dbg !2199
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 36560, !dbg !2200
  %22 = getelementptr inbounds %struct.Vec4, ptr addrspace(271) %21, i32 %16, !dbg !2199
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !2201
  %24 = getelementptr inbounds nuw i8, ptr %4, i64 48, !dbg !2202
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef %23, ptr noundef nonnull %24) #14, !dbg !2203
  call void @Vec4_Add(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef nonnull %3) #14, !dbg !2204
  call void @Vec3_Normalize(ptr noundef nonnull %2, ptr noundef nonnull %2) #14, !dbg !2205
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef 2.000000e+01) #14, !dbg !2206
  %25 = load ptr addrspace(271), ptr @gEftStorm, align 4, !dbg !2207
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 36560, !dbg !2208
  %27 = getelementptr inbounds %struct.Vec4, ptr addrspace(271) %26, i32 %16, !dbg !2207
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !2209
  call void @Vec4_Copy(ptr noundef %28, ptr noundef nonnull %24) #14, !dbg !2210
  call void @Vu0Cur_Push() #14, !dbg !2211
  %29 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !2212
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 320, !dbg !2213
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !2214
  call void @Vu0Cur_LoadMtx(ptr noundef %31) #14, !dbg !2215
  %32 = call i32 @Battle_IsSplitScreen() #14, !dbg !2216
  %33 = icmp eq i32 %32, 0, !dbg !2218
  br i1 %33, label %34, label %37, !dbg !2219

34:                                               ; preds = %14
  %35 = load ptr addrspace(271), ptr @gEftStorm, align 4, !dbg !2220
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 34512, !dbg !2222
  br label %44, !dbg !2223

37:                                               ; preds = %14
  %38 = icmp eq i32 %16, 0, !dbg !2224
  %39 = load ptr addrspace(271), ptr @gEftStorm, align 4, !dbg !2226
  br i1 %38, label %42, label %40, !dbg !2227

40:                                               ; preds = %37
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 34512, !dbg !2228
  br label %44, !dbg !2230

42:                                               ; preds = %37
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 35536, !dbg !2231
  br label %44

44:                                               ; preds = %40, %42, %34
  %45 = phi ptr addrspace(271) [ %41, %40 ], [ %43, %42 ], [ %36, %34 ]
  %46 = phi i32 [ 32, %40 ], [ 32, %42 ], [ 64, %34 ]
  %47 = phi i32 [ 34512, %40 ], [ 35536, %42 ], [ 34512, %34 ]
  %48 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !2233
  call void @EftStorm_WrapRain(ptr noundef nonnull %1, ptr noundef %48, i32 noundef %46) #15, !dbg !2233
  %49 = load ptr addrspace(271), ptr @gEftStorm, align 4, !dbg !2233
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 %47, !dbg !2233
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !2233
  call void @EftStorm_DrawRainLines(ptr noundef %51, i32 noundef %46, ptr noundef nonnull %2) #15, !dbg !2233
  call void @Vu0Cur_Pop() #14, !dbg !2234
  br label %52, !dbg !2235

52:                                               ; preds = %0, %7, %44
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !2235
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !2235
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !2235
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #13, !dbg !2235
  ret void, !dbg !2236
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftStorm_PostUpdate() local_unnamed_addr #7 !dbg !2237 {
  ret void, !dbg !2238
}

; Function Attrs: noimplicitfloat
declare !dbg !2239 dso_local i32 @Port_Rand() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2240 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStorm_DrawRainLines(ptr noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #2 !dbg !2241 {
  %4 = alloca [2 x %struct.EftScrXyz], align 16, !DIAssignID !2260
    #dbg_assign(i1 poison, !2249, !DIExpression(), !2260, ptr %4, !DIExpression(), !2261)
  %5 = alloca [2 x %struct.Vec4], align 16, !DIAssignID !2262
    #dbg_assign(i1 poison, !2251, !DIExpression(), !2262, ptr %5, !DIExpression(), !2261)
    #dbg_value(ptr %0, !2246, !DIExpression(), !2261)
    #dbg_value(i32 %1, !2247, !DIExpression(), !2261)
    #dbg_value(ptr %2, !2248, !DIExpression(), !2261)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !2263
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !2264
    #dbg_value(i32 0, !2253, !DIExpression(), !2261)
  %6 = icmp sgt i32 %1, 0, !dbg !2265
  br i1 %6, label %7, label %101, !dbg !2266

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %11 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 24
  %13 = getelementptr inbounds nuw i8, ptr %4, i64 20
  br label %14, !dbg !2266

14:                                               ; preds = %7, %97
  %15 = phi ptr [ %0, %7 ], [ %99, %97 ]
  %16 = phi i32 [ 0, %7 ], [ %98, %97 ]
    #dbg_value(ptr %15, !2246, !DIExpression(), !2261)
    #dbg_value(i32 %16, !2253, !DIExpression(), !2261)
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef %15) #14, !dbg !2267
  call void @Vec4_Add(ptr noundef nonnull %8, ptr noundef %15, ptr noundef %2) #14, !dbg !2268
  %17 = call i32 @Vu0Cur_ProjectPoints(ptr noundef nonnull %4, ptr noundef nonnull %5, i32 noundef 2) #14, !dbg !2269
  %18 = icmp ne i32 %17, 0, !dbg !2270
    #dbg_value(ptr %4, !1269, !DIExpression(), !2271)
    #dbg_value(i32 0, !1272, !DIExpression(), !2271)
  %19 = load i32, ptr %9, align 8
  %20 = icmp sgt i32 %19, 0
  %21 = select i1 %18, i1 %20, i1 false, !dbg !2273
  br i1 %21, label %22, label %97, !dbg !2273

22:                                               ; preds = %14
  %23 = load i32, ptr %4, align 16, !dbg !2274
  %24 = add i32 %23, -1, !dbg !2275
  %25 = icmp ult i32 %24, 65535, !dbg !2275
  br i1 %25, label %26, label %97, !dbg !2275

26:                                               ; preds = %22
  %27 = load i32, ptr %10, align 4, !dbg !2276
    #dbg_value(i32 %27, !1272, !DIExpression(DW_OP_consts, 1, DW_OP_lt, DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2271)
  %28 = add i32 %27, -1, !dbg !2277
  %29 = icmp ult i32 %28, 65535, !dbg !2277
    #dbg_value(ptr %11, !1269, !DIExpression(), !2278)
    #dbg_value(i32 0, !1272, !DIExpression(), !2278)
  %30 = load i32, ptr %12, align 8
  %31 = icmp sgt i32 %30, 0
  %32 = select i1 %29, i1 %31, i1 false, !dbg !2277
  br i1 %32, label %33, label %97, !dbg !2277

33:                                               ; preds = %26
  %34 = load i32, ptr %11, align 16, !dbg !2280
  %35 = add i32 %34, -1, !dbg !2281
  %36 = icmp ult i32 %35, 65535, !dbg !2281
  br i1 %36, label %37, label %97, !dbg !2281

37:                                               ; preds = %33
  %38 = load i32, ptr %13, align 4, !dbg !2282
    #dbg_value(i32 %38, !1272, !DIExpression(DW_OP_consts, 1, DW_OP_lt, DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2278)
  %39 = add i32 %38, -65536, !dbg !2283
  %40 = icmp ult i32 %39, -65535, !dbg !2283
  br i1 %40, label %97, label %41, !dbg !2283

41:                                               ; preds = %37
  %42 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !2284
    #dbg_value(ptr addrspace(271) %42, !2254, !DIExpression(), !2285)
    #dbg_value(ptr addrspace(271) %42, !2252, !DIExpression(), !2261)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 64, !dbg !2286
    #dbg_value(ptr addrspace(271) %43, !2254, !DIExpression(), !2285)
  store ptr addrspace(271) %43, ptr @gOtCur, align 4, !dbg !2287
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 32, !dbg !2288
  store i64 65, ptr addrspace(271) %44, align 8, !dbg !2289
  store i32 536870915, ptr addrspace(271) %42, align 8, !dbg !2290
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 8, !dbg !2291
  store i32 268435456, ptr addrspace(271) %45, align 8, !dbg !2292
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 12, !dbg !2293
  store i32 1342177283, ptr addrspace(271) %46, align 4, !dbg !2294
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 16, !dbg !2295
  store i64 4899916394579132417, ptr addrspace(271) %47, align 8, !dbg !2296
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 24, !dbg !2297
  store i64 17424, ptr addrspace(271) %48, align 8, !dbg !2298
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 40, !dbg !2299
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 43, !dbg !2300
  store i8 32, ptr addrspace(271) %50, align 1, !dbg !2301
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 44, !dbg !2302
  store float 1.000000e+00, ptr addrspace(271) %51, align 4, !dbg !2303
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 4, !dbg !2304
  store i32 0, ptr addrspace(271) %52, align 4, !dbg !2305
  store i8 96, ptr addrspace(271) %49, align 8, !dbg !2306
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 41, !dbg !2307
  store i8 96, ptr addrspace(271) %53, align 1, !dbg !2308
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 42, !dbg !2309
  store i8 96, ptr addrspace(271) %54, align 2, !dbg !2310
  %55 = load i32, ptr %4, align 16, !dbg !2311
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 48, !dbg !2312
  %57 = load i64, ptr addrspace(271) %56, align 8, !dbg !2313
  %58 = and i32 %55, 65535, !dbg !2313
  %59 = zext nneg i32 %58 to i64, !dbg !2313
  %60 = and i64 %57, -65536, !dbg !2313
  %61 = or disjoint i64 %60, %59, !dbg !2314
  store i64 %61, ptr addrspace(271) %56, align 8, !dbg !2315
  %62 = load i32, ptr %10, align 4, !dbg !2316
  %63 = shl i32 %62, 16, !dbg !2317
  %64 = zext i32 %63 to i64, !dbg !2317
  %65 = and i64 %61, -4294901761, !dbg !2317
  %66 = or disjoint i64 %65, %64, !dbg !2318
  store i64 %66, ptr addrspace(271) %56, align 8, !dbg !2319
  %67 = load i32, ptr %9, align 8, !dbg !2320
  %68 = and i32 %67, 16777215, !dbg !2321
  %69 = zext nneg i32 %68 to i64, !dbg !2321
  %70 = shl nuw nsw i64 %69, 32, !dbg !2321
  %71 = and i64 %66, 4294967295, !dbg !2321
  %72 = or disjoint i64 %70, %71, !dbg !2322
  %73 = or disjoint i64 %72, -72057594037927936, !dbg !2323
  store i64 %73, ptr addrspace(271) %56, align 8, !dbg !2324
  %74 = load i32, ptr %11, align 16, !dbg !2325
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 56, !dbg !2326
  %76 = load i64, ptr addrspace(271) %75, align 8, !dbg !2327
  %77 = and i32 %74, 65535, !dbg !2327
  %78 = zext nneg i32 %77 to i64, !dbg !2327
  %79 = and i64 %76, -65536, !dbg !2327
  %80 = or disjoint i64 %79, %78, !dbg !2328
  store i64 %80, ptr addrspace(271) %75, align 8, !dbg !2329
  %81 = load i32, ptr %13, align 4, !dbg !2330
  %82 = shl i32 %81, 16, !dbg !2331
  %83 = zext i32 %82 to i64, !dbg !2331
  %84 = and i64 %80, -4294901761, !dbg !2331
  %85 = or disjoint i64 %84, %83, !dbg !2332
  store i64 %85, ptr addrspace(271) %75, align 8, !dbg !2333
  %86 = load i32, ptr %12, align 8, !dbg !2334
  %87 = and i32 %86, 16777215, !dbg !2335
  %88 = zext nneg i32 %87 to i64, !dbg !2335
  %89 = shl nuw nsw i64 %88, 32, !dbg !2335
  %90 = and i64 %85, 4294967295, !dbg !2335
  %91 = or disjoint i64 %89, %90, !dbg !2336
  %92 = or disjoint i64 %91, -72057594037927936, !dbg !2337
  store i64 %92, ptr addrspace(271) %75, align 8, !dbg !2338
    #dbg_value(ptr poison, !849, !DIExpression(), !2339)
    #dbg_value(i32 0, !855, !DIExpression(), !2339)
    #dbg_value(i32 poison, !856, !DIExpression(), !2339)
  %93 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !2341
    #dbg_value(i32 0, !856, !DIExpression(), !2339)
    #dbg_value(ptr addrspace(271) %93, !857, !DIExpression(), !2339)
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 4, !dbg !2342
  %95 = load ptr addrspace(271), ptr addrspace(271) %94, align 4, !dbg !2342
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 4, !dbg !2343
  store ptr addrspace(271) %42, ptr addrspace(271) %96, align 4, !dbg !2344
  store ptr addrspace(271) %42, ptr addrspace(271) %94, align 4, !dbg !2345
  br label %97, !dbg !2346

97:                                               ; preds = %37, %33, %26, %22, %14, %41
  %98 = add nuw nsw i32 %16, 1, !dbg !2347
    #dbg_value(i32 %98, !2253, !DIExpression(), !2261)
  %99 = getelementptr inbounds nuw i8, ptr %15, i64 32, !dbg !2348
    #dbg_value(ptr %99, !2246, !DIExpression(), !2261)
  %100 = icmp eq i32 %98, %1, !dbg !2349
  br i1 %100, label %101, label %14, !dbg !2350, !llvm.loop !2351

101:                                              ; preds = %97, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !2354
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !2354
  ret void, !dbg !2355
}

; Function Attrs: noimplicitfloat
declare !dbg !2356 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2357 dso_local i32 @Vu0Cur_ProjectPoints(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStorm_WrapRain(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, i32 noundef %2) local_unnamed_addr #2 !dbg !2360 {
    #dbg_value(ptr %0, !2364, !DIExpression(), !2368)
    #dbg_value(ptr %1, !2365, !DIExpression(), !2368)
    #dbg_value(i32 %2, !2366, !DIExpression(), !2368)
    #dbg_value(i32 0, !2367, !DIExpression(), !2368)
  %4 = icmp sgt i32 %2, 0, !dbg !2369
  br i1 %4, label %5, label %97, !dbg !2371

5:                                                ; preds = %3
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  br label %8, !dbg !2371

8:                                                ; preds = %5, %93
  %9 = phi i32 [ 0, %5 ], [ %94, %93 ]
  %10 = phi ptr [ %1, %5 ], [ %95, %93 ]
    #dbg_value(i32 %9, !2367, !DIExpression(), !2368)
    #dbg_value(ptr %10, !2365, !DIExpression(), !2368)
  %11 = load float, ptr %0, align 4, !dbg !2372
  %12 = fadd float %11, 1.000000e+02, !dbg !2375
  %13 = load float, ptr %10, align 4, !dbg !2376
  %14 = fcmp olt float %12, %13, !dbg !2377
  br i1 %14, label %15, label %18, !dbg !2378

15:                                               ; preds = %8
  %16 = fadd float %13, -2.000000e+02, !dbg !2379
  store float %16, ptr %10, align 4, !dbg !2381
  %17 = load float, ptr %0, align 4, !dbg !2382
  br label %18, !dbg !2384

18:                                               ; preds = %15, %8
  %19 = phi float [ %17, %15 ], [ %11, %8 ], !dbg !2382
  %20 = phi float [ %16, %15 ], [ %13, %8 ], !dbg !2385
  %21 = fadd float %19, -1.000000e+02, !dbg !2386
  %22 = fcmp olt float %20, %21, !dbg !2387
  br i1 %22, label %23, label %25, !dbg !2388

23:                                               ; preds = %18
  %24 = fadd float %20, 2.000000e+02, !dbg !2389
  store float %24, ptr %10, align 4, !dbg !2391
  br label %25, !dbg !2392

25:                                               ; preds = %23, %18
  %26 = load float, ptr %6, align 4, !dbg !2393
  %27 = fadd float %26, 1.000000e+02, !dbg !2395
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 4, !dbg !2396
  %29 = load float, ptr %28, align 4, !dbg !2396
  %30 = fcmp olt float %27, %29, !dbg !2397
  br i1 %30, label %31, label %51, !dbg !2398

31:                                               ; preds = %25
  %32 = load float, ptr %0, align 4, !dbg !2399
  %33 = tail call i32 @Port_Rand() #14, !dbg !2401
  %34 = and i32 %33, 1023, !dbg !2402
  %35 = add nsw i32 %34, -511, !dbg !2403
  %36 = sitofp i32 %35 to float, !dbg !2404
  %37 = fmul float %36, 2.500000e-01, !dbg !2405
  %38 = fadd float %32, %37, !dbg !2406
  store float %38, ptr %10, align 4, !dbg !2407
  %39 = load float, ptr %28, align 4, !dbg !2408
  %40 = fadd float %39, -2.000000e+02, !dbg !2409
  store float %40, ptr %28, align 4, !dbg !2410
  %41 = load float, ptr %7, align 4, !dbg !2411
  %42 = tail call i32 @Port_Rand() #14, !dbg !2412
  %43 = and i32 %42, 1023, !dbg !2413
  %44 = add nsw i32 %43, -511, !dbg !2414
  %45 = sitofp i32 %44 to float, !dbg !2415
  %46 = fmul float %45, 2.500000e-01, !dbg !2416
  %47 = fadd float %41, %46, !dbg !2417
  %48 = getelementptr inbounds nuw i8, ptr %10, i64 8, !dbg !2418
  store float %47, ptr %48, align 4, !dbg !2419
  %49 = load float, ptr %28, align 4, !dbg !2420
  %50 = load float, ptr %6, align 4, !dbg !2422
  br label %51, !dbg !2423

51:                                               ; preds = %31, %25
  %52 = phi float [ %50, %31 ], [ %26, %25 ], !dbg !2422
  %53 = phi float [ %49, %31 ], [ %29, %25 ], !dbg !2420
  %54 = fadd float %52, -1.000000e+02, !dbg !2424
  %55 = fcmp olt float %53, %54, !dbg !2425
  br i1 %55, label %59, label %56, !dbg !2426

56:                                               ; preds = %51
  %57 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %58 = load float, ptr %57, align 4, !dbg !2427
  br label %77, !dbg !2426

59:                                               ; preds = %51
  %60 = load float, ptr %0, align 4, !dbg !2429
  %61 = tail call i32 @Port_Rand() #14, !dbg !2431
  %62 = and i32 %61, 1023, !dbg !2432
  %63 = add nsw i32 %62, -511, !dbg !2433
  %64 = sitofp i32 %63 to float, !dbg !2434
  %65 = fmul float %64, 2.500000e-01, !dbg !2435
  %66 = fadd float %60, %65, !dbg !2436
  store float %66, ptr %10, align 4, !dbg !2437
  %67 = load float, ptr %28, align 4, !dbg !2438
  %68 = fadd float %67, 2.000000e+02, !dbg !2439
  store float %68, ptr %28, align 4, !dbg !2440
  %69 = load float, ptr %7, align 4, !dbg !2441
  %70 = tail call i32 @Port_Rand() #14, !dbg !2442
  %71 = and i32 %70, 1023, !dbg !2443
  %72 = add nsw i32 %71, -511, !dbg !2444
  %73 = sitofp i32 %72 to float, !dbg !2445
  %74 = fmul float %73, 2.500000e-01, !dbg !2446
  %75 = fadd float %69, %74, !dbg !2447
  %76 = getelementptr inbounds nuw i8, ptr %10, i64 8, !dbg !2448
  store float %75, ptr %76, align 4, !dbg !2449
  br label %77, !dbg !2450

77:                                               ; preds = %56, %59
  %78 = phi float [ %58, %56 ], [ %75, %59 ], !dbg !2427
  %79 = load float, ptr %7, align 4, !dbg !2451
  %80 = fadd float %79, 1.000000e+02, !dbg !2452
  %81 = getelementptr inbounds nuw i8, ptr %10, i64 8, !dbg !2427
  %82 = fcmp olt float %80, %78, !dbg !2453
  br i1 %82, label %83, label %86, !dbg !2454

83:                                               ; preds = %77
  %84 = fadd float %78, -2.000000e+02, !dbg !2455
  store float %84, ptr %81, align 4, !dbg !2457
  %85 = load float, ptr %7, align 4, !dbg !2458
  br label %86, !dbg !2460

86:                                               ; preds = %83, %77
  %87 = phi float [ %85, %83 ], [ %79, %77 ], !dbg !2458
  %88 = phi float [ %84, %83 ], [ %78, %77 ], !dbg !2461
  %89 = fadd float %87, -1.000000e+02, !dbg !2462
  %90 = fcmp olt float %88, %89, !dbg !2463
  br i1 %90, label %91, label %93, !dbg !2464

91:                                               ; preds = %86
  %92 = fadd float %88, 2.000000e+02, !dbg !2465
  store float %92, ptr %81, align 4, !dbg !2467
  br label %93, !dbg !2468

93:                                               ; preds = %86, %91
  %94 = add nuw nsw i32 %9, 1, !dbg !2469
    #dbg_value(i32 %94, !2367, !DIExpression(), !2368)
  %95 = getelementptr inbounds nuw i8, ptr %10, i64 32, !dbg !2470
    #dbg_value(ptr %95, !2365, !DIExpression(), !2368)
  %96 = icmp eq i32 %94, %2, !dbg !2471
  br i1 %96, label %97, label %8, !dbg !2472, !llvm.loop !2473

97:                                               ; preds = %93, %3
  ret void, !dbg !2476
}

; Function Attrs: noimplicitfloat
declare !dbg !2477 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2480 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2483 dso_local void @Vu0Cur_Push() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2484 dso_local void @Vu0Cur_LoadMtx(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2485 dso_local i32 @Battle_IsSplitScreen() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2486 dso_local void @Vu0Cur_Pop() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftSmoke_Create(ptr noundef %0) local_unnamed_addr #2 !dbg !2487 {
    #dbg_value(ptr %0, !2492, !DIExpression(), !2493)
  %2 = load ptr addrspace(271), ptr @gEftSmokeMgr, align 4, !dbg !2494
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !2496
  br i1 %3, label %8, label %4, !dbg !2497

4:                                                ; preds = %1
  %5 = load ptr addrspace(271), ptr addrspace(271) %2, align 8, !dbg !2498
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2499
  %7 = tail call ptr @BtlTaskList_AddTail(ptr noundef %6, ptr noundef nonnull @gEftSmokeClass, ptr noundef %0) #14, !dbg !2500
  br label %8, !dbg !2501

8:                                                ; preds = %1, %4
  %9 = phi ptr [ %7, %4 ], [ null, %1 ], !dbg !2493
  ret ptr %9, !dbg !2502
}

; Function Attrs: noimplicitfloat
declare !dbg !2503 dso_local ptr @BtlTaskList_AddTail(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftSmoke_Stop(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #5 !dbg !2506 {
    #dbg_value(ptr %0, !2508, !DIExpression(), !2509)
  %2 = icmp eq ptr %0, null, !dbg !2510
  br i1 %2, label %18, label %3, !dbg !2512

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2513
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !2513
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2514
  %7 = icmp eq ptr addrspace(271) %6, addrspacecast (ptr @EftSmoke_Update to ptr addrspace(271)), !dbg !2515
  br i1 %7, label %8, label %18, !dbg !2516

8:                                                ; preds = %3
  %9 = load i8, ptr %0, align 4, !dbg !2517
  %10 = and i8 %9, 1, !dbg !2518
  %11 = icmp eq i8 %10, 0, !dbg !2519
  br i1 %11, label %12, label %18, !dbg !2520

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2521
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !2521
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 96, !dbg !2523
  %16 = load i32, ptr addrspace(271) %15, align 16, !dbg !2524
  %17 = or i32 %16, 1, !dbg !2525
  store i32 %17, ptr addrspace(271) %15, align 16, !dbg !2526
  br label %18, !dbg !2527

18:                                               ; preds = %12, %8, %3, %1
  ret void, !dbg !2528
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSmoke_Update(ptr noundef %0) #2 !dbg !2529 {
    #dbg_value(ptr %0, !2531, !DIExpression(), !2540)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2541
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !2542
    #dbg_value(ptr addrspace(271) %3, !2532, !DIExpression(), !2540)
  %4 = tail call i32 @BtlScene_IsTimeStopped() #14, !dbg !2543
  %5 = icmp eq i32 %4, 0, !dbg !2545
  br i1 %5, label %14, label %6, !dbg !2546

6:                                                ; preds = %1
    #dbg_value(ptr %0, !2547, !DIExpression(), !2552)
  %7 = load ptr addrspace(271), ptr @sStoryNimbusSmoke, align 4, !dbg !2554
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2554
  %9 = icmp ne ptr %0, %8, !dbg !2555
  %10 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @sStoryNimbusSmoke, i64 4), align 4, !dbg !2556
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !2556
  %12 = icmp ne ptr %0, %11, !dbg !2556
  %13 = select i1 %9, i1 %12, i1 false, !dbg !2557
  br i1 %13, label %158, label %14, !dbg !2558

14:                                               ; preds = %6, %1
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !2559
  %16 = load i32, ptr addrspace(271) %15, align 16, !dbg !2560
    #dbg_value(i32 %16, !2539, !DIExpression(), !2540)
  %17 = and i32 %16, 1, !dbg !2561
  %18 = icmp eq i32 %17, 0, !dbg !2563
  br i1 %18, label %19, label %93, !dbg !2564

19:                                               ; preds = %14
  %20 = tail call i32 @Port_Rand() #14, !dbg !2565
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !2568
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 88, !dbg !2569
  %23 = load i32, ptr addrspace(271) %22, align 8, !dbg !2569
  %24 = srem i32 %20, %23, !dbg !2570
  %25 = icmp eq i32 %24, 0, !dbg !2571
  br i1 %25, label %26, label %93, !dbg !2572

26:                                               ; preds = %19
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 112, !dbg !2573
    #dbg_value(ptr addrspace(271) %27, !2533, !DIExpression(), !2540)
    #dbg_value(i32 0, !2535, !DIExpression(), !2540)
  br label %28, !dbg !2575

28:                                               ; preds = %89, %26
  %29 = phi ptr addrspace(271) [ %27, %26 ], [ %91, %89 ]
  %30 = phi i32 [ 0, %26 ], [ %90, %89 ]
    #dbg_value(ptr addrspace(271) %29, !2533, !DIExpression(), !2540)
    #dbg_value(i32 %30, !2535, !DIExpression(), !2540)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 32, !dbg !2576
  %32 = load i16, ptr addrspace(271) %31, align 4, !dbg !2576
  %33 = icmp eq i16 %32, 0, !dbg !2580
  br i1 %33, label %42, label %73, !dbg !2581

34:                                               ; preds = %85
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 192
  br label %42

36:                                               ; preds = %81
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 144
  br label %42

38:                                               ; preds = %77
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 96
  br label %42

40:                                               ; preds = %73
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 48
  br label %42

42:                                               ; preds = %28, %40, %38, %36, %34
  %43 = phi ptr addrspace(271) [ %41, %40 ], [ %39, %38 ], [ %37, %36 ], [ %35, %34 ], [ %29, %28 ]
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 32
  %45 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !2582
  %46 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !2584
  tail call void @Vec4_Copy(ptr noundef %45, ptr noundef %46) #14, !dbg !2585
  %47 = tail call float @Rand_FloatRange(float noundef -5.000000e+01, float noundef 5.000000e+01) #14, !dbg !2586
    #dbg_value(float %47, !2537, !DIExpression(), !2540)
  %48 = tail call float @Rand_FloatRange(float noundef -5.000000e+01, float noundef 5.000000e+01) #14, !dbg !2587
    #dbg_value(float %48, !2538, !DIExpression(), !2540)
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 16, !dbg !2588
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !2589
  tail call void @Vec4_Set(ptr noundef %50, float noundef %47, float noundef -1.000000e+02, float noundef %48, float noundef 1.000000e+00) #14, !dbg !2590
  tail call void @Vec3_Normalize(ptr noundef %50, ptr noundef %50) #14, !dbg !2591
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 72, !dbg !2592
  %52 = load float, ptr addrspace(271) %51, align 8, !dbg !2592
  tail call void @Vec4_Scale(ptr noundef %50, ptr noundef %50, float noundef %52) #14, !dbg !2593
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 80, !dbg !2594
  %54 = load i32, ptr addrspace(271) %53, align 16, !dbg !2594
  %55 = tail call i32 @Port_Rand() #14, !dbg !2595
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84, !dbg !2596
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !2596
  %58 = srem i32 %55, %57, !dbg !2597
  %59 = add nsw i32 %58, %54, !dbg !2598
  %60 = trunc i32 %59 to i16, !dbg !2599
  store i16 %60, ptr addrspace(271) %44, align 4, !dbg !2600
    #dbg_value(ptr %0, !2547, !DIExpression(), !2601)
  %61 = icmp eq ptr %0, null, !dbg !2604
  br i1 %61, label %93, label %62, !dbg !2605

62:                                               ; preds = %42
  %63 = load ptr addrspace(271), ptr @sStoryNimbusSmoke, align 4, !dbg !2606
  %64 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !2606
  %65 = icmp ne ptr %0, %64, !dbg !2607
  %66 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @sStoryNimbusSmoke, i64 4), align 4, !dbg !2608
  %67 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !2608
  %68 = icmp ne ptr %0, %67, !dbg !2608
  %69 = select i1 %65, i1 %68, i1 false, !dbg !2609
  br i1 %69, label %93, label %70, !dbg !2610

70:                                               ; preds = %62
  %71 = trunc i32 %59 to i8, !dbg !2611
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 34, !dbg !2612
  store i8 %71, ptr addrspace(271) %72, align 2, !dbg !2613
  br label %93, !dbg !2614

73:                                               ; preds = %28
    #dbg_value(i32 %30, !2535, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2540)
    #dbg_value(ptr addrspace(271) %29, !2533, !DIExpression(DW_OP_plus_uconst, 48, DW_OP_stack_value), !2540)
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 80, !dbg !2576
  %75 = load i16, ptr addrspace(271) %74, align 4, !dbg !2576
  %76 = icmp eq i16 %75, 0, !dbg !2615
  br i1 %76, label %40, label %77, !dbg !2616

77:                                               ; preds = %73
    #dbg_value(i32 %30, !2535, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !2540)
    #dbg_value(ptr addrspace(271) %29, !2533, !DIExpression(DW_OP_plus_uconst, 96, DW_OP_stack_value), !2540)
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 128, !dbg !2576
  %79 = load i16, ptr addrspace(271) %78, align 4, !dbg !2576
  %80 = icmp eq i16 %79, 0, !dbg !2617
  br i1 %80, label %38, label %81, !dbg !2618

81:                                               ; preds = %77
    #dbg_value(i32 %30, !2535, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !2540)
    #dbg_value(ptr addrspace(271) %29, !2533, !DIExpression(DW_OP_plus_uconst, 144, DW_OP_stack_value), !2540)
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 176, !dbg !2576
  %83 = load i16, ptr addrspace(271) %82, align 4, !dbg !2576
  %84 = icmp eq i16 %83, 0, !dbg !2619
  br i1 %84, label %36, label %85, !dbg !2620

85:                                               ; preds = %81
    #dbg_value(i32 %30, !2535, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !2540)
    #dbg_value(ptr addrspace(271) %29, !2533, !DIExpression(DW_OP_plus_uconst, 192, DW_OP_stack_value), !2540)
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 224, !dbg !2576
  %87 = load i16, ptr addrspace(271) %86, align 4, !dbg !2576
  %88 = icmp eq i16 %87, 0, !dbg !2621
  br i1 %88, label %34, label %89, !dbg !2622

89:                                               ; preds = %85
  %90 = add nuw nsw i32 %30, 5, !dbg !2623
    #dbg_value(i32 %90, !2535, !DIExpression(), !2540)
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 240, !dbg !2624
    #dbg_value(ptr addrspace(271) %91, !2533, !DIExpression(), !2540)
  %92 = icmp eq i32 %90, 40, !dbg !2625
  br i1 %92, label %93, label %28, !dbg !2626, !llvm.loop !2627

93:                                               ; preds = %89, %42, %19, %62, %70, %14
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 112, !dbg !2630
    #dbg_value(ptr addrspace(271) %94, !2533, !DIExpression(), !2540)
  %95 = load i32, ptr addrspace(271) %15, align 16, !dbg !2631
  %96 = and i32 %95, 1, !dbg !2633
  %97 = icmp eq i32 %96, 0, !dbg !2634
  br i1 %97, label %133, label %98, !dbg !2635

98:                                               ; preds = %93, %98
  %99 = phi ptr addrspace(271) [ %128, %98 ], [ %94, %93 ]
  %100 = phi i32 [ %127, %98 ], [ 0, %93 ]
  %101 = phi i32 [ %126, %98 ], [ 0, %93 ]
    #dbg_value(ptr addrspace(271) %99, !2533, !DIExpression(), !2540)
    #dbg_value(i32 %100, !2535, !DIExpression(), !2540)
    #dbg_value(i32 %101, !2536, !DIExpression(), !2540)
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 32, !dbg !2636
  %103 = load i16, ptr addrspace(271) %102, align 4, !dbg !2636
  %104 = icmp ne i16 %103, 0, !dbg !2641
  %105 = zext i1 %104 to i32, !dbg !2642
  %106 = add nuw nsw i32 %101, %105, !dbg !2642
    #dbg_value(i32 %106, !2536, !DIExpression(), !2540)
    #dbg_value(i32 %100, !2535, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2540)
    #dbg_value(ptr addrspace(271) %99, !2533, !DIExpression(DW_OP_plus_uconst, 48, DW_OP_stack_value), !2540)
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 80, !dbg !2636
  %108 = load i16, ptr addrspace(271) %107, align 4, !dbg !2636
  %109 = icmp ne i16 %108, 0, !dbg !2643
  %110 = zext i1 %109 to i32, !dbg !2644
  %111 = add nuw nsw i32 %106, %110, !dbg !2644
    #dbg_value(i32 %111, !2536, !DIExpression(), !2540)
    #dbg_value(i32 %100, !2535, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !2540)
    #dbg_value(ptr addrspace(271) %99, !2533, !DIExpression(DW_OP_plus_uconst, 96, DW_OP_stack_value), !2540)
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 128, !dbg !2636
  %113 = load i16, ptr addrspace(271) %112, align 4, !dbg !2636
  %114 = icmp ne i16 %113, 0, !dbg !2645
  %115 = zext i1 %114 to i32, !dbg !2646
  %116 = add nuw nsw i32 %111, %115, !dbg !2646
    #dbg_value(i32 %116, !2536, !DIExpression(), !2540)
    #dbg_value(i32 %100, !2535, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !2540)
    #dbg_value(ptr addrspace(271) %99, !2533, !DIExpression(DW_OP_plus_uconst, 144, DW_OP_stack_value), !2540)
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 176, !dbg !2636
  %118 = load i16, ptr addrspace(271) %117, align 4, !dbg !2636
  %119 = icmp ne i16 %118, 0, !dbg !2647
  %120 = zext i1 %119 to i32, !dbg !2648
  %121 = add nuw nsw i32 %116, %120, !dbg !2648
    #dbg_value(i32 %121, !2536, !DIExpression(), !2540)
    #dbg_value(i32 %100, !2535, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !2540)
    #dbg_value(ptr addrspace(271) %99, !2533, !DIExpression(DW_OP_plus_uconst, 192, DW_OP_stack_value), !2540)
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 224, !dbg !2636
  %123 = load i16, ptr addrspace(271) %122, align 4, !dbg !2636
  %124 = icmp ne i16 %123, 0, !dbg !2649
  %125 = zext i1 %124 to i32, !dbg !2650
  %126 = add nuw nsw i32 %121, %125, !dbg !2650
    #dbg_value(i32 %126, !2536, !DIExpression(), !2540)
  %127 = add nuw nsw i32 %100, 5, !dbg !2651
    #dbg_value(i32 %127, !2535, !DIExpression(), !2540)
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 240, !dbg !2652
    #dbg_value(ptr addrspace(271) %128, !2533, !DIExpression(), !2540)
  %129 = icmp eq i32 %127, 40, !dbg !2653
  br i1 %129, label %130, label %98, !dbg !2654, !llvm.loop !2655

130:                                              ; preds = %98
  %131 = icmp eq i32 %126, 0, !dbg !2658
  br i1 %131, label %132, label %133, !dbg !2660

132:                                              ; preds = %130
  tail call void @BtlTask_SetDead(ptr noundef %0) #14, !dbg !2661
  br label %158, !dbg !2663

133:                                              ; preds = %130, %93
    #dbg_value(ptr addrspace(271) %94, !2533, !DIExpression(), !2540)
    #dbg_value(i32 0, !2535, !DIExpression(), !2540)
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 76
  br label %135, !dbg !2664

135:                                              ; preds = %133, %154
  %136 = phi ptr addrspace(271) [ %94, %133 ], [ %156, %154 ]
  %137 = phi i32 [ 0, %133 ], [ %155, %154 ]
    #dbg_value(ptr addrspace(271) %136, !2533, !DIExpression(), !2540)
    #dbg_value(i32 %137, !2535, !DIExpression(), !2540)
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 32, !dbg !2665
  %139 = load i16, ptr addrspace(271) %138, align 4, !dbg !2665
  %140 = icmp eq i16 %139, 0, !dbg !2669
  br i1 %140, label %154, label %141, !dbg !2670

141:                                              ; preds = %135
  %142 = addrspacecast ptr addrspace(271) %136 to ptr, !dbg !2671
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 16, !dbg !2673
  %144 = addrspacecast ptr addrspace(271) %143 to ptr, !dbg !2674
  tail call void @Vec3_Add(ptr noundef %142, ptr noundef %142, ptr noundef %144) #14, !dbg !2675
  %145 = load float, ptr addrspace(271) %134, align 4, !dbg !2676
  %146 = load float, ptr addrspace(271) %143, align 4, !dbg !2677
  %147 = fmul float %145, %146, !dbg !2678
  store float %147, ptr addrspace(271) %143, align 4, !dbg !2679
  %148 = load float, ptr addrspace(271) %134, align 4, !dbg !2680
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 24, !dbg !2681
  %150 = load float, ptr addrspace(271) %149, align 4, !dbg !2682
  %151 = fmul float %148, %150, !dbg !2683
  store float %151, ptr addrspace(271) %149, align 4, !dbg !2684
  %152 = load i16, ptr addrspace(271) %138, align 4, !dbg !2685
  %153 = add i16 %152, -1, !dbg !2686
  store i16 %153, ptr addrspace(271) %138, align 4, !dbg !2687
  br label %154, !dbg !2688

154:                                              ; preds = %135, %141
  %155 = add nuw nsw i32 %137, 1, !dbg !2689
    #dbg_value(i32 %155, !2535, !DIExpression(), !2540)
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 48, !dbg !2690
    #dbg_value(ptr addrspace(271) %156, !2533, !DIExpression(), !2540)
  %157 = icmp eq i32 %155, 40, !dbg !2691
  br i1 %157, label %158, label %135, !dbg !2692, !llvm.loop !2693

158:                                              ; preds = %154, %6, %132
  ret void, !dbg !2696
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @EftSmoke_GetPos(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #0 !dbg !2697 {
    #dbg_value(ptr %0, !2701, !DIExpression(), !2702)
  %2 = icmp eq ptr %0, null, !dbg !2703
  br i1 %2, label %17, label %3, !dbg !2705

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2706
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !2706
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2708
  %7 = icmp eq ptr addrspace(271) %6, addrspacecast (ptr @EftSmoke_Update to ptr addrspace(271)), !dbg !2709
  br i1 %7, label %8, label %17, !dbg !2710

8:                                                ; preds = %3
  %9 = load i8, ptr %0, align 4, !dbg !2711
  %10 = and i8 %9, 1, !dbg !2713
  %11 = icmp eq i8 %10, 0, !dbg !2714
  br i1 %11, label %12, label %17, !dbg !2715

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2716
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !2716
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16, !dbg !2717
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !2718
  br label %17, !dbg !2719

17:                                               ; preds = %8, %3, %1, %12
  %18 = phi ptr [ %16, %12 ], [ null, %1 ], [ null, %3 ], [ null, %8 ], !dbg !2702
  ret ptr %18, !dbg !2720
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSmoke_SetPos(ptr noundef readonly captures(address_is_null) %0, ptr noundef %1) local_unnamed_addr #2 !dbg !2721 {
    #dbg_value(ptr %0, !2725, !DIExpression(), !2727)
    #dbg_value(ptr %1, !2726, !DIExpression(), !2727)
  %3 = icmp eq ptr %0, null, !dbg !2728
  br i1 %3, label %18, label %4, !dbg !2730

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2731
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2731
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2732
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftSmoke_Update to ptr addrspace(271)), !dbg !2733
  br i1 %8, label %9, label %18, !dbg !2734

9:                                                ; preds = %4
  %10 = load i8, ptr %0, align 4, !dbg !2735
  %11 = and i8 %10, 1, !dbg !2736
  %12 = icmp eq i8 %11, 0, !dbg !2737
  br i1 %12, label %13, label %18, !dbg !2738

13:                                               ; preds = %9
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2739
  %15 = load ptr addrspace(271), ptr %14, align 4, !dbg !2739
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 16, !dbg !2741
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !2742
  tail call void @Vec4_Copy(ptr noundef %17, ptr noundef %1) #14, !dbg !2743
  br label %18, !dbg !2744

18:                                               ; preds = %13, %9, %4, %2
  ret void, !dbg !2745
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSmokeMgr_Init(ptr noundef %0) local_unnamed_addr #2 !dbg !2746 {
  %2 = alloca %struct.EftSmokeArg, align 16, !DIAssignID !2778
    #dbg_assign(i1 poison, !2749, !DIExpression(), !2778, ptr %2, !DIExpression(), !2779)
    #dbg_value(ptr %0, !2748, !DIExpression(), !2779)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !2780
  %3 = tail call i32 @BtlScene_GetStageData() #14, !dbg !2781
    #dbg_value(i32 %3, !2750, !DIExpression(), !2779)
  %4 = tail call i32 @BtlStage_GetFxResB() #14, !dbg !2782
    #dbg_value(i32 %4, !2751, !DIExpression(), !2779)
    #dbg_value(i64 144, !2768, !DIExpression(), !2783)
  %5 = tail call i32 @BtlPool_GetCurrent() #14, !dbg !2784
    #dbg_value(i32 %5, !2770, !DIExpression(), !2783)
  %6 = tail call ptr @BtlPool_Alloc(i32 noundef %5, i32 noundef 144) #14, !dbg !2785
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !2786
  store ptr addrspace(271) %7, ptr @gEftSmokeMgr, align 4, !dbg !2787
  %8 = tail call ptr @memset(ptr noundef %6, i32 noundef 0, i32 noundef 144) #14, !dbg !2788
  %9 = inttoptr i32 %3 to ptr addrspace(271), !dbg !2789
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !2789
  %11 = tail call ptr @BtlScene_GetPackEntry(ptr noundef %10, i32 noundef 18) #14, !dbg !2790
    #dbg_value(ptr %11, !2771, !DIExpression(), !2791)
  %12 = load ptr addrspace(271), ptr @gEftSmokeMgr, align 4, !dbg !2792
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 8, !dbg !2793
    #dbg_value(ptr addrspace(271) %13, !2773, !DIExpression(), !2791)
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !2794
  tail call void @EftTexSet_Load8(ptr noundef %14, ptr noundef %11) #14, !dbg !2795
    #dbg_value(i64 2032, !2774, !DIExpression(), !2796)
  %15 = tail call i32 @BtlStage_GetFxResA() #14, !dbg !2797
  %16 = add nsw i32 %15, %4, !dbg !2798
    #dbg_value(i32 %16, !2776, !DIExpression(), !2796)
    #dbg_value(ptr %0, !2777, !DIExpression(), !2796)
  %17 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef %16, i32 noundef 2032) #14, !dbg !2799
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !2800
  %19 = load ptr addrspace(271), ptr @gEftSmokeMgr, align 4, !dbg !2801
  store ptr addrspace(271) %18, ptr addrspace(271) %19, align 8, !dbg !2802
  %20 = tail call ptr @BtlStage_GetFxResB2() #14, !dbg !2803
  %21 = addrspacecast ptr %20 to ptr addrspace(271), !dbg !2804
    #dbg_value(ptr addrspace(271) %21, !2766, !DIExpression(), !2779)
  %22 = icmp ne ptr addrspace(271) %21, null, !dbg !2805
    #dbg_value(i32 0, !2767, !DIExpression(), !2779)
  %23 = icmp sgt i32 %4, 0
  %24 = select i1 %22, i1 %23, i1 false, !dbg !2807
  br i1 %24, label %25, label %98, !dbg !2807

25:                                               ; preds = %1
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %28 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %29 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %30 = getelementptr inbounds nuw i8, ptr %2, i64 20
  %31 = getelementptr inbounds nuw i8, ptr %2, i64 24
  %32 = getelementptr inbounds nuw i8, ptr %2, i64 28
  %33 = getelementptr inbounds nuw i8, ptr %2, i64 32
  %34 = getelementptr inbounds nuw i8, ptr %2, i64 36
  %35 = getelementptr inbounds nuw i8, ptr %2, i64 40
  %36 = getelementptr inbounds nuw i8, ptr %2, i64 44
  %37 = getelementptr inbounds nuw i8, ptr %2, i64 52
  %38 = getelementptr inbounds nuw i8, ptr %2, i64 48
  %39 = getelementptr inbounds nuw i8, ptr %2, i64 60
  %40 = getelementptr inbounds nuw i8, ptr %2, i64 64
  %41 = getelementptr inbounds nuw i8, ptr %2, i64 68
  %42 = getelementptr inbounds nuw i8, ptr %2, i64 72
  %43 = getelementptr inbounds nuw i8, ptr %2, i64 56
  br label %44, !dbg !2808

44:                                               ; preds = %25, %95
  %45 = phi i32 [ 0, %25 ], [ %96, %95 ]
    #dbg_value(i32 %45, !2767, !DIExpression(), !2779)
  %46 = getelementptr inbounds nuw %struct.EftSmokeSrc, ptr addrspace(271) %21, i32 %45, !dbg !2809
    #dbg_value(ptr addrspace(271) %46, !2752, !DIExpression(), !2779)
  %47 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 80) #14, !dbg !2812
  %48 = load float, ptr addrspace(271) %46, align 4, !dbg !2813
  store float %48, ptr %2, align 16, !dbg !2814, !DIAssignID !2815
    #dbg_assign(float %48, !2749, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2815, ptr %2, !DIExpression(), !2779)
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 4, !dbg !2816
  %50 = load float, ptr addrspace(271) %49, align 4, !dbg !2817
  store float %50, ptr %26, align 4, !dbg !2818, !DIAssignID !2819
    #dbg_assign(float %50, !2749, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2819, ptr %26, !DIExpression(), !2779)
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 8, !dbg !2820
  %52 = load float, ptr addrspace(271) %51, align 4, !dbg !2821
  store float %52, ptr %27, align 8, !dbg !2822, !DIAssignID !2823
    #dbg_assign(float %52, !2749, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2823, ptr %27, !DIExpression(), !2779)
  store float 1.000000e+00, ptr %28, align 4, !dbg !2824, !DIAssignID !2825
    #dbg_assign(float 1.000000e+00, !2749, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2825, ptr %28, !DIExpression(), !2779)
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 28, !dbg !2826
  %54 = load i8, ptr addrspace(271) %53, align 4, !dbg !2827
  %55 = uitofp i8 %54 to float, !dbg !2828
  store float %55, ptr %29, align 16, !dbg !2829, !DIAssignID !2830
    #dbg_assign(float %55, !2749, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2830, ptr %29, !DIExpression(), !2779)
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 29, !dbg !2831
  %57 = load i8, ptr addrspace(271) %56, align 1, !dbg !2832
  %58 = uitofp i8 %57 to float, !dbg !2833
  store float %58, ptr %30, align 4, !dbg !2834, !DIAssignID !2835
    #dbg_assign(float %58, !2749, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2835, ptr %30, !DIExpression(), !2779)
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 30, !dbg !2836
  %60 = load i8, ptr addrspace(271) %59, align 2, !dbg !2837
  %61 = uitofp i8 %60 to float, !dbg !2838
  store float %61, ptr %31, align 8, !dbg !2839, !DIAssignID !2840
    #dbg_assign(float %61, !2749, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2840, ptr %31, !DIExpression(), !2779)
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 31, !dbg !2841
  %63 = load i8, ptr addrspace(271) %62, align 1, !dbg !2842
  %64 = uitofp i8 %63 to float, !dbg !2843
  store float %64, ptr %32, align 4, !dbg !2844, !DIAssignID !2845
    #dbg_assign(float %64, !2749, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2845, ptr %32, !DIExpression(), !2779)
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 32, !dbg !2846
  %66 = load i8, ptr addrspace(271) %65, align 4, !dbg !2847
  %67 = uitofp i8 %66 to float, !dbg !2848
  store float %67, ptr %33, align 16, !dbg !2849, !DIAssignID !2850
    #dbg_assign(float %67, !2749, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2850, ptr %33, !DIExpression(), !2779)
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 33, !dbg !2851
  %69 = load i8, ptr addrspace(271) %68, align 1, !dbg !2852
  %70 = uitofp i8 %69 to float, !dbg !2853
  store float %70, ptr %34, align 4, !dbg !2854, !DIAssignID !2855
    #dbg_assign(float %70, !2749, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2855, ptr %34, !DIExpression(), !2779)
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 34, !dbg !2856
  %72 = load i8, ptr addrspace(271) %71, align 2, !dbg !2857
  %73 = uitofp i8 %72 to float, !dbg !2858
  store float %73, ptr %35, align 8, !dbg !2859, !DIAssignID !2860
    #dbg_assign(float %73, !2749, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2860, ptr %35, !DIExpression(), !2779)
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 35, !dbg !2861
  %75 = load i8, ptr addrspace(271) %74, align 1, !dbg !2862
  %76 = uitofp i8 %75 to float, !dbg !2863
  store float %76, ptr %36, align 4, !dbg !2864, !DIAssignID !2865
    #dbg_assign(float %76, !2749, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2865, ptr %36, !DIExpression(), !2779)
  store float %64, ptr %37, align 4, !dbg !2866, !DIAssignID !2867
    #dbg_assign(float %64, !2749, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2867, ptr %37, !DIExpression(), !2779)
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 16, !dbg !2868
  %78 = load float, ptr addrspace(271) %77, align 4, !dbg !2869
  store float %78, ptr %38, align 16, !dbg !2870, !DIAssignID !2871
    #dbg_assign(float %78, !2749, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2871, ptr %38, !DIExpression(), !2779)
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 12, !dbg !2872
  %80 = load float, ptr addrspace(271) %79, align 4, !dbg !2873
  store float %80, ptr %39, align 4, !dbg !2874, !DIAssignID !2875
    #dbg_assign(float %80, !2749, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2875, ptr %39, !DIExpression(), !2779)
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 24, !dbg !2876
  %82 = load i16, ptr addrspace(271) %81, align 4, !dbg !2877
  %83 = zext i16 %82 to i32, !dbg !2878
  store i32 %83, ptr %40, align 16, !dbg !2879, !DIAssignID !2880
    #dbg_assign(i32 %83, !2749, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !2880, ptr %40, !DIExpression(), !2779)
  store i32 30, ptr %41, align 4, !dbg !2881, !DIAssignID !2882
    #dbg_assign(i32 30, !2749, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !2882, ptr %41, !DIExpression(), !2779)
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 26, !dbg !2883
  %85 = load i16, ptr addrspace(271) %84, align 2, !dbg !2884
  %86 = zext i16 %85 to i32, !dbg !2885
  store i32 %86, ptr %42, align 8, !dbg !2886, !DIAssignID !2887
    #dbg_assign(i32 %86, !2749, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !2887, ptr %42, !DIExpression(), !2779)
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 20, !dbg !2888
  %88 = load float, ptr addrspace(271) %87, align 4, !dbg !2889
  store float %88, ptr %43, align 8, !dbg !2890, !DIAssignID !2891
    #dbg_assign(float %88, !2749, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2891, ptr %43, !DIExpression(), !2779)
    #dbg_value(ptr %2, !2492, !DIExpression(), !2892)
  %89 = load ptr addrspace(271), ptr @gEftSmokeMgr, align 4, !dbg !2894
  %90 = icmp eq ptr addrspace(271) %89, null, !dbg !2895
  br i1 %90, label %95, label %91, !dbg !2896

91:                                               ; preds = %44
  %92 = load ptr addrspace(271), ptr addrspace(271) %89, align 8, !dbg !2897
  %93 = addrspacecast ptr addrspace(271) %92 to ptr, !dbg !2898
  %94 = call ptr @BtlTaskList_AddTail(ptr noundef %93, ptr noundef nonnull @gEftSmokeClass, ptr noundef nonnull %2) #14, !dbg !2899
  br label %95, !dbg !2900

95:                                               ; preds = %44, %91
  %96 = add nuw nsw i32 %45, 1, !dbg !2901
    #dbg_value(i32 %96, !2767, !DIExpression(), !2779)
  %97 = icmp eq i32 %96, %4, !dbg !2902
  br i1 %97, label %98, label %44, !dbg !2903, !llvm.loop !2904

98:                                               ; preds = %95, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !2907
  ret void, !dbg !2908
}

; Function Attrs: noimplicitfloat
declare !dbg !2909 dso_local i32 @BtlStage_GetFxResB() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2910 dso_local void @EftTexSet_Load8(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2911 dso_local i32 @BtlStage_GetFxResA() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2912 dso_local ptr @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2915 dso_local ptr @BtlStage_GetFxResB2() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSmokeMgr_Term() local_unnamed_addr #2 !dbg !2919 {
  store ptr addrspace(271) null, ptr getelementptr inbounds nuw (i8, ptr @sStoryNimbusSmoke, i64 4), align 4, !dbg !2937
  store ptr addrspace(271) null, ptr @sStoryNimbusSmoke, align 4, !dbg !2940
  %1 = load ptr addrspace(271), ptr @gEftSmokeMgr, align 4, !dbg !2941
    #dbg_value(ptr addrspace(271) %1, !2921, !DIExpression(), !2942)
  %2 = tail call i32 @BtlPool_GetCurrent() #14, !dbg !2943
    #dbg_value(i32 %2, !2936, !DIExpression(), !2942)
  %3 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !2944
  tail call void @BtlPool_Free(i32 noundef %2, ptr noundef %3) #14, !dbg !2945
  store ptr addrspace(271) null, ptr @gEftSmokeMgr, align 4, !dbg !2946
  ret void, !dbg !2947
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_StoryNimbusSmokeReset() local_unnamed_addr #8 !dbg !2938 {
  store ptr addrspace(271) null, ptr getelementptr inbounds nuw (i8, ptr @sStoryNimbusSmoke, i64 4), align 4, !dbg !2948
  store ptr addrspace(271) null, ptr @sStoryNimbusSmoke, align 4, !dbg !2949
  ret void, !dbg !2950
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSmokeMgr_Update() local_unnamed_addr #2 !dbg !2951 {
  %1 = load ptr addrspace(271), ptr @gEftSmokeMgr, align 4, !dbg !2952
  %2 = load ptr addrspace(271), ptr addrspace(271) %1, align 8, !dbg !2954
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !2955
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !2955
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !2956
  br i1 %5, label %12, label %6, !dbg !2957

6:                                                ; preds = %0
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 40, !dbg !2958
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2960
  %9 = tail call i64 @EftVram_AddTex(ptr noundef %8, i32 noundef 1, i32 noundef 0) #14, !dbg !2961
  %10 = load ptr addrspace(271), ptr @gEftSmokeMgr, align 4, !dbg !2962
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 40, !dbg !2963
  store i64 %9, ptr addrspace(271) %11, align 8, !dbg !2964
  br label %12, !dbg !2965

12:                                               ; preds = %6, %0
  ret void, !dbg !2966
}

; Function Attrs: noimplicitfloat
declare !dbg !2967 dso_local i64 @EftVram_AddTex(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSmoke_Init(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #2 !dbg !2970 {
    #dbg_value(ptr %0, !2974, !DIExpression(), !2979)
    #dbg_value(ptr %1, !2975, !DIExpression(), !2979)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2980
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !2981
    #dbg_value(ptr addrspace(271) %4, !2976, !DIExpression(), !2979)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2982
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 2032) #14, !dbg !2983
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !2984
  %p32fix.1 = addrspacecast ptr addrspace(271) %7 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(80) %p32fix.1, ptr noundef nonnull align 16 dereferenceable(80) %1, i64 80, i1 false), !dbg !2985
  %8 = load ptr addrspace(271), ptr @gEftSmokeMgr, align 4, !dbg !2986
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 8, !dbg !2987
  store ptr addrspace(271) %9, ptr addrspace(271) %4, align 16, !dbg !2988
  %10 = tail call i32 @Port_Rand() #14, !dbg !2989
    #dbg_value(i32 %10, !2977, !DIExpression(DW_OP_constu, 30, DW_OP_mod, DW_OP_plus_uconst, 60, DW_OP_stack_value), !2979)
    #dbg_value(i32 0, !2978, !DIExpression(), !2979)
  %11 = srem i32 %10, 30, !dbg !2990
    #dbg_value(i32 %11, !2977, !DIExpression(DW_OP_plus_uconst, 60, DW_OP_stack_value), !2979)
  %12 = add nsw i32 %11, 59
  br label %13, !dbg !2991

13:                                               ; preds = %2, %13
  %14 = phi i32 [ %15, %13 ], [ 0, %2 ]
    #dbg_value(i32 %14, !2978, !DIExpression(), !2979)
  tail call void @EftSmoke_Update(ptr noundef nonnull %0) #15, !dbg !2992
  %15 = add nuw nsw i32 %14, 1, !dbg !2995
    #dbg_value(i32 %15, !2978, !DIExpression(), !2979)
  %16 = icmp eq i32 %14, %12, !dbg !2996
  br i1 %16, label %17, label %13, !dbg !2997, !llvm.loop !2998

17:                                               ; preds = %13
  ret void, !dbg !3000
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p0.i64(ptr addrspace(271) noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #9

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftSmoke_Term() local_unnamed_addr #7 !dbg !3001 {
  ret void, !dbg !3002
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftSmoke_Reset() local_unnamed_addr #7 !dbg !3003 {
  ret void, !dbg !3004
}

; Function Attrs: noimplicitfloat
declare !dbg !3005 dso_local i32 @BtlScene_IsTimeStopped() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3006 dso_local float @Rand_FloatRange(float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3009 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3010 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSmoke_Draw(ptr noundef readonly captures(address) %0) local_unnamed_addr #2 !dbg !3011 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !3053
    #dbg_assign(i1 poison, !3014, !DIExpression(), !3053, ptr %2, !DIExpression(), !3054)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !3055
    #dbg_assign(i1 poison, !3015, !DIExpression(), !3055, ptr %3, !DIExpression(), !3054)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !3056
    #dbg_assign(i1 poison, !3016, !DIExpression(), !3056, ptr %4, !DIExpression(), !3054)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !3057
    #dbg_assign(i1 poison, !3017, !DIExpression(), !3057, ptr %5, !DIExpression(), !3054)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !3058
    #dbg_assign(i1 poison, !3018, !DIExpression(), !3058, ptr %6, !DIExpression(), !3054)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !3059
    #dbg_assign(i1 poison, !3019, !DIExpression(), !3059, ptr %7, !DIExpression(), !3054)
    #dbg_value(ptr %0, !3013, !DIExpression(), !3054)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !3060
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !3061
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !3062
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !3063
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !3064
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #13, !dbg !3065
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3066
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !3067
    #dbg_value(ptr addrspace(271) %9, !3021, !DIExpression(), !3054)
    #dbg_value(i32 50, !3030, !DIExpression(), !3054)
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 16, !dbg !3068
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 32, !dbg !3069
    #dbg_value(ptr addrspace(271) %11, !3020, !DIExpression(), !3054)
  %12 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !3070
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 8, !dbg !3072
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !3072
  %15 = and i32 %14, 1, !dbg !3073
  %16 = icmp eq i32 %15, 0, !dbg !3074
  br i1 %16, label %17, label %155, !dbg !3075

17:                                               ; preds = %1
  %18 = tail call i32 @EftStage_IsDrawOn() #14, !dbg !3076
  %19 = icmp eq i32 %18, 0, !dbg !3078
  br i1 %19, label %20, label %28, !dbg !3079

20:                                               ; preds = %17
    #dbg_value(ptr %0, !2547, !DIExpression(), !3080)
  %21 = load ptr addrspace(271), ptr @sStoryNimbusSmoke, align 4, !dbg !3082
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !3082
  %23 = icmp ne ptr %0, %22, !dbg !3083
  %24 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @sStoryNimbusSmoke, i64 4), align 4, !dbg !3084
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !3084
  %26 = icmp ne ptr %0, %25, !dbg !3084
  %27 = select i1 %23, i1 %26, i1 false, !dbg !3085
  br i1 %27, label %155, label %28, !dbg !3086

28:                                               ; preds = %20, %17
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 112, !dbg !3087
    #dbg_value(ptr addrspace(271) %29, !3022, !DIExpression(), !3054)
  %30 = tail call float @EftStage_GetTintScale() #14, !dbg !3088
    #dbg_value(float %30, !3023, !DIExpression(), !3054)
    #dbg_value(float 1.000000e+00, !3025, !DIExpression(), !3054)
    #dbg_value(float 0.000000e+00, !3026, !DIExpression(), !3054)
  tail call void @Vu0Cur_Push() #14, !dbg !3089
  %31 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !3090
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 320, !dbg !3091
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !3092
  tail call void @Vu0Cur_LoadMtx(ptr noundef %33) #14, !dbg !3093
  call void @BtlStage_GetLightVecB(ptr noundef nonnull %3) #14, !dbg !3094
  call void @Vec3_Normalize(ptr noundef nonnull %3, ptr noundef nonnull %3) #14, !dbg !3095
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !3096
  %35 = load float, ptr addrspace(271) %34, align 16, !dbg !3097
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 20, !dbg !3098
  %37 = load float, ptr addrspace(271) %36, align 4, !dbg !3098
  %38 = fadd float %37, -5.000000e+01, !dbg !3099
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 24, !dbg !3100
  %40 = load float, ptr addrspace(271) %39, align 8, !dbg !3100
  call void @Vec4_Set(ptr noundef nonnull %2, float noundef %35, float noundef %38, float noundef %40, float noundef 1.000000e+00) #14, !dbg !3101
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 32, !dbg !3102
  %42 = load float, ptr addrspace(271) %41, align 16, !dbg !3103
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 36, !dbg !3104
  %44 = load float, ptr addrspace(271) %43, align 4, !dbg !3104
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 40, !dbg !3105
  %46 = load float, ptr addrspace(271) %45, align 8, !dbg !3105
  call void @Vec4_Set(ptr noundef nonnull %6, float noundef %42, float noundef %44, float noundef %46, float noundef 0.000000e+00) #14, !dbg !3106
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 48, !dbg !3107
  %48 = load float, ptr addrspace(271) %47, align 16, !dbg !3108
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 52, !dbg !3109
  %50 = load float, ptr addrspace(271) %49, align 4, !dbg !3109
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 56, !dbg !3110
  %52 = load float, ptr addrspace(271) %51, align 8, !dbg !3110
  call void @Vec4_Set(ptr noundef nonnull %5, float noundef %48, float noundef %50, float noundef %52, float noundef 0.000000e+00) #14, !dbg !3111
    #dbg_value(float 1.000000e+00, !3027, !DIExpression(), !3054)
    #dbg_value(float 0.000000e+00, !3028, !DIExpression(), !3054)
    #dbg_value(i32 0, !3031, !DIExpression(), !3054)
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 68
  %54 = getelementptr inbounds nuw i8, ptr %7, i64 4
  %55 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %56 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 64
  %58 = addrspacecast ptr addrspace(271) %11 to ptr
  br label %59, !dbg !3112

59:                                               ; preds = %28, %150
  %60 = phi ptr addrspace(271) [ %29, %28 ], [ %152, %150 ]
  %61 = phi i32 [ 0, %28 ], [ %151, %150 ]
    #dbg_value(ptr addrspace(271) %60, !3022, !DIExpression(), !3054)
    #dbg_value(i32 %61, !3031, !DIExpression(), !3054)
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 32, !dbg !3113
  %63 = load i16, ptr addrspace(271) %62, align 4, !dbg !3113
  %64 = icmp eq i16 %63, 0, !dbg !3114
  br i1 %64, label %150, label %65, !dbg !3115

65:                                               ; preds = %59
    #dbg_value(i16 %63, !3029, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3054)
  %66 = load float, ptr addrspace(271) %53, align 4, !dbg !3116
    #dbg_value(float %66, !3024, !DIExpression(), !3054)
  %67 = icmp ult i16 %63, 50, !dbg !3117
  br i1 %67, label %68, label %72, !dbg !3119

68:                                               ; preds = %65
  %69 = uitofp nneg i16 %63 to float, !dbg !3120
  %70 = fmul float %66, %69, !dbg !3122
  %71 = fdiv float %70, 5.000000e+01, !dbg !3123
    #dbg_value(float %71, !3024, !DIExpression(), !3054)
  br label %72, !dbg !3124

72:                                               ; preds = %68, %65
  %73 = phi float [ %71, %68 ], [ %66, %65 ], !dbg !3125
    #dbg_value(float %73, !3024, !DIExpression(), !3054)
  %74 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !3126
  call void @Vec3_Sub(ptr noundef nonnull %7, ptr noundef %74, ptr noundef nonnull %2) #14, !dbg !3127
  %75 = load float, ptr %54, align 4, !dbg !3128
  %76 = fmul float %75, 0x3FE9999980000000, !dbg !3129
  store float %76, ptr %54, align 4, !dbg !3130, !DIAssignID !3131
    #dbg_assign(float %76, !3019, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3131, ptr %54, !DIExpression(), !3054)
  call void @Vec3_Normalize(ptr noundef nonnull %7, ptr noundef nonnull %7) #14, !dbg !3132
  %77 = call float @Vec3_Dot(ptr noundef nonnull %7, ptr noundef nonnull %3) #14, !dbg !3133
    #dbg_value(float %77, !3032, !DIExpression(), !3134)
    #dbg_value(ptr %5, !3038, !DIExpression(), !3134)
    #dbg_value(ptr %4, !3039, !DIExpression(), !3134)
  call void @Vec3_Scale(ptr noundef nonnull %4, ptr noundef nonnull %5, float noundef %77) #14, !dbg !3135
  %78 = load float, ptr %4, align 4, !dbg !3136
  %79 = fcmp olt float %78, 0.000000e+00, !dbg !3138
  br i1 %79, label %80, label %81, !dbg !3139

80:                                               ; preds = %72
  store float 0.000000e+00, ptr %4, align 4, !dbg !3140, !DIAssignID !3142
    #dbg_assign(float 0.000000e+00, !3016, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3142, ptr %4, !DIExpression(), !3054)
  br label %81, !dbg !3143

81:                                               ; preds = %80, %72
  %82 = load float, ptr %55, align 4, !dbg !3144
  %83 = fcmp olt float %82, 0.000000e+00, !dbg !3146
  br i1 %83, label %84, label %85, !dbg !3147

84:                                               ; preds = %81
  store float 0.000000e+00, ptr %55, align 4, !dbg !3148, !DIAssignID !3150
    #dbg_assign(float 0.000000e+00, !3016, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3150, ptr %55, !DIExpression(), !3054)
  br label %85, !dbg !3151

85:                                               ; preds = %84, %81
  %86 = load float, ptr %56, align 4, !dbg !3152
  %87 = fcmp olt float %86, 0.000000e+00, !dbg !3154
  br i1 %87, label %88, label %89, !dbg !3155

88:                                               ; preds = %85
  store float 0.000000e+00, ptr %56, align 4, !dbg !3156, !DIAssignID !3158
    #dbg_assign(float 0.000000e+00, !3016, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3158, ptr %56, !DIExpression(), !3054)
  br label %89, !dbg !3159

89:                                               ; preds = %88, %85
  call void @Vec3_Add(ptr noundef nonnull %4, ptr noundef nonnull %4, ptr noundef nonnull %6) #14, !dbg !3160
  %90 = load float, ptr %4, align 4, !dbg !3161
  %91 = fcmp ogt float %90, 2.550000e+02, !dbg !3163
  br i1 %91, label %92, label %93, !dbg !3164

92:                                               ; preds = %89
  store float 2.550000e+02, ptr %4, align 4, !dbg !3165, !DIAssignID !3167
    #dbg_assign(float 2.550000e+02, !3016, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3167, ptr %4, !DIExpression(), !3054)
  br label %93, !dbg !3168

93:                                               ; preds = %92, %89
  %94 = phi float [ 2.550000e+02, %92 ], [ %90, %89 ]
  %95 = load float, ptr %55, align 4, !dbg !3169
  %96 = fcmp ogt float %95, 2.550000e+02, !dbg !3171
  br i1 %96, label %97, label %98, !dbg !3172

97:                                               ; preds = %93
  store float 2.550000e+02, ptr %55, align 4, !dbg !3173, !DIAssignID !3175
    #dbg_assign(float 2.550000e+02, !3016, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3175, ptr %55, !DIExpression(), !3054)
  br label %98, !dbg !3176

98:                                               ; preds = %97, %93
  %99 = phi float [ 2.550000e+02, %97 ], [ %95, %93 ]
  %100 = load float, ptr %56, align 4, !dbg !3177
  %101 = fcmp ogt float %100, 2.550000e+02, !dbg !3179
  br i1 %101, label %102, label %103, !dbg !3180

102:                                              ; preds = %98
  store float 2.550000e+02, ptr %56, align 4, !dbg !3181, !DIAssignID !3183
    #dbg_assign(float 2.550000e+02, !3016, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3183, ptr %56, !DIExpression(), !3054)
  br label %103, !dbg !3184

103:                                              ; preds = %102, %98
  %104 = phi float [ 2.550000e+02, %102 ], [ %100, %98 ]
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 12, !dbg !3185
  store float 1.000000e+00, ptr addrspace(271) %105, align 4, !dbg !3186
    #dbg_value(float %73, !3025, !DIExpression(), !3054)
    #dbg_value(float %73, !3026, !DIExpression(), !3054)
    #dbg_value(ptr addrspace(271) %11, !3040, !DIExpression(), !3187)
  %106 = load float, ptr addrspace(271) %57, align 16, !dbg !3188
  %107 = fmul float %106, 1.280000e+02, !dbg !3189
    #dbg_value(ptr %0, !2547, !DIExpression(), !3190)
  %108 = load ptr addrspace(271), ptr @sStoryNimbusSmoke, align 4, !dbg !3192
  %109 = addrspacecast ptr addrspace(271) %108 to ptr, !dbg !3192
  %110 = icmp ne ptr %0, %109, !dbg !3193
  %111 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @sStoryNimbusSmoke, i64 4), align 4, !dbg !3194
  %112 = addrspacecast ptr addrspace(271) %111 to ptr, !dbg !3194
  %113 = icmp ne ptr %0, %112, !dbg !3194
  %114 = select i1 %110, i1 %113, i1 false, !dbg !3195
  br i1 %114, label %137, label %115, !dbg !3196

115:                                              ; preds = %103
  %116 = uitofp i16 %63 to float, !dbg !3197
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 34, !dbg !3198
  %118 = load i8, ptr addrspace(271) %117, align 2, !dbg !3199
  %119 = icmp eq i8 %118, 0, !dbg !3200
  %120 = uitofp i8 %118 to float
  %121 = select i1 %119, float 1.000000e+00, float %120, !dbg !3201
  %122 = fdiv float %116, %121, !dbg !3202
  %123 = fsub float 1.000000e+00, %122, !dbg !3203
  %124 = fmul float %123, 0x3FF3333320000000, !dbg !3204
  %125 = fadd float %124, 0x3FE4CCCCC0000000, !dbg !3205
  %126 = fmul float %107, %125, !dbg !3206
    #dbg_value(float %126, !3042, !DIExpression(), !3187)
    #dbg_value(ptr %0, !2547, !DIExpression(), !3207)
  %127 = uitofp i16 %63 to float, !dbg !3209
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 34, !dbg !3210
  %129 = load i8, ptr addrspace(271) %128, align 2, !dbg !3211
  %130 = icmp eq i8 %129, 0, !dbg !3212
  %131 = uitofp i8 %129 to float
  %132 = select i1 %130, float 1.000000e+00, float %131, !dbg !3213
  %133 = fdiv float %127, %132, !dbg !3214
  %134 = fsub float 1.000000e+00, %133, !dbg !3215
  %135 = fmul float %134, 0x3FF3333320000000, !dbg !3216
  %136 = fadd float %135, 0x3FE4CCCCC0000000, !dbg !3217
  br label %137, !dbg !3218

137:                                              ; preds = %103, %115
  %138 = phi float [ %126, %115 ], [ %107, %103 ]
  %139 = phi float [ %136, %115 ], [ 1.000000e+00, %103 ], !dbg !3218
  %140 = fmul float %107, %139, !dbg !3219
    #dbg_value(float %140, !3043, !DIExpression(), !3187)
    #dbg_value(ptr addrspace(271) %60, !3044, !DIExpression(), !3187)
    #dbg_value(float 1.000000e+00, !3045, !DIExpression(), !3187)
    #dbg_value(float 1.000000e+00, !3046, !DIExpression(), !3187)
    #dbg_value(float 0.000000e+00, !3047, !DIExpression(), !3187)
    #dbg_value(float 0.000000e+00, !3048, !DIExpression(), !3187)
    #dbg_value(float %73, !3049, !DIExpression(), !3187)
  %141 = fmul float %30, %104, !dbg !3220
    #dbg_value(float %141, !3050, !DIExpression(), !3187)
  %142 = fmul float %30, %99, !dbg !3221
    #dbg_value(float %142, !3051, !DIExpression(), !3187)
  %143 = fmul float %30, %94, !dbg !3222
    #dbg_value(float %143, !3052, !DIExpression(), !3187)
  %144 = fptosi float %143 to i32, !dbg !3223
  %145 = fptosi float %142 to i32, !dbg !3224
  %146 = fptosi float %141 to i32, !dbg !3225
  %147 = fptosi float %73 to i32, !dbg !3226
  %148 = fptoui float %140 to i32, !dbg !3227
  %149 = fptoui float %138 to i32, !dbg !3228
  call void @EftSpr_DrawFlat(i32 noundef %144, i32 noundef %145, i32 noundef %146, i32 noundef %147, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, ptr noundef %74, i32 noundef %148, i32 noundef %149, i32 noundef 0, i32 noundef 0, ptr noundef %58) #14, !dbg !3229
  br label %150, !dbg !3230

150:                                              ; preds = %59, %137
  %151 = add nuw nsw i32 %61, 1, !dbg !3231
    #dbg_value(i32 %151, !3031, !DIExpression(), !3054)
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 48, !dbg !3232
    #dbg_value(ptr addrspace(271) %152, !3022, !DIExpression(), !3054)
  %153 = icmp eq i32 %151, 40, !dbg !3233
  br i1 %153, label %154, label %59, !dbg !3234, !llvm.loop !3235

154:                                              ; preds = %150
  call void @Vu0Cur_Pop() #14, !dbg !3238
  br label %155, !dbg !3239

155:                                              ; preds = %20, %1, %154
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #13, !dbg !3239
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !3239
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !3239
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !3239
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !3239
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !3239
  ret void, !dbg !3240
}

; Function Attrs: noimplicitfloat
declare !dbg !3241 dso_local i32 @EftStage_IsDrawOn() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3242 dso_local float @EftStage_GetTintScale() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3245 dso_local void @BtlStage_GetLightVecB(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3248 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3249 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3250 dso_local void @EftSpr_DrawFlat(i32 noundef, i32 noundef, i32 noundef, i32 noundef, float noundef, float noundef, float noundef, float noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBound_UpdateAngle(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #2 !dbg !3253 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !3275
    #dbg_assign(i1 poison, !3274, !DIExpression(), !3275, ptr %3, !DIExpression(), !3276)
    #dbg_value(ptr %0, !3272, !DIExpression(), !3276)
    #dbg_value(ptr %1, !3273, !DIExpression(), !3276)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !3277
  %4 = load i32, ptr %1, align 16, !dbg !3278
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !3279
  tail call void @BtlCharApi_GetNodePos(i32 noundef %4, i32 noundef 3, ptr noundef nonnull %5) #14, !dbg !3280
  call void @Vec3_Normalize(ptr noundef nonnull %3, ptr noundef nonnull %5) #14, !dbg !3281
  %6 = load float, ptr %3, align 4, !dbg !3282
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !3283
  %8 = load float, ptr %7, align 4, !dbg !3283
  %9 = call float @Port_atan2f(float noundef %6, float noundef %8) #14, !dbg !3284
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !3285
  store float %9, ptr %10, align 16, !dbg !3286
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !3287
  ret void, !dbg !3288
}

; Function Attrs: noimplicitfloat
declare !dbg !3289 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3292 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBound_BuildWall(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #2 !dbg !3295 {
  %3 = alloca %struct.anon, align 8, !DIAssignID !3333
    #dbg_assign(i1 poison, !3299, !DIExpression(), !3333, ptr %3, !DIExpression(), !3334)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !3335
    #dbg_assign(i1 poison, !3304, !DIExpression(), !3335, ptr %4, !DIExpression(), !3334)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !3336
    #dbg_assign(i1 poison, !3305, !DIExpression(), !3336, ptr %5, !DIExpression(), !3334)
  %6 = alloca %struct.EftBoundIdx, align 8, !DIAssignID !3337
    #dbg_assign(i1 poison, !3306, !DIExpression(), !3337, ptr %6, !DIExpression(), !3334)
    #dbg_value(ptr %0, !3297, !DIExpression(), !3334)
    #dbg_value(ptr %1, !3298, !DIExpression(), !3334)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !3338
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !3339
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !3340
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !3341
  %7 = load ptr addrspace(271), ptr @gEftBound, align 4, !dbg !3342
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 536, !dbg !3343
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 8, !dbg !3344
    #dbg_value(ptr addrspace(271) %9, !3307, !DIExpression(), !3334)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 540, !dbg !3345
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !3346
    #dbg_value(ptr addrspace(271) %11, !3310, !DIExpression(), !3334)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !3347
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !3348
    #dbg_value(ptr addrspace(271) %13, !3311, !DIExpression(), !3334)
    #dbg_value(ptr addrspace(271) null, !3317, !DIExpression(), !3334)
    #dbg_value(float 1.000000e+00, !3319, !DIExpression(), !3334)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !3349
  %15 = load float, ptr %14, align 16, !dbg !3349
  %16 = tail call float @Port_sinf(float noundef %15) #14, !dbg !3350
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3351
  %18 = load float, ptr %17, align 4, !dbg !3351
  %19 = fmul float %16, %18, !dbg !3352
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 48, !dbg !3353
  store float %19, ptr addrspace(271) %20, align 16, !dbg !3354
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !3355
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !3356
  %23 = load float, ptr %22, align 4, !dbg !3357
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 52, !dbg !3358
  store float %23, ptr addrspace(271) %24, align 4, !dbg !3359
  %25 = load float, ptr %14, align 16, !dbg !3360
  %26 = tail call float @Port_cosf(float noundef %25) #14, !dbg !3361
  %27 = load float, ptr %17, align 4, !dbg !3362
  %28 = fmul float %26, %27, !dbg !3363
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 56, !dbg !3364
  store float %28, ptr addrspace(271) %29, align 8, !dbg !3365
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 60, !dbg !3366
  store float 1.000000e+00, ptr addrspace(271) %30, align 4, !dbg !3367
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !3368
  call void @Vec3_Sub(ptr noundef nonnull %3, ptr noundef nonnull %31, ptr noundef nonnull %21) #14, !dbg !3369
  %32 = load float, ptr %3, align 8, !dbg !3370
  %33 = fmul float %32, %32, !dbg !3371
  %34 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !3372
  %35 = load float, ptr %34, align 8, !dbg !3372
  %36 = fmul float %35, %35, !dbg !3373
  %37 = fadd float %33, %36, !dbg !3374
  %38 = call float @Port_sqrtf(float noundef %37) #14, !dbg !3375
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 8, !dbg !3376
  store float %38, ptr addrspace(271) %39, align 8, !dbg !3377
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !3378
  %41 = load float, ptr %40, align 8, !dbg !3378
  %42 = fsub float %38, %41, !dbg !3379
  %43 = fcmp olt float %42, 0.000000e+00, !dbg !3380
  %44 = select i1 %43, float 0.000000e+00, float %42, !dbg !3382
  store float %44, ptr addrspace(271) %39, align 8, !dbg !3334
  %45 = load float, ptr addrspace(271) %9, align 4, !dbg !3383
  %46 = fsub float %45, %44, !dbg !3384
  %47 = fdiv float %46, %45, !dbg !3385
    #dbg_value(float %47, !3320, !DIExpression(), !3334)
  %48 = fcmp olt float %47, 0.000000e+00, !dbg !3386
  %49 = select i1 %48, float 0.000000e+00, float %47, !dbg !3388
    #dbg_value(float %49, !3320, !DIExpression(), !3334)
  %50 = call i32 @BtlScene_IsTimeStopped() #14, !dbg !3389
  %51 = icmp eq i32 %50, 0, !dbg !3391
  br i1 %51, label %52, label %76, !dbg !3392

52:                                               ; preds = %2
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 44, !dbg !3393
  %54 = load float, ptr addrspace(271) %53, align 4, !dbg !3393
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 28, !dbg !3395
  %56 = load float, ptr addrspace(271) %55, align 4, !dbg !3396
  %57 = fadd float %54, %56, !dbg !3397
  %58 = fcmp ogt float %57, 1.000000e+00, !dbg !3398
  %59 = fadd float %57, -1.000000e+00, !dbg !3400
  %60 = select i1 %58, float %59, float %57, !dbg !3400
  store float %60, ptr addrspace(271) %55, align 4, !dbg !3401
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 48, !dbg !3402
  %62 = load float, ptr addrspace(271) %61, align 4, !dbg !3402
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 32, !dbg !3403
  %64 = load float, ptr addrspace(271) %63, align 16, !dbg !3404
  %65 = fadd float %62, %64, !dbg !3405
  %66 = fcmp ogt float %65, 1.000000e+00, !dbg !3406
  %67 = fadd float %65, -1.000000e+00, !dbg !3408
  %68 = select i1 %66, float %67, float %65, !dbg !3408
  store float %68, ptr addrspace(271) %63, align 16, !dbg !3401
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 52, !dbg !3409
  %70 = load float, ptr addrspace(271) %69, align 4, !dbg !3409
  %71 = fmul float %70, 0x401921FB40000000, !dbg !3410
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 24, !dbg !3411
  %73 = load float, ptr addrspace(271) %72, align 8, !dbg !3412
  %74 = fadd float %73, %71, !dbg !3413
  store float %74, ptr addrspace(271) %72, align 8, !dbg !3414
  %75 = call float @EftMath_WrapAngle(float noundef %74) #14, !dbg !3415
  store float %75, ptr addrspace(271) %72, align 8, !dbg !3416
  br label %76, !dbg !3417

76:                                               ; preds = %52, %2
  %77 = load i32, ptr %1, align 16, !dbg !3418
  %78 = call i32 @BtlCharApi_IsInTechnique(i32 noundef %77) #14, !dbg !3420
  %79 = icmp eq i32 %78, 0, !dbg !3421
  br i1 %79, label %80, label %86, !dbg !3422

80:                                               ; preds = %76
  %81 = load i32, ptr %1, align 16, !dbg !3423
  %82 = call i32 @BtlCharApi_IsRushConnected(i32 noundef %81) #14, !dbg !3424
  %83 = icmp eq i32 %82, 0, !dbg !3425
    #dbg_value(float %49, !3320, !DIExpression(), !3334)
  %84 = fcmp ogt float %49, 0.000000e+00
  %85 = select i1 %83, i1 %84, i1 false, !dbg !3426
  br i1 %85, label %87, label %86, !dbg !3426

86:                                               ; preds = %80, %76
  store i32 0, ptr addrspace(271) %13, align 16, !dbg !3427
  br label %306, !dbg !3430

87:                                               ; preds = %80
  store i32 1, ptr addrspace(271) %13, align 16, !dbg !3431
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 28, !dbg !3432
  %89 = load float, ptr addrspace(271) %88, align 4, !dbg !3433
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 12, !dbg !3434
  store float %89, ptr addrspace(271) %90, align 4, !dbg !3435
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 16, !dbg !3436
  store float 6.000000e+00, ptr addrspace(271) %91, align 16, !dbg !3437
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 20, !dbg !3438
  store float 4.000000e+00, ptr addrspace(271) %92, align 4, !dbg !3439
  %93 = load float, ptr %22, align 4, !dbg !3440
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !3441
  %95 = load float, ptr addrspace(271) %94, align 4, !dbg !3441
  %96 = fmul float %95, 5.000000e-01, !dbg !3442
  %97 = fsub float %93, %96, !dbg !3443
    #dbg_value(float %97, !3321, !DIExpression(), !3334)
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 24, !dbg !3444
  %99 = load float, ptr addrspace(271) %98, align 8, !dbg !3444
  %100 = call float @Port_cosf(float noundef %99) #14, !dbg !3445
  %101 = call float @Port_fabsf(float noundef %100) #14, !dbg !3446
    #dbg_value(float %101, !3322, !DIExpression(), !3334)
    #dbg_value(i32 0, !3329, !DIExpression(), !3334)
  %102 = load float, ptr addrspace(271) %92, align 4, !dbg !3447
  %103 = fptosi float %102 to i32, !dbg !3449
  %104 = icmp sgt i32 %103, 0, !dbg !3450
  %105 = load float, ptr addrspace(271) %91, align 16, !dbg !3451
  br i1 %104, label %106, label %216, !dbg !3452

106:                                              ; preds = %87
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 64
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 28
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 32
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 32
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 36
  %112 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 24
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 20
  br label %117, !dbg !3452

117:                                              ; preds = %106, %210
  %118 = phi float [ %102, %106 ], [ %211, %210 ]
  %119 = phi float [ %105, %106 ], [ %212, %210 ], !dbg !3453
  %120 = phi i32 [ 0, %106 ], [ %213, %210 ]
    #dbg_value(i32 %120, !3329, !DIExpression(), !3334)
    #dbg_value(i32 0, !3328, !DIExpression(), !3334)
  %121 = fptosi float %119 to i32, !dbg !3456
  %122 = icmp sgt i32 %121, 0, !dbg !3457
  br i1 %122, label %123, label %210, !dbg !3458

123:                                              ; preds = %117
  %124 = uitofp nneg i32 %120 to float
  br label %125, !dbg !3458

125:                                              ; preds = %123, %188
  %126 = phi i32 [ %121, %123 ], [ %206, %188 ]
  %127 = phi float [ %119, %123 ], [ %205, %188 ]
  %128 = phi i32 [ 0, %123 ], [ %204, %188 ]
    #dbg_value(i32 %128, !3328, !DIExpression(), !3334)
  %129 = mul nsw i32 %126, %120, !dbg !3459
  %130 = getelementptr %struct.EftBoundVtx, ptr addrspace(271) %107, i32 %129, !dbg !3461
  %131 = getelementptr %struct.EftBoundVtx, ptr addrspace(271) %130, i32 %128, !dbg !3461
    #dbg_value(ptr addrspace(271) %131, !3312, !DIExpression(), !3334)
  %132 = load float, ptr %14, align 16, !dbg !3462
  %133 = load float, ptr addrspace(271) %90, align 4, !dbg !3463
  %134 = fmul float %133, 5.000000e-01, !dbg !3464
  %135 = fsub float %132, %134, !dbg !3465
  %136 = uitofp nneg i32 %128 to float, !dbg !3466
  %137 = fadd float %127, -1.000000e+00, !dbg !3467
  %138 = fdiv float %136, %137, !dbg !3468
  %139 = fmul float %138, %133, !dbg !3469
  %140 = fadd float %139, %135, !dbg !3470
    #dbg_value(float %140, !3323, !DIExpression(), !3334)
  %141 = call float @Port_sinf(float noundef %140) #14, !dbg !3471
  %142 = load float, ptr %17, align 4, !dbg !3472
  %143 = fmul float %141, %142, !dbg !3473
  store float %143, ptr addrspace(271) %131, align 16, !dbg !3474
  %144 = call float @Port_cosf(float noundef %140) #14, !dbg !3475
  %145 = load float, ptr %17, align 4, !dbg !3476
  %146 = fmul float %144, %145, !dbg !3477
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 8, !dbg !3478
  store float %146, ptr addrspace(271) %147, align 8, !dbg !3479
  %148 = load float, ptr addrspace(271) %92, align 4, !dbg !3480
  %149 = fadd float %148, -1.000000e+00, !dbg !3481
  %150 = fdiv float %124, %149, !dbg !3482
  %151 = load float, ptr addrspace(271) %94, align 4, !dbg !3483
  %152 = fmul float %151, %150, !dbg !3484
  %153 = fadd float %97, %152, !dbg !3485
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 4, !dbg !3486
  store float %153, ptr addrspace(271) %154, align 4, !dbg !3487
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 12, !dbg !3488
  store float 1.000000e+00, ptr addrspace(271) %155, align 4, !dbg !3489
  %156 = load float, ptr addrspace(271) %108, align 4, !dbg !3490
  %157 = load float, ptr addrspace(271) %109, align 4, !dbg !3491
  %158 = fdiv float %140, %157, !dbg !3492
  %159 = fadd float %156, %158, !dbg !3493
    #dbg_value(float %159, !3325, !DIExpression(), !3334)
  %160 = load float, ptr addrspace(271) %110, align 16, !dbg !3494
  %161 = load float, ptr addrspace(271) %111, align 4, !dbg !3495
  %162 = fdiv float %153, %161, !dbg !3496
  %163 = fadd float %160, %162, !dbg !3497
    #dbg_value(float %163, !3324, !DIExpression(), !3334)
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 32, !dbg !3498
  store float %159, ptr addrspace(271) %164, align 16, !dbg !3499
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 36, !dbg !3500
  store float %163, ptr addrspace(271) %165, align 4, !dbg !3501
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 40, !dbg !3502
  store float 1.000000e+00, ptr addrspace(271) %166, align 8, !dbg !3503
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 44, !dbg !3504
  store float 0.000000e+00, ptr addrspace(271) %167, align 4, !dbg !3505
  %168 = load float, ptr addrspace(271) %131, align 16, !dbg !3506
  %169 = load float, ptr addrspace(271) %20, align 16, !dbg !3507
  %170 = fsub float %168, %169, !dbg !3508
  store float %170, ptr %3, align 8, !dbg !3509, !DIAssignID !3510
    #dbg_assign(float %170, !3299, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3510, ptr %3, !DIExpression(), !3334)
  %171 = load float, ptr addrspace(271) %24, align 4, !dbg !3511
  %172 = fsub float %153, %171, !dbg !3512
  store float %172, ptr %112, align 4, !dbg !3513, !DIAssignID !3514
    #dbg_assign(float %172, !3299, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3514, ptr %112, !DIExpression(), !3334)
  %173 = load float, ptr addrspace(271) %29, align 8, !dbg !3515
  %174 = fsub float %146, %173, !dbg !3516
  store float %174, ptr %34, align 8, !dbg !3517, !DIAssignID !3518
    #dbg_assign(float %174, !3299, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3518, ptr %34, !DIExpression(), !3334)
  %175 = fmul float %170, %170, !dbg !3519
  %176 = fmul float %172, %172, !dbg !3520
  %177 = fadd float %175, %176, !dbg !3521
  %178 = fmul float %174, %174, !dbg !3522
  %179 = fadd float %177, %178, !dbg !3523
  %180 = call float @Port_sqrtf(float noundef %179) #14, !dbg !3524
    #dbg_value(float %180, !3327, !DIExpression(), !3334)
  %181 = load float, ptr addrspace(271) %113, align 4, !dbg !3525
  %182 = fsub float %181, %180, !dbg !3526
  %183 = fdiv float %182, %181, !dbg !3527
    #dbg_value(float %183, !3326, !DIExpression(), !3334)
  %184 = fcmp olt float %183, 0.000000e+00, !dbg !3528
  br i1 %184, label %188, label %185, !dbg !3530

185:                                              ; preds = %125
  %186 = fcmp ogt float %183, 1.000000e+00, !dbg !3531
  br i1 %186, label %187, label %188, !dbg !3533

187:                                              ; preds = %185
    #dbg_value(float 1.000000e+00, !3326, !DIExpression(), !3334)
  br label %188, !dbg !3534

188:                                              ; preds = %125, %185, %187
  %189 = phi float [ %183, %185 ], [ 1.000000e+00, %187 ], [ 0.000000e+00, %125 ], !dbg !3536
    #dbg_value(float %189, !3326, !DIExpression(), !3334)
  %190 = load float, ptr addrspace(271) %11, align 4, !dbg !3537
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 48, !dbg !3538
  store float %190, ptr addrspace(271) %191, align 16, !dbg !3539
  %192 = load float, ptr addrspace(271) %114, align 4, !dbg !3540
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 52, !dbg !3541
  store float %192, ptr addrspace(271) %193, align 4, !dbg !3542
  %194 = load float, ptr addrspace(271) %115, align 4, !dbg !3543
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 56, !dbg !3544
  store float %194, ptr addrspace(271) %195, align 8, !dbg !3545
  %196 = load float, ptr addrspace(271) %116, align 4, !dbg !3546
  %197 = fmul float %49, %196, !dbg !3547
  %198 = fmul float %189, %197, !dbg !3548
    #dbg_value(float %198, !3314, !DIExpression(), !3334)
  %199 = fmul float %101, %198, !dbg !3549
  %200 = fadd float %198, %199, !dbg !3550
    #dbg_value(float %200, !3314, !DIExpression(), !3334)
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 60, !dbg !3551
  %202 = fcmp ogt float %200, 2.550000e+02, !dbg !3552
  %203 = select i1 %202, float 2.550000e+02, float %200, !dbg !3554
  store float %203, ptr addrspace(271) %201, align 4, !dbg !3536
  %204 = add nuw nsw i32 %128, 1, !dbg !3555
    #dbg_value(i32 %204, !3328, !DIExpression(), !3334)
  %205 = load float, ptr addrspace(271) %91, align 16, !dbg !3453
  %206 = fptosi float %205 to i32, !dbg !3456
  %207 = icmp slt i32 %204, %206, !dbg !3556
  br i1 %207, label %125, label %208, !dbg !3557, !llvm.loop !3558

208:                                              ; preds = %188
  %209 = load float, ptr addrspace(271) %92, align 4, !dbg !3447
  br label %210, !dbg !3561

210:                                              ; preds = %208, %117
  %211 = phi float [ %209, %208 ], [ %118, %117 ], !dbg !3447
  %212 = phi float [ %205, %208 ], [ %119, %117 ]
  %213 = add nuw nsw i32 %120, 1, !dbg !3561
    #dbg_value(i32 %213, !3329, !DIExpression(), !3334)
  %214 = fptosi float %211 to i32, !dbg !3449
  %215 = icmp slt i32 %213, %214, !dbg !3562
  br i1 %215, label %117, label %216, !dbg !3563, !llvm.loop !3564

216:                                              ; preds = %210, %87
  %217 = phi float [ %105, %87 ], [ %212, %210 ], !dbg !3451
  %218 = phi i32 [ %103, %87 ], [ %214, %210 ], !dbg !3449
  %219 = fptosi float %217 to i32, !dbg !3567
  %220 = add i32 %219, 65535, !dbg !3568
  %221 = add i32 %218, 65535, !dbg !3569
  %222 = mul i32 %220, %221, !dbg !3570
  %223 = trunc i32 %222 to i16, !dbg !3571
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !3572
  store i16 %223, ptr addrspace(271) %224, align 4, !dbg !3573
  %225 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !3574
  %226 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !3575
  %227 = addrspacecast ptr %226 to ptr addrspace(271), !dbg !3576
    #dbg_value(ptr addrspace(271) %227, !3332, !DIExpression(), !3334)
  %228 = getelementptr inbounds i8, ptr addrspace(271) %227, i32 -4, !dbg !3577
  store i32 0, ptr addrspace(271) %228, align 4, !dbg !3578
  store i32 1, ptr addrspace(271) %227, align 4, !dbg !3579
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 4, !dbg !3580
  store i32 %219, ptr addrspace(271) %229, align 4, !dbg !3581
  %230 = add nsw i32 %219, 1, !dbg !3582
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 8, !dbg !3583
  store i32 %230, ptr addrspace(271) %231, align 4, !dbg !3584
    #dbg_value(i32 0, !3331, !DIExpression(), !3334)
    #dbg_value(i32 0, !3330, !DIExpression(), !3334)
  %232 = icmp sgt i16 %223, 0, !dbg !3585
  br i1 %232, label %233, label %306, !dbg !3587

233:                                              ; preds = %216
  %234 = addrspacecast ptr %225 to ptr addrspace(271)
  %235 = add nsw i32 %219, -1
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 4
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 8
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 12
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 4
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 8
  %241 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 12
  br label %242, !dbg !3587

242:                                              ; preds = %233, %268
  %243 = phi i32 [ 0, %233 ], [ %249, %268 ]
  %244 = phi i32 [ 0, %233 ], [ %271, %268 ]
    #dbg_value(i32 %243, !3331, !DIExpression(), !3334)
    #dbg_value(i32 %244, !3330, !DIExpression(), !3334)
  %245 = shl i32 %244, 5, !dbg !3588
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 %245, !dbg !3590
    #dbg_value(ptr addrspace(271) %246, !3316, !DIExpression(), !3334)
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 1600, !dbg !3591
    #dbg_value(ptr addrspace(271) %247, !3317, !DIExpression(), !3334)
  %p32fix.2 = addrspacecast ptr addrspace(271) %247 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %p32fix.2, ptr noundef nonnull align 8 dereferenceable(16) %225, i64 16, i1 false), !dbg !3592
  %248 = add nsw i32 %243, 1, !dbg !3593
  %249 = srem i32 %248, %235, !dbg !3594
    #dbg_value(i32 %249, !3331, !DIExpression(), !3334)
    #dbg_value(ptr addrspace(271) %234, !3332, !DIExpression(), !3334)
    #dbg_value(i32 0, !3329, !DIExpression(), !3334)
  %250 = icmp eq i32 %249, 0
  %251 = load i32, ptr addrspace(271) %234, align 4, !dbg !3595
  br i1 %250, label %260, label %252, !dbg !3599

252:                                              ; preds = %242
  %253 = add nsw i32 %251, 1, !dbg !3600
  store i32 %253, ptr addrspace(271) %234, align 4, !dbg !3595
    #dbg_value(i32 1, !3329, !DIExpression(), !3334)
    #dbg_value(ptr addrspace(271) %236, !3332, !DIExpression(), !3334)
  %254 = load i32, ptr addrspace(271) %236, align 4, !dbg !3602
  %255 = add nsw i32 %254, 1, !dbg !3603
  store i32 %255, ptr addrspace(271) %236, align 4, !dbg !3595
    #dbg_value(i32 2, !3329, !DIExpression(), !3334)
    #dbg_value(ptr addrspace(271) %237, !3332, !DIExpression(), !3334)
  %256 = load i32, ptr addrspace(271) %237, align 4, !dbg !3602
  %257 = add nsw i32 %256, 1, !dbg !3604
  store i32 %257, ptr addrspace(271) %237, align 4, !dbg !3595
    #dbg_value(i32 3, !3329, !DIExpression(), !3334)
    #dbg_value(ptr addrspace(271) %238, !3332, !DIExpression(), !3334)
  %258 = load i32, ptr addrspace(271) %238, align 4, !dbg !3602
  %259 = add nsw i32 %258, 1, !dbg !3605
  br label %268

260:                                              ; preds = %242
  %261 = add nsw i32 %251, 2, !dbg !3606
  store i32 %261, ptr addrspace(271) %234, align 4, !dbg !3595
    #dbg_value(i32 1, !3329, !DIExpression(), !3334)
    #dbg_value(ptr addrspace(271) %239, !3332, !DIExpression(), !3334)
  %262 = load i32, ptr addrspace(271) %239, align 4, !dbg !3608
  %263 = add nsw i32 %262, 2, !dbg !3609
  store i32 %263, ptr addrspace(271) %239, align 4, !dbg !3595
    #dbg_value(i32 2, !3329, !DIExpression(), !3334)
    #dbg_value(ptr addrspace(271) %240, !3332, !DIExpression(), !3334)
  %264 = load i32, ptr addrspace(271) %240, align 4, !dbg !3608
  %265 = add nsw i32 %264, 2, !dbg !3610
  store i32 %265, ptr addrspace(271) %240, align 4, !dbg !3595
    #dbg_value(i32 3, !3329, !DIExpression(), !3334)
    #dbg_value(ptr addrspace(271) %241, !3332, !DIExpression(), !3334)
  %266 = load i32, ptr addrspace(271) %241, align 4, !dbg !3608
  %267 = add nsw i32 %266, 2, !dbg !3611
  br label %268, !dbg !3612

268:                                              ; preds = %260, %252
  %269 = phi ptr addrspace(271) [ %238, %252 ], [ %241, %260 ]
  %270 = phi i32 [ %259, %252 ], [ %267, %260 ], !dbg !3595
  store i32 %270, ptr addrspace(271) %269, align 4, !dbg !3595
    #dbg_value(i32 4, !3329, !DIExpression(), !3334)
    #dbg_value(ptr addrspace(271) %269, !3332, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !3334)
  %271 = add nuw nsw i32 %244, 1, !dbg !3613
    #dbg_value(i32 %249, !3331, !DIExpression(), !3334)
    #dbg_value(i32 %271, !3330, !DIExpression(), !3334)
  %272 = load i16, ptr addrspace(271) %224, align 4, !dbg !3614
  %273 = sext i16 %272 to i32, !dbg !3615
  %274 = icmp slt i32 %271, %273, !dbg !3616
  br i1 %274, label %242, label %275, !dbg !3617, !llvm.loop !3618

275:                                              ; preds = %268
  %276 = icmp sgt i16 %272, 0, !dbg !3621
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 64, !dbg !3623
    #dbg_value(ptr addrspace(271) %277, !3312, !DIExpression(), !3334)
    #dbg_value(i32 0, !3328, !DIExpression(), !3334)
  br i1 %276, label %278, label %306, !dbg !3624

278:                                              ; preds = %275
  %279 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %280 = getelementptr inbounds nuw i8, ptr %6, i64 8
  br label %281, !dbg !3624

281:                                              ; preds = %278, %281
  %282 = phi i32 [ 0, %278 ], [ %302, %281 ]
    #dbg_value(i32 %282, !3328, !DIExpression(), !3334)
  %283 = shl i32 %282, 5, !dbg !3625
  %284 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 %283, !dbg !3627
    #dbg_value(ptr addrspace(271) %284, !3315, !DIExpression(), !3334)
  %285 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 1600, !dbg !3628
  %286 = addrspacecast ptr addrspace(271) %285 to ptr, !dbg !3629
  %287 = call ptr @memcpy(ptr noundef nonnull %6, ptr noundef %286, i32 noundef 12) #14, !dbg !3630
  %288 = load i32, ptr %279, align 4, !dbg !3631
  %289 = getelementptr inbounds %struct.EftBoundVtx, ptr addrspace(271) %277, i32 %288, !dbg !3632
  %290 = addrspacecast ptr addrspace(271) %289 to ptr, !dbg !3633
  %291 = load i32, ptr %6, align 8, !dbg !3634
  %292 = getelementptr inbounds %struct.EftBoundVtx, ptr addrspace(271) %277, i32 %291, !dbg !3635
  %293 = addrspacecast ptr addrspace(271) %292 to ptr, !dbg !3636
  call void @Vec3_Sub(ptr noundef nonnull %4, ptr noundef %290, ptr noundef %293) #14, !dbg !3637
  %294 = load i32, ptr %280, align 8, !dbg !3638
  %295 = getelementptr inbounds %struct.EftBoundVtx, ptr addrspace(271) %277, i32 %294, !dbg !3639
  %296 = addrspacecast ptr addrspace(271) %295 to ptr, !dbg !3640
  %297 = load i32, ptr %279, align 4, !dbg !3641
  %298 = getelementptr inbounds %struct.EftBoundVtx, ptr addrspace(271) %277, i32 %297, !dbg !3642
  %299 = addrspacecast ptr addrspace(271) %298 to ptr, !dbg !3643
  call void @Vec3_Sub(ptr noundef nonnull %5, ptr noundef %296, ptr noundef %299) #14, !dbg !3644
  %300 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 1616, !dbg !3645
  %301 = addrspacecast ptr addrspace(271) %300 to ptr, !dbg !3646
  call void @Vec3_Cross(ptr noundef %301, ptr noundef nonnull %5, ptr noundef nonnull %4) #14, !dbg !3647
  call void @Vec3_Normalize(ptr noundef %301, ptr noundef %301) #14, !dbg !3648
  %302 = add nuw nsw i32 %282, 1, !dbg !3649
    #dbg_value(i32 %302, !3328, !DIExpression(), !3334)
  %303 = load i16, ptr addrspace(271) %224, align 4, !dbg !3650
  %304 = sext i16 %303 to i32, !dbg !3651
  %305 = icmp slt i32 %302, %304, !dbg !3652
  br i1 %305, label %281, label %306, !dbg !3653, !llvm.loop !3654

306:                                              ; preds = %281, %216, %275, %86
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !3657
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !3657
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !3657
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !3657
  ret void, !dbg !3658
}

; Function Attrs: noimplicitfloat
declare !dbg !3659 dso_local float @Port_sinf(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3662 dso_local float @Port_cosf(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3663 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3664 dso_local float @EftMath_WrapAngle(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3667 dso_local i32 @BtlCharApi_IsInTechnique(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3670 dso_local i32 @BtlCharApi_IsRushConnected(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3671 dso_local float @Port_fabsf(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3672 dso_local ptr @memcpy(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBound_DrawTri(ptr dead_on_return readnone captures(none) %0, ptr dead_on_return noundef %1, ptr dead_on_return noundef %2, ptr dead_on_return noundef %3, ptr dead_on_return noundef %4, ptr dead_on_return noundef %5, ptr dead_on_return noundef %6, ptr dead_on_return noundef %7, ptr dead_on_return noundef %8, ptr dead_on_return noundef %9, i32 noundef %10, i64 noundef %11) local_unnamed_addr #2 !dbg !3677 {
  %13 = alloca [9 x %struct.EftClipVtx], align 16, !DIAssignID !3705
    #dbg_assign(i1 poison, !3693, !DIExpression(), !3705, ptr %13, !DIExpression(), !3706)
    #dbg_value(ptr poison, !3681, !DIExpression(DW_OP_deref), !3706)
    #dbg_value(ptr %1, !3682, !DIExpression(DW_OP_deref), !3706)
    #dbg_value(ptr %2, !3683, !DIExpression(DW_OP_deref), !3706)
    #dbg_value(ptr %3, !3684, !DIExpression(DW_OP_deref), !3706)
    #dbg_value(ptr %4, !3685, !DIExpression(DW_OP_deref), !3706)
    #dbg_value(ptr %5, !3686, !DIExpression(DW_OP_deref), !3706)
    #dbg_value(ptr %6, !3687, !DIExpression(DW_OP_deref), !3706)
    #dbg_value(ptr %7, !3688, !DIExpression(DW_OP_deref), !3706)
    #dbg_value(ptr %8, !3689, !DIExpression(DW_OP_deref), !3706)
    #dbg_value(ptr %9, !3690, !DIExpression(DW_OP_deref), !3706)
    #dbg_value(i32 %10, !3691, !DIExpression(), !3706)
    #dbg_value(i64 %11, !3692, !DIExpression(), !3706)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #13, !dbg !3707
  %14 = call ptr @memset(ptr noundef nonnull %13, i32 noundef 0, i32 noundef 432) #14, !dbg !3708
  call void @ClipVtx_Set(ptr noundef nonnull %13, ptr noundef %1, ptr noundef %4, ptr noundef %7) #14, !dbg !3709
  %15 = getelementptr inbounds nuw i8, ptr %13, i64 48, !dbg !3710
  call void @ClipVtx_Set(ptr noundef nonnull %15, ptr noundef %2, ptr noundef %5, ptr noundef %8) #14, !dbg !3711
  %16 = getelementptr inbounds nuw i8, ptr %13, i64 96, !dbg !3712
  call void @ClipVtx_Set(ptr noundef nonnull %16, ptr noundef %3, ptr noundef %6, ptr noundef %9) #14, !dbg !3713
  %17 = load float, ptr %4, align 16, !dbg !3714
  %18 = fptosi float %17 to i32, !dbg !3715
  %19 = sitofp i32 %18 to float, !dbg !3716
    #dbg_value(float %19, !3703, !DIExpression(), !3706)
  %20 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !3717
  %21 = load float, ptr %20, align 4, !dbg !3718
  %22 = fptosi float %21 to i32, !dbg !3719
  %23 = sitofp i32 %22 to float, !dbg !3720
    #dbg_value(float %23, !3704, !DIExpression(), !3706)
  %24 = getelementptr inbounds nuw i8, ptr %13, i64 16, !dbg !3721
  %25 = load float, ptr %24, align 16, !dbg !3722
  %26 = fsub float %25, %19, !dbg !3723
  store float %26, ptr %24, align 16, !dbg !3724, !DIAssignID !3725
    #dbg_assign(float %26, !3693, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !3725, ptr %24, !DIExpression(), !3706)
  %27 = getelementptr inbounds nuw i8, ptr %13, i64 64, !dbg !3726
  %28 = load float, ptr %27, align 16, !dbg !3727
  %29 = fsub float %28, %19, !dbg !3728
  store float %29, ptr %27, align 16, !dbg !3729, !DIAssignID !3730
    #dbg_assign(float %29, !3693, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !3730, ptr %27, !DIExpression(), !3706)
  %30 = getelementptr inbounds nuw i8, ptr %13, i64 112, !dbg !3731
  %31 = load float, ptr %30, align 16, !dbg !3732
  %32 = fsub float %31, %19, !dbg !3733
  store float %32, ptr %30, align 16, !dbg !3734, !DIAssignID !3735
    #dbg_assign(float %32, !3693, !DIExpression(DW_OP_LLVM_fragment, 896, 32), !3735, ptr %30, !DIExpression(), !3706)
  %33 = getelementptr inbounds nuw i8, ptr %13, i64 20, !dbg !3736
  %34 = load float, ptr %33, align 4, !dbg !3737
  %35 = fsub float %34, %23, !dbg !3738
  store float %35, ptr %33, align 4, !dbg !3739, !DIAssignID !3740
    #dbg_assign(float %35, !3693, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !3740, ptr %33, !DIExpression(), !3706)
  %36 = getelementptr inbounds nuw i8, ptr %13, i64 68, !dbg !3741
  %37 = load float, ptr %36, align 4, !dbg !3742
  %38 = fsub float %37, %23, !dbg !3743
  store float %38, ptr %36, align 4, !dbg !3744, !DIAssignID !3745
    #dbg_assign(float %38, !3693, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !3745, ptr %36, !DIExpression(), !3706)
  %39 = getelementptr inbounds nuw i8, ptr %13, i64 116, !dbg !3746
  %40 = load float, ptr %39, align 4, !dbg !3747
  %41 = fsub float %40, %23, !dbg !3748
  store float %41, ptr %39, align 4, !dbg !3749, !DIAssignID !3750
    #dbg_assign(float %41, !3693, !DIExpression(DW_OP_LLVM_fragment, 928, 32), !3750, ptr %39, !DIExpression(), !3706)
  call void @EftGfx_DrawPolyScaledZ(ptr noundef nonnull %13, i32 noundef %10, i32 noundef 1, i32 noundef 0, i32 noundef 0, i32 noundef 0, i64 noundef %11, float noundef 2.000000e+00) #14, !dbg !3751
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #13, !dbg !3752
  ret void, !dbg !3753
}

; Function Attrs: noimplicitfloat
declare !dbg !3754 dso_local void @ClipVtx_Set(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3759 dso_local void @EftGfx_DrawPolyScaledZ(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBound_DrawMeshCulled(ptr noundef %0) local_unnamed_addr #2 !dbg !3762 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !3787
    #dbg_assign(i1 poison, !3768, !DIExpression(), !3787, ptr %2, !DIExpression(), !3788)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !3789
    #dbg_assign(i1 poison, !3769, !DIExpression(), !3789, ptr %3, !DIExpression(), !3788)
  %4 = alloca %struct.EftVecArg, align 16
  %5 = alloca %struct.EftVecArg, align 16
  %6 = alloca %struct.EftVecArg, align 16
  %7 = alloca %struct.EftVecArg, align 16
  %8 = alloca %struct.EftVecArg, align 16
  %9 = alloca %struct.EftVecArg, align 16
  %10 = alloca %struct.EftVecArg, align 16
  %11 = alloca %struct.EftVecArg, align 16
  %12 = alloca %struct.EftVecArg, align 16
  %13 = alloca %struct.EftVecArg, align 16
  %14 = alloca %struct.EftVecArg, align 16
  %15 = alloca %struct.EftVecArg, align 16
  %16 = alloca %struct.EftVecArg, align 16
  %17 = alloca %struct.EftVecArg, align 16
  %18 = alloca %struct.EftVecArg, align 16
  %19 = alloca %struct.EftVecArg, align 16
  %20 = alloca %struct.EftVecArg, align 16
  %21 = alloca %struct.EftVecArg, align 16
    #dbg_value(ptr %0, !3767, !DIExpression(), !3788)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !3790
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !3791
  %22 = load ptr addrspace(271), ptr @gEftBound, align 4, !dbg !3792
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 536, !dbg !3793
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 8, !dbg !3794
    #dbg_value(ptr addrspace(271) %24, !3771, !DIExpression(), !3788)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 16, !dbg !3795
    #dbg_value(ptr addrspace(271) %25, !3772, !DIExpression(), !3788)
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !3796
  %27 = addrspacecast ptr %26 to ptr addrspace(271), !dbg !3797
    #dbg_value(ptr addrspace(271) %27, !3774, !DIExpression(), !3788)
  %28 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !3798
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 544, !dbg !3799
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !3800
  call void @Vec4_Copy(ptr noundef nonnull %2, ptr noundef %30) #14, !dbg !3801
  %31 = load i64, ptr addrspace(271) %25, align 8, !dbg !3802
    #dbg_value(i64 %31, !3777, !DIExpression(), !3803)
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 1600, !dbg !3804
    #dbg_value(ptr %32, !3779, !DIExpression(), !3803)
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3805
  %34 = load i16, ptr %33, align 4, !dbg !3806
    #dbg_value(i16 %34, !3781, !DIExpression(), !3803)
    #dbg_value(ptr addrspace(271) %27, !3782, !DIExpression(), !3803)
  %35 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !3807
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 544, !dbg !3808
    #dbg_value(ptr addrspace(271) %36, !3783, !DIExpression(), !3803)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 320, !dbg !3809
    #dbg_value(ptr addrspace(271) %37, !3784, !DIExpression(), !3803)
  %38 = call i32 @BtlScene_IsSecondView() #14, !dbg !3810
    #dbg_value(i32 %38, !3785, !DIExpression(), !3803)
    #dbg_value(ptr %0, !3786, !DIExpression(), !3803)
  %39 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !3811
  %40 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !3812
  %41 = sext i16 %34 to i32, !dbg !3813
  call void @Port_WallMesh(ptr noundef %0, i32 noundef %38, i32 noundef 1, ptr noundef %39, ptr noundef %40, ptr noundef nonnull %26, i32 noundef %41, ptr noundef nonnull %32, i64 noundef %31) #14, !dbg !3814
  call void @Vu0Cur_Push() #14, !dbg !3815
  %42 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !3816
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 320, !dbg !3817
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !3818
  call void @Vu0Cur_LoadMtx(ptr noundef %44) #14, !dbg !3819
    #dbg_value(i32 0, !3776, !DIExpression(), !3788)
  %45 = load i16, ptr %33, align 4, !dbg !3820
  %46 = icmp sgt i16 %45, 0, !dbg !3822
  br i1 %46, label %47, label %89, !dbg !3823

47:                                               ; preds = %1
  %48 = addrspacecast ptr %0 to ptr addrspace(271)
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 56
  br label %50, !dbg !3823

50:                                               ; preds = %47, %84
  %51 = phi i32 [ 0, %47 ], [ %85, %84 ]
    #dbg_value(i32 %51, !3776, !DIExpression(), !3788)
  %52 = shl i32 %51, 5, !dbg !3824
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 %52, !dbg !3826
    #dbg_value(ptr addrspace(271) %53, !3775, !DIExpression(), !3788)
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 1600, !dbg !3827
  %55 = load i32, ptr addrspace(271) %54, align 16, !dbg !3828
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 1604, !dbg !3828
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !3828
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 1608, !dbg !3828
  %59 = load i32, ptr addrspace(271) %58, align 8, !dbg !3828
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 1612, !dbg !3828
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !3828
    #dbg_value(i32 %55, !3770, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3788)
    #dbg_value(i32 %57, !3770, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3788)
    #dbg_value(i32 %59, !3770, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3788)
    #dbg_value(i32 %61, !3770, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3788)
  %62 = getelementptr inbounds %struct.EftBoundVtx, ptr addrspace(271) %27, i32 %57, !dbg !3829
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !3830
  call void @Vec3_Sub(ptr noundef nonnull %3, ptr noundef %63, ptr noundef nonnull %2) #14, !dbg !3831
  call void @Vec3_Normalize(ptr noundef nonnull %3, ptr noundef nonnull %3) #14, !dbg !3832
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 1616, !dbg !3833
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !3835
  %66 = call float @Vec3_Dot(ptr noundef %65, ptr noundef nonnull %3) #14, !dbg !3836
  %67 = fcmp olt float %66, 0.000000e+00, !dbg !3837
  br i1 %67, label %68, label %84, !dbg !3838

68:                                               ; preds = %50
  %69 = getelementptr inbounds %struct.EftBoundVtx, ptr addrspace(271) %27, i32 %55, !dbg !3839
  %70 = getelementptr inbounds %struct.EftBoundVtx, ptr addrspace(271) %27, i32 %59, !dbg !3841
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 32, !dbg !3842
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 32, !dbg !3843
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 32, !dbg !3844
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 48, !dbg !3845
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 48, !dbg !3846
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 48, !dbg !3847
  %77 = load i32, ptr addrspace(271) %49, align 4, !dbg !3848
  %78 = load i64, ptr addrspace(271) %25, align 8, !dbg !3849
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !3850
  %p32fix.3 = addrspacecast ptr addrspace(271) %69 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %4, ptr noundef align 16 dereferenceable(16) %p32fix.3, i64 16, i1 false), !dbg !3850
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !3850
  %p32fix.4 = addrspacecast ptr addrspace(271) %62 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %5, ptr noundef align 16 dereferenceable(16) %p32fix.4, i64 16, i1 false), !dbg !3850
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !3850
  %p32fix.5 = addrspacecast ptr addrspace(271) %70 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %6, ptr noundef align 16 dereferenceable(16) %p32fix.5, i64 16, i1 false), !dbg !3850
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #13, !dbg !3850
  %p32fix.6 = addrspacecast ptr addrspace(271) %71 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %7, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.6, i64 16, i1 false), !dbg !3850
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #13, !dbg !3850
  %p32fix.7 = addrspacecast ptr addrspace(271) %72 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %8, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.7, i64 16, i1 false), !dbg !3850
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #13, !dbg !3850
  %p32fix.8 = addrspacecast ptr addrspace(271) %73 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %9, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.8, i64 16, i1 false), !dbg !3850
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #13, !dbg !3850
  %p32fix.9 = addrspacecast ptr addrspace(271) %74 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %10, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.9, i64 16, i1 false), !dbg !3850
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #13, !dbg !3850
  %p32fix.10 = addrspacecast ptr addrspace(271) %75 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %11, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.10, i64 16, i1 false), !dbg !3850
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #13, !dbg !3850
  %p32fix.11 = addrspacecast ptr addrspace(271) %76 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %12, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.11, i64 16, i1 false), !dbg !3850
  call void @EftBound_DrawTri(ptr dead_on_return nonnull poison, ptr dead_on_return noundef nonnull %4, ptr dead_on_return noundef nonnull %5, ptr dead_on_return noundef nonnull %6, ptr dead_on_return noundef nonnull %7, ptr dead_on_return noundef nonnull %8, ptr dead_on_return noundef nonnull %9, ptr dead_on_return noundef nonnull %10, ptr dead_on_return noundef nonnull %11, ptr dead_on_return noundef nonnull %12, i32 noundef %77, i64 noundef %78) #15, !dbg !3850
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !3850
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !3850
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !3850
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #13, !dbg !3850
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #13, !dbg !3850
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #13, !dbg !3850
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #13, !dbg !3850
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #13, !dbg !3850
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #13, !dbg !3850
  %79 = getelementptr inbounds %struct.EftBoundVtx, ptr addrspace(271) %27, i32 %61, !dbg !3851
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 32, !dbg !3852
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 48, !dbg !3853
  %82 = load i32, ptr addrspace(271) %49, align 4, !dbg !3854
  %83 = load i64, ptr addrspace(271) %25, align 8, !dbg !3855
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #13, !dbg !3856
  %p32fix.12 = addrspacecast ptr addrspace(271) %70 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %13, ptr noundef align 16 dereferenceable(16) %p32fix.12, i64 16, i1 false), !dbg !3856
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #13, !dbg !3856
  %p32fix.13 = addrspacecast ptr addrspace(271) %62 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %14, ptr noundef align 16 dereferenceable(16) %p32fix.13, i64 16, i1 false), !dbg !3856
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #13, !dbg !3856
  %p32fix.14 = addrspacecast ptr addrspace(271) %79 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %15, ptr noundef align 16 dereferenceable(16) %p32fix.14, i64 16, i1 false), !dbg !3856
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #13, !dbg !3856
  %p32fix.15 = addrspacecast ptr addrspace(271) %73 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %16, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.15, i64 16, i1 false), !dbg !3856
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #13, !dbg !3856
  %p32fix.16 = addrspacecast ptr addrspace(271) %72 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %17, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.16, i64 16, i1 false), !dbg !3856
  call void @llvm.lifetime.start.p0(ptr nonnull %18) #13, !dbg !3856
  %p32fix.17 = addrspacecast ptr addrspace(271) %80 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %18, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.17, i64 16, i1 false), !dbg !3856
  call void @llvm.lifetime.start.p0(ptr nonnull %19) #13, !dbg !3856
  %p32fix.18 = addrspacecast ptr addrspace(271) %76 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %19, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.18, i64 16, i1 false), !dbg !3856
  call void @llvm.lifetime.start.p0(ptr nonnull %20) #13, !dbg !3856
  %p32fix.19 = addrspacecast ptr addrspace(271) %75 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %20, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.19, i64 16, i1 false), !dbg !3856
  call void @llvm.lifetime.start.p0(ptr nonnull %21) #13, !dbg !3856
  %p32fix.20 = addrspacecast ptr addrspace(271) %81 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %21, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.20, i64 16, i1 false), !dbg !3856
  call void @EftBound_DrawTri(ptr dead_on_return nonnull poison, ptr dead_on_return noundef nonnull %13, ptr dead_on_return noundef nonnull %14, ptr dead_on_return noundef nonnull %15, ptr dead_on_return noundef nonnull %16, ptr dead_on_return noundef nonnull %17, ptr dead_on_return noundef nonnull %18, ptr dead_on_return noundef nonnull %19, ptr dead_on_return noundef nonnull %20, ptr dead_on_return noundef nonnull %21, i32 noundef %82, i64 noundef %83) #15, !dbg !3856
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #13, !dbg !3856
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #13, !dbg !3856
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #13, !dbg !3856
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #13, !dbg !3856
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #13, !dbg !3856
  call void @llvm.lifetime.end.p0(ptr nonnull %18) #13, !dbg !3856
  call void @llvm.lifetime.end.p0(ptr nonnull %19) #13, !dbg !3856
  call void @llvm.lifetime.end.p0(ptr nonnull %20) #13, !dbg !3856
  call void @llvm.lifetime.end.p0(ptr nonnull %21) #13, !dbg !3856
  br label %84, !dbg !3857

84:                                               ; preds = %50, %68
  %85 = add nuw nsw i32 %51, 1, !dbg !3858
    #dbg_value(i32 %85, !3776, !DIExpression(), !3788)
  %86 = load i16, ptr %33, align 4, !dbg !3820
  %87 = sext i16 %86 to i32, !dbg !3859
  %88 = icmp slt i32 %85, %87, !dbg !3860
  br i1 %88, label %50, label %89, !dbg !3861, !llvm.loop !3862

89:                                               ; preds = %84, %1
  call void @Vu0Cur_Pop() #14, !dbg !3865
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !3866
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !3866
  ret void, !dbg !3867
}

; Function Attrs: noimplicitfloat
declare !dbg !3868 dso_local i32 @BtlScene_IsSecondView() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3869 dso_local void @Port_WallMesh(ptr noundef, i32 noundef, i32 noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef, ptr noundef, i64 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #9

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBound_DrawMesh(ptr noundef %0) local_unnamed_addr #2 !dbg !3873 {
  %2 = alloca %struct.EftVecArg, align 16
  %3 = alloca %struct.EftVecArg, align 16
  %4 = alloca %struct.EftVecArg, align 16
  %5 = alloca %struct.EftVecArg, align 16
  %6 = alloca %struct.EftVecArg, align 16
  %7 = alloca %struct.EftVecArg, align 16
  %8 = alloca %struct.EftVecArg, align 16
  %9 = alloca %struct.EftVecArg, align 16
  %10 = alloca %struct.EftVecArg, align 16
  %11 = alloca %struct.EftVecArg, align 16
  %12 = alloca %struct.EftVecArg, align 16
  %13 = alloca %struct.EftVecArg, align 16
  %14 = alloca %struct.EftVecArg, align 16
  %15 = alloca %struct.EftVecArg, align 16
  %16 = alloca %struct.EftVecArg, align 16
  %17 = alloca %struct.EftVecArg, align 16
  %18 = alloca %struct.EftVecArg, align 16
  %19 = alloca %struct.EftVecArg, align 16
    #dbg_value(ptr %0, !3875, !DIExpression(), !3890)
  %20 = load ptr addrspace(271), ptr @gEftBound, align 4, !dbg !3891
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 536, !dbg !3892
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 8, !dbg !3893
    #dbg_value(ptr addrspace(271) %22, !3877, !DIExpression(), !3890)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 16, !dbg !3894
    #dbg_value(ptr addrspace(271) %23, !3878, !DIExpression(), !3890)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !3895
  %25 = addrspacecast ptr %24 to ptr addrspace(271), !dbg !3896
    #dbg_value(ptr addrspace(271) %25, !3879, !DIExpression(), !3890)
  %26 = load i64, ptr addrspace(271) %23, align 8, !dbg !3897
    #dbg_value(i64 %26, !3881, !DIExpression(), !3898)
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 1600, !dbg !3899
    #dbg_value(ptr %27, !3883, !DIExpression(), !3898)
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3900
  %29 = load i16, ptr %28, align 4, !dbg !3901
    #dbg_value(i16 %29, !3884, !DIExpression(), !3898)
    #dbg_value(ptr addrspace(271) %25, !3885, !DIExpression(), !3898)
  %30 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !3902
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 544, !dbg !3903
    #dbg_value(ptr addrspace(271) %31, !3886, !DIExpression(), !3898)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 320, !dbg !3904
    #dbg_value(ptr addrspace(271) %32, !3887, !DIExpression(), !3898)
  %33 = tail call i32 @BtlScene_IsSecondView() #14, !dbg !3905
    #dbg_value(i32 %33, !3888, !DIExpression(), !3898)
    #dbg_value(ptr %0, !3889, !DIExpression(), !3898)
  %34 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !3906
  %35 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !3907
  %36 = sext i16 %29 to i32, !dbg !3908
  tail call void @Port_WallMesh(ptr noundef %0, i32 noundef %33, i32 noundef 0, ptr noundef %34, ptr noundef %35, ptr noundef nonnull %24, i32 noundef %36, ptr noundef nonnull %27, i64 noundef %26) #14, !dbg !3909
  tail call void @Vu0Cur_Push() #14, !dbg !3910
  %37 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !3911
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 320, !dbg !3912
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !3913
  tail call void @Vu0Cur_LoadMtx(ptr noundef %39) #14, !dbg !3914
    #dbg_value(i32 0, !3880, !DIExpression(), !3890)
  %40 = load i16, ptr %28, align 4, !dbg !3915
  %41 = icmp sgt i16 %40, 0, !dbg !3917
  br i1 %41, label %42, label %74, !dbg !3918

42:                                               ; preds = %1
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 56
  br label %44, !dbg !3918

44:                                               ; preds = %42, %44
  %45 = phi i64 [ 0, %42 ], [ %70, %44 ]
    #dbg_value(i64 %45, !3880, !DIExpression(), !3890)
  %46 = getelementptr inbounds nuw %struct.EftBoundQuad, ptr %27, i64 %45, !dbg !3919
  %47 = load i32, ptr %46, align 16, !dbg !3921
  %48 = getelementptr inbounds nuw i8, ptr %46, i64 4, !dbg !3921
  %49 = load i32, ptr %48, align 4, !dbg !3921
  %50 = getelementptr inbounds nuw i8, ptr %46, i64 8, !dbg !3921
  %51 = load i32, ptr %50, align 8, !dbg !3921
  %52 = getelementptr inbounds nuw i8, ptr %46, i64 12, !dbg !3921
  %53 = load i32, ptr %52, align 4, !dbg !3921
    #dbg_value(i32 %47, !3876, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3890)
    #dbg_value(i32 %49, !3876, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3890)
    #dbg_value(i32 %51, !3876, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3890)
    #dbg_value(i32 %53, !3876, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3890)
  %54 = getelementptr inbounds %struct.EftBoundVtx, ptr addrspace(271) %25, i32 %47, !dbg !3922
  %55 = getelementptr inbounds %struct.EftBoundVtx, ptr addrspace(271) %25, i32 %49, !dbg !3923
  %56 = getelementptr inbounds %struct.EftBoundVtx, ptr addrspace(271) %25, i32 %51, !dbg !3924
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 32, !dbg !3925
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 32, !dbg !3926
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 32, !dbg !3927
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 48, !dbg !3928
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 48, !dbg !3929
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 48, !dbg !3930
  %63 = load i32, ptr addrspace(271) %43, align 4, !dbg !3931
  %64 = load i64, ptr addrspace(271) %23, align 8, !dbg !3932
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !3933
  %p32fix.21 = addrspacecast ptr addrspace(271) %54 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %2, ptr noundef align 16 dereferenceable(16) %p32fix.21, i64 16, i1 false), !dbg !3933
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !3933
  %p32fix.22 = addrspacecast ptr addrspace(271) %55 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %3, ptr noundef align 16 dereferenceable(16) %p32fix.22, i64 16, i1 false), !dbg !3933
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !3933
  %p32fix.23 = addrspacecast ptr addrspace(271) %56 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %4, ptr noundef align 16 dereferenceable(16) %p32fix.23, i64 16, i1 false), !dbg !3933
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !3933
  %p32fix.24 = addrspacecast ptr addrspace(271) %57 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %5, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.24, i64 16, i1 false), !dbg !3933
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !3933
  %p32fix.25 = addrspacecast ptr addrspace(271) %58 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %6, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.25, i64 16, i1 false), !dbg !3933
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #13, !dbg !3933
  %p32fix.26 = addrspacecast ptr addrspace(271) %59 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %7, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.26, i64 16, i1 false), !dbg !3933
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #13, !dbg !3933
  %p32fix.27 = addrspacecast ptr addrspace(271) %60 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %8, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.27, i64 16, i1 false), !dbg !3933
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #13, !dbg !3933
  %p32fix.28 = addrspacecast ptr addrspace(271) %61 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %9, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.28, i64 16, i1 false), !dbg !3933
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #13, !dbg !3933
  %p32fix.29 = addrspacecast ptr addrspace(271) %62 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %10, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.29, i64 16, i1 false), !dbg !3933
  call void @EftBound_DrawTri(ptr dead_on_return nonnull poison, ptr dead_on_return noundef nonnull %2, ptr dead_on_return noundef nonnull %3, ptr dead_on_return noundef nonnull %4, ptr dead_on_return noundef nonnull %5, ptr dead_on_return noundef nonnull %6, ptr dead_on_return noundef nonnull %7, ptr dead_on_return noundef nonnull %8, ptr dead_on_return noundef nonnull %9, ptr dead_on_return noundef nonnull %10, i32 noundef %63, i64 noundef %64) #15, !dbg !3933
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !3933
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !3933
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !3933
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !3933
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !3933
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #13, !dbg !3933
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #13, !dbg !3933
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #13, !dbg !3933
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #13, !dbg !3933
  %65 = getelementptr inbounds %struct.EftBoundVtx, ptr addrspace(271) %25, i32 %53, !dbg !3934
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 32, !dbg !3935
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 48, !dbg !3936
  %68 = load i32, ptr addrspace(271) %43, align 4, !dbg !3937
  %69 = load i64, ptr addrspace(271) %23, align 8, !dbg !3938
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #13, !dbg !3939
  %p32fix.30 = addrspacecast ptr addrspace(271) %56 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %11, ptr noundef align 16 dereferenceable(16) %p32fix.30, i64 16, i1 false), !dbg !3939
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #13, !dbg !3939
  %p32fix.31 = addrspacecast ptr addrspace(271) %55 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %12, ptr noundef align 16 dereferenceable(16) %p32fix.31, i64 16, i1 false), !dbg !3939
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #13, !dbg !3939
  %p32fix.32 = addrspacecast ptr addrspace(271) %65 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %13, ptr noundef align 16 dereferenceable(16) %p32fix.32, i64 16, i1 false), !dbg !3939
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #13, !dbg !3939
  %p32fix.33 = addrspacecast ptr addrspace(271) %59 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %14, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.33, i64 16, i1 false), !dbg !3939
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #13, !dbg !3939
  %p32fix.34 = addrspacecast ptr addrspace(271) %58 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %15, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.34, i64 16, i1 false), !dbg !3939
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #13, !dbg !3939
  %p32fix.35 = addrspacecast ptr addrspace(271) %66 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %16, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.35, i64 16, i1 false), !dbg !3939
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #13, !dbg !3939
  %p32fix.36 = addrspacecast ptr addrspace(271) %62 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %17, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.36, i64 16, i1 false), !dbg !3939
  call void @llvm.lifetime.start.p0(ptr nonnull %18) #13, !dbg !3939
  %p32fix.37 = addrspacecast ptr addrspace(271) %61 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %18, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.37, i64 16, i1 false), !dbg !3939
  call void @llvm.lifetime.start.p0(ptr nonnull %19) #13, !dbg !3939
  %p32fix.38 = addrspacecast ptr addrspace(271) %67 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %19, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.38, i64 16, i1 false), !dbg !3939
  call void @EftBound_DrawTri(ptr dead_on_return nonnull poison, ptr dead_on_return noundef nonnull %11, ptr dead_on_return noundef nonnull %12, ptr dead_on_return noundef nonnull %13, ptr dead_on_return noundef nonnull %14, ptr dead_on_return noundef nonnull %15, ptr dead_on_return noundef nonnull %16, ptr dead_on_return noundef nonnull %17, ptr dead_on_return noundef nonnull %18, ptr dead_on_return noundef nonnull %19, i32 noundef %68, i64 noundef %69) #15, !dbg !3939
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #13, !dbg !3939
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #13, !dbg !3939
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #13, !dbg !3939
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #13, !dbg !3939
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #13, !dbg !3939
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #13, !dbg !3939
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #13, !dbg !3939
  call void @llvm.lifetime.end.p0(ptr nonnull %18) #13, !dbg !3939
  call void @llvm.lifetime.end.p0(ptr nonnull %19) #13, !dbg !3939
  %70 = add nuw nsw i64 %45, 1, !dbg !3940
    #dbg_value(i64 %70, !3880, !DIExpression(), !3890)
  %71 = load i16, ptr %28, align 4, !dbg !3915
  %72 = sext i16 %71 to i64, !dbg !3941
  %73 = icmp slt i64 %70, %72, !dbg !3941
  br i1 %73, label %44, label %74, !dbg !3942, !llvm.loop !3943

74:                                               ; preds = %44, %1
  call void @Vu0Cur_Pop() #14, !dbg !3946
  ret void, !dbg !3947
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #9

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBound_Init(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #2 !dbg !3948 {
    #dbg_value(ptr %0, !3952, !DIExpression(), !3958)
    #dbg_value(ptr %1, !3953, !DIExpression(), !3958)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3959
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !3960
    #dbg_value(ptr addrspace(271) %4, !3954, !DIExpression(), !3958)
  %5 = load ptr addrspace(271), ptr @gEftBound, align 4, !dbg !3961
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 536, !dbg !3962
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 8, !dbg !3963
    #dbg_value(ptr addrspace(271) %7, !3956, !DIExpression(), !3958)
  %8 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3964
  %9 = tail call ptr @memset(ptr noundef %8, i32 noundef 0, i32 noundef 4208) #14, !dbg !3965
  %10 = load i32, ptr %1, align 4, !dbg !3966
  store i32 %10, ptr addrspace(271) %4, align 16, !dbg !3967
  %11 = tail call float @BtlCharApi_GetHeight(i32 noundef %10) #14, !dbg !3968
  %12 = fdiv float %11, 0x4033599980000000, !dbg !3969
  %13 = fcmp olt float %12, 0x3FE6666660000000, !dbg !3970
  %14 = select i1 %13, float 0x3FE6666660000000, float %12, !dbg !3972
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !3973
  store float %14, ptr addrspace(271) %15, align 4, !dbg !3958
  %16 = load i32, ptr %1, align 4, !dbg !3974
  %17 = tail call float @BtlCharApi_GetRadius(i32 noundef %16) #14, !dbg !3975
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 24, !dbg !3976
  store float %17, ptr addrspace(271) %18, align 8, !dbg !3977
  %19 = tail call float @BtlStage_GetInnerRadius() #14, !dbg !3978
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !3979
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !3979
  %22 = fadd float %19, %21, !dbg !3980
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !3981
  store float %22, ptr addrspace(271) %23, align 4, !dbg !3982
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !3983
  %25 = load float, ptr addrspace(271) %24, align 4, !dbg !3983
  %26 = tail call float @BtlStage_GetTop() #14, !dbg !3984
  %27 = fsub float %25, %26, !dbg !3985
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !3986
  store float %27, ptr addrspace(271) %28, align 8, !dbg !3987
  %29 = tail call float @BtlStage_GetBottom() #14, !dbg !3988
    #dbg_value(float %29, !3957, !DIExpression(), !3958)
  %30 = load float, ptr addrspace(271) %28, align 8, !dbg !3989
  %31 = fsub float %29, %30, !dbg !3990
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !3991
  store float %31, ptr addrspace(271) %32, align 4, !dbg !3992
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !3993
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 76, !dbg !3994
  store float 0.000000e+00, ptr addrspace(271) %34, align 4, !dbg !3995
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !3996
  store float 0.000000e+00, ptr addrspace(271) %35, align 16, !dbg !3997
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 2128, !dbg !3998
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 2156, !dbg !3999
  store float 0.000000e+00, ptr addrspace(271) %37, align 4, !dbg !4000
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 2160, !dbg !4001
  store float 0.000000e+00, ptr addrspace(271) %38, align 16, !dbg !4002
  store i32 0, ptr addrspace(271) %33, align 16, !dbg !4003
  store i32 0, ptr addrspace(271) %36, align 16, !dbg !4004
  ret void, !dbg !4005
}

; Function Attrs: noimplicitfloat
declare !dbg !4006 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4009 dso_local float @BtlCharApi_GetRadius(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4010 dso_local float @BtlStage_GetInnerRadius() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4011 dso_local float @BtlStage_GetTop() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4012 dso_local float @BtlStage_GetBottom() local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftBound_Term() local_unnamed_addr #7 !dbg !4013 {
  ret void, !dbg !4014
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBound_Update(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !4015 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !4022
    #dbg_value(ptr %0, !4017, !DIExpression(), !4023)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4024
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !4025
    #dbg_value(ptr addrspace(271) %4, !4018, !DIExpression(), !4023)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !4026
    #dbg_assign(i1 poison, !3274, !DIExpression(), !4022, ptr %2, !DIExpression(), !4027)
    #dbg_value(ptr %5, !3272, !DIExpression(), !4027)
    #dbg_value(ptr %5, !3273, !DIExpression(), !4027)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !4029
  %6 = load i32, ptr %5, align 16, !dbg !4030
  %7 = getelementptr inbounds nuw i8, ptr %5, i64 32, !dbg !4031
  tail call void @BtlCharApi_GetNodePos(i32 noundef %6, i32 noundef 3, ptr noundef nonnull %7) #14, !dbg !4032
  call void @Vec3_Normalize(ptr noundef nonnull %2, ptr noundef nonnull %7) #14, !dbg !4033
  %8 = load float, ptr %2, align 4, !dbg !4034
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !4035
  %10 = load float, ptr %9, align 4, !dbg !4035
  %11 = call float @Port_atan2f(float noundef %8, float noundef %10) #14, !dbg !4036
  %12 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !4037
  store float %11, ptr %12, align 16, !dbg !4038
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !4039
  call void @EftBound_BuildWall(ptr noundef nonnull %5, ptr noundef nonnull %5) #15, !dbg !4040
  %13 = load ptr addrspace(271), ptr @gEftBound, align 4, !dbg !4041
  %14 = load i32, ptr addrspace(271) %13, align 8, !dbg !4043
  %15 = icmp eq i32 %14, 0, !dbg !4044
  br i1 %15, label %16, label %41, !dbg !4045

16:                                               ; preds = %1
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 16, !dbg !4046
    #dbg_value(ptr addrspace(271) %17, !4019, !DIExpression(), !4023)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !4048
  %19 = load i32, ptr addrspace(271) %18, align 16, !dbg !4050
  %20 = icmp eq i32 %19, 0, !dbg !4051
  br i1 %20, label %21, label %25, !dbg !4052

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 2128, !dbg !4053
  %23 = load i32, ptr addrspace(271) %22, align 16, !dbg !4054
  %24 = icmp eq i32 %23, 0, !dbg !4055
  br i1 %24, label %41, label %25, !dbg !4056

25:                                               ; preds = %21, %16
    #dbg_value(i32 0, !4021, !DIExpression(), !4023)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 528
    #dbg_value(i32 0, !4021, !DIExpression(), !4023)
  %27 = load i32, ptr addrspace(271) %26, align 8, !dbg !4057
  %28 = icmp sgt i32 %27, 0, !dbg !4060
  br i1 %28, label %29, label %39, !dbg !4061

29:                                               ; preds = %25, %29
  %30 = phi i32 [ %34, %29 ], [ 0, %25 ]
    #dbg_value(i32 %30, !4021, !DIExpression(), !4023)
  %31 = getelementptr inbounds nuw %struct.EftTexEntry, ptr addrspace(271) %17, i32 %30, !dbg !4062
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !4064
  %33 = call i64 @EftVram_AddTex(ptr noundef %32, i32 noundef 1, i32 noundef 0) #14, !dbg !4065
  store i64 %33, ptr addrspace(271) %31, align 8, !dbg !4066
  %34 = add nuw nsw i32 %30, 1, !dbg !4067
    #dbg_value(i32 %34, !4021, !DIExpression(), !4023)
  %35 = load i32, ptr addrspace(271) %26, align 8, !dbg !4057
  %36 = icmp slt i32 %34, %35, !dbg !4068
  br i1 %36, label %29, label %37, !dbg !4069, !llvm.loop !4070

37:                                               ; preds = %29
  %38 = load ptr addrspace(271), ptr @gEftBound, align 4, !dbg !4073
  br label %39, !dbg !4073

39:                                               ; preds = %37, %25
  %40 = phi ptr addrspace(271) [ %38, %37 ], [ %13, %25 ], !dbg !4073
  store i32 1, ptr addrspace(271) %40, align 8, !dbg !4074
  br label %41, !dbg !4075

41:                                               ; preds = %21, %39, %1
  ret void, !dbg !4076
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBound_PostUpdate() local_unnamed_addr #2 !dbg !4077 {
  %1 = tail call i32 @BtlScene_IsTimeStopped() #14, !dbg !4078
  ret void, !dbg !4080
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftBound_Reset() local_unnamed_addr #7 !dbg !4081 {
  ret void, !dbg !4082
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBound_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !4083 {
    #dbg_value(ptr %0, !4085, !DIExpression(), !4087)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4088
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !4089
    #dbg_value(ptr addrspace(271) %3, !4086, !DIExpression(), !4087)
  %4 = tail call i32 @EftStage_IsDrawOn() #14, !dbg !4090
  %5 = icmp eq i32 %4, 0, !dbg !4092
  br i1 %5, label %40, label %6, !dbg !4093

6:                                                ; preds = %1
  %7 = load i32, ptr addrspace(271) %3, align 16, !dbg !4094
  %8 = tail call i32 @BtlCharApi_IsHidden(i32 noundef %7) #14, !dbg !4096
  %9 = icmp eq i32 %8, 0, !dbg !4097
  br i1 %9, label %10, label %40, !dbg !4098

10:                                               ; preds = %6
  %11 = load i32, ptr addrspace(271) %3, align 16, !dbg !4099
  %12 = tail call i32 @BtlCharApi_IsLockedOn(i32 noundef %11) #14, !dbg !4101
  %13 = icmp eq i32 %12, 0, !dbg !4102
  br i1 %13, label %23, label %14, !dbg !4103

14:                                               ; preds = %10
  %15 = load i32, ptr addrspace(271) %3, align 16, !dbg !4104
  %16 = tail call i32 @BtlCharApi_IsRushConnected(i32 noundef %15) #14, !dbg !4107
  %17 = icmp eq i32 %16, 0, !dbg !4108
  br i1 %17, label %18, label %40, !dbg !4109

18:                                               ; preds = %14
  %19 = load i32, ptr addrspace(271) %3, align 16, !dbg !4110
  %20 = tail call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %19) #14, !dbg !4112
  %21 = tail call i32 @BtlCharApi_IsRushConnected(i32 noundef %20) #14, !dbg !4113
  %22 = icmp eq i32 %21, 0, !dbg !4114
  br i1 %22, label %23, label %40, !dbg !4115

23:                                               ; preds = %18, %10
  %24 = load ptr addrspace(271), ptr @gEftBound, align 4, !dbg !4116
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 4, !dbg !4118
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !4118
  %27 = icmp eq i32 %26, 1, !dbg !4119
  br i1 %27, label %28, label %40, !dbg !4120

28:                                               ; preds = %23
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !4121
  %30 = load i32, ptr addrspace(271) %29, align 16, !dbg !4123
  %31 = icmp eq i32 %30, 0, !dbg !4124
  br i1 %31, label %34, label %32, !dbg !4125

32:                                               ; preds = %28
  %33 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !4126
  tail call void @EftBound_DrawMeshCulled(ptr noundef %33) #15, !dbg !4128
  br label %34, !dbg !4129

34:                                               ; preds = %32, %28
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2128, !dbg !4130
  %36 = load i32, ptr addrspace(271) %35, align 16, !dbg !4132
  %37 = icmp eq i32 %36, 0, !dbg !4133
  br i1 %37, label %40, label %38, !dbg !4134

38:                                               ; preds = %34
  %39 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !4135
  tail call void @EftBound_DrawMesh(ptr noundef %39) #15, !dbg !4137
  br label %40, !dbg !4138

40:                                               ; preds = %34, %38, %23, %18, %14, %6, %1
  ret void, !dbg !4139
}

; Function Attrs: noimplicitfloat
declare !dbg !4140 dso_local i32 @BtlCharApi_IsHidden(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4141 dso_local i32 @BtlCharApi_IsLockedOn(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4142 dso_local i32 @BtlCharApi_GetOpponentObjId(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBoundMgr_Init(ptr noundef %0) local_unnamed_addr #2 !dbg !4143 {
  %2 = alloca [4 x i32], align 16, !DIAssignID !4150
  %3 = alloca [4 x i32], align 16, !DIAssignID !4151
    #dbg_value(ptr %0, !4145, !DIExpression(), !4152)
  %4 = tail call i32 @BtlScene_GetStageData() #14, !dbg !4153
    #dbg_value(i32 %4, !4146, !DIExpression(), !4152)
    #dbg_value(i64 544, !4147, !DIExpression(), !4154)
  %5 = tail call i32 @BtlPool_GetCurrent() #14, !dbg !4155
    #dbg_value(i32 %5, !4149, !DIExpression(), !4154)
  %6 = tail call ptr @BtlPool_Alloc(i32 noundef %5, i32 noundef 544) #14, !dbg !4156
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !4157
  store ptr addrspace(271) %7, ptr @gEftBound, align 4, !dbg !4158
  %8 = tail call ptr @memset(ptr noundef %6, i32 noundef 0, i32 noundef 544) #14, !dbg !4159
  %9 = inttoptr i32 %4 to ptr addrspace(271), !dbg !4160
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !4160
  %11 = tail call ptr @BtlScene_GetPackEntry(ptr noundef %10, i32 noundef 21) #14, !dbg !4161
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !4162
  %13 = load ptr addrspace(271), ptr @gEftBound, align 4, !dbg !4163
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 12, !dbg !4164
  store ptr addrspace(271) %12, ptr addrspace(271) %14, align 4, !dbg !4165
  %15 = tail call ptr @BtlScene_GetPackEntry(ptr noundef %10, i32 noundef 23) #14, !dbg !4166
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !4167
  %17 = load ptr addrspace(271), ptr @gEftBound, align 4, !dbg !4168
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 536, !dbg !4169
  store ptr addrspace(271) %16, ptr addrspace(271) %18, align 8, !dbg !4170
  %19 = tail call ptr @BtlScene_GetPackEntry(ptr noundef %10, i32 noundef 22) #14, !dbg !4171
  %20 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !4172
  %21 = load ptr addrspace(271), ptr @gEftBound, align 4, !dbg !4173
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 540, !dbg !4174
  store ptr addrspace(271) %20, ptr addrspace(271) %22, align 4, !dbg !4175
  %23 = load ptr addrspace(271), ptr @gEftBound, align 4, !dbg !4176
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16, !dbg !4177
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !4178
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 12, !dbg !4179
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !4179
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !4180
  tail call void @EftTexSet_Load32(ptr noundef %25, ptr noundef %28) #14, !dbg !4181
  %29 = load ptr addrspace(271), ptr @gEftBound, align 4, !dbg !4182
  %30 = icmp eq ptr addrspace(271) %29, null, !dbg !4186
  br i1 %30, label %33, label %31, !dbg !4187

31:                                               ; preds = %1
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 4, !dbg !4188
  store i32 1, ptr addrspace(271) %32, align 4, !dbg !4190
  br label %33, !dbg !4191

33:                                               ; preds = %1, %31
  %34 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 2, i32 noundef 4208) #14, !dbg !4192
  %35 = addrspacecast ptr %34 to ptr addrspace(271), !dbg !4193
  store ptr addrspace(271) %35, ptr @gEftBoundList, align 4, !dbg !4194
    #dbg_assign(i1 poison, !4195, !DIExpression(), !4151, ptr %3, !DIExpression(), !4199)
    #dbg_value(i32 0, !4198, !DIExpression(), !4199)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !4201
  store i32 0, ptr %3, align 16, !dbg !4202, !DIAssignID !4203
    #dbg_assign(i32 0, !4195, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4203, ptr %3, !DIExpression(), !4199)
  %36 = call ptr @BtlTaskList_AddTail(ptr noundef %34, ptr noundef nonnull @gEftBoundClass, ptr noundef nonnull %3) #14, !dbg !4204
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !4205
    #dbg_assign(i1 poison, !4195, !DIExpression(), !4150, ptr %2, !DIExpression(), !4206)
    #dbg_value(i32 1, !4198, !DIExpression(), !4206)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !4208
  store i32 1, ptr %2, align 16, !dbg !4209, !DIAssignID !4210
    #dbg_assign(i32 1, !4195, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4210, ptr %2, !DIExpression(), !4206)
  %37 = load ptr addrspace(271), ptr @gEftBoundList, align 4, !dbg !4211
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !4211
  %39 = call ptr @BtlTaskList_AddTail(ptr noundef %38, ptr noundef nonnull @gEftBoundClass, ptr noundef nonnull %2) #14, !dbg !4212
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !4213
  ret void, !dbg !4214
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftBoundMgr_Enable() local_unnamed_addr #10 !dbg !4184 {
  %1 = load ptr addrspace(271), ptr @gEftBound, align 4, !dbg !4215
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !4216
  br i1 %2, label %5, label %3, !dbg !4217

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !4218
  store i32 1, ptr addrspace(271) %4, align 4, !dbg !4219
  br label %5, !dbg !4220

5:                                                ; preds = %3, %0
  ret void, !dbg !4221
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftBoundMgr_AddChar(i32 noundef %0) local_unnamed_addr #2 !dbg !4196 {
  %2 = alloca [4 x i32], align 16, !DIAssignID !4222
    #dbg_assign(i1 poison, !4195, !DIExpression(), !4222, ptr %2, !DIExpression(), !4223)
    #dbg_value(i32 %0, !4198, !DIExpression(), !4223)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !4224
  store i32 %0, ptr %2, align 16, !dbg !4225, !DIAssignID !4226
    #dbg_assign(i32 %0, !4195, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4226, ptr %2, !DIExpression(), !4223)
  %3 = load ptr addrspace(271), ptr @gEftBoundList, align 4, !dbg !4227
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !4227
  %5 = call ptr @BtlTaskList_AddTail(ptr noundef %4, ptr noundef nonnull @gEftBoundClass, ptr noundef nonnull %2) #14, !dbg !4228
  %6 = icmp ne ptr %5, null, !dbg !4229
  %7 = zext i1 %6 to i32, !dbg !4230
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !4231
  ret i32 %7, !dbg !4232
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBoundMgr_Term() local_unnamed_addr #2 !dbg !4233 {
  %1 = load ptr addrspace(271), ptr @gEftBoundList, align 4, !dbg !4249
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !4249
  tail call void @BtlTaskList_KillAll(ptr noundef %2) #14, !dbg !4250
  %3 = load ptr addrspace(271), ptr @gEftBound, align 4, !dbg !4251
    #dbg_value(ptr addrspace(271) %3, !4235, !DIExpression(), !4252)
  %4 = tail call i32 @BtlPool_GetCurrent() #14, !dbg !4253
    #dbg_value(i32 %4, !4248, !DIExpression(), !4252)
  %5 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !4254
  tail call void @BtlPool_Free(i32 noundef %4, ptr noundef %5) #14, !dbg !4255
  store ptr addrspace(271) null, ptr @gEftBound, align 4, !dbg !4256
  ret void, !dbg !4257
}

; Function Attrs: noimplicitfloat
declare !dbg !4258 dso_local void @BtlTaskList_KillAll(ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftBoundMgr_Update() local_unnamed_addr #10 !dbg !4259 {
  %1 = load ptr addrspace(271), ptr @gEftBound, align 4, !dbg !4260
  store i32 0, ptr addrspace(271) %1, align 8, !dbg !4261
  ret void, !dbg !4262
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftBoundMgr_Disable() local_unnamed_addr #10 !dbg !4263 {
  %1 = load ptr addrspace(271), ptr @gEftBound, align 4, !dbg !4264
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !4266
  br i1 %2, label %5, label %3, !dbg !4267

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !4268
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !4270
  br label %5, !dbg !4271

5:                                                ; preds = %3, %0
  ret void, !dbg !4272
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i64 0, 14712832) i64 @EftShot_AttrMaskFromBits(i64 noundef %0) local_unnamed_addr #7 !dbg !4273 {
    #dbg_value(i64 %0, !4277, !DIExpression(), !4279)
  %2 = shl i64 %0, 8, !dbg !4280
    #dbg_value(i64 %2, !4278, !DIExpression(DW_OP_constu, 512, DW_OP_and, DW_OP_stack_value), !4279)
    #dbg_value(i64 %2, !4278, !DIExpression(DW_OP_constu, 1536, DW_OP_and, DW_OP_stack_value), !4279)
    #dbg_value(i64 %2, !4278, !DIExpression(DW_OP_constu, 3584, DW_OP_and, DW_OP_stack_value), !4279)
    #dbg_value(i64 %2, !4278, !DIExpression(DW_OP_constu, 7680, DW_OP_and, DW_OP_stack_value), !4279)
    #dbg_value(i64 %2, !4278, !DIExpression(DW_OP_constu, 15872, DW_OP_and, DW_OP_stack_value), !4279)
  %3 = and i64 %2, 32256, !dbg !4281
    #dbg_value(i64 %3, !4278, !DIExpression(), !4279)
  %4 = shl i64 %0, 14, !dbg !4283
    #dbg_value(!DIArgList(i64 %3, i64 %4), !4278, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 2097152, DW_OP_and, DW_OP_or, DW_OP_stack_value), !4279)
    #dbg_value(!DIArgList(i64 %3, i64 %4), !4278, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 6291456, DW_OP_and, DW_OP_or, DW_OP_stack_value), !4279)
  %5 = and i64 %4, 14680064, !dbg !4285
  %6 = or disjoint i64 %3, %5, !dbg !4285
    #dbg_value(i64 %6, !4278, !DIExpression(), !4279)
  ret i64 %6, !dbg !4287
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftShot_TestBits(i32 noundef %0, i32 noundef %1) local_unnamed_addr #2 !dbg !4288 {
    #dbg_value(i32 %0, !4292, !DIExpression(), !4294)
    #dbg_value(i32 %1, !4293, !DIExpression(), !4294)
  %3 = tail call i32 @EftTechEvt_GetEvents(i32 noundef %0) #14, !dbg !4295
  %4 = and i32 %3, %1, !dbg !4296
  %5 = icmp ne i32 %4, 0, !dbg !4297
  %6 = zext i1 %5 to i32, !dbg !4298
  ret i32 %6, !dbg !4299
}

; Function Attrs: noimplicitfloat
declare !dbg !4300 dso_local i32 @EftTechEvt_GetEvents(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @EftShot_GetAttrValue(i32 noundef %0, i64 noundef %1) local_unnamed_addr #2 !dbg !4301 {
    #dbg_value(i32 %0, !4305, !DIExpression(), !4309)
    #dbg_value(i64 %1, !4306, !DIExpression(), !4309)
    #dbg_value(i64 %1, !4277, !DIExpression(), !4310)
  %3 = shl i64 %1, 8, !dbg !4312
    #dbg_value(i64 %3, !4278, !DIExpression(DW_OP_constu, 512, DW_OP_and, DW_OP_stack_value), !4310)
    #dbg_value(i64 %3, !4278, !DIExpression(DW_OP_constu, 1536, DW_OP_and, DW_OP_stack_value), !4310)
    #dbg_value(i64 %3, !4278, !DIExpression(DW_OP_constu, 3584, DW_OP_and, DW_OP_stack_value), !4310)
    #dbg_value(i64 %3, !4278, !DIExpression(DW_OP_constu, 7680, DW_OP_and, DW_OP_stack_value), !4310)
    #dbg_value(i64 %3, !4278, !DIExpression(DW_OP_constu, 15872, DW_OP_and, DW_OP_stack_value), !4310)
  %4 = and i64 %3, 32256, !dbg !4313
    #dbg_value(i64 %4, !4278, !DIExpression(), !4310)
  %5 = shl i64 %1, 14, !dbg !4314
    #dbg_value(!DIArgList(i64 %4, i64 %5), !4278, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 2097152, DW_OP_and, DW_OP_or, DW_OP_stack_value), !4310)
    #dbg_value(!DIArgList(i64 %4, i64 %5), !4278, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 6291456, DW_OP_and, DW_OP_or, DW_OP_stack_value), !4310)
  %6 = and i64 %5, 14680064, !dbg !4315
  %7 = or disjoint i64 %4, %6, !dbg !4315
    #dbg_value(i64 %7, !4278, !DIExpression(), !4310)
    #dbg_value(i64 %7, !4307, !DIExpression(), !4309)
  %8 = tail call i32 @BtlCharApi_ObjTestAttr(i32 noundef %0, i64 noundef %7) #14, !dbg !4316
    #dbg_value(i32 %8, !4308, !DIExpression(), !4309)
  %9 = icmp eq i32 %8, 0, !dbg !4317
  br i1 %9, label %12, label %10, !dbg !4319

10:                                               ; preds = %2
  %11 = tail call i32 @BtlCharApi_ObjGetAttrValue(i32 noundef %0, i64 noundef %7) #14, !dbg !4320
  br label %12, !dbg !4322

12:                                               ; preds = %2, %10
  %13 = phi i32 [ %11, %10 ], [ 0, %2 ], !dbg !4309
  ret i32 %13, !dbg !4323
}

; Function Attrs: noimplicitfloat
declare !dbg !4324 dso_local i32 @BtlCharApi_ObjTestAttr(i32 noundef, i64 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4325 dso_local i32 @BtlCharApi_ObjGetAttrValue(i32 noundef, i64 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @EftShot_GetAttrKind(i32 noundef %0, i64 noundef %1) local_unnamed_addr #2 !dbg !4326 {
    #dbg_value(i32 %0, !4328, !DIExpression(), !4333)
    #dbg_value(i64 %1, !4329, !DIExpression(), !4333)
    #dbg_value(i32 %0, !4334, !DIExpression(), !4360)
  %3 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !4362
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !4363
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !4363
  %6 = getelementptr inbounds %struct.EftShotChar, ptr addrspace(271) %5, i32 %0, !dbg !4364
    #dbg_value(ptr addrspace(271) %6, !4337, !DIExpression(), !4360)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1328, !dbg !4365
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !4366
    #dbg_value(i32 %8, !4330, !DIExpression(), !4333)
  %9 = icmp slt i32 %8, 0, !dbg !4367
  br i1 %9, label %48, label %10, !dbg !4369

10:                                               ; preds = %2
    #dbg_value(i32 %0, !4370, !DIExpression(), !4376)
    #dbg_value(i64 %1, !4373, !DIExpression(), !4376)
    #dbg_value(i32 %0, !4305, !DIExpression(), !4379)
    #dbg_value(i64 %1, !4306, !DIExpression(), !4379)
    #dbg_value(i64 %1, !4277, !DIExpression(), !4381)
  %11 = shl i64 %1, 8, !dbg !4383
    #dbg_value(i64 %11, !4278, !DIExpression(DW_OP_constu, 512, DW_OP_and, DW_OP_stack_value), !4381)
    #dbg_value(i64 %11, !4278, !DIExpression(DW_OP_constu, 1536, DW_OP_and, DW_OP_stack_value), !4381)
    #dbg_value(i64 %11, !4278, !DIExpression(DW_OP_constu, 3584, DW_OP_and, DW_OP_stack_value), !4381)
    #dbg_value(i64 %11, !4278, !DIExpression(DW_OP_constu, 7680, DW_OP_and, DW_OP_stack_value), !4381)
    #dbg_value(i64 %11, !4278, !DIExpression(DW_OP_constu, 15872, DW_OP_and, DW_OP_stack_value), !4381)
  %12 = and i64 %11, 32256, !dbg !4384
    #dbg_value(i64 %12, !4278, !DIExpression(), !4381)
  %13 = shl i64 %1, 14, !dbg !4385
    #dbg_value(!DIArgList(i64 %12, i64 %13), !4278, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 2097152, DW_OP_and, DW_OP_or, DW_OP_stack_value), !4381)
    #dbg_value(!DIArgList(i64 %12, i64 %13), !4278, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 6291456, DW_OP_and, DW_OP_or, DW_OP_stack_value), !4381)
  %14 = and i64 %13, 14680064, !dbg !4386
  %15 = or disjoint i64 %12, %14, !dbg !4386
    #dbg_value(i64 %15, !4278, !DIExpression(), !4381)
    #dbg_value(i64 %15, !4307, !DIExpression(), !4379)
  %16 = tail call i32 @BtlCharApi_ObjTestAttr(i32 noundef %0, i64 noundef %15) #14, !dbg !4387
    #dbg_value(i32 %16, !4308, !DIExpression(), !4379)
  %17 = icmp eq i32 %16, 0, !dbg !4388
  br i1 %17, label %20, label %18, !dbg !4389

18:                                               ; preds = %10
  %19 = tail call i32 @BtlCharApi_ObjGetAttrValue(i32 noundef %0, i64 noundef %15) #14, !dbg !4390
  br label %20, !dbg !4391

20:                                               ; preds = %10, %18
  %21 = phi i32 [ %19, %18 ], [ 0, %10 ], !dbg !4379
    #dbg_value(i32 %21, !4374, !DIExpression(), !4376)
    #dbg_value(i32 0, !4375, !DIExpression(), !4376)
  %22 = lshr i32 %21, 17, !dbg !4392
  %23 = and i32 %22, 1, !dbg !4392
    #dbg_value(i32 %23, !4375, !DIExpression(), !4376)
  %24 = lshr i32 %21, 16, !dbg !4394
  %25 = and i32 %24, 1, !dbg !4394
  %26 = add nuw nsw i32 %23, %25, !dbg !4394
    #dbg_value(i32 %26, !4375, !DIExpression(), !4376)
  %27 = lshr i32 %21, 18, !dbg !4396
  %28 = and i32 %27, 1, !dbg !4396
  %29 = add nuw nsw i32 %26, %28, !dbg !4396
    #dbg_value(i32 %29, !4375, !DIExpression(), !4376)
  %30 = icmp samesign ult i32 %29, 2, !dbg !4398
  br i1 %30, label %31, label %48, !dbg !4400

31:                                               ; preds = %20
    #dbg_value(i32 %0, !4401, !DIExpression(), !4407)
    #dbg_value(i32 %8, !4404, !DIExpression(), !4407)
  %32 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !4410
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 4, !dbg !4411
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !4411
  %35 = getelementptr inbounds %struct.EftShotChar, ptr addrspace(271) %34, i32 %0, !dbg !4412
    #dbg_value(ptr addrspace(271) %35, !4405, !DIExpression(), !4407)
  %36 = getelementptr inbounds nuw %struct.EftShotSlot, ptr addrspace(271) %35, i32 %8, !dbg !4413
    #dbg_value(ptr addrspace(271) %36, !4406, !DIExpression(), !4407)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 36, !dbg !4414
  %38 = load ptr addrspace(271), ptr addrspace(271) %37, align 4, !dbg !4414
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 60, !dbg !4416
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !4416
  %41 = and i32 %40, 8192, !dbg !4417
  %42 = icmp eq i32 %41, 0, !dbg !4417
  br i1 %42, label %43, label %48, !dbg !4418

43:                                               ; preds = %31
    #dbg_value(i64 %1, !4277, !DIExpression(), !4419)
    #dbg_value(i64 %11, !4278, !DIExpression(DW_OP_constu, 512, DW_OP_and, DW_OP_stack_value), !4419)
    #dbg_value(i64 %11, !4278, !DIExpression(DW_OP_constu, 1536, DW_OP_and, DW_OP_stack_value), !4419)
    #dbg_value(i64 %11, !4278, !DIExpression(DW_OP_constu, 3584, DW_OP_and, DW_OP_stack_value), !4419)
    #dbg_value(i64 %11, !4278, !DIExpression(DW_OP_constu, 7680, DW_OP_and, DW_OP_stack_value), !4419)
    #dbg_value(i64 %11, !4278, !DIExpression(DW_OP_constu, 15872, DW_OP_and, DW_OP_stack_value), !4419)
    #dbg_value(i64 %12, !4278, !DIExpression(), !4419)
    #dbg_value(!DIArgList(i64 %12, i64 %13), !4278, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 2097152, DW_OP_and, DW_OP_or, DW_OP_stack_value), !4419)
    #dbg_value(!DIArgList(i64 %12, i64 %13), !4278, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 6291456, DW_OP_and, DW_OP_or, DW_OP_stack_value), !4419)
    #dbg_value(i64 %15, !4278, !DIExpression(), !4419)
    #dbg_value(i64 %15, !4331, !DIExpression(), !4333)
  %44 = tail call i32 @BtlCharApi_ObjTestAttr(i32 noundef %0, i64 noundef %15) #14, !dbg !4421
    #dbg_value(i32 %44, !4332, !DIExpression(), !4333)
  %45 = icmp eq i32 %44, 0, !dbg !4422
  br i1 %45, label %48, label %46, !dbg !4424

46:                                               ; preds = %43
  %47 = tail call i32 @BtlCharApi_ObjGetAttrKind(i32 noundef %0, i64 noundef %15) #14, !dbg !4425
  br label %48, !dbg !4427

48:                                               ; preds = %43, %31, %20, %2, %46
  %49 = phi i32 [ 54, %31 ], [ 17, %2 ], [ 17, %20 ], [ %47, %46 ], [ 0, %43 ], !dbg !4333
  ret i32 %49, !dbg !4428
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @EftShot_GetCurSlot(i32 noundef %0) local_unnamed_addr #0 !dbg !4335 {
    #dbg_value(i32 %0, !4334, !DIExpression(), !4429)
  %2 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !4430
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !4431
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !4431
  %5 = getelementptr inbounds %struct.EftShotChar, ptr addrspace(271) %4, i32 %0, !dbg !4432
    #dbg_value(ptr addrspace(271) %5, !4337, !DIExpression(), !4429)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1328, !dbg !4433
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !4434
  ret i32 %7, !dbg !4435
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftShot_HasTwoAttrs(i32 noundef %0, i64 noundef %1) local_unnamed_addr #2 !dbg !4371 {
    #dbg_value(i32 %0, !4370, !DIExpression(), !4436)
    #dbg_value(i64 %1, !4373, !DIExpression(), !4436)
    #dbg_value(i32 %0, !4305, !DIExpression(), !4437)
    #dbg_value(i64 %1, !4306, !DIExpression(), !4437)
    #dbg_value(i64 %1, !4277, !DIExpression(), !4439)
  %3 = shl i64 %1, 8, !dbg !4441
    #dbg_value(i64 %3, !4278, !DIExpression(DW_OP_constu, 512, DW_OP_and, DW_OP_stack_value), !4439)
    #dbg_value(i64 %3, !4278, !DIExpression(DW_OP_constu, 1536, DW_OP_and, DW_OP_stack_value), !4439)
    #dbg_value(i64 %3, !4278, !DIExpression(DW_OP_constu, 3584, DW_OP_and, DW_OP_stack_value), !4439)
    #dbg_value(i64 %3, !4278, !DIExpression(DW_OP_constu, 7680, DW_OP_and, DW_OP_stack_value), !4439)
    #dbg_value(i64 %3, !4278, !DIExpression(DW_OP_constu, 15872, DW_OP_and, DW_OP_stack_value), !4439)
  %4 = and i64 %3, 32256, !dbg !4442
    #dbg_value(i64 %4, !4278, !DIExpression(), !4439)
  %5 = shl i64 %1, 14, !dbg !4443
    #dbg_value(!DIArgList(i64 %4, i64 %5), !4278, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 2097152, DW_OP_and, DW_OP_or, DW_OP_stack_value), !4439)
    #dbg_value(!DIArgList(i64 %4, i64 %5), !4278, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 6291456, DW_OP_and, DW_OP_or, DW_OP_stack_value), !4439)
  %6 = and i64 %5, 14680064, !dbg !4444
  %7 = or disjoint i64 %4, %6, !dbg !4444
    #dbg_value(i64 %7, !4278, !DIExpression(), !4439)
    #dbg_value(i64 %7, !4307, !DIExpression(), !4437)
  %8 = tail call i32 @BtlCharApi_ObjTestAttr(i32 noundef %0, i64 noundef %7) #14, !dbg !4445
    #dbg_value(i32 %8, !4308, !DIExpression(), !4437)
  %9 = icmp eq i32 %8, 0, !dbg !4446
  br i1 %9, label %12, label %10, !dbg !4447

10:                                               ; preds = %2
  %11 = tail call i32 @BtlCharApi_ObjGetAttrValue(i32 noundef %0, i64 noundef %7) #14, !dbg !4448
  br label %12, !dbg !4449

12:                                               ; preds = %2, %10
  %13 = phi i32 [ %11, %10 ], [ 0, %2 ], !dbg !4437
    #dbg_value(i32 %13, !4374, !DIExpression(), !4436)
    #dbg_value(i32 0, !4375, !DIExpression(), !4436)
  %14 = lshr i32 %13, 17, !dbg !4450
  %15 = and i32 %14, 1, !dbg !4450
    #dbg_value(i32 %15, !4375, !DIExpression(), !4436)
  %16 = lshr i32 %13, 16, !dbg !4451
  %17 = and i32 %16, 1, !dbg !4451
  %18 = add nuw nsw i32 %15, %17, !dbg !4451
    #dbg_value(i32 %18, !4375, !DIExpression(), !4436)
  %19 = lshr i32 %13, 18, !dbg !4452
  %20 = and i32 %19, 1, !dbg !4452
  %21 = add nuw nsw i32 %18, %20, !dbg !4452
    #dbg_value(i32 %21, !4375, !DIExpression(), !4436)
  %22 = icmp samesign ugt i32 %21, 1, !dbg !4453
  %23 = zext i1 %22 to i32, !dbg !4454
  ret i32 %23, !dbg !4455
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftShot_IsSlotFlag2000(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !4402 {
    #dbg_value(i32 %0, !4401, !DIExpression(), !4456)
    #dbg_value(i32 %1, !4404, !DIExpression(), !4456)
  %3 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !4457
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !4458
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !4458
  %6 = getelementptr inbounds %struct.EftShotChar, ptr addrspace(271) %5, i32 %0, !dbg !4459
    #dbg_value(ptr addrspace(271) %6, !4405, !DIExpression(), !4456)
  %7 = getelementptr inbounds %struct.EftShotSlot, ptr addrspace(271) %6, i32 %1, !dbg !4460
    #dbg_value(ptr addrspace(271) %7, !4406, !DIExpression(), !4456)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 36, !dbg !4461
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !4461
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 60, !dbg !4462
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !4462
  %12 = lshr i32 %11, 13, !dbg !4456
  %13 = and i32 %12, 1, !dbg !4456
  ret i32 %13, !dbg !4463
}

; Function Attrs: noimplicitfloat
declare !dbg !4464 dso_local i32 @BtlCharApi_ObjGetAttrKind(i32 noundef, i64 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftShot_GetAttrPair(i32 noundef %0, i64 noundef %1, ptr noundef writeonly captures(none) initializes((0, 4)) %2, ptr noundef writeonly captures(none) initializes((0, 4)) %3) local_unnamed_addr #2 !dbg !4465 {
    #dbg_value(i32 %0, !4469, !DIExpression(), !4476)
    #dbg_value(i64 %1, !4470, !DIExpression(), !4476)
    #dbg_value(ptr %2, !4471, !DIExpression(), !4476)
    #dbg_value(ptr %3, !4472, !DIExpression(), !4476)
    #dbg_value(i32 %0, !4305, !DIExpression(), !4477)
    #dbg_value(i64 %1, !4306, !DIExpression(), !4477)
    #dbg_value(i64 %1, !4277, !DIExpression(), !4479)
  %5 = shl i64 %1, 8, !dbg !4481
    #dbg_value(i64 %5, !4278, !DIExpression(DW_OP_constu, 15872, DW_OP_and, DW_OP_stack_value), !4479)
  %6 = and i64 %5, 32256, !dbg !4482
    #dbg_value(i64 %6, !4278, !DIExpression(), !4479)
  %7 = shl i64 %1, 14, !dbg !4483
    #dbg_value(!DIArgList(i64 %6, i64 %7), !4278, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 6291456, DW_OP_and, DW_OP_or, DW_OP_stack_value), !4479)
  %8 = and i64 %7, 14680064, !dbg !4484
  %9 = or disjoint i64 %6, %8, !dbg !4484
    #dbg_value(i64 %9, !4278, !DIExpression(), !4479)
    #dbg_value(i64 %9, !4307, !DIExpression(), !4477)
  %10 = tail call i32 @BtlCharApi_ObjTestAttr(i32 noundef %0, i64 noundef %9) #14, !dbg !4485
    #dbg_value(i32 %10, !4308, !DIExpression(), !4477)
  %11 = icmp eq i32 %10, 0, !dbg !4486
  br i1 %11, label %12, label %13, !dbg !4487

12:                                               ; preds = %4
    #dbg_value(i32 0, !4473, !DIExpression(), !4476)
  store i32 17, ptr %2, align 4, !dbg !4488
  store i32 17, ptr %3, align 4, !dbg !4489
  br label %32, !dbg !4490

13:                                               ; preds = %4
  %14 = tail call i32 @BtlCharApi_ObjGetAttrValue(i32 noundef %0, i64 noundef %9) #14, !dbg !4492
    #dbg_value(i32 %14, !4473, !DIExpression(), !4476)
  store i32 17, ptr %2, align 4, !dbg !4493
  store i32 17, ptr %3, align 4, !dbg !4494
  %15 = and i32 %14, 458752, !dbg !4495
  %16 = icmp eq i32 %15, 0, !dbg !4496
  br i1 %16, label %32, label %17, !dbg !4497

17:                                               ; preds = %13
  %18 = and i32 %14, 131072, !dbg !4498
    #dbg_value(i32 %18, !4474, !DIExpression(), !4476)
  %19 = icmp eq i32 %18, 0, !dbg !4499
  br i1 %19, label %21, label %20, !dbg !4501

20:                                               ; preds = %17
  store i32 45, ptr %2, align 4, !dbg !4502
  br label %21, !dbg !4504

21:                                               ; preds = %20, %17
  %22 = and i32 %14, 65536, !dbg !4505
    #dbg_value(i32 %22, !4475, !DIExpression(), !4476)
  %23 = icmp eq i32 %22, 0, !dbg !4506
  br i1 %23, label %25, label %24, !dbg !4508

24:                                               ; preds = %21
  store i32 31, ptr %3, align 4, !dbg !4509
  br label %25, !dbg !4511

25:                                               ; preds = %24, %21
  %26 = and i32 %14, 262144, !dbg !4512
  %27 = icmp eq i32 %26, 0, !dbg !4514
  br i1 %27, label %32, label %28, !dbg !4515

28:                                               ; preds = %25
  br i1 %19, label %30, label %29, !dbg !4516

29:                                               ; preds = %28
  store i32 54, ptr %3, align 4, !dbg !4519
  br label %30, !dbg !4521

30:                                               ; preds = %29, %28
  br i1 %23, label %32, label %31, !dbg !4522

31:                                               ; preds = %30
  store i32 54, ptr %2, align 4, !dbg !4524
  br label %32, !dbg !4526

32:                                               ; preds = %12, %25, %31, %30, %13
  %33 = phi i32 [ 0, %13 ], [ 1, %30 ], [ 1, %31 ], [ 1, %25 ], [ 0, %12 ], !dbg !4476
  ret i32 %33, !dbg !4527
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShot_SetHeldFlagA8(i32 noundef %0) local_unnamed_addr #2 !dbg !4528 {
    #dbg_value(i32 %0, !4532, !DIExpression(), !4533)
  tail call void @BtlCharApi_SetHeldFlagA8(i32 noundef %0) #14, !dbg !4534
  ret void, !dbg !4535
}

; Function Attrs: noimplicitfloat
declare !dbg !4536 dso_local void @BtlCharApi_SetHeldFlagA8(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShot_SetHeldFlagA9(i32 noundef %0) local_unnamed_addr #2 !dbg !4537 {
    #dbg_value(i32 %0, !4539, !DIExpression(), !4540)
  tail call void @BtlCharApi_SetHeldFlagA9(i32 noundef %0) #14, !dbg !4541
  ret void, !dbg !4542
}

; Function Attrs: noimplicitfloat
declare !dbg !4543 dso_local void @BtlCharApi_SetHeldFlagA9(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShot_Request(ptr noundef %0) local_unnamed_addr #2 !dbg !4544 {
    #dbg_value(ptr %0, !4546, !DIExpression(), !4547)
  tail call void @EftShot_Start(ptr noundef %0) #14, !dbg !4548
  ret void, !dbg !4549
}

; Function Attrs: noimplicitfloat
declare !dbg !4550 dso_local void @EftShot_Start(ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftShot_Nop() local_unnamed_addr #7 !dbg !4551 {
  ret void, !dbg !4552
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftShot_SetCurSlot(i32 noundef %0, i32 noundef %1) local_unnamed_addr #5 !dbg !4553 {
    #dbg_value(i32 %0, !4557, !DIExpression(), !4560)
    #dbg_value(i32 %1, !4558, !DIExpression(), !4560)
  %3 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !4561
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !4562
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !4562
  %6 = getelementptr inbounds %struct.EftShotChar, ptr addrspace(271) %5, i32 %0, !dbg !4563
    #dbg_value(ptr addrspace(271) %6, !4559, !DIExpression(), !4560)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1328, !dbg !4564
  store i32 %1, ptr addrspace(271) %7, align 4, !dbg !4565
  ret void, !dbg !4566
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShot_PlayFireSound(i32 noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #2 !dbg !4567 {
    #dbg_value(i32 %0, !4572, !DIExpression(), !4575)
    #dbg_value(ptr %1, !4573, !DIExpression(), !4575)
    #dbg_value(i32 -1, !4574, !DIExpression(), !4575)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !4576
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !4576
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !4578
  %6 = load i8, ptr addrspace(271) %5, align 4, !dbg !4578
  %7 = icmp eq i8 %6, 0, !dbg !4579
  br i1 %7, label %8, label %30, !dbg !4580

8:                                                ; preds = %2
    #dbg_value(i32 %0, !4292, !DIExpression(), !4581)
    #dbg_value(i32 2, !4293, !DIExpression(), !4581)
  %9 = tail call i32 @EftTechEvt_GetEvents(i32 noundef %0) #14, !dbg !4585
  %10 = and i32 %9, 2, !dbg !4586
  %11 = icmp eq i32 %10, 0, !dbg !4586
  br i1 %11, label %17, label %12, !dbg !4587

12:                                               ; preds = %8
  %13 = load ptr addrspace(271), ptr %3, align 4, !dbg !4588
  %14 = load i16, ptr addrspace(271) %13, align 4, !dbg !4591
  %15 = icmp eq i16 %14, 39, !dbg !4592
  %16 = sext i1 %15 to i32, !dbg !4593
  br label %17, !dbg !4593

17:                                               ; preds = %12, %8
  %18 = phi i32 [ -1, %8 ], [ %16, %12 ], !dbg !4575
    #dbg_value(i32 %18, !4574, !DIExpression(), !4575)
    #dbg_value(i32 %0, !4292, !DIExpression(), !4594)
    #dbg_value(i32 4, !4293, !DIExpression(), !4594)
  %19 = tail call i32 @EftTechEvt_GetEvents(i32 noundef %0) #14, !dbg !4597
    #dbg_value(i32 poison, !4574, !DIExpression(), !4575)
  %20 = tail call i32 @BtlCharApi_ObjTestAttr(i32 noundef %0, i64 noundef 262144) #14, !dbg !4598
  %21 = icmp eq i32 %20, 0, !dbg !4600
  br i1 %21, label %22, label %27, !dbg !4601

22:                                               ; preds = %17
  %23 = and i32 %19, 4, !dbg !4602
  %24 = icmp eq i32 %23, 0, !dbg !4602
  %25 = select i1 %24, i32 %18, i32 1, !dbg !4603
    #dbg_value(i32 %25, !4574, !DIExpression(), !4575)
    #dbg_value(i32 %25, !4574, !DIExpression(), !4575)
  %26 = icmp sgt i32 %25, -1, !dbg !4604
  br i1 %26, label %27, label %30, !dbg !4606

27:                                               ; preds = %17, %22
  %28 = phi i32 [ %25, %22 ], [ 2, %17 ]
  %29 = tail call i32 @BtlCharApi_PlayTechniqueSound(i32 noundef %0, i32 noundef %28) #14, !dbg !4607
  br label %30, !dbg !4609

30:                                               ; preds = %2, %27, %22
  ret void, !dbg !4610
}

; Function Attrs: noimplicitfloat
declare !dbg !4611 dso_local i32 @BtlCharApi_PlayTechniqueSound(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotMgr_Init(ptr noundef %0) local_unnamed_addr #2 !dbg !4614 {
  %2 = alloca [2 x i32], align 4, !DIAssignID !4628
    #dbg_assign(i1 poison, !4617, !DIExpression(), !4628, ptr %2, !DIExpression(), !4629)
  %3 = alloca i32, align 4, !DIAssignID !4630
    #dbg_assign(i1 poison, !4626, !DIExpression(), !4630, ptr %3, !DIExpression(), !4631)
    #dbg_value(ptr %0, !4616, !DIExpression(), !4629)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !4632
  tail call void @BtlPool_SetCurrent(i32 noundef 3) #14, !dbg !4633
    #dbg_value(i64 12, !4620, !DIExpression(), !4634)
  %4 = tail call i32 @BtlPool_GetCurrent() #14, !dbg !4635
    #dbg_value(i32 %4, !4622, !DIExpression(), !4634)
  %5 = tail call ptr @BtlPool_Alloc(i32 noundef %4, i32 noundef 12) #14, !dbg !4636
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !4637
  store ptr addrspace(271) %6, ptr @gEftShot, align 4, !dbg !4638
  %7 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 12) #14, !dbg !4639
  %8 = tail call i32 @BtlScene_GetCharCount() #14, !dbg !4640
  %9 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !4641
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !4642
  store i32 %8, ptr addrspace(271) %10, align 4, !dbg !4643
  %11 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !4644
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !4645
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !4645
  %14 = mul i32 %13, 1344, !dbg !4646
    #dbg_value(i32 %14, !4618, !DIExpression(), !4629)
    #dbg_value(i32 %14, !4623, !DIExpression(), !4647)
  %15 = tail call i32 @BtlPool_GetCurrent() #14, !dbg !4648
    #dbg_value(i32 %15, !4625, !DIExpression(), !4647)
  %16 = tail call ptr @BtlPool_Alloc(i32 noundef %15, i32 noundef %14) #14, !dbg !4649
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !4650
  %18 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !4651
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !4652
  store ptr addrspace(271) %17, ptr addrspace(271) %19, align 4, !dbg !4653
  %20 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !4654
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !4655
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !4655
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !4654
  %24 = tail call ptr @memset(ptr noundef %23, i32 noundef 0, i32 noundef %14) #14, !dbg !4656
  %25 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !4657
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 8, !dbg !4658
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !4658
  %28 = add nsw i32 %27, 1, !dbg !4659
  %29 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef %28, i32 noundef 0) #14, !dbg !4660
  %30 = addrspacecast ptr %29 to ptr addrspace(271), !dbg !4661
  %31 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !4662
  store ptr addrspace(271) %30, ptr addrspace(271) %31, align 4, !dbg !4663
  %32 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !4664
  %33 = load ptr addrspace(271), ptr addrspace(271) %32, align 4, !dbg !4665
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !4664
  %35 = tail call ptr @BtlTaskList_AddTail(ptr noundef %34, ptr noundef nonnull @gEftTechEvtClass, ptr noundef null) #14, !dbg !4666
  store i32 0, ptr %2, align 4, !dbg !4667, !DIAssignID !4668
    #dbg_assign(i32 0, !4617, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4668, ptr %2, !DIExpression(), !4629)
  %36 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !4669
  store i32 1, ptr %36, align 4, !dbg !4670, !DIAssignID !4671
    #dbg_assign(i32 1, !4617, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4671, ptr %36, !DIExpression(), !4629)
  %37 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !4672
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 4, !dbg !4673
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !4674
    #dbg_value(ptr addrspace(271) %39, !4619, !DIExpression(), !4629)
  %40 = load ptr addrspace(271), ptr addrspace(271) %37, align 4, !dbg !4675
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !4676
  %42 = call ptr @BtlTaskList_AddTail(ptr noundef %41, ptr noundef nonnull @gEftShotCharClass, ptr noundef nonnull %2) #14, !dbg !4677
  %43 = addrspacecast ptr %42 to ptr addrspace(271), !dbg !4678
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 1324, !dbg !4679
  store ptr addrspace(271) %43, ptr addrspace(271) %44, align 4, !dbg !4680
  %45 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !4681
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 4, !dbg !4682
  %47 = load ptr addrspace(271), ptr addrspace(271) %46, align 4, !dbg !4682
    #dbg_value(ptr addrspace(271) %47, !4619, !DIExpression(DW_OP_plus_uconst, 1344, DW_OP_stack_value), !4629)
  %48 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !4683
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !4684
  %50 = call ptr @BtlTaskList_AddTail(ptr noundef %49, ptr noundef nonnull @gEftShotCharClass, ptr noundef nonnull %36) #14, !dbg !4685
  %51 = addrspacecast ptr %50 to ptr addrspace(271), !dbg !4686
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 2668, !dbg !4687
  store ptr addrspace(271) %51, ptr addrspace(271) %52, align 4, !dbg !4688
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !4689
    #dbg_assign(i32 2, !4626, !DIExpression(), !4690, ptr %3, !DIExpression(), !4631)
  store i32 2, ptr %3, align 4, !dbg !4691, !DIAssignID !4690
  %53 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !4692
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 8, !dbg !4694
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !4694
  %56 = icmp sgt i32 %55, 2, !dbg !4695
  br i1 %56, label %57, label %74, !dbg !4696

57:                                               ; preds = %1, %57
  %58 = phi ptr addrspace(271) [ %70, %57 ], [ %53, %1 ]
  %59 = phi i32 [ %69, %57 ], [ 2, %1 ]
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 4, !dbg !4697
  %61 = load ptr addrspace(271), ptr addrspace(271) %60, align 4, !dbg !4697
  %62 = getelementptr inbounds %struct.EftShotChar, ptr addrspace(271) %61, i32 %59, !dbg !4699
    #dbg_value(ptr addrspace(271) %62, !4619, !DIExpression(), !4629)
  %63 = load ptr addrspace(271), ptr addrspace(271) %58, align 4, !dbg !4700
  %64 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !4701
  %65 = call ptr @BtlTaskList_AddTail(ptr noundef %64, ptr noundef nonnull @gEftShotCharClass, ptr noundef nonnull %3) #14, !dbg !4702
  %66 = addrspacecast ptr %65 to ptr addrspace(271), !dbg !4703
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 1324, !dbg !4704
  store ptr addrspace(271) %66, ptr addrspace(271) %67, align 4, !dbg !4705
  %68 = load i32, ptr %3, align 4, !dbg !4706
  %69 = add nsw i32 %68, 1, !dbg !4707
    #dbg_assign(i32 %69, !4626, !DIExpression(), !4690, ptr %3, !DIExpression(), !4631)
  store i32 %69, ptr %3, align 4, !dbg !4708, !DIAssignID !4690
  %70 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !4692
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 8, !dbg !4694
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !4694
  %73 = icmp slt i32 %69, %72, !dbg !4709
  br i1 %73, label %57, label %74, !dbg !4710, !llvm.loop !4711

74:                                               ; preds = %57, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !4714
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !4715
  ret void, !dbg !4716
}

; Function Attrs: noimplicitfloat
declare !dbg !4717 dso_local void @BtlPool_SetCurrent(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4718 dso_local i32 @BtlScene_GetCharCount() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotMgr_Term() local_unnamed_addr #2 !dbg !4719 {
  tail call void @BtlPool_SetCurrent(i32 noundef 3) #14, !dbg !4736
  %1 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !4737
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !4738
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !4739
    #dbg_value(ptr addrspace(271) %3, !4721, !DIExpression(), !4740)
  %4 = tail call i32 @BtlPool_GetCurrent() #14, !dbg !4741
    #dbg_value(i32 %4, !4723, !DIExpression(), !4740)
  %5 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !4742
  tail call void @BtlPool_Free(i32 noundef %4, ptr noundef %5) #14, !dbg !4743
  %6 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !4744
    #dbg_value(ptr addrspace(271) %6, !4724, !DIExpression(), !4745)
  %7 = tail call i32 @BtlPool_GetCurrent() #14, !dbg !4746
    #dbg_value(i32 %7, !4733, !DIExpression(), !4745)
  %8 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !4747
  tail call void @BtlPool_Free(i32 noundef %7, ptr noundef %8) #14, !dbg !4748
  store ptr addrspace(271) null, ptr @gEftShot, align 4, !dbg !4749
  tail call void @BtlPool_Reset(i32 noundef 3) #14, !dbg !4750
  tail call void @BtlPool_Reset(i32 noundef 4) #14, !dbg !4751
  tail call void @BtlPool_Reset(i32 noundef 5) #14, !dbg !4752
    #dbg_value(i32 0, !4734, !DIExpression(), !4753)
    #dbg_value(i32 0, !4734, !DIExpression(), !4753)
  tail call void @BtlPool_Reset(i32 noundef 9) #14, !dbg !4754
    #dbg_value(i32 1, !4734, !DIExpression(), !4753)
  tail call void @BtlPool_Reset(i32 noundef 11) #14, !dbg !4754
    #dbg_value(i32 2, !4734, !DIExpression(), !4753)
  tail call void @BtlPool_Reset(i32 noundef 13) #14, !dbg !4754
    #dbg_value(i32 3, !4734, !DIExpression(), !4753)
  tail call void @BtlPool_Reset(i32 noundef 15) #14, !dbg !4754
    #dbg_value(i32 4, !4734, !DIExpression(), !4753)
  tail call void @BtlPool_Reset(i32 noundef 17) #14, !dbg !4754
    #dbg_value(i32 5, !4734, !DIExpression(), !4753)
  tail call void @BtlPool_Reset(i32 noundef 19) #14, !dbg !4754
    #dbg_value(i32 6, !4734, !DIExpression(), !4753)
  tail call void @BtlPool_Reset(i32 noundef 21) #14, !dbg !4754
    #dbg_value(i32 7, !4734, !DIExpression(), !4753)
  tail call void @BtlPool_Reset(i32 noundef 23) #14, !dbg !4754
    #dbg_value(i32 8, !4734, !DIExpression(), !4753)
  tail call void @BtlPool_Reset(i32 noundef 25) #14, !dbg !4754
    #dbg_value(i32 9, !4734, !DIExpression(), !4753)
  tail call void @BtlPool_Reset(i32 noundef 27) #14, !dbg !4754
    #dbg_value(i32 10, !4734, !DIExpression(), !4753)
  tail call void @BtlPool_Reset(i32 noundef 29) #14, !dbg !4754
    #dbg_value(i32 11, !4734, !DIExpression(), !4753)
  tail call void @BtlPool_Reset(i32 noundef 31) #14, !dbg !4754
    #dbg_value(i32 12, !4734, !DIExpression(), !4753)
  tail call void @BtlPool_Reset(i32 noundef 33) #14, !dbg !4754
    #dbg_value(i32 13, !4734, !DIExpression(), !4753)
  tail call void @BtlPool_Reset(i32 noundef 35) #14, !dbg !4754
    #dbg_value(i32 14, !4734, !DIExpression(), !4753)
  ret void, !dbg !4757
}

; Function Attrs: noimplicitfloat
declare !dbg !4758 dso_local void @BtlPool_Reset(i32 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftShotMgr_Update() local_unnamed_addr #7 !dbg !4759 {
  ret void, !dbg !4760
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotChar_Init(ptr noundef initializes((1, 2)) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #2 !dbg !4761 {
    #dbg_value(ptr %0, !4763, !DIExpression(), !4774)
    #dbg_value(ptr %1, !4764, !DIExpression(), !4774)
  %3 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !4775
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !4776
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !4776
  %6 = load i32, ptr %1, align 4, !dbg !4777
  %7 = getelementptr inbounds %struct.EftShotChar, ptr addrspace(271) %5, i32 %6, !dbg !4778
    #dbg_value(ptr addrspace(271) %7, !4765, !DIExpression(), !4774)
  %8 = trunc i32 %6 to i8, !dbg !4779
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !4780
  store i8 %8, ptr %9, align 1, !dbg !4781
  %10 = load i32, ptr %1, align 4, !dbg !4782
    #dbg_value(i32 %10, !4783, !DIExpression(), !4787)
  %11 = icmp eq i32 %10, 0, !dbg !4789
  %12 = select i1 %11, i32 4, i32 5
    #dbg_value(i32 %12, !4786, !DIExpression(), !4787)
  %13 = icmp sgt i32 %10, 1, !dbg !4791
  %14 = shl nuw i32 %10, 1, !dbg !4793
  %15 = add i32 %14, 5, !dbg !4793
  %16 = select i1 %13, i32 %15, i32 %12, !dbg !4793
    #dbg_value(i32 %16, !4786, !DIExpression(), !4787)
  tail call void @BtlPool_SetCurrent(i32 noundef %16) #14, !dbg !4794
  %17 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 6, i32 noundef 8192) #14, !dbg !4795
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !4796
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1320, !dbg !4797
  store ptr addrspace(271) %18, ptr addrspace(271) %19, align 4, !dbg !4798
    #dbg_value(i32 0, !4766, !DIExpression(), !4774)
  br label %20, !dbg !4799

20:                                               ; preds = %2, %46
  %21 = phi i32 [ 0, %2 ], [ %47, %46 ]
    #dbg_value(i32 %21, !4766, !DIExpression(), !4774)
  %22 = load i32, ptr %1, align 4, !dbg !4800
  %23 = tail call ptr @EftShot_GetCharPack(i32 noundef %22, i32 noundef %21) #14, !dbg !4801
    #dbg_value(ptr %23, !4767, !DIExpression(), !4802)
    #dbg_value(i32 %21, !4772, !DIExpression(), !4802)
  %24 = load i32, ptr %1, align 4, !dbg !4803
    #dbg_value(i32 %24, !4773, !DIExpression(), !4802)
    #dbg_value(i32 %24, !4804, !DIExpression(), !4814)
    #dbg_value(i32 %21, !4809, !DIExpression(), !4814)
    #dbg_value(ptr %23, !4810, !DIExpression(), !4814)
  %25 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !4816
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 4, !dbg !4817
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !4817
  %28 = getelementptr inbounds %struct.EftShotChar, ptr addrspace(271) %27, i32 %24, !dbg !4818
    #dbg_value(ptr addrspace(271) %28, !4811, !DIExpression(), !4814)
  %29 = getelementptr inbounds nuw %struct.EftShotSlot, ptr addrspace(271) %28, i32 %21, !dbg !4819
    #dbg_value(ptr addrspace(271) %29, !4812, !DIExpression(), !4814)
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !4820
  %31 = tail call ptr @memset(ptr noundef %30, i32 noundef 0, i32 noundef 80) #14, !dbg !4821
  %32 = icmp eq ptr %23, null, !dbg !4822
  br i1 %32, label %41, label %33, !dbg !4824

33:                                               ; preds = %20
  %34 = addrspacecast ptr %23 to ptr addrspace(271), !dbg !4825
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 28, !dbg !4826
  store ptr addrspace(271) %34, ptr addrspace(271) %35, align 4, !dbg !4827
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 480, !dbg !4814
  %37 = getelementptr inbounds nuw %struct.EftShotDef, ptr addrspace(271) %36, i32 %21, !dbg !4814
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 36, !dbg !4814
  store ptr addrspace(271) %37, ptr addrspace(271) %38, align 4, !dbg !4814
  %39 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !4814
  tail call void @EftShot_BuildParam(i32 noundef %24, i32 noundef %21, ptr noundef %39, i32 noundef 0) #14, !dbg !4814
  %40 = load i32, ptr %1, align 4, !dbg !4828
  tail call void @EftShot_CreateSlotTask(i32 noundef %40, i32 noundef %21) #14, !dbg !4830
  br label %46, !dbg !4831

41:                                               ; preds = %20
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 480, !dbg !4814
  %43 = getelementptr inbounds nuw %struct.EftShotDef, ptr addrspace(271) %42, i32 %21, !dbg !4814
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 36, !dbg !4814
  store ptr addrspace(271) %43, ptr addrspace(271) %44, align 4, !dbg !4814
  %45 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !4814
  tail call void @EftShot_BuildParam(i32 noundef %24, i32 noundef %21, ptr noundef %45, i32 noundef 1) #14, !dbg !4814
  br label %46, !dbg !4832

46:                                               ; preds = %41, %33
  %47 = add nuw nsw i32 %21, 1, !dbg !4833
    #dbg_value(i32 %47, !4766, !DIExpression(), !4774)
  %48 = icmp eq i32 %47, 5, !dbg !4834
  br i1 %48, label %49, label %20, !dbg !4835, !llvm.loop !4836

49:                                               ; preds = %46
  ret void, !dbg !4839
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShot_SetCharPool(i32 noundef %0) local_unnamed_addr #2 !dbg !4784 {
    #dbg_value(i32 %0, !4783, !DIExpression(), !4840)
  %2 = icmp eq i32 %0, 0, !dbg !4841
  %3 = select i1 %2, i32 4, i32 5
    #dbg_value(i32 %3, !4786, !DIExpression(), !4840)
  %4 = icmp sgt i32 %0, 1, !dbg !4842
  %5 = shl nuw i32 %0, 1, !dbg !4843
  %6 = add i32 %5, 5, !dbg !4843
  %7 = select i1 %4, i32 %6, i32 %3, !dbg !4843
    #dbg_value(i32 %7, !4786, !DIExpression(), !4840)
  tail call void @BtlPool_SetCurrent(i32 noundef %7) #14, !dbg !4844
  ret void, !dbg !4845
}

; Function Attrs: noimplicitfloat
declare !dbg !4846 dso_local ptr @EftShot_GetCharPack(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftShot_InitSlot(i32 noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #2 !dbg !4805 {
    #dbg_value(i32 %0, !4804, !DIExpression(), !4847)
    #dbg_value(i32 %1, !4809, !DIExpression(), !4847)
    #dbg_value(ptr %2, !4810, !DIExpression(), !4847)
  %4 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !4848
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !4849
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !4849
  %7 = getelementptr inbounds %struct.EftShotChar, ptr addrspace(271) %6, i32 %0, !dbg !4850
    #dbg_value(ptr addrspace(271) %7, !4811, !DIExpression(), !4847)
  %8 = getelementptr inbounds %struct.EftShotSlot, ptr addrspace(271) %7, i32 %1, !dbg !4851
    #dbg_value(ptr addrspace(271) %8, !4812, !DIExpression(), !4847)
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !4852
  %10 = tail call ptr @memset(ptr noundef %9, i32 noundef 0, i32 noundef 80) #14, !dbg !4853
  %11 = icmp eq ptr %2, null, !dbg !4854
  br i1 %11, label %15, label %12, !dbg !4855

12:                                               ; preds = %3
  %13 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !4856
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 28, !dbg !4857
  store ptr addrspace(271) %13, ptr addrspace(271) %14, align 4, !dbg !4858
  br label %15, !dbg !4859

15:                                               ; preds = %3, %12
  %16 = phi i32 [ 0, %12 ], [ 1, %3 ]
  %17 = phi i32 [ 1, %12 ], [ 0, %3 ], !dbg !4847
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 480, !dbg !4847
  %19 = getelementptr inbounds %struct.EftShotDef, ptr addrspace(271) %18, i32 %1, !dbg !4847
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 36, !dbg !4847
  store ptr addrspace(271) %19, ptr addrspace(271) %20, align 4, !dbg !4847
  %21 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !4847
  tail call void @EftShot_BuildParam(i32 noundef %0, i32 noundef %1, ptr noundef %21, i32 noundef %16) #14, !dbg !4847
  ret i32 %17, !dbg !4860
}

; Function Attrs: noimplicitfloat
declare !dbg !4861 dso_local void @EftShot_CreateSlotTask(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotChar_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !4862 {
    #dbg_value(ptr %0, !4864, !DIExpression(), !4865)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !4866
  %3 = load i8, ptr %2, align 1, !dbg !4866
  %4 = zext i8 %3 to i32, !dbg !4867
    #dbg_value(i32 %4, !4868, !DIExpression(), !4872)
  %5 = icmp eq i8 %3, 0, !dbg !4874
  %6 = select i1 %5, i32 4, i32 5
    #dbg_value(i32 %6, !4871, !DIExpression(), !4872)
  %7 = icmp ugt i8 %3, 1, !dbg !4876
  %8 = shl nuw nsw i32 %4, 1, !dbg !4878
  %9 = add nuw nsw i32 %8, 5, !dbg !4878
  %10 = select i1 %7, i32 %9, i32 %6, !dbg !4878
    #dbg_value(i32 %10, !4871, !DIExpression(), !4872)
  tail call void @BtlPool_Reset(i32 noundef %10) #14, !dbg !4879
  ret void, !dbg !4880
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShot_ResetCharPool(i32 noundef %0) local_unnamed_addr #2 !dbg !4869 {
    #dbg_value(i32 %0, !4868, !DIExpression(), !4881)
  %2 = icmp eq i32 %0, 0, !dbg !4882
  %3 = select i1 %2, i32 4, i32 5
    #dbg_value(i32 %3, !4871, !DIExpression(), !4881)
  %4 = icmp sgt i32 %0, 1, !dbg !4883
  %5 = shl nuw i32 %0, 1, !dbg !4884
  %6 = add i32 %5, 5, !dbg !4884
  %7 = select i1 %4, i32 %6, i32 %3, !dbg !4884
    #dbg_value(i32 %7, !4871, !DIExpression(), !4881)
  tail call void @BtlPool_Reset(i32 noundef %7) #14, !dbg !4885
  ret void, !dbg !4886
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotChar_Update() local_unnamed_addr #2 !dbg !4887 {
    #dbg_value(i32 0, !4890, !DIExpression(), !4891)
  %1 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !4892
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !4894
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !4894
  %4 = icmp sgt i32 %3, 0, !dbg !4895
  br i1 %4, label %5, label %24, !dbg !4896

5:                                                ; preds = %0, %18
  %6 = phi ptr addrspace(271) [ %20, %18 ], [ %1, %0 ]
  %7 = phi i32 [ %19, %18 ], [ 0, %0 ]
    #dbg_value(i32 %7, !4890, !DIExpression(), !4891)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !4897
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !4897
  %10 = getelementptr inbounds nuw %struct.EftShotChar, ptr addrspace(271) %9, i32 %7, !dbg !4899
    #dbg_value(ptr addrspace(271) %10, !4889, !DIExpression(), !4891)
  %11 = tail call i32 @BtlCharApi_IsInTechnique(i32 noundef %7) #14, !dbg !4900
  %12 = icmp eq i32 %11, 0, !dbg !4902
  br i1 %12, label %13, label %18, !dbg !4903

13:                                               ; preds = %5
  %14 = tail call i32 @BtlCharApi_IsInSkill(i32 noundef %7) #14, !dbg !4904
  %15 = icmp eq i32 %14, 0, !dbg !4905
  br i1 %15, label %16, label %18, !dbg !4906

16:                                               ; preds = %13
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1328, !dbg !4907
  store i32 -1, ptr addrspace(271) %17, align 4, !dbg !4909
  br label %18, !dbg !4910

18:                                               ; preds = %5, %13, %16
  %19 = add nuw nsw i32 %7, 1, !dbg !4911
    #dbg_value(i32 %19, !4890, !DIExpression(), !4891)
  %20 = load ptr addrspace(271), ptr @gEftShot, align 4, !dbg !4892
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 8, !dbg !4894
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !4894
  %23 = icmp slt i32 %19, %22, !dbg !4912
  br i1 %23, label %5, label %24, !dbg !4913, !llvm.loop !4914

24:                                               ; preds = %18, %0
  ret void, !dbg !4917
}

; Function Attrs: noimplicitfloat
declare !dbg !4918 dso_local i32 @BtlCharApi_IsInSkill(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4919 dso_local void @EftShot_BuildParam(i32 noundef, i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryNimbusSmoke(ptr noundef %0, float noundef %1, i32 noundef %2) local_unnamed_addr #2 !dbg !4923 {
  %4 = alloca %struct.EftSmokeArg, align 16, !DIAssignID !4935
    #dbg_assign(i1 poison, !4932, !DIExpression(), !4935, ptr %4, !DIExpression(), !4936)
    #dbg_value(ptr %0, !4929, !DIExpression(), !4936)
    #dbg_value(float %1, !4930, !DIExpression(), !4936)
    #dbg_value(i32 %2, !4931, !DIExpression(), !4936)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !4937
  %5 = icmp eq i32 %2, 2, !dbg !4938
    #dbg_value(i1 %5, !4933, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !4936)
  %6 = icmp eq i32 %2, 0, !dbg !4939
  br i1 %6, label %7, label %50, !dbg !4941

7:                                                ; preds = %3
    #dbg_value(i64 0, !4934, !DIExpression(), !4936)
  %8 = load ptr addrspace(271), ptr @sStoryNimbusSmoke, align 4, !dbg !4942
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !4947
  br i1 %9, label %28, label %10, !dbg !4948

10:                                               ; preds = %7
  %11 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !4949
    #dbg_value(ptr %11, !2508, !DIExpression(), !4950)
  %12 = icmp eq ptr %11, null, !dbg !4952
  br i1 %12, label %28, label %13, !dbg !4953

13:                                               ; preds = %10
  %14 = getelementptr inbounds nuw i8, ptr %11, i64 40, !dbg !4954
  %15 = load ptr addrspace(271), ptr %14, align 4, !dbg !4954
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !4955
  %17 = icmp eq ptr addrspace(271) %16, addrspacecast (ptr @EftSmoke_Update to ptr addrspace(271)), !dbg !4956
  br i1 %17, label %18, label %28, !dbg !4957

18:                                               ; preds = %13
  %19 = load i8, ptr %11, align 4, !dbg !4958
  %20 = and i8 %19, 1, !dbg !4959
  %21 = icmp eq i8 %20, 0, !dbg !4960
  br i1 %21, label %22, label %28, !dbg !4961

22:                                               ; preds = %18
  %23 = getelementptr inbounds nuw i8, ptr %11, i64 56, !dbg !4962
  %24 = load ptr addrspace(271), ptr %23, align 4, !dbg !4962
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 96, !dbg !4963
  %26 = load i32, ptr addrspace(271) %25, align 16, !dbg !4964
  %27 = or i32 %26, 1, !dbg !4965
  store i32 %27, ptr addrspace(271) %25, align 16, !dbg !4966
  br label %28, !dbg !4967

28:                                               ; preds = %22, %18, %13, %10, %7
  store ptr addrspace(271) null, ptr @sStoryNimbusSmoke, align 4, !dbg !4968
    #dbg_value(i64 1, !4934, !DIExpression(), !4936)
  %29 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @sStoryNimbusSmoke, i64 4), align 4, !dbg !4942
  %30 = icmp eq ptr addrspace(271) %29, null, !dbg !4969
  br i1 %30, label %49, label %31, !dbg !4970

31:                                               ; preds = %28
  %32 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !4949
    #dbg_value(ptr %32, !2508, !DIExpression(), !4950)
  %33 = icmp eq ptr %32, null, !dbg !4971
  br i1 %33, label %49, label %34, !dbg !4972

34:                                               ; preds = %31
  %35 = getelementptr inbounds nuw i8, ptr %32, i64 40, !dbg !4954
  %36 = load ptr addrspace(271), ptr %35, align 4, !dbg !4954
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !4955
  %38 = icmp eq ptr addrspace(271) %37, addrspacecast (ptr @EftSmoke_Update to ptr addrspace(271)), !dbg !4973
  br i1 %38, label %39, label %49, !dbg !4974

39:                                               ; preds = %34
  %40 = load i8, ptr %32, align 4, !dbg !4958
  %41 = and i8 %40, 1, !dbg !4959
  %42 = icmp eq i8 %41, 0, !dbg !4975
  br i1 %42, label %43, label %49, !dbg !4976

43:                                               ; preds = %39
  %44 = getelementptr inbounds nuw i8, ptr %32, i64 56, !dbg !4962
  %45 = load ptr addrspace(271), ptr %44, align 4, !dbg !4962
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 96, !dbg !4963
  %47 = load i32, ptr addrspace(271) %46, align 16, !dbg !4964
  %48 = or i32 %47, 1, !dbg !4977
  store i32 %48, ptr addrspace(271) %46, align 16, !dbg !4978
  br label %49, !dbg !4967

49:                                               ; preds = %43, %39, %34, %31, %28
  store ptr addrspace(271) null, ptr getelementptr inbounds nuw (i8, ptr @sStoryNimbusSmoke, i64 4), align 4, !dbg !4979
    #dbg_value(i64 2, !4934, !DIExpression(), !4936)
  br label %109, !dbg !4980

50:                                               ; preds = %3
  %51 = icmp eq ptr %0, null, !dbg !4981
  br i1 %51, label %109, label %52, !dbg !4983

52:                                               ; preds = %50
  %53 = zext i1 %5 to i64, !dbg !4984
  %54 = getelementptr inbounds nuw ptr addrspace(271), ptr @sStoryNimbusSmoke, i64 %53, !dbg !4984
  %55 = load ptr addrspace(271), ptr %54, align 4, !dbg !4984
  %56 = icmp eq ptr addrspace(271) %55, null, !dbg !4986
  br i1 %56, label %57, label %92, !dbg !4987

57:                                               ; preds = %52
  %58 = call ptr @memset(ptr noundef nonnull %4, i32 noundef 0, i32 noundef 80) #14, !dbg !4988
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %4, ptr noundef nonnull align 4 dereferenceable(16) %0, i64 16, i1 false), !dbg !4990, !DIAssignID !4991
    #dbg_assign(i1 poison, !4932, !DIExpression(DW_OP_LLVM_fragment, 0, 128), !4991, ptr %4, !DIExpression(), !4936)
  %59 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !4992
  store float 2.050000e+02, ptr %59, align 16, !dbg !4993, !DIAssignID !4994
  %60 = getelementptr inbounds nuw i8, ptr %4, i64 20, !dbg !4993
  store float 1.450000e+02, ptr %60, align 4, !dbg !4993, !DIAssignID !4995
  %61 = getelementptr inbounds nuw i8, ptr %4, i64 24, !dbg !4993
  store float 1.200000e+01, ptr %61, align 8, !dbg !4993, !DIAssignID !4996
  %62 = getelementptr inbounds nuw i8, ptr %4, i64 28, !dbg !4993
  store float 0.000000e+00, ptr %62, align 4, !dbg !4993, !DIAssignID !4997
    #dbg_assign(float 2.050000e+02, !4932, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !4994, ptr %59, !DIExpression(), !4936)
    #dbg_assign(float 1.450000e+02, !4932, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !4995, ptr %60, !DIExpression(), !4936)
    #dbg_assign(float 1.200000e+01, !4932, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !4996, ptr %61, !DIExpression(), !4936)
    #dbg_assign(float 0.000000e+00, !4932, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !4997, ptr %62, !DIExpression(), !4936)
  %63 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !4998
  store float 5.000000e+01, ptr %63, align 16, !dbg !4999, !DIAssignID !5000
  %64 = getelementptr inbounds nuw i8, ptr %4, i64 36, !dbg !4999
  store float 6.500000e+01, ptr %64, align 4, !dbg !4999, !DIAssignID !5001
  %65 = getelementptr inbounds nuw i8, ptr %4, i64 40, !dbg !4999
  store float 2.800000e+01, ptr %65, align 8, !dbg !4999, !DIAssignID !5002
  %66 = getelementptr inbounds nuw i8, ptr %4, i64 44, !dbg !4999
  store float 0.000000e+00, ptr %66, align 4, !dbg !4999, !DIAssignID !5003
    #dbg_assign(float 5.000000e+01, !4932, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !5000, ptr %63, !DIExpression(), !4936)
    #dbg_assign(float 6.500000e+01, !4932, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !5001, ptr %64, !DIExpression(), !4936)
    #dbg_assign(float 2.800000e+01, !4932, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !5002, ptr %65, !DIExpression(), !4936)
    #dbg_assign(float 0.000000e+00, !4932, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !5003, ptr %66, !DIExpression(), !4936)
  %67 = select i1 %5, float 0x3FEB333320000000, float 0x3FD70A3D60000000, !dbg !5004
  %68 = fmul float %1, %67, !dbg !5005
  %69 = fmul float %68, 7.812500e-03, !dbg !5006
  %70 = getelementptr inbounds nuw i8, ptr %4, i64 48, !dbg !5007
  store float %69, ptr %70, align 16, !dbg !5008, !DIAssignID !5009
    #dbg_assign(float %69, !4932, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !5009, ptr %70, !DIExpression(), !4936)
  %71 = select i1 %5, i32 170, i32 155, !dbg !5010
  %72 = uitofp nneg i32 %71 to float, !dbg !5011
  %73 = getelementptr inbounds nuw i8, ptr %4, i64 52, !dbg !5012
  store float %72, ptr %73, align 4, !dbg !5013, !DIAssignID !5014
    #dbg_assign(float %72, !4932, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !5014, ptr %73, !DIExpression(), !4936)
  %74 = select i1 %5, float 0x3F60624DC0000000, float 0x3F789374A0000000, !dbg !5015
  %75 = fmul float %1, %74, !dbg !5016
  %76 = getelementptr inbounds nuw i8, ptr %4, i64 56, !dbg !5017
  store float %75, ptr %76, align 8, !dbg !5018, !DIAssignID !5019
    #dbg_assign(float %75, !4932, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !5019, ptr %76, !DIExpression(), !4936)
  %77 = getelementptr inbounds nuw i8, ptr %4, i64 60, !dbg !5020
  store float 0x3FEE666660000000, ptr %77, align 4, !dbg !5021, !DIAssignID !5022
    #dbg_assign(float 0x3FEE666660000000, !4932, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !5022, ptr %77, !DIExpression(), !4936)
  %78 = select i1 %5, i32 42, i32 30, !dbg !5023
  %79 = getelementptr inbounds nuw i8, ptr %4, i64 64, !dbg !5024
  store i32 %78, ptr %79, align 16, !dbg !5025, !DIAssignID !5026
    #dbg_assign(i32 %78, !4932, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !5026, ptr %79, !DIExpression(), !4936)
  %80 = getelementptr inbounds nuw i8, ptr %4, i64 68, !dbg !5027
  store i32 8, ptr %80, align 4, !dbg !5028, !DIAssignID !5029
    #dbg_assign(i32 8, !4932, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !5029, ptr %80, !DIExpression(), !4936)
  %81 = select i1 %5, i32 4, i32 3, !dbg !5030
  %82 = getelementptr inbounds nuw i8, ptr %4, i64 72, !dbg !5031
  store i32 %81, ptr %82, align 8, !dbg !5032, !DIAssignID !5033
    #dbg_assign(i32 %81, !4932, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !5033, ptr %82, !DIExpression(), !4936)
    #dbg_value(ptr %4, !2492, !DIExpression(), !5034)
  %83 = load ptr addrspace(271), ptr @gEftSmokeMgr, align 4, !dbg !5036
  %84 = icmp eq ptr addrspace(271) %83, null, !dbg !5037
  br i1 %84, label %89, label %85, !dbg !5038

85:                                               ; preds = %57
  %86 = load ptr addrspace(271), ptr addrspace(271) %83, align 8, !dbg !5039
  %87 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !5040
  %88 = call ptr @BtlTaskList_AddTail(ptr noundef %87, ptr noundef nonnull @gEftSmokeClass, ptr noundef nonnull %4) #14, !dbg !5041
  br label %89, !dbg !5042

89:                                               ; preds = %57, %85
  %90 = phi ptr [ %88, %85 ], [ null, %57 ], !dbg !5034
  %91 = addrspacecast ptr %90 to ptr addrspace(271), !dbg !5043
  store ptr addrspace(271) %91, ptr %54, align 4, !dbg !5044
  br label %109, !dbg !5045

92:                                               ; preds = %52
  %93 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !5046
    #dbg_value(ptr %93, !2725, !DIExpression(), !5047)
    #dbg_value(ptr %0, !2726, !DIExpression(), !5047)
  %94 = icmp eq ptr %93, null, !dbg !5049
  br i1 %94, label %109, label %95, !dbg !5050

95:                                               ; preds = %92
  %96 = getelementptr inbounds nuw i8, ptr %93, i64 40, !dbg !5051
  %97 = load ptr addrspace(271), ptr %96, align 4, !dbg !5051
  %98 = load ptr addrspace(271), ptr addrspace(271) %97, align 4, !dbg !5052
  %99 = icmp eq ptr addrspace(271) %98, addrspacecast (ptr @EftSmoke_Update to ptr addrspace(271)), !dbg !5053
  br i1 %99, label %100, label %109, !dbg !5054

100:                                              ; preds = %95
  %101 = load i8, ptr %93, align 4, !dbg !5055
  %102 = and i8 %101, 1, !dbg !5056
  %103 = icmp eq i8 %102, 0, !dbg !5057
  br i1 %103, label %104, label %109, !dbg !5058

104:                                              ; preds = %100
  %105 = getelementptr inbounds nuw i8, ptr %93, i64 56, !dbg !5059
  %106 = load ptr addrspace(271), ptr %105, align 4, !dbg !5059
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 16, !dbg !5060
  %108 = addrspacecast ptr addrspace(271) %107 to ptr, !dbg !5061
  tail call void @Vec4_Copy(ptr noundef %108, ptr noundef nonnull %0) #14, !dbg !5062
  br label %109, !dbg !5063

109:                                              ; preds = %49, %104, %100, %95, %92, %89, %50
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !4980
  ret void, !dbg !5064
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i64 @Port_StoryNimbusTexture() local_unnamed_addr #0 !dbg !5065 {
  %1 = load ptr addrspace(271), ptr @gEftSmokeMgr, align 4, !dbg !5068
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !5069
  br i1 %2, label %6, label %3, !dbg !5070

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 40, !dbg !5071
  %5 = load i64, ptr addrspace(271) %4, align 8, !dbg !5071
  br label %6, !dbg !5068

6:                                                ; preds = %0, %3
  %7 = phi i64 [ %5, %3 ], [ 0, %0 ], !dbg !5072
  ret i64 %7, !dbg !5073
}

; Function Attrs: noimplicitfloat
declare !dbg !5074 dso_local i32 @Vu0Cur_ProjectPoint(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #11

; Function Attrs: noimplicitfloat
declare !dbg !5077 dso_local i32 @__ms_vsnprintf(ptr noundef, i64 noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #11

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #12

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { inlinehint noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #10 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #11 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #12 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #13 = { nounwind }
attributes #14 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #15 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!316, !317, !318, !319, !320, !321, !322}
!llvm.ident = !{!323}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sChargeBolts", scope: !2, file: !7, line: 457, type: !266, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !214, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3/port/build/gen/src/src/battle/eft_g.c", directory: "/tmp/bt3")
!4 = !{!5, !50, !11, !51, !66, !69, !70, !71, !35, !72, !87, !96, !97, !136, !30, !36, !67, !137, !186, !188, !195, !213}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTriPkt", file: !7, line: 193, baseType: !8)
!7 = !DIFile(filename: "port/build/gen/src/src/battle/eft_g.c", directory: "/tmp/bt3")
!8 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTriPkt", file: !7, line: 182, size: 1024, elements: !9)
!9 = !{!10, !14, !15, !16, !17, !20, !21, !22, !23, !49}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "tag", scope: !8, file: !7, line: 183, baseType: !11, size: 32)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !12, line: 18, baseType: !13)
!12 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3")
!13 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !8, file: !7, line: 184, baseType: !11, size: 32, offset: 32)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !8, file: !7, line: 185, baseType: !11, size: 32, offset: 64)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !8, file: !7, line: 186, baseType: !11, size: 32, offset: 96)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "gif0", scope: !8, file: !7, line: 187, baseType: !18, size: 64, offset: 128)
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !12, line: 20, baseType: !19)
!19 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "gif1", scope: !8, file: !7, line: 188, baseType: !18, size: 64, offset: 192)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !8, file: !7, line: 189, baseType: !18, size: 64, offset: 256)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !8, file: !7, line: 190, baseType: !18, size: 64, offset: 320)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !8, file: !7, line: 191, baseType: !24, size: 576, offset: 384)
!24 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 576, elements: !47)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGsVtx", file: !7, line: 179, baseType: !26)
!26 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGsVtx", file: !7, line: 173, size: 192, elements: !27)
!27 = !{!28, !34, !37, !38, !39}
!28 = !DIDerivedType(tag: DW_TAG_member, name: "rgba", scope: !26, file: !7, line: 174, baseType: !29, size: 32)
!29 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 32, elements: !32)
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !12, line: 14, baseType: !31)
!31 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!32 = !{!33}
!33 = !DISubrange(count: 4)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !26, file: !7, line: 175, baseType: !35, size: 32, offset: 32)
!35 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !12, line: 21, baseType: !36)
!36 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !26, file: !7, line: 176, baseType: !35, size: 32, offset: 64)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !26, file: !7, line: 177, baseType: !35, size: 32, offset: 96)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "xyz", scope: !26, file: !7, line: 178, baseType: !40, size: 64, offset: 128)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGsXyzf", file: !7, line: 171, baseType: !41)
!41 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGsXyzf", file: !7, line: 166, size: 64, elements: !42)
!42 = !{!43, !44, !45, !46}
!43 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !41, file: !7, line: 167, baseType: !18, size: 16, flags: DIFlagBitField, extraData: i64 0)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !41, file: !7, line: 168, baseType: !18, size: 16, offset: 16, flags: DIFlagBitField, extraData: i64 0)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !41, file: !7, line: 169, baseType: !18, size: 24, offset: 32, flags: DIFlagBitField, extraData: i64 0)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !41, file: !7, line: 170, baseType: !18, size: 8, offset: 56, flags: DIFlagBitField, extraData: i64 0)
!47 = !{!48}
!48 = !DISubrange(count: 3)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !8, file: !7, line: 192, baseType: !18, size: 64, offset: 960)
!50 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 32)
!51 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 32)
!52 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtPrim", file: !53, line: 24, baseType: !54)
!53 = !DIFile(filename: "include/sys/gfx_ot.h", directory: "/tmp/bt3")
!54 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtPrim", file: !53, line: 19, size: 128, elements: !55)
!55 = !{!56, !59, !60, !62}
!56 = !DIDerivedType(tag: DW_TAG_member, name: "qwc", scope: !54, file: !53, line: 20, baseType: !57, size: 16)
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !12, line: 16, baseType: !58)
!58 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "tagId", scope: !54, file: !53, line: 21, baseType: !57, size: 16, offset: 16)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !54, file: !53, line: 22, baseType: !61, size: 32, offset: 32)
!61 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !54, size: 32)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "vif", scope: !54, file: !53, line: 23, baseType: !63, size: 64, offset: 64)
!63 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 64, elements: !64)
!64 = !{!65}
!65 = !DISubrange(count: 2)
!66 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 32)
!67 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !12, line: 17, baseType: !68)
!68 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!69 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 32)
!70 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !30, size: 32)
!71 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!72 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !73, size: 32)
!73 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftLinePkt", file: !7, line: 227, baseType: !74)
!74 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftLinePkt", file: !7, line: 216, size: 512, elements: !75)
!75 = !{!76, !77, !78, !79, !80, !81, !82, !83, !84, !85}
!76 = !DIDerivedType(tag: DW_TAG_member, name: "tag", scope: !74, file: !7, line: 217, baseType: !11, size: 32)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !74, file: !7, line: 218, baseType: !11, size: 32, offset: 32)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !74, file: !7, line: 219, baseType: !11, size: 32, offset: 64)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !74, file: !7, line: 220, baseType: !11, size: 32, offset: 96)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "gif0", scope: !74, file: !7, line: 221, baseType: !18, size: 64, offset: 128)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "gif1", scope: !74, file: !7, line: 222, baseType: !18, size: 64, offset: 192)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !74, file: !7, line: 223, baseType: !18, size: 64, offset: 256)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "rgba", scope: !74, file: !7, line: 224, baseType: !29, size: 32, offset: 320)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !74, file: !7, line: 225, baseType: !35, size: 32, offset: 352)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "xyz", scope: !74, file: !7, line: 226, baseType: !86, size: 128, offset: 384)
!86 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 128, elements: !64)
!87 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !88, size: 32)
!88 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !89, line: 13, baseType: !90)
!89 = !DIFile(filename: "include/sys/math3d.h", directory: "/tmp/bt3")
!90 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !89, line: 8, size: 128, elements: !91)
!91 = !{!92, !93, !94, !95}
!92 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !90, file: !89, line: 9, baseType: !36, size: 32)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !90, file: !89, line: 10, baseType: !36, size: 32, offset: 32)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !90, file: !89, line: 11, baseType: !36, size: 32, offset: 64)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !90, file: !89, line: 12, baseType: !36, size: 32, offset: 96)
!96 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!97 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !98, size: 32)
!98 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSmoke", file: !99, line: 157, baseType: !100)
!99 = !DIFile(filename: "include/battle/eft_g.h", directory: "/tmp/bt3")
!100 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSmoke", file: !99, line: 150, size: 16256, elements: !101)
!101 = !{!102, !103, !105, !120, !121, !122}
!102 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !100, file: !99, line: 151, baseType: !96, size: 32)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !100, file: !99, line: 152, baseType: !104, size: 96, offset: 32)
!104 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 96, elements: !47)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !100, file: !99, line: 153, baseType: !106, size: 640, align: 128, offset: 128)
!106 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSmokeArg", file: !99, line: 125, baseType: !107)
!107 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSmokeArg", file: !99, line: 113, size: 640, align: 128, elements: !108)
!108 = !{!109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119}
!109 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !107, file: !99, line: 114, baseType: !88, size: 128)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "ambient", scope: !107, file: !99, line: 115, baseType: !88, size: 128, offset: 128)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "diffuse", scope: !107, file: !99, line: 116, baseType: !88, size: 128, offset: 256)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !107, file: !99, line: 117, baseType: !35, size: 32, offset: 384)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !107, file: !99, line: 118, baseType: !35, size: 32, offset: 416)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !107, file: !99, line: 119, baseType: !35, size: 32, offset: 448)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "damp", scope: !107, file: !99, line: 120, baseType: !35, size: 32, offset: 480)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "lifeBase", scope: !107, file: !99, line: 121, baseType: !67, size: 32, offset: 512)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "lifeRange", scope: !107, file: !99, line: 122, baseType: !67, size: 32, offset: 544)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "rate", scope: !107, file: !99, line: 123, baseType: !67, size: 32, offset: 576)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "unk4C", scope: !107, file: !99, line: 124, baseType: !67, size: 32, offset: 608)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !100, file: !99, line: 154, baseType: !67, size: 32, offset: 768)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "unk64", scope: !100, file: !99, line: 155, baseType: !104, size: 96, offset: 800)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "part", scope: !100, file: !99, line: 156, baseType: !123, size: 15360, offset: 896)
!123 = !DICompositeType(tag: DW_TAG_array_type, baseType: !124, size: 15360, elements: !134)
!124 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSmokePart", file: !99, line: 145, baseType: !125)
!125 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSmokePart", file: !99, line: 140, size: 384, elements: !126)
!126 = !{!127, !128, !129, !130}
!127 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !125, file: !99, line: 141, baseType: !88, size: 128)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !125, file: !99, line: 142, baseType: !88, size: 128, offset: 128)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !125, file: !99, line: 143, baseType: !57, size: 16, offset: 256)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "unk22", scope: !125, file: !99, line: 144, baseType: !131, size: 112, offset: 272)
!131 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 112, elements: !132)
!132 = !{!133}
!133 = !DISubrange(count: 14)
!134 = !{!135}
!135 = !DISubrange(count: 40)
!136 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !96, size: 32)
!137 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !138, size: 32)
!138 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBoundMesh", file: !99, line: 212, baseType: !139)
!139 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBoundMesh", file: !99, line: 196, size: 16640, elements: !140)
!140 = !{!141, !142, !145, !146, !147, !148, !149, !150, !151, !152, !153, !155, !156, !172}
!141 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !139, file: !99, line: 197, baseType: !67, size: 32)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "quadCount", scope: !139, file: !99, line: 198, baseType: !143, size: 16, offset: 32)
!143 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !12, line: 15, baseType: !144)
!144 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "unk6", scope: !139, file: !99, line: 199, baseType: !143, size: 16, offset: 48)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "dist", scope: !139, file: !99, line: 200, baseType: !35, size: 32, offset: 64)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "arc", scope: !139, file: !99, line: 201, baseType: !35, size: 32, offset: 96)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "cols", scope: !139, file: !99, line: 202, baseType: !35, size: 32, offset: 128)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "rows", scope: !139, file: !99, line: 203, baseType: !35, size: 32, offset: 160)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !139, file: !99, line: 204, baseType: !35, size: 32, offset: 192)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "scrollS", scope: !139, file: !99, line: 205, baseType: !35, size: 32, offset: 224)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "scrollT", scope: !139, file: !99, line: 206, baseType: !35, size: 32, offset: 256)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !139, file: !99, line: 207, baseType: !154, size: 96, offset: 288)
!154 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 96, elements: !47)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "center", scope: !139, file: !99, line: 208, baseType: !88, size: 128, offset: 384)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "vtx", scope: !139, file: !99, line: 209, baseType: !157, size: 12288, offset: 512)
!157 = !DICompositeType(tag: DW_TAG_array_type, baseType: !158, size: 12288, elements: !170)
!158 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBoundVtx", file: !99, line: 184, baseType: !159)
!159 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBoundVtx", file: !99, line: 179, size: 512, elements: !160)
!160 = !{!161, !167, !168, !169}
!161 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !159, file: !99, line: 180, baseType: !162, size: 128, align: 128)
!162 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVecArg", file: !99, line: 173, baseType: !163)
!163 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVecArg", file: !99, line: 171, size: 128, align: 128, elements: !164)
!164 = !{!165}
!165 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !163, file: !99, line: 172, baseType: !166, size: 128)
!166 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 128, elements: !32)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !159, file: !99, line: 181, baseType: !162, size: 128, align: 128, offset: 128)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "st", scope: !159, file: !99, line: 182, baseType: !162, size: 128, align: 128, offset: 256)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !159, file: !99, line: 183, baseType: !162, size: 128, align: 128, offset: 384)
!170 = !{!171}
!171 = !DISubrange(count: 24)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "quad", scope: !139, file: !99, line: 210, baseType: !173, size: 3840, offset: 12800)
!173 = !DICompositeType(tag: DW_TAG_array_type, baseType: !174, size: 3840, elements: !184)
!174 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBoundQuad", file: !99, line: 194, baseType: !175)
!175 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBoundQuad", file: !99, line: 191, size: 256, elements: !176)
!176 = !{!177, !183}
!177 = !DIDerivedType(tag: DW_TAG_member, name: "idx", scope: !175, file: !99, line: 192, baseType: !178, size: 128, align: 64)
!178 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBoundIdx", file: !99, line: 189, baseType: !179)
!179 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBoundIdx", file: !99, line: 187, size: 128, align: 64, elements: !180)
!180 = !{!181}
!181 = !DIDerivedType(tag: DW_TAG_member, name: "i", scope: !179, file: !99, line: 188, baseType: !182, size: 128)
!182 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 128, elements: !32)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "normal", scope: !175, file: !99, line: 193, baseType: !88, size: 128, offset: 128)
!184 = !{!185}
!185 = !DISubrange(count: 15)
!186 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !187, size: 32)
!187 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !36)
!188 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !189, size: 32)
!189 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftMtxArg", file: !99, line: 177, baseType: !190)
!190 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftMtxArg", file: !99, line: 175, size: 512, align: 128, elements: !191)
!191 = !{!192}
!192 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !190, file: !99, line: 176, baseType: !193, size: 512)
!193 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 512, elements: !194)
!194 = !{!33, !33}
!195 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !196, size: 32)
!196 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBoundParam", file: !99, line: 215, size: 480, elements: !197)
!197 = !{!198, !199, !200, !201, !202, !203, !204, !205, !206, !207, !208, !209, !210, !211, !212}
!198 = !DIDerivedType(tag: DW_TAG_member, name: "range", scope: !196, file: !99, line: 216, baseType: !35, size: 32)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "height", scope: !196, file: !99, line: 217, baseType: !35, size: 32, offset: 32)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !196, file: !99, line: 218, baseType: !35, size: 32, offset: 64)
!201 = !DIDerivedType(tag: DW_TAG_member, name: "radiusAdd", scope: !196, file: !99, line: 219, baseType: !35, size: 32, offset: 96)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !196, file: !99, line: 220, baseType: !35, size: 32, offset: 128)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !196, file: !99, line: 221, baseType: !35, size: 32, offset: 160)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "fadeDist", scope: !196, file: !99, line: 222, baseType: !35, size: 32, offset: 192)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "arc", scope: !196, file: !99, line: 223, baseType: !35, size: 32, offset: 224)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "texArc", scope: !196, file: !99, line: 224, baseType: !35, size: 32, offset: 256)
!207 = !DIDerivedType(tag: DW_TAG_member, name: "texHeight", scope: !196, file: !99, line: 225, baseType: !35, size: 32, offset: 288)
!208 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !196, file: !99, line: 226, baseType: !35, size: 32, offset: 320)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "scrollS", scope: !196, file: !99, line: 227, baseType: !35, size: 32, offset: 352)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "scrollT", scope: !196, file: !99, line: 228, baseType: !35, size: 32, offset: 384)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "phaseRate", scope: !196, file: !99, line: 229, baseType: !35, size: 32, offset: 416)
!212 = !DIDerivedType(tag: DW_TAG_member, name: "otZ", scope: !196, file: !99, line: 230, baseType: !67, size: 32, offset: 448)
!213 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 32)
!214 = !{!215, !221, !224, !229, !0, !248, !250, !252, !254, !256, !261, !263}
!215 = !DIGlobalVariableExpression(var: !216, expr: !DIExpression())
!216 = distinct !DIGlobalVariable(scope: null, file: !7, line: 699, type: !217, isLocal: true, isDefinition: true)
!217 = !DICompositeType(tag: DW_TAG_array_type, baseType: !218, size: 168, elements: !219)
!218 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!219 = !{!220}
!220 = !DISubrange(count: 21)
!221 = !DIGlobalVariableExpression(var: !222, expr: !DIExpression())
!222 = distinct !DIGlobalVariable(scope: null, file: !7, line: 700, type: !223, isLocal: true, isDefinition: true)
!223 = !DICompositeType(tag: DW_TAG_array_type, baseType: !218, size: 24, elements: !47)
!224 = !DIGlobalVariableExpression(var: !225, expr: !DIExpression())
!225 = distinct !DIGlobalVariable(scope: null, file: !7, line: 707, type: !226, isLocal: true, isDefinition: true)
!226 = !DICompositeType(tag: DW_TAG_array_type, baseType: !218, size: 272, elements: !227)
!227 = !{!228}
!228 = !DISubrange(count: 34)
!229 = !DIGlobalVariableExpression(var: !230, expr: !DIExpression())
!230 = distinct !DIGlobalVariable(name: "sStoryNimbusSmoke", scope: !2, file: !7, line: 5, type: !231, isLocal: true, isDefinition: true)
!231 = !DICompositeType(tag: DW_TAG_array_type, baseType: !232, size: 64, elements: !64)
!232 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !233, size: 32)
!233 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTask", file: !99, line: 29, baseType: !234)
!234 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTask", file: !99, line: 22, size: 480, elements: !235)
!235 = !{!236, !237, !238, !242, !243, !247}
!236 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !234, file: !99, line: 23, baseType: !30, size: 8)
!237 = !DIDerivedType(tag: DW_TAG_member, name: "chr", scope: !234, file: !99, line: 24, baseType: !30, size: 8, offset: 8)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !234, file: !99, line: 25, baseType: !239, size: 304, offset: 16)
!239 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 304, elements: !240)
!240 = !{!241}
!241 = !DISubrange(count: 38)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !234, file: !99, line: 26, baseType: !136, size: 32, offset: 320)
!243 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !234, file: !99, line: 27, baseType: !244, size: 96, offset: 352)
!244 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 96, elements: !245)
!245 = !{!246}
!246 = !DISubrange(count: 12)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !234, file: !99, line: 28, baseType: !96, size: 32, offset: 448)
!248 = !DIGlobalVariableExpression(var: !249, expr: !DIExpression())
!249 = distinct !DIGlobalVariable(name: "sChargeBoltRng", scope: !2, file: !7, line: 458, type: !11, isLocal: true, isDefinition: true)
!250 = !DIGlobalVariableExpression(var: !251, expr: !DIExpression())
!251 = distinct !DIGlobalVariable(name: "sChargeBoltsBound", scope: !2, file: !7, line: 459, type: !68, isLocal: true, isDefinition: true)
!252 = !DIGlobalVariableExpression(var: !253, expr: !DIExpression())
!253 = distinct !DIGlobalVariable(name: "sChargeBoltsLive", scope: !2, file: !7, line: 460, type: !68, isLocal: true, isDefinition: true)
!254 = !DIGlobalVariableExpression(var: !255, expr: !DIExpression())
!255 = distinct !DIGlobalVariable(name: "sChargeBoltTrace", scope: !2, file: !7, line: 463, type: !68, isLocal: true, isDefinition: true)
!256 = !DIGlobalVariableExpression(var: !257, expr: !DIExpression())
!257 = distinct !DIGlobalVariable(name: "islandBoltSheet", scope: !2, file: !7, line: 690, type: !258, isLocal: true, isDefinition: true, align: 128)
!258 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 805376, elements: !259)
!259 = !{!260}
!260 = !DISubrange(count: 100672)
!261 = !DIGlobalVariableExpression(var: !262, expr: !DIExpression())
!262 = distinct !DIGlobalVariable(name: "islandBoltsBound", scope: !2, file: !7, line: 691, type: !68, isLocal: true, isDefinition: true)
!263 = !DIGlobalVariableExpression(var: !264, expr: !DIExpression())
!264 = distinct !DIGlobalVariable(scope: null, file: !7, line: 635, type: !265, isLocal: true, isDefinition: true)
!265 = !DICompositeType(tag: DW_TAG_array_type, baseType: !218, size: 320, elements: !134)
!266 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftStorm", file: !99, line: 108, baseType: !267)
!267 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftStorm", file: !99, line: 101, size: 292736, elements: !268)
!268 = !{!269, !284, !286, !299, !303, !312}
!269 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !267, file: !99, line: 102, baseType: !270, size: 4160)
!270 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTexSet", file: !99, line: 49, baseType: !271)
!271 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTexSet", file: !99, line: 45, size: 4160, elements: !272)
!272 = !{!273, !282, !283}
!273 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !271, file: !99, line: 46, baseType: !274, size: 4096)
!274 = !DICompositeType(tag: DW_TAG_array_type, baseType: !275, size: 4096, elements: !280)
!275 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTexEntry", file: !99, line: 43, baseType: !276)
!276 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTexEntry", file: !99, line: 40, size: 128, elements: !277)
!277 = !{!278, !279}
!278 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !276, file: !99, line: 41, baseType: !18, size: 64)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !276, file: !99, line: 42, baseType: !18, size: 64, offset: 64)
!280 = !{!281}
!281 = !DISubrange(count: 32)
!282 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !271, file: !99, line: 47, baseType: !67, size: 32, offset: 4096)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "unk204", scope: !271, file: !99, line: 48, baseType: !67, size: 32, offset: 4128)
!284 = !DIDerivedType(tag: DW_TAG_member, name: "unk208", scope: !267, file: !99, line: 103, baseType: !285, size: 64, offset: 4160)
!285 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 64, elements: !64)
!286 = !DIDerivedType(tag: DW_TAG_member, name: "bolt", scope: !267, file: !99, line: 104, baseType: !287, size: 1536, offset: 4224)
!287 = !DICompositeType(tag: DW_TAG_array_type, baseType: !288, size: 1536, elements: !32)
!288 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftStormBolt", file: !99, line: 90, baseType: !289)
!289 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftStormBolt", file: !99, line: 81, size: 384, elements: !290)
!290 = !{!291, !292, !293, !294, !295, !296, !297, !298}
!291 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !289, file: !99, line: 82, baseType: !88, size: 128)
!292 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !289, file: !99, line: 83, baseType: !67, size: 32, offset: 128)
!293 = !DIDerivedType(tag: DW_TAG_member, name: "lifeMax", scope: !289, file: !99, line: 84, baseType: !67, size: 32, offset: 160)
!294 = !DIDerivedType(tag: DW_TAG_member, name: "texA", scope: !289, file: !99, line: 85, baseType: !67, size: 32, offset: 192)
!295 = !DIDerivedType(tag: DW_TAG_member, name: "texB", scope: !289, file: !99, line: 86, baseType: !67, size: 32, offset: 224)
!296 = !DIDerivedType(tag: DW_TAG_member, name: "wait", scope: !289, file: !99, line: 87, baseType: !67, size: 32, offset: 256)
!297 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !289, file: !99, line: 88, baseType: !67, size: 32, offset: 288)
!298 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !289, file: !99, line: 89, baseType: !285, size: 64, offset: 320)
!299 = !DIDerivedType(tag: DW_TAG_member, name: "unk2D0", scope: !267, file: !99, line: 105, baseType: !300, size: 270336, offset: 5760)
!300 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 270336, elements: !301)
!301 = !{!302}
!302 = !DISubrange(count: 33792)
!303 = !DIDerivedType(tag: DW_TAG_member, name: "drop", scope: !267, file: !99, line: 106, baseType: !304, size: 16384, offset: 276096)
!304 = !DICompositeType(tag: DW_TAG_array_type, baseType: !305, size: 16384, elements: !310)
!305 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftStormDrop", file: !99, line: 95, baseType: !306)
!306 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftStormDrop", file: !99, line: 92, size: 256, elements: !307)
!307 = !{!308, !309}
!308 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !306, file: !99, line: 93, baseType: !88, size: 128)
!309 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !306, file: !99, line: 94, baseType: !88, size: 128, offset: 128)
!310 = !{!311}
!311 = !DISubrange(count: 64)
!312 = !DIDerivedType(tag: DW_TAG_member, name: "prevCam", scope: !267, file: !99, line: 107, baseType: !313, size: 256, offset: 292480)
!313 = !DICompositeType(tag: DW_TAG_array_type, baseType: !88, size: 256, elements: !64)
!314 = !DIGlobalVariableExpression(var: !253, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!315 = !DIGlobalVariableExpression(var: !262, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!316 = !{i32 7, !"Dwarf Version", i32 4}
!317 = !{i32 2, !"Debug Info Version", i32 3}
!318 = !{i32 1, !"wchar_size", i32 2}
!319 = !{i32 8, !"PIC Level", i32 2}
!320 = !{i32 7, !"uwtable", i32 2}
!321 = !{i32 1, !"MaxTLSAlign", i32 65536}
!322 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!323 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!324 = distinct !DISubprogram(name: "EftRec_GetDefClass", scope: !7, file: !7, line: 267, type: !325, scopeLine: 267, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !368, keyInstructions: true)
!325 = !DISubroutineType(types: !326)
!326 = !{!67, !327}
!327 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !328, size: 64)
!328 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRecView", file: !99, line: 77, baseType: !329)
!329 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRecView", file: !99, line: 74, size: 832, elements: !330)
!330 = !{!331, !335}
!331 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !329, file: !99, line: 75, baseType: !332, size: 800)
!332 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 800, elements: !333)
!333 = !{!334}
!334 = !DISubrange(count: 100)
!335 = !DIDerivedType(tag: DW_TAG_member, name: "src", scope: !329, file: !99, line: 76, baseType: !336, size: 32, offset: 800)
!336 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !337, size: 32)
!337 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftShotSlot", file: !99, line: 71, baseType: !338)
!338 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftShotSlot", file: !99, line: 65, size: 640, elements: !339)
!339 = !{!340, !344, !345, !346, !366}
!340 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !338, file: !99, line: 66, baseType: !341, size: 224)
!341 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 224, elements: !342)
!342 = !{!343}
!343 = !DISubrange(count: 28)
!344 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !338, file: !99, line: 67, baseType: !96, size: 32, offset: 224)
!345 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !338, file: !99, line: 68, baseType: !67, size: 32, offset: 256)
!346 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !338, file: !99, line: 69, baseType: !347, size: 32, offset: 288)
!347 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !348, size: 32)
!348 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftShotDef", file: !99, line: 62, baseType: !349)
!349 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftShotDef", file: !99, line: 54, size: 1120, elements: !350)
!350 = !{!351, !352, !353, !356, !357, !361, !362}
!351 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !349, file: !99, line: 55, baseType: !143, size: 16)
!352 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !349, file: !99, line: 56, baseType: !143, size: 16, offset: 16)
!353 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !349, file: !99, line: 57, baseType: !354, size: 8, offset: 32)
!354 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !12, line: 13, baseType: !355)
!355 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!356 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !349, file: !99, line: 58, baseType: !354, size: 8, offset: 40)
!357 = !DIDerivedType(tag: DW_TAG_member, name: "unk6", scope: !349, file: !99, line: 59, baseType: !358, size: 432, offset: 48)
!358 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 432, elements: !359)
!359 = !{!360}
!360 = !DISubrange(count: 54)
!361 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !349, file: !99, line: 60, baseType: !67, size: 32, offset: 480)
!362 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !349, file: !99, line: 61, baseType: !363, size: 608, offset: 512)
!363 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 608, elements: !364)
!364 = !{!365}
!365 = !DISubrange(count: 76)
!366 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !338, file: !99, line: 70, baseType: !367, size: 320, offset: 320)
!367 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 320, elements: !134)
!368 = !{!369, !370, !371, !372, !373}
!369 = !DILocalVariable(name: "rec", arg: 1, scope: !324, file: !7, line: 267, type: !327)
!370 = !DILocalVariable(name: "cls", scope: !324, file: !7, line: 268, type: !67)
!371 = !DILocalVariable(name: "def", scope: !324, file: !7, line: 269, type: !347)
!372 = !DILocalVariable(name: "kind", scope: !324, file: !7, line: 270, type: !67)
!373 = !DILocalVariable(name: "id", scope: !324, file: !7, line: 271, type: !67)
!374 = !DILocation(line: 0, scope: !324)
!375 = !DILocation(line: 273, column: 14, scope: !376)
!376 = distinct !DILexicalBlock(scope: !324, file: !7, line: 273, column: 9)
!377 = !DILocation(line: 273, column: 18, scope: !376, atomGroup: 2, atomRank: 2)
!378 = !DILocation(line: 273, column: 18, scope: !376, atomGroup: 2, atomRank: 1)
!379 = !DILocation(line: 276, column: 21, scope: !324)
!380 = !DILocation(line: 276, column: 21, scope: !324, atomGroup: 4, atomRank: 2)
!381 = !DILocation(line: 277, column: 17, scope: !324)
!382 = !DILocation(line: 277, column: 17, scope: !324, atomGroup: 5, atomRank: 3)
!383 = !DILocation(line: 278, column: 15, scope: !324, atomGroup: 6, atomRank: 3)
!384 = !DILocation(line: 279, column: 14, scope: !385, atomGroup: 7, atomRank: 1)
!385 = distinct !DILexicalBlock(scope: !324, file: !7, line: 279, column: 9)
!386 = !DILocation(line: 286, column: 21, scope: !387, atomGroup: 11, atomRank: 1)
!387 = distinct !DILexicalBlock(scope: !324, file: !7, line: 286, column: 9)
!388 = !DILocation(line: 288, column: 5, scope: !389)
!389 = distinct !DILexicalBlock(scope: !387, file: !7, line: 286, column: 52)
!390 = !DILocation(line: 289, column: 12, scope: !391, atomGroup: 15, atomRank: 2)
!391 = distinct !DILexicalBlock(scope: !324, file: !7, line: 289, column: 9)
!392 = !DILocation(line: 289, column: 12, scope: !391, atomGroup: 15, atomRank: 1)
!393 = !DILocation(line: 292, column: 5, scope: !324, atomGroup: 17, atomRank: 1)
!394 = !DILocation(line: 293, column: 1, scope: !324, atomGroup: 18, atomRank: 1)
!395 = distinct !DISubprogram(name: "EftUtil_MakeFacingMtx", scope: !7, file: !7, line: 296, type: !396, scopeLine: 296, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !405, keyInstructions: true)
!396 = !DISubroutineType(types: !397)
!397 = !{null, !398, !404, !404}
!398 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !399, size: 64)
!399 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !89, line: 27, baseType: !400)
!400 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !89, line: 25, size: 512, elements: !401)
!401 = !{!402}
!402 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !400, file: !89, line: 26, baseType: !403, size: 512)
!403 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 512, elements: !194)
!404 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !88, size: 64)
!405 = !{!406, !407, !408, !409, !410, !411, !412, !413, !414, !415}
!406 = !DILocalVariable(name: "out", arg: 1, scope: !395, file: !7, line: 296, type: !398)
!407 = !DILocalVariable(name: "dir", arg: 2, scope: !395, file: !7, line: 296, type: !404)
!408 = !DILocalVariable(name: "pos", arg: 3, scope: !395, file: !7, line: 296, type: !404)
!409 = !DILocalVariable(name: "a", scope: !395, file: !7, line: 297, type: !88)
!410 = !DILocalVariable(name: "x", scope: !395, file: !7, line: 298, type: !88)
!411 = !DILocalVariable(name: "y", scope: !395, file: !7, line: 299, type: !88)
!412 = !DILocalVariable(name: "z", scope: !395, file: !7, line: 300, type: !88)
!413 = !DILocalVariable(name: "cam", scope: !395, file: !7, line: 301, type: !88)
!414 = !DILocalVariable(name: "d", scope: !395, file: !7, line: 302, type: !35)
!415 = !DILocalVariable(name: "s", scope: !395, file: !7, line: 303, type: !35)
!416 = distinct !DIAssignID()
!417 = !DILocation(line: 0, scope: !395)
!418 = distinct !DIAssignID()
!419 = distinct !DIAssignID()
!420 = distinct !DIAssignID()
!421 = distinct !DIAssignID()
!422 = !DILocation(line: 297, column: 5, scope: !395)
!423 = !DILocation(line: 298, column: 5, scope: !395)
!424 = !DILocation(line: 299, column: 5, scope: !395)
!425 = !DILocation(line: 300, column: 5, scope: !395)
!426 = !DILocation(line: 301, column: 5, scope: !395)
!427 = !DILocation(line: 305, column: 13, scope: !395)
!428 = !DILocation(line: 305, column: 13, scope: !395, atomGroup: 2, atomRank: 2)
!429 = !DILocation(line: 305, column: 11, scope: !395, atomGroup: 2, atomRank: 1)
!430 = distinct !DIAssignID()
!431 = !DILocation(line: 306, column: 13, scope: !395)
!432 = !DILocation(line: 306, column: 13, scope: !395, atomGroup: 3, atomRank: 2)
!433 = !DILocation(line: 306, column: 9, scope: !395)
!434 = !DILocation(line: 306, column: 11, scope: !395, atomGroup: 3, atomRank: 1)
!435 = distinct !DIAssignID()
!436 = !DILocation(line: 307, column: 13, scope: !395)
!437 = !DILocation(line: 307, column: 13, scope: !395, atomGroup: 4, atomRank: 2)
!438 = !DILocation(line: 307, column: 9, scope: !395)
!439 = !DILocation(line: 307, column: 11, scope: !395, atomGroup: 4, atomRank: 1)
!440 = distinct !DIAssignID()
!441 = !DILocation(line: 308, column: 9, scope: !395)
!442 = !DILocation(line: 308, column: 11, scope: !395, atomGroup: 5, atomRank: 1)
!443 = distinct !DIAssignID()
!444 = !DILocation(line: 309, column: 9, scope: !395, atomGroup: 6, atomRank: 2)
!445 = !DILocation(line: 310, column: 11, scope: !446, atomGroup: 7, atomRank: 2)
!446 = distinct !DILexicalBlock(scope: !395, file: !7, line: 310, column: 9)
!447 = !DILocation(line: 0, scope: !446)
!448 = !DILocation(line: 310, column: 11, scope: !446, atomGroup: 7, atomRank: 1)
!449 = !DILocation(line: 312, column: 20, scope: !450)
!450 = distinct !DILexicalBlock(scope: !446, file: !7, line: 310, column: 16)
!451 = !DILocation(line: 312, column: 15, scope: !450, atomGroup: 9, atomRank: 2)
!452 = distinct !DIAssignID()
!453 = !DILocation(line: 313, column: 15, scope: !450, atomGroup: 10, atomRank: 2)
!454 = distinct !DIAssignID()
!455 = !DILocation(line: 314, column: 20, scope: !450)
!456 = !DILocation(line: 314, column: 15, scope: !450, atomGroup: 11, atomRank: 2)
!457 = distinct !DIAssignID()
!458 = distinct !DIAssignID()
!459 = !DILocation(line: 316, column: 15, scope: !450, atomGroup: 13, atomRank: 2)
!460 = !DILocation(line: 317, column: 5, scope: !450)
!461 = !DILocation(line: 318, column: 15, scope: !462, atomGroup: 14, atomRank: 2)
!462 = distinct !DILexicalBlock(scope: !446, file: !7, line: 317, column: 12)
!463 = !DILocation(line: 319, column: 19, scope: !462, atomGroup: 15, atomRank: 2)
!464 = !DILocation(line: 321, column: 19, scope: !462, atomGroup: 17, atomRank: 2)
!465 = !DILocation(line: 324, column: 5, scope: !395)
!466 = !DILocation(line: 325, column: 5, scope: !395)
!467 = !DILocation(line: 326, column: 5, scope: !395)
!468 = !DILocation(line: 327, column: 16, scope: !395)
!469 = !DILocation(line: 327, column: 22, scope: !395)
!470 = !DILocation(line: 327, column: 18, scope: !395, atomGroup: 19, atomRank: 2)
!471 = !DILocation(line: 327, column: 9, scope: !395, atomGroup: 19, atomRank: 1)
!472 = distinct !DIAssignID()
!473 = !DILocation(line: 328, column: 16, scope: !395)
!474 = !DILocation(line: 328, column: 22, scope: !395)
!475 = !DILocation(line: 328, column: 18, scope: !395, atomGroup: 20, atomRank: 2)
!476 = !DILocation(line: 328, column: 7, scope: !395)
!477 = !DILocation(line: 328, column: 9, scope: !395, atomGroup: 20, atomRank: 1)
!478 = distinct !DIAssignID()
!479 = !DILocation(line: 329, column: 16, scope: !395)
!480 = !DILocation(line: 329, column: 22, scope: !395)
!481 = !DILocation(line: 329, column: 18, scope: !395, atomGroup: 21, atomRank: 2)
!482 = !DILocation(line: 329, column: 7, scope: !395)
!483 = !DILocation(line: 329, column: 9, scope: !395, atomGroup: 21, atomRank: 1)
!484 = distinct !DIAssignID()
!485 = !DILocation(line: 330, column: 7, scope: !395)
!486 = !DILocation(line: 330, column: 9, scope: !395, atomGroup: 22, atomRank: 1)
!487 = distinct !DIAssignID()
!488 = !DILocation(line: 331, column: 5, scope: !395)
!489 = !DILocation(line: 332, column: 5, scope: !395)
!490 = !DILocation(line: 333, column: 5, scope: !395)
!491 = !DILocation(line: 334, column: 5, scope: !395)
!492 = !DILocation(line: 335, column: 5, scope: !395)
!493 = !DILocation(line: 336, column: 5, scope: !395)
!494 = !DILocation(line: 337, column: 22, scope: !395, atomGroup: 23, atomRank: 2)
!495 = !DILocation(line: 337, column: 18, scope: !395, atomGroup: 23, atomRank: 1)
!496 = !DILocation(line: 338, column: 22, scope: !395, atomGroup: 24, atomRank: 2)
!497 = !DILocation(line: 338, column: 5, scope: !395)
!498 = !DILocation(line: 338, column: 18, scope: !395, atomGroup: 24, atomRank: 1)
!499 = !DILocation(line: 339, column: 22, scope: !395, atomGroup: 25, atomRank: 2)
!500 = !DILocation(line: 339, column: 5, scope: !395)
!501 = !DILocation(line: 339, column: 18, scope: !395, atomGroup: 25, atomRank: 1)
!502 = !DILocation(line: 340, column: 22, scope: !395)
!503 = !DILocation(line: 340, column: 22, scope: !395, atomGroup: 26, atomRank: 2)
!504 = !DILocation(line: 340, column: 5, scope: !395)
!505 = !DILocation(line: 340, column: 18, scope: !395, atomGroup: 26, atomRank: 1)
!506 = !DILocation(line: 341, column: 22, scope: !395)
!507 = !DILocation(line: 341, column: 22, scope: !395, atomGroup: 27, atomRank: 2)
!508 = !DILocation(line: 341, column: 5, scope: !395)
!509 = !DILocation(line: 341, column: 18, scope: !395, atomGroup: 27, atomRank: 1)
!510 = !DILocation(line: 342, column: 22, scope: !395, atomGroup: 28, atomRank: 2)
!511 = !DILocation(line: 342, column: 5, scope: !395)
!512 = !DILocation(line: 342, column: 18, scope: !395, atomGroup: 28, atomRank: 1)
!513 = !DILocation(line: 343, column: 22, scope: !395)
!514 = !DILocation(line: 343, column: 22, scope: !395, atomGroup: 29, atomRank: 2)
!515 = !DILocation(line: 343, column: 5, scope: !395)
!516 = !DILocation(line: 343, column: 18, scope: !395, atomGroup: 29, atomRank: 1)
!517 = !DILocation(line: 344, column: 22, scope: !395)
!518 = !DILocation(line: 344, column: 22, scope: !395, atomGroup: 30, atomRank: 2)
!519 = !DILocation(line: 344, column: 5, scope: !395)
!520 = !DILocation(line: 344, column: 18, scope: !395, atomGroup: 30, atomRank: 1)
!521 = !DILocation(line: 345, column: 22, scope: !395, atomGroup: 31, atomRank: 2)
!522 = !DILocation(line: 345, column: 5, scope: !395)
!523 = !DILocation(line: 345, column: 18, scope: !395, atomGroup: 31, atomRank: 1)
!524 = !DILocation(line: 346, column: 25, scope: !395, atomGroup: 32, atomRank: 2)
!525 = !DILocation(line: 346, column: 5, scope: !395)
!526 = !DILocation(line: 346, column: 18, scope: !395, atomGroup: 32, atomRank: 1)
!527 = !DILocation(line: 347, column: 25, scope: !395)
!528 = !DILocation(line: 347, column: 25, scope: !395, atomGroup: 33, atomRank: 2)
!529 = !DILocation(line: 347, column: 5, scope: !395)
!530 = !DILocation(line: 347, column: 18, scope: !395, atomGroup: 33, atomRank: 1)
!531 = !DILocation(line: 348, column: 25, scope: !395)
!532 = !DILocation(line: 348, column: 25, scope: !395, atomGroup: 34, atomRank: 2)
!533 = !DILocation(line: 348, column: 5, scope: !395)
!534 = !DILocation(line: 348, column: 18, scope: !395, atomGroup: 34, atomRank: 1)
!535 = !DILocation(line: 349, column: 1, scope: !395)
!536 = !DILocation(line: 349, column: 1, scope: !395, atomGroup: 35, atomRank: 1)
!537 = !DISubprogram(name: "Vec3_Dot", scope: !7, file: !7, line: 75, type: !538, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!538 = !DISubroutineType(types: !539)
!539 = !{!35, !404, !404}
!540 = !DISubprogram(name: "Vec4_Sub", scope: !7, file: !7, line: 68, type: !541, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!541 = !DISubroutineType(types: !542)
!542 = !{null, !404, !404, !404}
!543 = !DISubprogram(name: "Vec3_Normalize", scope: !7, file: !7, line: 73, type: !544, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!544 = !DISubroutineType(types: !545)
!545 = !{null, !404, !404}
!546 = !DISubprogram(name: "Vec4_Scale", scope: !7, file: !7, line: 69, type: !547, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!547 = !DISubroutineType(types: !548)
!548 = !{null, !404, !404, !35}
!549 = !DISubprogram(name: "Vec3_Cross", scope: !7, file: !7, line: 74, type: !541, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!550 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !7, file: !7, line: 76, type: !551, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!551 = !DISubroutineType(types: !552)
!552 = !{null, !398}
!553 = distinct !DISubprogram(name: "EftUtil_ClipSegToWater", scope: !7, file: !7, line: 352, type: !541, scopeLine: 352, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !554, keyInstructions: true)
!554 = !{!555, !556, !557, !558, !559, !560, !561, !562}
!555 = !DILocalVariable(name: "out", arg: 1, scope: !553, file: !7, line: 352, type: !404)
!556 = !DILocalVariable(name: "a", arg: 2, scope: !553, file: !7, line: 352, type: !404)
!557 = !DILocalVariable(name: "b", arg: 3, scope: !553, file: !7, line: 352, type: !404)
!558 = !DILocalVariable(name: "plane", scope: !553, file: !7, line: 353, type: !88)
!559 = !DILocalVariable(name: "dir", scope: !553, file: !7, line: 354, type: !88)
!560 = !DILocalVariable(name: "p", scope: !553, file: !7, line: 355, type: !88)
!561 = !DILocalVariable(name: "da", scope: !553, file: !7, line: 356, type: !35)
!562 = !DILocalVariable(name: "dd", scope: !553, file: !7, line: 357, type: !35)
!563 = distinct !DIAssignID()
!564 = !DILocation(line: 0, scope: !553)
!565 = distinct !DIAssignID()
!566 = distinct !DIAssignID()
!567 = !DILocation(line: 353, column: 5, scope: !553)
!568 = !DILocation(line: 354, column: 5, scope: !553)
!569 = !DILocation(line: 355, column: 5, scope: !553)
!570 = !DILocation(line: 359, column: 5, scope: !553)
!571 = !DILocation(line: 360, column: 7, scope: !553)
!572 = !DILocation(line: 360, column: 9, scope: !553, atomGroup: 1, atomRank: 1)
!573 = distinct !DIAssignID()
!574 = !DILocation(line: 361, column: 29, scope: !553)
!575 = !DILocation(line: 361, column: 5, scope: !553)
!576 = !DILocation(line: 362, column: 13, scope: !553, atomGroup: 2, atomRank: 1)
!577 = distinct !DIAssignID()
!578 = !DILocation(line: 363, column: 11, scope: !553)
!579 = !DILocation(line: 363, column: 13, scope: !553, atomGroup: 3, atomRank: 1)
!580 = distinct !DIAssignID()
!581 = !DILocation(line: 364, column: 11, scope: !553)
!582 = !DILocation(line: 364, column: 13, scope: !553, atomGroup: 4, atomRank: 1)
!583 = distinct !DIAssignID()
!584 = !DILocation(line: 365, column: 16, scope: !553)
!585 = !DILocation(line: 365, column: 15, scope: !553, atomGroup: 5, atomRank: 2)
!586 = !DILocation(line: 365, column: 11, scope: !553)
!587 = !DILocation(line: 365, column: 13, scope: !553, atomGroup: 5, atomRank: 1)
!588 = distinct !DIAssignID()
!589 = !DILocation(line: 366, column: 5, scope: !553)
!590 = !DILocation(line: 367, column: 10, scope: !553, atomGroup: 6, atomRank: 2)
!591 = !DILocation(line: 368, column: 10, scope: !553, atomGroup: 7, atomRank: 2)
!592 = !DILocation(line: 369, column: 54, scope: !553)
!593 = !DILocation(line: 369, column: 46, scope: !553)
!594 = !DILocation(line: 369, column: 57, scope: !553)
!595 = !DILocation(line: 369, column: 40, scope: !553)
!596 = !DILocation(line: 369, column: 5, scope: !553)
!597 = !DILocation(line: 370, column: 10, scope: !553)
!598 = !DILocation(line: 370, column: 12, scope: !553, atomGroup: 8, atomRank: 1)
!599 = !DILocation(line: 371, column: 1, scope: !553)
!600 = !DILocation(line: 371, column: 1, scope: !553, atomGroup: 9, atomRank: 1)
!601 = !DISubprogram(name: "memset", scope: !7, file: !7, line: 56, type: !602, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!602 = !DISubroutineType(types: !603)
!603 = !{!71, !71, !67, !11}
!604 = !DISubprogram(name: "EftWater_GetSurfaceY", scope: !7, file: !7, line: 88, type: !605, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!605 = !DISubroutineType(types: !606)
!606 = !{null, !607}
!607 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 64)
!608 = !DISubprogram(name: "Vec4_Lerp", scope: !7, file: !7, line: 89, type: !609, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!609 = !DISubroutineType(types: !610)
!610 = !{null, !404, !404, !404, !35}
!611 = distinct !DISubprogram(name: "EftUtil_IsCamUnderWater", scope: !7, file: !7, line: 374, type: !612, scopeLine: 374, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !614, keyInstructions: true)
!612 = !DISubroutineType(types: !613)
!613 = !{!67}
!614 = !{!615, !616}
!615 = !DILocalVariable(name: "m", scope: !611, file: !7, line: 375, type: !399)
!616 = !DILocalVariable(name: "y", scope: !611, file: !7, line: 376, type: !35)
!617 = distinct !DIAssignID()
!618 = !DILocation(line: 0, scope: !611)
!619 = distinct !DIAssignID()
!620 = !DILocation(line: 375, column: 5, scope: !611)
!621 = !DILocation(line: 376, column: 5, scope: !611)
!622 = !DILocation(line: 378, column: 7, scope: !611, atomGroup: 1, atomRank: 1)
!623 = distinct !DIAssignID()
!624 = !DILocation(line: 379, column: 24, scope: !611)
!625 = !DILocation(line: 379, column: 37, scope: !611)
!626 = !DILocation(line: 379, column: 23, scope: !611)
!627 = !DILocation(line: 379, column: 5, scope: !611)
!628 = !DILocation(line: 380, column: 5, scope: !611)
!629 = !DILocation(line: 381, column: 12, scope: !611)
!630 = !DILocation(line: 381, column: 25, scope: !611)
!631 = !DILocation(line: 381, column: 22, scope: !611, atomGroup: 3, atomRank: 3)
!632 = !DILocation(line: 381, column: 22, scope: !611, atomGroup: 3, atomRank: 2)
!633 = !DILocation(line: 382, column: 1, scope: !611)
!634 = !DILocation(line: 381, column: 5, scope: !611, atomGroup: 3, atomRank: 1)
!635 = !DISubprogram(name: "Mtx_InverseRT", scope: !7, file: !7, line: 90, type: !636, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!636 = !DISubroutineType(types: !637)
!637 = !{null, !398, !398}
!638 = !DISubprogram(name: "BtlStage_GetWaterLevel", scope: !7, file: !7, line: 91, type: !605, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!639 = distinct !DISubprogram(name: "EftUtil_IsScreenPosClipped", scope: !7, file: !7, line: 385, type: !640, scopeLine: 385, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !650, keyInstructions: true)
!640 = !DISubroutineType(types: !641)
!641 = !{!67, !642}
!642 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !643, size: 64)
!643 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftScrXyz", file: !99, line: 37, baseType: !644)
!644 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftScrXyz", file: !99, line: 32, size: 128, elements: !645)
!645 = !{!646, !647, !648, !649}
!646 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !644, file: !99, line: 33, baseType: !67, size: 32)
!647 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !644, file: !99, line: 34, baseType: !67, size: 32, offset: 32)
!648 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !644, file: !99, line: 35, baseType: !67, size: 32, offset: 64)
!649 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !644, file: !99, line: 36, baseType: !67, size: 32, offset: 96)
!650 = !{!651, !652}
!651 = !DILocalVariable(name: "p", arg: 1, scope: !639, file: !7, line: 385, type: !642)
!652 = !DILocalVariable(name: "r", scope: !639, file: !7, line: 386, type: !67)
!653 = !DILocation(line: 0, scope: !639)
!654 = !DILocation(line: 388, column: 12, scope: !655)
!655 = distinct !DILexicalBlock(scope: !639, file: !7, line: 388, column: 9)
!656 = !DILocation(line: 388, column: 14, scope: !655, atomGroup: 1, atomRank: 2)
!657 = !DILocation(line: 388, column: 14, scope: !655, atomGroup: 1, atomRank: 1)
!658 = !DILocation(line: 391, column: 12, scope: !659)
!659 = distinct !DILexicalBlock(scope: !639, file: !7, line: 391, column: 9)
!660 = !DILocation(line: 391, column: 14, scope: !659, atomGroup: 3, atomRank: 1)
!661 = !DILocation(line: 397, column: 12, scope: !639)
!662 = !DILocation(line: 398, column: 14, scope: !663, atomGroup: 8, atomRank: 1)
!663 = distinct !DILexicalBlock(scope: !639, file: !7, line: 398, column: 9)
!664 = !DILocation(line: 401, column: 5, scope: !639, atomGroup: 10, atomRank: 1)
!665 = !DILocation(line: 402, column: 1, scope: !639, atomGroup: 11, atomRank: 1)
!666 = distinct !DISubprogram(name: "EftUtil_DrawTri", scope: !7, file: !7, line: 405, type: !667, scopeLine: 406, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !669, keyInstructions: true)
!667 = !DISubroutineType(types: !668)
!668 = !{null, !642, !642, !642, !607, !607, !607, !607, !607, !607, !67, !67, !18}
!669 = !{!670, !671, !672, !673, !674, !675, !676, !677, !678, !679, !680, !681, !682, !683}
!670 = !DILocalVariable(name: "xyz0", arg: 1, scope: !666, file: !7, line: 405, type: !642)
!671 = !DILocalVariable(name: "xyz1", arg: 2, scope: !666, file: !7, line: 405, type: !642)
!672 = !DILocalVariable(name: "xyz2", arg: 3, scope: !666, file: !7, line: 405, type: !642)
!673 = !DILocalVariable(name: "col0", arg: 4, scope: !666, file: !7, line: 405, type: !607)
!674 = !DILocalVariable(name: "col1", arg: 5, scope: !666, file: !7, line: 405, type: !607)
!675 = !DILocalVariable(name: "col2", arg: 6, scope: !666, file: !7, line: 405, type: !607)
!676 = !DILocalVariable(name: "st0", arg: 7, scope: !666, file: !7, line: 406, type: !607)
!677 = !DILocalVariable(name: "st1", arg: 8, scope: !666, file: !7, line: 406, type: !607)
!678 = !DILocalVariable(name: "st2", arg: 9, scope: !666, file: !7, line: 406, type: !607)
!679 = !DILocalVariable(name: "layer", arg: 10, scope: !666, file: !7, line: 406, type: !67)
!680 = !DILocalVariable(name: "z", arg: 11, scope: !666, file: !7, line: 406, type: !67)
!681 = !DILocalVariable(name: "tex0", arg: 12, scope: !666, file: !7, line: 406, type: !18)
!682 = !DILocalVariable(name: "gif1", scope: !666, file: !7, line: 407, type: !18)
!683 = !DILocalVariable(name: "p", scope: !666, file: !7, line: 408, type: !5)
!684 = !DILocation(line: 0, scope: !666)
!685 = !DILocation(line: 408, column: 65, scope: !666, atomGroup: 2, atomRank: 2)
!686 = !DILocation(line: 410, column: 40, scope: !666, atomGroup: 3, atomRank: 2)
!687 = !DILocation(line: 410, column: 12, scope: !666, atomGroup: 3, atomRank: 1)
!688 = !DILocation(line: 411, column: 12, scope: !666, atomGroup: 4, atomRank: 1)
!689 = !DILocation(line: 412, column: 8, scope: !666)
!690 = !DILocation(line: 412, column: 13, scope: !666, atomGroup: 5, atomRank: 1)
!691 = !DILocation(line: 413, column: 8, scope: !666)
!692 = !DILocation(line: 413, column: 13, scope: !666, atomGroup: 6, atomRank: 1)
!693 = !DILocation(line: 414, column: 8, scope: !666)
!694 = !DILocation(line: 414, column: 13, scope: !666, atomGroup: 7, atomRank: 1)
!695 = !DILocation(line: 415, column: 8, scope: !666)
!696 = !DILocation(line: 415, column: 13, scope: !666, atomGroup: 8, atomRank: 1)
!697 = !DILocation(line: 416, column: 8, scope: !666)
!698 = !DILocation(line: 416, column: 13, scope: !666, atomGroup: 9, atomRank: 1)
!699 = !DILocation(line: 417, column: 8, scope: !666)
!700 = !DILocation(line: 417, column: 13, scope: !666, atomGroup: 10, atomRank: 1)
!701 = !DILocation(line: 418, column: 8, scope: !666)
!702 = !DILocation(line: 418, column: 12, scope: !666, atomGroup: 11, atomRank: 1)
!703 = !DILocation(line: 419, column: 28, scope: !666, atomGroup: 12, atomRank: 4)
!704 = !DILocation(line: 419, column: 23, scope: !666, atomGroup: 12, atomRank: 3)
!705 = !DILocation(line: 419, column: 23, scope: !666, atomGroup: 12, atomRank: 2)
!706 = !DILocation(line: 419, column: 8, scope: !666)
!707 = !DILocation(line: 419, column: 21, scope: !666, atomGroup: 12, atomRank: 1)
!708 = !DILocation(line: 420, column: 28, scope: !666)
!709 = !DILocation(line: 420, column: 28, scope: !666, atomGroup: 13, atomRank: 4)
!710 = !DILocation(line: 420, column: 23, scope: !666, atomGroup: 13, atomRank: 3)
!711 = !DILocation(line: 420, column: 23, scope: !666, atomGroup: 13, atomRank: 2)
!712 = !DILocation(line: 420, column: 5, scope: !666)
!713 = !DILocation(line: 420, column: 21, scope: !666, atomGroup: 13, atomRank: 1)
!714 = !DILocation(line: 421, column: 28, scope: !666)
!715 = !DILocation(line: 421, column: 28, scope: !666, atomGroup: 14, atomRank: 4)
!716 = !DILocation(line: 421, column: 23, scope: !666, atomGroup: 14, atomRank: 3)
!717 = !DILocation(line: 421, column: 23, scope: !666, atomGroup: 14, atomRank: 2)
!718 = !DILocation(line: 421, column: 5, scope: !666)
!719 = !DILocation(line: 421, column: 21, scope: !666, atomGroup: 14, atomRank: 1)
!720 = !DILocation(line: 422, column: 28, scope: !666)
!721 = !DILocation(line: 422, column: 28, scope: !666, atomGroup: 15, atomRank: 4)
!722 = !DILocation(line: 422, column: 23, scope: !666, atomGroup: 15, atomRank: 3)
!723 = !DILocation(line: 422, column: 23, scope: !666, atomGroup: 15, atomRank: 2)
!724 = !DILocation(line: 422, column: 5, scope: !666)
!725 = !DILocation(line: 422, column: 21, scope: !666, atomGroup: 15, atomRank: 1)
!726 = !DILocation(line: 423, column: 17, scope: !666)
!727 = !DILocation(line: 423, column: 17, scope: !666, atomGroup: 16, atomRank: 2)
!728 = !DILocation(line: 423, column: 13, scope: !666)
!729 = !DILocation(line: 423, column: 15, scope: !666, atomGroup: 16, atomRank: 1)
!730 = !DILocation(line: 424, column: 28, scope: !666, atomGroup: 17, atomRank: 4)
!731 = !DILocation(line: 424, column: 23, scope: !666, atomGroup: 17, atomRank: 3)
!732 = !DILocation(line: 424, column: 23, scope: !666, atomGroup: 17, atomRank: 2)
!733 = !DILocation(line: 424, column: 5, scope: !666)
!734 = !DILocation(line: 424, column: 21, scope: !666, atomGroup: 17, atomRank: 1)
!735 = !DILocation(line: 425, column: 28, scope: !666)
!736 = !DILocation(line: 425, column: 28, scope: !666, atomGroup: 18, atomRank: 4)
!737 = !DILocation(line: 425, column: 23, scope: !666, atomGroup: 18, atomRank: 3)
!738 = !DILocation(line: 425, column: 23, scope: !666, atomGroup: 18, atomRank: 2)
!739 = !DILocation(line: 425, column: 5, scope: !666)
!740 = !DILocation(line: 425, column: 21, scope: !666, atomGroup: 18, atomRank: 1)
!741 = !DILocation(line: 426, column: 28, scope: !666)
!742 = !DILocation(line: 426, column: 28, scope: !666, atomGroup: 19, atomRank: 4)
!743 = !DILocation(line: 426, column: 23, scope: !666, atomGroup: 19, atomRank: 3)
!744 = !DILocation(line: 426, column: 23, scope: !666, atomGroup: 19, atomRank: 2)
!745 = !DILocation(line: 426, column: 5, scope: !666)
!746 = !DILocation(line: 426, column: 21, scope: !666, atomGroup: 19, atomRank: 1)
!747 = !DILocation(line: 427, column: 28, scope: !666)
!748 = !DILocation(line: 427, column: 28, scope: !666, atomGroup: 20, atomRank: 4)
!749 = !DILocation(line: 427, column: 23, scope: !666, atomGroup: 20, atomRank: 3)
!750 = !DILocation(line: 427, column: 23, scope: !666, atomGroup: 20, atomRank: 2)
!751 = !DILocation(line: 427, column: 5, scope: !666)
!752 = !DILocation(line: 427, column: 21, scope: !666, atomGroup: 20, atomRank: 1)
!753 = !DILocation(line: 428, column: 17, scope: !666)
!754 = !DILocation(line: 428, column: 17, scope: !666, atomGroup: 21, atomRank: 2)
!755 = !DILocation(line: 428, column: 13, scope: !666)
!756 = !DILocation(line: 428, column: 15, scope: !666, atomGroup: 21, atomRank: 1)
!757 = !DILocation(line: 429, column: 28, scope: !666, atomGroup: 22, atomRank: 4)
!758 = !DILocation(line: 429, column: 23, scope: !666, atomGroup: 22, atomRank: 3)
!759 = !DILocation(line: 429, column: 23, scope: !666, atomGroup: 22, atomRank: 2)
!760 = !DILocation(line: 429, column: 5, scope: !666)
!761 = !DILocation(line: 429, column: 21, scope: !666, atomGroup: 22, atomRank: 1)
!762 = !DILocation(line: 430, column: 28, scope: !666)
!763 = !DILocation(line: 430, column: 28, scope: !666, atomGroup: 23, atomRank: 4)
!764 = !DILocation(line: 430, column: 23, scope: !666, atomGroup: 23, atomRank: 3)
!765 = !DILocation(line: 430, column: 23, scope: !666, atomGroup: 23, atomRank: 2)
!766 = !DILocation(line: 430, column: 5, scope: !666)
!767 = !DILocation(line: 430, column: 21, scope: !666, atomGroup: 23, atomRank: 1)
!768 = !DILocation(line: 431, column: 28, scope: !666)
!769 = !DILocation(line: 431, column: 28, scope: !666, atomGroup: 24, atomRank: 4)
!770 = !DILocation(line: 431, column: 23, scope: !666, atomGroup: 24, atomRank: 3)
!771 = !DILocation(line: 431, column: 23, scope: !666, atomGroup: 24, atomRank: 2)
!772 = !DILocation(line: 431, column: 5, scope: !666)
!773 = !DILocation(line: 431, column: 21, scope: !666, atomGroup: 24, atomRank: 1)
!774 = !DILocation(line: 432, column: 28, scope: !666)
!775 = !DILocation(line: 432, column: 28, scope: !666, atomGroup: 25, atomRank: 4)
!776 = !DILocation(line: 432, column: 23, scope: !666, atomGroup: 25, atomRank: 3)
!777 = !DILocation(line: 432, column: 23, scope: !666, atomGroup: 25, atomRank: 2)
!778 = !DILocation(line: 432, column: 5, scope: !666)
!779 = !DILocation(line: 432, column: 21, scope: !666, atomGroup: 25, atomRank: 1)
!780 = !DILocation(line: 433, column: 17, scope: !666)
!781 = !DILocation(line: 433, column: 17, scope: !666, atomGroup: 26, atomRank: 2)
!782 = !DILocation(line: 433, column: 13, scope: !666)
!783 = !DILocation(line: 433, column: 15, scope: !666, atomGroup: 26, atomRank: 1)
!784 = !DILocation(line: 434, column: 8, scope: !666)
!785 = !DILocation(line: 434, column: 13, scope: !666, atomGroup: 27, atomRank: 1)
!786 = !DILocation(line: 435, column: 17, scope: !666, atomGroup: 28, atomRank: 2)
!787 = !DILocation(line: 435, column: 13, scope: !666)
!788 = !DILocation(line: 435, column: 15, scope: !666, atomGroup: 28, atomRank: 1)
!789 = !DILocation(line: 436, column: 17, scope: !666)
!790 = !DILocation(line: 436, column: 17, scope: !666, atomGroup: 29, atomRank: 2)
!791 = !DILocation(line: 436, column: 13, scope: !666)
!792 = !DILocation(line: 436, column: 15, scope: !666, atomGroup: 29, atomRank: 1)
!793 = !DILocation(line: 437, column: 17, scope: !666, atomGroup: 30, atomRank: 2)
!794 = !DILocation(line: 437, column: 13, scope: !666)
!795 = !DILocation(line: 437, column: 15, scope: !666, atomGroup: 30, atomRank: 1)
!796 = !DILocation(line: 438, column: 17, scope: !666)
!797 = !DILocation(line: 438, column: 17, scope: !666, atomGroup: 31, atomRank: 2)
!798 = !DILocation(line: 438, column: 13, scope: !666)
!799 = !DILocation(line: 438, column: 15, scope: !666, atomGroup: 31, atomRank: 1)
!800 = !DILocation(line: 439, column: 17, scope: !666, atomGroup: 32, atomRank: 2)
!801 = !DILocation(line: 439, column: 13, scope: !666)
!802 = !DILocation(line: 439, column: 15, scope: !666, atomGroup: 32, atomRank: 1)
!803 = !DILocation(line: 440, column: 17, scope: !666)
!804 = !DILocation(line: 440, column: 17, scope: !666, atomGroup: 33, atomRank: 2)
!805 = !DILocation(line: 440, column: 13, scope: !666)
!806 = !DILocation(line: 440, column: 15, scope: !666, atomGroup: 33, atomRank: 1)
!807 = !DILocation(line: 441, column: 27, scope: !666)
!808 = !DILocation(line: 441, column: 13, scope: !666)
!809 = !DILocation(line: 441, column: 19, scope: !666)
!810 = !DILocation(line: 441, column: 19, scope: !666, atomGroup: 34, atomRank: 2)
!811 = !DILocation(line: 441, column: 19, scope: !666, atomGroup: 34, atomRank: 1)
!812 = !DILocation(line: 442, column: 27, scope: !666)
!813 = !DILocation(line: 442, column: 19, scope: !666)
!814 = !DILocation(line: 442, column: 19, scope: !666, atomGroup: 35, atomRank: 2)
!815 = !DILocation(line: 442, column: 19, scope: !666, atomGroup: 35, atomRank: 1)
!816 = !DILocation(line: 443, column: 27, scope: !666)
!817 = !DILocation(line: 443, column: 19, scope: !666)
!818 = !DILocation(line: 443, column: 19, scope: !666, atomGroup: 36, atomRank: 2)
!819 = !DILocation(line: 444, column: 19, scope: !666, atomGroup: 37, atomRank: 2)
!820 = !DILocation(line: 444, column: 19, scope: !666, atomGroup: 37, atomRank: 1)
!821 = !DILocation(line: 445, column: 27, scope: !666)
!822 = !DILocation(line: 445, column: 13, scope: !666)
!823 = !DILocation(line: 445, column: 19, scope: !666)
!824 = !DILocation(line: 445, column: 19, scope: !666, atomGroup: 38, atomRank: 2)
!825 = !DILocation(line: 445, column: 19, scope: !666, atomGroup: 38, atomRank: 1)
!826 = !DILocation(line: 446, column: 27, scope: !666)
!827 = !DILocation(line: 446, column: 19, scope: !666)
!828 = !DILocation(line: 446, column: 19, scope: !666, atomGroup: 39, atomRank: 2)
!829 = !DILocation(line: 446, column: 19, scope: !666, atomGroup: 39, atomRank: 1)
!830 = !DILocation(line: 447, column: 27, scope: !666)
!831 = !DILocation(line: 447, column: 19, scope: !666)
!832 = !DILocation(line: 447, column: 19, scope: !666, atomGroup: 40, atomRank: 2)
!833 = !DILocation(line: 448, column: 19, scope: !666, atomGroup: 41, atomRank: 2)
!834 = !DILocation(line: 448, column: 19, scope: !666, atomGroup: 41, atomRank: 1)
!835 = !DILocation(line: 449, column: 27, scope: !666)
!836 = !DILocation(line: 449, column: 13, scope: !666)
!837 = !DILocation(line: 449, column: 19, scope: !666)
!838 = !DILocation(line: 449, column: 19, scope: !666, atomGroup: 42, atomRank: 2)
!839 = !DILocation(line: 449, column: 19, scope: !666, atomGroup: 42, atomRank: 1)
!840 = !DILocation(line: 450, column: 27, scope: !666)
!841 = !DILocation(line: 450, column: 19, scope: !666)
!842 = !DILocation(line: 450, column: 19, scope: !666, atomGroup: 43, atomRank: 2)
!843 = !DILocation(line: 450, column: 19, scope: !666, atomGroup: 43, atomRank: 1)
!844 = !DILocation(line: 451, column: 27, scope: !666)
!845 = !DILocation(line: 451, column: 19, scope: !666)
!846 = !DILocation(line: 451, column: 19, scope: !666, atomGroup: 44, atomRank: 2)
!847 = !DILocation(line: 452, column: 19, scope: !666, atomGroup: 45, atomRank: 2)
!848 = !DILocation(line: 452, column: 19, scope: !666, atomGroup: 45, atomRank: 1)
!849 = !DILocalVariable(name: "p", arg: 1, scope: !850, file: !7, line: 242, type: !853)
!850 = distinct !DISubprogram(name: "EftOt_Add", scope: !7, file: !7, line: 242, type: !851, scopeLine: 242, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !854, keyInstructions: true)
!851 = !DISubroutineType(types: !852)
!852 = !{null, !853, !67, !67}
!853 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 64)
!854 = !{!849, !855, !856, !857}
!855 = !DILocalVariable(name: "z", arg: 2, scope: !850, file: !7, line: 242, type: !67)
!856 = !DILocalVariable(name: "layer", arg: 3, scope: !850, file: !7, line: 242, type: !67)
!857 = !DILocalVariable(name: "e", scope: !850, file: !7, line: 243, type: !858)
!858 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !859, size: 32)
!859 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtEntry", file: !53, line: 30, baseType: !860)
!860 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtEntry", file: !53, line: 27, size: 64, elements: !861)
!861 = !{!862, !863}
!862 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !860, file: !53, line: 28, baseType: !51, size: 32)
!863 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !860, file: !53, line: 29, baseType: !51, size: 32, offset: 32)
!864 = !DILocation(line: 0, scope: !850, inlinedAt: !865)
!865 = distinct !DILocation(line: 453, column: 5, scope: !666)
!866 = !DILocation(line: 248, column: 11, scope: !867, inlinedAt: !865, atomGroup: 3, atomRank: 2)
!867 = distinct !DILexicalBlock(scope: !850, file: !7, line: 248, column: 9)
!868 = !DILocation(line: 248, column: 11, scope: !867, inlinedAt: !865, atomGroup: 3, atomRank: 1)
!869 = !DILocation(line: 249, column: 14, scope: !870, inlinedAt: !865)
!870 = distinct !DILexicalBlock(scope: !867, file: !7, line: 248, column: 16)
!871 = !DILocation(line: 250, column: 5, scope: !870, inlinedAt: !865)
!872 = !DILocation(line: 250, column: 18, scope: !873, inlinedAt: !865, atomGroup: 5, atomRank: 2)
!873 = distinct !DILexicalBlock(scope: !867, file: !7, line: 250, column: 16)
!874 = !DILocation(line: 0, scope: !873, inlinedAt: !865)
!875 = !DILocation(line: 250, column: 18, scope: !873, inlinedAt: !865, atomGroup: 5, atomRank: 1)
!876 = !DILocation(line: 251, column: 14, scope: !877, inlinedAt: !865)
!877 = distinct !DILexicalBlock(scope: !873, file: !7, line: 250, column: 29)
!878 = !DILocation(line: 252, column: 5, scope: !877, inlinedAt: !865)
!879 = !DILocation(line: 253, column: 14, scope: !880, inlinedAt: !865)
!880 = distinct !DILexicalBlock(scope: !873, file: !7, line: 252, column: 12)
!881 = !DILocation(line: 245, column: 15, scope: !882, inlinedAt: !865, atomGroup: 1, atomRank: 2)
!882 = distinct !DILexicalBlock(scope: !850, file: !7, line: 245, column: 9)
!883 = !DILocation(line: 245, column: 15, scope: !882, inlinedAt: !865, atomGroup: 1, atomRank: 1)
!884 = !DILocation(line: 0, scope: !867, inlinedAt: !865)
!885 = !DILocation(line: 255, column: 8, scope: !850, inlinedAt: !865)
!886 = !DILocation(line: 255, column: 14, scope: !850, inlinedAt: !865)
!887 = !DILocation(line: 255, column: 19, scope: !850, inlinedAt: !865, atomGroup: 8, atomRank: 1)
!888 = !DILocation(line: 256, column: 13, scope: !850, inlinedAt: !865, atomGroup: 9, atomRank: 1)
!889 = !DILocation(line: 454, column: 1, scope: !666, atomGroup: 46, atomRank: 1)
!890 = distinct !DISubprogram(name: "EftStorm_Init", scope: !7, file: !7, line: 477, type: !891, scopeLine: 477, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !894, keyInstructions: true)
!891 = !DISubroutineType(types: !892)
!892 = !{null, !893}
!893 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !233, size: 64)
!894 = !{!895, !896, !897, !902, !903, !905, !906, !909}
!895 = !DILocalVariable(name: "task", arg: 1, scope: !890, file: !7, line: 477, type: !893)
!896 = !DILocalVariable(name: "pack", scope: !890, file: !7, line: 478, type: !67)
!897 = !DILocalVariable(name: "__r2l1", scope: !898, file: !7, line: 481, type: !901)
!898 = distinct !DILexicalBlock(scope: !899, file: !7, line: 481, column: 10)
!899 = distinct !DILexicalBlock(scope: !900, file: !7, line: 480, column: 25)
!900 = distinct !DILexicalBlock(scope: !890, file: !7, line: 480, column: 9)
!901 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !266, size: 32)
!902 = !DILocalVariable(name: "__r2l2", scope: !898, file: !7, line: 481, type: !67)
!903 = !DILocalVariable(name: "__r2l3", scope: !904, file: !7, line: 484, type: !19)
!904 = distinct !DILexicalBlock(scope: !890, file: !7, line: 484, column: 18)
!905 = !DILocalVariable(name: "__r2l4", scope: !904, file: !7, line: 484, type: !67)
!906 = !DILocalVariable(name: "__r2l5", scope: !907, file: !7, line: 486, type: !908)
!907 = distinct !DILexicalBlock(scope: !890, file: !7, line: 486, column: 6)
!908 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 64)
!909 = !DILocalVariable(name: "__r2l6", scope: !907, file: !7, line: 486, type: !901)
!910 = !DILocation(line: 0, scope: !890)
!911 = !DILocation(line: 478, column: 16, scope: !890, atomGroup: 1, atomRank: 2)
!912 = !DILocation(line: 480, column: 9, scope: !900)
!913 = !DILocation(line: 480, column: 19, scope: !900, atomGroup: 2, atomRank: 2)
!914 = !DILocation(line: 480, column: 19, scope: !900, atomGroup: 2, atomRank: 1)
!915 = !DILocation(line: 0, scope: !898)
!916 = !DILocation(line: 481, column: 68, scope: !898, atomGroup: 4, atomRank: 2)
!917 = !DILocation(line: 481, column: 112, scope: !898)
!918 = !DILocation(line: 481, column: 91, scope: !898)
!919 = !DILocation(line: 482, column: 19, scope: !899, atomGroup: 5, atomRank: 1)
!920 = !DILocation(line: 483, column: 5, scope: !899)
!921 = !DILocation(line: 0, scope: !904)
!922 = !DILocation(line: 484, column: 83, scope: !904, atomGroup: 8, atomRank: 2)
!923 = !DILocation(line: 484, column: 106, scope: !904, atomGroup: 6, atomRank: 2)
!924 = !DILocation(line: 484, column: 17, scope: !890, atomGroup: 6, atomRank: 2)
!925 = !DILocation(line: 484, column: 15, scope: !890, atomGroup: 6, atomRank: 1)
!926 = !DILocation(line: 485, column: 5, scope: !890)
!927 = !DILocation(line: 486, column: 52, scope: !907)
!928 = !DILocation(line: 486, column: 30, scope: !907, atomGroup: 9, atomRank: 2)
!929 = !DILocation(line: 0, scope: !907)
!930 = !DILocation(line: 486, column: 109, scope: !907, atomGroup: 10, atomRank: 2)
!931 = !DILocation(line: 486, column: 138, scope: !907)
!932 = !DILocation(line: 486, column: 121, scope: !907)
!933 = !DILocalVariable(name: "task", arg: 1, scope: !934, file: !7, line: 727, type: !893)
!934 = distinct !DISubprogram(name: "EftStorm_Reset", scope: !7, file: !7, line: 727, type: !891, scopeLine: 727, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !935, keyInstructions: true)
!935 = !{!933, !936, !938}
!936 = !DILocalVariable(name: "bolt", scope: !934, file: !7, line: 728, type: !937)
!937 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !288, size: 32)
!938 = !DILocalVariable(name: "i", scope: !934, file: !7, line: 729, type: !67)
!939 = !DILocation(line: 0, scope: !934, inlinedAt: !940)
!940 = distinct !DILocation(line: 487, column: 5, scope: !890)
!941 = !DILocation(line: 728, column: 42, scope: !934, inlinedAt: !940)
!942 = !DILocation(line: 728, column: 53, scope: !934, inlinedAt: !940)
!943 = !DILocation(line: 732, column: 28, scope: !944, inlinedAt: !940)
!944 = distinct !DILexicalBlock(scope: !945, file: !7, line: 731, column: 37)
!945 = distinct !DILexicalBlock(scope: !934, file: !7, line: 731, column: 5)
!946 = !DILocalVariable(name: "bolt", arg: 1, scope: !947, file: !7, line: 739, type: !950)
!947 = distinct !DISubprogram(name: "EftStorm_SpawnBolt", scope: !7, file: !7, line: 739, type: !948, scopeLine: 739, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !951, keyInstructions: true)
!948 = !DISubroutineType(types: !949)
!949 = !{null, !950}
!950 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !288, size: 64)
!951 = !{!946}
!952 = !DILocation(line: 0, scope: !947, inlinedAt: !953)
!953 = distinct !DILocation(line: 732, column: 9, scope: !944, inlinedAt: !940)
!954 = !DILocation(line: 740, column: 22, scope: !947, inlinedAt: !953)
!955 = !DILocation(line: 740, column: 5, scope: !947, inlinedAt: !953)
!956 = !DILocation(line: 731, column: 33, scope: !945, inlinedAt: !940, atomGroup: 6, atomRank: 2)
!957 = !DILocation(line: 731, column: 33, scope: !945, inlinedAt: !940, atomGroup: 182, atomRank: 2)
!958 = !DILocation(line: 731, column: 33, scope: !945, inlinedAt: !940, atomGroup: 186, atomRank: 2)
!959 = !DILocation(line: 488, column: 5, scope: !890)
!960 = !DILocation(line: 489, column: 1, scope: !890, atomGroup: 11, atomRank: 1)
!961 = !DISubprogram(name: "BtlScene_GetStageData", scope: !7, file: !7, line: 79, type: !612, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!962 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !963, file: !963, line: 49, type: !612, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!963 = !DIFile(filename: "include/battle/btl_pool.h", directory: "/tmp/bt3")
!964 = !DISubprogram(name: "BtlPool_Free", scope: !963, file: !963, line: 46, type: !965, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!965 = !DISubroutineType(types: !966)
!966 = !{null, !67, !71}
!967 = !DISubprogram(name: "BtlPool_Alloc", scope: !963, file: !963, line: 45, type: !968, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!968 = !DISubroutineType(types: !969)
!969 = !{!71, !67, !67}
!970 = !DISubprogram(name: "BtlScene_GetPackEntry", scope: !7, file: !7, line: 80, type: !971, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!971 = !DISubroutineType(types: !972)
!972 = !{!908, !908, !67}
!973 = !DISubprogram(name: "EftTexSet_Load32", scope: !7, file: !7, line: 92, type: !974, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!974 = !DISubroutineType(types: !975)
!975 = !{null, !71, !71}
!976 = !DILocation(line: 0, scope: !934)
!977 = !DILocation(line: 728, column: 42, scope: !934)
!978 = !DILocation(line: 728, column: 53, scope: !934)
!979 = !DILocation(line: 732, column: 28, scope: !944)
!980 = !DILocation(line: 0, scope: !947, inlinedAt: !981)
!981 = distinct !DILocation(line: 732, column: 9, scope: !944)
!982 = !DILocation(line: 740, column: 22, scope: !947, inlinedAt: !981)
!983 = !DILocation(line: 740, column: 5, scope: !947, inlinedAt: !981)
!984 = !DILocation(line: 731, column: 33, scope: !945, atomGroup: 6, atomRank: 2)
!985 = !DILocation(line: 731, column: 33, scope: !945, atomGroup: 182, atomRank: 2)
!986 = !DILocation(line: 731, column: 33, scope: !945, atomGroup: 186, atomRank: 2)
!987 = !DILocation(line: 734, column: 1, scope: !934, atomGroup: 8, atomRank: 1)
!988 = distinct !DISubprogram(name: "EftStorm_InitRain", scope: !7, file: !7, line: 801, type: !989, scopeLine: 801, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !991, keyInstructions: true)
!989 = !DISubroutineType(types: !990)
!990 = !{null}
!991 = !{!992, !994}
!992 = !DILocalVariable(name: "drop", scope: !988, file: !7, line: 802, type: !993)
!993 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !305, size: 32)
!994 = !DILocalVariable(name: "i", scope: !988, file: !7, line: 803, type: !67)
!995 = !DILocation(line: 802, column: 42, scope: !988)
!996 = !DILocation(line: 802, column: 53, scope: !988)
!997 = !DILocation(line: 0, scope: !988)
!998 = !DILocation(line: 805, column: 5, scope: !988, atomGroup: 194, atomRank: 1)
!999 = !DILocation(line: 806, column: 30, scope: !1000)
!1000 = distinct !DILexicalBlock(scope: !1001, file: !7, line: 805, column: 38)
!1001 = distinct !DILexicalBlock(scope: !988, file: !7, line: 805, column: 5)
!1002 = !DILocation(line: 806, column: 42, scope: !1000)
!1003 = !DILocation(line: 806, column: 51, scope: !1000)
!1004 = !DILocation(line: 806, column: 23, scope: !1000)
!1005 = !DILocation(line: 806, column: 21, scope: !1000, atomGroup: 5, atomRank: 1)
!1006 = !DILocation(line: 807, column: 30, scope: !1000)
!1007 = !DILocation(line: 807, column: 42, scope: !1000)
!1008 = !DILocation(line: 807, column: 51, scope: !1000)
!1009 = !DILocation(line: 807, column: 23, scope: !1000)
!1010 = !DILocation(line: 807, column: 19, scope: !1000)
!1011 = !DILocation(line: 807, column: 21, scope: !1000, atomGroup: 6, atomRank: 1)
!1012 = !DILocation(line: 808, column: 30, scope: !1000)
!1013 = !DILocation(line: 808, column: 42, scope: !1000)
!1014 = !DILocation(line: 808, column: 51, scope: !1000)
!1015 = !DILocation(line: 808, column: 23, scope: !1000)
!1016 = !DILocation(line: 808, column: 19, scope: !1000)
!1017 = !DILocation(line: 808, column: 21, scope: !1000, atomGroup: 7, atomRank: 1)
!1018 = !DILocation(line: 809, column: 19, scope: !1000)
!1019 = !DILocation(line: 809, column: 21, scope: !1000, atomGroup: 8, atomRank: 1)
!1020 = !DILocation(line: 810, column: 15, scope: !1000)
!1021 = !DILocation(line: 810, column: 21, scope: !1000, atomGroup: 9, atomRank: 1)
!1022 = !DILocation(line: 811, column: 19, scope: !1000)
!1023 = !DILocation(line: 811, column: 21, scope: !1000, atomGroup: 10, atomRank: 1)
!1024 = !DILocation(line: 812, column: 19, scope: !1000)
!1025 = !DILocation(line: 812, column: 21, scope: !1000, atomGroup: 11, atomRank: 1)
!1026 = !DILocation(line: 813, column: 19, scope: !1000)
!1027 = !DILocation(line: 813, column: 21, scope: !1000, atomGroup: 12, atomRank: 1)
!1028 = !DILocation(line: 805, column: 26, scope: !1001, atomGroup: 13, atomRank: 2)
!1029 = !DILocation(line: 805, column: 34, scope: !1001, atomGroup: 14, atomRank: 2)
!1030 = !DILocation(line: 805, column: 19, scope: !1001, atomGroup: 3, atomRank: 1)
!1031 = !DILocation(line: 805, column: 5, scope: !988, atomGroup: 4, atomRank: 1)
!1032 = distinct !{!1032, !1033, !1034}
!1033 = !DILocation(line: 805, column: 5, scope: !988)
!1034 = !DILocation(line: 814, column: 5, scope: !988)
!1035 = !DILocation(line: 815, column: 1, scope: !988, atomGroup: 16, atomRank: 1)
!1036 = distinct !DISubprogram(name: "EftStorm_Term", scope: !7, file: !7, line: 492, type: !989, scopeLine: 492, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1037, keyInstructions: true)
!1037 = !{!1038, !1040}
!1038 = !DILocalVariable(name: "__r2l7", scope: !1039, file: !7, line: 493, type: !901)
!1039 = distinct !DILexicalBlock(scope: !1036, file: !7, line: 493, column: 6)
!1040 = !DILocalVariable(name: "__r2l8", scope: !1039, file: !7, line: 493, type: !67)
!1041 = !DILocation(line: 493, column: 30, scope: !1039, atomGroup: 1, atomRank: 2)
!1042 = !DILocation(line: 0, scope: !1039)
!1043 = !DILocation(line: 493, column: 64, scope: !1039, atomGroup: 2, atomRank: 2)
!1044 = !DILocation(line: 493, column: 108, scope: !1039)
!1045 = !DILocation(line: 493, column: 87, scope: !1039)
!1046 = !DILocation(line: 494, column: 1, scope: !1036, atomGroup: 3, atomRank: 1)
!1047 = distinct !DISubprogram(name: "EftStorm_Update", scope: !7, file: !7, line: 497, type: !989, scopeLine: 497, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1048, keyInstructions: true)
!1048 = !{!1049, !1050}
!1049 = !DILocalVariable(name: "bolt", scope: !1047, file: !7, line: 498, type: !937)
!1050 = !DILocalVariable(name: "i", scope: !1047, file: !7, line: 499, type: !67)
!1051 = !DILocation(line: 498, column: 42, scope: !1047)
!1052 = !DILocation(line: 0, scope: !1047)
!1053 = !DILocation(line: 501, column: 22, scope: !1047)
!1054 = !DILocation(line: 501, column: 5, scope: !1047)
!1055 = !DILocation(line: 502, column: 56, scope: !1056)
!1056 = distinct !DILexicalBlock(scope: !1047, file: !7, line: 502, column: 9)
!1057 = !DILocation(line: 502, column: 34, scope: !1056)
!1058 = !DILocation(line: 502, column: 9, scope: !1056)
!1059 = !DILocation(line: 502, column: 83, scope: !1056)
!1060 = !DILocation(line: 502, column: 83, scope: !1056, atomGroup: 2, atomRank: 2)
!1061 = !DILocation(line: 502, column: 83, scope: !1056, atomGroup: 2, atomRank: 1)
!1062 = !DILocation(line: 498, column: 53, scope: !1047)
!1063 = !DILocation(line: 506, column: 19, scope: !1064)
!1064 = distinct !DILexicalBlock(scope: !1065, file: !7, line: 506, column: 13)
!1065 = distinct !DILexicalBlock(scope: !1066, file: !7, line: 505, column: 37)
!1066 = distinct !DILexicalBlock(scope: !1047, file: !7, line: 505, column: 5)
!1067 = !DILocation(line: 506, column: 24, scope: !1064, atomGroup: 7, atomRank: 2)
!1068 = !DILocation(line: 506, column: 24, scope: !1064, atomGroup: 7, atomRank: 1)
!1069 = !DILocation(line: 507, column: 23, scope: !1070, atomGroup: 8, atomRank: 2)
!1070 = distinct !DILexicalBlock(scope: !1064, file: !7, line: 506, column: 30)
!1071 = !DILocation(line: 507, column: 23, scope: !1070, atomGroup: 8, atomRank: 1)
!1072 = !DILocation(line: 508, column: 9, scope: !1070)
!1073 = !DILocation(line: 508, column: 26, scope: !1074)
!1074 = distinct !DILexicalBlock(scope: !1064, file: !7, line: 508, column: 20)
!1075 = !DILocation(line: 508, column: 31, scope: !1074, atomGroup: 9, atomRank: 2)
!1076 = !DILocation(line: 508, column: 31, scope: !1074, atomGroup: 9, atomRank: 1)
!1077 = !DILocation(line: 509, column: 23, scope: !1078, atomGroup: 10, atomRank: 2)
!1078 = distinct !DILexicalBlock(scope: !1074, file: !7, line: 508, column: 37)
!1079 = !DILocation(line: 509, column: 23, scope: !1078, atomGroup: 10, atomRank: 1)
!1080 = !DILocation(line: 510, column: 9, scope: !1078)
!1081 = !DILocation(line: 511, column: 32, scope: !1082)
!1082 = distinct !DILexicalBlock(scope: !1074, file: !7, line: 510, column: 16)
!1083 = !DILocation(line: 0, scope: !947, inlinedAt: !1084)
!1084 = distinct !DILocation(line: 511, column: 13, scope: !1082)
!1085 = !DILocation(line: 740, column: 22, scope: !947, inlinedAt: !1084)
!1086 = !DILocation(line: 740, column: 5, scope: !947, inlinedAt: !1084)
!1087 = !DILocation(line: 505, column: 33, scope: !1066, atomGroup: 12, atomRank: 2)
!1088 = !DILocation(line: 506, column: 24, scope: !1064, atomGroup: 199, atomRank: 2)
!1089 = !DILocation(line: 506, column: 24, scope: !1064, atomGroup: 199, atomRank: 1)
!1090 = !DILocation(line: 507, column: 23, scope: !1070, atomGroup: 200, atomRank: 2)
!1091 = !DILocation(line: 507, column: 23, scope: !1070, atomGroup: 200, atomRank: 1)
!1092 = !DILocation(line: 508, column: 31, scope: !1074, atomGroup: 201, atomRank: 2)
!1093 = !DILocation(line: 508, column: 31, scope: !1074, atomGroup: 201, atomRank: 1)
!1094 = !DILocation(line: 509, column: 23, scope: !1078, atomGroup: 202, atomRank: 2)
!1095 = !DILocation(line: 509, column: 23, scope: !1078, atomGroup: 202, atomRank: 1)
!1096 = !DILocation(line: 505, column: 33, scope: !1066, atomGroup: 204, atomRank: 2)
!1097 = !DILocation(line: 506, column: 24, scope: !1064, atomGroup: 207, atomRank: 2)
!1098 = !DILocation(line: 506, column: 24, scope: !1064, atomGroup: 207, atomRank: 1)
!1099 = !DILocation(line: 507, column: 23, scope: !1070, atomGroup: 208, atomRank: 2)
!1100 = !DILocation(line: 507, column: 23, scope: !1070, atomGroup: 208, atomRank: 1)
!1101 = !DILocation(line: 508, column: 31, scope: !1074, atomGroup: 209, atomRank: 2)
!1102 = !DILocation(line: 508, column: 31, scope: !1074, atomGroup: 209, atomRank: 1)
!1103 = !DILocation(line: 509, column: 23, scope: !1078, atomGroup: 210, atomRank: 2)
!1104 = !DILocation(line: 509, column: 23, scope: !1078, atomGroup: 210, atomRank: 1)
!1105 = !DILocation(line: 505, column: 33, scope: !1066, atomGroup: 212, atomRank: 2)
!1106 = !DILocation(line: 506, column: 24, scope: !1064, atomGroup: 215, atomRank: 2)
!1107 = !DILocation(line: 506, column: 24, scope: !1064, atomGroup: 215, atomRank: 1)
!1108 = !DILocation(line: 507, column: 23, scope: !1070, atomGroup: 216, atomRank: 2)
!1109 = !DILocation(line: 507, column: 23, scope: !1070, atomGroup: 216, atomRank: 1)
!1110 = !DILocation(line: 508, column: 31, scope: !1074, atomGroup: 217, atomRank: 2)
!1111 = !DILocation(line: 508, column: 31, scope: !1074, atomGroup: 217, atomRank: 1)
!1112 = !DILocation(line: 509, column: 23, scope: !1078, atomGroup: 218, atomRank: 2)
!1113 = !DILocation(line: 509, column: 23, scope: !1078, atomGroup: 218, atomRank: 1)
!1114 = !DILocation(line: 819, column: 42, scope: !1115, inlinedAt: !1119)
!1115 = distinct !DISubprogram(name: "EftStorm_MoveRain", scope: !7, file: !7, line: 818, type: !989, scopeLine: 818, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1116, keyInstructions: true)
!1116 = !{!1117, !1118}
!1117 = !DILocalVariable(name: "drop", scope: !1115, file: !7, line: 819, type: !993)
!1118 = !DILocalVariable(name: "i", scope: !1115, file: !7, line: 820, type: !67)
!1119 = distinct !DILocation(line: 514, column: 5, scope: !1047)
!1120 = !DILocation(line: 819, column: 53, scope: !1115, inlinedAt: !1119)
!1121 = !DILocation(line: 0, scope: !1115, inlinedAt: !1119)
!1122 = !DILocation(line: 822, column: 5, scope: !1115, inlinedAt: !1119, atomGroup: 196, atomRank: 1)
!1123 = !DILocation(line: 823, column: 18, scope: !1124, inlinedAt: !1119)
!1124 = distinct !DILexicalBlock(scope: !1125, file: !7, line: 822, column: 38)
!1125 = distinct !DILexicalBlock(scope: !1115, file: !7, line: 822, column: 5)
!1126 = !DILocation(line: 823, column: 49, scope: !1124, inlinedAt: !1119)
!1127 = !DILocation(line: 823, column: 42, scope: !1124, inlinedAt: !1119)
!1128 = !DILocation(line: 823, column: 9, scope: !1124, inlinedAt: !1119)
!1129 = !DILocation(line: 822, column: 26, scope: !1125, inlinedAt: !1119, atomGroup: 5, atomRank: 2)
!1130 = !DILocation(line: 822, column: 34, scope: !1125, inlinedAt: !1119, atomGroup: 6, atomRank: 2)
!1131 = !DILocation(line: 822, column: 19, scope: !1125, inlinedAt: !1119, atomGroup: 3, atomRank: 1)
!1132 = !DILocation(line: 822, column: 5, scope: !1115, inlinedAt: !1119, atomGroup: 4, atomRank: 1)
!1133 = distinct !{!1133, !1134, !1135}
!1134 = !DILocation(line: 822, column: 5, scope: !1115, inlinedAt: !1119)
!1135 = !DILocation(line: 824, column: 5, scope: !1115, inlinedAt: !1119)
!1136 = !DILocation(line: 515, column: 1, scope: !1047, atomGroup: 14, atomRank: 1)
!1137 = !DISubprogram(name: "EftTexSet_Keep32", scope: !7, file: !7, line: 94, type: !1138, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1138 = !DISubroutineType(types: !1139)
!1139 = !{null, !71, !67, !67}
!1140 = !DISubprogram(name: "Battle_GetWork", scope: !7, file: !7, line: 85, type: !1141, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1141 = !DISubroutineType(types: !1142)
!1142 = !{!71}
!1143 = !DILocation(line: 0, scope: !947)
!1144 = !DILocation(line: 740, column: 22, scope: !947)
!1145 = !DILocation(line: 740, column: 5, scope: !947)
!1146 = !DILocation(line: 741, column: 1, scope: !947, atomGroup: 1, atomRank: 1)
!1147 = !DILocation(line: 819, column: 42, scope: !1115)
!1148 = !DILocation(line: 819, column: 53, scope: !1115)
!1149 = !DILocation(line: 0, scope: !1115)
!1150 = !DILocation(line: 822, column: 5, scope: !1115, atomGroup: 196, atomRank: 1)
!1151 = !DILocation(line: 823, column: 18, scope: !1124)
!1152 = !DILocation(line: 823, column: 49, scope: !1124)
!1153 = !DILocation(line: 823, column: 42, scope: !1124)
!1154 = !DILocation(line: 823, column: 9, scope: !1124)
!1155 = !DILocation(line: 822, column: 26, scope: !1125, atomGroup: 5, atomRank: 2)
!1156 = !DILocation(line: 822, column: 34, scope: !1125, atomGroup: 6, atomRank: 2)
!1157 = !DILocation(line: 822, column: 19, scope: !1125, atomGroup: 3, atomRank: 1)
!1158 = !DILocation(line: 822, column: 5, scope: !1115, atomGroup: 4, atomRank: 1)
!1159 = distinct !{!1159, !1160, !1161}
!1160 = !DILocation(line: 822, column: 5, scope: !1115)
!1161 = !DILocation(line: 824, column: 5, scope: !1115)
!1162 = !DILocation(line: 825, column: 1, scope: !1115, atomGroup: 8, atomRank: 1)
!1163 = distinct !DISubprogram(name: "EftStorm_DrawBolts", scope: !7, file: !7, line: 647, type: !948, scopeLine: 647, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1164, keyInstructions: true)
!1164 = !{!1165}
!1165 = !DILocalVariable(name: "bolt", arg: 1, scope: !1163, file: !7, line: 647, type: !950)
!1166 = !DILocation(line: 0, scope: !1163)
!1167 = !DILocation(line: 648, column: 22, scope: !1163)
!1168 = !DILocation(line: 648, column: 5, scope: !1163)
!1169 = !DILocation(line: 649, column: 1, scope: !1163, atomGroup: 1, atomRank: 1)
!1170 = distinct !DISubprogram(name: "storm_draw_bolts", scope: !7, file: !7, line: 583, type: !1171, scopeLine: 583, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1174, keyInstructions: true)
!1171 = !DISubroutineType(types: !1172)
!1172 = !{null, !1173, !950, !68}
!1173 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !266, size: 64)
!1174 = !{!1175, !1176, !1177, !1178, !1179, !1181, !1182, !1184, !1185, !1186, !1187, !1210, !1211}
!1175 = !DILocalVariable(name: "work", arg: 1, scope: !1170, file: !7, line: 583, type: !1173)
!1176 = !DILocalVariable(name: "bolt", arg: 2, scope: !1170, file: !7, line: 583, type: !950)
!1177 = !DILocalVariable(name: "opacity", arg: 3, scope: !1170, file: !7, line: 583, type: !68)
!1178 = !DILocalVariable(name: "cam", scope: !1170, file: !7, line: 584, type: !399)
!1179 = !DILocalVariable(name: "corner", scope: !1170, file: !7, line: 585, type: !1180)
!1180 = !DICompositeType(tag: DW_TAG_array_type, baseType: !88, size: 512, elements: !32)
!1181 = !DILocalVariable(name: "world", scope: !1170, file: !7, line: 586, type: !1180)
!1182 = !DILocalVariable(name: "xyz", scope: !1170, file: !7, line: 587, type: !1183)
!1183 = !DICompositeType(tag: DW_TAG_array_type, baseType: !643, size: 512, elements: !32)
!1184 = !DILocalVariable(name: "i", scope: !1170, file: !7, line: 588, type: !67)
!1185 = !DILocalVariable(name: "tag", scope: !1170, file: !7, line: 589, type: !11)
!1186 = !DILocalVariable(name: "vif", scope: !1170, file: !7, line: 590, type: !11)
!1187 = !DILocalVariable(name: "p", scope: !1170, file: !7, line: 591, type: !1188)
!1188 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1189, size: 32)
!1189 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftStripPkt", file: !7, line: 213, baseType: !1190)
!1190 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftStripPkt", file: !7, line: 196, size: 1024, elements: !1191)
!1191 = !{!1192, !1193, !1194, !1195, !1196, !1197, !1198, !1199, !1200, !1201, !1202, !1209}
!1192 = !DIDerivedType(tag: DW_TAG_member, name: "tag", scope: !1190, file: !7, line: 197, baseType: !11, size: 32)
!1193 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !1190, file: !7, line: 198, baseType: !11, size: 32, offset: 32)
!1194 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !1190, file: !7, line: 199, baseType: !11, size: 32, offset: 64)
!1195 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !1190, file: !7, line: 200, baseType: !11, size: 32, offset: 96)
!1196 = !DIDerivedType(tag: DW_TAG_member, name: "gif0", scope: !1190, file: !7, line: 201, baseType: !18, size: 64, offset: 128)
!1197 = !DIDerivedType(tag: DW_TAG_member, name: "gif1", scope: !1190, file: !7, line: 202, baseType: !18, size: 64, offset: 192)
!1198 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !1190, file: !7, line: 203, baseType: !18, size: 64, offset: 256)
!1199 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !1190, file: !7, line: 204, baseType: !18, size: 64, offset: 320)
!1200 = !DIDerivedType(tag: DW_TAG_member, name: "rgba", scope: !1190, file: !7, line: 205, baseType: !29, size: 32, offset: 384)
!1201 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !1190, file: !7, line: 206, baseType: !35, size: 32, offset: 416)
!1202 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !1190, file: !7, line: 211, baseType: !1203, size: 512, offset: 448)
!1203 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1204, size: 512, elements: !32)
!1204 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1190, file: !7, line: 207, size: 128, elements: !1205)
!1205 = !{!1206, !1207, !1208}
!1206 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !1204, file: !7, line: 208, baseType: !35, size: 32)
!1207 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !1204, file: !7, line: 209, baseType: !35, size: 32, offset: 32)
!1208 = !DIDerivedType(tag: DW_TAG_member, name: "xyz", scope: !1204, file: !7, line: 210, baseType: !40, size: 64, offset: 64)
!1209 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !1190, file: !7, line: 212, baseType: !18, size: 64, offset: 960)
!1210 = !DILocalVariable(name: "col", scope: !1170, file: !7, line: 592, type: !35)
!1211 = !DILocalVariable(name: "j", scope: !1170, file: !7, line: 593, type: !67)
!1212 = distinct !DIAssignID()
!1213 = !DILocation(line: 0, scope: !1170)
!1214 = distinct !DIAssignID()
!1215 = distinct !DIAssignID()
!1216 = distinct !DIAssignID()
!1217 = !DILocation(line: 584, column: 5, scope: !1170)
!1218 = !DILocation(line: 585, column: 5, scope: !1170)
!1219 = !DILocation(line: 586, column: 5, scope: !1170)
!1220 = !DILocation(line: 587, column: 5, scope: !1170)
!1221 = !DILocation(line: 595, column: 5, scope: !1170)
!1222 = !DILocation(line: 596, column: 15, scope: !1170)
!1223 = !DILocation(line: 596, column: 5, scope: !1170)
!1224 = !DILocation(line: 597, column: 15, scope: !1170)
!1225 = !DILocation(line: 597, column: 5, scope: !1170)
!1226 = !DILocation(line: 598, column: 15, scope: !1170)
!1227 = !DILocation(line: 598, column: 41, scope: !1170)
!1228 = !DILocation(line: 598, column: 5, scope: !1170)
!1229 = !DILocation(line: 599, column: 11, scope: !1170)
!1230 = !DILocation(line: 599, column: 35, scope: !1170, atomGroup: 1, atomRank: 2)
!1231 = !DILocation(line: 600, column: 5, scope: !1170)
!1232 = !DILocation(line: 601, column: 5, scope: !1170)
!1233 = !DILocation(line: 602, column: 5, scope: !1170)
!1234 = !DILocation(line: 603, column: 5, scope: !1170)
!1235 = !DILocation(line: 604, column: 5, scope: !1170)
!1236 = !DILocation(line: 605, column: 9, scope: !1237)
!1237 = distinct !DILexicalBlock(scope: !1170, file: !7, line: 605, column: 9)
!1238 = !DILocation(line: 605, column: 21, scope: !1237, atomGroup: 2, atomRank: 2)
!1239 = !DILocation(line: 605, column: 21, scope: !1237, atomGroup: 2, atomRank: 1)
!1240 = !DILocation(line: 606, column: 43, scope: !1241)
!1241 = distinct !DILexicalBlock(scope: !1237, file: !7, line: 605, column: 27)
!1242 = !DILocation(line: 606, column: 29, scope: !1241)
!1243 = !DILocation(line: 606, column: 9, scope: !1241)
!1244 = !DILocation(line: 607, column: 5, scope: !1241)
!1245 = !DILocation(line: 609, column: 5, scope: !1170)
!1246 = !DILocation(line: 611, column: 5, scope: !1170)
!1247 = !DILocation(line: 612, column: 5, scope: !1170)
!1248 = !DILocation(line: 613, column: 5, scope: !1170)
!1249 = !DILocation(line: 614, column: 5, scope: !1170)
!1250 = !DILocation(line: 617, column: 21, scope: !1170)
!1251 = !DILocation(line: 617, column: 34, scope: !1170)
!1252 = !DILocation(line: 617, column: 20, scope: !1170)
!1253 = !DILocation(line: 617, column: 5, scope: !1170)
!1254 = !DILocation(line: 618, column: 5, scope: !1170, atomGroup: 228, atomRank: 1)
!1255 = !DILocation(line: 619, column: 19, scope: !1256)
!1256 = distinct !DILexicalBlock(scope: !1257, file: !7, line: 619, column: 13)
!1257 = distinct !DILexicalBlock(scope: !1258, file: !7, line: 618, column: 38)
!1258 = distinct !DILexicalBlock(scope: !1170, file: !7, line: 618, column: 5)
!1259 = !DILocation(line: 619, column: 24, scope: !1256, atomGroup: 10, atomRank: 2)
!1260 = !DILocation(line: 619, column: 29, scope: !1256, atomGroup: 10, atomRank: 1)
!1261 = !DILocation(line: 619, column: 38, scope: !1256)
!1262 = !DILocation(line: 619, column: 43, scope: !1256, atomGroup: 11, atomRank: 2)
!1263 = !DILocation(line: 619, column: 29, scope: !1256, atomGroup: 11, atomRank: 1)
!1264 = !DILocation(line: 623, column: 25, scope: !1265, atomGroup: 16, atomRank: 1)
!1265 = distinct !DILexicalBlock(scope: !1266, file: !7, line: 622, column: 33)
!1266 = distinct !DILexicalBlock(scope: !1257, file: !7, line: 622, column: 9)
!1267 = !DILocation(line: 624, column: 13, scope: !1265)
!1268 = !DILocation(line: 625, column: 13, scope: !1265)
!1269 = !DILocalVariable(name: "p", arg: 1, scope: !1270, file: !7, line: 230, type: !642)
!1270 = distinct !DISubprogram(name: "EftScr_IsValid", scope: !7, file: !7, line: 230, type: !640, scopeLine: 230, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1271, keyInstructions: true)
!1271 = !{!1269, !1272}
!1272 = !DILocalVariable(name: "ok", scope: !1270, file: !7, line: 231, type: !67)
!1273 = !DILocation(line: 0, scope: !1270, inlinedAt: !1274)
!1274 = distinct !DILocation(line: 626, column: 18, scope: !1275)
!1275 = distinct !DILexicalBlock(scope: !1265, file: !7, line: 626, column: 17)
!1276 = !DILocation(line: 233, column: 12, scope: !1277, inlinedAt: !1274)
!1277 = distinct !DILexicalBlock(scope: !1270, file: !7, line: 233, column: 9)
!1278 = !DILocation(line: 233, column: 14, scope: !1277, inlinedAt: !1274, atomGroup: 2, atomRank: 2)
!1279 = !DILocation(line: 233, column: 18, scope: !1277, inlinedAt: !1274, atomGroup: 2, atomRank: 1)
!1280 = !DILocation(line: 233, column: 24, scope: !1277, inlinedAt: !1274)
!1281 = !DILocation(line: 233, column: 36, scope: !1277, inlinedAt: !1274, atomGroup: 3, atomRank: 1)
!1282 = !DILocation(line: 234, column: 16, scope: !1283, inlinedAt: !1274)
!1283 = distinct !DILexicalBlock(scope: !1284, file: !7, line: 234, column: 13)
!1284 = distinct !DILexicalBlock(scope: !1277, file: !7, line: 233, column: 49)
!1285 = !DILocation(line: 234, column: 18, scope: !1283, inlinedAt: !1274, atomGroup: 5, atomRank: 1)
!1286 = !DILocation(line: 623, column: 25, scope: !1265, atomGroup: 229, atomRank: 1)
!1287 = !DILocation(line: 233, column: 14, scope: !1277, inlinedAt: !1274, atomGroup: 230, atomRank: 2)
!1288 = !DILocation(line: 233, column: 18, scope: !1277, inlinedAt: !1274, atomGroup: 230, atomRank: 1)
!1289 = !DILocation(line: 233, column: 36, scope: !1277, inlinedAt: !1274, atomGroup: 231, atomRank: 1)
!1290 = !DILocation(line: 234, column: 18, scope: !1283, inlinedAt: !1274, atomGroup: 232, atomRank: 1)
!1291 = !DILocation(line: 623, column: 25, scope: !1265, atomGroup: 236, atomRank: 1)
!1292 = !DILocation(line: 233, column: 14, scope: !1277, inlinedAt: !1274, atomGroup: 237, atomRank: 2)
!1293 = !DILocation(line: 233, column: 18, scope: !1277, inlinedAt: !1274, atomGroup: 237, atomRank: 1)
!1294 = !DILocation(line: 233, column: 36, scope: !1277, inlinedAt: !1274, atomGroup: 238, atomRank: 1)
!1295 = !DILocation(line: 234, column: 18, scope: !1283, inlinedAt: !1274, atomGroup: 239, atomRank: 1)
!1296 = !DILocation(line: 623, column: 25, scope: !1265, atomGroup: 243, atomRank: 1)
!1297 = !DILocation(line: 233, column: 14, scope: !1277, inlinedAt: !1274, atomGroup: 244, atomRank: 2)
!1298 = !DILocation(line: 233, column: 18, scope: !1277, inlinedAt: !1274, atomGroup: 244, atomRank: 1)
!1299 = !DILocation(line: 233, column: 36, scope: !1277, inlinedAt: !1274, atomGroup: 245, atomRank: 1)
!1300 = !DILocation(line: 234, column: 18, scope: !1283, inlinedAt: !1274, atomGroup: 246, atomRank: 1)
!1301 = !DILocation(line: 633, column: 35, scope: !1302, atomGroup: 23, atomRank: 1)
!1302 = distinct !DILexicalBlock(scope: !1257, file: !7, line: 633, column: 13)
!1303 = !DILocation(line: 634, column: 29, scope: !1304, atomGroup: 25, atomRank: 2)
!1304 = distinct !DILexicalBlock(scope: !1302, file: !7, line: 633, column: 61)
!1305 = !DILocation(line: 634, column: 29, scope: !1304, atomGroup: 25, atomRank: 1)
!1306 = !DILocation(line: 636, column: 30, scope: !1304)
!1307 = !DILocation(line: 636, column: 46, scope: !1304)
!1308 = !DILocation(line: 636, column: 67, scope: !1304)
!1309 = !DILocation(line: 635, column: 13, scope: !1304)
!1310 = !DILocation(line: 637, column: 9, scope: !1304)
!1311 = !DILocation(line: 638, column: 19, scope: !1312)
!1312 = distinct !DILexicalBlock(scope: !1257, file: !7, line: 638, column: 13)
!1313 = !DILocation(line: 638, column: 24, scope: !1312, atomGroup: 26, atomRank: 2)
!1314 = !DILocalVariable(name: "size", arg: 1, scope: !1315, file: !7, line: 259, type: !67)
!1315 = distinct !DISubprogram(name: "EftOt_Alloc", scope: !7, file: !7, line: 259, type: !1316, scopeLine: 259, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1318, keyInstructions: true)
!1316 = !DISubroutineType(types: !1317)
!1317 = !{!71, !67}
!1318 = !{!1314, !1319}
!1319 = !DILocalVariable(name: "p", scope: !1315, file: !7, line: 260, type: !50)
!1320 = !DILocation(line: 0, scope: !1315, inlinedAt: !1321)
!1321 = distinct !DILocation(line: 641, column: 22, scope: !1322)
!1322 = distinct !DILexicalBlock(scope: !1323, file: !7, line: 641, column: 16)
!1323 = distinct !DILexicalBlock(scope: !1312, file: !7, line: 640, column: 16)
!1324 = !DILocation(line: 0, scope: !1315, inlinedAt: !1325)
!1325 = distinct !DILocation(line: 639, column: 22, scope: !1326)
!1326 = distinct !DILexicalBlock(scope: !1327, file: !7, line: 639, column: 16)
!1327 = distinct !DILexicalBlock(scope: !1312, file: !7, line: 638, column: 30)
!1328 = !DILocation(line: 260, column: 30, scope: !1315, inlinedAt: !1329, atomGroup: 250, atomRank: 1)
!1329 = !DILocation(line: 0, scope: !1312)
!1330 = !DILocation(line: 262, column: 62, scope: !1315, inlinedAt: !1329, atomGroup: 251, atomRank: 1)
!1331 = !DILocation(line: 262, column: 12, scope: !1315, inlinedAt: !1329, atomGroup: 252, atomRank: 1)
!1332 = !DILocation(line: 638, column: 24, scope: !1312, atomGroup: 26, atomRank: 1)
!1333 = !DILocation(line: 639, column: 386, scope: !1326)
!1334 = !DILocation(line: 639, column: 373, scope: !1326)
!1335 = !DILocation(line: 639, column: 373, scope: !1326, atomGroup: 40, atomRank: 2)
!1336 = !DILocation(line: 639, column: 373, scope: !1326, atomGroup: 40, atomRank: 1)
!1337 = !DILocation(line: 639, column: 416, scope: !1326)
!1338 = !DILocation(line: 639, column: 403, scope: !1326)
!1339 = !DILocation(line: 639, column: 403, scope: !1326, atomGroup: 41, atomRank: 2)
!1340 = !DILocation(line: 639, column: 403, scope: !1326, atomGroup: 41, atomRank: 1)
!1341 = !DILocation(line: 639, column: 446, scope: !1326)
!1342 = !DILocation(line: 639, column: 433, scope: !1326)
!1343 = !DILocation(line: 639, column: 433, scope: !1326, atomGroup: 42, atomRank: 2)
!1344 = !DILocation(line: 639, column: 463, scope: !1326, atomGroup: 43, atomRank: 2)
!1345 = !DILocation(line: 639, column: 463, scope: !1326, atomGroup: 43, atomRank: 1)
!1346 = !DILocation(line: 639, column: 498, scope: !1326)
!1347 = !DILocation(line: 639, column: 485, scope: !1326)
!1348 = !DILocation(line: 639, column: 485, scope: !1326, atomGroup: 44, atomRank: 2)
!1349 = !DILocation(line: 639, column: 485, scope: !1326, atomGroup: 44, atomRank: 1)
!1350 = !DILocation(line: 639, column: 528, scope: !1326)
!1351 = !DILocation(line: 639, column: 515, scope: !1326)
!1352 = !DILocation(line: 639, column: 515, scope: !1326, atomGroup: 45, atomRank: 2)
!1353 = !DILocation(line: 639, column: 515, scope: !1326, atomGroup: 45, atomRank: 1)
!1354 = !DILocation(line: 639, column: 558, scope: !1326)
!1355 = !DILocation(line: 639, column: 545, scope: !1326)
!1356 = !DILocation(line: 639, column: 545, scope: !1326, atomGroup: 46, atomRank: 2)
!1357 = !DILocation(line: 639, column: 575, scope: !1326, atomGroup: 47, atomRank: 2)
!1358 = !DILocation(line: 639, column: 575, scope: !1326, atomGroup: 47, atomRank: 1)
!1359 = !DILocation(line: 639, column: 610, scope: !1326)
!1360 = !DILocation(line: 639, column: 583, scope: !1326)
!1361 = !DILocation(line: 639, column: 591, scope: !1326)
!1362 = !DILocation(line: 639, column: 597, scope: !1326)
!1363 = !DILocation(line: 639, column: 597, scope: !1326, atomGroup: 48, atomRank: 2)
!1364 = !DILocation(line: 639, column: 597, scope: !1326, atomGroup: 48, atomRank: 1)
!1365 = !DILocation(line: 639, column: 640, scope: !1326)
!1366 = !DILocation(line: 639, column: 627, scope: !1326)
!1367 = !DILocation(line: 639, column: 627, scope: !1326, atomGroup: 49, atomRank: 2)
!1368 = !DILocation(line: 639, column: 627, scope: !1326, atomGroup: 49, atomRank: 1)
!1369 = !DILocation(line: 639, column: 670, scope: !1326)
!1370 = !DILocation(line: 639, column: 657, scope: !1326)
!1371 = !DILocation(line: 639, column: 657, scope: !1326, atomGroup: 50, atomRank: 2)
!1372 = !DILocation(line: 639, column: 687, scope: !1326, atomGroup: 51, atomRank: 2)
!1373 = !DILocation(line: 639, column: 687, scope: !1326, atomGroup: 51, atomRank: 1)
!1374 = !DILocation(line: 639, column: 722, scope: !1326)
!1375 = !DILocation(line: 639, column: 695, scope: !1326)
!1376 = !DILocation(line: 639, column: 703, scope: !1326)
!1377 = !DILocation(line: 639, column: 709, scope: !1326)
!1378 = !DILocation(line: 639, column: 709, scope: !1326, atomGroup: 52, atomRank: 2)
!1379 = !DILocation(line: 639, column: 709, scope: !1326, atomGroup: 52, atomRank: 1)
!1380 = !DILocation(line: 639, column: 752, scope: !1326)
!1381 = !DILocation(line: 639, column: 739, scope: !1326)
!1382 = !DILocation(line: 639, column: 739, scope: !1326, atomGroup: 53, atomRank: 2)
!1383 = !DILocation(line: 639, column: 739, scope: !1326, atomGroup: 53, atomRank: 1)
!1384 = !DILocation(line: 639, column: 782, scope: !1326)
!1385 = !DILocation(line: 639, column: 769, scope: !1326)
!1386 = !DILocation(line: 639, column: 769, scope: !1326, atomGroup: 54, atomRank: 2)
!1387 = !DILocation(line: 639, column: 799, scope: !1326, atomGroup: 55, atomRank: 2)
!1388 = !DILocation(line: 639, column: 799, scope: !1326, atomGroup: 55, atomRank: 1)
!1389 = !DILocation(line: 639, column: 817, scope: !1326, atomGroup: 56, atomRank: 1)
!1390 = !DILocation(line: 639, column: 835, scope: !1326)
!1391 = !DILocation(line: 639, column: 837, scope: !1326, atomGroup: 57, atomRank: 1)
!1392 = !DILocation(line: 639, column: 857, scope: !1326, atomGroup: 58, atomRank: 1)
!1393 = !DILocation(line: 639, column: 882, scope: !1326)
!1394 = !DILocation(line: 639, column: 884, scope: !1326, atomGroup: 59, atomRank: 1)
!1395 = !DILocation(line: 639, column: 904, scope: !1326, atomGroup: 60, atomRank: 1)
!1396 = !DILocation(line: 639, column: 922, scope: !1326)
!1397 = !DILocation(line: 639, column: 924, scope: !1326, atomGroup: 61, atomRank: 1)
!1398 = !DILocation(line: 639, column: 951, scope: !1326, atomGroup: 62, atomRank: 1)
!1399 = !DILocation(line: 639, column: 976, scope: !1326)
!1400 = !DILocation(line: 639, column: 978, scope: !1326, atomGroup: 63, atomRank: 1)
!1401 = !DILocation(line: 639, column: 1028, scope: !1326)
!1402 = !DILocation(line: 639, column: 1006, scope: !1326)
!1403 = !DILocation(line: 639, column: 1034, scope: !1326, atomGroup: 64, atomRank: 2)
!1404 = !DILocation(line: 639, column: 998, scope: !1326)
!1405 = !DILocation(line: 639, column: 1003, scope: !1326, atomGroup: 64, atomRank: 1)
!1406 = !DILocation(line: 639, column: 1091, scope: !1326)
!1407 = !DILocation(line: 639, column: 1093, scope: !1326)
!1408 = !DILocation(line: 0, scope: !850, inlinedAt: !1409)
!1409 = distinct !DILocation(line: 639, column: 1041, scope: !1326)
!1410 = !DILocation(line: 248, column: 11, scope: !867, inlinedAt: !1409, atomGroup: 3, atomRank: 2)
!1411 = !DILocation(line: 248, column: 11, scope: !867, inlinedAt: !1409, atomGroup: 3, atomRank: 1)
!1412 = !DILocation(line: 249, column: 14, scope: !870, inlinedAt: !1409)
!1413 = !DILocation(line: 250, column: 5, scope: !870, inlinedAt: !1409)
!1414 = !DILocation(line: 250, column: 18, scope: !873, inlinedAt: !1409, atomGroup: 5, atomRank: 2)
!1415 = !DILocation(line: 0, scope: !873, inlinedAt: !1409)
!1416 = !DILocation(line: 250, column: 18, scope: !873, inlinedAt: !1409, atomGroup: 5, atomRank: 1)
!1417 = !DILocation(line: 251, column: 14, scope: !877, inlinedAt: !1409)
!1418 = !DILocation(line: 252, column: 5, scope: !877, inlinedAt: !1409)
!1419 = !DILocation(line: 253, column: 14, scope: !880, inlinedAt: !1409)
!1420 = !DILocation(line: 641, column: 386, scope: !1322)
!1421 = !DILocation(line: 641, column: 373, scope: !1322)
!1422 = !DILocation(line: 641, column: 373, scope: !1322, atomGroup: 78, atomRank: 2)
!1423 = !DILocation(line: 641, column: 373, scope: !1322, atomGroup: 78, atomRank: 1)
!1424 = !DILocation(line: 641, column: 416, scope: !1322)
!1425 = !DILocation(line: 641, column: 403, scope: !1322)
!1426 = !DILocation(line: 641, column: 403, scope: !1322, atomGroup: 79, atomRank: 2)
!1427 = !DILocation(line: 641, column: 403, scope: !1322, atomGroup: 79, atomRank: 1)
!1428 = !DILocation(line: 641, column: 446, scope: !1322)
!1429 = !DILocation(line: 641, column: 433, scope: !1322)
!1430 = !DILocation(line: 641, column: 433, scope: !1322, atomGroup: 80, atomRank: 2)
!1431 = !DILocation(line: 641, column: 463, scope: !1322, atomGroup: 81, atomRank: 2)
!1432 = !DILocation(line: 641, column: 463, scope: !1322, atomGroup: 81, atomRank: 1)
!1433 = !DILocation(line: 641, column: 498, scope: !1322)
!1434 = !DILocation(line: 641, column: 485, scope: !1322)
!1435 = !DILocation(line: 641, column: 485, scope: !1322, atomGroup: 82, atomRank: 2)
!1436 = !DILocation(line: 641, column: 485, scope: !1322, atomGroup: 82, atomRank: 1)
!1437 = !DILocation(line: 641, column: 528, scope: !1322)
!1438 = !DILocation(line: 641, column: 515, scope: !1322)
!1439 = !DILocation(line: 641, column: 515, scope: !1322, atomGroup: 83, atomRank: 2)
!1440 = !DILocation(line: 641, column: 515, scope: !1322, atomGroup: 83, atomRank: 1)
!1441 = !DILocation(line: 641, column: 558, scope: !1322)
!1442 = !DILocation(line: 641, column: 545, scope: !1322)
!1443 = !DILocation(line: 641, column: 545, scope: !1322, atomGroup: 84, atomRank: 2)
!1444 = !DILocation(line: 641, column: 575, scope: !1322, atomGroup: 85, atomRank: 2)
!1445 = !DILocation(line: 641, column: 575, scope: !1322, atomGroup: 85, atomRank: 1)
!1446 = !DILocation(line: 641, column: 610, scope: !1322)
!1447 = !DILocation(line: 641, column: 583, scope: !1322)
!1448 = !DILocation(line: 641, column: 591, scope: !1322)
!1449 = !DILocation(line: 641, column: 597, scope: !1322)
!1450 = !DILocation(line: 641, column: 597, scope: !1322, atomGroup: 86, atomRank: 2)
!1451 = !DILocation(line: 641, column: 597, scope: !1322, atomGroup: 86, atomRank: 1)
!1452 = !DILocation(line: 641, column: 640, scope: !1322)
!1453 = !DILocation(line: 641, column: 627, scope: !1322)
!1454 = !DILocation(line: 641, column: 627, scope: !1322, atomGroup: 87, atomRank: 2)
!1455 = !DILocation(line: 641, column: 627, scope: !1322, atomGroup: 87, atomRank: 1)
!1456 = !DILocation(line: 641, column: 670, scope: !1322)
!1457 = !DILocation(line: 641, column: 657, scope: !1322)
!1458 = !DILocation(line: 641, column: 657, scope: !1322, atomGroup: 88, atomRank: 2)
!1459 = !DILocation(line: 641, column: 687, scope: !1322, atomGroup: 89, atomRank: 2)
!1460 = !DILocation(line: 641, column: 687, scope: !1322, atomGroup: 89, atomRank: 1)
!1461 = !DILocation(line: 641, column: 722, scope: !1322)
!1462 = !DILocation(line: 641, column: 695, scope: !1322)
!1463 = !DILocation(line: 641, column: 703, scope: !1322)
!1464 = !DILocation(line: 641, column: 709, scope: !1322)
!1465 = !DILocation(line: 641, column: 709, scope: !1322, atomGroup: 90, atomRank: 2)
!1466 = !DILocation(line: 641, column: 709, scope: !1322, atomGroup: 90, atomRank: 1)
!1467 = !DILocation(line: 641, column: 752, scope: !1322)
!1468 = !DILocation(line: 641, column: 739, scope: !1322)
!1469 = !DILocation(line: 641, column: 739, scope: !1322, atomGroup: 91, atomRank: 2)
!1470 = !DILocation(line: 641, column: 739, scope: !1322, atomGroup: 91, atomRank: 1)
!1471 = !DILocation(line: 641, column: 782, scope: !1322)
!1472 = !DILocation(line: 641, column: 769, scope: !1322)
!1473 = !DILocation(line: 641, column: 769, scope: !1322, atomGroup: 92, atomRank: 2)
!1474 = !DILocation(line: 641, column: 799, scope: !1322, atomGroup: 93, atomRank: 2)
!1475 = !DILocation(line: 641, column: 799, scope: !1322, atomGroup: 93, atomRank: 1)
!1476 = !DILocation(line: 641, column: 817, scope: !1322, atomGroup: 94, atomRank: 1)
!1477 = !DILocation(line: 641, column: 835, scope: !1322)
!1478 = !DILocation(line: 641, column: 837, scope: !1322, atomGroup: 95, atomRank: 1)
!1479 = !DILocation(line: 641, column: 857, scope: !1322, atomGroup: 96, atomRank: 1)
!1480 = !DILocation(line: 641, column: 882, scope: !1322)
!1481 = !DILocation(line: 641, column: 884, scope: !1322, atomGroup: 97, atomRank: 1)
!1482 = !DILocation(line: 641, column: 904, scope: !1322, atomGroup: 98, atomRank: 1)
!1483 = !DILocation(line: 641, column: 922, scope: !1322)
!1484 = !DILocation(line: 641, column: 924, scope: !1322, atomGroup: 99, atomRank: 1)
!1485 = !DILocation(line: 641, column: 951, scope: !1322, atomGroup: 100, atomRank: 1)
!1486 = !DILocation(line: 641, column: 976, scope: !1322)
!1487 = !DILocation(line: 641, column: 978, scope: !1322, atomGroup: 101, atomRank: 1)
!1488 = !DILocation(line: 641, column: 1028, scope: !1322)
!1489 = !DILocation(line: 641, column: 1006, scope: !1322)
!1490 = !DILocation(line: 641, column: 1034, scope: !1322, atomGroup: 102, atomRank: 2)
!1491 = !DILocation(line: 641, column: 998, scope: !1322)
!1492 = !DILocation(line: 641, column: 1003, scope: !1322, atomGroup: 102, atomRank: 1)
!1493 = !DILocation(line: 641, column: 1091, scope: !1322)
!1494 = !DILocation(line: 641, column: 1093, scope: !1322)
!1495 = !DILocation(line: 0, scope: !850, inlinedAt: !1496)
!1496 = distinct !DILocation(line: 641, column: 1041, scope: !1322)
!1497 = !DILocation(line: 248, column: 11, scope: !867, inlinedAt: !1496, atomGroup: 3, atomRank: 2)
!1498 = !DILocation(line: 248, column: 11, scope: !867, inlinedAt: !1496, atomGroup: 3, atomRank: 1)
!1499 = !DILocation(line: 249, column: 14, scope: !870, inlinedAt: !1496)
!1500 = !DILocation(line: 250, column: 5, scope: !870, inlinedAt: !1496)
!1501 = !DILocation(line: 250, column: 18, scope: !873, inlinedAt: !1496, atomGroup: 5, atomRank: 2)
!1502 = !DILocation(line: 0, scope: !873, inlinedAt: !1496)
!1503 = !DILocation(line: 250, column: 18, scope: !873, inlinedAt: !1496, atomGroup: 5, atomRank: 1)
!1504 = !DILocation(line: 251, column: 14, scope: !877, inlinedAt: !1496)
!1505 = !DILocation(line: 252, column: 5, scope: !877, inlinedAt: !1496)
!1506 = !DILocation(line: 253, column: 14, scope: !880, inlinedAt: !1496)
!1507 = !DILocation(line: 255, column: 8, scope: !850, inlinedAt: !1496)
!1508 = !DILocation(line: 255, column: 14, scope: !850, inlinedAt: !1496)
!1509 = !DILocation(line: 255, column: 19, scope: !850, inlinedAt: !1496, atomGroup: 8, atomRank: 1)
!1510 = !DILocation(line: 256, column: 13, scope: !850, inlinedAt: !1496, atomGroup: 9, atomRank: 1)
!1511 = !DILocation(line: 0, scope: !1315, inlinedAt: !1512)
!1512 = distinct !DILocation(line: 642, column: 22, scope: !1513)
!1513 = distinct !DILexicalBlock(scope: !1323, file: !7, line: 642, column: 16)
!1514 = !DILocation(line: 260, column: 30, scope: !1315, inlinedAt: !1512, atomGroup: 1, atomRank: 2)
!1515 = !DILocation(line: 262, column: 62, scope: !1315, inlinedAt: !1512, atomGroup: 2, atomRank: 2)
!1516 = !DILocation(line: 262, column: 12, scope: !1315, inlinedAt: !1512, atomGroup: 2, atomRank: 1)
!1517 = !DILocation(line: 642, column: 59, scope: !1513)
!1518 = !DILocation(line: 642, column: 64, scope: !1513, atomGroup: 104, atomRank: 1)
!1519 = !DILocation(line: 642, column: 85, scope: !1513)
!1520 = !DILocation(line: 642, column: 90, scope: !1513, atomGroup: 105, atomRank: 1)
!1521 = !DILocation(line: 642, column: 111, scope: !1513, atomGroup: 106, atomRank: 1)
!1522 = !DILocation(line: 642, column: 123, scope: !1513)
!1523 = !DILocation(line: 642, column: 128, scope: !1513, atomGroup: 107, atomRank: 1)
!1524 = !DILocation(line: 642, column: 136, scope: !1513)
!1525 = !DILocation(line: 642, column: 141, scope: !1513, atomGroup: 108, atomRank: 1)
!1526 = !DILocation(line: 642, column: 166, scope: !1513)
!1527 = !DILocation(line: 642, column: 171, scope: !1513, atomGroup: 109, atomRank: 1)
!1528 = !DILocation(line: 642, column: 183, scope: !1513)
!1529 = !DILocation(line: 642, column: 188, scope: !1513, atomGroup: 110, atomRank: 1)
!1530 = !DILocation(line: 642, column: 199, scope: !1513)
!1531 = !DILocation(line: 642, column: 207, scope: !1513, atomGroup: 111, atomRank: 1)
!1532 = !DILocation(line: 642, column: 221, scope: !1513)
!1533 = !DILocation(line: 642, column: 232, scope: !1513, atomGroup: 112, atomRank: 1)
!1534 = !DILocation(line: 642, column: 246, scope: !1513)
!1535 = !DILocation(line: 642, column: 257, scope: !1513, atomGroup: 113, atomRank: 1)
!1536 = !DILocation(line: 642, column: 292, scope: !1513)
!1537 = !DILocation(line: 642, column: 297, scope: !1513)
!1538 = !DILocation(line: 642, column: 311, scope: !1513)
!1539 = !DILocation(line: 642, column: 303, scope: !1513)
!1540 = !DILocation(line: 642, column: 320, scope: !1513)
!1541 = !DILocation(line: 642, column: 330, scope: !1513, atomGroup: 114, atomRank: 3)
!1542 = !DILocation(line: 642, column: 284, scope: !1513, atomGroup: 114, atomRank: 2)
!1543 = !DILocation(line: 642, column: 271, scope: !1513)
!1544 = !DILocation(line: 642, column: 282, scope: !1513, atomGroup: 114, atomRank: 1)
!1545 = !DILocation(line: 642, column: 340, scope: !1513)
!1546 = !DILocation(line: 642, column: 342, scope: !1513, atomGroup: 115, atomRank: 1)
!1547 = !DILocation(line: 642, column: 386, scope: !1513)
!1548 = !DILocation(line: 642, column: 362, scope: !1513)
!1549 = !DILocation(line: 642, column: 367, scope: !1513)
!1550 = !DILocation(line: 642, column: 373, scope: !1513)
!1551 = !DILocation(line: 642, column: 373, scope: !1513, atomGroup: 116, atomRank: 2)
!1552 = !DILocation(line: 642, column: 373, scope: !1513, atomGroup: 116, atomRank: 1)
!1553 = !DILocation(line: 642, column: 416, scope: !1513)
!1554 = !DILocation(line: 642, column: 403, scope: !1513)
!1555 = !DILocation(line: 642, column: 403, scope: !1513, atomGroup: 117, atomRank: 2)
!1556 = !DILocation(line: 642, column: 403, scope: !1513, atomGroup: 117, atomRank: 1)
!1557 = !DILocation(line: 642, column: 446, scope: !1513)
!1558 = !DILocation(line: 642, column: 433, scope: !1513)
!1559 = !DILocation(line: 642, column: 433, scope: !1513, atomGroup: 118, atomRank: 2)
!1560 = !DILocation(line: 642, column: 463, scope: !1513, atomGroup: 119, atomRank: 2)
!1561 = !DILocation(line: 642, column: 463, scope: !1513, atomGroup: 119, atomRank: 1)
!1562 = !DILocation(line: 642, column: 498, scope: !1513)
!1563 = !DILocation(line: 642, column: 471, scope: !1513)
!1564 = !DILocation(line: 642, column: 479, scope: !1513)
!1565 = !DILocation(line: 642, column: 485, scope: !1513)
!1566 = !DILocation(line: 642, column: 485, scope: !1513, atomGroup: 120, atomRank: 2)
!1567 = !DILocation(line: 642, column: 485, scope: !1513, atomGroup: 120, atomRank: 1)
!1568 = !DILocation(line: 642, column: 528, scope: !1513)
!1569 = !DILocation(line: 642, column: 515, scope: !1513)
!1570 = !DILocation(line: 642, column: 515, scope: !1513, atomGroup: 121, atomRank: 2)
!1571 = !DILocation(line: 642, column: 515, scope: !1513, atomGroup: 121, atomRank: 1)
!1572 = !DILocation(line: 642, column: 558, scope: !1513)
!1573 = !DILocation(line: 642, column: 545, scope: !1513)
!1574 = !DILocation(line: 642, column: 545, scope: !1513, atomGroup: 122, atomRank: 2)
!1575 = !DILocation(line: 642, column: 575, scope: !1513, atomGroup: 123, atomRank: 2)
!1576 = !DILocation(line: 642, column: 575, scope: !1513, atomGroup: 123, atomRank: 1)
!1577 = !DILocation(line: 642, column: 610, scope: !1513)
!1578 = !DILocation(line: 642, column: 583, scope: !1513)
!1579 = !DILocation(line: 642, column: 591, scope: !1513)
!1580 = !DILocation(line: 642, column: 597, scope: !1513)
!1581 = !DILocation(line: 642, column: 597, scope: !1513, atomGroup: 124, atomRank: 2)
!1582 = !DILocation(line: 642, column: 597, scope: !1513, atomGroup: 124, atomRank: 1)
!1583 = !DILocation(line: 642, column: 640, scope: !1513)
!1584 = !DILocation(line: 642, column: 627, scope: !1513)
!1585 = !DILocation(line: 642, column: 627, scope: !1513, atomGroup: 125, atomRank: 2)
!1586 = !DILocation(line: 642, column: 627, scope: !1513, atomGroup: 125, atomRank: 1)
!1587 = !DILocation(line: 642, column: 670, scope: !1513)
!1588 = !DILocation(line: 642, column: 657, scope: !1513)
!1589 = !DILocation(line: 642, column: 657, scope: !1513, atomGroup: 126, atomRank: 2)
!1590 = !DILocation(line: 642, column: 687, scope: !1513, atomGroup: 127, atomRank: 2)
!1591 = !DILocation(line: 642, column: 687, scope: !1513, atomGroup: 127, atomRank: 1)
!1592 = !DILocation(line: 642, column: 722, scope: !1513)
!1593 = !DILocation(line: 642, column: 695, scope: !1513)
!1594 = !DILocation(line: 642, column: 703, scope: !1513)
!1595 = !DILocation(line: 642, column: 709, scope: !1513)
!1596 = !DILocation(line: 642, column: 709, scope: !1513, atomGroup: 128, atomRank: 2)
!1597 = !DILocation(line: 642, column: 709, scope: !1513, atomGroup: 128, atomRank: 1)
!1598 = !DILocation(line: 642, column: 752, scope: !1513)
!1599 = !DILocation(line: 642, column: 739, scope: !1513)
!1600 = !DILocation(line: 642, column: 739, scope: !1513, atomGroup: 129, atomRank: 2)
!1601 = !DILocation(line: 642, column: 739, scope: !1513, atomGroup: 129, atomRank: 1)
!1602 = !DILocation(line: 642, column: 782, scope: !1513)
!1603 = !DILocation(line: 642, column: 769, scope: !1513)
!1604 = !DILocation(line: 642, column: 769, scope: !1513, atomGroup: 130, atomRank: 2)
!1605 = !DILocation(line: 642, column: 799, scope: !1513, atomGroup: 131, atomRank: 2)
!1606 = !DILocation(line: 642, column: 799, scope: !1513, atomGroup: 131, atomRank: 1)
!1607 = !DILocation(line: 642, column: 817, scope: !1513, atomGroup: 132, atomRank: 1)
!1608 = !DILocation(line: 642, column: 835, scope: !1513)
!1609 = !DILocation(line: 642, column: 837, scope: !1513, atomGroup: 133, atomRank: 1)
!1610 = !DILocation(line: 642, column: 857, scope: !1513, atomGroup: 134, atomRank: 1)
!1611 = !DILocation(line: 642, column: 882, scope: !1513)
!1612 = !DILocation(line: 642, column: 884, scope: !1513, atomGroup: 135, atomRank: 1)
!1613 = !DILocation(line: 642, column: 904, scope: !1513, atomGroup: 136, atomRank: 1)
!1614 = !DILocation(line: 642, column: 922, scope: !1513)
!1615 = !DILocation(line: 642, column: 924, scope: !1513, atomGroup: 137, atomRank: 1)
!1616 = !DILocation(line: 642, column: 951, scope: !1513, atomGroup: 138, atomRank: 1)
!1617 = !DILocation(line: 642, column: 976, scope: !1513)
!1618 = !DILocation(line: 642, column: 978, scope: !1513, atomGroup: 139, atomRank: 1)
!1619 = !DILocation(line: 642, column: 1028, scope: !1513)
!1620 = !DILocation(line: 642, column: 1006, scope: !1513)
!1621 = !DILocation(line: 642, column: 1034, scope: !1513, atomGroup: 140, atomRank: 2)
!1622 = !DILocation(line: 642, column: 998, scope: !1513)
!1623 = !DILocation(line: 642, column: 1003, scope: !1513, atomGroup: 140, atomRank: 1)
!1624 = !DILocation(line: 642, column: 1091, scope: !1513)
!1625 = !DILocation(line: 642, column: 1093, scope: !1513)
!1626 = !DILocation(line: 0, scope: !850, inlinedAt: !1627)
!1627 = distinct !DILocation(line: 642, column: 1041, scope: !1513)
!1628 = !DILocation(line: 248, column: 11, scope: !867, inlinedAt: !1627, atomGroup: 3, atomRank: 2)
!1629 = !DILocation(line: 248, column: 11, scope: !867, inlinedAt: !1627, atomGroup: 3, atomRank: 1)
!1630 = !DILocation(line: 249, column: 14, scope: !870, inlinedAt: !1627)
!1631 = !DILocation(line: 250, column: 5, scope: !870, inlinedAt: !1627)
!1632 = !DILocation(line: 250, column: 18, scope: !873, inlinedAt: !1627, atomGroup: 5, atomRank: 2)
!1633 = !DILocation(line: 0, scope: !873, inlinedAt: !1627)
!1634 = !DILocation(line: 250, column: 18, scope: !873, inlinedAt: !1627, atomGroup: 5, atomRank: 1)
!1635 = !DILocation(line: 251, column: 14, scope: !877, inlinedAt: !1627)
!1636 = !DILocation(line: 252, column: 5, scope: !877, inlinedAt: !1627)
!1637 = !DILocation(line: 253, column: 14, scope: !880, inlinedAt: !1627)
!1638 = !DILocation(line: 255, column: 8, scope: !850, inlinedAt: !1329)
!1639 = !DILocation(line: 255, column: 14, scope: !850, inlinedAt: !1329)
!1640 = !DILocation(line: 255, column: 19, scope: !850, inlinedAt: !1329, atomGroup: 254, atomRank: 1)
!1641 = !DILocation(line: 256, column: 13, scope: !850, inlinedAt: !1329, atomGroup: 253, atomRank: 1)
!1642 = !DILocation(line: 618, column: 26, scope: !1258, atomGroup: 141, atomRank: 2)
!1643 = !DILocation(line: 618, column: 34, scope: !1258, atomGroup: 142, atomRank: 2)
!1644 = !DILocation(line: 618, column: 19, scope: !1258, atomGroup: 8, atomRank: 1)
!1645 = !DILocation(line: 618, column: 5, scope: !1170, atomGroup: 9, atomRank: 1)
!1646 = distinct !{!1646, !1647, !1648}
!1647 = !DILocation(line: 618, column: 5, scope: !1170)
!1648 = !DILocation(line: 644, column: 5, scope: !1170)
!1649 = !DILocation(line: 645, column: 5, scope: !1170)
!1650 = !DILocation(line: 646, column: 1, scope: !1170)
!1651 = !DILocation(line: 646, column: 1, scope: !1170, atomGroup: 144, atomRank: 1)
!1652 = distinct !DISubprogram(name: "Port_ChargeBoltsBind", scope: !7, file: !7, line: 651, type: !1653, scopeLine: 651, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1655, keyInstructions: true)
!1653 = !DISubroutineType(types: !1654)
!1654 = !{null, !71}
!1655 = !{!1656}
!1656 = !DILocalVariable(name: "pack", arg: 1, scope: !1652, file: !7, line: 651, type: !71)
!1657 = !DILocation(line: 0, scope: !1652)
!1658 = !DILocation(line: 652, column: 5, scope: !1652)
!1659 = !DILocation(line: 653, column: 20, scope: !1652, atomGroup: 1, atomRank: 1)
!1660 = !DILocation(line: 654, column: 22, scope: !1652, atomGroup: 2, atomRank: 1)
!1661 = !DILocation(line: 655, column: 22, scope: !1652, atomGroup: 3, atomRank: 1)
!1662 = !DILocation(line: 656, column: 30, scope: !1652, atomGroup: 4, atomRank: 3)
!1663 = !DILocation(line: 656, column: 30, scope: !1652, atomGroup: 4, atomRank: 2)
!1664 = !DILocation(line: 656, column: 23, scope: !1652, atomGroup: 4, atomRank: 1)
!1665 = !DILocation(line: 657, column: 9, scope: !1666, atomGroup: 5, atomRank: 1)
!1666 = distinct !DILexicalBlock(scope: !1652, file: !7, line: 657, column: 9)
!1667 = !DILocation(line: 657, column: 15, scope: !1666)
!1668 = !DILocation(line: 658, column: 1, scope: !1652, atomGroup: 6, atomRank: 1)
!1669 = distinct !DISubprogram(name: "Port_ChargeBoltsUpdate", scope: !7, file: !7, line: 660, type: !1670, scopeLine: 660, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1672, keyInstructions: true)
!1670 = !DISubroutineType(types: !1671)
!1671 = !{null, !68, !68}
!1672 = !{!1673, !1674, !1675, !1676}
!1673 = !DILocalVariable(name: "level", arg: 1, scope: !1669, file: !7, line: 660, type: !68)
!1674 = !DILocalVariable(name: "stopped", arg: 2, scope: !1669, file: !7, line: 660, type: !68)
!1675 = !DILocalVariable(name: "i", scope: !1669, file: !7, line: 661, type: !68)
!1676 = !DILocalVariable(name: "bolt", scope: !1677, file: !7, line: 673, type: !937)
!1677 = distinct !DILexicalBlock(scope: !1678, file: !7, line: 672, column: 29)
!1678 = distinct !DILexicalBlock(scope: !1669, file: !7, line: 672, column: 5)
!1679 = !DILocation(line: 0, scope: !1669)
!1680 = !DILocation(line: 662, column: 10, scope: !1681)
!1681 = distinct !DILexicalBlock(scope: !1669, file: !7, line: 662, column: 9)
!1682 = !DILocation(line: 662, column: 10, scope: !1681, atomGroup: 1, atomRank: 2)
!1683 = !DILocation(line: 662, column: 28, scope: !1681, atomGroup: 1, atomRank: 1)
!1684 = !DILocation(line: 663, column: 13, scope: !1685)
!1685 = distinct !DILexicalBlock(scope: !1686, file: !7, line: 663, column: 13)
!1686 = distinct !DILexicalBlock(scope: !1681, file: !7, line: 662, column: 39)
!1687 = !DILocation(line: 663, column: 13, scope: !1685, atomGroup: 3, atomRank: 1)
!1688 = !DILocation(line: 664, column: 13, scope: !1689)
!1689 = distinct !DILexicalBlock(scope: !1685, file: !7, line: 663, column: 31)
!1690 = !DILocation(line: 665, column: 30, scope: !1689, atomGroup: 4, atomRank: 1)
!1691 = !DILocation(line: 666, column: 9, scope: !1689)
!1692 = !DILocation(line: 669, column: 5, scope: !1669)
!1693 = !DILocation(line: 670, column: 9, scope: !1694, atomGroup: 6, atomRank: 2)
!1694 = distinct !DILexicalBlock(scope: !1669, file: !7, line: 670, column: 9)
!1695 = !DILocation(line: 670, column: 9, scope: !1694, atomGroup: 6, atomRank: 1)
!1696 = !DILocation(line: 671, column: 22, scope: !1669, atomGroup: 8, atomRank: 1)
!1697 = !DILocation(line: 0, scope: !1677)
!1698 = !DILocation(line: 674, column: 19, scope: !1699)
!1699 = distinct !DILexicalBlock(scope: !1677, file: !7, line: 674, column: 13)
!1700 = !DILocation(line: 674, column: 13, scope: !1699, atomGroup: 13, atomRank: 2)
!1701 = !DILocation(line: 674, column: 13, scope: !1699, atomGroup: 13, atomRank: 1)
!1702 = !DILocation(line: 674, column: 35, scope: !1699, atomGroup: 14, atomRank: 2)
!1703 = !DILocation(line: 674, column: 35, scope: !1699, atomGroup: 14, atomRank: 1)
!1704 = !DILocation(line: 674, column: 25, scope: !1699)
!1705 = !DILocation(line: 675, column: 24, scope: !1706)
!1706 = distinct !DILexicalBlock(scope: !1699, file: !7, line: 675, column: 18)
!1707 = !DILocation(line: 675, column: 18, scope: !1706, atomGroup: 15, atomRank: 2)
!1708 = !DILocation(line: 675, column: 18, scope: !1706, atomGroup: 15, atomRank: 1)
!1709 = !DILocation(line: 675, column: 40, scope: !1706, atomGroup: 16, atomRank: 2)
!1710 = !DILocation(line: 675, column: 40, scope: !1706, atomGroup: 16, atomRank: 1)
!1711 = !DILocation(line: 675, column: 30, scope: !1706)
!1712 = !DILocation(line: 676, column: 14, scope: !1706)
!1713 = !DILocation(line: 674, column: 13, scope: !1699, atomGroup: 258, atomRank: 2)
!1714 = !DILocation(line: 674, column: 13, scope: !1699, atomGroup: 258, atomRank: 1)
!1715 = !DILocation(line: 674, column: 35, scope: !1699, atomGroup: 259, atomRank: 2)
!1716 = !DILocation(line: 674, column: 35, scope: !1699, atomGroup: 259, atomRank: 1)
!1717 = !DILocation(line: 675, column: 18, scope: !1706, atomGroup: 260, atomRank: 2)
!1718 = !DILocation(line: 675, column: 18, scope: !1706, atomGroup: 260, atomRank: 1)
!1719 = !DILocation(line: 675, column: 40, scope: !1706, atomGroup: 261, atomRank: 2)
!1720 = !DILocation(line: 675, column: 40, scope: !1706, atomGroup: 261, atomRank: 1)
!1721 = !DILocation(line: 674, column: 13, scope: !1699, atomGroup: 266, atomRank: 2)
!1722 = !DILocation(line: 674, column: 13, scope: !1699, atomGroup: 266, atomRank: 1)
!1723 = !DILocation(line: 674, column: 35, scope: !1699, atomGroup: 267, atomRank: 2)
!1724 = !DILocation(line: 674, column: 35, scope: !1699, atomGroup: 267, atomRank: 1)
!1725 = !DILocation(line: 675, column: 18, scope: !1706, atomGroup: 268, atomRank: 2)
!1726 = !DILocation(line: 675, column: 18, scope: !1706, atomGroup: 268, atomRank: 1)
!1727 = !DILocation(line: 675, column: 40, scope: !1706, atomGroup: 269, atomRank: 2)
!1728 = !DILocation(line: 675, column: 40, scope: !1706, atomGroup: 269, atomRank: 1)
!1729 = !DILocation(line: 674, column: 13, scope: !1699, atomGroup: 274, atomRank: 2)
!1730 = !DILocation(line: 674, column: 13, scope: !1699, atomGroup: 274, atomRank: 1)
!1731 = !DILocation(line: 674, column: 35, scope: !1699, atomGroup: 275, atomRank: 2)
!1732 = !DILocation(line: 674, column: 35, scope: !1699, atomGroup: 275, atomRank: 1)
!1733 = !DILocation(line: 675, column: 18, scope: !1706, atomGroup: 276, atomRank: 2)
!1734 = !DILocation(line: 675, column: 18, scope: !1706, atomGroup: 276, atomRank: 1)
!1735 = !DILocation(line: 675, column: 40, scope: !1706, atomGroup: 277, atomRank: 2)
!1736 = !DILocation(line: 675, column: 40, scope: !1706, atomGroup: 277, atomRank: 1)
!1737 = !DILocation(line: 678, column: 1, scope: !1669, atomGroup: 19, atomRank: 1)
!1738 = distinct !DISubprogram(name: "storm_spawn_bolt", scope: !7, file: !7, line: 742, type: !1739, scopeLine: 742, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1742, keyInstructions: true)
!1739 = !DISubroutineType(types: !1740)
!1740 = !{null, !1173, !950, !1741}
!1741 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!1742 = !{!1743, !1744, !1745, !1746, !1747, !1748, !1749, !1750, !1751}
!1743 = !DILocalVariable(name: "work", arg: 1, scope: !1738, file: !7, line: 742, type: !1173)
!1744 = !DILocalVariable(name: "bolt", arg: 2, scope: !1738, file: !7, line: 742, type: !950)
!1745 = !DILocalVariable(name: "rng", arg: 3, scope: !1738, file: !7, line: 742, type: !1741)
!1746 = !DILocalVariable(name: "d", scope: !1738, file: !7, line: 750, type: !88)
!1747 = !DILocalVariable(name: "dist", scope: !1738, file: !7, line: 751, type: !35)
!1748 = !DILocalVariable(name: "other", scope: !1738, file: !7, line: 752, type: !937)
!1749 = !DILocalVariable(name: "i", scope: !1738, file: !7, line: 753, type: !67)
!1750 = !DILocalVariable(name: "r", scope: !1738, file: !7, line: 754, type: !67)
!1751 = !DILocalVariable(name: "r2", scope: !1738, file: !7, line: 755, type: !67)
!1752 = distinct !DIAssignID()
!1753 = !DILocation(line: 0, scope: !1738)
!1754 = !DILocation(line: 750, column: 5, scope: !1738)
!1755 = !DILocalVariable(name: "state", arg: 1, scope: !1756, file: !7, line: 466, type: !1741)
!1756 = distinct !DISubprogram(name: "storm_random", scope: !7, file: !7, line: 466, type: !1757, scopeLine: 466, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1759, keyInstructions: true)
!1757 = !DISubroutineType(types: !1758)
!1758 = !{!67, !1741}
!1759 = !{!1755}
!1760 = !DILocation(line: 0, scope: !1756, inlinedAt: !1761)
!1761 = distinct !DILocation(line: 757, column: 19, scope: !1738)
!1762 = !DILocation(line: 467, column: 10, scope: !1763, inlinedAt: !1761, atomGroup: 1, atomRank: 2)
!1763 = distinct !DILexicalBlock(scope: !1756, file: !7, line: 467, column: 9)
!1764 = !DILocation(line: 467, column: 9, scope: !1763, inlinedAt: !1761, atomGroup: 1, atomRank: 1)
!1765 = !DILocation(line: 467, column: 24, scope: !1763, inlinedAt: !1761, atomGroup: 2, atomRank: 2)
!1766 = !DILocation(line: 0, scope: !1756, inlinedAt: !1767)
!1767 = distinct !DILocation(line: 758, column: 20, scope: !1738)
!1768 = !DILocation(line: 467, column: 24, scope: !1763, inlinedAt: !1767, atomGroup: 2, atomRank: 2)
!1769 = !DILocation(line: 758, column: 38, scope: !1738)
!1770 = !DILocation(line: 758, column: 47, scope: !1738, atomGroup: 146, atomRank: 3)
!1771 = !DILocation(line: 758, column: 19, scope: !1738, atomGroup: 146, atomRank: 2)
!1772 = !DILocation(line: 758, column: 17, scope: !1738, atomGroup: 146, atomRank: 1)
!1773 = !DILocation(line: 759, column: 15, scope: !1738)
!1774 = !DILocation(line: 759, column: 17, scope: !1738, atomGroup: 147, atomRank: 1)
!1775 = !DILocation(line: 0, scope: !1756, inlinedAt: !1776)
!1776 = distinct !DILocation(line: 760, column: 20, scope: !1738)
!1777 = !DILocation(line: 467, column: 24, scope: !1763, inlinedAt: !1776, atomGroup: 2, atomRank: 2)
!1778 = !DILocation(line: 467, column: 17, scope: !1763, inlinedAt: !1776, atomGroup: 2, atomRank: 1)
!1779 = !DILocation(line: 468, column: 15, scope: !1756, inlinedAt: !1761)
!1780 = !DILocation(line: 468, column: 22, scope: !1756, inlinedAt: !1761)
!1781 = !DILocation(line: 468, column: 12, scope: !1756, inlinedAt: !1761, atomGroup: 3, atomRank: 2)
!1782 = !DILocation(line: 469, column: 22, scope: !1756, inlinedAt: !1761)
!1783 = !DILocation(line: 469, column: 12, scope: !1756, inlinedAt: !1761, atomGroup: 4, atomRank: 2)
!1784 = !DILocation(line: 470, column: 22, scope: !1756, inlinedAt: !1761)
!1785 = !DILocation(line: 470, column: 12, scope: !1756, inlinedAt: !1761, atomGroup: 5, atomRank: 2)
!1786 = !DILocation(line: 468, column: 22, scope: !1756, inlinedAt: !1767)
!1787 = !DILocation(line: 468, column: 12, scope: !1756, inlinedAt: !1767, atomGroup: 3, atomRank: 2)
!1788 = !DILocation(line: 469, column: 22, scope: !1756, inlinedAt: !1767)
!1789 = !DILocation(line: 469, column: 12, scope: !1756, inlinedAt: !1767, atomGroup: 4, atomRank: 2)
!1790 = !DILocation(line: 470, column: 22, scope: !1756, inlinedAt: !1767)
!1791 = !DILocation(line: 470, column: 12, scope: !1756, inlinedAt: !1767, atomGroup: 5, atomRank: 2)
!1792 = !DILocation(line: 470, column: 12, scope: !1756, inlinedAt: !1767, atomGroup: 5, atomRank: 1)
!1793 = !DILocation(line: 758, column: 47, scope: !1738, atomGroup: 2, atomRank: 3)
!1794 = !DILocation(line: 758, column: 19, scope: !1738, atomGroup: 2, atomRank: 2)
!1795 = !DILocation(line: 758, column: 17, scope: !1738, atomGroup: 2, atomRank: 1)
!1796 = !DILocation(line: 759, column: 17, scope: !1738, atomGroup: 3, atomRank: 1)
!1797 = !DILocation(line: 468, column: 15, scope: !1756, inlinedAt: !1776)
!1798 = !DILocation(line: 468, column: 22, scope: !1756, inlinedAt: !1776)
!1799 = !DILocation(line: 468, column: 12, scope: !1756, inlinedAt: !1776, atomGroup: 3, atomRank: 2)
!1800 = !DILocation(line: 469, column: 22, scope: !1756, inlinedAt: !1776)
!1801 = !DILocation(line: 469, column: 12, scope: !1756, inlinedAt: !1776, atomGroup: 4, atomRank: 2)
!1802 = !DILocation(line: 470, column: 22, scope: !1756, inlinedAt: !1776)
!1803 = !DILocation(line: 470, column: 12, scope: !1756, inlinedAt: !1776, atomGroup: 5, atomRank: 2)
!1804 = !DILocation(line: 470, column: 12, scope: !1756, inlinedAt: !1776, atomGroup: 5, atomRank: 1)
!1805 = !DILocation(line: 471, column: 5, scope: !1756, inlinedAt: !1776, atomGroup: 6, atomRank: 1)
!1806 = !DILocation(line: 757, column: 37, scope: !1738)
!1807 = !DILocation(line: 757, column: 55, scope: !1738, atomGroup: 1, atomRank: 2)
!1808 = !DILocation(line: 760, column: 38, scope: !1738)
!1809 = !DILocation(line: 760, column: 46, scope: !1738, atomGroup: 4, atomRank: 3)
!1810 = !DILocation(line: 760, column: 19, scope: !1738, atomGroup: 4, atomRank: 2)
!1811 = !DILocation(line: 760, column: 15, scope: !1738)
!1812 = !DILocation(line: 760, column: 17, scope: !1738, atomGroup: 4, atomRank: 1)
!1813 = !DILocation(line: 761, column: 15, scope: !1738)
!1814 = !DILocation(line: 761, column: 17, scope: !1738, atomGroup: 5, atomRank: 1)
!1815 = !DILocation(line: 762, column: 19, scope: !1816)
!1816 = distinct !DILexicalBlock(scope: !1738, file: !7, line: 762, column: 9)
!1817 = !DILocation(line: 762, column: 21, scope: !1816, atomGroup: 6, atomRank: 2)
!1818 = !DILocation(line: 762, column: 31, scope: !1816, atomGroup: 6, atomRank: 1)
!1819 = !DILocation(line: 763, column: 21, scope: !1820, atomGroup: 8, atomRank: 1)
!1820 = distinct !DILexicalBlock(scope: !1816, file: !7, line: 762, column: 57)
!1821 = !DILocation(line: 764, column: 5, scope: !1820)
!1822 = !DILocation(line: 765, column: 5, scope: !1738)
!1823 = !DILocation(line: 766, column: 5, scope: !1738)
!1824 = !DILocation(line: 0, scope: !1756, inlinedAt: !1825)
!1825 = distinct !DILocation(line: 767, column: 41, scope: !1738)
!1826 = !DILocation(line: 467, column: 9, scope: !1763, inlinedAt: !1825, atomGroup: 1, atomRank: 1)
!1827 = !DILocation(line: 467, column: 24, scope: !1763, inlinedAt: !1825, atomGroup: 2, atomRank: 2)
!1828 = !DILocation(line: 767, column: 75, scope: !1738, atomGroup: 148, atomRank: 2)
!1829 = !DILocation(line: 767, column: 27, scope: !1738)
!1830 = !DILocation(line: 767, column: 32, scope: !1738, atomGroup: 149, atomRank: 1)
!1831 = !DILocation(line: 767, column: 11, scope: !1738)
!1832 = !DILocation(line: 767, column: 19, scope: !1738, atomGroup: 148, atomRank: 1)
!1833 = !DILocation(line: 0, scope: !1756, inlinedAt: !1834)
!1834 = distinct !DILocation(line: 768, column: 23, scope: !1738)
!1835 = !DILocation(line: 467, column: 24, scope: !1763, inlinedAt: !1834, atomGroup: 2, atomRank: 2)
!1836 = !DILocation(line: 768, column: 41, scope: !1738, atomGroup: 150, atomRank: 2)
!1837 = !DILocation(line: 768, column: 11, scope: !1738)
!1838 = !DILocation(line: 768, column: 16, scope: !1738, atomGroup: 150, atomRank: 1)
!1839 = !DILocation(line: 0, scope: !1756, inlinedAt: !1840)
!1840 = distinct !DILocation(line: 769, column: 9, scope: !1738)
!1841 = !DILocation(line: 467, column: 24, scope: !1763, inlinedAt: !1840, atomGroup: 2, atomRank: 2)
!1842 = !DILocation(line: 0, scope: !1756, inlinedAt: !1843)
!1843 = distinct !DILocation(line: 770, column: 10, scope: !1738)
!1844 = !DILocation(line: 467, column: 24, scope: !1763, inlinedAt: !1843, atomGroup: 2, atomRank: 2)
!1845 = !DILocation(line: 770, column: 28, scope: !1738, atomGroup: 151, atomRank: 2)
!1846 = !DILocation(line: 771, column: 17, scope: !1738, atomGroup: 152, atomRank: 1)
!1847 = !DILocation(line: 772, column: 21, scope: !1738)
!1848 = !DILocation(line: 772, column: 26, scope: !1738)
!1849 = !DILocation(line: 772, column: 31, scope: !1738, atomGroup: 153, atomRank: 2)
!1850 = !DILocation(line: 772, column: 11, scope: !1738)
!1851 = !DILocation(line: 772, column: 16, scope: !1738, atomGroup: 153, atomRank: 1)
!1852 = !DILocation(line: 0, scope: !1756, inlinedAt: !1853)
!1853 = distinct !DILocation(line: 773, column: 5, scope: !1738)
!1854 = !DILocation(line: 467, column: 24, scope: !1763, inlinedAt: !1853, atomGroup: 2, atomRank: 2)
!1855 = !DILocation(line: 774, column: 11, scope: !1738)
!1856 = !DILocation(line: 774, column: 16, scope: !1738, atomGroup: 16, atomRank: 1)
!1857 = !DILocation(line: 775, column: 14, scope: !1858, atomGroup: 17, atomRank: 2)
!1858 = distinct !DILexicalBlock(scope: !1738, file: !7, line: 775, column: 9)
!1859 = !DILocation(line: 775, column: 14, scope: !1858, atomGroup: 17, atomRank: 1)
!1860 = !DILocation(line: 468, column: 15, scope: !1756, inlinedAt: !1825)
!1861 = !DILocation(line: 468, column: 22, scope: !1756, inlinedAt: !1825)
!1862 = !DILocation(line: 468, column: 12, scope: !1756, inlinedAt: !1825, atomGroup: 3, atomRank: 2)
!1863 = !DILocation(line: 469, column: 22, scope: !1756, inlinedAt: !1825)
!1864 = !DILocation(line: 469, column: 12, scope: !1756, inlinedAt: !1825, atomGroup: 4, atomRank: 2)
!1865 = !DILocation(line: 470, column: 22, scope: !1756, inlinedAt: !1825)
!1866 = !DILocation(line: 470, column: 12, scope: !1756, inlinedAt: !1825, atomGroup: 5, atomRank: 2)
!1867 = !DILocation(line: 470, column: 12, scope: !1756, inlinedAt: !1825, atomGroup: 5, atomRank: 1)
!1868 = !DILocation(line: 767, column: 75, scope: !1738, atomGroup: 9, atomRank: 2)
!1869 = !DILocation(line: 767, column: 32, scope: !1738, atomGroup: 10, atomRank: 1)
!1870 = !DILocation(line: 767, column: 19, scope: !1738, atomGroup: 9, atomRank: 1)
!1871 = !DILocation(line: 468, column: 15, scope: !1756, inlinedAt: !1834)
!1872 = !DILocation(line: 468, column: 22, scope: !1756, inlinedAt: !1834)
!1873 = !DILocation(line: 468, column: 12, scope: !1756, inlinedAt: !1834, atomGroup: 3, atomRank: 2)
!1874 = !DILocation(line: 469, column: 22, scope: !1756, inlinedAt: !1834)
!1875 = !DILocation(line: 469, column: 12, scope: !1756, inlinedAt: !1834, atomGroup: 4, atomRank: 2)
!1876 = !DILocation(line: 470, column: 22, scope: !1756, inlinedAt: !1834)
!1877 = !DILocation(line: 470, column: 12, scope: !1756, inlinedAt: !1834, atomGroup: 5, atomRank: 2)
!1878 = !DILocation(line: 470, column: 12, scope: !1756, inlinedAt: !1834, atomGroup: 5, atomRank: 1)
!1879 = !DILocation(line: 471, column: 25, scope: !1756, inlinedAt: !1834, atomGroup: 6, atomRank: 2)
!1880 = !DILocation(line: 768, column: 41, scope: !1738, atomGroup: 11, atomRank: 2)
!1881 = !DILocation(line: 768, column: 16, scope: !1738, atomGroup: 11, atomRank: 1)
!1882 = !DILocation(line: 468, column: 15, scope: !1756, inlinedAt: !1840)
!1883 = !DILocation(line: 468, column: 22, scope: !1756, inlinedAt: !1840)
!1884 = !DILocation(line: 468, column: 12, scope: !1756, inlinedAt: !1840, atomGroup: 3, atomRank: 2)
!1885 = !DILocation(line: 469, column: 22, scope: !1756, inlinedAt: !1840)
!1886 = !DILocation(line: 469, column: 12, scope: !1756, inlinedAt: !1840, atomGroup: 4, atomRank: 2)
!1887 = !DILocation(line: 470, column: 22, scope: !1756, inlinedAt: !1840)
!1888 = !DILocation(line: 470, column: 12, scope: !1756, inlinedAt: !1840, atomGroup: 5, atomRank: 2)
!1889 = !DILocation(line: 468, column: 22, scope: !1756, inlinedAt: !1843)
!1890 = !DILocation(line: 468, column: 12, scope: !1756, inlinedAt: !1843, atomGroup: 3, atomRank: 2)
!1891 = !DILocation(line: 469, column: 22, scope: !1756, inlinedAt: !1843)
!1892 = !DILocation(line: 469, column: 12, scope: !1756, inlinedAt: !1843, atomGroup: 4, atomRank: 2)
!1893 = !DILocation(line: 470, column: 22, scope: !1756, inlinedAt: !1843)
!1894 = !DILocation(line: 470, column: 12, scope: !1756, inlinedAt: !1843, atomGroup: 5, atomRank: 2)
!1895 = !DILocation(line: 470, column: 12, scope: !1756, inlinedAt: !1843, atomGroup: 5, atomRank: 1)
!1896 = !DILocation(line: 770, column: 28, scope: !1738, atomGroup: 13, atomRank: 2)
!1897 = !DILocation(line: 771, column: 17, scope: !1738, atomGroup: 14, atomRank: 1)
!1898 = !DILocation(line: 772, column: 31, scope: !1738, atomGroup: 15, atomRank: 2)
!1899 = !DILocation(line: 772, column: 16, scope: !1738, atomGroup: 15, atomRank: 1)
!1900 = !DILocation(line: 468, column: 15, scope: !1756, inlinedAt: !1853)
!1901 = !DILocation(line: 468, column: 22, scope: !1756, inlinedAt: !1853)
!1902 = !DILocation(line: 468, column: 12, scope: !1756, inlinedAt: !1853, atomGroup: 3, atomRank: 2)
!1903 = !DILocation(line: 469, column: 22, scope: !1756, inlinedAt: !1853)
!1904 = !DILocation(line: 469, column: 12, scope: !1756, inlinedAt: !1853, atomGroup: 4, atomRank: 2)
!1905 = !DILocation(line: 470, column: 22, scope: !1756, inlinedAt: !1853)
!1906 = !DILocation(line: 470, column: 12, scope: !1756, inlinedAt: !1853, atomGroup: 5, atomRank: 2)
!1907 = !DILocation(line: 470, column: 12, scope: !1756, inlinedAt: !1853, atomGroup: 5, atomRank: 1)
!1908 = !DILocation(line: 774, column: 16, scope: !1738, atomGroup: 154, atomRank: 1)
!1909 = !DILocation(line: 775, column: 14, scope: !1858, atomGroup: 155, atomRank: 2)
!1910 = !DILocation(line: 775, column: 14, scope: !1858, atomGroup: 155, atomRank: 1)
!1911 = !DILocation(line: 0, scope: !1756, inlinedAt: !1912)
!1912 = distinct !DILocation(line: 779, column: 14, scope: !1913)
!1913 = distinct !DILexicalBlock(scope: !1858, file: !7, line: 778, column: 12)
!1914 = !DILocation(line: 467, column: 24, scope: !1763, inlinedAt: !1912, atomGroup: 2, atomRank: 2)
!1915 = !DILocation(line: 467, column: 17, scope: !1763, inlinedAt: !1912, atomGroup: 2, atomRank: 1)
!1916 = !DILocation(line: 468, column: 15, scope: !1756, inlinedAt: !1912)
!1917 = !DILocation(line: 468, column: 22, scope: !1756, inlinedAt: !1912)
!1918 = !DILocation(line: 468, column: 12, scope: !1756, inlinedAt: !1912, atomGroup: 3, atomRank: 2)
!1919 = !DILocation(line: 469, column: 22, scope: !1756, inlinedAt: !1912)
!1920 = !DILocation(line: 469, column: 12, scope: !1756, inlinedAt: !1912, atomGroup: 4, atomRank: 2)
!1921 = !DILocation(line: 470, column: 22, scope: !1756, inlinedAt: !1912)
!1922 = !DILocation(line: 470, column: 12, scope: !1756, inlinedAt: !1912, atomGroup: 5, atomRank: 2)
!1923 = !DILocation(line: 470, column: 12, scope: !1756, inlinedAt: !1912, atomGroup: 5, atomRank: 1)
!1924 = !DILocation(line: 471, column: 5, scope: !1756, inlinedAt: !1912, atomGroup: 6, atomRank: 1)
!1925 = !DILocation(line: 779, column: 32, scope: !1913, atomGroup: 20, atomRank: 2)
!1926 = !DILocation(line: 0, scope: !1858)
!1927 = !DILocation(line: 782, column: 24, scope: !1738)
!1928 = !DILocation(line: 782, column: 18, scope: !1738, atomGroup: 22, atomRank: 2)
!1929 = !DILocation(line: 784, column: 19, scope: !1930, atomGroup: 27, atomRank: 2)
!1930 = distinct !DILexicalBlock(scope: !1931, file: !7, line: 784, column: 13)
!1931 = distinct !DILexicalBlock(scope: !1932, file: !7, line: 782, column: 53)
!1932 = distinct !DILexicalBlock(scope: !1738, file: !7, line: 782, column: 5)
!1933 = !DILocation(line: 784, column: 19, scope: !1930, atomGroup: 27, atomRank: 1)
!1934 = !DILocation(line: 787, column: 20, scope: !1935)
!1935 = distinct !DILexicalBlock(scope: !1931, file: !7, line: 787, column: 13)
!1936 = !DILocation(line: 787, column: 25, scope: !1935, atomGroup: 29, atomRank: 2)
!1937 = !DILocation(line: 787, column: 25, scope: !1935, atomGroup: 29, atomRank: 1)
!1938 = !DILocation(line: 790, column: 9, scope: !1931)
!1939 = !DILocation(line: 791, column: 13, scope: !1940)
!1940 = distinct !DILexicalBlock(scope: !1931, file: !7, line: 791, column: 13)
!1941 = !DILocation(line: 791, column: 30, scope: !1940, atomGroup: 31, atomRank: 2)
!1942 = !DILocation(line: 791, column: 30, scope: !1940, atomGroup: 31, atomRank: 1)
!1943 = !DILocation(line: 792, column: 24, scope: !1944, atomGroup: 32, atomRank: 1)
!1944 = distinct !DILexicalBlock(scope: !1940, file: !7, line: 791, column: 46)
!1945 = !DILocation(line: 793, column: 13, scope: !1944, atomGroup: 33, atomRank: 1)
!1946 = !DILocation(line: 782, column: 49, scope: !1932, atomGroup: 34, atomRank: 2)
!1947 = !DILocation(line: 784, column: 19, scope: !1930, atomGroup: 159, atomRank: 2)
!1948 = !DILocation(line: 784, column: 19, scope: !1930, atomGroup: 159, atomRank: 1)
!1949 = !DILocation(line: 787, column: 25, scope: !1935, atomGroup: 160, atomRank: 2)
!1950 = !DILocation(line: 787, column: 25, scope: !1935, atomGroup: 160, atomRank: 1)
!1951 = !DILocation(line: 790, column: 22, scope: !1931)
!1952 = !DILocation(line: 791, column: 30, scope: !1940, atomGroup: 161, atomRank: 2)
!1953 = !DILocation(line: 791, column: 30, scope: !1940, atomGroup: 161, atomRank: 1)
!1954 = !DILocation(line: 782, column: 49, scope: !1932, atomGroup: 162, atomRank: 2)
!1955 = !DILocation(line: 784, column: 19, scope: !1930, atomGroup: 166, atomRank: 2)
!1956 = !DILocation(line: 784, column: 19, scope: !1930, atomGroup: 166, atomRank: 1)
!1957 = !DILocation(line: 787, column: 25, scope: !1935, atomGroup: 167, atomRank: 2)
!1958 = !DILocation(line: 787, column: 25, scope: !1935, atomGroup: 167, atomRank: 1)
!1959 = !DILocation(line: 791, column: 30, scope: !1940, atomGroup: 168, atomRank: 2)
!1960 = !DILocation(line: 791, column: 30, scope: !1940, atomGroup: 168, atomRank: 1)
!1961 = !DILocation(line: 782, column: 49, scope: !1932, atomGroup: 169, atomRank: 2)
!1962 = !DILocation(line: 784, column: 19, scope: !1930, atomGroup: 173, atomRank: 2)
!1963 = !DILocation(line: 784, column: 19, scope: !1930, atomGroup: 173, atomRank: 1)
!1964 = !DILocation(line: 787, column: 25, scope: !1935, atomGroup: 174, atomRank: 2)
!1965 = !DILocation(line: 787, column: 25, scope: !1935, atomGroup: 174, atomRank: 1)
!1966 = !DILocation(line: 791, column: 30, scope: !1940, atomGroup: 175, atomRank: 2)
!1967 = !DILocation(line: 791, column: 30, scope: !1940, atomGroup: 175, atomRank: 1)
!1968 = !DILocation(line: 798, column: 1, scope: !1738)
!1969 = !DILocation(line: 798, column: 1, scope: !1738, atomGroup: 36, atomRank: 1)
!1970 = distinct !DISubprogram(name: "Port_ChargeBoltsDraw", scope: !7, file: !7, line: 680, type: !1971, scopeLine: 680, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1973, keyInstructions: true)
!1971 = !DISubroutineType(types: !1972)
!1972 = !{null, !68}
!1973 = !{!1974, !1975}
!1974 = !DILocalVariable(name: "level", arg: 1, scope: !1970, file: !7, line: 680, type: !68)
!1975 = !DILocalVariable(name: "opacity", scope: !1970, file: !7, line: 681, type: !68)
!1976 = !DILocation(line: 0, scope: !1970)
!1977 = !DILocation(line: 682, column: 10, scope: !1978, atomGroup: 2, atomRank: 2)
!1978 = distinct !DILexicalBlock(scope: !1970, file: !7, line: 682, column: 9)
!1979 = !DILocation(line: 682, column: 16, scope: !1978, atomGroup: 2, atomRank: 1)
!1980 = !DILocation(line: 681, column: 25, scope: !1970)
!1981 = !DILocation(line: 681, column: 31, scope: !1970, atomGroup: 1, atomRank: 2)
!1982 = !DILocation(line: 683, column: 17, scope: !1983, atomGroup: 6, atomRank: 1)
!1983 = distinct !DILexicalBlock(scope: !1970, file: !7, line: 683, column: 9)
!1984 = !DILocation(line: 684, column: 5, scope: !1970)
!1985 = !DILocation(line: 685, column: 1, scope: !1970)
!1986 = !DILocation(line: 685, column: 1, scope: !1970, atomGroup: 8, atomRank: 1)
!1987 = distinct !DISubprogram(name: "IslandBoltsStart", scope: !7, file: !7, line: 692, type: !989, scopeLine: 692, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1988, keyInstructions: true)
!1988 = !{!1989, !2004, !2008, !2009, !2010, !2012, !2013, !2014, !2015, !2016}
!1989 = !DILocalVariable(name: "f", scope: !1987, file: !7, line: 693, type: !1990)
!1990 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1991, size: 32)
!1991 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !1992, line: 34, baseType: !1993)
!1992 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdio.h", directory: "")
!1993 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_iobuf", file: !1992, line: 24, size: 384, align: 64, elements: !1994)
!1994 = !{!1995, !1997, !1998, !1999, !2000, !2001, !2002, !2003}
!1995 = !DIDerivedType(tag: DW_TAG_member, name: "_ptr", scope: !1993, file: !1992, line: 25, baseType: !1996, size: 64)
!1996 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !218, size: 64)
!1997 = !DIDerivedType(tag: DW_TAG_member, name: "_cnt", scope: !1993, file: !1992, line: 26, baseType: !68, size: 32, offset: 64)
!1998 = !DIDerivedType(tag: DW_TAG_member, name: "_base", scope: !1993, file: !1992, line: 27, baseType: !1996, size: 64, offset: 128)
!1999 = !DIDerivedType(tag: DW_TAG_member, name: "_flag", scope: !1993, file: !1992, line: 28, baseType: !68, size: 32, offset: 192)
!2000 = !DIDerivedType(tag: DW_TAG_member, name: "_file", scope: !1993, file: !1992, line: 29, baseType: !68, size: 32, offset: 224)
!2001 = !DIDerivedType(tag: DW_TAG_member, name: "_charbuf", scope: !1993, file: !1992, line: 30, baseType: !68, size: 32, offset: 256)
!2002 = !DIDerivedType(tag: DW_TAG_member, name: "_bufsiz", scope: !1993, file: !1992, line: 31, baseType: !68, size: 32, offset: 288)
!2003 = !DIDerivedType(tag: DW_TAG_member, name: "_tmpfname", scope: !1993, file: !1992, line: 32, baseType: !1996, size: 64, offset: 320)
!2004 = !DILocalVariable(name: "path", scope: !1987, file: !7, line: 694, type: !2005)
!2005 = !DICompositeType(tag: DW_TAG_array_type, baseType: !218, size: 8192, elements: !2006)
!2006 = !{!2007}
!2007 = !DISubrange(count: 1024)
!2008 = !DILocalVariable(name: "h", scope: !1987, file: !7, line: 695, type: !13)
!2009 = !DILocalVariable(name: "stage", scope: !1987, file: !7, line: 696, type: !68)
!2010 = !DILocalVariable(name: "__r2l9", scope: !2011, file: !7, line: 699, type: !71)
!2011 = distinct !DILexicalBlock(scope: !1987, file: !7, line: 699, column: 6)
!2012 = !DILocalVariable(name: "__r2l10", scope: !2011, file: !7, line: 699, type: !1996)
!2013 = !DILocalVariable(name: "__r2l11", scope: !2011, file: !7, line: 699, type: !19)
!2014 = !DILocalVariable(name: "__r2l12", scope: !2011, file: !7, line: 699, type: !1996)
!2015 = !DILocalVariable(name: "ok", scope: !1987, file: !7, line: 701, type: !68)
!2016 = !DILocalVariable(name: "i", scope: !1987, file: !7, line: 703, type: !13)
!2017 = distinct !DIAssignID()
!2018 = !DILocation(line: 0, scope: !1987)
!2019 = !DILocation(line: 694, column: 5, scope: !1987)
!2020 = !DILocation(line: 696, column: 15, scope: !1987, atomGroup: 2, atomRank: 2)
!2021 = !DILocation(line: 697, column: 21, scope: !1987, atomGroup: 3, atomRank: 1)
!2022 = !DILocation(line: 698, column: 13, scope: !2023, atomGroup: 4, atomRank: 2)
!2023 = distinct !DILexicalBlock(scope: !1987, file: !7, line: 698, column: 8)
!2024 = !DILocation(line: 698, column: 16, scope: !2023, atomGroup: 4, atomRank: 1)
!2025 = !DILocation(line: 698, column: 26, scope: !2023)
!2026 = !DILocation(line: 698, column: 24, scope: !2023, atomGroup: 5, atomRank: 2)
!2027 = !DILocation(line: 698, column: 16, scope: !2023, atomGroup: 5, atomRank: 1)
!2028 = !DILocation(line: 699, column: 48, scope: !2011, atomGroup: 7, atomRank: 2)
!2029 = !DILocation(line: 0, scope: !2011)
!2030 = !DILocation(line: 699, column: 184, scope: !2011)
!2031 = !DILocation(line: 700, column: 7, scope: !1987, atomGroup: 11, atomRank: 3)
!2032 = !DILocation(line: 700, column: 7, scope: !1987, atomGroup: 11, atomRank: 2)
!2033 = !DILocation(line: 700, column: 28, scope: !2034, atomGroup: 12, atomRank: 2)
!2034 = distinct !DILexicalBlock(scope: !1987, file: !7, line: 700, column: 27)
!2035 = !DILocation(line: 700, column: 27, scope: !2034, atomGroup: 12, atomRank: 1)
!2036 = !DILocation(line: 701, column: 12, scope: !1987)
!2037 = !DILocation(line: 701, column: 30, scope: !1987, atomGroup: 15, atomRank: 2)
!2038 = !DILocation(line: 701, column: 34, scope: !1987, atomGroup: 15, atomRank: 1)
!2039 = !DILocation(line: 701, column: 37, scope: !1987)
!2040 = !DILocation(line: 701, column: 87, scope: !1987)
!2041 = !DILocation(line: 702, column: 5, scope: !1987)
!2042 = !DILocation(line: 702, column: 18, scope: !2043, atomGroup: 16, atomRank: 1)
!2043 = distinct !DILexicalBlock(scope: !1987, file: !7, line: 702, column: 18)
!2044 = !DILocation(line: 703, column: 57, scope: !2045)
!2045 = distinct !DILexicalBlock(scope: !1987, file: !7, line: 703, column: 5)
!2046 = !DILocation(line: 703, column: 56, scope: !2045)
!2047 = !DILocation(line: 703, column: 76, scope: !2045, atomGroup: 21, atomRank: 2)
!2048 = !DILocation(line: 703, column: 76, scope: !2045, atomGroup: 411, atomRank: 2)
!2049 = !DILocation(line: 703, column: 76, scope: !2045, atomGroup: 415, atomRank: 2)
!2050 = !DILocation(line: 703, column: 76, scope: !2045, atomGroup: 419, atomRank: 2)
!2051 = !DILocation(line: 703, column: 49, scope: !2045, atomGroup: 420, atomRank: 2)
!2052 = !DILocation(line: 703, column: 23, scope: !2045, atomGroup: 421, atomRank: 1)
!2053 = !DILocation(line: 703, column: 5, scope: !1987, atomGroup: 422, atomRank: 1)
!2054 = distinct !{!2054, !2055, !2056}
!2055 = !DILocation(line: 703, column: 5, scope: !1987)
!2056 = !DILocation(line: 703, column: 77, scope: !1987)
!2057 = !DILocation(line: 704, column: 9, scope: !2058, atomGroup: 24, atomRank: 2)
!2058 = distinct !DILexicalBlock(scope: !1987, file: !7, line: 704, column: 8)
!2059 = !DILocation(line: 704, column: 9, scope: !2058, atomGroup: 24, atomRank: 1)
!2060 = !DILocation(line: 705, column: 5, scope: !1987)
!2061 = !DILocation(line: 706, column: 21, scope: !1987, atomGroup: 26, atomRank: 1)
!2062 = !DILocation(line: 707, column: 5, scope: !1987)
!2063 = !DILocation(line: 708, column: 1, scope: !1987)
!2064 = !DILocation(line: 708, column: 1, scope: !1987, atomGroup: 27, atomRank: 1)
!2065 = !DISubprogram(name: "Battle_GetStage", scope: !7, file: !7, line: 688, type: !2066, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2066 = !DISubroutineType(types: !2067)
!2067 = !{!68}
!2068 = !DISubprogram(name: "PortStages_GrandTournamentIsland", scope: !7, file: !7, line: 688, type: !2066, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2069 = !DISubprogram(name: "Port_FileRoot", scope: !7, file: !7, line: 689, type: !2070, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2070 = !DISubroutineType(types: !2071)
!2071 = !{!2072}
!2072 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2073, size: 64)
!2073 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !218)
!2074 = distinct !DISubprogram(name: "snprintf", scope: !1992, file: !1992, line: 894, type: !2075, scopeLine: 895, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2081, keyInstructions: true)
!2075 = !DISubroutineType(cc: DW_CC_nocall, types: !2076)
!2076 = !{!68, !2077, !2078, !2080, null}
!2077 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !1996)
!2078 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !2079, line: 40, baseType: !19)
!2079 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/corecrt.h", directory: "")
!2080 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !2072)
!2081 = !{!2082, !2083, !2084, !2085, !2086}
!2082 = !DILocalVariable(name: "__stream", arg: 1, scope: !2074, file: !1992, line: 894, type: !2077)
!2083 = !DILocalVariable(name: "__n", arg: 2, scope: !2074, file: !1992, line: 894, type: !2078)
!2084 = !DILocalVariable(name: "__format", arg: 3, scope: !2074, file: !1992, line: 894, type: !2080)
!2085 = !DILocalVariable(name: "__retval", scope: !2074, file: !1992, line: 896, type: !68)
!2086 = !DILocalVariable(name: "__local_argv", scope: !2074, file: !1992, line: 897, type: !2087)
!2087 = !DIDerivedType(tag: DW_TAG_typedef, name: "__builtin_va_list", file: !7, baseType: !1996)
!2088 = distinct !DIAssignID()
!2089 = !DILocation(line: 0, scope: !2074)
!2090 = !DILocation(line: 897, column: 3, scope: !2074)
!2091 = !DILocation(line: 897, column: 35, scope: !2074)
!2092 = !DILocation(line: 898, column: 55, scope: !2074)
!2093 = !DILocation(line: 898, column: 14, scope: !2074, atomGroup: 1, atomRank: 2)
!2094 = !DILocation(line: 899, column: 3, scope: !2074)
!2095 = !DILocation(line: 901, column: 1, scope: !2074)
!2096 = !DILocation(line: 900, column: 3, scope: !2074, atomGroup: 3, atomRank: 1)
!2097 = !DISubprogram(name: "fopen", scope: !1992, file: !1992, line: 654, type: !2098, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2098 = !DISubroutineType(types: !2099)
!2099 = !{!2100, !2080, !2080}
!2100 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1991, size: 64)
!2101 = !DISubprogram(name: "fseek", scope: !1992, file: !1992, line: 663, type: !2102, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2102 = !DISubroutineType(types: !2103)
!2103 = !{!68, !2100, !2104, !68}
!2104 = !DIBasicType(name: "long", size: 32, encoding: DW_ATE_signed)
!2105 = !DISubprogram(name: "fread", scope: !1992, file: !1992, line: 659, type: !2106, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2106 = !DISubroutineType(types: !2107)
!2107 = !{!2078, !2108, !2078, !2078, !2109}
!2108 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !71)
!2109 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !2100)
!2110 = !DISubprogram(name: "fclose", scope: !1992, file: !1992, line: 633, type: !2111, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2111 = !DISubroutineType(types: !2112)
!2112 = !{!68, !2100}
!2113 = !DISubprogram(name: "Port_GroundTrace", scope: !7, file: !7, line: 462, type: !2114, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2114 = !DISubroutineType(types: !2115)
!2115 = !{null, !2072, !68, !68, !68, !68}
!2116 = distinct !DISubprogram(name: "IslandBoltsTick", scope: !7, file: !7, line: 709, type: !989, scopeLine: 709, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2117, keyInstructions: true)
!2117 = !{!2118}
!2118 = !DILocalVariable(name: "__r2l13", scope: !2119, file: !7, line: 709, type: !68)
!2119 = distinct !DILexicalBlock(scope: !2120, file: !7, line: 709, column: 49)
!2120 = distinct !DILexicalBlock(scope: !2116, file: !7, line: 709, column: 31)
!2121 = !DILocation(line: 709, column: 31, scope: !2120)
!2122 = !DILocation(line: 709, column: 31, scope: !2120, atomGroup: 1, atomRank: 1)
!2123 = !DILocation(line: 709, column: 74, scope: !2119, atomGroup: 2, atomRank: 2)
!2124 = !DILocation(line: 0, scope: !2119)
!2125 = !DILocation(line: 709, column: 104, scope: !2119)
!2126 = !DILocation(line: 709, column: 48, scope: !2120)
!2127 = !DILocation(line: 709, column: 143, scope: !2116, atomGroup: 3, atomRank: 1)
!2128 = !DISubprogram(name: "Port_GroundChargeSkyLevel", scope: !7, file: !7, line: 688, type: !2066, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2129 = distinct !DISubprogram(name: "IslandBoltsRender", scope: !7, file: !7, line: 710, type: !989, scopeLine: 710, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2130 = !DILocation(line: 710, column: 33, scope: !2131)
!2131 = distinct !DILexicalBlock(scope: !2129, file: !7, line: 710, column: 33)
!2132 = !DILocation(line: 710, column: 33, scope: !2131, atomGroup: 1, atomRank: 1)
!2133 = !DILocation(line: 710, column: 71, scope: !2131)
!2134 = !DILocation(line: 0, scope: !1970, inlinedAt: !2135)
!2135 = distinct !DILocation(line: 710, column: 50, scope: !2131)
!2136 = !DILocation(line: 682, column: 10, scope: !1978, inlinedAt: !2135, atomGroup: 2, atomRank: 2)
!2137 = !DILocation(line: 682, column: 16, scope: !1978, inlinedAt: !2135, atomGroup: 2, atomRank: 1)
!2138 = !DILocation(line: 681, column: 25, scope: !1970, inlinedAt: !2135)
!2139 = !DILocation(line: 681, column: 31, scope: !1970, inlinedAt: !2135, atomGroup: 1, atomRank: 2)
!2140 = !DILocation(line: 683, column: 17, scope: !1983, inlinedAt: !2135, atomGroup: 6, atomRank: 1)
!2141 = !DILocation(line: 684, column: 5, scope: !1970, inlinedAt: !2135)
!2142 = !DILocation(line: 685, column: 1, scope: !1970, inlinedAt: !2135)
!2143 = !DILocation(line: 710, column: 100, scope: !2129, atomGroup: 2, atomRank: 1)
!2144 = distinct !DISubprogram(name: "IslandBoltsStop", scope: !7, file: !7, line: 711, type: !989, scopeLine: 711, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2145 = !DILocation(line: 711, column: 31, scope: !2146)
!2146 = distinct !DILexicalBlock(scope: !2144, file: !7, line: 711, column: 31)
!2147 = !DILocation(line: 711, column: 31, scope: !2146, atomGroup: 1, atomRank: 1)
!2148 = !DILocation(line: 0, scope: !1652, inlinedAt: !2149)
!2149 = distinct !DILocation(line: 711, column: 48, scope: !2146)
!2150 = !DILocation(line: 652, column: 5, scope: !1652, inlinedAt: !2149)
!2151 = !DILocation(line: 653, column: 20, scope: !1652, inlinedAt: !2149, atomGroup: 1, atomRank: 1)
!2152 = !DILocation(line: 654, column: 22, scope: !1652, inlinedAt: !2149, atomGroup: 2, atomRank: 1)
!2153 = !DILocation(line: 655, column: 22, scope: !1652, inlinedAt: !2149, atomGroup: 3, atomRank: 1)
!2154 = !DILocation(line: 656, column: 23, scope: !1652, inlinedAt: !2149, atomGroup: 4, atomRank: 1)
!2155 = !DILocation(line: 711, column: 48, scope: !2146)
!2156 = !DILocation(line: 711, column: 88, scope: !2144, atomGroup: 2, atomRank: 1)
!2157 = !DILocation(line: 711, column: 91, scope: !2144, atomGroup: 3, atomRank: 1)
!2158 = distinct !DISubprogram(name: "EftStorm_Draw", scope: !7, file: !7, line: 717, type: !989, scopeLine: 717, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2159 = !DILocation(line: 718, column: 24, scope: !2158)
!2160 = !DILocation(line: 718, column: 35, scope: !2158)
!2161 = !DILocation(line: 0, scope: !1163, inlinedAt: !2162)
!2162 = distinct !DILocation(line: 718, column: 5, scope: !2158)
!2163 = !DILocation(line: 648, column: 22, scope: !1163, inlinedAt: !2162)
!2164 = !DILocation(line: 648, column: 5, scope: !1163, inlinedAt: !2162)
!2165 = !DILocation(line: 719, column: 5, scope: !2158)
!2166 = !DILocation(line: 720, column: 1, scope: !2158, atomGroup: 1, atomRank: 1)
!2167 = distinct !DISubprogram(name: "EftStorm_DrawRain", scope: !7, file: !7, line: 897, type: !989, scopeLine: 897, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2168, keyInstructions: true)
!2168 = !{!2169, !2170, !2171, !2172, !2173}
!2169 = !DILocalVariable(name: "center", scope: !2167, file: !7, line: 898, type: !88)
!2170 = !DILocalVariable(name: "streak", scope: !2167, file: !7, line: 899, type: !88)
!2171 = !DILocalVariable(name: "delta", scope: !2167, file: !7, line: 900, type: !88)
!2172 = !DILocalVariable(name: "cam", scope: !2167, file: !7, line: 901, type: !399)
!2173 = !DILocalVariable(name: "view", scope: !2167, file: !7, line: 902, type: !67)
!2174 = distinct !DIAssignID()
!2175 = !DILocation(line: 0, scope: !2167)
!2176 = distinct !DIAssignID()
!2177 = distinct !DIAssignID()
!2178 = distinct !DIAssignID()
!2179 = !DILocation(line: 898, column: 5, scope: !2167)
!2180 = !DILocation(line: 899, column: 5, scope: !2167)
!2181 = !DILocation(line: 900, column: 5, scope: !2167)
!2182 = !DILocation(line: 901, column: 5, scope: !2167)
!2183 = !DILocation(line: 906, column: 9, scope: !2184)
!2184 = distinct !DILexicalBlock(scope: !2167, file: !7, line: 906, column: 9)
!2185 = !DILocation(line: 906, column: 17, scope: !2184, atomGroup: 1, atomRank: 2)
!2186 = !DILocation(line: 906, column: 22, scope: !2184, atomGroup: 1, atomRank: 1)
!2187 = !DILocation(line: 906, column: 34, scope: !2184)
!2188 = !DILocation(line: 906, column: 38, scope: !2184, atomGroup: 2, atomRank: 2)
!2189 = !DILocation(line: 906, column: 43, scope: !2184, atomGroup: 2, atomRank: 1)
!2190 = !DILocation(line: 908, column: 26, scope: !2167)
!2191 = !DILocation(line: 908, column: 26, scope: !2167, atomGroup: 5, atomRank: 2)
!2192 = !DILocation(line: 910, column: 5, scope: !2167)
!2193 = !DILocation(line: 911, column: 5, scope: !2167)
!2194 = !DILocation(line: 912, column: 26, scope: !2167)
!2195 = !DILocation(line: 912, column: 39, scope: !2167)
!2196 = !DILocation(line: 912, column: 25, scope: !2167)
!2197 = !DILocation(line: 912, column: 5, scope: !2167)
!2198 = !DILocation(line: 913, column: 5, scope: !2167)
!2199 = !DILocation(line: 914, column: 23, scope: !2167)
!2200 = !DILocation(line: 914, column: 34, scope: !2167)
!2201 = !DILocation(line: 914, column: 22, scope: !2167)
!2202 = !DILocation(line: 914, column: 73, scope: !2167)
!2203 = !DILocation(line: 914, column: 5, scope: !2167)
!2204 = !DILocation(line: 915, column: 5, scope: !2167)
!2205 = !DILocation(line: 916, column: 5, scope: !2167)
!2206 = !DILocation(line: 917, column: 5, scope: !2167)
!2207 = !DILocation(line: 918, column: 16, scope: !2167)
!2208 = !DILocation(line: 918, column: 27, scope: !2167)
!2209 = !DILocation(line: 918, column: 15, scope: !2167)
!2210 = !DILocation(line: 918, column: 5, scope: !2167)
!2211 = !DILocation(line: 919, column: 5, scope: !2167)
!2212 = !DILocation(line: 920, column: 21, scope: !2167)
!2213 = !DILocation(line: 920, column: 34, scope: !2167)
!2214 = !DILocation(line: 920, column: 20, scope: !2167)
!2215 = !DILocation(line: 920, column: 5, scope: !2167)
!2216 = !DILocation(line: 921, column: 10, scope: !2217)
!2217 = distinct !DILexicalBlock(scope: !2167, file: !7, line: 921, column: 9)
!2218 = !DILocation(line: 921, column: 10, scope: !2217, atomGroup: 6, atomRank: 2)
!2219 = !DILocation(line: 921, column: 9, scope: !2217, atomGroup: 6, atomRank: 1)
!2220 = !DILocation(line: 922, column: 36, scope: !2221)
!2221 = distinct !DILexicalBlock(scope: !2217, file: !7, line: 921, column: 34)
!2222 = !DILocation(line: 922, column: 47, scope: !2221)
!2223 = !DILocation(line: 924, column: 5, scope: !2221)
!2224 = !DILocation(line: 924, column: 21, scope: !2225, atomGroup: 7, atomRank: 2)
!2225 = distinct !DILexicalBlock(scope: !2217, file: !7, line: 924, column: 16)
!2226 = !DILocation(line: 0, scope: !2225)
!2227 = !DILocation(line: 924, column: 21, scope: !2225, atomGroup: 7, atomRank: 1)
!2228 = !DILocation(line: 925, column: 47, scope: !2229)
!2229 = distinct !DILexicalBlock(scope: !2225, file: !7, line: 924, column: 27)
!2230 = !DILocation(line: 927, column: 5, scope: !2229)
!2231 = !DILocation(line: 928, column: 37, scope: !2232)
!2232 = distinct !DILexicalBlock(scope: !2225, file: !7, line: 927, column: 12)
!2233 = !DILocation(line: 0, scope: !2217)
!2234 = !DILocation(line: 931, column: 5, scope: !2167)
!2235 = !DILocation(line: 932, column: 1, scope: !2167)
!2236 = !DILocation(line: 932, column: 1, scope: !2167, atomGroup: 8, atomRank: 1)
!2237 = distinct !DISubprogram(name: "EftStorm_PostUpdate", scope: !7, file: !7, line: 723, type: !989, scopeLine: 723, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2238 = !DILocation(line: 724, column: 1, scope: !2237, atomGroup: 1, atomRank: 1)
!2239 = !DISubprogram(name: "Port_Rand", scope: !7, file: !7, line: 59, type: !612, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2240 = !DISubprogram(name: "Vec4_Add", scope: !7, file: !7, line: 67, type: !541, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2241 = distinct !DISubprogram(name: "EftStorm_DrawRainLines", scope: !7, file: !7, line: 828, type: !2242, scopeLine: 828, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2245, keyInstructions: true)
!2242 = !DISubroutineType(types: !2243)
!2243 = !{null, !2244, !67, !404}
!2244 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !305, size: 64)
!2245 = !{!2246, !2247, !2248, !2249, !2251, !2252, !2253, !2254}
!2246 = !DILocalVariable(name: "drop", arg: 1, scope: !2241, file: !7, line: 828, type: !2244)
!2247 = !DILocalVariable(name: "count", arg: 2, scope: !2241, file: !7, line: 828, type: !67)
!2248 = !DILocalVariable(name: "streak", arg: 3, scope: !2241, file: !7, line: 828, type: !404)
!2249 = !DILocalVariable(name: "xyz", scope: !2241, file: !7, line: 829, type: !2250)
!2250 = !DICompositeType(tag: DW_TAG_array_type, baseType: !643, size: 256, elements: !64)
!2251 = !DILocalVariable(name: "pos", scope: !2241, file: !7, line: 830, type: !313)
!2252 = !DILocalVariable(name: "p", scope: !2241, file: !7, line: 831, type: !72)
!2253 = !DILocalVariable(name: "i", scope: !2241, file: !7, line: 832, type: !67)
!2254 = !DILocalVariable(name: "cur", scope: !2255, file: !7, line: 838, type: !50)
!2255 = distinct !DILexicalBlock(scope: !2256, file: !7, line: 838, column: 9)
!2256 = distinct !DILexicalBlock(scope: !2257, file: !7, line: 837, column: 107)
!2257 = distinct !DILexicalBlock(scope: !2258, file: !7, line: 837, column: 13)
!2258 = distinct !DILexicalBlock(scope: !2259, file: !7, line: 834, column: 41)
!2259 = distinct !DILexicalBlock(scope: !2241, file: !7, line: 834, column: 5)
!2260 = distinct !DIAssignID()
!2261 = !DILocation(line: 0, scope: !2241)
!2262 = distinct !DIAssignID()
!2263 = !DILocation(line: 829, column: 5, scope: !2241)
!2264 = !DILocation(line: 830, column: 5, scope: !2241)
!2265 = !DILocation(line: 834, column: 19, scope: !2259, atomGroup: 287, atomRank: 1)
!2266 = !DILocation(line: 834, column: 5, scope: !2241, atomGroup: 288, atomRank: 1)
!2267 = !DILocation(line: 835, column: 9, scope: !2258)
!2268 = !DILocation(line: 836, column: 9, scope: !2258)
!2269 = !DILocation(line: 837, column: 13, scope: !2257)
!2270 = !DILocation(line: 837, column: 47, scope: !2257, atomGroup: 4, atomRank: 2)
!2271 = !DILocation(line: 0, scope: !1270, inlinedAt: !2272)
!2272 = distinct !DILocation(line: 837, column: 55, scope: !2257)
!2273 = !DILocation(line: 837, column: 52, scope: !2257, atomGroup: 4, atomRank: 1)
!2274 = !DILocation(line: 233, column: 24, scope: !1277, inlinedAt: !2272)
!2275 = !DILocation(line: 233, column: 36, scope: !1277, inlinedAt: !2272, atomGroup: 3, atomRank: 1)
!2276 = !DILocation(line: 234, column: 16, scope: !1283, inlinedAt: !2272)
!2277 = !DILocation(line: 234, column: 18, scope: !1283, inlinedAt: !2272, atomGroup: 5, atomRank: 1)
!2278 = !DILocation(line: 0, scope: !1270, inlinedAt: !2279)
!2279 = distinct !DILocation(line: 837, column: 82, scope: !2257)
!2280 = !DILocation(line: 233, column: 24, scope: !1277, inlinedAt: !2279)
!2281 = !DILocation(line: 233, column: 36, scope: !1277, inlinedAt: !2279, atomGroup: 3, atomRank: 1)
!2282 = !DILocation(line: 234, column: 16, scope: !1283, inlinedAt: !2279)
!2283 = !DILocation(line: 234, column: 18, scope: !1283, inlinedAt: !2279, atomGroup: 5, atomRank: 1)
!2284 = !DILocation(line: 838, column: 38, scope: !2255, atomGroup: 7, atomRank: 2)
!2285 = !DILocation(line: 0, scope: !2255)
!2286 = !DILocation(line: 838, column: 89, scope: !2255, atomGroup: 9, atomRank: 2)
!2287 = !DILocation(line: 838, column: 103, scope: !2255, atomGroup: 10, atomRank: 1)
!2288 = !DILocation(line: 839, column: 12, scope: !2256)
!2289 = !DILocation(line: 839, column: 17, scope: !2256, atomGroup: 11, atomRank: 1)
!2290 = !DILocation(line: 840, column: 16, scope: !2256, atomGroup: 12, atomRank: 1)
!2291 = !DILocation(line: 841, column: 12, scope: !2256)
!2292 = !DILocation(line: 841, column: 17, scope: !2256, atomGroup: 13, atomRank: 1)
!2293 = !DILocation(line: 842, column: 12, scope: !2256)
!2294 = !DILocation(line: 842, column: 17, scope: !2256, atomGroup: 14, atomRank: 1)
!2295 = !DILocation(line: 843, column: 12, scope: !2256)
!2296 = !DILocation(line: 843, column: 17, scope: !2256, atomGroup: 15, atomRank: 1)
!2297 = !DILocation(line: 844, column: 12, scope: !2256)
!2298 = !DILocation(line: 844, column: 17, scope: !2256, atomGroup: 16, atomRank: 1)
!2299 = !DILocation(line: 845, column: 12, scope: !2256)
!2300 = !DILocation(line: 845, column: 9, scope: !2256)
!2301 = !DILocation(line: 845, column: 20, scope: !2256, atomGroup: 17, atomRank: 1)
!2302 = !DILocation(line: 846, column: 12, scope: !2256)
!2303 = !DILocation(line: 846, column: 14, scope: !2256, atomGroup: 18, atomRank: 1)
!2304 = !DILocation(line: 847, column: 12, scope: !2256)
!2305 = !DILocation(line: 847, column: 17, scope: !2256, atomGroup: 19, atomRank: 1)
!2306 = !DILocation(line: 848, column: 20, scope: !2256, atomGroup: 20, atomRank: 1)
!2307 = !DILocation(line: 849, column: 9, scope: !2256)
!2308 = !DILocation(line: 849, column: 20, scope: !2256, atomGroup: 21, atomRank: 1)
!2309 = !DILocation(line: 850, column: 9, scope: !2256)
!2310 = !DILocation(line: 850, column: 20, scope: !2256, atomGroup: 22, atomRank: 1)
!2311 = !DILocation(line: 851, column: 30, scope: !2256)
!2312 = !DILocation(line: 851, column: 12, scope: !2256)
!2313 = !DILocation(line: 851, column: 21, scope: !2256)
!2314 = !DILocation(line: 851, column: 21, scope: !2256, atomGroup: 23, atomRank: 2)
!2315 = !DILocation(line: 851, column: 21, scope: !2256, atomGroup: 23, atomRank: 1)
!2316 = !DILocation(line: 852, column: 30, scope: !2256)
!2317 = !DILocation(line: 852, column: 21, scope: !2256)
!2318 = !DILocation(line: 852, column: 21, scope: !2256, atomGroup: 24, atomRank: 2)
!2319 = !DILocation(line: 852, column: 21, scope: !2256, atomGroup: 24, atomRank: 1)
!2320 = !DILocation(line: 853, column: 30, scope: !2256)
!2321 = !DILocation(line: 853, column: 21, scope: !2256)
!2322 = !DILocation(line: 853, column: 21, scope: !2256, atomGroup: 25, atomRank: 2)
!2323 = !DILocation(line: 854, column: 21, scope: !2256, atomGroup: 26, atomRank: 2)
!2324 = !DILocation(line: 854, column: 21, scope: !2256, atomGroup: 26, atomRank: 1)
!2325 = !DILocation(line: 855, column: 30, scope: !2256)
!2326 = !DILocation(line: 855, column: 9, scope: !2256)
!2327 = !DILocation(line: 855, column: 21, scope: !2256)
!2328 = !DILocation(line: 855, column: 21, scope: !2256, atomGroup: 27, atomRank: 2)
!2329 = !DILocation(line: 855, column: 21, scope: !2256, atomGroup: 27, atomRank: 1)
!2330 = !DILocation(line: 856, column: 30, scope: !2256)
!2331 = !DILocation(line: 856, column: 21, scope: !2256)
!2332 = !DILocation(line: 856, column: 21, scope: !2256, atomGroup: 28, atomRank: 2)
!2333 = !DILocation(line: 856, column: 21, scope: !2256, atomGroup: 28, atomRank: 1)
!2334 = !DILocation(line: 857, column: 30, scope: !2256)
!2335 = !DILocation(line: 857, column: 21, scope: !2256)
!2336 = !DILocation(line: 857, column: 21, scope: !2256, atomGroup: 29, atomRank: 2)
!2337 = !DILocation(line: 858, column: 21, scope: !2256, atomGroup: 30, atomRank: 2)
!2338 = !DILocation(line: 858, column: 21, scope: !2256, atomGroup: 30, atomRank: 1)
!2339 = !DILocation(line: 0, scope: !850, inlinedAt: !2340)
!2340 = distinct !DILocation(line: 859, column: 9, scope: !2256)
!2341 = !DILocation(line: 0, scope: !873, inlinedAt: !2340)
!2342 = !DILocation(line: 255, column: 8, scope: !850, inlinedAt: !2340)
!2343 = !DILocation(line: 255, column: 14, scope: !850, inlinedAt: !2340)
!2344 = !DILocation(line: 255, column: 19, scope: !850, inlinedAt: !2340, atomGroup: 8, atomRank: 1)
!2345 = !DILocation(line: 256, column: 13, scope: !850, inlinedAt: !2340, atomGroup: 9, atomRank: 1)
!2346 = !DILocation(line: 860, column: 9, scope: !2256)
!2347 = !DILocation(line: 834, column: 29, scope: !2259, atomGroup: 31, atomRank: 2)
!2348 = !DILocation(line: 834, column: 37, scope: !2259, atomGroup: 32, atomRank: 2)
!2349 = !DILocation(line: 834, column: 19, scope: !2259, atomGroup: 2, atomRank: 1)
!2350 = !DILocation(line: 834, column: 5, scope: !2241, atomGroup: 3, atomRank: 1)
!2351 = distinct !{!2351, !2352, !2353}
!2352 = !DILocation(line: 834, column: 5, scope: !2241)
!2353 = !DILocation(line: 861, column: 5, scope: !2241)
!2354 = !DILocation(line: 862, column: 1, scope: !2241)
!2355 = !DILocation(line: 862, column: 1, scope: !2241, atomGroup: 34, atomRank: 1)
!2356 = !DISubprogram(name: "Vec4_Copy", scope: !7, file: !7, line: 66, type: !544, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2357 = !DISubprogram(name: "Vu0Cur_ProjectPoints", scope: !7, file: !7, line: 102, type: !2358, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2358 = !DISubroutineType(types: !2359)
!2359 = !{!67, !642, !404, !67}
!2360 = distinct !DISubprogram(name: "EftStorm_WrapRain", scope: !7, file: !7, line: 866, type: !2361, scopeLine: 866, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2363, keyInstructions: true)
!2361 = !DISubroutineType(types: !2362)
!2362 = !{null, !404, !2244, !67}
!2363 = !{!2364, !2365, !2366, !2367}
!2364 = !DILocalVariable(name: "center", arg: 1, scope: !2360, file: !7, line: 866, type: !404)
!2365 = !DILocalVariable(name: "drop", arg: 2, scope: !2360, file: !7, line: 866, type: !2244)
!2366 = !DILocalVariable(name: "count", arg: 3, scope: !2360, file: !7, line: 866, type: !67)
!2367 = !DILocalVariable(name: "i", scope: !2360, file: !7, line: 867, type: !67)
!2368 = !DILocation(line: 0, scope: !2360)
!2369 = !DILocation(line: 869, column: 19, scope: !2370, atomGroup: 283, atomRank: 1)
!2370 = distinct !DILexicalBlock(scope: !2360, file: !7, line: 869, column: 5)
!2371 = !DILocation(line: 869, column: 5, scope: !2360, atomGroup: 284, atomRank: 1)
!2372 = !DILocation(line: 870, column: 21, scope: !2373)
!2373 = distinct !DILexicalBlock(scope: !2374, file: !7, line: 870, column: 13)
!2374 = distinct !DILexicalBlock(scope: !2370, file: !7, line: 869, column: 41)
!2375 = !DILocation(line: 870, column: 23, scope: !2373)
!2376 = !DILocation(line: 870, column: 51, scope: !2373)
!2377 = !DILocation(line: 870, column: 39, scope: !2373, atomGroup: 4, atomRank: 2)
!2378 = !DILocation(line: 870, column: 39, scope: !2373, atomGroup: 4, atomRank: 1)
!2379 = !DILocation(line: 871, column: 25, scope: !2380, atomGroup: 5, atomRank: 2)
!2380 = distinct !DILexicalBlock(scope: !2373, file: !7, line: 870, column: 54)
!2381 = !DILocation(line: 871, column: 25, scope: !2380, atomGroup: 5, atomRank: 1)
!2382 = !DILocation(line: 873, column: 35, scope: !2383)
!2383 = distinct !DILexicalBlock(scope: !2374, file: !7, line: 873, column: 13)
!2384 = !DILocation(line: 872, column: 9, scope: !2380)
!2385 = !DILocation(line: 873, column: 23, scope: !2383)
!2386 = !DILocation(line: 873, column: 37, scope: !2383)
!2387 = !DILocation(line: 873, column: 25, scope: !2383, atomGroup: 6, atomRank: 2)
!2388 = !DILocation(line: 873, column: 25, scope: !2383, atomGroup: 6, atomRank: 1)
!2389 = !DILocation(line: 874, column: 25, scope: !2390, atomGroup: 7, atomRank: 2)
!2390 = distinct !DILexicalBlock(scope: !2383, file: !7, line: 873, column: 54)
!2391 = !DILocation(line: 874, column: 25, scope: !2390, atomGroup: 7, atomRank: 1)
!2392 = !DILocation(line: 875, column: 9, scope: !2390)
!2393 = !DILocation(line: 876, column: 21, scope: !2394)
!2394 = distinct !DILexicalBlock(scope: !2374, file: !7, line: 876, column: 13)
!2395 = !DILocation(line: 876, column: 23, scope: !2394)
!2396 = !DILocation(line: 876, column: 51, scope: !2394)
!2397 = !DILocation(line: 876, column: 39, scope: !2394, atomGroup: 8, atomRank: 2)
!2398 = !DILocation(line: 876, column: 39, scope: !2394, atomGroup: 8, atomRank: 1)
!2399 = !DILocation(line: 877, column: 35, scope: !2400)
!2400 = distinct !DILexicalBlock(scope: !2394, file: !7, line: 876, column: 54)
!2401 = !DILocation(line: 877, column: 46, scope: !2400)
!2402 = !DILocation(line: 877, column: 58, scope: !2400)
!2403 = !DILocation(line: 877, column: 67, scope: !2400)
!2404 = !DILocation(line: 877, column: 39, scope: !2400)
!2405 = !DILocation(line: 877, column: 76, scope: !2400)
!2406 = !DILocation(line: 877, column: 37, scope: !2400, atomGroup: 9, atomRank: 2)
!2407 = !DILocation(line: 877, column: 25, scope: !2400, atomGroup: 9, atomRank: 1)
!2408 = !DILocation(line: 878, column: 25, scope: !2400)
!2409 = !DILocation(line: 878, column: 25, scope: !2400, atomGroup: 10, atomRank: 2)
!2410 = !DILocation(line: 878, column: 25, scope: !2400, atomGroup: 10, atomRank: 1)
!2411 = !DILocation(line: 879, column: 35, scope: !2400)
!2412 = !DILocation(line: 879, column: 46, scope: !2400)
!2413 = !DILocation(line: 879, column: 58, scope: !2400)
!2414 = !DILocation(line: 879, column: 67, scope: !2400)
!2415 = !DILocation(line: 879, column: 39, scope: !2400)
!2416 = !DILocation(line: 879, column: 76, scope: !2400)
!2417 = !DILocation(line: 879, column: 37, scope: !2400, atomGroup: 11, atomRank: 2)
!2418 = !DILocation(line: 879, column: 23, scope: !2400)
!2419 = !DILocation(line: 879, column: 25, scope: !2400, atomGroup: 11, atomRank: 1)
!2420 = !DILocation(line: 881, column: 23, scope: !2421)
!2421 = distinct !DILexicalBlock(scope: !2374, file: !7, line: 881, column: 13)
!2422 = !DILocation(line: 881, column: 35, scope: !2421)
!2423 = !DILocation(line: 880, column: 9, scope: !2400)
!2424 = !DILocation(line: 881, column: 37, scope: !2421)
!2425 = !DILocation(line: 881, column: 25, scope: !2421, atomGroup: 12, atomRank: 2)
!2426 = !DILocation(line: 881, column: 25, scope: !2421, atomGroup: 12, atomRank: 1)
!2427 = !DILocation(line: 886, column: 51, scope: !2428)
!2428 = distinct !DILexicalBlock(scope: !2374, file: !7, line: 886, column: 13)
!2429 = !DILocation(line: 882, column: 35, scope: !2430)
!2430 = distinct !DILexicalBlock(scope: !2421, file: !7, line: 881, column: 54)
!2431 = !DILocation(line: 882, column: 46, scope: !2430)
!2432 = !DILocation(line: 882, column: 58, scope: !2430)
!2433 = !DILocation(line: 882, column: 67, scope: !2430)
!2434 = !DILocation(line: 882, column: 39, scope: !2430)
!2435 = !DILocation(line: 882, column: 76, scope: !2430)
!2436 = !DILocation(line: 882, column: 37, scope: !2430, atomGroup: 13, atomRank: 2)
!2437 = !DILocation(line: 882, column: 25, scope: !2430, atomGroup: 13, atomRank: 1)
!2438 = !DILocation(line: 883, column: 25, scope: !2430)
!2439 = !DILocation(line: 883, column: 25, scope: !2430, atomGroup: 14, atomRank: 2)
!2440 = !DILocation(line: 883, column: 25, scope: !2430, atomGroup: 14, atomRank: 1)
!2441 = !DILocation(line: 884, column: 35, scope: !2430)
!2442 = !DILocation(line: 884, column: 46, scope: !2430)
!2443 = !DILocation(line: 884, column: 58, scope: !2430)
!2444 = !DILocation(line: 884, column: 67, scope: !2430)
!2445 = !DILocation(line: 884, column: 39, scope: !2430)
!2446 = !DILocation(line: 884, column: 76, scope: !2430)
!2447 = !DILocation(line: 884, column: 37, scope: !2430, atomGroup: 15, atomRank: 2)
!2448 = !DILocation(line: 884, column: 23, scope: !2430)
!2449 = !DILocation(line: 884, column: 25, scope: !2430, atomGroup: 15, atomRank: 1)
!2450 = !DILocation(line: 885, column: 9, scope: !2430)
!2451 = !DILocation(line: 886, column: 21, scope: !2428)
!2452 = !DILocation(line: 886, column: 23, scope: !2428)
!2453 = !DILocation(line: 886, column: 39, scope: !2428, atomGroup: 16, atomRank: 2)
!2454 = !DILocation(line: 886, column: 39, scope: !2428, atomGroup: 16, atomRank: 1)
!2455 = !DILocation(line: 887, column: 25, scope: !2456, atomGroup: 17, atomRank: 2)
!2456 = distinct !DILexicalBlock(scope: !2428, file: !7, line: 886, column: 54)
!2457 = !DILocation(line: 887, column: 25, scope: !2456, atomGroup: 17, atomRank: 1)
!2458 = !DILocation(line: 889, column: 35, scope: !2459)
!2459 = distinct !DILexicalBlock(scope: !2374, file: !7, line: 889, column: 13)
!2460 = !DILocation(line: 888, column: 9, scope: !2456)
!2461 = !DILocation(line: 889, column: 23, scope: !2459)
!2462 = !DILocation(line: 889, column: 37, scope: !2459)
!2463 = !DILocation(line: 889, column: 25, scope: !2459, atomGroup: 18, atomRank: 2)
!2464 = !DILocation(line: 889, column: 25, scope: !2459, atomGroup: 18, atomRank: 1)
!2465 = !DILocation(line: 890, column: 25, scope: !2466, atomGroup: 19, atomRank: 2)
!2466 = distinct !DILexicalBlock(scope: !2459, file: !7, line: 889, column: 54)
!2467 = !DILocation(line: 890, column: 25, scope: !2466, atomGroup: 19, atomRank: 1)
!2468 = !DILocation(line: 891, column: 9, scope: !2466)
!2469 = !DILocation(line: 869, column: 29, scope: !2370, atomGroup: 20, atomRank: 2)
!2470 = !DILocation(line: 869, column: 37, scope: !2370, atomGroup: 21, atomRank: 2)
!2471 = !DILocation(line: 869, column: 19, scope: !2370, atomGroup: 2, atomRank: 1)
!2472 = !DILocation(line: 869, column: 5, scope: !2360, atomGroup: 3, atomRank: 1)
!2473 = distinct !{!2473, !2474, !2475}
!2474 = !DILocation(line: 869, column: 5, scope: !2360)
!2475 = !DILocation(line: 892, column: 5, scope: !2360)
!2476 = !DILocation(line: 893, column: 1, scope: !2360, atomGroup: 23, atomRank: 1)
!2477 = !DISubprogram(name: "Vec4_Set", scope: !7, file: !7, line: 65, type: !2478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2478 = !DISubroutineType(types: !2479)
!2479 = !{null, !404, !35, !35, !35, !35}
!2480 = !DISubprogram(name: "Mtx_MulVec4", scope: !7, file: !7, line: 77, type: !2481, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2481 = !DISubroutineType(types: !2482)
!2482 = !{null, !404, !398, !404}
!2483 = !DISubprogram(name: "Vu0Cur_Push", scope: !7, file: !7, line: 98, type: !989, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2484 = !DISubprogram(name: "Vu0Cur_LoadMtx", scope: !7, file: !7, line: 100, type: !551, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2485 = !DISubprogram(name: "Battle_IsSplitScreen", scope: !7, file: !7, line: 86, type: !612, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2486 = !DISubprogram(name: "Vu0Cur_Pop", scope: !7, file: !7, line: 99, type: !989, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2487 = distinct !DISubprogram(name: "EftSmoke_Create", scope: !7, file: !7, line: 935, type: !2488, scopeLine: 935, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2491, keyInstructions: true)
!2488 = !DISubroutineType(types: !2489)
!2489 = !{!71, !2490}
!2490 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !106, size: 64)
!2491 = !{!2492}
!2492 = !DILocalVariable(name: "arg", arg: 1, scope: !2487, file: !7, line: 935, type: !2490)
!2493 = !DILocation(line: 0, scope: !2487)
!2494 = !DILocation(line: 936, column: 9, scope: !2495)
!2495 = distinct !DILexicalBlock(scope: !2487, file: !7, line: 936, column: 9)
!2496 = !DILocation(line: 936, column: 22, scope: !2495, atomGroup: 1, atomRank: 2)
!2497 = !DILocation(line: 936, column: 22, scope: !2495, atomGroup: 1, atomRank: 1)
!2498 = !DILocation(line: 939, column: 46, scope: !2487)
!2499 = !DILocation(line: 939, column: 32, scope: !2487)
!2500 = !DILocation(line: 939, column: 12, scope: !2487, atomGroup: 3, atomRank: 2)
!2501 = !DILocation(line: 939, column: 5, scope: !2487, atomGroup: 3, atomRank: 1)
!2502 = !DILocation(line: 940, column: 1, scope: !2487, atomGroup: 4, atomRank: 1)
!2503 = !DISubprogram(name: "BtlTaskList_AddTail", scope: !7, file: !7, line: 84, type: !2504, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2504 = !DISubroutineType(types: !2505)
!2505 = !{!71, !71, !71, !71}
!2506 = distinct !DISubprogram(name: "EftSmoke_Stop", scope: !7, file: !7, line: 943, type: !891, scopeLine: 943, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2507, keyInstructions: true)
!2507 = !{!2508}
!2508 = !DILocalVariable(name: "task", arg: 1, scope: !2506, file: !7, line: 943, type: !893)
!2509 = !DILocation(line: 0, scope: !2506)
!2510 = !DILocation(line: 944, column: 14, scope: !2511, atomGroup: 1, atomRank: 2)
!2511 = distinct !DILexicalBlock(scope: !2506, file: !7, line: 944, column: 9)
!2512 = !DILocation(line: 944, column: 19, scope: !2511, atomGroup: 1, atomRank: 1)
!2513 = !DILocation(line: 944, column: 28, scope: !2511)
!2514 = !DILocation(line: 944, column: 22, scope: !2511)
!2515 = !DILocation(line: 944, column: 35, scope: !2511, atomGroup: 2, atomRank: 2)
!2516 = !DILocation(line: 944, column: 78, scope: !2511, atomGroup: 2, atomRank: 1)
!2517 = !DILocation(line: 944, column: 89, scope: !2511)
!2518 = !DILocation(line: 944, column: 95, scope: !2511)
!2519 = !DILocation(line: 944, column: 95, scope: !2511, atomGroup: 3, atomRank: 2)
!2520 = !DILocation(line: 944, column: 78, scope: !2511, atomGroup: 3, atomRank: 1)
!2521 = !DILocation(line: 945, column: 44, scope: !2522)
!2522 = distinct !DILexicalBlock(scope: !2511, file: !7, line: 944, column: 101)
!2523 = !DILocation(line: 945, column: 51, scope: !2522)
!2524 = !DILocation(line: 945, column: 57, scope: !2522)
!2525 = !DILocation(line: 945, column: 57, scope: !2522, atomGroup: 4, atomRank: 2)
!2526 = !DILocation(line: 945, column: 57, scope: !2522, atomGroup: 4, atomRank: 1)
!2527 = !DILocation(line: 946, column: 5, scope: !2522)
!2528 = !DILocation(line: 947, column: 1, scope: !2506, atomGroup: 5, atomRank: 1)
!2529 = distinct !DISubprogram(name: "EftSmoke_Update", scope: !7, file: !7, line: 1056, type: !891, scopeLine: 1056, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2530, keyInstructions: true)
!2530 = !{!2531, !2532, !2533, !2535, !2536, !2537, !2538, !2539}
!2531 = !DILocalVariable(name: "task", arg: 1, scope: !2529, file: !7, line: 1056, type: !893)
!2532 = !DILocalVariable(name: "work", scope: !2529, file: !7, line: 1057, type: !97)
!2533 = !DILocalVariable(name: "part", scope: !2529, file: !7, line: 1058, type: !2534)
!2534 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !124, size: 32)
!2535 = !DILocalVariable(name: "i", scope: !2529, file: !7, line: 1059, type: !67)
!2536 = !DILocalVariable(name: "n", scope: !2529, file: !7, line: 1060, type: !67)
!2537 = !DILocalVariable(name: "x", scope: !2529, file: !7, line: 1061, type: !35)
!2538 = !DILocalVariable(name: "z", scope: !2529, file: !7, line: 1062, type: !35)
!2539 = !DILocalVariable(name: "flags", scope: !2529, file: !7, line: 1063, type: !11)
!2540 = !DILocation(line: 0, scope: !2529)
!2541 = !DILocation(line: 1057, column: 44, scope: !2529)
!2542 = !DILocation(line: 1057, column: 44, scope: !2529, atomGroup: 1, atomRank: 2)
!2543 = !DILocation(line: 1065, column: 9, scope: !2544)
!2544 = distinct !DILexicalBlock(scope: !2529, file: !7, line: 1065, column: 9)
!2545 = !DILocation(line: 1065, column: 9, scope: !2544, atomGroup: 2, atomRank: 2)
!2546 = !DILocation(line: 1067, column: 9, scope: !2544, atomGroup: 2, atomRank: 1)
!2547 = !DILocalVariable(name: "t", arg: 1, scope: !2548, file: !7, line: 6, type: !893)
!2548 = distinct !DISubprogram(name: "story_nimbus_smoke", scope: !7, file: !7, line: 6, type: !2549, scopeLine: 6, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2551, keyInstructions: true)
!2549 = !DISubroutineType(types: !2550)
!2550 = !{!68, !893}
!2551 = !{!2547}
!2552 = !DILocation(line: 0, scope: !2548, inlinedAt: !2553)
!2553 = distinct !DILocation(line: 1067, column: 13, scope: !2544)
!2554 = !DILocation(line: 6, column: 56, scope: !2548, inlinedAt: !2553)
!2555 = !DILocation(line: 6, column: 54, scope: !2548, inlinedAt: !2553, atomGroup: 3, atomRank: 2)
!2556 = !DILocation(line: 6, column: 76, scope: !2548, inlinedAt: !2553, atomGroup: 3, atomRank: 1)
!2557 = !DILocation(line: 1067, column: 13, scope: !2544, atomGroup: 3, atomRank: 2)
!2558 = !DILocation(line: 1067, column: 9, scope: !2544, atomGroup: 3, atomRank: 1)
!2559 = !DILocation(line: 1072, column: 19, scope: !2529)
!2560 = !DILocation(line: 1072, column: 19, scope: !2529, atomGroup: 5, atomRank: 2)
!2561 = !DILocation(line: 1073, column: 17, scope: !2562)
!2562 = distinct !DILexicalBlock(scope: !2529, file: !7, line: 1073, column: 9)
!2563 = !DILocation(line: 1073, column: 17, scope: !2562, atomGroup: 6, atomRank: 2)
!2564 = !DILocation(line: 1073, column: 9, scope: !2562, atomGroup: 6, atomRank: 1)
!2565 = !DILocation(line: 1074, column: 13, scope: !2566)
!2566 = distinct !DILexicalBlock(scope: !2567, file: !7, line: 1074, column: 13)
!2567 = distinct !DILexicalBlock(scope: !2562, file: !7, line: 1073, column: 23)
!2568 = !DILocation(line: 1074, column: 33, scope: !2566)
!2569 = !DILocation(line: 1074, column: 37, scope: !2566)
!2570 = !DILocation(line: 1074, column: 25, scope: !2566)
!2571 = !DILocation(line: 1074, column: 42, scope: !2566, atomGroup: 7, atomRank: 2)
!2572 = !DILocation(line: 1074, column: 42, scope: !2566, atomGroup: 7, atomRank: 1)
!2573 = !DILocation(line: 1075, column: 26, scope: !2574)
!2574 = distinct !DILexicalBlock(scope: !2566, file: !7, line: 1074, column: 48)
!2575 = !DILocation(line: 1076, column: 13, scope: !2574, atomGroup: 291, atomRank: 1)
!2576 = !DILocation(line: 1077, column: 27, scope: !2577)
!2577 = distinct !DILexicalBlock(scope: !2578, file: !7, line: 1077, column: 21)
!2578 = distinct !DILexicalBlock(scope: !2579, file: !7, line: 1076, column: 46)
!2579 = distinct !DILexicalBlock(scope: !2574, file: !7, line: 1076, column: 13)
!2580 = !DILocation(line: 1077, column: 32, scope: !2577, atomGroup: 12, atomRank: 2)
!2581 = !DILocation(line: 1077, column: 32, scope: !2577, atomGroup: 12, atomRank: 1)
!2582 = !DILocation(line: 1078, column: 31, scope: !2583)
!2583 = distinct !DILexicalBlock(scope: !2577, file: !7, line: 1077, column: 38)
!2584 = !DILocation(line: 1078, column: 43, scope: !2583)
!2585 = !DILocation(line: 1078, column: 21, scope: !2583)
!2586 = !DILocation(line: 1079, column: 25, scope: !2583, atomGroup: 13, atomRank: 2)
!2587 = !DILocation(line: 1080, column: 25, scope: !2583, atomGroup: 14, atomRank: 2)
!2588 = !DILocation(line: 1081, column: 37, scope: !2583)
!2589 = !DILocation(line: 1081, column: 30, scope: !2583)
!2590 = !DILocation(line: 1081, column: 21, scope: !2583)
!2591 = !DILocation(line: 1082, column: 21, scope: !2583)
!2592 = !DILocation(line: 1083, column: 66, scope: !2583)
!2593 = !DILocation(line: 1083, column: 21, scope: !2583)
!2594 = !DILocation(line: 1084, column: 44, scope: !2583)
!2595 = !DILocation(line: 1084, column: 55, scope: !2583)
!2596 = !DILocation(line: 1084, column: 79, scope: !2583)
!2597 = !DILocation(line: 1084, column: 67, scope: !2583)
!2598 = !DILocation(line: 1084, column: 53, scope: !2583, atomGroup: 15, atomRank: 3)
!2599 = !DILocation(line: 1084, column: 34, scope: !2583, atomGroup: 15, atomRank: 2)
!2600 = !DILocation(line: 1084, column: 32, scope: !2583, atomGroup: 15, atomRank: 1)
!2601 = !DILocation(line: 0, scope: !2548, inlinedAt: !2602)
!2602 = distinct !DILocation(line: 1086, column: 24, scope: !2603)
!2603 = distinct !DILexicalBlock(scope: !2583, file: !7, line: 1086, column: 24)
!2604 = !DILocation(line: 6, column: 49, scope: !2548, inlinedAt: !2602, atomGroup: 2, atomRank: 2)
!2605 = !DILocation(line: 6, column: 50, scope: !2548, inlinedAt: !2602, atomGroup: 2, atomRank: 1)
!2606 = !DILocation(line: 6, column: 56, scope: !2548, inlinedAt: !2602)
!2607 = !DILocation(line: 6, column: 54, scope: !2548, inlinedAt: !2602, atomGroup: 3, atomRank: 2)
!2608 = !DILocation(line: 6, column: 76, scope: !2548, inlinedAt: !2602, atomGroup: 3, atomRank: 1)
!2609 = !DILocation(line: 1086, column: 24, scope: !2603, atomGroup: 16, atomRank: 2)
!2610 = !DILocation(line: 1086, column: 24, scope: !2603, atomGroup: 16, atomRank: 1)
!2611 = !DILocation(line: 1086, column: 64, scope: !2603, atomGroup: 17, atomRank: 2)
!2612 = !DILocation(line: 1086, column: 55, scope: !2603)
!2613 = !DILocation(line: 1086, column: 63, scope: !2603, atomGroup: 17, atomRank: 1)
!2614 = !DILocation(line: 1086, column: 49, scope: !2603)
!2615 = !DILocation(line: 1077, column: 32, scope: !2577, atomGroup: 423, atomRank: 2)
!2616 = !DILocation(line: 1077, column: 32, scope: !2577, atomGroup: 423, atomRank: 1)
!2617 = !DILocation(line: 1077, column: 32, scope: !2577, atomGroup: 428, atomRank: 2)
!2618 = !DILocation(line: 1077, column: 32, scope: !2577, atomGroup: 428, atomRank: 1)
!2619 = !DILocation(line: 1077, column: 32, scope: !2577, atomGroup: 433, atomRank: 2)
!2620 = !DILocation(line: 1077, column: 32, scope: !2577, atomGroup: 433, atomRank: 1)
!2621 = !DILocation(line: 1077, column: 32, scope: !2577, atomGroup: 438, atomRank: 2)
!2622 = !DILocation(line: 1077, column: 32, scope: !2577, atomGroup: 438, atomRank: 1)
!2623 = !DILocation(line: 1076, column: 34, scope: !2579, atomGroup: 439, atomRank: 2)
!2624 = !DILocation(line: 1076, column: 42, scope: !2579, atomGroup: 440, atomRank: 2)
!2625 = !DILocation(line: 1076, column: 27, scope: !2579, atomGroup: 441, atomRank: 1)
!2626 = !DILocation(line: 1076, column: 13, scope: !2574, atomGroup: 442, atomRank: 1)
!2627 = distinct !{!2627, !2628, !2629}
!2628 = !DILocation(line: 1076, column: 13, scope: !2574)
!2629 = !DILocation(line: 1090, column: 13, scope: !2574)
!2630 = !DILocation(line: 1093, column: 18, scope: !2529)
!2631 = !DILocation(line: 1094, column: 15, scope: !2632)
!2632 = distinct !DILexicalBlock(scope: !2529, file: !7, line: 1094, column: 9)
!2633 = !DILocation(line: 1094, column: 21, scope: !2632)
!2634 = !DILocation(line: 1094, column: 21, scope: !2632, atomGroup: 23, atomRank: 2)
!2635 = !DILocation(line: 1094, column: 21, scope: !2632, atomGroup: 23, atomRank: 1)
!2636 = !DILocation(line: 1097, column: 23, scope: !2637)
!2637 = distinct !DILexicalBlock(scope: !2638, file: !7, line: 1097, column: 17)
!2638 = distinct !DILexicalBlock(scope: !2639, file: !7, line: 1096, column: 42)
!2639 = distinct !DILexicalBlock(scope: !2640, file: !7, line: 1096, column: 9)
!2640 = distinct !DILexicalBlock(scope: !2632, file: !7, line: 1094, column: 26)
!2641 = !DILocation(line: 1097, column: 28, scope: !2637, atomGroup: 28, atomRank: 2)
!2642 = !DILocation(line: 1097, column: 28, scope: !2637, atomGroup: 28, atomRank: 1)
!2643 = !DILocation(line: 1097, column: 28, scope: !2637, atomGroup: 443, atomRank: 2)
!2644 = !DILocation(line: 1097, column: 28, scope: !2637, atomGroup: 443, atomRank: 1)
!2645 = !DILocation(line: 1097, column: 28, scope: !2637, atomGroup: 448, atomRank: 2)
!2646 = !DILocation(line: 1097, column: 28, scope: !2637, atomGroup: 448, atomRank: 1)
!2647 = !DILocation(line: 1097, column: 28, scope: !2637, atomGroup: 453, atomRank: 2)
!2648 = !DILocation(line: 1097, column: 28, scope: !2637, atomGroup: 453, atomRank: 1)
!2649 = !DILocation(line: 1097, column: 28, scope: !2637, atomGroup: 458, atomRank: 2)
!2650 = !DILocation(line: 1097, column: 28, scope: !2637, atomGroup: 458, atomRank: 1)
!2651 = !DILocation(line: 1096, column: 30, scope: !2639, atomGroup: 459, atomRank: 2)
!2652 = !DILocation(line: 1096, column: 38, scope: !2639, atomGroup: 460, atomRank: 2)
!2653 = !DILocation(line: 1096, column: 23, scope: !2639, atomGroup: 461, atomRank: 1)
!2654 = !DILocation(line: 1096, column: 9, scope: !2640, atomGroup: 462, atomRank: 1)
!2655 = distinct !{!2655, !2656, !2657}
!2656 = !DILocation(line: 1096, column: 9, scope: !2640)
!2657 = !DILocation(line: 1100, column: 9, scope: !2640)
!2658 = !DILocation(line: 1101, column: 15, scope: !2659, atomGroup: 33, atomRank: 2)
!2659 = distinct !DILexicalBlock(scope: !2640, file: !7, line: 1101, column: 13)
!2660 = !DILocation(line: 1101, column: 15, scope: !2659, atomGroup: 33, atomRank: 1)
!2661 = !DILocation(line: 1102, column: 13, scope: !2662)
!2662 = distinct !DILexicalBlock(scope: !2659, file: !7, line: 1101, column: 21)
!2663 = !DILocation(line: 1103, column: 13, scope: !2662, atomGroup: 34, atomRank: 1)
!2664 = !DILocation(line: 1107, column: 5, scope: !2529, atomGroup: 295, atomRank: 1)
!2665 = !DILocation(line: 1108, column: 19, scope: !2666)
!2666 = distinct !DILexicalBlock(scope: !2667, file: !7, line: 1108, column: 13)
!2667 = distinct !DILexicalBlock(scope: !2668, file: !7, line: 1107, column: 38)
!2668 = distinct !DILexicalBlock(scope: !2529, file: !7, line: 1107, column: 5)
!2669 = !DILocation(line: 1108, column: 24, scope: !2666, atomGroup: 39, atomRank: 2)
!2670 = !DILocation(line: 1108, column: 24, scope: !2666, atomGroup: 39, atomRank: 1)
!2671 = !DILocation(line: 1109, column: 22, scope: !2672)
!2672 = distinct !DILexicalBlock(scope: !2666, file: !7, line: 1108, column: 30)
!2673 = !DILocation(line: 1109, column: 53, scope: !2672)
!2674 = !DILocation(line: 1109, column: 46, scope: !2672)
!2675 = !DILocation(line: 1109, column: 13, scope: !2672)
!2676 = !DILocation(line: 1110, column: 38, scope: !2672)
!2677 = !DILocation(line: 1110, column: 25, scope: !2672)
!2678 = !DILocation(line: 1110, column: 25, scope: !2672, atomGroup: 40, atomRank: 2)
!2679 = !DILocation(line: 1110, column: 25, scope: !2672, atomGroup: 40, atomRank: 1)
!2680 = !DILocation(line: 1111, column: 38, scope: !2672)
!2681 = !DILocation(line: 1111, column: 23, scope: !2672)
!2682 = !DILocation(line: 1111, column: 25, scope: !2672)
!2683 = !DILocation(line: 1111, column: 25, scope: !2672, atomGroup: 41, atomRank: 2)
!2684 = !DILocation(line: 1111, column: 25, scope: !2672, atomGroup: 41, atomRank: 1)
!2685 = !DILocation(line: 1112, column: 23, scope: !2672)
!2686 = !DILocation(line: 1112, column: 23, scope: !2672, atomGroup: 42, atomRank: 2)
!2687 = !DILocation(line: 1112, column: 23, scope: !2672, atomGroup: 42, atomRank: 1)
!2688 = !DILocation(line: 1113, column: 9, scope: !2672)
!2689 = !DILocation(line: 1107, column: 26, scope: !2668, atomGroup: 43, atomRank: 2)
!2690 = !DILocation(line: 1107, column: 34, scope: !2668, atomGroup: 44, atomRank: 2)
!2691 = !DILocation(line: 1107, column: 19, scope: !2668, atomGroup: 37, atomRank: 1)
!2692 = !DILocation(line: 1107, column: 5, scope: !2529, atomGroup: 38, atomRank: 1)
!2693 = distinct !{!2693, !2694, !2695}
!2694 = !DILocation(line: 1107, column: 5, scope: !2529)
!2695 = !DILocation(line: 1114, column: 5, scope: !2529)
!2696 = !DILocation(line: 1115, column: 1, scope: !2529, atomGroup: 46, atomRank: 1)
!2697 = distinct !DISubprogram(name: "EftSmoke_GetPos", scope: !7, file: !7, line: 950, type: !2698, scopeLine: 950, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2700, keyInstructions: true)
!2698 = !DISubroutineType(types: !2699)
!2699 = !{!404, !893}
!2700 = !{!2701}
!2701 = !DILocalVariable(name: "task", arg: 1, scope: !2697, file: !7, line: 950, type: !893)
!2702 = !DILocation(line: 0, scope: !2697)
!2703 = !DILocation(line: 951, column: 14, scope: !2704, atomGroup: 1, atomRank: 2)
!2704 = distinct !DILexicalBlock(scope: !2697, file: !7, line: 951, column: 9)
!2705 = !DILocation(line: 951, column: 14, scope: !2704, atomGroup: 1, atomRank: 1)
!2706 = !DILocation(line: 954, column: 15, scope: !2707)
!2707 = distinct !DILexicalBlock(scope: !2697, file: !7, line: 954, column: 9)
!2708 = !DILocation(line: 954, column: 9, scope: !2707)
!2709 = !DILocation(line: 954, column: 22, scope: !2707, atomGroup: 3, atomRank: 2)
!2710 = !DILocation(line: 954, column: 22, scope: !2707, atomGroup: 3, atomRank: 1)
!2711 = !DILocation(line: 957, column: 15, scope: !2712)
!2712 = distinct !DILexicalBlock(scope: !2697, file: !7, line: 957, column: 9)
!2713 = !DILocation(line: 957, column: 21, scope: !2712)
!2714 = !DILocation(line: 957, column: 21, scope: !2712, atomGroup: 5, atomRank: 2)
!2715 = !DILocation(line: 957, column: 21, scope: !2712, atomGroup: 5, atomRank: 1)
!2716 = !DILocation(line: 960, column: 48, scope: !2697)
!2717 = !DILocation(line: 960, column: 55, scope: !2697)
!2718 = !DILocation(line: 960, column: 12, scope: !2697, atomGroup: 7, atomRank: 2)
!2719 = !DILocation(line: 960, column: 5, scope: !2697, atomGroup: 7, atomRank: 1)
!2720 = !DILocation(line: 961, column: 1, scope: !2697, atomGroup: 8, atomRank: 1)
!2721 = distinct !DISubprogram(name: "EftSmoke_SetPos", scope: !7, file: !7, line: 964, type: !2722, scopeLine: 964, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2724, keyInstructions: true)
!2722 = !DISubroutineType(types: !2723)
!2723 = !{null, !893, !404}
!2724 = !{!2725, !2726}
!2725 = !DILocalVariable(name: "task", arg: 1, scope: !2721, file: !7, line: 964, type: !893)
!2726 = !DILocalVariable(name: "pos", arg: 2, scope: !2721, file: !7, line: 964, type: !404)
!2727 = !DILocation(line: 0, scope: !2721)
!2728 = !DILocation(line: 965, column: 14, scope: !2729, atomGroup: 1, atomRank: 2)
!2729 = distinct !DILexicalBlock(scope: !2721, file: !7, line: 965, column: 9)
!2730 = !DILocation(line: 965, column: 19, scope: !2729, atomGroup: 1, atomRank: 1)
!2731 = !DILocation(line: 965, column: 28, scope: !2729)
!2732 = !DILocation(line: 965, column: 22, scope: !2729)
!2733 = !DILocation(line: 965, column: 35, scope: !2729, atomGroup: 2, atomRank: 2)
!2734 = !DILocation(line: 965, column: 78, scope: !2729, atomGroup: 2, atomRank: 1)
!2735 = !DILocation(line: 965, column: 89, scope: !2729)
!2736 = !DILocation(line: 965, column: 95, scope: !2729)
!2737 = !DILocation(line: 965, column: 95, scope: !2729, atomGroup: 3, atomRank: 2)
!2738 = !DILocation(line: 965, column: 78, scope: !2729, atomGroup: 3, atomRank: 1)
!2739 = !DILocation(line: 966, column: 55, scope: !2740)
!2740 = distinct !DILexicalBlock(scope: !2729, file: !7, line: 965, column: 101)
!2741 = !DILocation(line: 966, column: 62, scope: !2740)
!2742 = !DILocation(line: 966, column: 19, scope: !2740)
!2743 = !DILocation(line: 966, column: 9, scope: !2740)
!2744 = !DILocation(line: 967, column: 5, scope: !2740)
!2745 = !DILocation(line: 968, column: 1, scope: !2721, atomGroup: 4, atomRank: 1)
!2746 = distinct !DISubprogram(name: "EftSmokeMgr_Init", scope: !7, file: !7, line: 972, type: !891, scopeLine: 972, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2747, keyInstructions: true)
!2747 = !{!2748, !2749, !2750, !2751, !2752, !2766, !2767, !2768, !2770, !2771, !2773, !2774, !2776, !2777}
!2748 = !DILocalVariable(name: "task", arg: 1, scope: !2746, file: !7, line: 972, type: !893)
!2749 = !DILocalVariable(name: "arg", scope: !2746, file: !7, line: 973, type: !106)
!2750 = !DILocalVariable(name: "pack", scope: !2746, file: !7, line: 974, type: !67)
!2751 = !DILocalVariable(name: "count", scope: !2746, file: !7, line: 975, type: !67)
!2752 = !DILocalVariable(name: "src", scope: !2746, file: !7, line: 976, type: !2753)
!2753 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2754, size: 32)
!2754 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSmokeSrc", file: !99, line: 138, baseType: !2755)
!2755 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSmokeSrc", file: !99, line: 128, size: 384, elements: !2756)
!2756 = !{!2757, !2758, !2759, !2760, !2761, !2762, !2763, !2764, !2765}
!2757 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !2755, file: !99, line: 129, baseType: !154, size: 96)
!2758 = !DIDerivedType(tag: DW_TAG_member, name: "damp", scope: !2755, file: !99, line: 130, baseType: !35, size: 32, offset: 96)
!2759 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !2755, file: !99, line: 131, baseType: !35, size: 32, offset: 128)
!2760 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !2755, file: !99, line: 132, baseType: !35, size: 32, offset: 160)
!2761 = !DIDerivedType(tag: DW_TAG_member, name: "lifeBase", scope: !2755, file: !99, line: 133, baseType: !57, size: 16, offset: 192)
!2762 = !DIDerivedType(tag: DW_TAG_member, name: "rate", scope: !2755, file: !99, line: 134, baseType: !57, size: 16, offset: 208)
!2763 = !DIDerivedType(tag: DW_TAG_member, name: "ambient", scope: !2755, file: !99, line: 135, baseType: !29, size: 32, offset: 224)
!2764 = !DIDerivedType(tag: DW_TAG_member, name: "diffuse", scope: !2755, file: !99, line: 136, baseType: !29, size: 32, offset: 256)
!2765 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !2755, file: !99, line: 137, baseType: !244, size: 96, offset: 288)
!2766 = !DILocalVariable(name: "list", scope: !2746, file: !7, line: 977, type: !2753)
!2767 = !DILocalVariable(name: "i", scope: !2746, file: !7, line: 978, type: !67)
!2768 = !DILocalVariable(name: "__r2l14", scope: !2769, file: !7, line: 980, type: !19)
!2769 = distinct !DILexicalBlock(scope: !2746, file: !7, line: 980, column: 21)
!2770 = !DILocalVariable(name: "__r2l15", scope: !2769, file: !7, line: 980, type: !67)
!2771 = !DILocalVariable(name: "__r2l16", scope: !2772, file: !7, line: 982, type: !908)
!2772 = distinct !DILexicalBlock(scope: !2746, file: !7, line: 982, column: 6)
!2773 = !DILocalVariable(name: "__r2l17", scope: !2772, file: !7, line: 982, type: !70)
!2774 = !DILocalVariable(name: "__r2l18", scope: !2775, file: !7, line: 983, type: !19)
!2775 = distinct !DILexicalBlock(scope: !2746, file: !7, line: 983, column: 27)
!2776 = !DILocalVariable(name: "__r2l19", scope: !2775, file: !7, line: 983, type: !67)
!2777 = !DILocalVariable(name: "__r2l20", scope: !2775, file: !7, line: 983, type: !893)
!2778 = distinct !DIAssignID()
!2779 = !DILocation(line: 0, scope: !2746)
!2780 = !DILocation(line: 973, column: 5, scope: !2746)
!2781 = !DILocation(line: 974, column: 16, scope: !2746, atomGroup: 1, atomRank: 2)
!2782 = !DILocation(line: 975, column: 17, scope: !2746, atomGroup: 2, atomRank: 2)
!2783 = !DILocation(line: 0, scope: !2769)
!2784 = !DILocation(line: 980, column: 91, scope: !2769, atomGroup: 5, atomRank: 2)
!2785 = !DILocation(line: 980, column: 114, scope: !2769, atomGroup: 3, atomRank: 2)
!2786 = !DILocation(line: 980, column: 20, scope: !2746, atomGroup: 3, atomRank: 2)
!2787 = !DILocation(line: 980, column: 18, scope: !2746, atomGroup: 3, atomRank: 1)
!2788 = !DILocation(line: 981, column: 5, scope: !2746)
!2789 = !DILocation(line: 982, column: 53, scope: !2772)
!2790 = !DILocation(line: 982, column: 31, scope: !2772, atomGroup: 6, atomRank: 2)
!2791 = !DILocation(line: 0, scope: !2772)
!2792 = !DILocation(line: 982, column: 111, scope: !2772)
!2793 = !DILocation(line: 982, column: 125, scope: !2772)
!2794 = !DILocation(line: 982, column: 147, scope: !2772)
!2795 = !DILocation(line: 982, column: 131, scope: !2772)
!2796 = !DILocation(line: 0, scope: !2775)
!2797 = !DILocation(line: 983, column: 102, scope: !2775)
!2798 = !DILocation(line: 983, column: 100, scope: !2775, atomGroup: 10, atomRank: 2)
!2799 = !DILocation(line: 983, column: 155, scope: !2775, atomGroup: 8, atomRank: 2)
!2800 = !DILocation(line: 983, column: 26, scope: !2746, atomGroup: 8, atomRank: 2)
!2801 = !DILocation(line: 983, column: 5, scope: !2746)
!2802 = !DILocation(line: 983, column: 24, scope: !2746, atomGroup: 8, atomRank: 1)
!2803 = !DILocation(line: 984, column: 12, scope: !2746, atomGroup: 12, atomRank: 3)
!2804 = !DILocation(line: 984, column: 12, scope: !2746, atomGroup: 12, atomRank: 2)
!2805 = !DILocation(line: 985, column: 14, scope: !2806, atomGroup: 13, atomRank: 2)
!2806 = distinct !DILexicalBlock(scope: !2746, file: !7, line: 985, column: 9)
!2807 = !DILocation(line: 985, column: 14, scope: !2806, atomGroup: 13, atomRank: 1)
!2808 = !DILocation(line: 988, column: 5, scope: !2746, atomGroup: 297, atomRank: 1)
!2809 = !DILocation(line: 989, column: 16, scope: !2810, atomGroup: 18, atomRank: 2)
!2810 = distinct !DILexicalBlock(scope: !2811, file: !7, line: 988, column: 33)
!2811 = distinct !DILexicalBlock(scope: !2746, file: !7, line: 988, column: 5)
!2812 = !DILocation(line: 990, column: 9, scope: !2810)
!2813 = !DILocation(line: 991, column: 21, scope: !2810, atomGroup: 19, atomRank: 2)
!2814 = !DILocation(line: 991, column: 19, scope: !2810, atomGroup: 19, atomRank: 1)
!2815 = distinct !DIAssignID()
!2816 = !DILocation(line: 992, column: 21, scope: !2810)
!2817 = !DILocation(line: 992, column: 21, scope: !2810, atomGroup: 20, atomRank: 2)
!2818 = !DILocation(line: 992, column: 19, scope: !2810, atomGroup: 20, atomRank: 1)
!2819 = distinct !DIAssignID()
!2820 = !DILocation(line: 993, column: 21, scope: !2810)
!2821 = !DILocation(line: 993, column: 21, scope: !2810, atomGroup: 21, atomRank: 2)
!2822 = !DILocation(line: 993, column: 19, scope: !2810, atomGroup: 21, atomRank: 1)
!2823 = distinct !DIAssignID()
!2824 = !DILocation(line: 994, column: 19, scope: !2810, atomGroup: 22, atomRank: 1)
!2825 = distinct !DIAssignID()
!2826 = !DILocation(line: 995, column: 30, scope: !2810)
!2827 = !DILocation(line: 995, column: 25, scope: !2810, atomGroup: 23, atomRank: 3)
!2828 = !DILocation(line: 995, column: 25, scope: !2810, atomGroup: 23, atomRank: 2)
!2829 = !DILocation(line: 995, column: 23, scope: !2810, atomGroup: 23, atomRank: 1)
!2830 = distinct !DIAssignID()
!2831 = !DILocation(line: 996, column: 25, scope: !2810)
!2832 = !DILocation(line: 996, column: 25, scope: !2810, atomGroup: 24, atomRank: 3)
!2833 = !DILocation(line: 996, column: 25, scope: !2810, atomGroup: 24, atomRank: 2)
!2834 = !DILocation(line: 996, column: 23, scope: !2810, atomGroup: 24, atomRank: 1)
!2835 = distinct !DIAssignID()
!2836 = !DILocation(line: 997, column: 25, scope: !2810)
!2837 = !DILocation(line: 997, column: 25, scope: !2810, atomGroup: 25, atomRank: 3)
!2838 = !DILocation(line: 997, column: 25, scope: !2810, atomGroup: 25, atomRank: 2)
!2839 = !DILocation(line: 997, column: 23, scope: !2810, atomGroup: 25, atomRank: 1)
!2840 = distinct !DIAssignID()
!2841 = !DILocation(line: 998, column: 25, scope: !2810)
!2842 = !DILocation(line: 998, column: 25, scope: !2810, atomGroup: 26, atomRank: 3)
!2843 = !DILocation(line: 998, column: 25, scope: !2810, atomGroup: 26, atomRank: 2)
!2844 = !DILocation(line: 998, column: 23, scope: !2810, atomGroup: 26, atomRank: 1)
!2845 = distinct !DIAssignID()
!2846 = !DILocation(line: 999, column: 30, scope: !2810)
!2847 = !DILocation(line: 999, column: 25, scope: !2810, atomGroup: 27, atomRank: 3)
!2848 = !DILocation(line: 999, column: 25, scope: !2810, atomGroup: 27, atomRank: 2)
!2849 = !DILocation(line: 999, column: 23, scope: !2810, atomGroup: 27, atomRank: 1)
!2850 = distinct !DIAssignID()
!2851 = !DILocation(line: 1000, column: 25, scope: !2810)
!2852 = !DILocation(line: 1000, column: 25, scope: !2810, atomGroup: 28, atomRank: 3)
!2853 = !DILocation(line: 1000, column: 25, scope: !2810, atomGroup: 28, atomRank: 2)
!2854 = !DILocation(line: 1000, column: 23, scope: !2810, atomGroup: 28, atomRank: 1)
!2855 = distinct !DIAssignID()
!2856 = !DILocation(line: 1001, column: 25, scope: !2810)
!2857 = !DILocation(line: 1001, column: 25, scope: !2810, atomGroup: 29, atomRank: 3)
!2858 = !DILocation(line: 1001, column: 25, scope: !2810, atomGroup: 29, atomRank: 2)
!2859 = !DILocation(line: 1001, column: 23, scope: !2810, atomGroup: 29, atomRank: 1)
!2860 = distinct !DIAssignID()
!2861 = !DILocation(line: 1002, column: 25, scope: !2810)
!2862 = !DILocation(line: 1002, column: 25, scope: !2810, atomGroup: 30, atomRank: 3)
!2863 = !DILocation(line: 1002, column: 25, scope: !2810, atomGroup: 30, atomRank: 2)
!2864 = !DILocation(line: 1002, column: 23, scope: !2810, atomGroup: 30, atomRank: 1)
!2865 = distinct !DIAssignID()
!2866 = !DILocation(line: 1003, column: 19, scope: !2810, atomGroup: 31, atomRank: 1)
!2867 = distinct !DIAssignID()
!2868 = !DILocation(line: 1004, column: 25, scope: !2810)
!2869 = !DILocation(line: 1004, column: 25, scope: !2810, atomGroup: 32, atomRank: 2)
!2870 = !DILocation(line: 1004, column: 18, scope: !2810, atomGroup: 32, atomRank: 1)
!2871 = distinct !DIAssignID()
!2872 = !DILocation(line: 1005, column: 25, scope: !2810)
!2873 = !DILocation(line: 1005, column: 25, scope: !2810, atomGroup: 33, atomRank: 2)
!2874 = !DILocation(line: 1005, column: 18, scope: !2810, atomGroup: 33, atomRank: 1)
!2875 = distinct !DIAssignID()
!2876 = !DILocation(line: 1006, column: 29, scope: !2810)
!2877 = !DILocation(line: 1006, column: 29, scope: !2810, atomGroup: 34, atomRank: 3)
!2878 = !DILocation(line: 1006, column: 24, scope: !2810, atomGroup: 34, atomRank: 2)
!2879 = !DILocation(line: 1006, column: 22, scope: !2810, atomGroup: 34, atomRank: 1)
!2880 = distinct !DIAssignID()
!2881 = !DILocation(line: 1007, column: 23, scope: !2810, atomGroup: 35, atomRank: 1)
!2882 = distinct !DIAssignID()
!2883 = !DILocation(line: 1008, column: 25, scope: !2810)
!2884 = !DILocation(line: 1008, column: 25, scope: !2810, atomGroup: 36, atomRank: 3)
!2885 = !DILocation(line: 1008, column: 20, scope: !2810, atomGroup: 36, atomRank: 2)
!2886 = !DILocation(line: 1008, column: 18, scope: !2810, atomGroup: 36, atomRank: 1)
!2887 = distinct !DIAssignID()
!2888 = !DILocation(line: 1009, column: 26, scope: !2810)
!2889 = !DILocation(line: 1009, column: 26, scope: !2810, atomGroup: 37, atomRank: 2)
!2890 = !DILocation(line: 1009, column: 19, scope: !2810, atomGroup: 37, atomRank: 1)
!2891 = distinct !DIAssignID()
!2892 = !DILocation(line: 0, scope: !2487, inlinedAt: !2893)
!2893 = distinct !DILocation(line: 1010, column: 9, scope: !2810)
!2894 = !DILocation(line: 936, column: 9, scope: !2495, inlinedAt: !2893)
!2895 = !DILocation(line: 936, column: 22, scope: !2495, inlinedAt: !2893, atomGroup: 1, atomRank: 2)
!2896 = !DILocation(line: 936, column: 22, scope: !2495, inlinedAt: !2893, atomGroup: 1, atomRank: 1)
!2897 = !DILocation(line: 939, column: 46, scope: !2487, inlinedAt: !2893)
!2898 = !DILocation(line: 939, column: 32, scope: !2487, inlinedAt: !2893)
!2899 = !DILocation(line: 939, column: 12, scope: !2487, inlinedAt: !2893, atomGroup: 3, atomRank: 2)
!2900 = !DILocation(line: 939, column: 5, scope: !2487, inlinedAt: !2893, atomGroup: 3, atomRank: 1)
!2901 = !DILocation(line: 988, column: 29, scope: !2811, atomGroup: 38, atomRank: 2)
!2902 = !DILocation(line: 988, column: 19, scope: !2811, atomGroup: 16, atomRank: 1)
!2903 = !DILocation(line: 988, column: 5, scope: !2746, atomGroup: 17, atomRank: 1)
!2904 = distinct !{!2904, !2905, !2906}
!2905 = !DILocation(line: 988, column: 5, scope: !2746)
!2906 = !DILocation(line: 1011, column: 5, scope: !2746)
!2907 = !DILocation(line: 1012, column: 1, scope: !2746)
!2908 = !DILocation(line: 1012, column: 1, scope: !2746, atomGroup: 40, atomRank: 1)
!2909 = !DISubprogram(name: "BtlStage_GetFxResB", scope: !7, file: !7, line: 108, type: !612, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2910 = !DISubprogram(name: "EftTexSet_Load8", scope: !7, file: !7, line: 93, type: !974, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2911 = !DISubprogram(name: "BtlStage_GetFxResA", scope: !7, file: !7, line: 109, type: !612, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2912 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !7, file: !7, line: 83, type: !2913, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2913 = !DISubroutineType(types: !2914)
!2914 = !{!71, !71, !67, !67}
!2915 = !DISubprogram(name: "BtlStage_GetFxResB2", scope: !7, file: !7, line: 110, type: !2916, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2916 = !DISubroutineType(types: !2917)
!2917 = !{!2918}
!2918 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2754, size: 64)
!2919 = distinct !DISubprogram(name: "EftSmokeMgr_Term", scope: !7, file: !7, line: 1015, type: !989, scopeLine: 1015, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2920, keyInstructions: true)
!2920 = !{!2921, !2936}
!2921 = !DILocalVariable(name: "__r2l21", scope: !2922, file: !7, line: 1019, type: !2923)
!2922 = distinct !DILexicalBlock(scope: !2919, file: !7, line: 1019, column: 6)
!2923 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2924, size: 32)
!2924 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSmokeMgr", file: !99, line: 166, baseType: !2925)
!2925 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSmokeMgr", file: !99, line: 160, size: 1152, elements: !2926)
!2926 = !{!2927, !2928, !2929, !2931, !2932}
!2927 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !2925, file: !99, line: 161, baseType: !96, size: 32)
!2928 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !2925, file: !99, line: 162, baseType: !67, size: 32, offset: 32)
!2929 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !2925, file: !99, line: 163, baseType: !2930, size: 256, offset: 64)
!2930 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 256, elements: !280)
!2931 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !2925, file: !99, line: 164, baseType: !18, size: 64, offset: 320)
!2932 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !2925, file: !99, line: 165, baseType: !2933, size: 768, offset: 384)
!2933 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 768, elements: !2934)
!2934 = !{!2935}
!2935 = !DISubrange(count: 96)
!2936 = !DILocalVariable(name: "__r2l22", scope: !2922, file: !7, line: 1019, type: !67)
!2937 = !DILocation(line: 1978, column: 80, scope: !2938, inlinedAt: !2939, atomGroup: 2, atomRank: 1)
!2938 = distinct !DISubprogram(name: "Port_StoryNimbusSmokeReset", scope: !7, file: !7, line: 1978, type: !989, scopeLine: 1978, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2939 = distinct !DILocation(line: 1017, column: 47, scope: !2919)
!2940 = !DILocation(line: 1978, column: 59, scope: !2938, inlinedAt: !2939, atomGroup: 1, atomRank: 1)
!2941 = !DILocation(line: 1019, column: 31, scope: !2922, atomGroup: 1, atomRank: 2)
!2942 = !DILocation(line: 0, scope: !2922)
!2943 = !DILocation(line: 1019, column: 69, scope: !2922, atomGroup: 2, atomRank: 2)
!2944 = !DILocation(line: 1019, column: 114, scope: !2922)
!2945 = !DILocation(line: 1019, column: 92, scope: !2922)
!2946 = !DILocation(line: 1020, column: 18, scope: !2919, atomGroup: 3, atomRank: 1)
!2947 = !DILocation(line: 1021, column: 1, scope: !2919, atomGroup: 4, atomRank: 1)
!2948 = !DILocation(line: 1978, column: 80, scope: !2938, atomGroup: 2, atomRank: 1)
!2949 = !DILocation(line: 1978, column: 59, scope: !2938, atomGroup: 1, atomRank: 1)
!2950 = !DILocation(line: 1978, column: 83, scope: !2938, atomGroup: 3, atomRank: 1)
!2951 = distinct !DISubprogram(name: "EftSmokeMgr_Update", scope: !7, file: !7, line: 1024, type: !989, scopeLine: 1024, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2952 = !DILocation(line: 1025, column: 51, scope: !2953)
!2953 = distinct !DILexicalBlock(scope: !2951, file: !7, line: 1025, column: 9)
!2954 = !DILocation(line: 1025, column: 65, scope: !2953)
!2955 = !DILocation(line: 1025, column: 9, scope: !2953)
!2956 = !DILocation(line: 1025, column: 74, scope: !2953, atomGroup: 1, atomRank: 2)
!2957 = !DILocation(line: 1025, column: 74, scope: !2953, atomGroup: 1, atomRank: 1)
!2958 = !DILocation(line: 1026, column: 60, scope: !2959)
!2959 = distinct !DILexicalBlock(scope: !2953, file: !7, line: 1025, column: 80)
!2960 = !DILocation(line: 1026, column: 45, scope: !2959)
!2961 = !DILocation(line: 1026, column: 30, scope: !2959, atomGroup: 2, atomRank: 2)
!2962 = !DILocation(line: 1026, column: 9, scope: !2959)
!2963 = !DILocation(line: 1026, column: 23, scope: !2959)
!2964 = !DILocation(line: 1026, column: 28, scope: !2959, atomGroup: 2, atomRank: 1)
!2965 = !DILocation(line: 1027, column: 5, scope: !2959)
!2966 = !DILocation(line: 1028, column: 1, scope: !2951, atomGroup: 3, atomRank: 1)
!2967 = !DISubprogram(name: "EftVram_AddTex", scope: !7, file: !7, line: 95, type: !2968, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2968 = !DISubroutineType(types: !2969)
!2969 = !{!18, !71, !67, !67}
!2970 = distinct !DISubprogram(name: "EftSmoke_Init", scope: !7, file: !7, line: 1031, type: !2971, scopeLine: 1031, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2973, keyInstructions: true)
!2971 = !DISubroutineType(types: !2972)
!2972 = !{null, !893, !2490}
!2973 = !{!2974, !2975, !2976, !2977, !2978}
!2974 = !DILocalVariable(name: "task", arg: 1, scope: !2970, file: !7, line: 1031, type: !893)
!2975 = !DILocalVariable(name: "arg", arg: 2, scope: !2970, file: !7, line: 1031, type: !2490)
!2976 = !DILocalVariable(name: "work", scope: !2970, file: !7, line: 1032, type: !97)
!2977 = !DILocalVariable(name: "n", scope: !2970, file: !7, line: 1033, type: !67)
!2978 = !DILocalVariable(name: "i", scope: !2970, file: !7, line: 1034, type: !67)
!2979 = !DILocation(line: 0, scope: !2970)
!2980 = !DILocation(line: 1032, column: 44, scope: !2970)
!2981 = !DILocation(line: 1032, column: 44, scope: !2970, atomGroup: 1, atomRank: 2)
!2982 = !DILocation(line: 1036, column: 12, scope: !2970)
!2983 = !DILocation(line: 1036, column: 5, scope: !2970)
!2984 = !DILocation(line: 1037, column: 11, scope: !2970)
!2985 = !DILocation(line: 1037, column: 17, scope: !2970, atomGroup: 2, atomRank: 1)
!2986 = !DILocation(line: 1038, column: 17, scope: !2970)
!2987 = !DILocation(line: 1038, column: 31, scope: !2970)
!2988 = !DILocation(line: 1038, column: 15, scope: !2970, atomGroup: 3, atomRank: 1)
!2989 = !DILocation(line: 1039, column: 9, scope: !2970)
!2990 = !DILocation(line: 1039, column: 21, scope: !2970)
!2991 = !DILocation(line: 1040, column: 5, scope: !2970)
!2992 = !DILocation(line: 1041, column: 9, scope: !2993)
!2993 = distinct !DILexicalBlock(scope: !2994, file: !7, line: 1040, column: 29)
!2994 = distinct !DILexicalBlock(scope: !2970, file: !7, line: 1040, column: 5)
!2995 = !DILocation(line: 1040, column: 25, scope: !2994, atomGroup: 8, atomRank: 2)
!2996 = !DILocation(line: 1040, column: 19, scope: !2994, atomGroup: 6, atomRank: 1)
!2997 = !DILocation(line: 1040, column: 5, scope: !2970, atomGroup: 7, atomRank: 1)
!2998 = distinct !{!2998, !2991, !2999}
!2999 = !DILocation(line: 1042, column: 5, scope: !2970)
!3000 = !DILocation(line: 1043, column: 1, scope: !2970, atomGroup: 10, atomRank: 1)
!3001 = distinct !DISubprogram(name: "EftSmoke_Term", scope: !7, file: !7, line: 1046, type: !989, scopeLine: 1046, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!3002 = !DILocation(line: 1047, column: 1, scope: !3001, atomGroup: 1, atomRank: 1)
!3003 = distinct !DISubprogram(name: "EftSmoke_Reset", scope: !7, file: !7, line: 1050, type: !989, scopeLine: 1050, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!3004 = !DILocation(line: 1051, column: 1, scope: !3003, atomGroup: 1, atomRank: 1)
!3005 = !DISubprogram(name: "BtlScene_IsTimeStopped", scope: !7, file: !7, line: 81, type: !612, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3006 = !DISubprogram(name: "Rand_FloatRange", scope: !7, file: !7, line: 64, type: !3007, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3007 = !DISubroutineType(types: !3008)
!3008 = !{!35, !35, !35}
!3009 = !DISubprogram(name: "BtlTask_SetDead", scope: !7, file: !7, line: 112, type: !1653, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3010 = !DISubprogram(name: "Vec3_Add", scope: !7, file: !7, line: 70, type: !541, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3011 = distinct !DISubprogram(name: "EftSmoke_Draw", scope: !7, file: !7, line: 1130, type: !891, scopeLine: 1130, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3012, keyInstructions: true)
!3012 = !{!3013, !3014, !3015, !3016, !3017, !3018, !3019, !3020, !3021, !3022, !3023, !3024, !3025, !3026, !3027, !3028, !3029, !3030, !3031, !3032, !3038, !3039, !3040, !3042, !3043, !3044, !3045, !3046, !3047, !3048, !3049, !3050, !3051, !3052}
!3013 = !DILocalVariable(name: "task", arg: 1, scope: !3011, file: !7, line: 1130, type: !893)
!3014 = !DILocalVariable(name: "base", scope: !3011, file: !7, line: 1131, type: !88)
!3015 = !DILocalVariable(name: "light", scope: !3011, file: !7, line: 1132, type: !88)
!3016 = !DILocalVariable(name: "col", scope: !3011, file: !7, line: 1133, type: !88)
!3017 = !DILocalVariable(name: "diffuse", scope: !3011, file: !7, line: 1134, type: !88)
!3018 = !DILocalVariable(name: "ambient", scope: !3011, file: !7, line: 1135, type: !88)
!3019 = !DILocalVariable(name: "d", scope: !3011, file: !7, line: 1136, type: !88)
!3020 = !DILocalVariable(name: "tex", scope: !3011, file: !7, line: 1137, type: !96)
!3021 = !DILocalVariable(name: "work", scope: !3011, file: !7, line: 1138, type: !97)
!3022 = !DILocalVariable(name: "part", scope: !3011, file: !7, line: 1139, type: !2534)
!3023 = !DILocalVariable(name: "bright", scope: !3011, file: !7, line: 1140, type: !35)
!3024 = !DILocalVariable(name: "alpha", scope: !3011, file: !7, line: 1141, type: !35)
!3025 = !DILocalVariable(name: "one", scope: !3011, file: !7, line: 1142, type: !35)
!3026 = !DILocalVariable(name: "zero", scope: !3011, file: !7, line: 1143, type: !35)
!3027 = !DILocalVariable(name: "hi", scope: !3011, file: !7, line: 1144, type: !35)
!3028 = !DILocalVariable(name: "lo", scope: !3011, file: !7, line: 1145, type: !35)
!3029 = !DILocalVariable(name: "life", scope: !3011, file: !7, line: 1146, type: !67)
!3030 = !DILocalVariable(name: "fade", scope: !3011, file: !7, line: 1147, type: !67)
!3031 = !DILocalVariable(name: "i", scope: !3011, file: !7, line: 1148, type: !67)
!3032 = !DILocalVariable(name: "__r2l23", scope: !3033, file: !7, line: 1184, type: !35)
!3033 = distinct !DILexicalBlock(scope: !3034, file: !7, line: 1184, column: 14)
!3034 = distinct !DILexicalBlock(scope: !3035, file: !7, line: 1175, column: 30)
!3035 = distinct !DILexicalBlock(scope: !3036, file: !7, line: 1175, column: 13)
!3036 = distinct !DILexicalBlock(scope: !3037, file: !7, line: 1174, column: 38)
!3037 = distinct !DILexicalBlock(scope: !3011, file: !7, line: 1174, column: 5)
!3038 = !DILocalVariable(name: "__r2l24", scope: !3033, file: !7, line: 1184, type: !404)
!3039 = !DILocalVariable(name: "__r2l25", scope: !3033, file: !7, line: 1184, type: !404)
!3040 = !DILocalVariable(name: "__r2l26", scope: !3041, file: !7, line: 1207, type: !96)
!3041 = distinct !DILexicalBlock(scope: !3034, file: !7, line: 1207, column: 14)
!3042 = !DILocalVariable(name: "__r2l27", scope: !3041, file: !7, line: 1207, type: !36)
!3043 = !DILocalVariable(name: "__r2l28", scope: !3041, file: !7, line: 1207, type: !36)
!3044 = !DILocalVariable(name: "__r2l29", scope: !3041, file: !7, line: 1207, type: !87)
!3045 = !DILocalVariable(name: "__r2l30", scope: !3041, file: !7, line: 1207, type: !35)
!3046 = !DILocalVariable(name: "__r2l31", scope: !3041, file: !7, line: 1207, type: !35)
!3047 = !DILocalVariable(name: "__r2l32", scope: !3041, file: !7, line: 1207, type: !35)
!3048 = !DILocalVariable(name: "__r2l33", scope: !3041, file: !7, line: 1207, type: !35)
!3049 = !DILocalVariable(name: "__r2l34", scope: !3041, file: !7, line: 1207, type: !35)
!3050 = !DILocalVariable(name: "__r2l35", scope: !3041, file: !7, line: 1207, type: !36)
!3051 = !DILocalVariable(name: "__r2l36", scope: !3041, file: !7, line: 1207, type: !36)
!3052 = !DILocalVariable(name: "__r2l37", scope: !3041, file: !7, line: 1207, type: !36)
!3053 = distinct !DIAssignID()
!3054 = !DILocation(line: 0, scope: !3011)
!3055 = distinct !DIAssignID()
!3056 = distinct !DIAssignID()
!3057 = distinct !DIAssignID()
!3058 = distinct !DIAssignID()
!3059 = distinct !DIAssignID()
!3060 = !DILocation(line: 1131, column: 5, scope: !3011)
!3061 = !DILocation(line: 1132, column: 5, scope: !3011)
!3062 = !DILocation(line: 1133, column: 5, scope: !3011)
!3063 = !DILocation(line: 1134, column: 5, scope: !3011)
!3064 = !DILocation(line: 1135, column: 5, scope: !3011)
!3065 = !DILocation(line: 1136, column: 5, scope: !3011)
!3066 = !DILocation(line: 1138, column: 44, scope: !3011)
!3067 = !DILocation(line: 1138, column: 44, scope: !3011, atomGroup: 1, atomRank: 2)
!3068 = !DILocation(line: 1150, column: 39, scope: !3011)
!3069 = !DILocation(line: 1150, column: 43, scope: !3011, atomGroup: 3, atomRank: 2)
!3070 = !DILocation(line: 1151, column: 9, scope: !3071)
!3071 = distinct !DILexicalBlock(scope: !3011, file: !7, line: 1151, column: 9)
!3072 = !DILocation(line: 1151, column: 20, scope: !3071)
!3073 = !DILocation(line: 1151, column: 26, scope: !3071)
!3074 = !DILocation(line: 1151, column: 26, scope: !3071, atomGroup: 4, atomRank: 2)
!3075 = !DILocation(line: 1151, column: 26, scope: !3071, atomGroup: 4, atomRank: 1)
!3076 = !DILocation(line: 1154, column: 10, scope: !3077)
!3077 = distinct !DILexicalBlock(scope: !3011, file: !7, line: 1154, column: 9)
!3078 = !DILocation(line: 1154, column: 10, scope: !3077, atomGroup: 6, atomRank: 2)
!3079 = !DILocation(line: 1156, column: 9, scope: !3077, atomGroup: 6, atomRank: 1)
!3080 = !DILocation(line: 0, scope: !2548, inlinedAt: !3081)
!3081 = distinct !DILocation(line: 1156, column: 13, scope: !3077)
!3082 = !DILocation(line: 6, column: 56, scope: !2548, inlinedAt: !3081)
!3083 = !DILocation(line: 6, column: 54, scope: !2548, inlinedAt: !3081, atomGroup: 3, atomRank: 2)
!3084 = !DILocation(line: 6, column: 76, scope: !2548, inlinedAt: !3081, atomGroup: 3, atomRank: 1)
!3085 = !DILocation(line: 1156, column: 13, scope: !3077, atomGroup: 7, atomRank: 2)
!3086 = !DILocation(line: 1156, column: 9, scope: !3077, atomGroup: 7, atomRank: 1)
!3087 = !DILocation(line: 1161, column: 18, scope: !3011)
!3088 = !DILocation(line: 1162, column: 14, scope: !3011, atomGroup: 10, atomRank: 2)
!3089 = !DILocation(line: 1165, column: 5, scope: !3011)
!3090 = !DILocation(line: 1166, column: 21, scope: !3011)
!3091 = !DILocation(line: 1166, column: 34, scope: !3011)
!3092 = !DILocation(line: 1166, column: 20, scope: !3011)
!3093 = !DILocation(line: 1166, column: 5, scope: !3011)
!3094 = !DILocation(line: 1167, column: 5, scope: !3011)
!3095 = !DILocation(line: 1168, column: 5, scope: !3011)
!3096 = !DILocation(line: 1169, column: 27, scope: !3011)
!3097 = !DILocation(line: 1169, column: 35, scope: !3011)
!3098 = !DILocation(line: 1169, column: 52, scope: !3011)
!3099 = !DILocation(line: 1169, column: 54, scope: !3011)
!3100 = !DILocation(line: 1169, column: 85, scope: !3011)
!3101 = !DILocation(line: 1169, column: 5, scope: !3011)
!3102 = !DILocation(line: 1170, column: 34, scope: !3011)
!3103 = !DILocation(line: 1170, column: 42, scope: !3011)
!3104 = !DILocation(line: 1170, column: 63, scope: !3011)
!3105 = !DILocation(line: 1170, column: 84, scope: !3011)
!3106 = !DILocation(line: 1170, column: 5, scope: !3011)
!3107 = !DILocation(line: 1171, column: 34, scope: !3011)
!3108 = !DILocation(line: 1171, column: 42, scope: !3011)
!3109 = !DILocation(line: 1171, column: 63, scope: !3011)
!3110 = !DILocation(line: 1171, column: 84, scope: !3011)
!3111 = !DILocation(line: 1171, column: 5, scope: !3011)
!3112 = !DILocation(line: 1174, column: 5, scope: !3011, atomGroup: 304, atomRank: 1)
!3113 = !DILocation(line: 1175, column: 19, scope: !3035)
!3114 = !DILocation(line: 1175, column: 24, scope: !3035, atomGroup: 18, atomRank: 2)
!3115 = !DILocation(line: 1175, column: 24, scope: !3035, atomGroup: 18, atomRank: 1)
!3116 = !DILocation(line: 1177, column: 31, scope: !3034, atomGroup: 20, atomRank: 2)
!3117 = !DILocation(line: 1178, column: 22, scope: !3118, atomGroup: 21, atomRank: 2)
!3118 = distinct !DILexicalBlock(scope: !3034, file: !7, line: 1178, column: 17)
!3119 = !DILocation(line: 1178, column: 22, scope: !3118, atomGroup: 21, atomRank: 1)
!3120 = !DILocation(line: 1179, column: 33, scope: !3121)
!3121 = distinct !DILexicalBlock(scope: !3118, file: !7, line: 1178, column: 30)
!3122 = !DILocation(line: 1179, column: 31, scope: !3121)
!3123 = !DILocation(line: 1179, column: 43, scope: !3121, atomGroup: 22, atomRank: 2)
!3124 = !DILocation(line: 1180, column: 13, scope: !3121)
!3125 = !DILocation(line: 0, scope: !3034)
!3126 = !DILocation(line: 1181, column: 26, scope: !3034)
!3127 = !DILocation(line: 1181, column: 13, scope: !3034)
!3128 = !DILocation(line: 1182, column: 17, scope: !3034)
!3129 = !DILocation(line: 1182, column: 17, scope: !3034, atomGroup: 23, atomRank: 2)
!3130 = !DILocation(line: 1182, column: 17, scope: !3034, atomGroup: 23, atomRank: 1)
!3131 = distinct !DIAssignID()
!3132 = !DILocation(line: 1183, column: 13, scope: !3034)
!3133 = !DILocation(line: 1184, column: 39, scope: !3033, atomGroup: 24, atomRank: 2)
!3134 = !DILocation(line: 0, scope: !3033)
!3135 = !DILocation(line: 1184, column: 126, scope: !3033)
!3136 = !DILocation(line: 1185, column: 21, scope: !3137)
!3137 = distinct !DILexicalBlock(scope: !3034, file: !7, line: 1185, column: 17)
!3138 = !DILocation(line: 1185, column: 23, scope: !3137, atomGroup: 27, atomRank: 2)
!3139 = !DILocation(line: 1185, column: 23, scope: !3137, atomGroup: 27, atomRank: 1)
!3140 = !DILocation(line: 1186, column: 23, scope: !3141, atomGroup: 28, atomRank: 1)
!3141 = distinct !DILexicalBlock(scope: !3137, file: !7, line: 1185, column: 33)
!3142 = distinct !DIAssignID()
!3143 = !DILocation(line: 1187, column: 13, scope: !3141)
!3144 = !DILocation(line: 1188, column: 21, scope: !3145)
!3145 = distinct !DILexicalBlock(scope: !3034, file: !7, line: 1188, column: 17)
!3146 = !DILocation(line: 1188, column: 23, scope: !3145, atomGroup: 29, atomRank: 2)
!3147 = !DILocation(line: 1188, column: 23, scope: !3145, atomGroup: 29, atomRank: 1)
!3148 = !DILocation(line: 1189, column: 23, scope: !3149, atomGroup: 30, atomRank: 1)
!3149 = distinct !DILexicalBlock(scope: !3145, file: !7, line: 1188, column: 33)
!3150 = distinct !DIAssignID()
!3151 = !DILocation(line: 1190, column: 13, scope: !3149)
!3152 = !DILocation(line: 1191, column: 21, scope: !3153)
!3153 = distinct !DILexicalBlock(scope: !3034, file: !7, line: 1191, column: 17)
!3154 = !DILocation(line: 1191, column: 23, scope: !3153, atomGroup: 31, atomRank: 2)
!3155 = !DILocation(line: 1191, column: 23, scope: !3153, atomGroup: 31, atomRank: 1)
!3156 = !DILocation(line: 1192, column: 23, scope: !3157, atomGroup: 32, atomRank: 1)
!3157 = distinct !DILexicalBlock(scope: !3153, file: !7, line: 1191, column: 33)
!3158 = distinct !DIAssignID()
!3159 = !DILocation(line: 1193, column: 13, scope: !3157)
!3160 = !DILocation(line: 1194, column: 13, scope: !3034)
!3161 = !DILocation(line: 1195, column: 21, scope: !3162)
!3162 = distinct !DILexicalBlock(scope: !3034, file: !7, line: 1195, column: 17)
!3163 = !DILocation(line: 1195, column: 23, scope: !3162, atomGroup: 33, atomRank: 2)
!3164 = !DILocation(line: 1195, column: 23, scope: !3162, atomGroup: 33, atomRank: 1)
!3165 = !DILocation(line: 1196, column: 23, scope: !3166, atomGroup: 34, atomRank: 1)
!3166 = distinct !DILexicalBlock(scope: !3162, file: !7, line: 1195, column: 40)
!3167 = distinct !DIAssignID()
!3168 = !DILocation(line: 1197, column: 13, scope: !3166)
!3169 = !DILocation(line: 1198, column: 21, scope: !3170)
!3170 = distinct !DILexicalBlock(scope: !3034, file: !7, line: 1198, column: 17)
!3171 = !DILocation(line: 1198, column: 23, scope: !3170, atomGroup: 35, atomRank: 2)
!3172 = !DILocation(line: 1198, column: 23, scope: !3170, atomGroup: 35, atomRank: 1)
!3173 = !DILocation(line: 1199, column: 23, scope: !3174, atomGroup: 36, atomRank: 1)
!3174 = distinct !DILexicalBlock(scope: !3170, file: !7, line: 1198, column: 40)
!3175 = distinct !DIAssignID()
!3176 = !DILocation(line: 1200, column: 13, scope: !3174)
!3177 = !DILocation(line: 1201, column: 21, scope: !3178)
!3178 = distinct !DILexicalBlock(scope: !3034, file: !7, line: 1201, column: 17)
!3179 = !DILocation(line: 1201, column: 23, scope: !3178, atomGroup: 37, atomRank: 2)
!3180 = !DILocation(line: 1201, column: 23, scope: !3178, atomGroup: 37, atomRank: 1)
!3181 = !DILocation(line: 1202, column: 23, scope: !3182, atomGroup: 38, atomRank: 1)
!3182 = distinct !DILexicalBlock(scope: !3178, file: !7, line: 1201, column: 40)
!3183 = distinct !DIAssignID()
!3184 = !DILocation(line: 1203, column: 13, scope: !3182)
!3185 = !DILocation(line: 1204, column: 23, scope: !3034)
!3186 = !DILocation(line: 1204, column: 25, scope: !3034, atomGroup: 39, atomRank: 1)
!3187 = !DILocation(line: 0, scope: !3041)
!3188 = !DILocation(line: 1207, column: 78, scope: !3041)
!3189 = !DILocation(line: 1207, column: 83, scope: !3041)
!3190 = !DILocation(line: 0, scope: !2548, inlinedAt: !3191)
!3191 = distinct !DILocation(line: 1207, column: 102, scope: !3041)
!3192 = !DILocation(line: 6, column: 56, scope: !2548, inlinedAt: !3191)
!3193 = !DILocation(line: 6, column: 54, scope: !2548, inlinedAt: !3191, atomGroup: 3, atomRank: 2)
!3194 = !DILocation(line: 6, column: 76, scope: !2548, inlinedAt: !3191, atomGroup: 3, atomRank: 1)
!3195 = !DILocation(line: 1207, column: 102, scope: !3041, atomGroup: 44, atomRank: 2)
!3196 = !DILocation(line: 1207, column: 102, scope: !3041, atomGroup: 44, atomRank: 1)
!3197 = !DILocation(line: 1207, column: 171, scope: !3041)
!3198 = !DILocation(line: 1207, column: 190, scope: !3041)
!3199 = !DILocation(line: 1207, column: 184, scope: !3041)
!3200 = !DILocation(line: 1207, column: 184, scope: !3041, atomGroup: 45, atomRank: 2)
!3201 = !DILocation(line: 1207, column: 184, scope: !3041, atomGroup: 45, atomRank: 1)
!3202 = !DILocation(line: 1207, column: 182, scope: !3041)
!3203 = !DILocation(line: 1207, column: 170, scope: !3041)
!3204 = !DILocation(line: 1207, column: 155, scope: !3041)
!3205 = !DILocation(line: 1207, column: 141, scope: !3041)
!3206 = !DILocation(line: 1207, column: 99, scope: !3041, atomGroup: 301, atomRank: 2)
!3207 = !DILocation(line: 0, scope: !2548, inlinedAt: !3208)
!3208 = distinct !DILocation(line: 1207, column: 293, scope: !3041)
!3209 = !DILocation(line: 1207, column: 362, scope: !3041)
!3210 = !DILocation(line: 1207, column: 381, scope: !3041)
!3211 = !DILocation(line: 1207, column: 375, scope: !3041)
!3212 = !DILocation(line: 1207, column: 375, scope: !3041, atomGroup: 48, atomRank: 2)
!3213 = !DILocation(line: 1207, column: 375, scope: !3041, atomGroup: 48, atomRank: 1)
!3214 = !DILocation(line: 1207, column: 373, scope: !3041)
!3215 = !DILocation(line: 1207, column: 361, scope: !3041)
!3216 = !DILocation(line: 1207, column: 346, scope: !3041)
!3217 = !DILocation(line: 1207, column: 332, scope: !3041)
!3218 = !DILocation(line: 1207, column: 293, scope: !3041)
!3219 = !DILocation(line: 1207, column: 290, scope: !3041, atomGroup: 46, atomRank: 2)
!3220 = !DILocation(line: 1207, column: 635, scope: !3041, atomGroup: 55, atomRank: 2)
!3221 = !DILocation(line: 1207, column: 675, scope: !3041, atomGroup: 56, atomRank: 2)
!3222 = !DILocation(line: 1207, column: 715, scope: !3041, atomGroup: 57, atomRank: 2)
!3223 = !DILocation(line: 1207, column: 742, scope: !3041)
!3224 = !DILocation(line: 1207, column: 751, scope: !3041)
!3225 = !DILocation(line: 1207, column: 760, scope: !3041)
!3226 = !DILocation(line: 1207, column: 769, scope: !3041)
!3227 = !DILocation(line: 1207, column: 823, scope: !3041)
!3228 = !DILocation(line: 1207, column: 832, scope: !3041)
!3229 = !DILocation(line: 1207, column: 726, scope: !3041)
!3230 = !DILocation(line: 1217, column: 9, scope: !3034)
!3231 = !DILocation(line: 1174, column: 26, scope: !3037, atomGroup: 58, atomRank: 2)
!3232 = !DILocation(line: 1174, column: 34, scope: !3037, atomGroup: 59, atomRank: 2)
!3233 = !DILocation(line: 1174, column: 19, scope: !3037, atomGroup: 16, atomRank: 1)
!3234 = !DILocation(line: 1174, column: 5, scope: !3011, atomGroup: 17, atomRank: 1)
!3235 = distinct !{!3235, !3236, !3237}
!3236 = !DILocation(line: 1174, column: 5, scope: !3011)
!3237 = !DILocation(line: 1218, column: 5, scope: !3011)
!3238 = !DILocation(line: 1219, column: 5, scope: !3011)
!3239 = !DILocation(line: 1220, column: 1, scope: !3011)
!3240 = !DILocation(line: 1220, column: 1, scope: !3011, atomGroup: 61, atomRank: 1)
!3241 = !DISubprogram(name: "EftStage_IsDrawOn", scope: !7, file: !7, line: 97, type: !612, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3242 = !DISubprogram(name: "EftStage_GetTintScale", scope: !7, file: !7, line: 96, type: !3243, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3243 = !DISubroutineType(types: !3244)
!3244 = !{!35}
!3245 = !DISubprogram(name: "BtlStage_GetLightVecB", scope: !7, file: !7, line: 103, type: !3246, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3246 = !DISubroutineType(types: !3247)
!3247 = !{null, !404}
!3248 = !DISubprogram(name: "Vec3_Sub", scope: !7, file: !7, line: 71, type: !541, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3249 = !DISubprogram(name: "Vec3_Scale", scope: !7, file: !7, line: 72, type: !547, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3250 = !DISubprogram(name: "EftSpr_DrawFlat", scope: !7, file: !7, line: 158, type: !3251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3251 = !DISubroutineType(types: !3252)
!3252 = !{null, !67, !67, !67, !67, !35, !35, !35, !35, !404, !11, !11, !67, !67, !71}
!3253 = distinct !DISubprogram(name: "EftBound_UpdateAngle", scope: !7, file: !7, line: 1229, type: !3254, scopeLine: 1229, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3271, keyInstructions: true)
!3254 = !DISubroutineType(types: !3255)
!3255 = !{null, !3256, !3256}
!3256 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3257, size: 64)
!3257 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBoundChar", file: !99, line: 246, baseType: !3258)
!3258 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBoundChar", file: !99, line: 234, size: 33664, elements: !3259)
!3259 = !{!3260, !3261, !3262, !3263, !3264, !3265, !3266, !3267, !3268, !3269, !3270}
!3260 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !3258, file: !99, line: 235, baseType: !67, size: 32)
!3261 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !3258, file: !99, line: 236, baseType: !35, size: 32, offset: 32)
!3262 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !3258, file: !99, line: 237, baseType: !35, size: 32, offset: 64)
!3263 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !3258, file: !99, line: 238, baseType: !35, size: 32, offset: 96)
!3264 = !DIDerivedType(tag: DW_TAG_member, name: "angle", scope: !3258, file: !99, line: 239, baseType: !35, size: 32, offset: 128)
!3265 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !3258, file: !99, line: 240, baseType: !35, size: 32, offset: 160)
!3266 = !DIDerivedType(tag: DW_TAG_member, name: "charRadius", scope: !3258, file: !99, line: 241, baseType: !35, size: 32, offset: 192)
!3267 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !3258, file: !99, line: 242, baseType: !35, size: 32, offset: 224)
!3268 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !3258, file: !99, line: 243, baseType: !88, size: 128, offset: 256)
!3269 = !DIDerivedType(tag: DW_TAG_member, name: "wall", scope: !3258, file: !99, line: 244, baseType: !138, size: 16640, offset: 384)
!3270 = !DIDerivedType(tag: DW_TAG_member, name: "unk850", scope: !3258, file: !99, line: 245, baseType: !138, size: 16640, offset: 17024)
!3271 = !{!3272, !3273, !3274}
!3272 = !DILocalVariable(name: "work", arg: 1, scope: !3253, file: !7, line: 1229, type: !3256)
!3273 = !DILocalVariable(name: "src", arg: 2, scope: !3253, file: !7, line: 1229, type: !3256)
!3274 = !DILocalVariable(name: "dir", scope: !3253, file: !7, line: 1230, type: !88)
!3275 = distinct !DIAssignID()
!3276 = !DILocation(line: 0, scope: !3253)
!3277 = !DILocation(line: 1230, column: 5, scope: !3253)
!3278 = !DILocation(line: 1232, column: 32, scope: !3253)
!3279 = !DILocation(line: 1232, column: 49, scope: !3253)
!3280 = !DILocation(line: 1232, column: 5, scope: !3253)
!3281 = !DILocation(line: 1233, column: 5, scope: !3253)
!3282 = !DILocation(line: 1234, column: 35, scope: !3253)
!3283 = !DILocation(line: 1234, column: 42, scope: !3253)
!3284 = !DILocation(line: 1234, column: 19, scope: !3253, atomGroup: 1, atomRank: 2)
!3285 = !DILocation(line: 1234, column: 11, scope: !3253)
!3286 = !DILocation(line: 1234, column: 17, scope: !3253, atomGroup: 1, atomRank: 1)
!3287 = !DILocation(line: 1235, column: 1, scope: !3253)
!3288 = !DILocation(line: 1235, column: 1, scope: !3253, atomGroup: 2, atomRank: 1)
!3289 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !7, file: !7, line: 119, type: !3290, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3290 = !DISubroutineType(types: !3291)
!3291 = !{null, !67, !67, !404}
!3292 = !DISubprogram(name: "Port_atan2f", scope: !7, file: !7, line: 63, type: !3293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3293 = !DISubroutineType(types: !3294)
!3294 = !{!36, !35, !35}
!3295 = distinct !DISubprogram(name: "EftBound_BuildWall", scope: !7, file: !7, line: 1259, type: !3254, scopeLine: 1259, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3296, keyInstructions: true)
!3296 = !{!3297, !3298, !3299, !3304, !3305, !3306, !3307, !3310, !3311, !3312, !3314, !3315, !3316, !3317, !3319, !3320, !3321, !3322, !3323, !3324, !3325, !3326, !3327, !3328, !3329, !3330, !3331, !3332}
!3297 = !DILocalVariable(name: "work", arg: 1, scope: !3295, file: !7, line: 1259, type: !3256)
!3298 = !DILocalVariable(name: "src", arg: 2, scope: !3295, file: !7, line: 1259, type: !3256)
!3299 = !DILocalVariable(name: "loc", scope: !3295, file: !7, line: 1263, type: !3300)
!3300 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !3295, file: !7, line: 1260, size: 256, elements: !3301)
!3301 = !{!3302, !3303}
!3302 = !DIDerivedType(tag: DW_TAG_member, name: "d", scope: !3300, file: !7, line: 1261, baseType: !88, size: 128)
!3303 = !DIDerivedType(tag: DW_TAG_member, name: "idx", scope: !3300, file: !7, line: 1262, baseType: !178, size: 128, align: 64, offset: 128)
!3304 = !DILocalVariable(name: "e1", scope: !3295, file: !7, line: 1264, type: !88)
!3305 = !DILocalVariable(name: "e2", scope: !3295, file: !7, line: 1265, type: !88)
!3306 = !DILocalVariable(name: "tri", scope: !3295, file: !7, line: 1266, type: !178)
!3307 = !DILocalVariable(name: "param", scope: !3295, file: !7, line: 1267, type: !3308)
!3308 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3309, size: 32)
!3309 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBoundParam", file: !99, line: 231, baseType: !196)
!3310 = !DILocalVariable(name: "color", scope: !3295, file: !7, line: 1268, type: !213)
!3311 = !DILocalVariable(name: "mesh", scope: !3295, file: !7, line: 1269, type: !137)
!3312 = !DILocalVariable(name: "vtx", scope: !3295, file: !7, line: 1270, type: !3313)
!3313 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !158, size: 32)
!3314 = !DILocalVariable(name: "alpha", scope: !3295, file: !7, line: 1271, type: !35)
!3315 = !DILocalVariable(name: "m", scope: !3295, file: !7, line: 1272, type: !137)
!3316 = !DILocalVariable(name: "m2", scope: !3295, file: !7, line: 1273, type: !137)
!3317 = !DILocalVariable(name: "q", scope: !3295, file: !7, line: 1274, type: !3318)
!3318 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !174, size: 32)
!3319 = !DILocalVariable(name: "one", scope: !3295, file: !7, line: 1275, type: !35)
!3320 = !DILocalVariable(name: "fade", scope: !3295, file: !7, line: 1276, type: !35)
!3321 = !DILocalVariable(name: "y0", scope: !3295, file: !7, line: 1277, type: !35)
!3322 = !DILocalVariable(name: "pulse", scope: !3295, file: !7, line: 1278, type: !35)
!3323 = !DILocalVariable(name: "a", scope: !3295, file: !7, line: 1279, type: !35)
!3324 = !DILocalVariable(name: "t", scope: !3295, file: !7, line: 1280, type: !35)
!3325 = !DILocalVariable(name: "u", scope: !3295, file: !7, line: 1281, type: !35)
!3326 = !DILocalVariable(name: "k", scope: !3295, file: !7, line: 1282, type: !35)
!3327 = !DILocalVariable(name: "len", scope: !3295, file: !7, line: 1283, type: !35)
!3328 = !DILocalVariable(name: "i", scope: !3295, file: !7, line: 1284, type: !67)
!3329 = !DILocalVariable(name: "j", scope: !3295, file: !7, line: 1285, type: !67)
!3330 = !DILocalVariable(name: "n", scope: !3295, file: !7, line: 1286, type: !67)
!3331 = !DILocalVariable(name: "col", scope: !3295, file: !7, line: 1287, type: !67)
!3332 = !DILocalVariable(name: "pi", scope: !3295, file: !7, line: 1288, type: !66)
!3333 = distinct !DIAssignID()
!3334 = !DILocation(line: 0, scope: !3295)
!3335 = distinct !DIAssignID()
!3336 = distinct !DIAssignID()
!3337 = distinct !DIAssignID()
!3338 = !DILocation(line: 1260, column: 5, scope: !3295)
!3339 = !DILocation(line: 1264, column: 5, scope: !3295)
!3340 = !DILocation(line: 1265, column: 5, scope: !3295)
!3341 = !DILocation(line: 1266, column: 5, scope: !3295)
!3342 = !DILocation(line: 1267, column: 44, scope: !3295)
!3343 = !DILocation(line: 1267, column: 55, scope: !3295)
!3344 = !DILocation(line: 1267, column: 55, scope: !3295, atomGroup: 1, atomRank: 2)
!3345 = !DILocation(line: 1268, column: 45, scope: !3295)
!3346 = !DILocation(line: 1268, column: 45, scope: !3295, atomGroup: 2, atomRank: 2)
!3347 = !DILocation(line: 1269, column: 49, scope: !3295, atomGroup: 3, atomRank: 3)
!3348 = !DILocation(line: 1269, column: 42, scope: !3295, atomGroup: 3, atomRank: 2)
!3349 = !DILocation(line: 1290, column: 38, scope: !3295)
!3350 = !DILocation(line: 1290, column: 22, scope: !3295)
!3351 = !DILocation(line: 1290, column: 53, scope: !3295)
!3352 = !DILocation(line: 1290, column: 45, scope: !3295, atomGroup: 6, atomRank: 2)
!3353 = !DILocation(line: 1290, column: 11, scope: !3295)
!3354 = !DILocation(line: 1290, column: 20, scope: !3295, atomGroup: 6, atomRank: 1)
!3355 = !DILocation(line: 1291, column: 28, scope: !3295)
!3356 = !DILocation(line: 1291, column: 32, scope: !3295)
!3357 = !DILocation(line: 1291, column: 32, scope: !3295, atomGroup: 7, atomRank: 2)
!3358 = !DILocation(line: 1291, column: 18, scope: !3295)
!3359 = !DILocation(line: 1291, column: 20, scope: !3295, atomGroup: 7, atomRank: 1)
!3360 = !DILocation(line: 1292, column: 38, scope: !3295)
!3361 = !DILocation(line: 1292, column: 22, scope: !3295)
!3362 = !DILocation(line: 1292, column: 53, scope: !3295)
!3363 = !DILocation(line: 1292, column: 45, scope: !3295, atomGroup: 8, atomRank: 2)
!3364 = !DILocation(line: 1292, column: 18, scope: !3295)
!3365 = !DILocation(line: 1292, column: 20, scope: !3295, atomGroup: 8, atomRank: 1)
!3366 = !DILocation(line: 1293, column: 18, scope: !3295)
!3367 = !DILocation(line: 1293, column: 20, scope: !3295, atomGroup: 9, atomRank: 1)
!3368 = !DILocation(line: 1294, column: 34, scope: !3295)
!3369 = !DILocation(line: 1294, column: 5, scope: !3295)
!3370 = !DILocation(line: 1295, column: 35, scope: !3295)
!3371 = !DILocation(line: 1295, column: 37, scope: !3295)
!3372 = !DILocation(line: 1295, column: 55, scope: !3295)
!3373 = !DILocation(line: 1295, column: 57, scope: !3295)
!3374 = !DILocation(line: 1295, column: 47, scope: !3295)
!3375 = !DILocation(line: 1295, column: 18, scope: !3295, atomGroup: 10, atomRank: 2)
!3376 = !DILocation(line: 1295, column: 11, scope: !3295)
!3377 = !DILocation(line: 1295, column: 16, scope: !3295, atomGroup: 10, atomRank: 1)
!3378 = !DILocation(line: 1296, column: 25, scope: !3295)
!3379 = !DILocation(line: 1296, column: 16, scope: !3295, atomGroup: 11, atomRank: 2)
!3380 = !DILocation(line: 1297, column: 20, scope: !3381, atomGroup: 12, atomRank: 2)
!3381 = distinct !DILexicalBlock(scope: !3295, file: !7, line: 1297, column: 9)
!3382 = !DILocation(line: 1297, column: 20, scope: !3381, atomGroup: 12, atomRank: 1)
!3383 = !DILocation(line: 1300, column: 20, scope: !3295)
!3384 = !DILocation(line: 1300, column: 26, scope: !3295)
!3385 = !DILocation(line: 1300, column: 40, scope: !3295, atomGroup: 14, atomRank: 2)
!3386 = !DILocation(line: 1301, column: 14, scope: !3387, atomGroup: 15, atomRank: 2)
!3387 = distinct !DILexicalBlock(scope: !3295, file: !7, line: 1301, column: 9)
!3388 = !DILocation(line: 1301, column: 14, scope: !3387, atomGroup: 15, atomRank: 1)
!3389 = !DILocation(line: 1304, column: 10, scope: !3390)
!3390 = distinct !DILexicalBlock(scope: !3295, file: !7, line: 1304, column: 9)
!3391 = !DILocation(line: 1304, column: 10, scope: !3390, atomGroup: 17, atomRank: 2)
!3392 = !DILocation(line: 1304, column: 9, scope: !3390, atomGroup: 17, atomRank: 1)
!3393 = !DILocation(line: 1305, column: 33, scope: !3394)
!3394 = distinct !DILexicalBlock(scope: !3390, file: !7, line: 1304, column: 36)
!3395 = !DILocation(line: 1305, column: 15, scope: !3394)
!3396 = !DILocation(line: 1305, column: 23, scope: !3394)
!3397 = !DILocation(line: 1305, column: 23, scope: !3394, atomGroup: 18, atomRank: 2)
!3398 = !DILocation(line: 1306, column: 27, scope: !3399, atomGroup: 19, atomRank: 2)
!3399 = distinct !DILexicalBlock(scope: !3394, file: !7, line: 1306, column: 13)
!3400 = !DILocation(line: 1306, column: 27, scope: !3399, atomGroup: 19, atomRank: 1)
!3401 = !DILocation(line: 0, scope: !3394)
!3402 = !DILocation(line: 1309, column: 33, scope: !3394)
!3403 = !DILocation(line: 1309, column: 15, scope: !3394)
!3404 = !DILocation(line: 1309, column: 23, scope: !3394)
!3405 = !DILocation(line: 1309, column: 23, scope: !3394, atomGroup: 21, atomRank: 2)
!3406 = !DILocation(line: 1310, column: 27, scope: !3407, atomGroup: 22, atomRank: 2)
!3407 = distinct !DILexicalBlock(scope: !3394, file: !7, line: 1310, column: 13)
!3408 = !DILocation(line: 1310, column: 27, scope: !3407, atomGroup: 22, atomRank: 1)
!3409 = !DILocation(line: 1313, column: 31, scope: !3394)
!3410 = !DILocation(line: 1313, column: 41, scope: !3394)
!3411 = !DILocation(line: 1313, column: 15, scope: !3394)
!3412 = !DILocation(line: 1313, column: 21, scope: !3394)
!3413 = !DILocation(line: 1313, column: 21, scope: !3394, atomGroup: 24, atomRank: 2)
!3414 = !DILocation(line: 1313, column: 21, scope: !3394, atomGroup: 24, atomRank: 1)
!3415 = !DILocation(line: 1314, column: 23, scope: !3394, atomGroup: 25, atomRank: 2)
!3416 = !DILocation(line: 1314, column: 21, scope: !3394, atomGroup: 25, atomRank: 1)
!3417 = !DILocation(line: 1315, column: 5, scope: !3394)
!3418 = !DILocation(line: 1316, column: 39, scope: !3419)
!3419 = distinct !DILexicalBlock(scope: !3295, file: !7, line: 1316, column: 9)
!3420 = !DILocation(line: 1316, column: 9, scope: !3419)
!3421 = !DILocation(line: 1316, column: 9, scope: !3419, atomGroup: 26, atomRank: 2)
!3422 = !DILocation(line: 1316, column: 46, scope: !3419, atomGroup: 26, atomRank: 1)
!3423 = !DILocation(line: 1316, column: 81, scope: !3419)
!3424 = !DILocation(line: 1316, column: 49, scope: !3419)
!3425 = !DILocation(line: 1316, column: 49, scope: !3419, atomGroup: 27, atomRank: 2)
!3426 = !DILocation(line: 1316, column: 46, scope: !3419, atomGroup: 27, atomRank: 1)
!3427 = !DILocation(line: 1320, column: 22, scope: !3428, atomGroup: 30, atomRank: 1)
!3428 = distinct !DILexicalBlock(scope: !3429, file: !7, line: 1319, column: 27)
!3429 = distinct !DILexicalBlock(scope: !3295, file: !7, line: 1319, column: 9)
!3430 = !DILocation(line: 1321, column: 9, scope: !3428, atomGroup: 31, atomRank: 1)
!3431 = !DILocation(line: 1323, column: 18, scope: !3295, atomGroup: 32, atomRank: 1)
!3432 = !DILocation(line: 1324, column: 24, scope: !3295)
!3433 = !DILocation(line: 1324, column: 24, scope: !3295, atomGroup: 33, atomRank: 2)
!3434 = !DILocation(line: 1324, column: 11, scope: !3295)
!3435 = !DILocation(line: 1324, column: 15, scope: !3295, atomGroup: 33, atomRank: 1)
!3436 = !DILocation(line: 1325, column: 11, scope: !3295)
!3437 = !DILocation(line: 1325, column: 16, scope: !3295, atomGroup: 34, atomRank: 1)
!3438 = !DILocation(line: 1326, column: 11, scope: !3295)
!3439 = !DILocation(line: 1326, column: 16, scope: !3295, atomGroup: 35, atomRank: 1)
!3440 = !DILocation(line: 1327, column: 20, scope: !3295)
!3441 = !DILocation(line: 1327, column: 31, scope: !3295)
!3442 = !DILocation(line: 1327, column: 38, scope: !3295)
!3443 = !DILocation(line: 1327, column: 22, scope: !3295, atomGroup: 36, atomRank: 2)
!3444 = !DILocation(line: 1328, column: 40, scope: !3295)
!3445 = !DILocation(line: 1328, column: 24, scope: !3295)
!3446 = !DILocation(line: 1328, column: 13, scope: !3295, atomGroup: 37, atomRank: 2)
!3447 = !DILocation(line: 1329, column: 32, scope: !3448)
!3448 = distinct !DILexicalBlock(scope: !3295, file: !7, line: 1329, column: 5)
!3449 = !DILocation(line: 1329, column: 21, scope: !3448)
!3450 = !DILocation(line: 1329, column: 19, scope: !3448, atomGroup: 309, atomRank: 1)
!3451 = !DILocation(line: 1364, column: 35, scope: !3295)
!3452 = !DILocation(line: 1329, column: 5, scope: !3295, atomGroup: 310, atomRank: 1)
!3453 = !DILocation(line: 1330, column: 36, scope: !3454)
!3454 = distinct !DILexicalBlock(scope: !3455, file: !7, line: 1330, column: 9)
!3455 = distinct !DILexicalBlock(scope: !3448, file: !7, line: 1329, column: 43)
!3456 = !DILocation(line: 1330, column: 25, scope: !3454)
!3457 = !DILocation(line: 1330, column: 23, scope: !3454, atomGroup: 307, atomRank: 1)
!3458 = !DILocation(line: 1330, column: 9, scope: !3455, atomGroup: 308, atomRank: 1)
!3459 = !DILocation(line: 1331, column: 32, scope: !3460)
!3460 = distinct !DILexicalBlock(scope: !3454, file: !7, line: 1330, column: 47)
!3461 = !DILocation(line: 1331, column: 20, scope: !3460, atomGroup: 44, atomRank: 2)
!3462 = !DILocation(line: 1332, column: 23, scope: !3460)
!3463 = !DILocation(line: 1332, column: 37, scope: !3460)
!3464 = !DILocation(line: 1332, column: 41, scope: !3460)
!3465 = !DILocation(line: 1332, column: 29, scope: !3460)
!3466 = !DILocation(line: 1332, column: 72, scope: !3460)
!3467 = !DILocation(line: 1332, column: 93, scope: !3460)
!3468 = !DILocation(line: 1332, column: 79, scope: !3460)
!3469 = !DILocation(line: 1332, column: 69, scope: !3460)
!3470 = !DILocation(line: 1332, column: 57, scope: !3460, atomGroup: 45, atomRank: 2)
!3471 = !DILocation(line: 1333, column: 29, scope: !3460)
!3472 = !DILocation(line: 1333, column: 50, scope: !3460)
!3473 = !DILocation(line: 1333, column: 42, scope: !3460, atomGroup: 46, atomRank: 2)
!3474 = !DILocation(line: 1333, column: 27, scope: !3460, atomGroup: 46, atomRank: 1)
!3475 = !DILocation(line: 1334, column: 29, scope: !3460)
!3476 = !DILocation(line: 1334, column: 50, scope: !3460)
!3477 = !DILocation(line: 1334, column: 42, scope: !3460, atomGroup: 47, atomRank: 2)
!3478 = !DILocation(line: 1334, column: 13, scope: !3460)
!3479 = !DILocation(line: 1334, column: 27, scope: !3460, atomGroup: 47, atomRank: 1)
!3480 = !DILocation(line: 1335, column: 50, scope: !3460)
!3481 = !DILocation(line: 1335, column: 55, scope: !3460)
!3482 = !DILocation(line: 1335, column: 41, scope: !3460)
!3483 = !DILocation(line: 1335, column: 81, scope: !3460)
!3484 = !DILocation(line: 1335, column: 72, scope: !3460)
!3485 = !DILocation(line: 1335, column: 32, scope: !3460, atomGroup: 48, atomRank: 2)
!3486 = !DILocation(line: 1335, column: 13, scope: !3460)
!3487 = !DILocation(line: 1335, column: 27, scope: !3460, atomGroup: 48, atomRank: 1)
!3488 = !DILocation(line: 1336, column: 13, scope: !3460)
!3489 = !DILocation(line: 1336, column: 27, scope: !3460, atomGroup: 49, atomRank: 1)
!3490 = !DILocation(line: 1337, column: 23, scope: !3460)
!3491 = !DILocation(line: 1337, column: 44, scope: !3460)
!3492 = !DILocation(line: 1337, column: 35, scope: !3460)
!3493 = !DILocation(line: 1337, column: 31, scope: !3460, atomGroup: 50, atomRank: 2)
!3494 = !DILocation(line: 1338, column: 23, scope: !3460)
!3495 = !DILocation(line: 1338, column: 56, scope: !3460)
!3496 = !DILocation(line: 1338, column: 47, scope: !3460)
!3497 = !DILocation(line: 1338, column: 31, scope: !3460, atomGroup: 51, atomRank: 2)
!3498 = !DILocation(line: 1339, column: 18, scope: !3460)
!3499 = !DILocation(line: 1339, column: 26, scope: !3460, atomGroup: 52, atomRank: 1)
!3500 = !DILocation(line: 1340, column: 13, scope: !3460)
!3501 = !DILocation(line: 1340, column: 26, scope: !3460, atomGroup: 53, atomRank: 1)
!3502 = !DILocation(line: 1341, column: 13, scope: !3460)
!3503 = !DILocation(line: 1341, column: 26, scope: !3460, atomGroup: 54, atomRank: 1)
!3504 = !DILocation(line: 1342, column: 13, scope: !3460)
!3505 = !DILocation(line: 1342, column: 26, scope: !3460, atomGroup: 55, atomRank: 1)
!3506 = !DILocation(line: 1343, column: 23, scope: !3460)
!3507 = !DILocation(line: 1343, column: 52, scope: !3460)
!3508 = !DILocation(line: 1343, column: 37, scope: !3460, atomGroup: 56, atomRank: 2)
!3509 = !DILocation(line: 1343, column: 21, scope: !3460, atomGroup: 56, atomRank: 1)
!3510 = distinct !DIAssignID()
!3511 = !DILocation(line: 1344, column: 52, scope: !3460)
!3512 = !DILocation(line: 1344, column: 37, scope: !3460, atomGroup: 57, atomRank: 2)
!3513 = !DILocation(line: 1344, column: 21, scope: !3460, atomGroup: 57, atomRank: 1)
!3514 = distinct !DIAssignID()
!3515 = !DILocation(line: 1345, column: 52, scope: !3460)
!3516 = !DILocation(line: 1345, column: 37, scope: !3460, atomGroup: 58, atomRank: 2)
!3517 = !DILocation(line: 1345, column: 21, scope: !3460, atomGroup: 58, atomRank: 1)
!3518 = distinct !DIAssignID()
!3519 = !DILocation(line: 1346, column: 38, scope: !3460)
!3520 = !DILocation(line: 1346, column: 58, scope: !3460)
!3521 = !DILocation(line: 1346, column: 48, scope: !3460)
!3522 = !DILocation(line: 1346, column: 78, scope: !3460)
!3523 = !DILocation(line: 1346, column: 68, scope: !3460)
!3524 = !DILocation(line: 1346, column: 19, scope: !3460, atomGroup: 59, atomRank: 2)
!3525 = !DILocation(line: 1347, column: 25, scope: !3460)
!3526 = !DILocation(line: 1347, column: 34, scope: !3460)
!3527 = !DILocation(line: 1347, column: 41, scope: !3460, atomGroup: 60, atomRank: 2)
!3528 = !DILocation(line: 1348, column: 19, scope: !3529, atomGroup: 61, atomRank: 2)
!3529 = distinct !DILexicalBlock(scope: !3460, file: !7, line: 1348, column: 17)
!3530 = !DILocation(line: 1348, column: 19, scope: !3529, atomGroup: 61, atomRank: 1)
!3531 = !DILocation(line: 1350, column: 26, scope: !3532, atomGroup: 63, atomRank: 2)
!3532 = distinct !DILexicalBlock(scope: !3529, file: !7, line: 1350, column: 24)
!3533 = !DILocation(line: 1350, column: 26, scope: !3532, atomGroup: 63, atomRank: 1)
!3534 = !DILocation(line: 1352, column: 13, scope: !3535)
!3535 = distinct !DILexicalBlock(scope: !3532, file: !7, line: 1350, column: 43)
!3536 = !DILocation(line: 0, scope: !3460)
!3537 = !DILocation(line: 1353, column: 29, scope: !3460, atomGroup: 65, atomRank: 2)
!3538 = !DILocation(line: 1353, column: 18, scope: !3460)
!3539 = !DILocation(line: 1353, column: 27, scope: !3460, atomGroup: 65, atomRank: 1)
!3540 = !DILocation(line: 1354, column: 29, scope: !3460, atomGroup: 66, atomRank: 2)
!3541 = !DILocation(line: 1354, column: 13, scope: !3460)
!3542 = !DILocation(line: 1354, column: 27, scope: !3460, atomGroup: 66, atomRank: 1)
!3543 = !DILocation(line: 1355, column: 29, scope: !3460, atomGroup: 67, atomRank: 2)
!3544 = !DILocation(line: 1355, column: 13, scope: !3460)
!3545 = !DILocation(line: 1355, column: 27, scope: !3460, atomGroup: 67, atomRank: 1)
!3546 = !DILocation(line: 1356, column: 28, scope: !3460)
!3547 = !DILocation(line: 1356, column: 34, scope: !3460)
!3548 = !DILocation(line: 1356, column: 41, scope: !3460, atomGroup: 68, atomRank: 2)
!3549 = !DILocation(line: 1357, column: 35, scope: !3460)
!3550 = !DILocation(line: 1357, column: 27, scope: !3460, atomGroup: 69, atomRank: 2)
!3551 = !DILocation(line: 1358, column: 13, scope: !3460)
!3552 = !DILocation(line: 1359, column: 23, scope: !3553, atomGroup: 71, atomRank: 2)
!3553 = distinct !DILexicalBlock(scope: !3460, file: !7, line: 1359, column: 17)
!3554 = !DILocation(line: 1359, column: 23, scope: !3553, atomGroup: 71, atomRank: 1)
!3555 = !DILocation(line: 1330, column: 43, scope: !3454, atomGroup: 73, atomRank: 2)
!3556 = !DILocation(line: 1330, column: 23, scope: !3454, atomGroup: 42, atomRank: 1)
!3557 = !DILocation(line: 1330, column: 9, scope: !3455, atomGroup: 43, atomRank: 1)
!3558 = distinct !{!3558, !3559, !3560}
!3559 = !DILocation(line: 1330, column: 9, scope: !3455)
!3560 = !DILocation(line: 1362, column: 9, scope: !3455)
!3561 = !DILocation(line: 1329, column: 39, scope: !3448, atomGroup: 75, atomRank: 2)
!3562 = !DILocation(line: 1329, column: 19, scope: !3448, atomGroup: 39, atomRank: 1)
!3563 = !DILocation(line: 1329, column: 5, scope: !3295, atomGroup: 40, atomRank: 1)
!3564 = distinct !{!3564, !3565, !3566}
!3565 = !DILocation(line: 1329, column: 5, scope: !3295)
!3566 = !DILocation(line: 1363, column: 5, scope: !3295)
!3567 = !DILocation(line: 1364, column: 24, scope: !3295)
!3568 = !DILocation(line: 1364, column: 40, scope: !3295)
!3569 = !DILocation(line: 1364, column: 64, scope: !3295)
!3570 = !DILocation(line: 1364, column: 45, scope: !3295, atomGroup: 77, atomRank: 3)
!3571 = !DILocation(line: 1364, column: 23, scope: !3295, atomGroup: 77, atomRank: 2)
!3572 = !DILocation(line: 1364, column: 11, scope: !3295)
!3573 = !DILocation(line: 1364, column: 21, scope: !3295, atomGroup: 77, atomRank: 1)
!3574 = !DILocation(line: 1365, column: 15, scope: !3295)
!3575 = !DILocation(line: 1365, column: 11, scope: !3295, atomGroup: 78, atomRank: 3)
!3576 = !DILocation(line: 1365, column: 10, scope: !3295, atomGroup: 78, atomRank: 2)
!3577 = !DILocation(line: 1366, column: 5, scope: !3295)
!3578 = !DILocation(line: 1366, column: 12, scope: !3295, atomGroup: 79, atomRank: 1)
!3579 = !DILocation(line: 1367, column: 11, scope: !3295, atomGroup: 80, atomRank: 1)
!3580 = !DILocation(line: 1368, column: 5, scope: !3295)
!3581 = !DILocation(line: 1368, column: 11, scope: !3295, atomGroup: 81, atomRank: 1)
!3582 = !DILocation(line: 1369, column: 29, scope: !3295, atomGroup: 82, atomRank: 2)
!3583 = !DILocation(line: 1369, column: 5, scope: !3295)
!3584 = !DILocation(line: 1369, column: 11, scope: !3295, atomGroup: 82, atomRank: 1)
!3585 = !DILocation(line: 1371, column: 19, scope: !3586, atomGroup: 313, atomRank: 1)
!3586 = distinct !DILexicalBlock(scope: !3295, file: !7, line: 1371, column: 5)
!3587 = !DILocation(line: 1371, column: 5, scope: !3295, atomGroup: 314, atomRank: 1)
!3588 = !DILocation(line: 1372, column: 78, scope: !3589)
!3589 = distinct !DILexicalBlock(scope: !3586, file: !7, line: 1371, column: 43)
!3590 = !DILocation(line: 1372, column: 74, scope: !3589, atomGroup: 87, atomRank: 2)
!3591 = !DILocation(line: 1373, column: 18, scope: !3589)
!3592 = !DILocation(line: 1374, column: 22, scope: !3589, atomGroup: 89, atomRank: 1)
!3593 = !DILocation(line: 1375, column: 20, scope: !3589)
!3594 = !DILocation(line: 1375, column: 25, scope: !3589, atomGroup: 90, atomRank: 2)
!3595 = !DILocation(line: 0, scope: !3596)
!3596 = distinct !DILexicalBlock(scope: !3597, file: !7, line: 1378, column: 17)
!3597 = distinct !DILexicalBlock(scope: !3598, file: !7, line: 1377, column: 39)
!3598 = distinct !DILexicalBlock(scope: !3589, file: !7, line: 1377, column: 9)
!3599 = !DILocation(line: 1378, column: 21, scope: !3596, atomGroup: 95, atomRank: 1)
!3600 = !DILocation(line: 1381, column: 21, scope: !3601, atomGroup: 97, atomRank: 2)
!3601 = distinct !DILexicalBlock(scope: !3596, file: !7, line: 1380, column: 20)
!3602 = !DILocation(line: 1381, column: 21, scope: !3601)
!3603 = !DILocation(line: 1381, column: 21, scope: !3601, atomGroup: 318, atomRank: 2)
!3604 = !DILocation(line: 1381, column: 21, scope: !3601, atomGroup: 325, atomRank: 2)
!3605 = !DILocation(line: 1381, column: 21, scope: !3601, atomGroup: 332, atomRank: 2)
!3606 = !DILocation(line: 1379, column: 21, scope: !3607, atomGroup: 96, atomRank: 2)
!3607 = distinct !DILexicalBlock(scope: !3596, file: !7, line: 1378, column: 27)
!3608 = !DILocation(line: 1379, column: 21, scope: !3607)
!3609 = !DILocation(line: 1379, column: 21, scope: !3607, atomGroup: 319, atomRank: 2)
!3610 = !DILocation(line: 1379, column: 21, scope: !3607, atomGroup: 326, atomRank: 2)
!3611 = !DILocation(line: 1379, column: 21, scope: !3607, atomGroup: 333, atomRank: 2)
!3612 = !DILocation(line: 1380, column: 13, scope: !3607)
!3613 = !DILocation(line: 1371, column: 39, scope: !3586, atomGroup: 101, atomRank: 2)
!3614 = !DILocation(line: 1371, column: 27, scope: !3586)
!3615 = !DILocation(line: 1371, column: 21, scope: !3586)
!3616 = !DILocation(line: 1371, column: 19, scope: !3586, atomGroup: 85, atomRank: 1)
!3617 = !DILocation(line: 1371, column: 5, scope: !3295, atomGroup: 86, atomRank: 1)
!3618 = distinct !{!3618, !3619, !3620}
!3619 = !DILocation(line: 1371, column: 5, scope: !3295)
!3620 = !DILocation(line: 1384, column: 5, scope: !3295)
!3621 = !DILocation(line: 1386, column: 19, scope: !3622, atomGroup: 315, atomRank: 1)
!3622 = distinct !DILexicalBlock(scope: !3295, file: !7, line: 1386, column: 5)
!3623 = !DILocation(line: 1385, column: 17, scope: !3295)
!3624 = !DILocation(line: 1386, column: 5, scope: !3295, atomGroup: 316, atomRank: 1)
!3625 = !DILocation(line: 1387, column: 77, scope: !3626)
!3626 = distinct !DILexicalBlock(scope: !3622, file: !7, line: 1386, column: 43)
!3627 = !DILocation(line: 1387, column: 73, scope: !3626, atomGroup: 107, atomRank: 2)
!3628 = !DILocation(line: 1388, column: 26, scope: !3626)
!3629 = !DILocation(line: 1388, column: 22, scope: !3626)
!3630 = !DILocation(line: 1388, column: 9, scope: !3626)
!3631 = !DILocation(line: 1389, column: 52, scope: !3626)
!3632 = !DILocation(line: 1389, column: 48, scope: !3626)
!3633 = !DILocation(line: 1389, column: 23, scope: !3626)
!3634 = !DILocation(line: 1389, column: 96, scope: !3626)
!3635 = !DILocation(line: 1389, column: 92, scope: !3626)
!3636 = !DILocation(line: 1389, column: 67, scope: !3626)
!3637 = !DILocation(line: 1389, column: 9, scope: !3626)
!3638 = !DILocation(line: 1390, column: 52, scope: !3626)
!3639 = !DILocation(line: 1390, column: 48, scope: !3626)
!3640 = !DILocation(line: 1390, column: 23, scope: !3626)
!3641 = !DILocation(line: 1390, column: 96, scope: !3626)
!3642 = !DILocation(line: 1390, column: 92, scope: !3626)
!3643 = !DILocation(line: 1390, column: 67, scope: !3626)
!3644 = !DILocation(line: 1390, column: 9, scope: !3626)
!3645 = !DILocation(line: 1391, column: 32, scope: !3626)
!3646 = !DILocation(line: 1391, column: 20, scope: !3626)
!3647 = !DILocation(line: 1391, column: 9, scope: !3626)
!3648 = !DILocation(line: 1392, column: 9, scope: !3626)
!3649 = !DILocation(line: 1386, column: 39, scope: !3622, atomGroup: 108, atomRank: 2)
!3650 = !DILocation(line: 1386, column: 27, scope: !3622)
!3651 = !DILocation(line: 1386, column: 21, scope: !3622)
!3652 = !DILocation(line: 1386, column: 19, scope: !3622, atomGroup: 105, atomRank: 1)
!3653 = !DILocation(line: 1386, column: 5, scope: !3295, atomGroup: 106, atomRank: 1)
!3654 = distinct !{!3654, !3655, !3656}
!3655 = !DILocation(line: 1386, column: 5, scope: !3295)
!3656 = !DILocation(line: 1393, column: 5, scope: !3295)
!3657 = !DILocation(line: 1394, column: 1, scope: !3295)
!3658 = !DILocation(line: 1394, column: 1, scope: !3295, atomGroup: 110, atomRank: 1)
!3659 = !DISubprogram(name: "Port_sinf", scope: !7, file: !7, line: 60, type: !3660, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3660 = !DISubroutineType(types: !3661)
!3661 = !{!36, !35}
!3662 = !DISubprogram(name: "Port_cosf", scope: !7, file: !7, line: 61, type: !3660, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3663 = !DISubprogram(name: "Port_sqrtf", scope: !7, file: !7, line: 62, type: !3660, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3664 = !DISubprogram(name: "EftMath_WrapAngle", scope: !7, file: !7, line: 104, type: !3665, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3665 = !DISubroutineType(types: !3666)
!3666 = !{!35, !35}
!3667 = !DISubprogram(name: "BtlCharApi_IsInTechnique", scope: !7, file: !7, line: 124, type: !3668, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3668 = !DISubroutineType(types: !3669)
!3669 = !{!67, !67}
!3670 = !DISubprogram(name: "BtlCharApi_IsRushConnected", scope: !7, file: !7, line: 125, type: !3668, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3671 = !DISubprogram(name: "Port_fabsf", scope: !7, file: !7, line: 58, type: !3660, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3672 = !DISubprogram(name: "memcpy", scope: !7, file: !7, line: 57, type: !3673, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3673 = !DISubroutineType(types: !3674)
!3674 = !{!71, !71, !3675, !11}
!3675 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3676, size: 64)
!3676 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!3677 = distinct !DISubprogram(name: "EftBound_DrawTri", scope: !7, file: !7, line: 1398, type: !3678, scopeLine: 1399, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3680, keyInstructions: true)
!3678 = !DISubroutineType(types: !3679)
!3679 = !{null, !189, !162, !162, !162, !162, !162, !162, !162, !162, !162, !67, !18}
!3680 = !{!3681, !3682, !3683, !3684, !3685, !3686, !3687, !3688, !3689, !3690, !3691, !3692, !3693, !3703, !3704}
!3681 = !DILocalVariable(name: "m", arg: 1, scope: !3677, file: !7, line: 1398, type: !189)
!3682 = !DILocalVariable(name: "p0", arg: 2, scope: !3677, file: !7, line: 1398, type: !162)
!3683 = !DILocalVariable(name: "p1", arg: 3, scope: !3677, file: !7, line: 1398, type: !162)
!3684 = !DILocalVariable(name: "p2", arg: 4, scope: !3677, file: !7, line: 1398, type: !162)
!3685 = !DILocalVariable(name: "st0", arg: 5, scope: !3677, file: !7, line: 1398, type: !162)
!3686 = !DILocalVariable(name: "st1", arg: 6, scope: !3677, file: !7, line: 1398, type: !162)
!3687 = !DILocalVariable(name: "st2", arg: 7, scope: !3677, file: !7, line: 1399, type: !162)
!3688 = !DILocalVariable(name: "c0", arg: 8, scope: !3677, file: !7, line: 1399, type: !162)
!3689 = !DILocalVariable(name: "c1", arg: 9, scope: !3677, file: !7, line: 1399, type: !162)
!3690 = !DILocalVariable(name: "c2", arg: 10, scope: !3677, file: !7, line: 1399, type: !162)
!3691 = !DILocalVariable(name: "otZ", arg: 11, scope: !3677, file: !7, line: 1399, type: !67)
!3692 = !DILocalVariable(name: "tex0", arg: 12, scope: !3677, file: !7, line: 1399, type: !18)
!3693 = !DILocalVariable(name: "v", scope: !3677, file: !7, line: 1400, type: !3694)
!3694 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3695, size: 3456, elements: !3701)
!3695 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftClipVtx", file: !7, line: 153, baseType: !3696)
!3696 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftClipVtx", file: !7, line: 149, size: 384, elements: !3697)
!3697 = !{!3698, !3699, !3700}
!3698 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !3696, file: !7, line: 150, baseType: !166, size: 128)
!3699 = !DIDerivedType(tag: DW_TAG_member, name: "st", scope: !3696, file: !7, line: 151, baseType: !166, size: 128, offset: 128)
!3700 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !3696, file: !7, line: 152, baseType: !166, size: 128, offset: 256)
!3701 = !{!3702}
!3702 = !DISubrange(count: 9)
!3703 = !DILocalVariable(name: "fs", scope: !3677, file: !7, line: 1401, type: !35)
!3704 = !DILocalVariable(name: "ft", scope: !3677, file: !7, line: 1402, type: !35)
!3705 = distinct !DIAssignID()
!3706 = !DILocation(line: 0, scope: !3677)
!3707 = !DILocation(line: 1400, column: 5, scope: !3677)
!3708 = !DILocation(line: 1404, column: 5, scope: !3677)
!3709 = !DILocation(line: 1405, column: 5, scope: !3677)
!3710 = !DILocation(line: 1406, column: 18, scope: !3677)
!3711 = !DILocation(line: 1406, column: 5, scope: !3677)
!3712 = !DILocation(line: 1407, column: 18, scope: !3677)
!3713 = !DILocation(line: 1407, column: 5, scope: !3677)
!3714 = !DILocation(line: 1408, column: 15, scope: !3677, atomGroup: 1, atomRank: 4)
!3715 = !DILocation(line: 1408, column: 10, scope: !3677, atomGroup: 1, atomRank: 3)
!3716 = !DILocation(line: 1408, column: 10, scope: !3677, atomGroup: 1, atomRank: 2)
!3717 = !DILocation(line: 1409, column: 15, scope: !3677)
!3718 = !DILocation(line: 1409, column: 15, scope: !3677, atomGroup: 2, atomRank: 4)
!3719 = !DILocation(line: 1409, column: 10, scope: !3677, atomGroup: 2, atomRank: 3)
!3720 = !DILocation(line: 1409, column: 10, scope: !3677, atomGroup: 2, atomRank: 2)
!3721 = !DILocation(line: 1410, column: 10, scope: !3677)
!3722 = !DILocation(line: 1410, column: 16, scope: !3677)
!3723 = !DILocation(line: 1410, column: 16, scope: !3677, atomGroup: 3, atomRank: 2)
!3724 = !DILocation(line: 1410, column: 16, scope: !3677, atomGroup: 3, atomRank: 1)
!3725 = distinct !DIAssignID()
!3726 = !DILocation(line: 1411, column: 10, scope: !3677)
!3727 = !DILocation(line: 1411, column: 16, scope: !3677)
!3728 = !DILocation(line: 1411, column: 16, scope: !3677, atomGroup: 4, atomRank: 2)
!3729 = !DILocation(line: 1411, column: 16, scope: !3677, atomGroup: 4, atomRank: 1)
!3730 = distinct !DIAssignID()
!3731 = !DILocation(line: 1412, column: 10, scope: !3677)
!3732 = !DILocation(line: 1412, column: 16, scope: !3677)
!3733 = !DILocation(line: 1412, column: 16, scope: !3677, atomGroup: 5, atomRank: 2)
!3734 = !DILocation(line: 1412, column: 16, scope: !3677, atomGroup: 5, atomRank: 1)
!3735 = distinct !DIAssignID()
!3736 = !DILocation(line: 1413, column: 5, scope: !3677)
!3737 = !DILocation(line: 1413, column: 16, scope: !3677)
!3738 = !DILocation(line: 1413, column: 16, scope: !3677, atomGroup: 6, atomRank: 2)
!3739 = !DILocation(line: 1413, column: 16, scope: !3677, atomGroup: 6, atomRank: 1)
!3740 = distinct !DIAssignID()
!3741 = !DILocation(line: 1414, column: 5, scope: !3677)
!3742 = !DILocation(line: 1414, column: 16, scope: !3677)
!3743 = !DILocation(line: 1414, column: 16, scope: !3677, atomGroup: 7, atomRank: 2)
!3744 = !DILocation(line: 1414, column: 16, scope: !3677, atomGroup: 7, atomRank: 1)
!3745 = distinct !DIAssignID()
!3746 = !DILocation(line: 1415, column: 5, scope: !3677)
!3747 = !DILocation(line: 1415, column: 16, scope: !3677)
!3748 = !DILocation(line: 1415, column: 16, scope: !3677, atomGroup: 8, atomRank: 2)
!3749 = !DILocation(line: 1415, column: 16, scope: !3677, atomGroup: 8, atomRank: 1)
!3750 = distinct !DIAssignID()
!3751 = !DILocation(line: 1416, column: 5, scope: !3677)
!3752 = !DILocation(line: 1417, column: 1, scope: !3677)
!3753 = !DILocation(line: 1417, column: 1, scope: !3677, atomGroup: 9, atomRank: 1)
!3754 = !DISubprogram(name: "ClipVtx_Set", scope: !7, file: !7, line: 155, type: !3755, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3755 = !DISubroutineType(types: !3756)
!3756 = !{null, !3757, !3758, !3758, !3758}
!3757 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3695, size: 64)
!3758 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !162, size: 64)
!3759 = !DISubprogram(name: "EftGfx_DrawPolyScaledZ", scope: !7, file: !7, line: 156, type: !3760, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3760 = !DISubroutineType(types: !3761)
!3761 = !{null, !3757, !67, !67, !67, !67, !67, !18, !35}
!3762 = distinct !DISubprogram(name: "EftBound_DrawMeshCulled", scope: !7, file: !7, line: 1426, type: !3763, scopeLine: 1426, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3766, keyInstructions: true)
!3763 = !DISubroutineType(types: !3764)
!3764 = !{null, !3765}
!3765 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !138, size: 64)
!3766 = !{!3767, !3768, !3769, !3770, !3771, !3772, !3774, !3775, !3776, !3777, !3779, !3781, !3782, !3783, !3784, !3785, !3786}
!3767 = !DILocalVariable(name: "mesh", arg: 1, scope: !3762, file: !7, line: 1426, type: !3765)
!3768 = !DILocalVariable(name: "cam", scope: !3762, file: !7, line: 1427, type: !88)
!3769 = !DILocalVariable(name: "d", scope: !3762, file: !7, line: 1428, type: !88)
!3770 = !DILocalVariable(name: "idx", scope: !3762, file: !7, line: 1429, type: !178)
!3771 = !DILocalVariable(name: "param", scope: !3762, file: !7, line: 1430, type: !3308)
!3772 = !DILocalVariable(name: "tex", scope: !3762, file: !7, line: 1431, type: !3773)
!3773 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !275, size: 32)
!3774 = !DILocalVariable(name: "vtx", scope: !3762, file: !7, line: 1432, type: !3313)
!3775 = !DILocalVariable(name: "m", scope: !3762, file: !7, line: 1433, type: !137)
!3776 = !DILocalVariable(name: "i", scope: !3762, file: !7, line: 1434, type: !67)
!3777 = !DILocalVariable(name: "__r2l38", scope: !3778, file: !7, line: 1440, type: !18)
!3778 = distinct !DILexicalBlock(scope: !3762, file: !7, line: 1440, column: 6)
!3779 = !DILocalVariable(name: "__r2l39", scope: !3778, file: !7, line: 1440, type: !3780)
!3780 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !174, size: 64)
!3781 = !DILocalVariable(name: "__r2l40", scope: !3778, file: !7, line: 1440, type: !143)
!3782 = !DILocalVariable(name: "__r2l41", scope: !3778, file: !7, line: 1440, type: !186)
!3783 = !DILocalVariable(name: "__r2l42", scope: !3778, file: !7, line: 1440, type: !186)
!3784 = !DILocalVariable(name: "__r2l43", scope: !3778, file: !7, line: 1440, type: !186)
!3785 = !DILocalVariable(name: "__r2l44", scope: !3778, file: !7, line: 1440, type: !67)
!3786 = !DILocalVariable(name: "__r2l45", scope: !3778, file: !7, line: 1440, type: !3765)
!3787 = distinct !DIAssignID()
!3788 = !DILocation(line: 0, scope: !3762)
!3789 = distinct !DIAssignID()
!3790 = !DILocation(line: 1427, column: 5, scope: !3762)
!3791 = !DILocation(line: 1428, column: 5, scope: !3762)
!3792 = !DILocation(line: 1430, column: 44, scope: !3762)
!3793 = !DILocation(line: 1430, column: 55, scope: !3762)
!3794 = !DILocation(line: 1430, column: 55, scope: !3762, atomGroup: 1, atomRank: 2)
!3795 = !DILocation(line: 1431, column: 51, scope: !3762)
!3796 = !DILocation(line: 1432, column: 46, scope: !3762)
!3797 = !DILocation(line: 1432, column: 40, scope: !3762, atomGroup: 3, atomRank: 2)
!3798 = !DILocation(line: 1436, column: 22, scope: !3762)
!3799 = !DILocation(line: 1436, column: 35, scope: !3762)
!3800 = !DILocation(line: 1436, column: 21, scope: !3762)
!3801 = !DILocation(line: 1436, column: 5, scope: !3762)
!3802 = !DILocation(line: 1440, column: 36, scope: !3778, atomGroup: 4, atomRank: 2)
!3803 = !DILocation(line: 0, scope: !3778)
!3804 = !DILocation(line: 1440, column: 72, scope: !3778)
!3805 = !DILocation(line: 1440, column: 108, scope: !3778)
!3806 = !DILocation(line: 1440, column: 108, scope: !3778, atomGroup: 6, atomRank: 2)
!3807 = !DILocation(line: 1440, column: 241, scope: !3778)
!3808 = !DILocation(line: 1440, column: 254, scope: !3778, atomGroup: 8, atomRank: 2)
!3809 = !DILocation(line: 1440, column: 328, scope: !3778, atomGroup: 9, atomRank: 2)
!3810 = !DILocation(line: 1440, column: 360, scope: !3778, atomGroup: 10, atomRank: 2)
!3811 = !DILocation(line: 1440, column: 451, scope: !3778)
!3812 = !DILocation(line: 1440, column: 460, scope: !3778)
!3813 = !DILocation(line: 1440, column: 478, scope: !3778)
!3814 = !DILocation(line: 1440, column: 416, scope: !3778)
!3815 = !DILocation(line: 1442, column: 5, scope: !3762)
!3816 = !DILocation(line: 1443, column: 21, scope: !3762)
!3817 = !DILocation(line: 1443, column: 34, scope: !3762)
!3818 = !DILocation(line: 1443, column: 20, scope: !3762)
!3819 = !DILocation(line: 1443, column: 5, scope: !3762)
!3820 = !DILocation(line: 1444, column: 27, scope: !3821)
!3821 = distinct !DILexicalBlock(scope: !3762, file: !7, line: 1444, column: 5)
!3822 = !DILocation(line: 1444, column: 19, scope: !3821, atomGroup: 341, atomRank: 1)
!3823 = !DILocation(line: 1444, column: 5, scope: !3762, atomGroup: 342, atomRank: 1)
!3824 = !DILocation(line: 1445, column: 77, scope: !3825)
!3825 = distinct !DILexicalBlock(scope: !3821, file: !7, line: 1444, column: 43)
!3826 = !DILocation(line: 1445, column: 73, scope: !3825, atomGroup: 15, atomRank: 2)
!3827 = !DILocation(line: 1446, column: 18, scope: !3825)
!3828 = !DILocation(line: 1446, column: 26, scope: !3825, atomGroup: 16, atomRank: 1)
!3829 = !DILocation(line: 1447, column: 47, scope: !3825)
!3830 = !DILocation(line: 1447, column: 22, scope: !3825)
!3831 = !DILocation(line: 1447, column: 9, scope: !3825)
!3832 = !DILocation(line: 1448, column: 9, scope: !3825)
!3833 = !DILocation(line: 1449, column: 34, scope: !3834)
!3834 = distinct !DILexicalBlock(scope: !3825, file: !7, line: 1449, column: 13)
!3835 = !DILocation(line: 1449, column: 22, scope: !3834)
!3836 = !DILocation(line: 1449, column: 13, scope: !3834)
!3837 = !DILocation(line: 1449, column: 46, scope: !3834, atomGroup: 17, atomRank: 2)
!3838 = !DILocation(line: 1449, column: 46, scope: !3834, atomGroup: 17, atomRank: 1)
!3839 = !DILocation(line: 1450, column: 82, scope: !3840)
!3840 = distinct !DILexicalBlock(scope: !3834, file: !7, line: 1449, column: 56)
!3841 = !DILocation(line: 1451, column: 30, scope: !3840)
!3842 = !DILocation(line: 1451, column: 63, scope: !3840)
!3843 = !DILocation(line: 1451, column: 81, scope: !3840)
!3844 = !DILocation(line: 1451, column: 99, scope: !3840)
!3845 = !DILocation(line: 1452, column: 44, scope: !3840)
!3846 = !DILocation(line: 1452, column: 63, scope: !3840)
!3847 = !DILocation(line: 1452, column: 82, scope: !3840)
!3848 = !DILocation(line: 1452, column: 94, scope: !3840)
!3849 = !DILocation(line: 1452, column: 104, scope: !3840)
!3850 = !DILocation(line: 1450, column: 13, scope: !3840)
!3851 = !DILocation(line: 1454, column: 30, scope: !3840)
!3852 = !DILocation(line: 1454, column: 99, scope: !3840)
!3853 = !DILocation(line: 1455, column: 82, scope: !3840)
!3854 = !DILocation(line: 1455, column: 94, scope: !3840)
!3855 = !DILocation(line: 1455, column: 104, scope: !3840)
!3856 = !DILocation(line: 1453, column: 13, scope: !3840)
!3857 = !DILocation(line: 1456, column: 9, scope: !3840)
!3858 = !DILocation(line: 1444, column: 39, scope: !3821, atomGroup: 18, atomRank: 2)
!3859 = !DILocation(line: 1444, column: 21, scope: !3821)
!3860 = !DILocation(line: 1444, column: 19, scope: !3821, atomGroup: 13, atomRank: 1)
!3861 = !DILocation(line: 1444, column: 5, scope: !3762, atomGroup: 14, atomRank: 1)
!3862 = distinct !{!3862, !3863, !3864}
!3863 = !DILocation(line: 1444, column: 5, scope: !3762)
!3864 = !DILocation(line: 1457, column: 5, scope: !3762)
!3865 = !DILocation(line: 1458, column: 5, scope: !3762)
!3866 = !DILocation(line: 1459, column: 1, scope: !3762)
!3867 = !DILocation(line: 1459, column: 1, scope: !3762, atomGroup: 20, atomRank: 1)
!3868 = !DISubprogram(name: "BtlScene_IsSecondView", scope: !7, file: !7, line: 1422, type: !612, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3869 = !DISubprogram(name: "Port_WallMesh", scope: !7, file: !7, line: 1420, type: !3870, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3870 = !DISubroutineType(types: !3871)
!3871 = !{null, !3675, !68, !68, !3872, !3872, !3872, !68, !3675, !19}
!3872 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !187, size: 64)
!3873 = distinct !DISubprogram(name: "EftBound_DrawMesh", scope: !7, file: !7, line: 1462, type: !3763, scopeLine: 1462, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3874, keyInstructions: true)
!3874 = !{!3875, !3876, !3877, !3878, !3879, !3880, !3881, !3883, !3884, !3885, !3886, !3887, !3888, !3889}
!3875 = !DILocalVariable(name: "mesh", arg: 1, scope: !3873, file: !7, line: 1462, type: !3765)
!3876 = !DILocalVariable(name: "idx", scope: !3873, file: !7, line: 1463, type: !178)
!3877 = !DILocalVariable(name: "param", scope: !3873, file: !7, line: 1464, type: !3308)
!3878 = !DILocalVariable(name: "tex", scope: !3873, file: !7, line: 1465, type: !3773)
!3879 = !DILocalVariable(name: "vtx", scope: !3873, file: !7, line: 1466, type: !3313)
!3880 = !DILocalVariable(name: "i", scope: !3873, file: !7, line: 1467, type: !67)
!3881 = !DILocalVariable(name: "__r2l46", scope: !3882, file: !7, line: 1470, type: !18)
!3882 = distinct !DILexicalBlock(scope: !3873, file: !7, line: 1470, column: 6)
!3883 = !DILocalVariable(name: "__r2l47", scope: !3882, file: !7, line: 1470, type: !3780)
!3884 = !DILocalVariable(name: "__r2l48", scope: !3882, file: !7, line: 1470, type: !143)
!3885 = !DILocalVariable(name: "__r2l49", scope: !3882, file: !7, line: 1470, type: !186)
!3886 = !DILocalVariable(name: "__r2l50", scope: !3882, file: !7, line: 1470, type: !186)
!3887 = !DILocalVariable(name: "__r2l51", scope: !3882, file: !7, line: 1470, type: !186)
!3888 = !DILocalVariable(name: "__r2l52", scope: !3882, file: !7, line: 1470, type: !67)
!3889 = !DILocalVariable(name: "__r2l53", scope: !3882, file: !7, line: 1470, type: !3765)
!3890 = !DILocation(line: 0, scope: !3873)
!3891 = !DILocation(line: 1464, column: 44, scope: !3873)
!3892 = !DILocation(line: 1464, column: 55, scope: !3873)
!3893 = !DILocation(line: 1464, column: 55, scope: !3873, atomGroup: 1, atomRank: 2)
!3894 = !DILocation(line: 1465, column: 51, scope: !3873)
!3895 = !DILocation(line: 1466, column: 46, scope: !3873)
!3896 = !DILocation(line: 1466, column: 40, scope: !3873, atomGroup: 3, atomRank: 2)
!3897 = !DILocation(line: 1470, column: 36, scope: !3882, atomGroup: 4, atomRank: 2)
!3898 = !DILocation(line: 0, scope: !3882)
!3899 = !DILocation(line: 1470, column: 72, scope: !3882)
!3900 = !DILocation(line: 1470, column: 108, scope: !3882)
!3901 = !DILocation(line: 1470, column: 108, scope: !3882, atomGroup: 6, atomRank: 2)
!3902 = !DILocation(line: 1470, column: 241, scope: !3882)
!3903 = !DILocation(line: 1470, column: 254, scope: !3882, atomGroup: 8, atomRank: 2)
!3904 = !DILocation(line: 1470, column: 328, scope: !3882, atomGroup: 9, atomRank: 2)
!3905 = !DILocation(line: 1470, column: 360, scope: !3882, atomGroup: 10, atomRank: 2)
!3906 = !DILocation(line: 1470, column: 451, scope: !3882)
!3907 = !DILocation(line: 1470, column: 460, scope: !3882)
!3908 = !DILocation(line: 1470, column: 478, scope: !3882)
!3909 = !DILocation(line: 1470, column: 416, scope: !3882)
!3910 = !DILocation(line: 1472, column: 5, scope: !3873)
!3911 = !DILocation(line: 1473, column: 21, scope: !3873)
!3912 = !DILocation(line: 1473, column: 34, scope: !3873)
!3913 = !DILocation(line: 1473, column: 20, scope: !3873)
!3914 = !DILocation(line: 1473, column: 5, scope: !3873)
!3915 = !DILocation(line: 1474, column: 27, scope: !3916)
!3916 = distinct !DILexicalBlock(scope: !3873, file: !7, line: 1474, column: 5)
!3917 = !DILocation(line: 1474, column: 19, scope: !3916, atomGroup: 343, atomRank: 1)
!3918 = !DILocation(line: 1474, column: 5, scope: !3873, atomGroup: 344, atomRank: 1)
!3919 = !DILocation(line: 1475, column: 15, scope: !3920)
!3920 = distinct !DILexicalBlock(scope: !3916, file: !7, line: 1474, column: 43)
!3921 = !DILocation(line: 1475, column: 29, scope: !3920, atomGroup: 15, atomRank: 1)
!3922 = !DILocation(line: 1476, column: 78, scope: !3920)
!3923 = !DILocation(line: 1476, column: 97, scope: !3920)
!3924 = !DILocation(line: 1477, column: 26, scope: !3920)
!3925 = !DILocation(line: 1477, column: 59, scope: !3920)
!3926 = !DILocation(line: 1477, column: 77, scope: !3920)
!3927 = !DILocation(line: 1477, column: 95, scope: !3920)
!3928 = !DILocation(line: 1478, column: 40, scope: !3920)
!3929 = !DILocation(line: 1478, column: 59, scope: !3920)
!3930 = !DILocation(line: 1478, column: 78, scope: !3920)
!3931 = !DILocation(line: 1478, column: 90, scope: !3920)
!3932 = !DILocation(line: 1478, column: 100, scope: !3920)
!3933 = !DILocation(line: 1476, column: 9, scope: !3920)
!3934 = !DILocation(line: 1480, column: 26, scope: !3920)
!3935 = !DILocation(line: 1480, column: 95, scope: !3920)
!3936 = !DILocation(line: 1481, column: 78, scope: !3920)
!3937 = !DILocation(line: 1481, column: 90, scope: !3920)
!3938 = !DILocation(line: 1481, column: 100, scope: !3920)
!3939 = !DILocation(line: 1479, column: 9, scope: !3920)
!3940 = !DILocation(line: 1474, column: 39, scope: !3916, atomGroup: 16, atomRank: 2)
!3941 = !DILocation(line: 1474, column: 19, scope: !3916, atomGroup: 13, atomRank: 1)
!3942 = !DILocation(line: 1474, column: 5, scope: !3873, atomGroup: 14, atomRank: 1)
!3943 = distinct !{!3943, !3944, !3945}
!3944 = !DILocation(line: 1474, column: 5, scope: !3873)
!3945 = !DILocation(line: 1482, column: 5, scope: !3873)
!3946 = !DILocation(line: 1483, column: 5, scope: !3873)
!3947 = !DILocation(line: 1484, column: 1, scope: !3873, atomGroup: 18, atomRank: 1)
!3948 = distinct !DISubprogram(name: "EftBound_Init", scope: !7, file: !7, line: 1487, type: !3949, scopeLine: 1487, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3951, keyInstructions: true)
!3949 = !DISubroutineType(types: !3950)
!3950 = !{null, !893, !908}
!3951 = !{!3952, !3953, !3954, !3956, !3957}
!3952 = !DILocalVariable(name: "task", arg: 1, scope: !3948, file: !7, line: 1487, type: !893)
!3953 = !DILocalVariable(name: "arg", arg: 2, scope: !3948, file: !7, line: 1487, type: !908)
!3954 = !DILocalVariable(name: "work", scope: !3948, file: !7, line: 1488, type: !3955)
!3955 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3257, size: 32)
!3956 = !DILocalVariable(name: "param", scope: !3948, file: !7, line: 1489, type: !3308)
!3957 = !DILocalVariable(name: "h", scope: !3948, file: !7, line: 1490, type: !35)
!3958 = !DILocation(line: 0, scope: !3948)
!3959 = !DILocation(line: 1488, column: 48, scope: !3948)
!3960 = !DILocation(line: 1488, column: 48, scope: !3948, atomGroup: 1, atomRank: 2)
!3961 = !DILocation(line: 1489, column: 44, scope: !3948)
!3962 = !DILocation(line: 1489, column: 55, scope: !3948)
!3963 = !DILocation(line: 1489, column: 55, scope: !3948, atomGroup: 2, atomRank: 2)
!3964 = !DILocation(line: 1492, column: 12, scope: !3948)
!3965 = !DILocation(line: 1492, column: 5, scope: !3948)
!3966 = !DILocation(line: 1493, column: 19, scope: !3948, atomGroup: 3, atomRank: 2)
!3967 = !DILocation(line: 1493, column: 17, scope: !3948, atomGroup: 3, atomRank: 1)
!3968 = !DILocation(line: 1494, column: 19, scope: !3948)
!3969 = !DILocation(line: 1494, column: 46, scope: !3948, atomGroup: 4, atomRank: 2)
!3970 = !DILocation(line: 1495, column: 21, scope: !3971, atomGroup: 5, atomRank: 2)
!3971 = distinct !DILexicalBlock(scope: !3948, file: !7, line: 1495, column: 9)
!3972 = !DILocation(line: 1495, column: 21, scope: !3971, atomGroup: 5, atomRank: 1)
!3973 = !DILocation(line: 1494, column: 11, scope: !3948)
!3974 = !DILocation(line: 1498, column: 45, scope: !3948)
!3975 = !DILocation(line: 1498, column: 24, scope: !3948, atomGroup: 7, atomRank: 2)
!3976 = !DILocation(line: 1498, column: 11, scope: !3948)
!3977 = !DILocation(line: 1498, column: 22, scope: !3948, atomGroup: 7, atomRank: 1)
!3978 = !DILocation(line: 1499, column: 20, scope: !3948)
!3979 = !DILocation(line: 1499, column: 55, scope: !3948)
!3980 = !DILocation(line: 1499, column: 46, scope: !3948, atomGroup: 8, atomRank: 2)
!3981 = !DILocation(line: 1499, column: 11, scope: !3948)
!3982 = !DILocation(line: 1499, column: 18, scope: !3948, atomGroup: 8, atomRank: 1)
!3983 = !DILocation(line: 1500, column: 25, scope: !3948)
!3984 = !DILocation(line: 1500, column: 33, scope: !3948)
!3985 = !DILocation(line: 1500, column: 31, scope: !3948, atomGroup: 9, atomRank: 2)
!3986 = !DILocation(line: 1500, column: 11, scope: !3948)
!3987 = !DILocation(line: 1500, column: 16, scope: !3948, atomGroup: 9, atomRank: 1)
!3988 = !DILocation(line: 1501, column: 9, scope: !3948, atomGroup: 10, atomRank: 2)
!3989 = !DILocation(line: 1502, column: 28, scope: !3948)
!3990 = !DILocation(line: 1502, column: 20, scope: !3948, atomGroup: 11, atomRank: 2)
!3991 = !DILocation(line: 1502, column: 11, scope: !3948)
!3992 = !DILocation(line: 1502, column: 16, scope: !3948, atomGroup: 11, atomRank: 1)
!3993 = !DILocation(line: 1503, column: 11, scope: !3948)
!3994 = !DILocation(line: 1503, column: 16, scope: !3948)
!3995 = !DILocation(line: 1503, column: 24, scope: !3948, atomGroup: 12, atomRank: 1)
!3996 = !DILocation(line: 1504, column: 16, scope: !3948)
!3997 = !DILocation(line: 1504, column: 24, scope: !3948, atomGroup: 13, atomRank: 1)
!3998 = !DILocation(line: 1505, column: 11, scope: !3948)
!3999 = !DILocation(line: 1505, column: 18, scope: !3948)
!4000 = !DILocation(line: 1505, column: 26, scope: !3948, atomGroup: 14, atomRank: 1)
!4001 = !DILocation(line: 1506, column: 18, scope: !3948)
!4002 = !DILocation(line: 1506, column: 26, scope: !3948, atomGroup: 15, atomRank: 1)
!4003 = !DILocation(line: 1507, column: 23, scope: !3948, atomGroup: 16, atomRank: 1)
!4004 = !DILocation(line: 1508, column: 25, scope: !3948, atomGroup: 17, atomRank: 1)
!4005 = !DILocation(line: 1509, column: 1, scope: !3948, atomGroup: 18, atomRank: 1)
!4006 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !7, file: !7, line: 120, type: !4007, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4007 = !DISubroutineType(types: !4008)
!4008 = !{!35, !67}
!4009 = !DISubprogram(name: "BtlCharApi_GetRadius", scope: !7, file: !7, line: 121, type: !4007, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4010 = !DISubprogram(name: "BtlStage_GetInnerRadius", scope: !7, file: !7, line: 105, type: !3243, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4011 = !DISubprogram(name: "BtlStage_GetTop", scope: !7, file: !7, line: 106, type: !3243, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4012 = !DISubprogram(name: "BtlStage_GetBottom", scope: !7, file: !7, line: 107, type: !3243, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4013 = distinct !DISubprogram(name: "EftBound_Term", scope: !7, file: !7, line: 1512, type: !989, scopeLine: 1512, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!4014 = !DILocation(line: 1513, column: 1, scope: !4013, atomGroup: 1, atomRank: 1)
!4015 = distinct !DISubprogram(name: "EftBound_Update", scope: !7, file: !7, line: 1517, type: !891, scopeLine: 1517, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4016, keyInstructions: true)
!4016 = !{!4017, !4018, !4019, !4021}
!4017 = !DILocalVariable(name: "task", arg: 1, scope: !4015, file: !7, line: 1517, type: !893)
!4018 = !DILocalVariable(name: "work", scope: !4015, file: !7, line: 1518, type: !3955)
!4019 = !DILocalVariable(name: "tex", scope: !4015, file: !7, line: 1519, type: !4020)
!4020 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !270, size: 32)
!4021 = !DILocalVariable(name: "i", scope: !4015, file: !7, line: 1520, type: !67)
!4022 = distinct !DIAssignID()
!4023 = !DILocation(line: 0, scope: !4015)
!4024 = !DILocation(line: 1518, column: 48, scope: !4015)
!4025 = !DILocation(line: 1518, column: 48, scope: !4015, atomGroup: 1, atomRank: 2)
!4026 = !DILocation(line: 1522, column: 26, scope: !4015)
!4027 = !DILocation(line: 0, scope: !3253, inlinedAt: !4028)
!4028 = distinct !DILocation(line: 1522, column: 5, scope: !4015)
!4029 = !DILocation(line: 1230, column: 5, scope: !3253, inlinedAt: !4028)
!4030 = !DILocation(line: 1232, column: 32, scope: !3253, inlinedAt: !4028)
!4031 = !DILocation(line: 1232, column: 49, scope: !3253, inlinedAt: !4028)
!4032 = !DILocation(line: 1232, column: 5, scope: !3253, inlinedAt: !4028)
!4033 = !DILocation(line: 1233, column: 5, scope: !3253, inlinedAt: !4028)
!4034 = !DILocation(line: 1234, column: 35, scope: !3253, inlinedAt: !4028)
!4035 = !DILocation(line: 1234, column: 42, scope: !3253, inlinedAt: !4028)
!4036 = !DILocation(line: 1234, column: 19, scope: !3253, inlinedAt: !4028, atomGroup: 1, atomRank: 2)
!4037 = !DILocation(line: 1234, column: 11, scope: !3253, inlinedAt: !4028)
!4038 = !DILocation(line: 1234, column: 17, scope: !3253, inlinedAt: !4028, atomGroup: 1, atomRank: 1)
!4039 = !DILocation(line: 1235, column: 1, scope: !3253, inlinedAt: !4028)
!4040 = !DILocation(line: 1523, column: 5, scope: !4015)
!4041 = !DILocation(line: 1524, column: 9, scope: !4042)
!4042 = distinct !DILexicalBlock(scope: !4015, file: !7, line: 1524, column: 9)
!4043 = !DILocation(line: 1524, column: 20, scope: !4042)
!4044 = !DILocation(line: 1524, column: 31, scope: !4042, atomGroup: 2, atomRank: 2)
!4045 = !DILocation(line: 1524, column: 31, scope: !4042, atomGroup: 2, atomRank: 1)
!4046 = !DILocation(line: 1525, column: 27, scope: !4047, atomGroup: 3, atomRank: 2)
!4047 = distinct !DILexicalBlock(scope: !4042, file: !7, line: 1524, column: 37)
!4048 = !DILocation(line: 1526, column: 19, scope: !4049)
!4049 = distinct !DILexicalBlock(scope: !4047, file: !7, line: 1526, column: 13)
!4050 = !DILocation(line: 1526, column: 24, scope: !4049)
!4051 = !DILocation(line: 1526, column: 31, scope: !4049, atomGroup: 4, atomRank: 2)
!4052 = !DILocation(line: 1526, column: 36, scope: !4049, atomGroup: 4, atomRank: 1)
!4053 = !DILocation(line: 1526, column: 45, scope: !4049)
!4054 = !DILocation(line: 1526, column: 52, scope: !4049)
!4055 = !DILocation(line: 1526, column: 59, scope: !4049, atomGroup: 5, atomRank: 2)
!4056 = !DILocation(line: 1526, column: 36, scope: !4049, atomGroup: 5, atomRank: 1)
!4057 = !DILocation(line: 1527, column: 34, scope: !4058)
!4058 = distinct !DILexicalBlock(scope: !4059, file: !7, line: 1527, column: 13)
!4059 = distinct !DILexicalBlock(scope: !4049, file: !7, line: 1526, column: 65)
!4060 = !DILocation(line: 1527, column: 27, scope: !4058, atomGroup: 345, atomRank: 1)
!4061 = !DILocation(line: 1527, column: 13, scope: !4059, atomGroup: 346, atomRank: 1)
!4062 = !DILocation(line: 1528, column: 54, scope: !4063)
!4063 = distinct !DILexicalBlock(scope: !4058, file: !7, line: 1527, column: 46)
!4064 = !DILocation(line: 1528, column: 53, scope: !4063)
!4065 = !DILocation(line: 1528, column: 38, scope: !4063, atomGroup: 9, atomRank: 2)
!4066 = !DILocation(line: 1528, column: 36, scope: !4063, atomGroup: 9, atomRank: 1)
!4067 = !DILocation(line: 1527, column: 42, scope: !4058, atomGroup: 10, atomRank: 2)
!4068 = !DILocation(line: 1527, column: 27, scope: !4058, atomGroup: 7, atomRank: 1)
!4069 = !DILocation(line: 1527, column: 13, scope: !4059, atomGroup: 8, atomRank: 1)
!4070 = distinct !{!4070, !4071, !4072}
!4071 = !DILocation(line: 1527, column: 13, scope: !4059)
!4072 = !DILocation(line: 1529, column: 13, scope: !4059)
!4073 = !DILocation(line: 1530, column: 13, scope: !4059)
!4074 = !DILocation(line: 1530, column: 35, scope: !4059, atomGroup: 12, atomRank: 1)
!4075 = !DILocation(line: 1531, column: 9, scope: !4059)
!4076 = !DILocation(line: 1533, column: 1, scope: !4015, atomGroup: 13, atomRank: 1)
!4077 = distinct !DISubprogram(name: "EftBound_PostUpdate", scope: !7, file: !7, line: 1536, type: !989, scopeLine: 1536, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!4078 = !DILocation(line: 1537, column: 9, scope: !4079)
!4079 = distinct !DILexicalBlock(scope: !4077, file: !7, line: 1537, column: 9)
!4080 = !DILocation(line: 1540, column: 1, scope: !4077, atomGroup: 3, atomRank: 1)
!4081 = distinct !DISubprogram(name: "EftBound_Reset", scope: !7, file: !7, line: 1543, type: !989, scopeLine: 1543, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!4082 = !DILocation(line: 1544, column: 1, scope: !4081, atomGroup: 1, atomRank: 1)
!4083 = distinct !DISubprogram(name: "EftBound_Draw", scope: !7, file: !7, line: 1548, type: !891, scopeLine: 1548, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4084, keyInstructions: true)
!4084 = !{!4085, !4086}
!4085 = !DILocalVariable(name: "task", arg: 1, scope: !4083, file: !7, line: 1548, type: !893)
!4086 = !DILocalVariable(name: "work", scope: !4083, file: !7, line: 1549, type: !3955)
!4087 = !DILocation(line: 0, scope: !4083)
!4088 = !DILocation(line: 1549, column: 48, scope: !4083)
!4089 = !DILocation(line: 1549, column: 48, scope: !4083, atomGroup: 1, atomRank: 2)
!4090 = !DILocation(line: 1551, column: 10, scope: !4091)
!4091 = distinct !DILexicalBlock(scope: !4083, file: !7, line: 1551, column: 9)
!4092 = !DILocation(line: 1551, column: 10, scope: !4091, atomGroup: 2, atomRank: 2)
!4093 = !DILocation(line: 1551, column: 9, scope: !4091, atomGroup: 2, atomRank: 1)
!4094 = !DILocation(line: 1554, column: 35, scope: !4095)
!4095 = distinct !DILexicalBlock(scope: !4083, file: !7, line: 1554, column: 9)
!4096 = !DILocation(line: 1554, column: 9, scope: !4095)
!4097 = !DILocation(line: 1554, column: 9, scope: !4095, atomGroup: 4, atomRank: 2)
!4098 = !DILocation(line: 1554, column: 9, scope: !4095, atomGroup: 4, atomRank: 1)
!4099 = !DILocation(line: 1557, column: 37, scope: !4100)
!4100 = distinct !DILexicalBlock(scope: !4083, file: !7, line: 1557, column: 9)
!4101 = !DILocation(line: 1557, column: 9, scope: !4100)
!4102 = !DILocation(line: 1557, column: 9, scope: !4100, atomGroup: 6, atomRank: 2)
!4103 = !DILocation(line: 1557, column: 9, scope: !4100, atomGroup: 6, atomRank: 1)
!4104 = !DILocation(line: 1558, column: 46, scope: !4105)
!4105 = distinct !DILexicalBlock(scope: !4106, file: !7, line: 1558, column: 13)
!4106 = distinct !DILexicalBlock(scope: !4100, file: !7, line: 1557, column: 45)
!4107 = !DILocation(line: 1558, column: 13, scope: !4105)
!4108 = !DILocation(line: 1558, column: 13, scope: !4105, atomGroup: 7, atomRank: 2)
!4109 = !DILocation(line: 1558, column: 13, scope: !4105, atomGroup: 7, atomRank: 1)
!4110 = !DILocation(line: 1561, column: 74, scope: !4111)
!4111 = distinct !DILexicalBlock(scope: !4106, file: !7, line: 1561, column: 13)
!4112 = !DILocation(line: 1561, column: 40, scope: !4111)
!4113 = !DILocation(line: 1561, column: 13, scope: !4111)
!4114 = !DILocation(line: 1561, column: 13, scope: !4111, atomGroup: 9, atomRank: 2)
!4115 = !DILocation(line: 1561, column: 13, scope: !4111, atomGroup: 9, atomRank: 1)
!4116 = !DILocation(line: 1565, column: 9, scope: !4117)
!4117 = distinct !DILexicalBlock(scope: !4083, file: !7, line: 1565, column: 9)
!4118 = !DILocation(line: 1565, column: 20, scope: !4117)
!4119 = !DILocation(line: 1565, column: 28, scope: !4117, atomGroup: 11, atomRank: 2)
!4120 = !DILocation(line: 1565, column: 28, scope: !4117, atomGroup: 11, atomRank: 1)
!4121 = !DILocation(line: 1568, column: 15, scope: !4122)
!4122 = distinct !DILexicalBlock(scope: !4083, file: !7, line: 1568, column: 9)
!4123 = !DILocation(line: 1568, column: 20, scope: !4122)
!4124 = !DILocation(line: 1568, column: 27, scope: !4122, atomGroup: 13, atomRank: 2)
!4125 = !DILocation(line: 1568, column: 27, scope: !4122, atomGroup: 13, atomRank: 1)
!4126 = !DILocation(line: 1569, column: 33, scope: !4127)
!4127 = distinct !DILexicalBlock(scope: !4122, file: !7, line: 1568, column: 33)
!4128 = !DILocation(line: 1569, column: 9, scope: !4127)
!4129 = !DILocation(line: 1570, column: 5, scope: !4127)
!4130 = !DILocation(line: 1571, column: 15, scope: !4131)
!4131 = distinct !DILexicalBlock(scope: !4083, file: !7, line: 1571, column: 9)
!4132 = !DILocation(line: 1571, column: 22, scope: !4131)
!4133 = !DILocation(line: 1571, column: 29, scope: !4131, atomGroup: 14, atomRank: 2)
!4134 = !DILocation(line: 1571, column: 29, scope: !4131, atomGroup: 14, atomRank: 1)
!4135 = !DILocation(line: 1572, column: 27, scope: !4136)
!4136 = distinct !DILexicalBlock(scope: !4131, file: !7, line: 1571, column: 35)
!4137 = !DILocation(line: 1572, column: 9, scope: !4136)
!4138 = !DILocation(line: 1573, column: 5, scope: !4136)
!4139 = !DILocation(line: 1574, column: 1, scope: !4083, atomGroup: 15, atomRank: 1)
!4140 = !DISubprogram(name: "BtlCharApi_IsHidden", scope: !7, file: !7, line: 122, type: !3668, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4141 = !DISubprogram(name: "BtlCharApi_IsLockedOn", scope: !7, file: !7, line: 123, type: !3668, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4142 = !DISubprogram(name: "BtlCharApi_GetOpponentObjId", scope: !7, file: !7, line: 127, type: !3668, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4143 = distinct !DISubprogram(name: "EftBoundMgr_Init", scope: !7, file: !7, line: 1578, type: !891, scopeLine: 1578, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4144, keyInstructions: true)
!4144 = !{!4145, !4146, !4147, !4149}
!4145 = !DILocalVariable(name: "task", arg: 1, scope: !4143, file: !7, line: 1578, type: !893)
!4146 = !DILocalVariable(name: "pack", scope: !4143, file: !7, line: 1579, type: !67)
!4147 = !DILocalVariable(name: "__r2l54", scope: !4148, file: !7, line: 1581, type: !19)
!4148 = distinct !DILexicalBlock(scope: !4143, file: !7, line: 1581, column: 18)
!4149 = !DILocalVariable(name: "__r2l55", scope: !4148, file: !7, line: 1581, type: !67)
!4150 = distinct !DIAssignID()
!4151 = distinct !DIAssignID()
!4152 = !DILocation(line: 0, scope: !4143)
!4153 = !DILocation(line: 1579, column: 16, scope: !4143, atomGroup: 1, atomRank: 2)
!4154 = !DILocation(line: 0, scope: !4148)
!4155 = !DILocation(line: 1581, column: 85, scope: !4148, atomGroup: 4, atomRank: 2)
!4156 = !DILocation(line: 1581, column: 108, scope: !4148, atomGroup: 2, atomRank: 2)
!4157 = !DILocation(line: 1581, column: 17, scope: !4143, atomGroup: 2, atomRank: 2)
!4158 = !DILocation(line: 1581, column: 15, scope: !4143, atomGroup: 2, atomRank: 1)
!4159 = !DILocation(line: 1582, column: 5, scope: !4143)
!4160 = !DILocation(line: 1583, column: 48, scope: !4143)
!4161 = !DILocation(line: 1583, column: 26, scope: !4143, atomGroup: 5, atomRank: 3)
!4162 = !DILocation(line: 1583, column: 26, scope: !4143, atomGroup: 5, atomRank: 2)
!4163 = !DILocation(line: 1583, column: 5, scope: !4143)
!4164 = !DILocation(line: 1583, column: 16, scope: !4143)
!4165 = !DILocation(line: 1583, column: 24, scope: !4143, atomGroup: 5, atomRank: 1)
!4166 = !DILocation(line: 1584, column: 64, scope: !4143, atomGroup: 6, atomRank: 3)
!4167 = !DILocation(line: 1584, column: 24, scope: !4143, atomGroup: 6, atomRank: 2)
!4168 = !DILocation(line: 1584, column: 5, scope: !4143)
!4169 = !DILocation(line: 1584, column: 16, scope: !4143)
!4170 = !DILocation(line: 1584, column: 22, scope: !4143, atomGroup: 6, atomRank: 1)
!4171 = !DILocation(line: 1585, column: 47, scope: !4143, atomGroup: 7, atomRank: 3)
!4172 = !DILocation(line: 1585, column: 24, scope: !4143, atomGroup: 7, atomRank: 2)
!4173 = !DILocation(line: 1585, column: 5, scope: !4143)
!4174 = !DILocation(line: 1585, column: 16, scope: !4143)
!4175 = !DILocation(line: 1585, column: 22, scope: !4143, atomGroup: 7, atomRank: 1)
!4176 = !DILocation(line: 1586, column: 23, scope: !4143)
!4177 = !DILocation(line: 1586, column: 34, scope: !4143)
!4178 = !DILocation(line: 1586, column: 22, scope: !4143)
!4179 = !DILocation(line: 1586, column: 50, scope: !4143)
!4180 = !DILocation(line: 1586, column: 39, scope: !4143)
!4181 = !DILocation(line: 1586, column: 5, scope: !4143)
!4182 = !DILocation(line: 1615, column: 9, scope: !4183, inlinedAt: !4185)
!4183 = distinct !DILexicalBlock(scope: !4184, file: !7, line: 1615, column: 9)
!4184 = distinct !DISubprogram(name: "EftBoundMgr_Enable", scope: !7, file: !7, line: 1614, type: !989, scopeLine: 1614, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!4185 = distinct !DILocation(line: 1587, column: 5, scope: !4143)
!4186 = !DILocation(line: 1615, column: 19, scope: !4183, inlinedAt: !4185, atomGroup: 1, atomRank: 2)
!4187 = !DILocation(line: 1615, column: 19, scope: !4183, inlinedAt: !4185, atomGroup: 1, atomRank: 1)
!4188 = !DILocation(line: 1616, column: 20, scope: !4189, inlinedAt: !4185)
!4189 = distinct !DILexicalBlock(scope: !4183, file: !7, line: 1615, column: 25)
!4190 = !DILocation(line: 1616, column: 28, scope: !4189, inlinedAt: !4185, atomGroup: 2, atomRank: 1)
!4191 = !DILocation(line: 1617, column: 5, scope: !4189, inlinedAt: !4185)
!4192 = !DILocation(line: 1588, column: 21, scope: !4143, atomGroup: 8, atomRank: 3)
!4193 = !DILocation(line: 1588, column: 21, scope: !4143, atomGroup: 8, atomRank: 2)
!4194 = !DILocation(line: 1588, column: 19, scope: !4143, atomGroup: 8, atomRank: 1)
!4195 = !DILocalVariable(name: "arg", scope: !4196, file: !7, line: 1607, type: !182)
!4196 = distinct !DISubprogram(name: "EftBoundMgr_AddChar", scope: !7, file: !7, line: 1606, type: !3668, scopeLine: 1606, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4197, keyInstructions: true)
!4197 = !{!4198, !4195}
!4198 = !DILocalVariable(name: "objId", arg: 1, scope: !4196, file: !7, line: 1606, type: !67)
!4199 = !DILocation(line: 0, scope: !4196, inlinedAt: !4200)
!4200 = distinct !DILocation(line: 1589, column: 5, scope: !4143)
!4201 = !DILocation(line: 1607, column: 5, scope: !4196, inlinedAt: !4200)
!4202 = !DILocation(line: 1609, column: 12, scope: !4196, inlinedAt: !4200, atomGroup: 1, atomRank: 1)
!4203 = distinct !DIAssignID()
!4204 = !DILocation(line: 1610, column: 12, scope: !4196, inlinedAt: !4200)
!4205 = !DILocation(line: 1611, column: 1, scope: !4196, inlinedAt: !4200)
!4206 = !DILocation(line: 0, scope: !4196, inlinedAt: !4207)
!4207 = distinct !DILocation(line: 1590, column: 5, scope: !4143)
!4208 = !DILocation(line: 1607, column: 5, scope: !4196, inlinedAt: !4207)
!4209 = !DILocation(line: 1609, column: 12, scope: !4196, inlinedAt: !4207, atomGroup: 1, atomRank: 1)
!4210 = distinct !DIAssignID()
!4211 = !DILocation(line: 1610, column: 32, scope: !4196, inlinedAt: !4207)
!4212 = !DILocation(line: 1610, column: 12, scope: !4196, inlinedAt: !4207)
!4213 = !DILocation(line: 1611, column: 1, scope: !4196, inlinedAt: !4207)
!4214 = !DILocation(line: 1591, column: 1, scope: !4143, atomGroup: 9, atomRank: 1)
!4215 = !DILocation(line: 1615, column: 9, scope: !4183)
!4216 = !DILocation(line: 1615, column: 19, scope: !4183, atomGroup: 1, atomRank: 2)
!4217 = !DILocation(line: 1615, column: 19, scope: !4183, atomGroup: 1, atomRank: 1)
!4218 = !DILocation(line: 1616, column: 20, scope: !4189)
!4219 = !DILocation(line: 1616, column: 28, scope: !4189, atomGroup: 2, atomRank: 1)
!4220 = !DILocation(line: 1617, column: 5, scope: !4189)
!4221 = !DILocation(line: 1618, column: 1, scope: !4184, atomGroup: 3, atomRank: 1)
!4222 = distinct !DIAssignID()
!4223 = !DILocation(line: 0, scope: !4196)
!4224 = !DILocation(line: 1607, column: 5, scope: !4196)
!4225 = !DILocation(line: 1609, column: 12, scope: !4196, atomGroup: 1, atomRank: 1)
!4226 = distinct !DIAssignID()
!4227 = !DILocation(line: 1610, column: 32, scope: !4196)
!4228 = !DILocation(line: 1610, column: 12, scope: !4196)
!4229 = !DILocation(line: 1610, column: 68, scope: !4196, atomGroup: 3, atomRank: 3)
!4230 = !DILocation(line: 1610, column: 68, scope: !4196, atomGroup: 3, atomRank: 2)
!4231 = !DILocation(line: 1611, column: 1, scope: !4196)
!4232 = !DILocation(line: 1610, column: 5, scope: !4196, atomGroup: 3, atomRank: 1)
!4233 = distinct !DISubprogram(name: "EftBoundMgr_Term", scope: !7, file: !7, line: 1594, type: !989, scopeLine: 1594, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4234, keyInstructions: true)
!4234 = !{!4235, !4248}
!4235 = !DILocalVariable(name: "__r2l56", scope: !4236, file: !7, line: 1596, type: !4237)
!4236 = distinct !DILexicalBlock(scope: !4233, file: !7, line: 1596, column: 6)
!4237 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4238, size: 32)
!4238 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBound", file: !99, line: 257, baseType: !4239)
!4239 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBound", file: !99, line: 249, size: 4352, elements: !4240)
!4240 = !{!4241, !4242, !4243, !4244, !4245, !4246, !4247}
!4241 = !DIDerivedType(tag: DW_TAG_member, name: "texStepped", scope: !4239, file: !99, line: 250, baseType: !67, size: 32)
!4242 = !DIDerivedType(tag: DW_TAG_member, name: "enabled", scope: !4239, file: !99, line: 251, baseType: !67, size: 32, offset: 32)
!4243 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !4239, file: !99, line: 252, baseType: !67, size: 32, offset: 64)
!4244 = !DIDerivedType(tag: DW_TAG_member, name: "texPack", scope: !4239, file: !99, line: 253, baseType: !96, size: 32, offset: 96)
!4245 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !4239, file: !99, line: 254, baseType: !270, size: 4160, offset: 128)
!4246 = !DIDerivedType(tag: DW_TAG_member, name: "param", scope: !4239, file: !99, line: 255, baseType: !195, size: 32, offset: 4288)
!4247 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !4239, file: !99, line: 256, baseType: !213, size: 32, offset: 4320)
!4248 = !DILocalVariable(name: "__r2l57", scope: !4236, file: !7, line: 1596, type: !67)
!4249 = !DILocation(line: 1595, column: 25, scope: !4233)
!4250 = !DILocation(line: 1595, column: 5, scope: !4233)
!4251 = !DILocation(line: 1596, column: 31, scope: !4236, atomGroup: 1, atomRank: 2)
!4252 = !DILocation(line: 0, scope: !4236)
!4253 = !DILocation(line: 1596, column: 66, scope: !4236, atomGroup: 2, atomRank: 2)
!4254 = !DILocation(line: 1596, column: 111, scope: !4236)
!4255 = !DILocation(line: 1596, column: 89, scope: !4236)
!4256 = !DILocation(line: 1597, column: 15, scope: !4233, atomGroup: 3, atomRank: 1)
!4257 = !DILocation(line: 1598, column: 1, scope: !4233, atomGroup: 4, atomRank: 1)
!4258 = !DISubprogram(name: "BtlTaskList_KillAll", scope: !7, file: !7, line: 111, type: !1653, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4259 = distinct !DISubprogram(name: "EftBoundMgr_Update", scope: !7, file: !7, line: 1601, type: !989, scopeLine: 1601, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!4260 = !DILocation(line: 1602, column: 5, scope: !4259)
!4261 = !DILocation(line: 1602, column: 27, scope: !4259, atomGroup: 1, atomRank: 1)
!4262 = !DILocation(line: 1603, column: 1, scope: !4259, atomGroup: 2, atomRank: 1)
!4263 = distinct !DISubprogram(name: "EftBoundMgr_Disable", scope: !7, file: !7, line: 1621, type: !989, scopeLine: 1621, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!4264 = !DILocation(line: 1622, column: 9, scope: !4265)
!4265 = distinct !DILexicalBlock(scope: !4263, file: !7, line: 1622, column: 9)
!4266 = !DILocation(line: 1622, column: 19, scope: !4265, atomGroup: 1, atomRank: 2)
!4267 = !DILocation(line: 1622, column: 19, scope: !4265, atomGroup: 1, atomRank: 1)
!4268 = !DILocation(line: 1623, column: 20, scope: !4269)
!4269 = distinct !DILexicalBlock(scope: !4265, file: !7, line: 1622, column: 25)
!4270 = !DILocation(line: 1623, column: 28, scope: !4269, atomGroup: 2, atomRank: 1)
!4271 = !DILocation(line: 1624, column: 5, scope: !4269)
!4272 = !DILocation(line: 1625, column: 1, scope: !4263, atomGroup: 3, atomRank: 1)
!4273 = distinct !DISubprogram(name: "EftShot_AttrMaskFromBits", scope: !7, file: !7, line: 1628, type: !4274, scopeLine: 1628, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4276, keyInstructions: true)
!4274 = !DISubroutineType(types: !4275)
!4275 = !{!18, !18}
!4276 = !{!4277, !4278}
!4277 = !DILocalVariable(name: "bits", arg: 1, scope: !4273, file: !7, line: 1628, type: !18)
!4278 = !DILocalVariable(name: "mask", scope: !4273, file: !7, line: 1629, type: !18)
!4279 = !DILocation(line: 0, scope: !4273)
!4280 = !DILocation(line: 1629, column: 22, scope: !4273)
!4281 = !DILocation(line: 1643, column: 14, scope: !4282, atomGroup: 10, atomRank: 1)
!4282 = distinct !DILexicalBlock(scope: !4273, file: !7, line: 1643, column: 9)
!4283 = !DILocation(line: 1646, column: 14, scope: !4284, atomGroup: 12, atomRank: 1)
!4284 = distinct !DILexicalBlock(scope: !4273, file: !7, line: 1646, column: 9)
!4285 = !DILocation(line: 1652, column: 14, scope: !4286, atomGroup: 16, atomRank: 1)
!4286 = distinct !DILexicalBlock(scope: !4273, file: !7, line: 1652, column: 9)
!4287 = !DILocation(line: 1655, column: 5, scope: !4273, atomGroup: 19, atomRank: 1)
!4288 = distinct !DISubprogram(name: "EftShot_TestBits", scope: !7, file: !7, line: 1659, type: !4289, scopeLine: 1659, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4291, keyInstructions: true)
!4289 = !DISubroutineType(types: !4290)
!4290 = !{!67, !67, !67}
!4291 = !{!4292, !4293}
!4292 = !DILocalVariable(name: "objId", arg: 1, scope: !4288, file: !7, line: 1659, type: !67)
!4293 = !DILocalVariable(name: "mask", arg: 2, scope: !4288, file: !7, line: 1659, type: !67)
!4294 = !DILocation(line: 0, scope: !4288)
!4295 = !DILocation(line: 1660, column: 13, scope: !4288)
!4296 = !DILocation(line: 1660, column: 41, scope: !4288)
!4297 = !DILocation(line: 1660, column: 49, scope: !4288, atomGroup: 1, atomRank: 3)
!4298 = !DILocation(line: 1660, column: 49, scope: !4288, atomGroup: 1, atomRank: 2)
!4299 = !DILocation(line: 1660, column: 5, scope: !4288, atomGroup: 1, atomRank: 1)
!4300 = !DISubprogram(name: "EftTechEvt_GetEvents", scope: !7, file: !7, line: 113, type: !3668, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4301 = distinct !DISubprogram(name: "EftShot_GetAttrValue", scope: !7, file: !7, line: 1664, type: !4302, scopeLine: 1664, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4304, keyInstructions: true)
!4302 = !DISubroutineType(types: !4303)
!4303 = !{!67, !67, !18}
!4304 = !{!4305, !4306, !4307, !4308}
!4305 = !DILocalVariable(name: "objId", arg: 1, scope: !4301, file: !7, line: 1664, type: !67)
!4306 = !DILocalVariable(name: "bits", arg: 2, scope: !4301, file: !7, line: 1664, type: !18)
!4307 = !DILocalVariable(name: "mask", scope: !4301, file: !7, line: 1665, type: !18)
!4308 = !DILocalVariable(name: "r", scope: !4301, file: !7, line: 1666, type: !67)
!4309 = !DILocation(line: 0, scope: !4301)
!4310 = !DILocation(line: 0, scope: !4273, inlinedAt: !4311)
!4311 = distinct !DILocation(line: 1665, column: 16, scope: !4301)
!4312 = !DILocation(line: 1629, column: 22, scope: !4273, inlinedAt: !4311)
!4313 = !DILocation(line: 1643, column: 14, scope: !4282, inlinedAt: !4311, atomGroup: 10, atomRank: 1)
!4314 = !DILocation(line: 1646, column: 14, scope: !4284, inlinedAt: !4311, atomGroup: 12, atomRank: 1)
!4315 = !DILocation(line: 1652, column: 14, scope: !4286, inlinedAt: !4311, atomGroup: 16, atomRank: 1)
!4316 = !DILocation(line: 1666, column: 13, scope: !4301, atomGroup: 2, atomRank: 2)
!4317 = !DILocation(line: 1668, column: 11, scope: !4318, atomGroup: 3, atomRank: 2)
!4318 = distinct !DILexicalBlock(scope: !4301, file: !7, line: 1668, column: 9)
!4319 = !DILocation(line: 1668, column: 11, scope: !4318, atomGroup: 3, atomRank: 1)
!4320 = !DILocation(line: 1669, column: 16, scope: !4321, atomGroup: 4, atomRank: 2)
!4321 = distinct !DILexicalBlock(scope: !4318, file: !7, line: 1668, column: 17)
!4322 = !DILocation(line: 1669, column: 9, scope: !4321, atomGroup: 4, atomRank: 1)
!4323 = !DILocation(line: 1672, column: 1, scope: !4301, atomGroup: 6, atomRank: 1)
!4324 = !DISubprogram(name: "BtlCharApi_ObjTestAttr", scope: !7, file: !7, line: 128, type: !4302, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4325 = !DISubprogram(name: "BtlCharApi_ObjGetAttrValue", scope: !7, file: !7, line: 129, type: !4302, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4326 = distinct !DISubprogram(name: "EftShot_GetAttrKind", scope: !7, file: !7, line: 1677, type: !4302, scopeLine: 1677, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4327, keyInstructions: true)
!4327 = !{!4328, !4329, !4330, !4331, !4332}
!4328 = !DILocalVariable(name: "objId", arg: 1, scope: !4326, file: !7, line: 1677, type: !67)
!4329 = !DILocalVariable(name: "bits", arg: 2, scope: !4326, file: !7, line: 1677, type: !18)
!4330 = !DILocalVariable(name: "slot", scope: !4326, file: !7, line: 1678, type: !67)
!4331 = !DILocalVariable(name: "mask", scope: !4326, file: !7, line: 1679, type: !18)
!4332 = !DILocalVariable(name: "r", scope: !4326, file: !7, line: 1680, type: !67)
!4333 = !DILocation(line: 0, scope: !4326)
!4334 = !DILocalVariable(name: "chr", arg: 1, scope: !4335, file: !7, line: 1788, type: !67)
!4335 = distinct !DISubprogram(name: "EftShot_GetCurSlot", scope: !7, file: !7, line: 1788, type: !3668, scopeLine: 1788, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4336, keyInstructions: true)
!4336 = !{!4334, !4337}
!4337 = !DILocalVariable(name: "c", scope: !4335, file: !7, line: 1789, type: !4338)
!4338 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4339, size: 32)
!4339 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftShotChar", file: !99, line: 272, baseType: !4340)
!4340 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftShotChar", file: !99, line: 263, size: 10752, elements: !4341)
!4341 = !{!4342, !4346, !4350, !4352, !4356, !4357, !4358, !4359}
!4342 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !4340, file: !99, line: 264, baseType: !4343, size: 3200)
!4343 = !DICompositeType(tag: DW_TAG_array_type, baseType: !337, size: 3200, elements: !4344)
!4344 = !{!4345}
!4345 = !DISubrange(count: 5)
!4346 = !DIDerivedType(tag: DW_TAG_member, name: "unk190", scope: !4340, file: !99, line: 265, baseType: !4347, size: 640, offset: 3200)
!4347 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 640, elements: !4348)
!4348 = !{!4349}
!4349 = !DISubrange(count: 80)
!4350 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !4340, file: !99, line: 266, baseType: !4351, size: 5600, offset: 3840)
!4351 = !DICompositeType(tag: DW_TAG_array_type, baseType: !348, size: 5600, elements: !4344)
!4352 = !DIDerivedType(tag: DW_TAG_member, name: "unk49C", scope: !4340, file: !99, line: 267, baseType: !4353, size: 1120, offset: 9440)
!4353 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 1120, elements: !4354)
!4354 = !{!4355}
!4355 = !DISubrange(count: 140)
!4356 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !4340, file: !99, line: 268, baseType: !96, size: 32, offset: 10560)
!4357 = !DIDerivedType(tag: DW_TAG_member, name: "task", scope: !4340, file: !99, line: 269, baseType: !96, size: 32, offset: 10592)
!4358 = !DIDerivedType(tag: DW_TAG_member, name: "curSlot", scope: !4340, file: !99, line: 270, baseType: !67, size: 32, offset: 10624)
!4359 = !DIDerivedType(tag: DW_TAG_member, name: "unk534", scope: !4340, file: !99, line: 271, baseType: !104, size: 96, offset: 10656)
!4360 = !DILocation(line: 0, scope: !4335, inlinedAt: !4361)
!4361 = distinct !DILocation(line: 1678, column: 16, scope: !4326)
!4362 = !DILocation(line: 1789, column: 39, scope: !4335, inlinedAt: !4361)
!4363 = !DILocation(line: 1789, column: 49, scope: !4335, inlinedAt: !4361)
!4364 = !DILocation(line: 1789, column: 39, scope: !4335, inlinedAt: !4361, atomGroup: 1, atomRank: 2)
!4365 = !DILocation(line: 1791, column: 15, scope: !4335, inlinedAt: !4361)
!4366 = !DILocation(line: 1791, column: 15, scope: !4335, inlinedAt: !4361, atomGroup: 3, atomRank: 2)
!4367 = !DILocation(line: 1682, column: 14, scope: !4368, atomGroup: 2, atomRank: 2)
!4368 = distinct !DILexicalBlock(scope: !4326, file: !7, line: 1682, column: 9)
!4369 = !DILocation(line: 1682, column: 14, scope: !4368, atomGroup: 2, atomRank: 1)
!4370 = !DILocalVariable(name: "objId", arg: 1, scope: !4371, file: !7, line: 1711, type: !67)
!4371 = distinct !DISubprogram(name: "EftShot_HasTwoAttrs", scope: !7, file: !7, line: 1711, type: !4302, scopeLine: 1711, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4372, keyInstructions: true)
!4372 = !{!4370, !4373, !4374, !4375}
!4373 = !DILocalVariable(name: "bits", arg: 2, scope: !4371, file: !7, line: 1711, type: !18)
!4374 = !DILocalVariable(name: "v", scope: !4371, file: !7, line: 1712, type: !67)
!4375 = !DILocalVariable(name: "n", scope: !4371, file: !7, line: 1713, type: !67)
!4376 = !DILocation(line: 0, scope: !4371, inlinedAt: !4377)
!4377 = distinct !DILocation(line: 1685, column: 9, scope: !4378)
!4378 = distinct !DILexicalBlock(scope: !4326, file: !7, line: 1685, column: 9)
!4379 = !DILocation(line: 0, scope: !4301, inlinedAt: !4380)
!4380 = distinct !DILocation(line: 1712, column: 13, scope: !4371, inlinedAt: !4377)
!4381 = !DILocation(line: 0, scope: !4273, inlinedAt: !4382)
!4382 = distinct !DILocation(line: 1665, column: 16, scope: !4301, inlinedAt: !4380)
!4383 = !DILocation(line: 1629, column: 22, scope: !4273, inlinedAt: !4382)
!4384 = !DILocation(line: 1643, column: 14, scope: !4282, inlinedAt: !4382, atomGroup: 10, atomRank: 1)
!4385 = !DILocation(line: 1646, column: 14, scope: !4284, inlinedAt: !4382, atomGroup: 12, atomRank: 1)
!4386 = !DILocation(line: 1652, column: 14, scope: !4286, inlinedAt: !4382, atomGroup: 16, atomRank: 1)
!4387 = !DILocation(line: 1666, column: 13, scope: !4301, inlinedAt: !4380, atomGroup: 2, atomRank: 2)
!4388 = !DILocation(line: 1668, column: 11, scope: !4318, inlinedAt: !4380, atomGroup: 3, atomRank: 2)
!4389 = !DILocation(line: 1668, column: 11, scope: !4318, inlinedAt: !4380, atomGroup: 3, atomRank: 1)
!4390 = !DILocation(line: 1669, column: 16, scope: !4321, inlinedAt: !4380, atomGroup: 4, atomRank: 2)
!4391 = !DILocation(line: 1669, column: 9, scope: !4321, inlinedAt: !4380, atomGroup: 4, atomRank: 1)
!4392 = !DILocation(line: 1715, column: 11, scope: !4393, inlinedAt: !4377, atomGroup: 3, atomRank: 1)
!4393 = distinct !DILexicalBlock(scope: !4371, file: !7, line: 1715, column: 9)
!4394 = !DILocation(line: 1718, column: 11, scope: !4395, inlinedAt: !4377, atomGroup: 5, atomRank: 1)
!4395 = distinct !DILexicalBlock(scope: !4371, file: !7, line: 1718, column: 9)
!4396 = !DILocation(line: 1721, column: 11, scope: !4397, inlinedAt: !4377, atomGroup: 7, atomRank: 1)
!4397 = distinct !DILexicalBlock(scope: !4371, file: !7, line: 1721, column: 9)
!4398 = !DILocation(line: 1724, column: 11, scope: !4399, inlinedAt: !4377, atomGroup: 9, atomRank: 2)
!4399 = distinct !DILexicalBlock(scope: !4371, file: !7, line: 1724, column: 9)
!4400 = !DILocation(line: 1685, column: 9, scope: !4378, atomGroup: 4, atomRank: 1)
!4401 = !DILocalVariable(name: "chr", arg: 1, scope: !4402, file: !7, line: 1700, type: !67)
!4402 = distinct !DISubprogram(name: "EftShot_IsSlotFlag2000", scope: !7, file: !7, line: 1700, type: !4289, scopeLine: 1700, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4403, keyInstructions: true)
!4403 = !{!4401, !4404, !4405, !4406}
!4404 = !DILocalVariable(name: "slot", arg: 2, scope: !4402, file: !7, line: 1700, type: !67)
!4405 = !DILocalVariable(name: "c", scope: !4402, file: !7, line: 1701, type: !4338)
!4406 = !DILocalVariable(name: "s", scope: !4402, file: !7, line: 1702, type: !336)
!4407 = !DILocation(line: 0, scope: !4402, inlinedAt: !4408)
!4408 = distinct !DILocation(line: 1688, column: 9, scope: !4409)
!4409 = distinct !DILexicalBlock(scope: !4326, file: !7, line: 1688, column: 9)
!4410 = !DILocation(line: 1701, column: 39, scope: !4402, inlinedAt: !4408)
!4411 = !DILocation(line: 1701, column: 49, scope: !4402, inlinedAt: !4408)
!4412 = !DILocation(line: 1701, column: 39, scope: !4402, inlinedAt: !4408, atomGroup: 1, atomRank: 2)
!4413 = !DILocation(line: 1702, column: 39, scope: !4402, inlinedAt: !4408, atomGroup: 2, atomRank: 2)
!4414 = !DILocation(line: 1704, column: 12, scope: !4415, inlinedAt: !4408)
!4415 = distinct !DILexicalBlock(scope: !4402, file: !7, line: 1704, column: 9)
!4416 = !DILocation(line: 1704, column: 17, scope: !4415, inlinedAt: !4408)
!4417 = !DILocation(line: 1688, column: 9, scope: !4409, atomGroup: 6, atomRank: 2)
!4418 = !DILocation(line: 1688, column: 9, scope: !4409, atomGroup: 6, atomRank: 1)
!4419 = !DILocation(line: 0, scope: !4273, inlinedAt: !4420)
!4420 = distinct !DILocation(line: 1691, column: 12, scope: !4326)
!4421 = !DILocation(line: 1692, column: 9, scope: !4326, atomGroup: 9, atomRank: 2)
!4422 = !DILocation(line: 1693, column: 11, scope: !4423, atomGroup: 10, atomRank: 2)
!4423 = distinct !DILexicalBlock(scope: !4326, file: !7, line: 1693, column: 9)
!4424 = !DILocation(line: 1693, column: 11, scope: !4423, atomGroup: 10, atomRank: 1)
!4425 = !DILocation(line: 1694, column: 16, scope: !4426, atomGroup: 11, atomRank: 2)
!4426 = distinct !DILexicalBlock(scope: !4423, file: !7, line: 1693, column: 17)
!4427 = !DILocation(line: 1694, column: 9, scope: !4426, atomGroup: 11, atomRank: 1)
!4428 = !DILocation(line: 1697, column: 1, scope: !4326, atomGroup: 13, atomRank: 1)
!4429 = !DILocation(line: 0, scope: !4335)
!4430 = !DILocation(line: 1789, column: 39, scope: !4335)
!4431 = !DILocation(line: 1789, column: 49, scope: !4335)
!4432 = !DILocation(line: 1789, column: 39, scope: !4335, atomGroup: 1, atomRank: 2)
!4433 = !DILocation(line: 1791, column: 15, scope: !4335)
!4434 = !DILocation(line: 1791, column: 15, scope: !4335, atomGroup: 3, atomRank: 2)
!4435 = !DILocation(line: 1791, column: 5, scope: !4335, atomGroup: 3, atomRank: 1)
!4436 = !DILocation(line: 0, scope: !4371)
!4437 = !DILocation(line: 0, scope: !4301, inlinedAt: !4438)
!4438 = distinct !DILocation(line: 1712, column: 13, scope: !4371)
!4439 = !DILocation(line: 0, scope: !4273, inlinedAt: !4440)
!4440 = distinct !DILocation(line: 1665, column: 16, scope: !4301, inlinedAt: !4438)
!4441 = !DILocation(line: 1629, column: 22, scope: !4273, inlinedAt: !4440)
!4442 = !DILocation(line: 1643, column: 14, scope: !4282, inlinedAt: !4440, atomGroup: 10, atomRank: 1)
!4443 = !DILocation(line: 1646, column: 14, scope: !4284, inlinedAt: !4440, atomGroup: 12, atomRank: 1)
!4444 = !DILocation(line: 1652, column: 14, scope: !4286, inlinedAt: !4440, atomGroup: 16, atomRank: 1)
!4445 = !DILocation(line: 1666, column: 13, scope: !4301, inlinedAt: !4438, atomGroup: 2, atomRank: 2)
!4446 = !DILocation(line: 1668, column: 11, scope: !4318, inlinedAt: !4438, atomGroup: 3, atomRank: 2)
!4447 = !DILocation(line: 1668, column: 11, scope: !4318, inlinedAt: !4438, atomGroup: 3, atomRank: 1)
!4448 = !DILocation(line: 1669, column: 16, scope: !4321, inlinedAt: !4438, atomGroup: 4, atomRank: 2)
!4449 = !DILocation(line: 1669, column: 9, scope: !4321, inlinedAt: !4438, atomGroup: 4, atomRank: 1)
!4450 = !DILocation(line: 1715, column: 11, scope: !4393, atomGroup: 3, atomRank: 1)
!4451 = !DILocation(line: 1718, column: 11, scope: !4395, atomGroup: 5, atomRank: 1)
!4452 = !DILocation(line: 1721, column: 11, scope: !4397, atomGroup: 7, atomRank: 1)
!4453 = !DILocation(line: 1724, column: 11, scope: !4399, atomGroup: 9, atomRank: 2)
!4454 = !DILocation(line: 1724, column: 11, scope: !4399, atomGroup: 9, atomRank: 1)
!4455 = !DILocation(line: 1728, column: 1, scope: !4371, atomGroup: 12, atomRank: 1)
!4456 = !DILocation(line: 0, scope: !4402)
!4457 = !DILocation(line: 1701, column: 39, scope: !4402)
!4458 = !DILocation(line: 1701, column: 49, scope: !4402)
!4459 = !DILocation(line: 1701, column: 39, scope: !4402, atomGroup: 1, atomRank: 2)
!4460 = !DILocation(line: 1702, column: 39, scope: !4402, atomGroup: 2, atomRank: 2)
!4461 = !DILocation(line: 1704, column: 12, scope: !4415)
!4462 = !DILocation(line: 1704, column: 17, scope: !4415)
!4463 = !DILocation(line: 1708, column: 1, scope: !4402, atomGroup: 6, atomRank: 1)
!4464 = !DISubprogram(name: "BtlCharApi_ObjGetAttrKind", scope: !7, file: !7, line: 130, type: !4302, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4465 = distinct !DISubprogram(name: "EftShot_GetAttrPair", scope: !7, file: !7, line: 1732, type: !4466, scopeLine: 1732, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4468, keyInstructions: true)
!4466 = !DISubroutineType(types: !4467)
!4467 = !{!67, !67, !18, !908, !908}
!4468 = !{!4469, !4470, !4471, !4472, !4473, !4474, !4475}
!4469 = !DILocalVariable(name: "objId", arg: 1, scope: !4465, file: !7, line: 1732, type: !67)
!4470 = !DILocalVariable(name: "bits", arg: 2, scope: !4465, file: !7, line: 1732, type: !18)
!4471 = !DILocalVariable(name: "outA", arg: 3, scope: !4465, file: !7, line: 1732, type: !908)
!4472 = !DILocalVariable(name: "outB", arg: 4, scope: !4465, file: !7, line: 1732, type: !908)
!4473 = !DILocalVariable(name: "v", scope: !4465, file: !7, line: 1733, type: !67)
!4474 = !DILocalVariable(name: "a", scope: !4465, file: !7, line: 1734, type: !67)
!4475 = !DILocalVariable(name: "b", scope: !4465, file: !7, line: 1735, type: !67)
!4476 = !DILocation(line: 0, scope: !4465)
!4477 = !DILocation(line: 0, scope: !4301, inlinedAt: !4478)
!4478 = distinct !DILocation(line: 1733, column: 13, scope: !4465)
!4479 = !DILocation(line: 0, scope: !4273, inlinedAt: !4480)
!4480 = distinct !DILocation(line: 1665, column: 16, scope: !4301, inlinedAt: !4478)
!4481 = !DILocation(line: 1629, column: 22, scope: !4273, inlinedAt: !4480)
!4482 = !DILocation(line: 1643, column: 14, scope: !4282, inlinedAt: !4480, atomGroup: 10, atomRank: 1)
!4483 = !DILocation(line: 1646, column: 14, scope: !4284, inlinedAt: !4480, atomGroup: 12, atomRank: 1)
!4484 = !DILocation(line: 1652, column: 14, scope: !4286, inlinedAt: !4480, atomGroup: 16, atomRank: 1)
!4485 = !DILocation(line: 1666, column: 13, scope: !4301, inlinedAt: !4478, atomGroup: 2, atomRank: 2)
!4486 = !DILocation(line: 1668, column: 11, scope: !4318, inlinedAt: !4478, atomGroup: 3, atomRank: 2)
!4487 = !DILocation(line: 1668, column: 11, scope: !4318, inlinedAt: !4478, atomGroup: 3, atomRank: 1)
!4488 = !DILocation(line: 1737, column: 11, scope: !4465, atomGroup: 347, atomRank: 1)
!4489 = !DILocation(line: 1738, column: 11, scope: !4465, atomGroup: 348, atomRank: 1)
!4490 = !DILocation(line: 1739, column: 9, scope: !4491, atomGroup: 349, atomRank: 1)
!4491 = distinct !DILexicalBlock(scope: !4465, file: !7, line: 1739, column: 9)
!4492 = !DILocation(line: 1669, column: 16, scope: !4321, inlinedAt: !4478, atomGroup: 4, atomRank: 2)
!4493 = !DILocation(line: 1737, column: 11, scope: !4465, atomGroup: 2, atomRank: 1)
!4494 = !DILocation(line: 1738, column: 11, scope: !4465, atomGroup: 3, atomRank: 1)
!4495 = !DILocation(line: 1739, column: 13, scope: !4491)
!4496 = !DILocation(line: 1739, column: 13, scope: !4491, atomGroup: 4, atomRank: 2)
!4497 = !DILocation(line: 1739, column: 9, scope: !4491, atomGroup: 4, atomRank: 1)
!4498 = !DILocation(line: 1742, column: 11, scope: !4465, atomGroup: 6, atomRank: 2)
!4499 = !DILocation(line: 1743, column: 9, scope: !4500, atomGroup: 7, atomRank: 2)
!4500 = distinct !DILexicalBlock(scope: !4465, file: !7, line: 1743, column: 9)
!4501 = !DILocation(line: 1743, column: 9, scope: !4500, atomGroup: 7, atomRank: 1)
!4502 = !DILocation(line: 1744, column: 15, scope: !4503, atomGroup: 8, atomRank: 1)
!4503 = distinct !DILexicalBlock(scope: !4500, file: !7, line: 1743, column: 12)
!4504 = !DILocation(line: 1745, column: 5, scope: !4503)
!4505 = !DILocation(line: 1746, column: 11, scope: !4465, atomGroup: 9, atomRank: 2)
!4506 = !DILocation(line: 1747, column: 9, scope: !4507, atomGroup: 10, atomRank: 2)
!4507 = distinct !DILexicalBlock(scope: !4465, file: !7, line: 1747, column: 9)
!4508 = !DILocation(line: 1747, column: 9, scope: !4507, atomGroup: 10, atomRank: 1)
!4509 = !DILocation(line: 1748, column: 15, scope: !4510, atomGroup: 11, atomRank: 1)
!4510 = distinct !DILexicalBlock(scope: !4507, file: !7, line: 1747, column: 12)
!4511 = !DILocation(line: 1749, column: 5, scope: !4510)
!4512 = !DILocation(line: 1750, column: 11, scope: !4513)
!4513 = distinct !DILexicalBlock(scope: !4465, file: !7, line: 1750, column: 9)
!4514 = !DILocation(line: 1750, column: 11, scope: !4513, atomGroup: 12, atomRank: 2)
!4515 = !DILocation(line: 1750, column: 11, scope: !4513, atomGroup: 12, atomRank: 1)
!4516 = !DILocation(line: 1751, column: 13, scope: !4517, atomGroup: 13, atomRank: 1)
!4517 = distinct !DILexicalBlock(scope: !4518, file: !7, line: 1751, column: 13)
!4518 = distinct !DILexicalBlock(scope: !4513, file: !7, line: 1750, column: 22)
!4519 = !DILocation(line: 1752, column: 19, scope: !4520, atomGroup: 14, atomRank: 1)
!4520 = distinct !DILexicalBlock(scope: !4517, file: !7, line: 1751, column: 16)
!4521 = !DILocation(line: 1753, column: 9, scope: !4520)
!4522 = !DILocation(line: 1754, column: 13, scope: !4523, atomGroup: 15, atomRank: 1)
!4523 = distinct !DILexicalBlock(scope: !4518, file: !7, line: 1754, column: 13)
!4524 = !DILocation(line: 1755, column: 19, scope: !4525, atomGroup: 16, atomRank: 1)
!4525 = distinct !DILexicalBlock(scope: !4523, file: !7, line: 1754, column: 16)
!4526 = !DILocation(line: 1756, column: 9, scope: !4525)
!4527 = !DILocation(line: 1759, column: 1, scope: !4465, atomGroup: 18, atomRank: 1)
!4528 = distinct !DISubprogram(name: "EftShot_SetHeldFlagA8", scope: !7, file: !7, line: 1762, type: !4529, scopeLine: 1762, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4531, keyInstructions: true)
!4529 = !DISubroutineType(types: !4530)
!4530 = !{null, !67}
!4531 = !{!4532}
!4532 = !DILocalVariable(name: "objId", arg: 1, scope: !4528, file: !7, line: 1762, type: !67)
!4533 = !DILocation(line: 0, scope: !4528)
!4534 = !DILocation(line: 1763, column: 5, scope: !4528)
!4535 = !DILocation(line: 1764, column: 1, scope: !4528, atomGroup: 1, atomRank: 1)
!4536 = !DISubprogram(name: "BtlCharApi_SetHeldFlagA8", scope: !7, file: !7, line: 131, type: !4529, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4537 = distinct !DISubprogram(name: "EftShot_SetHeldFlagA9", scope: !7, file: !7, line: 1767, type: !4529, scopeLine: 1767, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4538, keyInstructions: true)
!4538 = !{!4539}
!4539 = !DILocalVariable(name: "objId", arg: 1, scope: !4537, file: !7, line: 1767, type: !67)
!4540 = !DILocation(line: 0, scope: !4537)
!4541 = !DILocation(line: 1768, column: 5, scope: !4537)
!4542 = !DILocation(line: 1769, column: 1, scope: !4537, atomGroup: 1, atomRank: 1)
!4543 = !DISubprogram(name: "BtlCharApi_SetHeldFlagA9", scope: !7, file: !7, line: 132, type: !4529, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4544 = distinct !DISubprogram(name: "EftShot_Request", scope: !7, file: !7, line: 1772, type: !1653, scopeLine: 1772, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4545, keyInstructions: true)
!4545 = !{!4546}
!4546 = !DILocalVariable(name: "req", arg: 1, scope: !4544, file: !7, line: 1772, type: !71)
!4547 = !DILocation(line: 0, scope: !4544)
!4548 = !DILocation(line: 1773, column: 5, scope: !4544)
!4549 = !DILocation(line: 1774, column: 1, scope: !4544, atomGroup: 1, atomRank: 1)
!4550 = !DISubprogram(name: "EftShot_Start", scope: !7, file: !7, line: 117, type: !1653, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4551 = distinct !DISubprogram(name: "EftShot_Nop", scope: !7, file: !7, line: 1777, type: !989, scopeLine: 1777, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!4552 = !DILocation(line: 1778, column: 1, scope: !4551, atomGroup: 1, atomRank: 1)
!4553 = distinct !DISubprogram(name: "EftShot_SetCurSlot", scope: !7, file: !7, line: 1781, type: !4554, scopeLine: 1781, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4556, keyInstructions: true)
!4554 = !DISubroutineType(types: !4555)
!4555 = !{null, !67, !67}
!4556 = !{!4557, !4558, !4559}
!4557 = !DILocalVariable(name: "chr", arg: 1, scope: !4553, file: !7, line: 1781, type: !67)
!4558 = !DILocalVariable(name: "slot", arg: 2, scope: !4553, file: !7, line: 1781, type: !67)
!4559 = !DILocalVariable(name: "c", scope: !4553, file: !7, line: 1782, type: !4338)
!4560 = !DILocation(line: 0, scope: !4553)
!4561 = !DILocation(line: 1782, column: 39, scope: !4553)
!4562 = !DILocation(line: 1782, column: 49, scope: !4553)
!4563 = !DILocation(line: 1782, column: 39, scope: !4553, atomGroup: 1, atomRank: 2)
!4564 = !DILocation(line: 1784, column: 8, scope: !4553)
!4565 = !DILocation(line: 1784, column: 16, scope: !4553, atomGroup: 2, atomRank: 1)
!4566 = !DILocation(line: 1785, column: 1, scope: !4553, atomGroup: 3, atomRank: 1)
!4567 = distinct !DISubprogram(name: "EftShot_PlayFireSound", scope: !7, file: !7, line: 1796, type: !4568, scopeLine: 1796, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4571, keyInstructions: true)
!4568 = !DISubroutineType(types: !4569)
!4569 = !{null, !67, !4570}
!4570 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !337, size: 64)
!4571 = !{!4572, !4573, !4574}
!4572 = !DILocalVariable(name: "objId", arg: 1, scope: !4567, file: !7, line: 1796, type: !67)
!4573 = !DILocalVariable(name: "slot", arg: 2, scope: !4567, file: !7, line: 1796, type: !4570)
!4574 = !DILocalVariable(name: "snd", scope: !4567, file: !7, line: 1797, type: !67)
!4575 = !DILocation(line: 0, scope: !4567)
!4576 = !DILocation(line: 1799, column: 15, scope: !4577)
!4577 = distinct !DILexicalBlock(scope: !4567, file: !7, line: 1799, column: 9)
!4578 = !DILocation(line: 1799, column: 20, scope: !4577)
!4579 = !DILocation(line: 1799, column: 25, scope: !4577, atomGroup: 2, atomRank: 2)
!4580 = !DILocation(line: 1799, column: 25, scope: !4577, atomGroup: 2, atomRank: 1)
!4581 = !DILocation(line: 0, scope: !4288, inlinedAt: !4582)
!4582 = distinct !DILocation(line: 1800, column: 13, scope: !4583)
!4583 = distinct !DILexicalBlock(scope: !4584, file: !7, line: 1800, column: 13)
!4584 = distinct !DILexicalBlock(scope: !4577, file: !7, line: 1799, column: 31)
!4585 = !DILocation(line: 1660, column: 13, scope: !4288, inlinedAt: !4582)
!4586 = !DILocation(line: 1800, column: 13, scope: !4583, atomGroup: 3, atomRank: 2)
!4587 = !DILocation(line: 1800, column: 13, scope: !4583, atomGroup: 3, atomRank: 1)
!4588 = !DILocation(line: 1801, column: 23, scope: !4589)
!4589 = distinct !DILexicalBlock(scope: !4590, file: !7, line: 1801, column: 17)
!4590 = distinct !DILexicalBlock(scope: !4583, file: !7, line: 1800, column: 41)
!4591 = !DILocation(line: 1801, column: 28, scope: !4589)
!4592 = !DILocation(line: 1801, column: 31, scope: !4589, atomGroup: 4, atomRank: 2)
!4593 = !DILocation(line: 1801, column: 31, scope: !4589, atomGroup: 4, atomRank: 1)
!4594 = !DILocation(line: 0, scope: !4288, inlinedAt: !4595)
!4595 = distinct !DILocation(line: 1805, column: 13, scope: !4596)
!4596 = distinct !DILexicalBlock(scope: !4584, file: !7, line: 1805, column: 13)
!4597 = !DILocation(line: 1660, column: 13, scope: !4288, inlinedAt: !4595)
!4598 = !DILocation(line: 1808, column: 13, scope: !4599)
!4599 = distinct !DILexicalBlock(scope: !4584, file: !7, line: 1808, column: 13)
!4600 = !DILocation(line: 1808, column: 13, scope: !4599, atomGroup: 8, atomRank: 2)
!4601 = !DILocation(line: 1808, column: 13, scope: !4599, atomGroup: 8, atomRank: 1)
!4602 = !DILocation(line: 1805, column: 13, scope: !4596, atomGroup: 6, atomRank: 2)
!4603 = !DILocation(line: 1805, column: 13, scope: !4596, atomGroup: 6, atomRank: 1)
!4604 = !DILocation(line: 1812, column: 13, scope: !4605, atomGroup: 10, atomRank: 2)
!4605 = distinct !DILexicalBlock(scope: !4567, file: !7, line: 1812, column: 9)
!4606 = !DILocation(line: 1812, column: 13, scope: !4605, atomGroup: 10, atomRank: 1)
!4607 = !DILocation(line: 1813, column: 9, scope: !4608)
!4608 = distinct !DILexicalBlock(scope: !4605, file: !7, line: 1812, column: 19)
!4609 = !DILocation(line: 1814, column: 5, scope: !4608)
!4610 = !DILocation(line: 1815, column: 1, scope: !4567, atomGroup: 11, atomRank: 1)
!4611 = !DISubprogram(name: "BtlCharApi_PlayTechniqueSound", scope: !7, file: !7, line: 133, type: !4612, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4612 = !DISubroutineType(types: !4613)
!4613 = !{!67, !67, !11}
!4614 = distinct !DISubprogram(name: "EftShotMgr_Init", scope: !7, file: !7, line: 1819, type: !891, scopeLine: 1819, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4615, keyInstructions: true)
!4615 = !{!4616, !4617, !4618, !4619, !4620, !4622, !4623, !4625, !4626}
!4616 = !DILocalVariable(name: "task", arg: 1, scope: !4614, file: !7, line: 1819, type: !893)
!4617 = !DILocalVariable(name: "arg", scope: !4614, file: !7, line: 1820, type: !285)
!4618 = !DILocalVariable(name: "size", scope: !4614, file: !7, line: 1821, type: !67)
!4619 = !DILocalVariable(name: "c", scope: !4614, file: !7, line: 1822, type: !4338)
!4620 = !DILocalVariable(name: "__r2l58", scope: !4621, file: !7, line: 1825, type: !19)
!4621 = distinct !DILexicalBlock(scope: !4614, file: !7, line: 1825, column: 17)
!4622 = !DILocalVariable(name: "__r2l59", scope: !4621, file: !7, line: 1825, type: !67)
!4623 = !DILocalVariable(name: "__r2l60", scope: !4624, file: !7, line: 1829, type: !67)
!4624 = distinct !DILexicalBlock(scope: !4614, file: !7, line: 1829, column: 22)
!4625 = !DILocalVariable(name: "__r2l61", scope: !4624, file: !7, line: 1829, type: !67)
!4626 = !DILocalVariable(name: "n", scope: !4627, file: !7, line: 1844, type: !67)
!4627 = distinct !DILexicalBlock(scope: !4614, file: !7, line: 1840, column: 5)
!4628 = distinct !DIAssignID()
!4629 = !DILocation(line: 0, scope: !4614)
!4630 = distinct !DIAssignID()
!4631 = !DILocation(line: 0, scope: !4627)
!4632 = !DILocation(line: 1820, column: 5, scope: !4614)
!4633 = !DILocation(line: 1824, column: 5, scope: !4614)
!4634 = !DILocation(line: 0, scope: !4621)
!4635 = !DILocation(line: 1825, column: 86, scope: !4621, atomGroup: 3, atomRank: 2)
!4636 = !DILocation(line: 1825, column: 109, scope: !4621, atomGroup: 1, atomRank: 2)
!4637 = !DILocation(line: 1825, column: 16, scope: !4614, atomGroup: 1, atomRank: 2)
!4638 = !DILocation(line: 1825, column: 14, scope: !4614, atomGroup: 1, atomRank: 1)
!4639 = !DILocation(line: 1826, column: 5, scope: !4614)
!4640 = !DILocation(line: 1827, column: 23, scope: !4614, atomGroup: 4, atomRank: 2)
!4641 = !DILocation(line: 1827, column: 5, scope: !4614)
!4642 = !DILocation(line: 1827, column: 15, scope: !4614)
!4643 = !DILocation(line: 1827, column: 21, scope: !4614, atomGroup: 4, atomRank: 1)
!4644 = !DILocation(line: 1828, column: 12, scope: !4614)
!4645 = !DILocation(line: 1828, column: 22, scope: !4614)
!4646 = !DILocation(line: 1828, column: 28, scope: !4614, atomGroup: 5, atomRank: 3)
!4647 = !DILocation(line: 0, scope: !4624)
!4648 = !DILocation(line: 1829, column: 77, scope: !4624, atomGroup: 8, atomRank: 2)
!4649 = !DILocation(line: 1829, column: 100, scope: !4624, atomGroup: 6, atomRank: 2)
!4650 = !DILocation(line: 1829, column: 21, scope: !4614, atomGroup: 6, atomRank: 2)
!4651 = !DILocation(line: 1829, column: 5, scope: !4614)
!4652 = !DILocation(line: 1829, column: 15, scope: !4614)
!4653 = !DILocation(line: 1829, column: 19, scope: !4614, atomGroup: 6, atomRank: 1)
!4654 = !DILocation(line: 1830, column: 12, scope: !4614)
!4655 = !DILocation(line: 1830, column: 22, scope: !4614)
!4656 = !DILocation(line: 1830, column: 5, scope: !4614)
!4657 = !DILocation(line: 1831, column: 52, scope: !4614)
!4658 = !DILocation(line: 1831, column: 62, scope: !4614)
!4659 = !DILocation(line: 1831, column: 68, scope: !4614)
!4660 = !DILocation(line: 1831, column: 22, scope: !4614, atomGroup: 9, atomRank: 3)
!4661 = !DILocation(line: 1831, column: 22, scope: !4614, atomGroup: 9, atomRank: 2)
!4662 = !DILocation(line: 1831, column: 5, scope: !4614)
!4663 = !DILocation(line: 1831, column: 20, scope: !4614, atomGroup: 9, atomRank: 1)
!4664 = !DILocation(line: 1832, column: 25, scope: !4614)
!4665 = !DILocation(line: 1832, column: 35, scope: !4614)
!4666 = !DILocation(line: 1832, column: 5, scope: !4614)
!4667 = !DILocation(line: 1833, column: 12, scope: !4614, atomGroup: 10, atomRank: 1)
!4668 = distinct !DIAssignID()
!4669 = !DILocation(line: 1834, column: 5, scope: !4614)
!4670 = !DILocation(line: 1834, column: 12, scope: !4614, atomGroup: 11, atomRank: 1)
!4671 = distinct !DIAssignID()
!4672 = !DILocation(line: 1835, column: 9, scope: !4614)
!4673 = !DILocation(line: 1835, column: 19, scope: !4614)
!4674 = !DILocation(line: 1835, column: 19, scope: !4614, atomGroup: 12, atomRank: 2)
!4675 = !DILocation(line: 1836, column: 45, scope: !4614)
!4676 = !DILocation(line: 1836, column: 35, scope: !4614)
!4677 = !DILocation(line: 1836, column: 15, scope: !4614, atomGroup: 13, atomRank: 3)
!4678 = !DILocation(line: 1836, column: 15, scope: !4614, atomGroup: 13, atomRank: 2)
!4679 = !DILocation(line: 1836, column: 8, scope: !4614)
!4680 = !DILocation(line: 1836, column: 13, scope: !4614, atomGroup: 13, atomRank: 1)
!4681 = !DILocation(line: 1837, column: 9, scope: !4614)
!4682 = !DILocation(line: 1837, column: 19, scope: !4614)
!4683 = !DILocation(line: 1838, column: 45, scope: !4614)
!4684 = !DILocation(line: 1838, column: 35, scope: !4614)
!4685 = !DILocation(line: 1838, column: 15, scope: !4614, atomGroup: 15, atomRank: 3)
!4686 = !DILocation(line: 1838, column: 15, scope: !4614, atomGroup: 15, atomRank: 2)
!4687 = !DILocation(line: 1838, column: 8, scope: !4614)
!4688 = !DILocation(line: 1838, column: 13, scope: !4614, atomGroup: 15, atomRank: 1)
!4689 = !DILocation(line: 1844, column: 9, scope: !4627)
!4690 = distinct !DIAssignID()
!4691 = !DILocation(line: 1846, scope: !4627, atomGroup: 352, atomRank: 1)
!4692 = !DILocation(line: 1846, column: 25, scope: !4693)
!4693 = distinct !DILexicalBlock(scope: !4627, file: !7, line: 1846, column: 9)
!4694 = !DILocation(line: 1846, column: 35, scope: !4693)
!4695 = !DILocation(line: 1846, column: 23, scope: !4693, atomGroup: 353, atomRank: 1)
!4696 = !DILocation(line: 1846, column: 9, scope: !4627, atomGroup: 354, atomRank: 1)
!4697 = !DILocation(line: 1847, column: 27, scope: !4698)
!4698 = distinct !DILexicalBlock(scope: !4693, file: !7, line: 1846, column: 47)
!4699 = !DILocation(line: 1847, column: 31, scope: !4698, atomGroup: 19, atomRank: 2)
!4700 = !DILocation(line: 1848, column: 53, scope: !4698)
!4701 = !DILocation(line: 1848, column: 43, scope: !4698)
!4702 = !DILocation(line: 1848, column: 23, scope: !4698, atomGroup: 20, atomRank: 3)
!4703 = !DILocation(line: 1848, column: 23, scope: !4698, atomGroup: 20, atomRank: 2)
!4704 = !DILocation(line: 1848, column: 16, scope: !4698)
!4705 = !DILocation(line: 1848, column: 21, scope: !4698, atomGroup: 20, atomRank: 1)
!4706 = !DILocation(line: 1846, column: 43, scope: !4693)
!4707 = !DILocation(line: 1846, column: 43, scope: !4693, atomGroup: 21, atomRank: 2)
!4708 = !DILocation(line: 1846, scope: !4627, atomGroup: 16, atomRank: 1)
!4709 = !DILocation(line: 1846, column: 23, scope: !4693, atomGroup: 17, atomRank: 1)
!4710 = !DILocation(line: 1846, column: 9, scope: !4627, atomGroup: 18, atomRank: 1)
!4711 = distinct !{!4711, !4712, !4713}
!4712 = !DILocation(line: 1846, column: 9, scope: !4627)
!4713 = !DILocation(line: 1849, column: 9, scope: !4627)
!4714 = !DILocation(line: 1850, column: 5, scope: !4614)
!4715 = !DILocation(line: 1852, column: 1, scope: !4614)
!4716 = !DILocation(line: 1852, column: 1, scope: !4614, atomGroup: 23, atomRank: 1)
!4717 = !DISubprogram(name: "BtlPool_SetCurrent", scope: !963, file: !963, line: 48, type: !4529, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4718 = !DISubprogram(name: "BtlScene_GetCharCount", scope: !7, file: !7, line: 82, type: !612, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4719 = distinct !DISubprogram(name: "EftShotMgr_Term", scope: !7, file: !7, line: 1855, type: !989, scopeLine: 1855, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4720, keyInstructions: true)
!4720 = !{!4721, !4723, !4724, !4733, !4734}
!4721 = !DILocalVariable(name: "__r2l62", scope: !4722, file: !7, line: 1857, type: !4338)
!4722 = distinct !DILexicalBlock(scope: !4719, file: !7, line: 1857, column: 6)
!4723 = !DILocalVariable(name: "__r2l63", scope: !4722, file: !7, line: 1857, type: !67)
!4724 = !DILocalVariable(name: "__r2l64", scope: !4725, file: !7, line: 1858, type: !4726)
!4725 = distinct !DILexicalBlock(scope: !4719, file: !7, line: 1858, column: 6)
!4726 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4727, size: 32)
!4727 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftShotMgr", file: !99, line: 279, baseType: !4728)
!4728 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftShotMgr", file: !99, line: 275, size: 96, elements: !4729)
!4729 = !{!4730, !4731, !4732}
!4730 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !4728, file: !99, line: 276, baseType: !96, size: 32)
!4731 = !DIDerivedType(tag: DW_TAG_member, name: "chr", scope: !4728, file: !99, line: 277, baseType: !4338, size: 32, offset: 32)
!4732 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !4728, file: !99, line: 278, baseType: !67, size: 32, offset: 64)
!4733 = !DILocalVariable(name: "__r2l65", scope: !4725, file: !7, line: 1858, type: !67)
!4734 = !DILocalVariable(name: "k", scope: !4735, file: !7, line: 1865, type: !67)
!4735 = distinct !DILexicalBlock(scope: !4719, file: !7, line: 1864, column: 5)
!4736 = !DILocation(line: 1856, column: 5, scope: !4719)
!4737 = !DILocation(line: 1857, column: 31, scope: !4722)
!4738 = !DILocation(line: 1857, column: 41, scope: !4722)
!4739 = !DILocation(line: 1857, column: 41, scope: !4722, atomGroup: 1, atomRank: 2)
!4740 = !DILocation(line: 0, scope: !4722)
!4741 = !DILocation(line: 1857, column: 70, scope: !4722, atomGroup: 2, atomRank: 2)
!4742 = !DILocation(line: 1857, column: 115, scope: !4722)
!4743 = !DILocation(line: 1857, column: 93, scope: !4722)
!4744 = !DILocation(line: 1858, column: 31, scope: !4725, atomGroup: 3, atomRank: 2)
!4745 = !DILocation(line: 0, scope: !4725)
!4746 = !DILocation(line: 1858, column: 65, scope: !4725, atomGroup: 4, atomRank: 2)
!4747 = !DILocation(line: 1858, column: 110, scope: !4725)
!4748 = !DILocation(line: 1858, column: 88, scope: !4725)
!4749 = !DILocation(line: 1859, column: 14, scope: !4719, atomGroup: 5, atomRank: 1)
!4750 = !DILocation(line: 1860, column: 5, scope: !4719)
!4751 = !DILocation(line: 1861, column: 5, scope: !4719)
!4752 = !DILocation(line: 1862, column: 5, scope: !4719)
!4753 = !DILocation(line: 0, scope: !4735)
!4754 = !DILocation(line: 1868, column: 13, scope: !4755)
!4755 = distinct !DILexicalBlock(scope: !4756, file: !7, line: 1867, column: 44)
!4756 = distinct !DILexicalBlock(scope: !4735, file: !7, line: 1867, column: 9)
!4757 = !DILocation(line: 1872, column: 1, scope: !4719, atomGroup: 11, atomRank: 1)
!4758 = !DISubprogram(name: "BtlPool_Reset", scope: !963, file: !963, line: 47, type: !4529, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4759 = distinct !DISubprogram(name: "EftShotMgr_Update", scope: !7, file: !7, line: 1875, type: !989, scopeLine: 1875, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!4760 = !DILocation(line: 1876, column: 1, scope: !4759, atomGroup: 1, atomRank: 1)
!4761 = distinct !DISubprogram(name: "EftShotChar_Init", scope: !7, file: !7, line: 1880, type: !3949, scopeLine: 1880, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4762, keyInstructions: true)
!4762 = !{!4763, !4764, !4765, !4766, !4767, !4772, !4773}
!4763 = !DILocalVariable(name: "task", arg: 1, scope: !4761, file: !7, line: 1880, type: !893)
!4764 = !DILocalVariable(name: "arg", arg: 2, scope: !4761, file: !7, line: 1880, type: !908)
!4765 = !DILocalVariable(name: "chr", scope: !4761, file: !7, line: 1881, type: !4338)
!4766 = !DILocalVariable(name: "i", scope: !4761, file: !7, line: 1882, type: !67)
!4767 = !DILocalVariable(name: "__r2l66", scope: !4768, file: !7, line: 1889, type: !71)
!4768 = distinct !DILexicalBlock(scope: !4769, file: !7, line: 1889, column: 14)
!4769 = distinct !DILexicalBlock(scope: !4770, file: !7, line: 1889, column: 13)
!4770 = distinct !DILexicalBlock(scope: !4771, file: !7, line: 1888, column: 29)
!4771 = distinct !DILexicalBlock(scope: !4761, file: !7, line: 1888, column: 5)
!4772 = !DILocalVariable(name: "__r2l67", scope: !4768, file: !7, line: 1889, type: !67)
!4773 = !DILocalVariable(name: "__r2l68", scope: !4768, file: !7, line: 1889, type: !67)
!4774 = !DILocation(line: 0, scope: !4761)
!4775 = !DILocation(line: 1884, column: 12, scope: !4761)
!4776 = !DILocation(line: 1884, column: 22, scope: !4761)
!4777 = !DILocation(line: 1884, column: 26, scope: !4761)
!4778 = !DILocation(line: 1884, column: 12, scope: !4761, atomGroup: 1, atomRank: 2)
!4779 = !DILocation(line: 1885, column: 17, scope: !4761, atomGroup: 2, atomRank: 2)
!4780 = !DILocation(line: 1885, column: 11, scope: !4761)
!4781 = !DILocation(line: 1885, column: 15, scope: !4761, atomGroup: 2, atomRank: 1)
!4782 = !DILocation(line: 1886, column: 25, scope: !4761)
!4783 = !DILocalVariable(name: "chr", arg: 1, scope: !4784, file: !7, line: 1915, type: !67)
!4784 = distinct !DISubprogram(name: "EftShot_SetCharPool", scope: !7, file: !7, line: 1915, type: !4529, scopeLine: 1915, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4785, keyInstructions: true)
!4785 = !{!4783, !4786}
!4786 = !DILocalVariable(name: "pool", scope: !4784, file: !7, line: 1916, type: !67)
!4787 = !DILocation(line: 0, scope: !4784, inlinedAt: !4788)
!4788 = distinct !DILocation(line: 1886, column: 5, scope: !4761)
!4789 = !DILocation(line: 1918, column: 13, scope: !4790, inlinedAt: !4788, atomGroup: 1, atomRank: 2)
!4790 = distinct !DILexicalBlock(scope: !4784, file: !7, line: 1918, column: 9)
!4791 = !DILocation(line: 1924, column: 13, scope: !4792, inlinedAt: !4788, atomGroup: 4, atomRank: 2)
!4792 = distinct !DILexicalBlock(scope: !4784, file: !7, line: 1924, column: 9)
!4793 = !DILocation(line: 1924, column: 13, scope: !4792, inlinedAt: !4788, atomGroup: 4, atomRank: 1)
!4794 = !DILocation(line: 1928, column: 5, scope: !4784, inlinedAt: !4788)
!4795 = !DILocation(line: 1887, column: 17, scope: !4761, atomGroup: 3, atomRank: 3)
!4796 = !DILocation(line: 1887, column: 17, scope: !4761, atomGroup: 3, atomRank: 2)
!4797 = !DILocation(line: 1887, column: 10, scope: !4761)
!4798 = !DILocation(line: 1887, column: 15, scope: !4761, atomGroup: 3, atomRank: 1)
!4799 = !DILocation(line: 1888, column: 5, scope: !4761, atomGroup: 397, atomRank: 1)
!4800 = !DILocation(line: 1889, column: 59, scope: !4768)
!4801 = !DILocation(line: 1889, column: 39, scope: !4768, atomGroup: 7, atomRank: 2)
!4802 = !DILocation(line: 0, scope: !4768)
!4803 = !DILocation(line: 1889, column: 120, scope: !4768, atomGroup: 9, atomRank: 2)
!4804 = !DILocalVariable(name: "chr", arg: 1, scope: !4805, file: !7, line: 1950, type: !67)
!4805 = distinct !DISubprogram(name: "EftShot_InitSlot", scope: !7, file: !7, line: 1950, type: !4806, scopeLine: 1950, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4808, keyInstructions: true)
!4806 = !DISubroutineType(types: !4807)
!4807 = !{!67, !67, !67, !71}
!4808 = !{!4804, !4809, !4810, !4811, !4812, !4813}
!4809 = !DILocalVariable(name: "slot", arg: 2, scope: !4805, file: !7, line: 1950, type: !67)
!4810 = !DILocalVariable(name: "pack", arg: 3, scope: !4805, file: !7, line: 1950, type: !71)
!4811 = !DILocalVariable(name: "c", scope: !4805, file: !7, line: 1951, type: !4338)
!4812 = !DILocalVariable(name: "s", scope: !4805, file: !7, line: 1952, type: !336)
!4813 = !DILocalVariable(name: "def", scope: !4805, file: !7, line: 1953, type: !347)
!4814 = !DILocation(line: 0, scope: !4805, inlinedAt: !4815)
!4815 = distinct !DILocation(line: 1889, column: 127, scope: !4768)
!4816 = !DILocation(line: 1951, column: 39, scope: !4805, inlinedAt: !4815)
!4817 = !DILocation(line: 1951, column: 49, scope: !4805, inlinedAt: !4815)
!4818 = !DILocation(line: 1951, column: 39, scope: !4805, inlinedAt: !4815, atomGroup: 1, atomRank: 2)
!4819 = !DILocation(line: 1952, column: 39, scope: !4805, inlinedAt: !4815, atomGroup: 2, atomRank: 2)
!4820 = !DILocation(line: 1955, column: 12, scope: !4805, inlinedAt: !4815)
!4821 = !DILocation(line: 1955, column: 5, scope: !4805, inlinedAt: !4815)
!4822 = !DILocation(line: 1956, column: 14, scope: !4823, inlinedAt: !4815, atomGroup: 3, atomRank: 2)
!4823 = distinct !DILexicalBlock(scope: !4805, file: !7, line: 1956, column: 9)
!4824 = !DILocation(line: 1956, column: 14, scope: !4823, inlinedAt: !4815, atomGroup: 3, atomRank: 1)
!4825 = !DILocation(line: 1962, column: 15, scope: !4805, inlinedAt: !4815, atomGroup: 7, atomRank: 2)
!4826 = !DILocation(line: 1962, column: 8, scope: !4805, inlinedAt: !4815)
!4827 = !DILocation(line: 1962, column: 13, scope: !4805, inlinedAt: !4815, atomGroup: 7, atomRank: 1)
!4828 = !DILocation(line: 1890, column: 36, scope: !4829)
!4829 = distinct !DILexicalBlock(scope: !4769, file: !7, line: 1889, column: 176)
!4830 = !DILocation(line: 1890, column: 13, scope: !4829)
!4831 = !DILocation(line: 1891, column: 9, scope: !4829)
!4832 = !DILocation(line: 1889, column: 13, scope: !4769, atomGroup: 10, atomRank: 1)
!4833 = !DILocation(line: 1888, column: 25, scope: !4771, atomGroup: 11, atomRank: 2)
!4834 = !DILocation(line: 1888, column: 19, scope: !4771, atomGroup: 5, atomRank: 1)
!4835 = !DILocation(line: 1888, column: 5, scope: !4761, atomGroup: 6, atomRank: 1)
!4836 = distinct !{!4836, !4837, !4838}
!4837 = !DILocation(line: 1888, column: 5, scope: !4761)
!4838 = !DILocation(line: 1892, column: 5, scope: !4761)
!4839 = !DILocation(line: 1893, column: 1, scope: !4761, atomGroup: 13, atomRank: 1)
!4840 = !DILocation(line: 0, scope: !4784)
!4841 = !DILocation(line: 1918, column: 13, scope: !4790, atomGroup: 1, atomRank: 2)
!4842 = !DILocation(line: 1924, column: 13, scope: !4792, atomGroup: 4, atomRank: 2)
!4843 = !DILocation(line: 1924, column: 13, scope: !4792, atomGroup: 4, atomRank: 1)
!4844 = !DILocation(line: 1928, column: 5, scope: !4784)
!4845 = !DILocation(line: 1929, column: 1, scope: !4784, atomGroup: 6, atomRank: 1)
!4846 = !DISubprogram(name: "EftShot_GetCharPack", scope: !7, file: !7, line: 114, type: !968, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4847 = !DILocation(line: 0, scope: !4805)
!4848 = !DILocation(line: 1951, column: 39, scope: !4805)
!4849 = !DILocation(line: 1951, column: 49, scope: !4805)
!4850 = !DILocation(line: 1951, column: 39, scope: !4805, atomGroup: 1, atomRank: 2)
!4851 = !DILocation(line: 1952, column: 39, scope: !4805, atomGroup: 2, atomRank: 2)
!4852 = !DILocation(line: 1955, column: 12, scope: !4805)
!4853 = !DILocation(line: 1955, column: 5, scope: !4805)
!4854 = !DILocation(line: 1956, column: 14, scope: !4823, atomGroup: 3, atomRank: 2)
!4855 = !DILocation(line: 1956, column: 14, scope: !4823, atomGroup: 3, atomRank: 1)
!4856 = !DILocation(line: 1962, column: 15, scope: !4805, atomGroup: 7, atomRank: 2)
!4857 = !DILocation(line: 1962, column: 8, scope: !4805)
!4858 = !DILocation(line: 1962, column: 13, scope: !4805, atomGroup: 7, atomRank: 1)
!4859 = !DILocation(line: 1965, column: 5, scope: !4805, atomGroup: 9, atomRank: 1)
!4860 = !DILocation(line: 1966, column: 1, scope: !4805, atomGroup: 10, atomRank: 1)
!4861 = !DISubprogram(name: "EftShot_CreateSlotTask", scope: !7, file: !7, line: 116, type: !4554, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4862 = distinct !DISubprogram(name: "EftShotChar_Term", scope: !7, file: !7, line: 1896, type: !891, scopeLine: 1896, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4863, keyInstructions: true)
!4863 = !{!4864}
!4864 = !DILocalVariable(name: "task", arg: 1, scope: !4862, file: !7, line: 1896, type: !893)
!4865 = !DILocation(line: 0, scope: !4862)
!4866 = !DILocation(line: 1897, column: 33, scope: !4862)
!4867 = !DILocation(line: 1897, column: 27, scope: !4862)
!4868 = !DILocalVariable(name: "chr", arg: 1, scope: !4869, file: !7, line: 1932, type: !67)
!4869 = distinct !DISubprogram(name: "EftShot_ResetCharPool", scope: !7, file: !7, line: 1932, type: !4529, scopeLine: 1932, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4870, keyInstructions: true)
!4870 = !{!4868, !4871}
!4871 = !DILocalVariable(name: "pool", scope: !4869, file: !7, line: 1933, type: !67)
!4872 = !DILocation(line: 0, scope: !4869, inlinedAt: !4873)
!4873 = distinct !DILocation(line: 1897, column: 5, scope: !4862)
!4874 = !DILocation(line: 1935, column: 13, scope: !4875, inlinedAt: !4873, atomGroup: 1, atomRank: 2)
!4875 = distinct !DILexicalBlock(scope: !4869, file: !7, line: 1935, column: 9)
!4876 = !DILocation(line: 1941, column: 13, scope: !4877, inlinedAt: !4873, atomGroup: 4, atomRank: 2)
!4877 = distinct !DILexicalBlock(scope: !4869, file: !7, line: 1941, column: 9)
!4878 = !DILocation(line: 1941, column: 13, scope: !4877, inlinedAt: !4873, atomGroup: 4, atomRank: 1)
!4879 = !DILocation(line: 1945, column: 5, scope: !4869, inlinedAt: !4873)
!4880 = !DILocation(line: 1898, column: 1, scope: !4862, atomGroup: 1, atomRank: 1)
!4881 = !DILocation(line: 0, scope: !4869)
!4882 = !DILocation(line: 1935, column: 13, scope: !4875, atomGroup: 1, atomRank: 2)
!4883 = !DILocation(line: 1941, column: 13, scope: !4877, atomGroup: 4, atomRank: 2)
!4884 = !DILocation(line: 1941, column: 13, scope: !4877, atomGroup: 4, atomRank: 1)
!4885 = !DILocation(line: 1945, column: 5, scope: !4869)
!4886 = !DILocation(line: 1946, column: 1, scope: !4869, atomGroup: 6, atomRank: 1)
!4887 = distinct !DISubprogram(name: "EftShotChar_Update", scope: !7, file: !7, line: 1902, type: !989, scopeLine: 1902, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4888, keyInstructions: true)
!4888 = !{!4889, !4890}
!4889 = !DILocalVariable(name: "chr", scope: !4887, file: !7, line: 1903, type: !4338)
!4890 = !DILocalVariable(name: "i", scope: !4887, file: !7, line: 1904, type: !67)
!4891 = !DILocation(line: 0, scope: !4887)
!4892 = !DILocation(line: 1906, column: 21, scope: !4893)
!4893 = distinct !DILexicalBlock(scope: !4887, file: !7, line: 1906, column: 5)
!4894 = !DILocation(line: 1906, column: 31, scope: !4893)
!4895 = !DILocation(line: 1906, column: 19, scope: !4893, atomGroup: 398, atomRank: 1)
!4896 = !DILocation(line: 1906, column: 5, scope: !4887, atomGroup: 399, atomRank: 1)
!4897 = !DILocation(line: 1907, column: 26, scope: !4898)
!4898 = distinct !DILexicalBlock(scope: !4893, file: !7, line: 1906, column: 43)
!4899 = !DILocation(line: 1907, column: 16, scope: !4898, atomGroup: 4, atomRank: 2)
!4900 = !DILocation(line: 1908, column: 14, scope: !4901)
!4901 = distinct !DILexicalBlock(scope: !4898, file: !7, line: 1908, column: 13)
!4902 = !DILocation(line: 1908, column: 14, scope: !4901, atomGroup: 5, atomRank: 2)
!4903 = !DILocation(line: 1908, column: 42, scope: !4901, atomGroup: 5, atomRank: 1)
!4904 = !DILocation(line: 1908, column: 46, scope: !4901)
!4905 = !DILocation(line: 1908, column: 46, scope: !4901, atomGroup: 6, atomRank: 2)
!4906 = !DILocation(line: 1908, column: 42, scope: !4901, atomGroup: 6, atomRank: 1)
!4907 = !DILocation(line: 1909, column: 18, scope: !4908)
!4908 = distinct !DILexicalBlock(scope: !4901, file: !7, line: 1908, column: 71)
!4909 = !DILocation(line: 1909, column: 26, scope: !4908, atomGroup: 7, atomRank: 1)
!4910 = !DILocation(line: 1910, column: 9, scope: !4908)
!4911 = !DILocation(line: 1906, column: 39, scope: !4893, atomGroup: 8, atomRank: 2)
!4912 = !DILocation(line: 1906, column: 19, scope: !4893, atomGroup: 2, atomRank: 1)
!4913 = !DILocation(line: 1906, column: 5, scope: !4887, atomGroup: 3, atomRank: 1)
!4914 = distinct !{!4914, !4915, !4916}
!4915 = !DILocation(line: 1906, column: 5, scope: !4887)
!4916 = !DILocation(line: 1911, column: 5, scope: !4887)
!4917 = !DILocation(line: 1912, column: 1, scope: !4887, atomGroup: 10, atomRank: 1)
!4918 = !DISubprogram(name: "BtlCharApi_IsInSkill", scope: !7, file: !7, line: 126, type: !3668, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4919 = !DISubprogram(name: "EftShot_BuildParam", scope: !7, file: !7, line: 115, type: !4920, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4920 = !DISubroutineType(types: !4921)
!4921 = !{null, !67, !67, !4922, !67}
!4922 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !348, size: 64)
!4923 = distinct !DISubprogram(name: "Port_StoryNimbusSmoke", scope: !7, file: !7, line: 1969, type: !4924, scopeLine: 1969, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4928, keyInstructions: true)
!4924 = !DISubroutineType(types: !4925)
!4925 = !{null, !4926, !36, !68}
!4926 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4927, size: 64)
!4927 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !88)
!4928 = !{!4929, !4930, !4931, !4932, !4933, !4934}
!4929 = !DILocalVariable(name: "p", arg: 1, scope: !4923, file: !7, line: 1969, type: !4926)
!4930 = !DILocalVariable(name: "h", arg: 2, scope: !4923, file: !7, line: 1969, type: !36)
!4931 = !DILocalVariable(name: "on", arg: 3, scope: !4923, file: !7, line: 1969, type: !68)
!4932 = !DILocalVariable(name: "a", scope: !4923, file: !7, line: 1969, type: !106)
!4933 = !DILocalVariable(name: "i", scope: !4923, file: !7, line: 1969, type: !68)
!4934 = !DILocalVariable(name: "j", scope: !4923, file: !7, line: 1969, type: !68)
!4935 = distinct !DIAssignID()
!4936 = !DILocation(line: 0, scope: !4923)
!4937 = !DILocation(line: 1969, column: 57, scope: !4923)
!4938 = !DILocation(line: 1969, column: 79, scope: !4923)
!4939 = !DILocation(line: 1970, column: 6, scope: !4940, atomGroup: 2, atomRank: 2)
!4940 = distinct !DILexicalBlock(scope: !4923, file: !7, line: 1970, column: 5)
!4941 = !DILocation(line: 1970, column: 5, scope: !4940, atomGroup: 2, atomRank: 1)
!4942 = !DILocation(line: 1970, column: 30, scope: !4943)
!4943 = distinct !DILexicalBlock(scope: !4944, file: !7, line: 1970, column: 30)
!4944 = distinct !DILexicalBlock(scope: !4945, file: !7, line: 1970, column: 26)
!4945 = distinct !DILexicalBlock(scope: !4946, file: !7, line: 1970, column: 10)
!4946 = distinct !DILexicalBlock(scope: !4940, file: !7, line: 1970, column: 9)
!4947 = !DILocation(line: 1970, column: 30, scope: !4943, atomGroup: 6, atomRank: 2)
!4948 = !DILocation(line: 1970, column: 30, scope: !4943, atomGroup: 6, atomRank: 1)
!4949 = !DILocation(line: 1970, column: 65, scope: !4943)
!4950 = !DILocation(line: 0, scope: !2506, inlinedAt: !4951)
!4951 = distinct !DILocation(line: 1970, column: 51, scope: !4943)
!4952 = !DILocation(line: 944, column: 14, scope: !2511, inlinedAt: !4951, atomGroup: 1, atomRank: 2)
!4953 = !DILocation(line: 944, column: 19, scope: !2511, inlinedAt: !4951, atomGroup: 1, atomRank: 1)
!4954 = !DILocation(line: 944, column: 28, scope: !2511, inlinedAt: !4951)
!4955 = !DILocation(line: 944, column: 22, scope: !2511, inlinedAt: !4951)
!4956 = !DILocation(line: 944, column: 35, scope: !2511, inlinedAt: !4951, atomGroup: 2, atomRank: 2)
!4957 = !DILocation(line: 944, column: 78, scope: !2511, inlinedAt: !4951, atomGroup: 2, atomRank: 1)
!4958 = !DILocation(line: 944, column: 89, scope: !2511, inlinedAt: !4951)
!4959 = !DILocation(line: 944, column: 95, scope: !2511, inlinedAt: !4951)
!4960 = !DILocation(line: 944, column: 95, scope: !2511, inlinedAt: !4951, atomGroup: 3, atomRank: 2)
!4961 = !DILocation(line: 944, column: 78, scope: !2511, inlinedAt: !4951, atomGroup: 3, atomRank: 1)
!4962 = !DILocation(line: 945, column: 44, scope: !2522, inlinedAt: !4951)
!4963 = !DILocation(line: 945, column: 51, scope: !2522, inlinedAt: !4951)
!4964 = !DILocation(line: 945, column: 57, scope: !2522, inlinedAt: !4951)
!4965 = !DILocation(line: 945, column: 57, scope: !2522, inlinedAt: !4951, atomGroup: 4, atomRank: 2)
!4966 = !DILocation(line: 945, column: 57, scope: !2522, inlinedAt: !4951, atomGroup: 4, atomRank: 1)
!4967 = !DILocation(line: 946, column: 5, scope: !2522, inlinedAt: !4951)
!4968 = !DILocation(line: 1970, column: 107, scope: !4944, atomGroup: 7, atomRank: 1)
!4969 = !DILocation(line: 1970, column: 30, scope: !4943, atomGroup: 402, atomRank: 2)
!4970 = !DILocation(line: 1970, column: 30, scope: !4943, atomGroup: 402, atomRank: 1)
!4971 = !DILocation(line: 944, column: 14, scope: !2511, inlinedAt: !4951, atomGroup: 403, atomRank: 2)
!4972 = !DILocation(line: 944, column: 19, scope: !2511, inlinedAt: !4951, atomGroup: 403, atomRank: 1)
!4973 = !DILocation(line: 944, column: 35, scope: !2511, inlinedAt: !4951, atomGroup: 404, atomRank: 2)
!4974 = !DILocation(line: 944, column: 78, scope: !2511, inlinedAt: !4951, atomGroup: 404, atomRank: 1)
!4975 = !DILocation(line: 944, column: 95, scope: !2511, inlinedAt: !4951, atomGroup: 405, atomRank: 2)
!4976 = !DILocation(line: 944, column: 78, scope: !2511, inlinedAt: !4951, atomGroup: 405, atomRank: 1)
!4977 = !DILocation(line: 945, column: 57, scope: !2522, inlinedAt: !4951, atomGroup: 406, atomRank: 2)
!4978 = !DILocation(line: 945, column: 57, scope: !2522, inlinedAt: !4951, atomGroup: 406, atomRank: 1)
!4979 = !DILocation(line: 1970, column: 107, scope: !4944, atomGroup: 407, atomRank: 1)
!4980 = !DILocation(line: 1974, column: 1, scope: !4923)
!4981 = !DILocation(line: 1971, column: 6, scope: !4982, atomGroup: 11, atomRank: 2)
!4982 = distinct !DILexicalBlock(scope: !4923, file: !7, line: 1971, column: 5)
!4983 = !DILocation(line: 1971, column: 5, scope: !4982, atomGroup: 11, atomRank: 1)
!4984 = !DILocation(line: 1972, column: 6, scope: !4985)
!4985 = distinct !DILexicalBlock(scope: !4923, file: !7, line: 1972, column: 5)
!4986 = !DILocation(line: 1972, column: 6, scope: !4985, atomGroup: 13, atomRank: 2)
!4987 = !DILocation(line: 1972, column: 5, scope: !4985, atomGroup: 13, atomRank: 1)
!4988 = !DILocation(line: 1972, column: 28, scope: !4989)
!4989 = distinct !DILexicalBlock(scope: !4985, file: !7, line: 1972, column: 27)
!4990 = !DILocation(line: 1972, column: 57, scope: !4989, atomGroup: 14, atomRank: 1)
!4991 = distinct !DIAssignID()
!4992 = !DILocation(line: 1972, column: 62, scope: !4989)
!4993 = !DILocation(line: 1972, column: 70, scope: !4989, atomGroup: 15, atomRank: 1)
!4994 = distinct !DIAssignID()
!4995 = distinct !DIAssignID()
!4996 = distinct !DIAssignID()
!4997 = distinct !DIAssignID()
!4998 = !DILocation(line: 1972, column: 93, scope: !4989)
!4999 = !DILocation(line: 1972, column: 101, scope: !4989, atomGroup: 16, atomRank: 1)
!5000 = distinct !DIAssignID()
!5001 = distinct !DIAssignID()
!5002 = distinct !DIAssignID()
!5003 = distinct !DIAssignID()
!5004 = !DILocation(line: 1972, column: 130, scope: !4989)
!5005 = !DILocation(line: 1972, column: 128, scope: !4989)
!5006 = !DILocation(line: 1972, column: 160, scope: !4989, atomGroup: 17, atomRank: 2)
!5007 = !DILocation(line: 1972, column: 122, scope: !4989)
!5008 = !DILocation(line: 1972, column: 126, scope: !4989, atomGroup: 17, atomRank: 1)
!5009 = distinct !DIAssignID()
!5010 = !DILocation(line: 1972, column: 183, scope: !4989, atomGroup: 18, atomRank: 3)
!5011 = !DILocation(line: 1972, column: 183, scope: !4989, atomGroup: 18, atomRank: 2)
!5012 = !DILocation(line: 1972, column: 177, scope: !4989)
!5013 = !DILocation(line: 1972, column: 182, scope: !4989, atomGroup: 18, atomRank: 1)
!5014 = distinct !DIAssignID()
!5015 = !DILocation(line: 1972, column: 204, scope: !4989)
!5016 = !DILocation(line: 1972, column: 202, scope: !4989, atomGroup: 19, atomRank: 2)
!5017 = !DILocation(line: 1972, column: 195, scope: !4989)
!5018 = !DILocation(line: 1972, column: 200, scope: !4989, atomGroup: 19, atomRank: 1)
!5019 = distinct !DIAssignID()
!5020 = !DILocation(line: 1972, column: 237, scope: !4989)
!5021 = !DILocation(line: 1972, column: 241, scope: !4989, atomGroup: 20, atomRank: 1)
!5022 = distinct !DIAssignID()
!5023 = !DILocation(line: 1972, column: 267, scope: !4989, atomGroup: 21, atomRank: 2)
!5024 = !DILocation(line: 1972, column: 258, scope: !4989)
!5025 = !DILocation(line: 1972, column: 266, scope: !4989, atomGroup: 21, atomRank: 1)
!5026 = distinct !DIAssignID()
!5027 = !DILocation(line: 1972, column: 277, scope: !4989)
!5028 = !DILocation(line: 1972, column: 286, scope: !4989, atomGroup: 22, atomRank: 1)
!5029 = distinct !DIAssignID()
!5030 = !DILocation(line: 1972, column: 296, scope: !4989, atomGroup: 23, atomRank: 2)
!5031 = !DILocation(line: 1972, column: 291, scope: !4989)
!5032 = !DILocation(line: 1972, column: 295, scope: !4989, atomGroup: 23, atomRank: 1)
!5033 = distinct !DIAssignID()
!5034 = !DILocation(line: 0, scope: !2487, inlinedAt: !5035)
!5035 = distinct !DILocation(line: 1972, column: 323, scope: !4989)
!5036 = !DILocation(line: 936, column: 9, scope: !2495, inlinedAt: !5035)
!5037 = !DILocation(line: 936, column: 22, scope: !2495, inlinedAt: !5035, atomGroup: 1, atomRank: 2)
!5038 = !DILocation(line: 936, column: 22, scope: !2495, inlinedAt: !5035, atomGroup: 1, atomRank: 1)
!5039 = !DILocation(line: 939, column: 46, scope: !2487, inlinedAt: !5035)
!5040 = !DILocation(line: 939, column: 32, scope: !2487, inlinedAt: !5035)
!5041 = !DILocation(line: 939, column: 12, scope: !2487, inlinedAt: !5035, atomGroup: 3, atomRank: 2)
!5042 = !DILocation(line: 939, column: 5, scope: !2487, inlinedAt: !5035, atomGroup: 3, atomRank: 1)
!5043 = !DILocation(line: 1972, column: 323, scope: !4989, atomGroup: 24, atomRank: 2)
!5044 = !DILocation(line: 1972, column: 322, scope: !4989, atomGroup: 24, atomRank: 1)
!5045 = !DILocation(line: 1972, column: 343, scope: !4989)
!5046 = !DILocation(line: 1973, column: 23, scope: !4985)
!5047 = !DILocation(line: 0, scope: !2721, inlinedAt: !5048)
!5048 = distinct !DILocation(line: 1973, column: 7, scope: !4985)
!5049 = !DILocation(line: 965, column: 14, scope: !2729, inlinedAt: !5048, atomGroup: 1, atomRank: 2)
!5050 = !DILocation(line: 965, column: 19, scope: !2729, inlinedAt: !5048, atomGroup: 1, atomRank: 1)
!5051 = !DILocation(line: 965, column: 28, scope: !2729, inlinedAt: !5048)
!5052 = !DILocation(line: 965, column: 22, scope: !2729, inlinedAt: !5048)
!5053 = !DILocation(line: 965, column: 35, scope: !2729, inlinedAt: !5048, atomGroup: 2, atomRank: 2)
!5054 = !DILocation(line: 965, column: 78, scope: !2729, inlinedAt: !5048, atomGroup: 2, atomRank: 1)
!5055 = !DILocation(line: 965, column: 89, scope: !2729, inlinedAt: !5048)
!5056 = !DILocation(line: 965, column: 95, scope: !2729, inlinedAt: !5048)
!5057 = !DILocation(line: 965, column: 95, scope: !2729, inlinedAt: !5048, atomGroup: 3, atomRank: 2)
!5058 = !DILocation(line: 965, column: 78, scope: !2729, inlinedAt: !5048, atomGroup: 3, atomRank: 1)
!5059 = !DILocation(line: 966, column: 55, scope: !2740, inlinedAt: !5048)
!5060 = !DILocation(line: 966, column: 62, scope: !2740, inlinedAt: !5048)
!5061 = !DILocation(line: 966, column: 19, scope: !2740, inlinedAt: !5048)
!5062 = !DILocation(line: 966, column: 9, scope: !2740, inlinedAt: !5048)
!5063 = !DILocation(line: 967, column: 5, scope: !2740, inlinedAt: !5048)
!5064 = !DILocation(line: 1974, column: 1, scope: !4923, atomGroup: 25, atomRank: 1)
!5065 = distinct !DISubprogram(name: "Port_StoryNimbusTexture", scope: !7, file: !7, line: 1982, type: !5066, scopeLine: 1982, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!5066 = !DISubroutineType(types: !5067)
!5067 = !{!18}
!5068 = !DILocation(line: 1982, column: 42, scope: !5065)
!5069 = !DILocation(line: 1982, column: 42, scope: !5065, atomGroup: 2, atomRank: 2)
!5070 = !DILocation(line: 1982, column: 42, scope: !5065, atomGroup: 2, atomRank: 1)
!5071 = !DILocation(line: 1982, column: 69, scope: !5065)
!5072 = !DILocation(line: 1982, column: 42, scope: !5065, atomGroup: 1, atomRank: 2)
!5073 = !DILocation(line: 1982, column: 35, scope: !5065, atomGroup: 1, atomRank: 1)
!5074 = !DISubprogram(name: "Vu0Cur_ProjectPoint", scope: !7, file: !7, line: 101, type: !5075, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5075 = !DISubroutineType(types: !5076)
!5076 = !{!67, !642, !404}
!5077 = !DISubprogram(name: "__ms_vsnprintf", scope: !1992, file: !1992, line: 863, type: !5078, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5078 = !DISubroutineType(types: !5079)
!5079 = !{!68, !2077, !2078, !2080, !5080}
!5080 = !DIDerivedType(tag: DW_TAG_typedef, name: "va_list", file: !5081, line: 31, baseType: !5082)
!5081 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/vadefs.h", directory: "")
!5082 = !DIDerivedType(tag: DW_TAG_typedef, name: "__gnuc_va_list", file: !5081, line: 24, baseType: !2087)
