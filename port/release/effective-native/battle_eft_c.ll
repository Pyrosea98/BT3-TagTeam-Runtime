; ModuleID = '/tmp/bt3/port/build/gen/src/src/battle/eft_c.c'
source_filename = "/tmp/bt3/port/build/gen/src/src/battle/eft_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.EftTaskClass = type { i32, i32, i32, i32, i32, i32 }
%struct.EftStageKind = type { i32, i32 }
%struct.EftVec = type { float, float, float, float }
%struct.Gfx = type { %struct.sceGsDBuff, i32, i32, [24 x i8] }
%struct.sceGsDBuff = type { [2 x %struct.sceGsDispEnv], [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear, [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear }
%struct.sceGsDispEnv = type { i64, i64, i64, i64, i64 }
%struct.sceGsDrawEnv1 = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.sceGsClear = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.EftGeyserSmokeArg = type { %struct.EftVec, %struct.EftVec, %struct.EftVec, float, float, float, float, i32, i32, i32, i32 }
%struct.EftGeyserSteamArg = type { %struct.EftVec, %struct.EftVec, %struct.EftVec, float, float, float, i32, float, float, float, float, i32, [3 x i32] }
%struct.Vec4 = type { float, float, float, float }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.EftTexEntry = type { i64, i32, i32 }
%struct.EftSurfVtx = type { [4 x float], [4 x float], [4 x float] }
%struct.EftSurfTex = type { i32, i32, [32 x i8], i64, i64, i32, i32 }
%struct.EftSurfSlot = type { i64, i32, i32 }
%struct.EftScreenPos = type { i32, i32, i32, i32 }
%struct.OtSlot = type { [2 x %struct.OtEntry] }
%struct.OtEntry = type { i32, i32 }

@gEftWeather = external local_unnamed_addr global i32, align 4
@gEftWeatherPtclClass = external global %struct.EftTaskClass, align 4
@gBtlCamView = external local_unnamed_addr global i32, align 4
@gBtlStage = external local_unnamed_addr global i32, align 4
@gEftStage = external local_unnamed_addr global i32, align 4
@gEftStageKinds = external local_unnamed_addr global [10 x %struct.EftStageKind], align 16
@gCommonRes = external local_unnamed_addr global i32, align 4
@__const.EftStage_DrawSprite.color = private unnamed_addr constant %struct.EftVec { float 1.280000e+02, float 1.280000e+02, float 1.280000e+02, float 1.280000e+02 }, align 16
@gEftSurf = external local_unnamed_addr global i32, align 4
@gGfx = external local_unnamed_addr global %struct.Gfx, align 8
@gOtCur = external local_unnamed_addr global i32, align 4
@gOtZ = external local_unnamed_addr global i32, align 4
@switch.table.EftSurf_BeginDraw = private unnamed_addr constant [3 x i64] [i64 68, i64 72, i64 66], align 8

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @EftGeyser_GetSmokePos(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #0 !dbg !215 {
    #dbg_value(ptr %0, !249, !DIExpression(), !251)
  %2 = icmp eq ptr %0, null, !dbg !252
  br i1 %2, label %20, label %3, !dbg !254

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !255
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !255
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !257
  %7 = icmp eq ptr addrspace(271) %6, addrspacecast (ptr @EftGeyser_Update to ptr addrspace(271)), !dbg !258
  br i1 %7, label %8, label %20, !dbg !259

8:                                                ; preds = %3
    #dbg_value(ptr %0, !260, !DIExpression(), !265)
  %9 = load i8, ptr %0, align 4, !dbg !268
  %10 = and i8 %9, 1, !dbg !269
  %11 = icmp eq i8 %10, 0, !dbg !270
  br i1 %11, label %12, label %20, !dbg !271

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !272
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !272
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 236, !dbg !273
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !274
    #dbg_value(i32 %16, !250, !DIExpression(), !251)
  %17 = icmp eq i32 %16, 0, !dbg !275
  br i1 %17, label %20, label %18, !dbg !277

18:                                               ; preds = %12
  %19 = tail call i32 @EftSmoke_GetPos(i32 noundef %16) #15, !dbg !278
  br label %20, !dbg !279

20:                                               ; preds = %12, %8, %3, %1, %18
  %21 = phi i32 [ %19, %18 ], [ 0, %1 ], [ 0, %3 ], [ 0, %8 ], [ 0, %12 ], !dbg !251
  ret i32 %21, !dbg !280
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare dso_local void @EftGeyser_Update(ptr noundef) #2

; Function Attrs: noimplicitfloat
declare !dbg !281 dso_local i32 @EftSmoke_GetPos(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @EftGeyser_GetSteamWork(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #0 !dbg !284 {
    #dbg_value(ptr %0, !286, !DIExpression(), !288)
  %2 = icmp eq ptr %0, null, !dbg !289
  br i1 %2, label %20, label %3, !dbg !291

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !292
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !292
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !294
  %7 = icmp eq ptr addrspace(271) %6, addrspacecast (ptr @EftGeyser_Update to ptr addrspace(271)), !dbg !295
  br i1 %7, label %8, label %20, !dbg !296

8:                                                ; preds = %3
    #dbg_value(ptr %0, !260, !DIExpression(), !297)
  %9 = load i8, ptr %0, align 4, !dbg !300
  %10 = and i8 %9, 1, !dbg !301
  %11 = icmp eq i8 %10, 0, !dbg !302
  br i1 %11, label %12, label %20, !dbg !303

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !304
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !304
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 240, !dbg !305
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !306
    #dbg_value(i32 %16, !287, !DIExpression(), !288)
  %17 = icmp eq i32 %16, 0, !dbg !307
  br i1 %17, label %20, label %18, !dbg !309

18:                                               ; preds = %12
  %19 = tail call i32 @EftSteam_GetWork(i32 noundef %16) #15, !dbg !310
  br label %20, !dbg !311

20:                                               ; preds = %12, %8, %3, %1, %18
  %21 = phi i32 [ %19, %18 ], [ 0, %1 ], [ 0, %3 ], [ 0, %8 ], [ 0, %12 ], !dbg !288
  ret i32 %21, !dbg !312
}

; Function Attrs: noimplicitfloat
declare !dbg !313 dso_local i32 @EftSteam_GetWork(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGeyser_StartSmoke(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !314 {
  %2 = alloca %struct.EftGeyserSmokeArg, align 16, !DIAssignID !337
    #dbg_assign(i1 poison, !317, !DIExpression(), !337, ptr %2, !DIExpression(), !338)
    #dbg_value(ptr %0, !316, !DIExpression(), !338)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #16, !dbg !339
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !340
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !341
    #dbg_value(ptr addrspace(271) %4, !333, !DIExpression(), !338)
    #dbg_value(float 0.000000e+00, !335, !DIExpression(), !338)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !342
    #dbg_value(ptr addrspace(271) %5, !336, !DIExpression(), !338)
  %6 = load float, ptr addrspace(271) %5, align 4, !dbg !343
    #dbg_value(float %6, !332, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !338)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 116, !dbg !344
  %8 = load float, ptr addrspace(271) %7, align 4, !dbg !345
    #dbg_value(float %8, !332, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !338)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 120, !dbg !346
  %10 = load float, ptr addrspace(271) %9, align 4, !dbg !347
    #dbg_value(float %10, !332, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !338)
    #dbg_value(float 1.000000e+00, !332, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !338)
    #dbg_value(float 3.200000e+01, !332, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !338)
    #dbg_value(float 3.200000e+01, !332, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !338)
    #dbg_value(float 3.200000e+01, !332, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !338)
    #dbg_value(float 0.000000e+00, !332, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !338)
    #dbg_value(float 1.920000e+02, !332, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !338)
    #dbg_value(float 1.920000e+02, !332, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !338)
    #dbg_value(float 1.920000e+02, !332, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !338)
    #dbg_value(float 0.000000e+00, !332, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !338)
    #dbg_value(float 2.000000e+00, !332, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !338)
    #dbg_value(float 6.400000e+01, !332, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !338)
    #dbg_value(float 1.000000e+00, !332, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !338)
    #dbg_value(float 0x3FEF851EA0000000, !332, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !338)
    #dbg_value(i32 90, !332, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !338)
    #dbg_value(i32 30, !332, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !338)
    #dbg_value(i32 3, !332, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !338)
  store float %6, ptr %2, align 16, !dbg !348, !DIAssignID !349
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !348
  store float %8, ptr %11, align 4, !dbg !348, !DIAssignID !350
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !348
  store float %10, ptr %12, align 8, !dbg !348, !DIAssignID !351
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !348
  store float 1.000000e+00, ptr %13, align 4, !dbg !348, !DIAssignID !352
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 52, !dbg !348
  store float 6.400000e+01, ptr %14, align 4, !dbg !348, !DIAssignID !353
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 56, !dbg !348
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 60, !dbg !348
  store float 0x3FEF851EA0000000, ptr %16, align 4, !dbg !348, !DIAssignID !354
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 68, !dbg !348
  store i32 30, ptr %17, align 4, !dbg !348, !DIAssignID !355
    #dbg_assign(float %6, !317, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !349, ptr %2, !DIExpression(), !338)
    #dbg_assign(float %8, !317, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !350, ptr %11, !DIExpression(), !338)
    #dbg_assign(float %10, !317, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !351, ptr %12, !DIExpression(), !338)
    #dbg_assign(float 1.000000e+00, !317, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !352, ptr %13, !DIExpression(), !338)
    #dbg_assign(float 3.200000e+01, !317, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !356, ptr %32, !DIExpression(), !338)
    #dbg_assign(float 3.200000e+01, !317, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !357, ptr %31, !DIExpression(), !338)
    #dbg_assign(float 3.200000e+01, !317, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !358, ptr %30, !DIExpression(), !338)
    #dbg_assign(float 0.000000e+00, !317, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !359, ptr %29, !DIExpression(), !338)
    #dbg_assign(float 1.920000e+02, !317, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !360, ptr %28, !DIExpression(), !338)
    #dbg_assign(float 1.920000e+02, !317, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !361, ptr %27, !DIExpression(), !338)
    #dbg_assign(float 1.920000e+02, !317, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !362, ptr %26, !DIExpression(), !338)
    #dbg_assign(float 0.000000e+00, !317, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !363, ptr %25, !DIExpression(), !338)
    #dbg_assign(float 2.000000e+00, !317, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !364, ptr %24, !DIExpression(), !338)
    #dbg_assign(float 6.400000e+01, !317, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !353, ptr %14, !DIExpression(), !338)
    #dbg_assign(float 1.000000e+00, !317, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !365, ptr %15, !DIExpression(), !338)
    #dbg_assign(float 0x3FEF851EA0000000, !317, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !354, ptr %16, !DIExpression(), !338)
    #dbg_assign(i32 90, !317, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !366, ptr %23, !DIExpression(), !338)
    #dbg_assign(i32 30, !317, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !355, ptr %17, !DIExpression(), !338)
    #dbg_assign(i32 3, !317, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !367, ptr %22, !DIExpression(), !338)
    #dbg_assign(i32 undef, !317, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !368, ptr %2, !DIExpression(DW_OP_plus_uconst, 76), !338)
  %18 = tail call ptr @BtlStage_GetFxResB2() #15, !dbg !369
  %19 = addrspacecast ptr %18 to ptr addrspace(271), !dbg !370
    #dbg_value(ptr addrspace(271) %19, !334, !DIExpression(), !338)
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !371
  br i1 %20, label %84, label %21, !dbg !373

21:                                               ; preds = %1
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 72, !dbg !348
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 64, !dbg !348
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !348
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 44, !dbg !348
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !348
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !348
  %28 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !348
  %29 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !348
  %30 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !348
  %31 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !348
  %32 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !348
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 28, !dbg !374
  %34 = load i8, ptr addrspace(271) %33, align 1, !dbg !376
  %35 = uitofp i8 %34 to float, !dbg !377
  store float %35, ptr %32, align 16, !dbg !378, !DIAssignID !379
    #dbg_assign(float %35, !317, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !379, ptr %32, !DIExpression(), !338)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 29, !dbg !380
  %37 = load i8, ptr addrspace(271) %36, align 1, !dbg !381
  %38 = uitofp i8 %37 to float, !dbg !382
  store float %38, ptr %31, align 4, !dbg !383, !DIAssignID !384
    #dbg_assign(float %38, !317, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !384, ptr %31, !DIExpression(), !338)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 30, !dbg !385
  %40 = load i8, ptr addrspace(271) %39, align 1, !dbg !386
  %41 = uitofp i8 %40 to float, !dbg !387
  store float %41, ptr %30, align 8, !dbg !388, !DIAssignID !389
    #dbg_assign(float %41, !317, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !389, ptr %30, !DIExpression(), !338)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 31, !dbg !390
  %43 = load i8, ptr addrspace(271) %42, align 1, !dbg !391
  %44 = uitofp i8 %43 to float, !dbg !392
  store float %44, ptr %29, align 4, !dbg !393, !DIAssignID !394
    #dbg_assign(float %44, !317, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !394, ptr %29, !DIExpression(), !338)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 32, !dbg !395
  %46 = load i8, ptr addrspace(271) %45, align 1, !dbg !396
  %47 = uitofp i8 %46 to float, !dbg !397
  store float %47, ptr %28, align 16, !dbg !398, !DIAssignID !399
    #dbg_assign(float %47, !317, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !399, ptr %28, !DIExpression(), !338)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 33, !dbg !400
  %49 = load i8, ptr addrspace(271) %48, align 1, !dbg !401
  %50 = uitofp i8 %49 to float, !dbg !402
  store float %50, ptr %27, align 4, !dbg !403, !DIAssignID !404
    #dbg_assign(float %50, !317, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !404, ptr %27, !DIExpression(), !338)
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 34, !dbg !405
  %52 = load i8, ptr addrspace(271) %51, align 1, !dbg !406
  %53 = uitofp i8 %52 to float, !dbg !407
  store float %53, ptr %26, align 8, !dbg !408, !DIAssignID !409
    #dbg_assign(float %53, !317, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !409, ptr %26, !DIExpression(), !338)
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 35, !dbg !410
  %55 = load i8, ptr addrspace(271) %54, align 1, !dbg !411
  %56 = uitofp i8 %55 to float, !dbg !412
  store float %56, ptr %25, align 4, !dbg !413, !DIAssignID !414
    #dbg_assign(float %56, !317, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !414, ptr %25, !DIExpression(), !338)
  %57 = tail call i32 @Port_Rand() #15, !dbg !415
  %58 = sitofp i32 %57 to float, !dbg !416
  %59 = fdiv float %58, 0x41DFFFFFE0000000, !dbg !417
  %60 = fmul float %59, 5.000000e+00, !dbg !418
  %61 = fadd float %60, -2.500000e+00, !dbg !419
    #dbg_value(float %61, !335, !DIExpression(), !338)
  %62 = tail call i32 @Port_Rand() #15, !dbg !420
  %63 = srem i32 %62, 2, !dbg !421
  %64 = add nsw i32 %63, 2, !dbg !422
  store i32 %64, ptr %22, align 8, !dbg !423, !DIAssignID !424
    #dbg_assign(i32 %64, !317, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !424, ptr %22, !DIExpression(), !338)
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 180, !dbg !425
  %66 = load float, ptr addrspace(271) %65, align 4, !dbg !425
  %67 = fdiv float %66, 1.500000e+02, !dbg !426
  %68 = fadd float %67, %61, !dbg !427
  store float %68, ptr %15, align 8, !dbg !428, !DIAssignID !429
    #dbg_assign(float %68, !317, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !429, ptr %15, !DIExpression(), !338)
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 176, !dbg !430
  %70 = load float, ptr addrspace(271) %69, align 4, !dbg !430
  %71 = fdiv float %70, 1.000000e+01, !dbg !431
  %72 = fmul float %71, 2.000000e+00, !dbg !432
  store float %72, ptr %24, align 16, !dbg !433, !DIAssignID !434
    #dbg_assign(float %72, !317, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !434, ptr %24, !DIExpression(), !338)
  %73 = fadd float %67, 9.000000e+01, !dbg !435
  %74 = fptosi float %73 to i32, !dbg !436
  store i32 %74, ptr %23, align 16, !dbg !437, !DIAssignID !438
    #dbg_assign(i32 %74, !317, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !438, ptr %23, !DIExpression(), !338)
  %75 = fcmp olt float %68, 0.000000e+00, !dbg !439
  br i1 %75, label %76, label %78, !dbg !441

76:                                               ; preds = %21
  %77 = fneg float %68, !dbg !442
  store float %77, ptr %15, align 8, !dbg !444, !DIAssignID !445
    #dbg_assign(float %77, !317, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !445, ptr %15, !DIExpression(), !338)
  br label %78, !dbg !446

78:                                               ; preds = %76, %21
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 236, !dbg !447
  %80 = load i32, ptr addrspace(271) %79, align 4, !dbg !447
  %81 = icmp eq i32 %80, 0, !dbg !449
  br i1 %81, label %82, label %84, !dbg !450

82:                                               ; preds = %78
  %83 = call i32 @EftSmoke_Create(ptr noundef nonnull %2) #15, !dbg !451
  store i32 %83, ptr addrspace(271) %79, align 4, !dbg !453
  br label %84, !dbg !454

84:                                               ; preds = %78, %82, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #16, !dbg !455
  ret void, !dbg !456
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !457 dso_local ptr @BtlStage_GetFxResB2() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !461 dso_local i32 @Port_Rand() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !464 dso_local i32 @EftSmoke_Create(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGeyser_StartSteam(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !468 {
  %2 = alloca %struct.EftGeyserSteamArg, align 16, !DIAssignID !492
    #dbg_assign(i1 poison, !471, !DIExpression(), !492, ptr %2, !DIExpression(), !493)
  %3 = alloca %struct.EftGeyserSteamArg, align 16, !DIAssignID !494
    #dbg_assign(i1 poison, !488, !DIExpression(), !494, ptr %3, !DIExpression(), !493)
    #dbg_value(ptr %0, !470, !DIExpression(), !493)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #16, !dbg !495
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #16, !dbg !496
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !497
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !498
    #dbg_value(ptr addrspace(271) %5, !489, !DIExpression(), !493)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 112, !dbg !499
    #dbg_value(ptr addrspace(271) %6, !491, !DIExpression(), !493)
  %7 = load float, ptr addrspace(271) %6, align 4, !dbg !500
  store float %7, ptr %3, align 16, !dbg !501, !DIAssignID !502
    #dbg_assign(float %7, !488, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !502, ptr %3, !DIExpression(), !493)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 116, !dbg !503
  %9 = load float, ptr addrspace(271) %8, align 4, !dbg !504
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !505
  store float %9, ptr %10, align 4, !dbg !506, !DIAssignID !507
    #dbg_assign(float %9, !488, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !507, ptr %10, !DIExpression(), !493)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 120, !dbg !508
  %12 = load float, ptr addrspace(271) %11, align 4, !dbg !509
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !510
  store float %12, ptr %13, align 8, !dbg !511, !DIAssignID !512
    #dbg_assign(float %12, !488, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !512, ptr %13, !DIExpression(), !493)
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !513
  store float 1.000000e+00, ptr %14, align 4, !dbg !514, !DIAssignID !515
    #dbg_assign(float 1.000000e+00, !488, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !515, ptr %14, !DIExpression(), !493)
  %15 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !516
  %16 = call ptr @memset(ptr noundef nonnull %15, i32 noundef 0, i32 noundef 16) #15, !dbg !517
  %17 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !518
  store float 1.000000e+00, ptr %17, align 4, !dbg !519, !DIAssignID !520
    #dbg_assign(float 1.000000e+00, !488, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !520, ptr %17, !DIExpression(), !493)
  %18 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !521
  store float 1.280000e+02, ptr %18, align 16, !dbg !522, !DIAssignID !523
    #dbg_assign(float 1.280000e+02, !488, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !523, ptr %18, !DIExpression(), !493)
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 36, !dbg !524
  store float 1.280000e+02, ptr %19, align 4, !dbg !525, !DIAssignID !526
    #dbg_assign(float 1.280000e+02, !488, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !526, ptr %19, !DIExpression(), !493)
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 40, !dbg !527
  store float 1.280000e+02, ptr %20, align 8, !dbg !528, !DIAssignID !529
    #dbg_assign(float 1.280000e+02, !488, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !529, ptr %20, !DIExpression(), !493)
  %21 = getelementptr inbounds nuw i8, ptr %3, i64 44, !dbg !530
  store float 1.280000e+02, ptr %21, align 4, !dbg !531, !DIAssignID !532
    #dbg_assign(float 1.280000e+02, !488, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !532, ptr %21, !DIExpression(), !493)
  %22 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !533
  store float 8.000000e+00, ptr %22, align 16, !dbg !534, !DIAssignID !535
    #dbg_assign(float 8.000000e+00, !488, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !535, ptr %22, !DIExpression(), !493)
  %23 = getelementptr inbounds nuw i8, ptr %3, i64 52, !dbg !536
  store float 0x3FD4E81B20000000, ptr %23, align 4, !dbg !537, !DIAssignID !538
    #dbg_assign(float 0x3FD4E81B20000000, !488, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !538, ptr %23, !DIExpression(), !493)
  %24 = getelementptr inbounds nuw i8, ptr %3, i64 56, !dbg !539
  store float 0x4013333320000000, ptr %24, align 8, !dbg !540, !DIAssignID !541
    #dbg_assign(float 0x4013333320000000, !488, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !541, ptr %24, !DIExpression(), !493)
  %25 = getelementptr inbounds nuw i8, ptr %3, i64 60, !dbg !542
  store i32 25, ptr %25, align 4, !dbg !543, !DIAssignID !544
    #dbg_assign(i32 25, !488, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !544, ptr %25, !DIExpression(), !493)
  %26 = getelementptr inbounds nuw i8, ptr %3, i64 64, !dbg !545
  store float 1.500000e+01, ptr %26, align 16, !dbg !546, !DIAssignID !547
    #dbg_assign(float 1.500000e+01, !488, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !547, ptr %26, !DIExpression(), !493)
  %27 = getelementptr inbounds nuw i8, ptr %3, i64 68, !dbg !548
  store float 5.000000e-01, ptr %27, align 4, !dbg !549, !DIAssignID !550
    #dbg_assign(float 5.000000e-01, !488, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !550, ptr %27, !DIExpression(), !493)
  %28 = getelementptr inbounds nuw i8, ptr %3, i64 72, !dbg !551
  store float 2.000000e+00, ptr %28, align 8, !dbg !552, !DIAssignID !553
    #dbg_assign(float 2.000000e+00, !488, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !553, ptr %28, !DIExpression(), !493)
  %29 = getelementptr inbounds nuw i8, ptr %3, i64 76, !dbg !554
  store float 5.000000e-01, ptr %29, align 4, !dbg !555, !DIAssignID !556
    #dbg_assign(float 5.000000e-01, !488, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !556, ptr %29, !DIExpression(), !493)
  %30 = getelementptr inbounds nuw i8, ptr %3, i64 80, !dbg !557
  store i32 5, ptr %30, align 16, !dbg !558, !DIAssignID !559
    #dbg_assign(i32 5, !488, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !559, ptr %30, !DIExpression(), !493)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(96) %2, ptr noundef nonnull align 16 dereferenceable(96) %3, i64 96, i1 false), !dbg !560, !DIAssignID !561
    #dbg_assign(i1 poison, !471, !DIExpression(), !561, ptr %2, !DIExpression(), !493)
  %31 = call ptr @BtlStage_GetFxResC2() #15, !dbg !562
  %32 = addrspacecast ptr %31 to ptr addrspace(271), !dbg !563
    #dbg_value(ptr addrspace(271) %32, !490, !DIExpression(), !493)
  %33 = icmp eq ptr addrspace(271) %32, null, !dbg !564
  br i1 %33, label %69, label %34, !dbg !566

34:                                               ; preds = %1
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 26, !dbg !567
  %36 = load i8, ptr addrspace(271) %35, align 1, !dbg !569
  %37 = uitofp i8 %36 to float, !dbg !570
  %38 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !571
  store float %37, ptr %38, align 16, !dbg !572, !DIAssignID !573
    #dbg_assign(float %37, !471, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !573, ptr %38, !DIExpression(), !493)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 27, !dbg !574
  %40 = load i8, ptr addrspace(271) %39, align 1, !dbg !575
  %41 = uitofp i8 %40 to float, !dbg !576
  %42 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !577
  store float %41, ptr %42, align 4, !dbg !578, !DIAssignID !579
    #dbg_assign(float %41, !471, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !579, ptr %42, !DIExpression(), !493)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 28, !dbg !580
  %44 = load i8, ptr addrspace(271) %43, align 1, !dbg !581
  %45 = uitofp i8 %44 to float, !dbg !582
  %46 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !583
  store float %45, ptr %46, align 8, !dbg !584, !DIAssignID !585
    #dbg_assign(float %45, !471, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !585, ptr %46, !DIExpression(), !493)
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 29, !dbg !586
  %48 = load i8, ptr addrspace(271) %47, align 1, !dbg !587
  %49 = uitofp i8 %48 to float, !dbg !588
  %50 = getelementptr inbounds nuw i8, ptr %2, i64 44, !dbg !589
  store float %49, ptr %50, align 4, !dbg !590, !DIAssignID !591
    #dbg_assign(float %49, !471, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !591, ptr %50, !DIExpression(), !493)
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 180, !dbg !592
  %52 = load float, ptr addrspace(271) %51, align 4, !dbg !592
  %53 = fdiv float %52, 1.500000e+02, !dbg !593
  %54 = fadd float %53, 8.000000e+00, !dbg !594
  %55 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !595
  store float %54, ptr %55, align 16, !dbg !596, !DIAssignID !597
    #dbg_assign(float %54, !471, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !597, ptr %55, !DIExpression(), !493)
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 176, !dbg !598
  %57 = load float, ptr addrspace(271) %56, align 4, !dbg !598
  %58 = fdiv float %57, 1.000000e+01, !dbg !599
  %59 = fmul float %58, 0x4013333320000000, !dbg !600
  %60 = getelementptr inbounds nuw i8, ptr %2, i64 56, !dbg !601
  store float %59, ptr %60, align 8, !dbg !602, !DIAssignID !603
    #dbg_assign(float %59, !471, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !603, ptr %60, !DIExpression(), !493)
  %61 = fadd float %53, 2.500000e+01, !dbg !604
  %62 = fptosi float %61 to i32, !dbg !605
  %63 = getelementptr inbounds nuw i8, ptr %2, i64 60, !dbg !606
  store i32 %62, ptr %63, align 4, !dbg !607, !DIAssignID !608
    #dbg_assign(i32 %62, !471, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !608, ptr %63, !DIExpression(), !493)
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 240, !dbg !609
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !609
  %66 = icmp eq i32 %65, 0, !dbg !611
  br i1 %66, label %67, label %69, !dbg !612

67:                                               ; preds = %34
  %68 = call i32 @EftSteam_Create(ptr noundef nonnull %2) #15, !dbg !613
  store i32 %68, ptr addrspace(271) %64, align 4, !dbg !615
  call void @EftSteam_SetPaused(i32 noundef %68, i32 noundef 1) #15, !dbg !616
  br label %69, !dbg !617

69:                                               ; preds = %34, %67, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #16, !dbg !618
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #16, !dbg !618
  ret void, !dbg !619
}

; Function Attrs: noimplicitfloat
declare !dbg !620 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !623 dso_local ptr @BtlStage_GetFxResC2() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !624 dso_local i32 @EftSteam_Create(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !628 dso_local void @EftSteam_SetPaused(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 64) i32 @EftWeather_ClipCode(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !631 {
    #dbg_value(ptr %0, !636, !DIExpression(), !638)
    #dbg_value(i32 0, !637, !DIExpression(), !638)
  %2 = load float, ptr %0, align 4, !dbg !639
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !641
  %4 = load float, ptr %3, align 4, !dbg !641
  %5 = fcmp ogt float %2, %4, !dbg !642
  %6 = zext i1 %5 to i32, !dbg !643
    #dbg_value(i32 %6, !637, !DIExpression(), !638)
  %7 = fneg float %4, !dbg !644
  %8 = fcmp olt float %2, %7, !dbg !646
  %9 = or disjoint i32 %6, 2, !dbg !647
  %10 = select i1 %8, i32 %9, i32 %6, !dbg !647
    #dbg_value(i32 %10, !637, !DIExpression(), !638)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !648
  %12 = load float, ptr %11, align 4, !dbg !648
  %13 = fcmp ogt float %12, %4, !dbg !650
  %14 = or disjoint i32 %10, 4, !dbg !651
  %15 = select i1 %13, i32 %14, i32 %10, !dbg !651
    #dbg_value(i32 %15, !637, !DIExpression(), !638)
  %16 = fcmp olt float %12, %7, !dbg !652
  %17 = or disjoint i32 %15, 8, !dbg !654
  %18 = select i1 %16, i32 %17, i32 %15, !dbg !654
    #dbg_value(i32 %18, !637, !DIExpression(), !638)
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !655
  %20 = load float, ptr %19, align 4, !dbg !655
  %21 = fcmp ogt float %20, %4, !dbg !657
  %22 = or i32 %18, 16, !dbg !658
  %23 = select i1 %21, i32 %22, i32 %18, !dbg !658
    #dbg_value(i32 %23, !637, !DIExpression(), !638)
  %24 = fcmp olt float %20, %7, !dbg !659
  %25 = or i32 %23, 32, !dbg !661
  %26 = select i1 %24, i32 %25, i32 %23, !dbg !661
    #dbg_value(i32 %26, !637, !DIExpression(), !638)
  ret i32 %26, !dbg !662
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftWeather_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !663 {
    #dbg_value(ptr %0, !665, !DIExpression(), !725)
  %2 = tail call i32 @BtlScene_GetStageData() #15, !dbg !726
  %3 = inttoptr i32 %2 to ptr addrspace(271), !dbg !727
    #dbg_value(ptr addrspace(271) %3, !666, !DIExpression(), !725)
  %4 = tail call ptr @BtlStage_GetList60() #15, !dbg !728
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !729
    #dbg_value(ptr addrspace(271) %5, !667, !DIExpression(), !725)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !730
  br i1 %6, label %66, label %7, !dbg !731

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !732
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !732
  %10 = and i32 %9, 1, !dbg !733
  %11 = icmp eq i32 %10, 0, !dbg !734
  br i1 %11, label %66, label %12, !dbg !735

12:                                               ; preds = %7
    #dbg_value(i64 704, !678, !DIExpression(), !736)
  %13 = tail call i32 @BtlPool_GetCurrent() #15, !dbg !737
    #dbg_value(i32 %13, !682, !DIExpression(), !736)
  %14 = tail call ptr @BtlPool_Alloc(i32 noundef %13, i32 noundef 704) #15, !dbg !738
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !739
  store ptr addrspace(271) %15, ptr @gEftWeather, align 4, !dbg !740
  %16 = tail call ptr @memset(ptr noundef %14, i32 noundef 0, i32 noundef 704) #15, !dbg !741
  %17 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !742
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 672, !dbg !743
  store i32 0, ptr addrspace(271) %18, align 8, !dbg !744
  %19 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !745
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 528, !dbg !746
  store i32 128, ptr addrspace(271) %20, align 8, !dbg !747
  %21 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !748
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 532, !dbg !748
  store i32 128, ptr addrspace(271) %22, align 4, !dbg !749
  %23 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !750
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 536, !dbg !750
  store i32 128, ptr addrspace(271) %24, align 8, !dbg !751
  %25 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !752
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 540, !dbg !752
  store i32 128, ptr addrspace(271) %26, align 4, !dbg !753
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !754
  %28 = load float, ptr addrspace(271) %27, align 4, !dbg !755
  %29 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !756
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 684, !dbg !757
  store float %28, ptr addrspace(271) %30, align 4, !dbg !758
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 22, !dbg !759
  %32 = load i16, ptr addrspace(271) %31, align 2, !dbg !760
  %33 = zext i16 %32 to i32, !dbg !761
  %34 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !762
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 676, !dbg !763
  store i32 %33, ptr addrspace(271) %35, align 4, !dbg !764
  %36 = load float, ptr addrspace(271) %5, align 4, !dbg !765
  %37 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !766
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 544, !dbg !767
  store float %36, ptr addrspace(271) %38, align 8, !dbg !768
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !769
  %40 = load float, ptr addrspace(271) %39, align 4, !dbg !770
  %41 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !771
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 548, !dbg !772
  store float %40, ptr addrspace(271) %42, align 4, !dbg !773
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !774
  %44 = load float, ptr addrspace(271) %43, align 4, !dbg !775
  %45 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !776
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 552, !dbg !777
  store float %44, ptr addrspace(271) %46, align 8, !dbg !778
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 20, !dbg !779
  %48 = load i16, ptr addrspace(271) %47, align 4, !dbg !780
  %49 = zext i16 %48 to i32, !dbg !781
  %50 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !782
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 680, !dbg !783
  store i32 %49, ptr addrspace(271) %51, align 8, !dbg !784
  %52 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !785
  %53 = tail call ptr @BtlScene_GetPackEntry(ptr noundef %52, i32 noundef 11) #15, !dbg !786
    #dbg_value(ptr %53, !683, !DIExpression(), !787)
  %54 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !788
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 8, !dbg !789
    #dbg_value(ptr addrspace(271) %55, !686, !DIExpression(), !787)
  %56 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !790
  tail call void @EftTexSet_Load32(ptr noundef %56, ptr noundef %53) #15, !dbg !791
  %57 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 1, i32 noundef 1920) #15, !dbg !792
  %58 = addrspacecast ptr %57 to ptr addrspace(271), !dbg !793
  %59 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !794
  store ptr addrspace(271) %58, ptr addrspace(271) %59, align 8, !dbg !795
  %60 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !796
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 688, !dbg !797
  store i32 1, ptr addrspace(271) %61, align 8, !dbg !798
  %62 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !799
  %63 = load ptr addrspace(271), ptr addrspace(271) %62, align 8, !dbg !800
  %64 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !799
  %65 = tail call ptr @BtlTaskList_AddTail(ptr noundef %64, ptr noundef nonnull @gEftWeatherPtclClass, ptr noundef null) #15, !dbg !801
  br label %66, !dbg !802

66:                                               ; preds = %12, %7, %1
  ret void, !dbg !803
}

; Function Attrs: noimplicitfloat
declare !dbg !804 dso_local i32 @BtlScene_GetStageData() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !806 dso_local ptr @BtlStage_GetList60() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !810 dso_local i32 @BtlPool_GetCurrent() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !812 dso_local ptr @BtlPool_Alloc(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !815 dso_local ptr @BtlScene_GetPackEntry(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !818 dso_local void @EftTexSet_Load32(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !822 dso_local ptr @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !825 dso_local ptr @BtlTaskList_AddTail(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftWeather_Term() local_unnamed_addr #0 !dbg !828 {
  %1 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !865
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !866
  br i1 %2, label %6, label %3, !dbg !867

3:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) %1, !832, !DIExpression(), !868)
  %4 = tail call i32 @BtlPool_GetCurrent() #15, !dbg !869
    #dbg_value(i32 %4, !864, !DIExpression(), !868)
  %5 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !870
  tail call void @BtlPool_Free(i32 noundef %4, ptr noundef %5) #15, !dbg !871
  store ptr addrspace(271) null, ptr @gEftWeather, align 4, !dbg !872
  br label %6, !dbg !873

6:                                                ; preds = %3, %0
  ret void, !dbg !874
}

; Function Attrs: noimplicitfloat
declare !dbg !875 dso_local void @BtlPool_Free(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftWeather_Update() local_unnamed_addr #0 !dbg !878 {
  %1 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !881
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !883
  br i1 %2, label %34, label %3, !dbg !884

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 672, !dbg !885
  %5 = load i32, ptr addrspace(271) %4, align 8, !dbg !885
  %6 = sitofp i32 %5 to float, !dbg !887
  %7 = fmul float %6, 0x400921FB40000000, !dbg !888
  %8 = fdiv float %7, 1.800000e+02, !dbg !889
    #dbg_value(float %8, !880, !DIExpression(), !890)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 560, !dbg !891
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !892
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 544, !dbg !893
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !894
  tail call void @Vec4_Copy(ptr noundef %10, ptr noundef %12) #15, !dbg !895
  %13 = tail call float @Port_sinf(float noundef %8) #15, !dbg !896
  %14 = fmul float %13, 0x3FD3333320000000, !dbg !897
  %15 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !898
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 560, !dbg !899
  %17 = load float, ptr addrspace(271) %16, align 8, !dbg !900
  %18 = fadd float %14, %17, !dbg !901
  store float %18, ptr addrspace(271) %16, align 8, !dbg !902
  %19 = tail call float @Port_sinf(float noundef %8) #15, !dbg !903
  %20 = fmul float %19, 0x3FD3333320000000, !dbg !904
  %21 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !905
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 568, !dbg !906
  %23 = load float, ptr addrspace(271) %22, align 8, !dbg !907
  %24 = fadd float %20, %23, !dbg !908
  store float %24, ptr addrspace(271) %22, align 8, !dbg !909
  %25 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !910
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 672, !dbg !911
  %27 = load i32, ptr addrspace(271) %26, align 8, !dbg !911
  %28 = tail call i32 @Port_Rand() #15, !dbg !912
  %29 = and i32 %28, 3, !dbg !913
  %30 = add nsw i32 %29, %27, !dbg !914
  %31 = srem i32 %30, 360, !dbg !915
  %32 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !916
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 672, !dbg !917
  store i32 %31, ptr addrspace(271) %33, align 8, !dbg !918
  br label %34, !dbg !919

34:                                               ; preds = %3, %0
  ret void, !dbg !920
}

; Function Attrs: noimplicitfloat
declare !dbg !921 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !924 dso_local float @Port_sinf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftWeatherPtcl_Init(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !927 {
    #dbg_value(ptr %0, !929, !DIExpression(), !930)
  tail call void @EftWeatherPtcl_Reset(ptr noundef %0) #17, !dbg !931
  ret void, !dbg !932
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftWeatherPtcl_Reset(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !933 {
    #dbg_value(ptr %0, !935, !DIExpression(), !948)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !949
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !950
    #dbg_value(ptr addrspace(271) %3, !936, !DIExpression(), !948)
    #dbg_value(i32 29, !947, !DIExpression(), !948)
  br label %4, !dbg !951

4:                                                ; preds = %1, %4
  %5 = phi i32 [ 29, %1 ], [ %39, %4 ]
  %6 = phi ptr addrspace(271) [ %3, %1 ], [ %38, %4 ]
    #dbg_value(i32 %5, !947, !DIExpression(), !948)
    #dbg_value(ptr addrspace(271) %6, !936, !DIExpression(), !948)
  %7 = tail call i32 @Port_Rand() #15, !dbg !952
  %8 = and i32 %7, 1023, !dbg !955
  %9 = add nsw i32 %8, -511, !dbg !956
  %10 = sitofp i32 %9 to float, !dbg !957
  %11 = fmul float %10, 0x3FB9999980000000, !dbg !958
  store float %11, ptr addrspace(271) %6, align 4, !dbg !959
  %12 = tail call i32 @Port_Rand() #15, !dbg !960
  %13 = and i32 %12, 1023, !dbg !961
  %14 = add nsw i32 %13, -511, !dbg !962
  %15 = sitofp i32 %14 to float, !dbg !963
  %16 = fmul float %15, 0x3FB9999980000000, !dbg !964
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !965
  store float %16, ptr addrspace(271) %17, align 4, !dbg !966
  %18 = tail call i32 @Port_Rand() #15, !dbg !967
  %19 = and i32 %18, 1023, !dbg !968
  %20 = add nsw i32 %19, -511, !dbg !969
  %21 = sitofp i32 %20 to float, !dbg !970
  %22 = fmul float %21, 0x3FB9999980000000, !dbg !971
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !972
  store float %22, ptr addrspace(271) %23, align 4, !dbg !973
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !974
  store float 1.000000e+00, ptr addrspace(271) %24, align 4, !dbg !975
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !976
  store float 0.000000e+00, ptr addrspace(271) %25, align 4, !dbg !977
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 20, !dbg !978
  store float 0.000000e+00, ptr addrspace(271) %26, align 4, !dbg !979
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 24, !dbg !980
  store float 0.000000e+00, ptr addrspace(271) %27, align 4, !dbg !981
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 28, !dbg !982
  store float 0.000000e+00, ptr addrspace(271) %28, align 4, !dbg !983
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 32, !dbg !984
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !985
  tail call void @Vec4_Set(ptr noundef %30, float noundef 1.280000e+02, float noundef 1.280000e+02, float noundef 1.280000e+02, float noundef 0.000000e+00) #15, !dbg !986
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48, !dbg !987
  store i32 0, ptr addrspace(271) %31, align 4, !dbg !988
  %32 = tail call i32 @Port_Rand() #15, !dbg !989
  %33 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !990
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 520, !dbg !991
  %35 = load i32, ptr addrspace(271) %34, align 8, !dbg !991
  %36 = srem i32 %32, %35, !dbg !992
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 52, !dbg !993
  store i32 %36, ptr addrspace(271) %37, align 4, !dbg !994
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 64, !dbg !995
    #dbg_value(ptr addrspace(271) %38, !936, !DIExpression(), !948)
  %39 = add nsw i32 %5, -1, !dbg !996
    #dbg_value(i32 %39, !947, !DIExpression(), !948)
  %40 = icmp eq i32 %5, 0, !dbg !997
  br i1 %40, label %41, label %4, !dbg !998, !llvm.loop !999

41:                                               ; preds = %4
  %42 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1002
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 688, !dbg !1003
  store i32 1, ptr addrspace(271) %43, align 8, !dbg !1004
  ret void, !dbg !1005
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftWeatherPtcl_Term() local_unnamed_addr #5 !dbg !1006 {
  ret void, !dbg !1007
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftWeather_Move(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1008 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1046
    #dbg_assign(i1 poison, !1017, !DIExpression(), !1046, ptr %4, !DIExpression(), !1047)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1048
    #dbg_assign(i1 poison, !1018, !DIExpression(), !1048, ptr %5, !DIExpression(), !1047)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !1049
    #dbg_assign(i1 poison, !1019, !DIExpression(), !1049, ptr %6, !DIExpression(), !1047)
  %7 = alloca %struct.Mtx44, align 4, !DIAssignID !1050
    #dbg_assign(i1 poison, !1020, !DIExpression(), !1050, ptr %7, !DIExpression(), !1047)
  %8 = alloca %struct.Mtx44, align 4, !DIAssignID !1051
    #dbg_assign(i1 poison, !1021, !DIExpression(), !1051, ptr %8, !DIExpression(), !1047)
  %9 = alloca [4 x i32], align 16, !DIAssignID !1052
    #dbg_assign(i1 poison, !1022, !DIExpression(), !1052, ptr %9, !DIExpression(), !1047)
    #dbg_value(ptr %0, !1014, !DIExpression(), !1047)
    #dbg_value(ptr %1, !1015, !DIExpression(), !1047)
    #dbg_value(i32 %2, !1016, !DIExpression(), !1047)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #16, !dbg !1053
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #16, !dbg !1054
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #16, !dbg !1055
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #16, !dbg !1056
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #16, !dbg !1057
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #16, !dbg !1058
  %10 = tail call i32 @BtlScene_IsSecondView() #15, !dbg !1059
    #dbg_value(i32 %10, !1023, !DIExpression(), !1047)
    #dbg_value(i32 0, !1024, !DIExpression(), !1047)
  %11 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1060
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 680, !dbg !1061
  %13 = load i32, ptr addrspace(271) %12, align 8, !dbg !1062
    #dbg_value(i32 %13, !1025, !DIExpression(), !1047)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 684, !dbg !1063
  %15 = load float, ptr addrspace(271) %14, align 4, !dbg !1064
    #dbg_value(float %15, !1026, !DIExpression(), !1047)
  call void @Vec4_Set(ptr noundef nonnull %4, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 5.500000e+01, float noundef 0.000000e+00) #15, !dbg !1065
  call void @Mtx_StoreIdentity(ptr noundef nonnull %8) #15, !dbg !1066
  %16 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1067
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !1069
  br i1 %17, label %21, label %18, !dbg !1070

18:                                               ; preds = %3
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 64, !dbg !1071
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !1073
  call void @Mtx_Copy(ptr noundef nonnull %7, ptr noundef %20) #15, !dbg !1074
  call void @Mtx_InverseRT(ptr noundef nonnull %8, ptr noundef nonnull %7) #15, !dbg !1075
  br label %21, !dbg !1076

21:                                               ; preds = %18, %3
  %22 = getelementptr inbounds nuw i8, ptr %8, i64 48, !dbg !1077
  call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef nonnull %22) #15, !dbg !1078
    #dbg_value(ptr %6, !1079, !DIExpression(), !1088)
    #dbg_value(ptr %1, !1084, !DIExpression(), !1088)
    #dbg_value(i32 %10, !1085, !DIExpression(), !1088)
    #dbg_value(ptr poison, !1086, !DIExpression(), !1088)
  %23 = sext i32 %10 to i64, !dbg !1090
  %24 = getelementptr inbounds %struct.Vec4, ptr %1, i64 %23, !dbg !1090
  %25 = call float @Vec3_Dist(ptr noundef nonnull %6, ptr noundef %24) #15, !dbg !1091
    #dbg_value(float %25, !1087, !DIExpression(), !1088)
  %26 = fcmp ogt float %25, 1.500000e+01, !dbg !1092
  br i1 %26, label %27, label %30, !dbg !1094

27:                                               ; preds = %21
    #dbg_value(i32 2, !1024, !DIExpression(), !1047)
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !1095
  %29 = getelementptr inbounds i32, ptr %28, i64 %23, !dbg !1097
  store i32 0, ptr %29, align 4, !dbg !1098
  br label %43, !dbg !1099

30:                                               ; preds = %21
  %31 = fcmp ogt float %25, 4.000000e+00, !dbg !1100
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !1102
  %33 = getelementptr inbounds i32, ptr %32, i64 %23, !dbg !1102
  %34 = load i32, ptr %33, align 4, !dbg !1102
  br i1 %31, label %35, label %39, !dbg !1103

35:                                               ; preds = %30
    #dbg_value(i32 1, !1024, !DIExpression(), !1047)
  %36 = icmp slt i32 %34, 15, !dbg !1104
  br i1 %36, label %37, label %43, !dbg !1107

37:                                               ; preds = %35
  %38 = add nsw i32 %34, 1, !dbg !1108
  store i32 %38, ptr %33, align 4, !dbg !1110
  br label %43, !dbg !1111

39:                                               ; preds = %30
  %40 = icmp eq i32 %34, 0, !dbg !1112
  br i1 %40, label %43, label %41, !dbg !1114

41:                                               ; preds = %39
  %42 = add nsw i32 %34, -1, !dbg !1115
  store i32 %42, ptr %33, align 4, !dbg !1117
    #dbg_value(i32 1, !1024, !DIExpression(), !1047)
  br label %43, !dbg !1118

43:                                               ; preds = %27, %35, %37, %39, %41
  %44 = phi i1 [ false, %27 ], [ true, %37 ], [ true, %35 ], [ false, %39 ], [ true, %41 ], !dbg !1047
    #dbg_value(i32 poison, !1024, !DIExpression(), !1047)
  call void @Vec4_Copy(ptr noundef nonnull %24, ptr noundef nonnull %6) #15, !dbg !1119
  %45 = getelementptr inbounds nuw i8, ptr %7, i64 48, !dbg !1120
  call void @Vec3_Sub(ptr noundef nonnull %45, ptr noundef nonnull %45, ptr noundef nonnull %4) #15, !dbg !1121
    #dbg_value(i32 0, !1031, !DIExpression(), !1047)
    #dbg_value(ptr %0, !1014, !DIExpression(), !1047)
  %46 = icmp sgt i32 %2, 0, !dbg !1122
  br i1 %46, label %47, label %310, !dbg !1123

47:                                               ; preds = %43
  %48 = getelementptr inbounds nuw i8, ptr %5, i64 12
  %49 = getelementptr inbounds nuw i8, ptr %5, i64 4
  %50 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %51 = and i32 %13, 2
  %52 = icmp ne i32 %51, 0
  %53 = getelementptr inbounds nuw i8, ptr %1, i64 32
  %54 = getelementptr inbounds i32, ptr %53, i64 %23
  %55 = and i32 %13, 1
  %56 = icmp eq i32 %55, 0
  %57 = fadd float %15, 4.000000e+00
  %58 = getelementptr inbounds nuw i8, ptr %9, i64 12
  br label %59, !dbg !1123

59:                                               ; preds = %47, %306
  %60 = phi ptr [ %0, %47 ], [ %307, %306 ]
  %61 = phi i32 [ 0, %47 ], [ %308, %306 ]
    #dbg_value(ptr %60, !1014, !DIExpression(), !1047)
    #dbg_value(i32 %61, !1031, !DIExpression(), !1047)
  %62 = call i32 @Port_Rand() #15, !dbg !1124
  %63 = and i32 %62, 511, !dbg !1125
  %64 = add nsw i32 %63, -255, !dbg !1126
  %65 = sitofp i32 %64 to float, !dbg !1127
  %66 = fmul float %65, 0x3F70101000000000, !dbg !1128
  %67 = fmul float %66, 0x3F947AE140000000, !dbg !1129
  %68 = getelementptr inbounds nuw i8, ptr %60, i64 16, !dbg !1130
  %69 = load float, ptr %68, align 4, !dbg !1131
  %70 = fadd float %69, %67, !dbg !1132
  store float %70, ptr %68, align 4, !dbg !1133
  %71 = call i32 @Port_Rand() #15, !dbg !1134
  %72 = and i32 %71, 511, !dbg !1135
  %73 = add nsw i32 %72, -255, !dbg !1136
  %74 = sitofp i32 %73 to float, !dbg !1137
  %75 = fmul float %74, 0x3F70101000000000, !dbg !1138
  %76 = fmul float %75, 0x3F947AE140000000, !dbg !1139
  %77 = getelementptr inbounds nuw i8, ptr %60, i64 20, !dbg !1140
  %78 = load float, ptr %77, align 4, !dbg !1141
  %79 = fadd float %78, %76, !dbg !1142
  store float %79, ptr %77, align 4, !dbg !1143
  %80 = call i32 @Port_Rand() #15, !dbg !1144
  %81 = and i32 %80, 511, !dbg !1145
  %82 = add nsw i32 %81, -255, !dbg !1146
  %83 = sitofp i32 %82 to float, !dbg !1147
  %84 = fmul float %83, 0x3F70101000000000, !dbg !1148
  %85 = fmul float %84, 0x3F947AE140000000, !dbg !1149
  %86 = getelementptr inbounds nuw i8, ptr %60, i64 24, !dbg !1150
  %87 = load float, ptr %86, align 4, !dbg !1151
  %88 = fadd float %87, %85, !dbg !1152
  store float %88, ptr %86, align 4, !dbg !1153
  %89 = load float, ptr %68, align 4, !dbg !1154
  %90 = fcmp olt float %89, 0xBFD9999980000000, !dbg !1156
  br i1 %90, label %91, label %92, !dbg !1157

91:                                               ; preds = %59
  store float 0xBFD9999980000000, ptr %68, align 4, !dbg !1158
  br label %92, !dbg !1160

92:                                               ; preds = %91, %59
  %93 = phi float [ 0xBFD9999980000000, %91 ], [ %89, %59 ]
  %94 = load float, ptr %77, align 4, !dbg !1161
  %95 = fcmp olt float %94, 0xBFD9999980000000, !dbg !1163
  br i1 %95, label %96, label %97, !dbg !1164

96:                                               ; preds = %92
  store float 0xBFD9999980000000, ptr %77, align 4, !dbg !1165
  br label %97, !dbg !1167

97:                                               ; preds = %96, %92
  %98 = phi float [ 0xBFD9999980000000, %96 ], [ %94, %92 ]
  %99 = fcmp olt float %88, 0xBFD9999980000000, !dbg !1168
  br i1 %99, label %100, label %101, !dbg !1170

100:                                              ; preds = %97
  store float 0xBFD9999980000000, ptr %86, align 4, !dbg !1171
  br label %101, !dbg !1173

101:                                              ; preds = %100, %97
  %102 = phi float [ 0xBFD9999980000000, %100 ], [ %88, %97 ]
  %103 = fcmp ogt float %93, 0x3FD9999980000000, !dbg !1174
  br i1 %103, label %104, label %105, !dbg !1176

104:                                              ; preds = %101
  store float 0x3FD9999980000000, ptr %68, align 4, !dbg !1177
  br label %105, !dbg !1179

105:                                              ; preds = %104, %101
  %106 = fcmp ogt float %98, 0x3FD9999980000000, !dbg !1180
  br i1 %106, label %107, label %108, !dbg !1182

107:                                              ; preds = %105
  store float 0x3FD9999980000000, ptr %77, align 4, !dbg !1183
  br label %108, !dbg !1185

108:                                              ; preds = %107, %105
  %109 = fcmp ogt float %102, 0x3FD9999980000000, !dbg !1186
  br i1 %109, label %110, label %111, !dbg !1188

110:                                              ; preds = %108
  store float 0x3FD9999980000000, ptr %86, align 4, !dbg !1189
  br label %111, !dbg !1191

111:                                              ; preds = %110, %108
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef nonnull %60) #15, !dbg !1192
  %112 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1193
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 560, !dbg !1194
  %114 = addrspacecast ptr addrspace(271) %113 to ptr, !dbg !1195
  call void @Vec4_Add(ptr noundef nonnull %5, ptr noundef nonnull %5, ptr noundef %114) #15, !dbg !1196
    #dbg_value(i32 0, !1030, !DIExpression(), !1047)
  call void @Vec4_Add(ptr noundef nonnull %5, ptr noundef nonnull %5, ptr noundef nonnull %68) #15, !dbg !1197
  call void @Mtx_MulVec4(ptr noundef nonnull %5, ptr noundef nonnull %7, ptr noundef nonnull %5) #15, !dbg !1198
  store float 4.000000e+01, ptr %48, align 4, !dbg !1199, !DIAssignID !1200
    #dbg_assign(float 4.000000e+01, !1018, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1200, ptr %48, !DIExpression(), !1047)
    #dbg_value(ptr addrspace(271) poison, !1032, !DIExpression(), !1201)
    #dbg_value(ptr %5, !636, !DIExpression(), !1202)
    #dbg_value(i32 0, !637, !DIExpression(), !1202)
  %115 = load float, ptr %5, align 4, !dbg !1204
  %116 = fcmp ogt float %115, 4.000000e+01, !dbg !1205
  %117 = zext i1 %116 to i32, !dbg !1206
    #dbg_value(i32 %117, !637, !DIExpression(), !1202)
  %118 = fcmp olt float %115, -4.000000e+01, !dbg !1207
  %119 = or disjoint i32 %117, 2, !dbg !1208
  %120 = select i1 %118, i32 %119, i32 %117, !dbg !1208
    #dbg_value(i32 %120, !637, !DIExpression(), !1202)
  %121 = load float, ptr %49, align 4, !dbg !1209
  %122 = fcmp ogt float %121, 4.000000e+01, !dbg !1210
  %123 = or disjoint i32 %120, 4, !dbg !1211
  %124 = select i1 %122, i32 %123, i32 %120, !dbg !1211
    #dbg_value(i32 %124, !637, !DIExpression(), !1202)
  %125 = fcmp olt float %121, -4.000000e+01, !dbg !1212
  %126 = or disjoint i32 %124, 8, !dbg !1213
  %127 = select i1 %125, i32 %126, i32 %124, !dbg !1213
    #dbg_value(i32 %127, !637, !DIExpression(), !1202)
  %128 = load float, ptr %50, align 4, !dbg !1214
  %129 = fcmp ogt float %128, 4.000000e+01, !dbg !1215
  %130 = or i32 %127, 16, !dbg !1216
  %131 = select i1 %129, i32 %130, i32 %127, !dbg !1216
    #dbg_value(i32 %131, !637, !DIExpression(), !1202)
  %132 = fcmp olt float %128, -4.000000e+01, !dbg !1217
  %133 = or i32 %131, 32, !dbg !1218
  %134 = select i1 %132, i32 %133, i32 %131, !dbg !1218
    #dbg_value(i32 %134, !637, !DIExpression(), !1202)
    #dbg_value(i32 %134, !1029, !DIExpression(), !1047)
  %135 = icmp eq i32 %134, 0, !dbg !1219
  br i1 %135, label %199, label %136, !dbg !1220

136:                                              ; preds = %111, %175
  %137 = phi float [ %172, %175 ], [ %128, %111 ]
  %138 = phi float [ %161, %175 ], [ %121, %111 ]
  %139 = phi float [ %149, %175 ], [ %115, %111 ]
  %140 = phi i32 [ %192, %175 ], [ %134, %111 ], !dbg !1201
  %141 = phi i32 [ %194, %175 ], [ 0, %111 ], !dbg !1201
    #dbg_value(i32 %141, !1030, !DIExpression(), !1047)
    #dbg_value(i32 %140, !1029, !DIExpression(), !1047)
  %142 = and i32 %140, 1, !dbg !1221
  %143 = icmp eq i32 %142, 0, !dbg !1224
  %144 = fadd float %139, -8.000000e+01, !dbg !1225
  %145 = select i1 %143, float %139, float %144, !dbg !1225
  %146 = and i32 %140, 2, !dbg !1226
  %147 = icmp eq i32 %146, 0, !dbg !1228
  %148 = fadd float %145, 8.000000e+01, !dbg !1229
  %149 = select i1 %147, float %145, float %148, !dbg !1229
  %150 = and i32 %140, 3, !dbg !1230
  %151 = icmp eq i32 %150, 0, !dbg !1230
  br i1 %151, label %153, label %152, !dbg !1230

152:                                              ; preds = %136
  store float %149, ptr %5, align 4, !dbg !1230
  br label %153, !dbg !1230

153:                                              ; preds = %136, %152
  %154 = and i32 %140, 4, !dbg !1230
  %155 = icmp eq i32 %154, 0, !dbg !1232
  %156 = fadd float %138, -8.000000e+01, !dbg !1233
  %157 = select i1 %155, float %138, float %156, !dbg !1233
  %158 = and i32 %140, 8, !dbg !1234
  %159 = icmp eq i32 %158, 0, !dbg !1236
  %160 = fadd float %157, 8.000000e+01, !dbg !1237
  %161 = select i1 %159, float %157, float %160, !dbg !1237
  %162 = and i32 %140, 12, !dbg !1238
  %163 = icmp eq i32 %162, 0, !dbg !1238
  br i1 %163, label %165, label %164, !dbg !1238

164:                                              ; preds = %153
  store float %161, ptr %49, align 4, !dbg !1238
  br label %165, !dbg !1238

165:                                              ; preds = %153, %164
  %166 = and i32 %140, 16, !dbg !1238
  %167 = icmp eq i32 %166, 0, !dbg !1240
  %168 = fadd float %137, -8.000000e+01, !dbg !1241
  %169 = select i1 %167, float %137, float %168, !dbg !1241
  %170 = icmp samesign ugt i32 %140, 31, !dbg !1242
  %171 = fadd float %169, 8.000000e+01, !dbg !1244
  %172 = select i1 %170, float %171, float %169, !dbg !1244
  %173 = icmp samesign ult i32 %140, 16, !dbg !1245
  br i1 %173, label %175, label %174, !dbg !1247

174:                                              ; preds = %165
  store float %172, ptr %50, align 4, !dbg !1245
  br label %175, !dbg !1245

175:                                              ; preds = %165, %174
    #dbg_value(ptr %5, !636, !DIExpression(), !1248)
    #dbg_value(i32 0, !637, !DIExpression(), !1248)
  %176 = fcmp ogt float %149, 4.000000e+01, !dbg !1245
  %177 = zext i1 %176 to i32, !dbg !1249
    #dbg_value(i32 %177, !637, !DIExpression(), !1248)
  %178 = fcmp olt float %149, -4.000000e+01, !dbg !1250
  %179 = or disjoint i32 %177, 2, !dbg !1251
  %180 = select i1 %178, i32 %179, i32 %177, !dbg !1251
    #dbg_value(i32 %180, !637, !DIExpression(), !1248)
  %181 = fcmp ogt float %161, 4.000000e+01, !dbg !1252
  %182 = or disjoint i32 %180, 4, !dbg !1253
  %183 = select i1 %181, i32 %182, i32 %180, !dbg !1253
    #dbg_value(i32 %183, !637, !DIExpression(), !1248)
  %184 = fcmp olt float %161, -4.000000e+01, !dbg !1254
  %185 = or disjoint i32 %183, 8, !dbg !1255
  %186 = select i1 %184, i32 %185, i32 %183, !dbg !1255
    #dbg_value(i32 %186, !637, !DIExpression(), !1248)
  %187 = fcmp ogt float %172, 4.000000e+01, !dbg !1256
  %188 = or i32 %186, 16, !dbg !1257
  %189 = select i1 %187, i32 %188, i32 %186, !dbg !1257
    #dbg_value(i32 %189, !637, !DIExpression(), !1248)
  %190 = fcmp olt float %172, -4.000000e+01, !dbg !1258
  %191 = or i32 %189, 32, !dbg !1259
  %192 = select i1 %190, i32 %191, i32 %189, !dbg !1259
    #dbg_value(i32 %192, !637, !DIExpression(), !1248)
    #dbg_value(i32 %192, !1029, !DIExpression(), !1047)
  %193 = icmp samesign ugt i32 %141, 64, !dbg !1260
  %194 = add nuw nsw i32 %141, 1
    #dbg_value(i32 %194, !1030, !DIExpression(), !1047)
  %195 = icmp eq i32 %192, 0
  %196 = select i1 %193, i1 true, i1 %195, !dbg !1262
  br i1 %196, label %197, label %136, !dbg !1262, !llvm.loop !1263

197:                                              ; preds = %175
  %198 = getelementptr inbounds nuw i8, ptr %60, i64 48
  store i32 3, ptr %198, align 4, !dbg !1266
  br label %199, !dbg !1267

199:                                              ; preds = %197, %111
  br i1 %26, label %200, label %202, !dbg !1267

200:                                              ; preds = %199
  %201 = getelementptr inbounds nuw i8, ptr %60, i64 48, !dbg !1269
  store i32 0, ptr %201, align 4, !dbg !1271
  br label %202, !dbg !1272

202:                                              ; preds = %200, %199
  call void @Vec3_Add(ptr noundef nonnull %5, ptr noundef nonnull %5, ptr noundef nonnull %4) #15, !dbg !1273
  store float 1.000000e+00, ptr %48, align 4, !dbg !1274, !DIAssignID !1275
    #dbg_assign(float 1.000000e+00, !1018, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1275, ptr %48, !DIExpression(), !1047)
  call void @Mtx_MulVec4(ptr noundef nonnull %5, ptr noundef nonnull %8, ptr noundef nonnull %5) #15, !dbg !1276
  %203 = load float, ptr %49, align 4, !dbg !1277
    #dbg_value(float %203, !1028, !DIExpression(), !1047)
  %204 = fcmp oge float %203, 0.000000e+00
  %205 = select i1 %52, i1 %204, i1 false, !dbg !1278
  %206 = select i1 %205, float 0xC062BFFFE0000000, float %203, !dbg !1278
    #dbg_value(float %206, !1028, !DIExpression(), !1047)
  %207 = fcmp olt float %206, -5.000000e+02, !dbg !1280
  %208 = select i1 %207, float -5.000000e+02, float %206, !dbg !1282
    #dbg_value(float %208, !1028, !DIExpression(), !1047)
  %209 = fdiv float %208, 5.000000e+02, !dbg !1283
  %210 = fadd float %209, 1.000000e+00, !dbg !1284
    #dbg_value(float %210, !1028, !DIExpression(), !1047)
  %211 = call float @Vec3_Dist(ptr noundef nonnull %6, ptr noundef nonnull %5) #15, !dbg !1285
  %212 = fmul float %211, 0x3F829E4120000000, !dbg !1286
    #dbg_value(float %212, !1027, !DIExpression(), !1047)
  %213 = fcmp ogt float %212, 1.000000e+00, !dbg !1287
  br i1 %213, label %225, label %214, !dbg !1289

214:                                              ; preds = %202
  %215 = fcmp olt float %212, 5.000000e-01, !dbg !1290
  br i1 %215, label %216, label %221, !dbg !1292

216:                                              ; preds = %214
  %217 = fcmp ugt float %212, 0x3FB9999980000000, !dbg !1293
  br i1 %217, label %218, label %225, !dbg !1296

218:                                              ; preds = %216
  %219 = fadd float %212, 0xBFB9999980000000, !dbg !1297
  %220 = fmul float %219, 2.500000e+00, !dbg !1299
    #dbg_value(float %220, !1027, !DIExpression(), !1047)
  br label %225

221:                                              ; preds = %214
  %222 = fadd float %212, -5.000000e-01, !dbg !1300
  %223 = fmul float %222, 2.000000e+00, !dbg !1302
  %224 = fsub float 1.000000e+00, %223, !dbg !1303
    #dbg_value(float %224, !1027, !DIExpression(), !1047)
  br label %225

225:                                              ; preds = %216, %202, %221, %218
  %226 = phi float [ %224, %221 ], [ 0.000000e+00, %202 ], [ %220, %218 ], [ 0.000000e+00, %216 ], !dbg !1304
    #dbg_value(float %226, !1027, !DIExpression(), !1047)
  %227 = getelementptr inbounds nuw i8, ptr %60, i64 48, !dbg !1305
  %228 = load i32, ptr %227, align 4, !dbg !1305
  %229 = icmp eq i32 %228, 0, !dbg !1307
  br i1 %229, label %236, label %230, !dbg !1308

230:                                              ; preds = %225
  %231 = sub nsw i32 3, %228, !dbg !1309
  %232 = sitofp i32 %231 to float, !dbg !1311
  %233 = fdiv float %232, 3.000000e+00, !dbg !1312
  %234 = fmul float %226, %233, !dbg !1313
    #dbg_value(float %234, !1027, !DIExpression(), !1047)
  %235 = add nsw i32 %228, -1, !dbg !1314
  store i32 %235, ptr %227, align 4, !dbg !1315
  br label %236, !dbg !1316

236:                                              ; preds = %230, %225
  %237 = phi float [ %234, %230 ], [ %226, %225 ], !dbg !1201
    #dbg_value(float %237, !1027, !DIExpression(), !1047)
  br i1 %44, label %238, label %246, !dbg !1317

238:                                              ; preds = %236
  %239 = load i32, ptr %54, align 4, !dbg !1319
  %240 = icmp eq i32 %239, 0, !dbg !1320
  br i1 %240, label %246, label %241, !dbg !1321

241:                                              ; preds = %238
  %242 = sub nsw i32 30, %239, !dbg !1322
  %243 = sitofp i32 %242 to float, !dbg !1324
  %244 = fdiv float %243, 3.000000e+01, !dbg !1325
  %245 = fmul float %237, %244, !dbg !1326
    #dbg_value(float %245, !1027, !DIExpression(), !1047)
  br label %246, !dbg !1327

246:                                              ; preds = %241, %238, %236
  %247 = phi float [ %245, %241 ], [ %237, %238 ], [ %237, %236 ], !dbg !1201
    #dbg_value(float %247, !1027, !DIExpression(), !1047)
  %248 = fmul float %210, %247, !dbg !1328
    #dbg_value(float %248, !1027, !DIExpression(), !1047)
  br i1 %56, label %259, label %249, !dbg !1329

249:                                              ; preds = %246
  %250 = load float, ptr %49, align 4, !dbg !1331
  %251 = fadd float %57, %250, !dbg !1334
  %252 = fcmp ogt float %251, 0.000000e+00, !dbg !1335
  br i1 %252, label %253, label %259, !dbg !1336

253:                                              ; preds = %249
  %254 = fadd float %15, %250, !dbg !1337
  %255 = fcmp olt float %254, 0.000000e+00, !dbg !1340
  br i1 %255, label %256, label %259, !dbg !1341

256:                                              ; preds = %253
  %257 = fmul float %254, -2.500000e-01, !dbg !1342
  %258 = fmul float %248, %257, !dbg !1344
    #dbg_value(float %258, !1027, !DIExpression(), !1047)
  br label %259, !dbg !1345

259:                                              ; preds = %253, %249, %256, %246
  %260 = phi float [ %258, %256 ], [ %248, %246 ], [ %248, %249 ], [ 0.000000e+00, %253 ], !dbg !1201
    #dbg_value(float %260, !1027, !DIExpression(), !1047)
  %261 = call i32 @StgTint_IsOn(i32 noundef 0) #15, !dbg !1346
  %262 = icmp eq i32 %261, 0, !dbg !1347
  br i1 %262, label %303, label %263, !dbg !1348

263:                                              ; preds = %259
  %264 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1349
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %264, i32 528, !dbg !1350
  %266 = load i32, ptr addrspace(271) %265, align 8, !dbg !1351
    #dbg_value(i32 %266, !1038, !DIExpression(), !1352)
  %267 = getelementptr inbounds nuw i8, ptr addrspace(271) %264, i32 532, !dbg !1353
  %268 = load i32, ptr addrspace(271) %267, align 4, !dbg !1354
    #dbg_value(i32 %268, !1041, !DIExpression(), !1352)
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %264, i32 536, !dbg !1355
  %270 = load i32, ptr addrspace(271) %269, align 8, !dbg !1356
    #dbg_value(i32 %270, !1042, !DIExpression(), !1352)
    #dbg_value(float 1.000000e+02, !1043, !DIExpression(), !1352)
  %271 = call ptr @BtlStage_GetList80() #15, !dbg !1357
  %272 = addrspacecast ptr %271 to ptr addrspace(271), !dbg !1358
    #dbg_value(ptr addrspace(271) %272, !1044, !DIExpression(), !1352)
    #dbg_value(float 1.000000e+00, !1045, !DIExpression(), !1352)
  %273 = icmp eq ptr addrspace(271) %272, null, !dbg !1359
  br i1 %273, label %278, label %274, !dbg !1361

274:                                              ; preds = %263
  %275 = getelementptr inbounds nuw i8, ptr addrspace(271) %272, i32 7, !dbg !1362
  %276 = load i8, ptr addrspace(271) %275, align 1, !dbg !1364
  %277 = uitofp i8 %276 to float, !dbg !1365
    #dbg_value(float %277, !1043, !DIExpression(), !1352)
  br label %278, !dbg !1366

278:                                              ; preds = %274, %263
  %279 = phi float [ %277, %274 ], [ 1.000000e+02, %263 ], !dbg !1352
    #dbg_value(float %279, !1043, !DIExpression(), !1352)
  call void @StgTint_GetColor0(ptr noundef nonnull %9) #15, !dbg !1367
  %280 = load i32, ptr %58, align 4, !dbg !1368
  %281 = icmp eq i32 %280, 0, !dbg !1370
  br i1 %281, label %292, label %282, !dbg !1371

282:                                              ; preds = %278
  %283 = sub nsw i32 %268, %280, !dbg !1372
    #dbg_value(i32 %283, !1041, !DIExpression(), !1352)
  %284 = sub nsw i32 %270, %280, !dbg !1374
    #dbg_value(i32 %284, !1042, !DIExpression(), !1352)
  %285 = sub nsw i32 %266, %280, !dbg !1375
    #dbg_value(i32 %285, !1038, !DIExpression(), !1352)
  %286 = call i32 @llvm.smax.i32(i32 %285, i32 0), !dbg !1376
    #dbg_value(i32 %286, !1038, !DIExpression(), !1352)
  %287 = call i32 @llvm.smax.i32(i32 %283, i32 0), !dbg !1378
    #dbg_value(i32 %287, !1041, !DIExpression(), !1352)
  %288 = call i32 @llvm.smax.i32(i32 %284, i32 0), !dbg !1380
    #dbg_value(i32 %288, !1042, !DIExpression(), !1352)
  %289 = sitofp i32 %280 to float, !dbg !1382
  %290 = fdiv float %289, %279, !dbg !1383
  %291 = fsub float 1.000000e+00, %290, !dbg !1384
    #dbg_value(float %291, !1045, !DIExpression(), !1352)
  br label %292, !dbg !1385

292:                                              ; preds = %282, %278
  %293 = phi i32 [ %286, %282 ], [ %266, %278 ], !dbg !1352
  %294 = phi i32 [ %287, %282 ], [ %268, %278 ], !dbg !1352
  %295 = phi i32 [ %288, %282 ], [ %270, %278 ], !dbg !1352
  %296 = phi float [ %291, %282 ], [ 1.000000e+00, %278 ], !dbg !1352
    #dbg_value(float %296, !1045, !DIExpression(), !1352)
    #dbg_value(i32 %295, !1042, !DIExpression(), !1352)
    #dbg_value(i32 %294, !1041, !DIExpression(), !1352)
    #dbg_value(i32 %293, !1038, !DIExpression(), !1352)
  %297 = getelementptr inbounds nuw i8, ptr %60, i64 32, !dbg !1386
  %298 = sitofp i32 %293 to float, !dbg !1387
  %299 = sitofp i32 %294 to float, !dbg !1388
  %300 = sitofp i32 %295 to float, !dbg !1389
  %301 = fmul float %260, 1.280000e+02, !dbg !1390
  %302 = fmul float %301, %296, !dbg !1391
  call void @Vec4_Set(ptr noundef nonnull %297, float noundef %298, float noundef %299, float noundef %300, float noundef %302) #15, !dbg !1392
  br label %306, !dbg !1393

303:                                              ; preds = %259
  %304 = getelementptr inbounds nuw i8, ptr %60, i64 32, !dbg !1394
  %305 = fmul float %260, 1.280000e+02, !dbg !1396
  call void @Vec4_Set(ptr noundef nonnull %304, float noundef 1.280000e+02, float noundef 1.280000e+02, float noundef 1.280000e+02, float noundef %305) #15, !dbg !1397
  br label %306

306:                                              ; preds = %303, %292
  call void @Vec4_Copy(ptr noundef nonnull %60, ptr noundef nonnull %5) #15, !dbg !1398
  %307 = getelementptr inbounds nuw i8, ptr %60, i64 64, !dbg !1399
    #dbg_value(ptr %307, !1014, !DIExpression(), !1047)
  %308 = add nuw nsw i32 %61, 1, !dbg !1400
    #dbg_value(i32 %308, !1031, !DIExpression(), !1047)
  %309 = icmp eq i32 %308, %2, !dbg !1401
  br i1 %309, label %310, label %59, !dbg !1402, !llvm.loop !1403

310:                                              ; preds = %306, %43
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #16, !dbg !1406
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #16, !dbg !1406
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #16, !dbg !1406
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #16, !dbg !1406
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #16, !dbg !1406
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #16, !dbg !1406
  ret void, !dbg !1407
}

; Function Attrs: noimplicitfloat
declare !dbg !1408 dso_local i32 @BtlScene_IsSecondView() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1409 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1412 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1416 dso_local void @Mtx_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1419 dso_local void @Mtx_InverseRT(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1420 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1423 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1424 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1427 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1428 dso_local float @Vec3_Dist(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1431 dso_local i32 @StgTint_IsOn(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1432 dso_local ptr @BtlStage_GetList80() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1433 dso_local void @StgTint_GetColor0(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftWeatherPtcl_Update() local_unnamed_addr #0 !dbg !1436 {
  %1 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1437
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !1438
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1439
  tail call void @EftTexSet_Keep32(ptr noundef %3, i32 noundef 1, i32 noundef 0) #15, !dbg !1440
  ret void, !dbg !1441
}

; Function Attrs: noimplicitfloat
declare !dbg !1442 dso_local void @EftTexSet_Keep32(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftWeatherPtcl_PostUpdate() local_unnamed_addr #5 !dbg !1445 {
  ret void, !dbg !1446
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftWeather_DrawPtcls(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1447 {
    #dbg_value(ptr %0, !1451, !DIExpression(), !1455)
    #dbg_value(i32 %1, !1452, !DIExpression(), !1455)
  %3 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1456
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !1457
    #dbg_value(ptr addrspace(271) %4, !1453, !DIExpression(), !1455)
  tail call void @Vu0Cur_Push() #15, !dbg !1458
  %5 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1459
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 320, !dbg !1460
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1461
  tail call void @Vu0Cur_LoadMtx(ptr noundef %7) #15, !dbg !1462
    #dbg_value(i32 0, !1454, !DIExpression(), !1455)
  %8 = icmp sgt i32 %1, 0, !dbg !1463
  br i1 %8, label %9, label %24, !dbg !1465

9:                                                ; preds = %2, %9
  %10 = phi i32 [ %22, %9 ], [ 0, %2 ]
  %11 = phi ptr [ %21, %9 ], [ %0, %2 ]
    #dbg_value(i32 %10, !1454, !DIExpression(), !1455)
    #dbg_value(ptr %11, !1451, !DIExpression(), !1455)
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 32, !dbg !1466
  %13 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1468
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 684, !dbg !1469
  %15 = load float, ptr addrspace(271) %14, align 4, !dbg !1469
  %16 = fmul float %15, 1.600000e+01, !dbg !1470
  %17 = getelementptr inbounds nuw i8, ptr %11, i64 52, !dbg !1471
  %18 = load i32, ptr %17, align 4, !dbg !1471
  %19 = getelementptr inbounds %struct.EftTexEntry, ptr addrspace(271) %4, i32 %18, !dbg !1472
  %20 = load i64, ptr addrspace(271) %19, align 8, !dbg !1472
  tail call void @EftGfx_DrawSprite(ptr noundef %11, ptr noundef nonnull %12, float noundef %16, float noundef %16, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00, i32 noundef 0, i32 noundef 0, i64 noundef %20) #15, !dbg !1473
  %21 = getelementptr inbounds nuw i8, ptr %11, i64 64, !dbg !1474
    #dbg_value(ptr %21, !1451, !DIExpression(), !1455)
  %22 = add nuw nsw i32 %10, 1, !dbg !1475
    #dbg_value(i32 %22, !1454, !DIExpression(), !1455)
  %23 = icmp eq i32 %22, %1, !dbg !1476
  br i1 %23, label %24, label %9, !dbg !1477, !llvm.loop !1478

24:                                               ; preds = %9, %2
  tail call void @Vu0Cur_Pop() #15, !dbg !1481
  ret void, !dbg !1482
}

; Function Attrs: noimplicitfloat
declare !dbg !1483 dso_local void @Vu0Cur_Push() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1484 dso_local void @Vu0Cur_LoadMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1485 dso_local void @EftGfx_DrawSprite(ptr noundef, ptr noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, i32 noundef, i32 noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1488 dso_local void @Vu0Cur_Pop() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftWeatherPtcl_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1489 {
    #dbg_value(ptr %0, !1491, !DIExpression(), !1495)
  %2 = tail call i32 @BtlScene_IsSecondView() #15, !dbg !1496
    #dbg_value(i32 %2, !1492, !DIExpression(), !1495)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1497
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1498
    #dbg_value(ptr addrspace(271) %4, !1493, !DIExpression(), !1495)
  %5 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1499
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 676, !dbg !1500
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1501
    #dbg_value(i32 %7, !1494, !DIExpression(), !1495)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 688, !dbg !1502
  %9 = load i32, ptr addrspace(271) %8, align 8, !dbg !1502
  %10 = icmp eq i32 %9, 0, !dbg !1504
  br i1 %10, label %54, label %11, !dbg !1505

11:                                               ; preds = %1
  %12 = tail call ptr @Battle_GetWork() #15, !dbg !1506
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 6640, !dbg !1509
  %14 = load i64, ptr %13, align 8, !dbg !1509
  %15 = and i64 %14, 256, !dbg !1510
  %16 = icmp eq i64 %15, 0, !dbg !1511
  br i1 %16, label %17, label %36, !dbg !1512

17:                                               ; preds = %11
  %18 = tail call i32 @Battle_IsSplitScreen() #15, !dbg !1513
  %19 = icmp eq i32 %18, 0, !dbg !1516
  br i1 %19, label %26, label %20, !dbg !1517

20:                                               ; preds = %17
  %21 = sdiv i32 %7, 2, !dbg !1518
    #dbg_value(i32 %21, !1494, !DIExpression(), !1495)
  %22 = icmp eq i32 %2, 0, !dbg !1520
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 960
  %24 = select i1 %22, ptr addrspace(271) %4, ptr addrspace(271) %23, !dbg !1522
  %25 = select i1 %22, ptr addrspace(271) %4, ptr addrspace(271) %23, !dbg !1522
  br label %28, !dbg !1522

26:                                               ; preds = %17
  %27 = load ptr addrspace(271), ptr %3, align 4, !dbg !1523
  br label %28

28:                                               ; preds = %20, %26
  %29 = phi ptr addrspace(271) [ %27, %26 ], [ %24, %20 ]
  %30 = phi i32 [ %7, %26 ], [ %21, %20 ]
  %31 = phi ptr addrspace(271) [ %4, %26 ], [ %25, %20 ]
  %32 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !1525
  %33 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1525
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 576, !dbg !1525
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !1525
  tail call void @EftWeather_Move(ptr noundef %32, ptr noundef %35, i32 noundef %30) #17, !dbg !1525
  br label %36, !dbg !1526

36:                                               ; preds = %28, %11
  %37 = phi ptr addrspace(271) [ %4, %11 ], [ %31, %28 ], !dbg !1495
  %38 = phi i32 [ %7, %11 ], [ %30, %28 ], !dbg !1495
    #dbg_value(i32 %38, !1494, !DIExpression(), !1495)
    #dbg_value(ptr addrspace(271) %37, !1493, !DIExpression(), !1495)
  %39 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1526
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 8, !dbg !1528
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !1528
  %42 = and i32 %41, 1, !dbg !1529
  %43 = icmp eq i32 %42, 0, !dbg !1530
  br i1 %43, label %44, label %54, !dbg !1531

44:                                               ; preds = %36
    #dbg_value(i32 0, !1532, !DIExpression(), !1535)
  %45 = load ptr addrspace(271), ptr @gEftStage, align 4, !dbg !1539
  %46 = icmp eq ptr addrspace(271) %45, null, !dbg !1541
  br i1 %46, label %54, label %47, !dbg !1542

47:                                               ; preds = %44
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 8, !dbg !1543
  %49 = load i32, ptr addrspace(271) %48, align 8, !dbg !1543
    #dbg_value(i32 %49, !1532, !DIExpression(DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1535)
  %50 = and i32 %49, 2, !dbg !1545
  %51 = icmp eq i32 %50, 0, !dbg !1545
  br i1 %51, label %54, label %52, !dbg !1546

52:                                               ; preds = %47
  %53 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !1547
  tail call void @EftWeather_DrawPtcls(ptr noundef %53, i32 noundef %38) #17, !dbg !1549
  br label %54, !dbg !1550

54:                                               ; preds = %44, %36, %52, %47, %1
  ret void, !dbg !1551
}

; Function Attrs: noimplicitfloat
declare !dbg !1552 dso_local ptr @Battle_GetWork() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1708 dso_local i32 @Battle_IsSplitScreen() local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftStage_IsDrawOn() local_unnamed_addr #6 !dbg !1533 {
    #dbg_value(i32 0, !1532, !DIExpression(), !1709)
  %1 = load ptr addrspace(271), ptr @gEftStage, align 4, !dbg !1710
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !1711
  br i1 %2, label %8, label %3, !dbg !1712

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !1713
  %5 = load i32, ptr addrspace(271) %4, align 8, !dbg !1713
  %6 = lshr i32 %5, 1, !dbg !1714
  %7 = and i32 %6, 1, !dbg !1715
    #dbg_value(i32 %7, !1532, !DIExpression(), !1709)
  br label %8, !dbg !1716

8:                                                ; preds = %3, %0
  %9 = phi i32 [ %7, %3 ], [ 0, %0 ], !dbg !1709
    #dbg_value(i32 %9, !1532, !DIExpression(), !1709)
  ret i32 %9, !dbg !1717
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftWeather_SetCount(i32 noundef %0) local_unnamed_addr #7 !dbg !1718 {
    #dbg_value(i32 %0, !1722, !DIExpression(), !1723)
  %2 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1724
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1726
  br i1 %3, label %6, label %4, !dbg !1727

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 676, !dbg !1728
  store i32 %0, ptr addrspace(271) %5, align 4, !dbg !1730
  br label %6, !dbg !1731

6:                                                ; preds = %4, %1
  ret void, !dbg !1732
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @EftWeather_GetCount() local_unnamed_addr #6 !dbg !1733 {
  %1 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1734
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !1736
  br i1 %2, label %6, label %3, !dbg !1737

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 676, !dbg !1738
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1740
  br label %6, !dbg !1741

6:                                                ; preds = %0, %3
  %7 = phi i32 [ %5, %3 ], [ 0, %0 ], !dbg !1742
  ret i32 %7, !dbg !1743
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftWeather_SetFlags(i32 noundef %0) local_unnamed_addr #7 !dbg !1744 {
    #dbg_value(i32 %0, !1746, !DIExpression(), !1747)
  %2 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1748
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1750
  br i1 %3, label %6, label %4, !dbg !1751

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 680, !dbg !1752
  store i32 %0, ptr addrspace(271) %5, align 8, !dbg !1754
  br label %6, !dbg !1755

6:                                                ; preds = %4, %1
  ret void, !dbg !1756
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @EftWeather_GetFlags() local_unnamed_addr #6 !dbg !1757 {
  %1 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1758
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !1760
  br i1 %2, label %6, label %3, !dbg !1761

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 680, !dbg !1762
  %5 = load i32, ptr addrspace(271) %4, align 8, !dbg !1764
  br label %6, !dbg !1765

6:                                                ; preds = %0, %3
  %7 = phi i32 [ %5, %3 ], [ 0, %0 ], !dbg !1766
  ret i32 %7, !dbg !1767
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @EftWeather_GetWindPtr() local_unnamed_addr #8 !dbg !1768 {
  %1 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1771
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !1773
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 544, !dbg !1774
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1774
  %5 = select i1 %2, ptr null, ptr %4, !dbg !1774
  ret ptr %5, !dbg !1775
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftWeather_SetSize(float noundef %0) local_unnamed_addr #7 !dbg !1776 {
    #dbg_value(float %0, !1780, !DIExpression(), !1781)
  %2 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1782
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1784
  br i1 %3, label %6, label %4, !dbg !1785

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 684, !dbg !1786
  store float %0, ptr addrspace(271) %5, align 4, !dbg !1788
  br label %6, !dbg !1789

6:                                                ; preds = %4, %1
  ret void, !dbg !1790
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @EftWeather_GetSize() local_unnamed_addr #6 !dbg !1791 {
  %1 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1794
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !1796
  br i1 %2, label %6, label %3, !dbg !1797

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 684, !dbg !1798
  %5 = load float, ptr addrspace(271) %4, align 4, !dbg !1800
  br label %6, !dbg !1801

6:                                                ; preds = %0, %3
  %7 = phi float [ %5, %3 ], [ 0.000000e+00, %0 ], !dbg !1802
  ret float %7, !dbg !1803
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftWeather_SetColor(i8 noundef %0, i8 noundef %1, i8 noundef %2) local_unnamed_addr #7 !dbg !1804 {
    #dbg_value(i8 %0, !1808, !DIExpression(), !1811)
    #dbg_value(i8 %1, !1809, !DIExpression(), !1811)
    #dbg_value(i8 %2, !1810, !DIExpression(), !1811)
  %4 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1812
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1814
  br i1 %5, label %15, label %6, !dbg !1815

6:                                                ; preds = %3
  %7 = zext i8 %0 to i32, !dbg !1816
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 528, !dbg !1818
  store i32 %7, ptr addrspace(271) %8, align 8, !dbg !1819
  %9 = zext i8 %1 to i32, !dbg !1820
  %10 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1821
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 532, !dbg !1821
  store i32 %9, ptr addrspace(271) %11, align 4, !dbg !1822
  %12 = zext i8 %2 to i32, !dbg !1823
  %13 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1824
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 536, !dbg !1824
  store i32 %12, ptr addrspace(271) %14, align 8, !dbg !1825
  br label %15, !dbg !1826

15:                                               ; preds = %6, %3
  ret void, !dbg !1827
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftWeather_GetColor(ptr noundef writeonly captures(none) %0) local_unnamed_addr #9 !dbg !1828 {
    #dbg_value(ptr %0, !1830, !DIExpression(), !1831)
  %2 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1832
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1834
  br i1 %3, label %15, label %4, !dbg !1835

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 528, !dbg !1836
  %6 = load i32, ptr addrspace(271) %5, align 8, !dbg !1838
  store i32 %6, ptr %0, align 4, !dbg !1839
  %7 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1840
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 532, !dbg !1840
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1841
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1842
  store i32 %9, ptr %10, align 4, !dbg !1843
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 536, !dbg !1844
  %12 = load i32, ptr addrspace(271) %11, align 8, !dbg !1845
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1846
  store i32 %12, ptr %13, align 4, !dbg !1847
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1848
  store i32 128, ptr %14, align 4, !dbg !1849
  br label %15, !dbg !1850

15:                                               ; preds = %4, %1
  ret void, !dbg !1851
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftWeather_SetWind(float noundef %0, float noundef %1, float noundef %2) local_unnamed_addr #7 !dbg !1852 {
    #dbg_value(float %0, !1856, !DIExpression(), !1859)
    #dbg_value(float %1, !1857, !DIExpression(), !1859)
    #dbg_value(float %2, !1858, !DIExpression(), !1859)
  %4 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1860
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1862
  br i1 %5, label %12, label %6, !dbg !1863

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 544, !dbg !1864
  store float %0, ptr addrspace(271) %7, align 8, !dbg !1866
  %8 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1867
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 548, !dbg !1868
  store float %1, ptr addrspace(271) %9, align 4, !dbg !1869
  %10 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1870
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 552, !dbg !1871
  store float %2, ptr addrspace(271) %11, align 8, !dbg !1872
  br label %12, !dbg !1873

12:                                               ; preds = %6, %3
  ret void, !dbg !1874
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftWeather_GetWind(ptr noundef %0) local_unnamed_addr #0 !dbg !1875 {
    #dbg_value(ptr %0, !1879, !DIExpression(), !1880)
  %2 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1881
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1883
  br i1 %3, label %11, label %4, !dbg !1884

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 544, !dbg !1885
  %6 = load float, ptr addrspace(271) %5, align 8, !dbg !1887
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 548, !dbg !1888
  %8 = load float, ptr addrspace(271) %7, align 4, !dbg !1888
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 552, !dbg !1889
  %10 = load float, ptr addrspace(271) %9, align 8, !dbg !1889
  tail call void @Vec4_Set(ptr noundef %0, float noundef %6, float noundef %8, float noundef %10, float noundef 1.000000e+00) #15, !dbg !1890
  br label %11, !dbg !1891

11:                                               ; preds = %4, %1
  ret void, !dbg !1892
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftWeather_SetCount2(i32 noundef %0) local_unnamed_addr #7 !dbg !1893 {
    #dbg_value(i32 %0, !1895, !DIExpression(), !1896)
  %2 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1897
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1899
  br i1 %3, label %6, label %4, !dbg !1900

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 676, !dbg !1901
  store i32 %0, ptr addrspace(271) %5, align 4, !dbg !1903
  br label %6, !dbg !1904

6:                                                ; preds = %4, %1
  ret void, !dbg !1905
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @EftWeather_GetCount2() local_unnamed_addr #6 !dbg !1906 {
  %1 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1907
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !1909
  br i1 %2, label %6, label %3, !dbg !1910

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 676, !dbg !1911
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1913
  br label %6, !dbg !1914

6:                                                ; preds = %0, %3
  %7 = phi i32 [ %5, %3 ], [ 0, %0 ], !dbg !1915
  ret i32 %7, !dbg !1916
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftWeather_SetFlags2(i32 noundef %0) local_unnamed_addr #7 !dbg !1917 {
    #dbg_value(i32 %0, !1919, !DIExpression(), !1920)
  %2 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1921
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1923
  br i1 %3, label %6, label %4, !dbg !1924

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 680, !dbg !1925
  store i32 %0, ptr addrspace(271) %5, align 8, !dbg !1927
  br label %6, !dbg !1928

6:                                                ; preds = %4, %1
  ret void, !dbg !1929
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @EftWeather_GetFlags2() local_unnamed_addr #6 !dbg !1930 {
  %1 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1931
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !1933
  br i1 %2, label %6, label %3, !dbg !1934

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 680, !dbg !1935
  %5 = load i32, ptr addrspace(271) %4, align 8, !dbg !1937
  br label %6, !dbg !1938

6:                                                ; preds = %0, %3
  %7 = phi i32 [ %5, %3 ], [ 0, %0 ], !dbg !1939
  ret i32 %7, !dbg !1940
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftWeather_SetEnabled(i32 noundef %0) local_unnamed_addr #7 !dbg !1941 {
    #dbg_value(i32 %0, !1943, !DIExpression(), !1944)
  %2 = load ptr addrspace(271), ptr @gEftWeather, align 4, !dbg !1945
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1947
  br i1 %3, label %6, label %4, !dbg !1948

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 688, !dbg !1949
  store i32 %0, ptr addrspace(271) %5, align 8, !dbg !1951
  br label %6, !dbg !1952

6:                                                ; preds = %4, %1
  ret void, !dbg !1953
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStage_Recreate() local_unnamed_addr #0 !dbg !1954 {
  tail call void @BtlScene_FreeLayer0() #15, !dbg !1955
  tail call void @BtlScene_CreateLayer0() #15, !dbg !1956
  tail call void @EftGndDust_InitTemplate() #15, !dbg !1957
  ret void, !dbg !1958
}

; Function Attrs: noimplicitfloat
declare !dbg !1959 dso_local void @BtlScene_FreeLayer0() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1960 dso_local void @BtlScene_CreateLayer0() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1961 dso_local void @EftGndDust_InitTemplate() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStage_ResetAll() local_unnamed_addr #0 !dbg !1962 {
  tail call void @BtlScene_Reset(i32 noundef 0) #15, !dbg !1963
  %1 = load ptr addrspace(271), ptr @gEftStage, align 4, !dbg !1964
  %2 = load ptr addrspace(271), ptr addrspace(271) %1, align 8, !dbg !1968
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1969
  br i1 %3, label %10, label %4, !dbg !1970

4:                                                ; preds = %0
  tail call void @BtlPool_SetCurrent(i32 noundef 2) #15, !dbg !1971
  %5 = load ptr addrspace(271), ptr @gEftStage, align 4, !dbg !1973
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !1974
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1974
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1973
  tail call void @BtlTask_DestroyChildList(ptr noundef %8) #15, !dbg !1975
  %9 = load ptr addrspace(271), ptr @gEftStage, align 4, !dbg !1976
  store ptr addrspace(271) null, ptr addrspace(271) %9, align 8, !dbg !1977
  br label %10, !dbg !1978

10:                                               ; preds = %0, %4
  ret void, !dbg !1979
}

; Function Attrs: noimplicitfloat
declare !dbg !1980 dso_local void @BtlScene_Reset(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStage_FreeKinds() local_unnamed_addr #0 !dbg !1966 {
  %1 = load ptr addrspace(271), ptr @gEftStage, align 4, !dbg !1981
  %2 = load ptr addrspace(271), ptr addrspace(271) %1, align 8, !dbg !1982
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1983
  br i1 %3, label %10, label %4, !dbg !1984

4:                                                ; preds = %0
  tail call void @BtlPool_SetCurrent(i32 noundef 2) #15, !dbg !1985
  %5 = load ptr addrspace(271), ptr @gEftStage, align 4, !dbg !1986
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !1987
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1987
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1986
  tail call void @BtlTask_DestroyChildList(ptr noundef %8) #15, !dbg !1988
  %9 = load ptr addrspace(271), ptr @gEftStage, align 4, !dbg !1989
  store ptr addrspace(271) null, ptr addrspace(271) %9, align 8, !dbg !1990
  br label %10, !dbg !1991

10:                                               ; preds = %4, %0
  ret void, !dbg !1992
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftStage_SetDrawOn(i32 noundef %0) local_unnamed_addr #10 !dbg !1993 {
    #dbg_value(i32 %0, !1995, !DIExpression(), !1996)
  %2 = load ptr addrspace(271), ptr @gEftStage, align 4, !dbg !1997
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1999
  br i1 %3, label %11, label %4, !dbg !2000

4:                                                ; preds = %1
  %5 = icmp eq i32 %0, 0, !dbg !2001
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8, !dbg !2004
  %7 = load i32, ptr addrspace(271) %6, align 8, !dbg !2004
  %8 = and i32 %7, -3, !dbg !2005
  %9 = select i1 %5, i32 0, i32 2, !dbg !2005
  %10 = or disjoint i32 %8, %9, !dbg !2005
  store i32 %10, ptr addrspace(271) %6, align 8, !dbg !2004
  br label %11, !dbg !2006

11:                                               ; preds = %4, %1
  ret void, !dbg !2006
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStage_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !2007 {
    #dbg_value(ptr %0, !2009, !DIExpression(), !2013)
  tail call void @BtlPool_SetCurrent(i32 noundef 2) #15, !dbg !2014
    #dbg_value(i64 88, !2010, !DIExpression(), !2015)
  %2 = tail call i32 @BtlPool_GetCurrent() #15, !dbg !2016
    #dbg_value(i32 %2, !2012, !DIExpression(), !2015)
  %3 = tail call ptr @BtlPool_Alloc(i32 noundef %2, i32 noundef 88) #15, !dbg !2017
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2018
  store ptr addrspace(271) %4, ptr @gEftStage, align 4, !dbg !2019
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 88) #15, !dbg !2020
  %6 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !2021
  %7 = load ptr addrspace(271), ptr @gEftStage, align 4, !dbg !2022
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !2023
  store ptr addrspace(271) %6, ptr addrspace(271) %8, align 4, !dbg !2024
  tail call void @EftStage_CreateKinds() #17, !dbg !2025
    #dbg_value(i32 1, !1995, !DIExpression(), !2026)
  %9 = load ptr addrspace(271), ptr @gEftStage, align 4, !dbg !2028
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !2029
  br i1 %10, label %15, label %11, !dbg !2030

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !2031
  %13 = load i32, ptr addrspace(271) %12, align 8, !dbg !2031
  %14 = or i32 %13, 2, !dbg !2032
  store i32 %14, ptr addrspace(271) %12, align 8, !dbg !2031
  br label %15, !dbg !2033

15:                                               ; preds = %1, %11
  ret void, !dbg !2034
}

; Function Attrs: noimplicitfloat
declare !dbg !2035 dso_local void @BtlPool_SetCurrent(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStage_CreateKinds() local_unnamed_addr #0 !dbg !2036 {
  %1 = load ptr addrspace(271), ptr @gEftStage, align 4, !dbg !2048
  %2 = load ptr addrspace(271), ptr addrspace(271) %1, align 8, !dbg !2050
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !2051
  br i1 %3, label %4, label %58, !dbg !2052

4:                                                ; preds = %0
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !2053
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2053
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !2055
  %8 = tail call ptr @BtlTask_CreateChildList(ptr noundef %7, i32 noundef 10, i32 noundef 0) #15, !dbg !2056
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !2057
  %10 = load ptr addrspace(271), ptr @gEftStage, align 4, !dbg !2058
  store ptr addrspace(271) %9, ptr addrspace(271) %10, align 8, !dbg !2059
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gEftStageKinds to ptr addrspace(271)), !2038, !DIExpression(), !2060)
    #dbg_value(i32 9, !2047, !DIExpression(), !2060)
  br label %11, !dbg !2061

11:                                               ; preds = %4, %28
  %12 = phi i32 [ 9, %4 ], [ %30, %28 ]
  %13 = phi ptr addrspace(271) [ addrspacecast (ptr @gEftStageKinds to ptr addrspace(271)), %4 ], [ %29, %28 ]
    #dbg_value(i32 %12, !2047, !DIExpression(), !2060)
    #dbg_value(ptr addrspace(271) %13, !2038, !DIExpression(), !2060)
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !2062
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !2066
  br i1 %15, label %28, label %16, !dbg !2067

16:                                               ; preds = %11
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !2068
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !2068
  %19 = tail call i32 @EftStage_HasKind(i32 noundef %18) #17, !dbg !2071
  %20 = icmp eq i32 %19, 0, !dbg !2072
  br i1 %20, label %28, label %21, !dbg !2073

21:                                               ; preds = %16
  %22 = load ptr addrspace(271), ptr @gEftStage, align 4, !dbg !2074
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 8, !dbg !2076
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !2074
  %25 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !2077
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !2078
  %27 = tail call ptr @BtlTaskList_AddTail(ptr noundef %24, ptr noundef %26, ptr noundef null) #15, !dbg !2079
  br label %28, !dbg !2080

28:                                               ; preds = %16, %21, %11
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 8, !dbg !2081
    #dbg_value(ptr addrspace(271) %29, !2038, !DIExpression(), !2060)
  %30 = add nsw i32 %12, -1, !dbg !2082
    #dbg_value(i32 %30, !2047, !DIExpression(), !2060)
  %31 = icmp eq i32 %12, 0, !dbg !2083
  br i1 %31, label %32, label %11, !dbg !2084, !llvm.loop !2085

32:                                               ; preds = %28
  %33 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !2088
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 36, !dbg !2101
  %35 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !2102
    #dbg_value(ptr addrspace(271) %35, !2091, !DIExpression(), !2103)
  %36 = tail call i32 @BtlStage_IsReady() #15, !dbg !2104
  %37 = icmp eq i32 %36, 0, !dbg !2105
  br i1 %37, label %58, label %38, !dbg !2106

38:                                               ; preds = %32
  %39 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !2107
  %40 = tail call i32 @BtlScene_GetPackEntrySize(ptr noundef %39, i32 noundef 20) #15, !dbg !2109
  %41 = icmp sgt i32 %40, 0, !dbg !2110
  %42 = load ptr addrspace(271), ptr @gEftStage, align 4, !dbg !2111
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 8, !dbg !2111
  %44 = load i32, ptr addrspace(271) %43, align 8, !dbg !2111
  %45 = and i32 %44, -5, !dbg !2112
  %46 = select i1 %41, i32 4, i32 0, !dbg !2112
  %47 = or disjoint i32 %45, %46, !dbg !2112
  store i32 %47, ptr addrspace(271) %43, align 8, !dbg !2111
  %48 = load ptr addrspace(271), ptr @gEftStage, align 4, !dbg !2113
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 8, !dbg !2114
  %50 = load i32, ptr addrspace(271) %49, align 8, !dbg !2114
  %51 = and i32 %50, 4, !dbg !2115
  %52 = icmp eq i32 %51, 0, !dbg !2116
  br i1 %52, label %58, label %53, !dbg !2117

53:                                               ; preds = %38
  %54 = tail call ptr @BtlScene_GetPackEntry(ptr noundef %39, i32 noundef 20) #15, !dbg !2118
    #dbg_value(ptr %54, !2092, !DIExpression(), !2119)
  %55 = load ptr addrspace(271), ptr @gEftStage, align 4, !dbg !2120
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 16, !dbg !2121
    #dbg_value(ptr addrspace(271) %56, !2098, !DIExpression(), !2119)
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !2122
  tail call void @EftTexSet_Load4(ptr noundef %57, ptr noundef %54) #15, !dbg !2123
  br label %58, !dbg !2124

58:                                               ; preds = %53, %38, %32, %0
  ret void, !dbg !2125
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStage_Term() local_unnamed_addr #0 !dbg !2126 {
  tail call void @BtlPool_SetCurrent(i32 noundef 2) #15, !dbg !2141
  %1 = load ptr addrspace(271), ptr @gEftStage, align 4, !dbg !2142
    #dbg_value(ptr addrspace(271) %1, !2128, !DIExpression(), !2143)
  %2 = tail call i32 @BtlPool_GetCurrent() #15, !dbg !2144
    #dbg_value(i32 %2, !2140, !DIExpression(), !2143)
  %3 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !2145
  tail call void @BtlPool_Free(i32 noundef %2, ptr noundef %3) #15, !dbg !2146
  store ptr addrspace(271) null, ptr @gEftStage, align 4, !dbg !2147
  tail call void @BtlPool_Reset(i32 noundef 2) #15, !dbg !2148
  ret void, !dbg !2149
}

; Function Attrs: noimplicitfloat
declare !dbg !2150 dso_local void @BtlPool_Reset(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftStage_Update() local_unnamed_addr #5 !dbg !2151 {
  ret void, !dbg !2152
}

; Function Attrs: noimplicitfloat
declare !dbg !2153 dso_local void @BtlTask_DestroyChildList(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftStage_HasKind(i32 noundef %0) local_unnamed_addr #0 !dbg !2156 {
    #dbg_value(i32 %0, !2158, !DIExpression(), !2161)
  %2 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !2162
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 36, !dbg !2163
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !2164
    #dbg_value(ptr addrspace(271) %4, !2159, !DIExpression(), !2161)
    #dbg_value(i32 0, !2160, !DIExpression(), !2161)
  switch i32 %0, label %52 [
    i32 -1, label %53
    i32 0, label %5
    i32 2, label %9
    i32 1, label %13
    i32 3, label %17
    i32 4, label %21
    i32 5, label %24
    i32 6, label %27
    i32 7, label %30
    i32 8, label %42
  ], !dbg !2165

5:                                                ; preds = %1
  %6 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2167
  %7 = tail call i32 @BtlScene_GetPackEntrySize(ptr noundef %6, i32 noundef 7) #15, !dbg !2170
  %8 = icmp sgt i32 %7, 0, !dbg !2171
  br label %53, !dbg !2172

9:                                                ; preds = %1
  %10 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2173
  %11 = tail call i32 @BtlScene_GetPackEntrySize(ptr noundef %10, i32 noundef 11) #15, !dbg !2175
  %12 = icmp sgt i32 %11, 0, !dbg !2176
  br label %53, !dbg !2177

13:                                               ; preds = %1
  %14 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2178
  %15 = tail call i32 @BtlScene_GetPackEntrySize(ptr noundef %14, i32 noundef 13) #15, !dbg !2180
  %16 = icmp sgt i32 %15, 0, !dbg !2181
  br label %53, !dbg !2182

17:                                               ; preds = %1
  %18 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2183
  %19 = tail call i32 @BtlScene_GetPackEntrySize(ptr noundef %18, i32 noundef 14) #15, !dbg !2185
  %20 = icmp sgt i32 %19, 0, !dbg !2186
  br label %53, !dbg !2187

21:                                               ; preds = %1
  %22 = tail call ptr @BtlStage_GetFxResB2() #15, !dbg !2188
  %23 = icmp ne ptr %22, null, !dbg !2190
  br label %53, !dbg !2191

24:                                               ; preds = %1
  %25 = tail call ptr @BtlStage_GetFxResC2() #15, !dbg !2192
  %26 = icmp ne ptr %25, null, !dbg !2194
  br label %53, !dbg !2195

27:                                               ; preds = %1
  %28 = tail call ptr @BtlStage_GetFxResA2() #15, !dbg !2196
  %29 = icmp ne ptr %28, null, !dbg !2198
  br label %53, !dbg !2199

30:                                               ; preds = %1
  %31 = tail call ptr @BtlStage_GetList90() #15, !dbg !2200
  %32 = icmp eq ptr %31, null, !dbg !2202
  br i1 %32, label %53, label %33, !dbg !2203

33:                                               ; preds = %30
  %34 = tail call ptr @BtlStage_GetList90() #15, !dbg !2204
  %35 = load i32, ptr %34, align 4, !dbg !2207
  %36 = and i32 %35, 1, !dbg !2208
  %37 = icmp eq i32 %36, 0, !dbg !2209
  br i1 %37, label %53, label %38, !dbg !2210

38:                                               ; preds = %33
  %39 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2211
  %40 = tail call i32 @BtlScene_GetPackEntrySize(ptr noundef %39, i32 noundef 18) #15, !dbg !2214
  %41 = icmp sgt i32 %40, 0, !dbg !2215
  br label %53, !dbg !2216

42:                                               ; preds = %1
  %43 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2217
  %44 = tail call i32 @BtlScene_GetPackEntrySize(ptr noundef %43, i32 noundef 21) #15, !dbg !2219
  %45 = icmp sgt i32 %44, 0, !dbg !2220
  br i1 %45, label %46, label %53, !dbg !2221

46:                                               ; preds = %42
  %47 = tail call i32 @BtlScene_GetPackEntrySize(ptr noundef %43, i32 noundef 22) #15, !dbg !2222
  %48 = icmp sgt i32 %47, 0, !dbg !2225
  br i1 %48, label %49, label %53, !dbg !2226

49:                                               ; preds = %46
  %50 = tail call i32 @BtlScene_GetPackEntrySize(ptr noundef %43, i32 noundef 23) #15, !dbg !2227
  %51 = icmp sgt i32 %50, 0, !dbg !2229
    #dbg_value(i1 %51, !2160, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2161)
  br label %53, !dbg !2230

52:                                               ; preds = %1
    #dbg_value(i32 poison, !2160, !DIExpression(), !2161)
  br label %53, !dbg !2231

53:                                               ; preds = %38, %27, %24, %21, %17, %13, %9, %5, %33, %30, %46, %49, %42, %1, %52
  %54 = phi i1 [ true, %1 ], [ false, %42 ], [ false, %52 ], [ %8, %5 ], [ %29, %27 ], [ %12, %9 ], [ false, %46 ], [ %16, %13 ], [ %51, %49 ], [ %20, %17 ], [ false, %30 ], [ %23, %21 ], [ false, %33 ], [ %26, %24 ], [ %41, %38 ]
  %55 = zext i1 %54 to i32, !dbg !2161
  ret i32 %55, !dbg !2232
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @EftStage_LoadSprite() local_unnamed_addr #0 !dbg !2089 {
  %1 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !2233
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !2234
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !2235
    #dbg_value(ptr addrspace(271) %3, !2091, !DIExpression(), !2236)
  %4 = tail call i32 @BtlStage_IsReady() #15, !dbg !2237
  %5 = icmp eq i32 %4, 0, !dbg !2238
  br i1 %5, label %26, label %6, !dbg !2239

6:                                                ; preds = %0
  %7 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2240
  %8 = tail call i32 @BtlScene_GetPackEntrySize(ptr noundef %7, i32 noundef 20) #15, !dbg !2241
  %9 = icmp sgt i32 %8, 0, !dbg !2242
  %10 = load ptr addrspace(271), ptr @gEftStage, align 4, !dbg !2243
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !2243
  %12 = load i32, ptr addrspace(271) %11, align 8, !dbg !2243
  %13 = and i32 %12, -5, !dbg !2244
  %14 = select i1 %9, i32 4, i32 0, !dbg !2244
  %15 = or disjoint i32 %13, %14, !dbg !2244
  store i32 %15, ptr addrspace(271) %11, align 8, !dbg !2243
  %16 = load ptr addrspace(271), ptr @gEftStage, align 4, !dbg !2245
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 8, !dbg !2246
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !2246
  %19 = and i32 %18, 4, !dbg !2247
  %20 = icmp eq i32 %19, 0, !dbg !2248
  br i1 %20, label %26, label %21, !dbg !2249

21:                                               ; preds = %6
  %22 = tail call ptr @BtlScene_GetPackEntry(ptr noundef %7, i32 noundef 20) #15, !dbg !2250
    #dbg_value(ptr %22, !2092, !DIExpression(), !2251)
  %23 = load ptr addrspace(271), ptr @gEftStage, align 4, !dbg !2252
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16, !dbg !2253
    #dbg_value(ptr addrspace(271) %24, !2098, !DIExpression(), !2251)
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !2254
  tail call void @EftTexSet_Load4(ptr noundef %25, ptr noundef %22) #15, !dbg !2255
  br label %26, !dbg !2256

26:                                               ; preds = %6, %21, %0
  ret i32 undef, !dbg !2257
}

; Function Attrs: noimplicitfloat
declare !dbg !2258 dso_local i32 @BtlScene_GetPackEntrySize(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2261 dso_local ptr @BtlStage_GetFxResA2() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2262 dso_local ptr @BtlStage_GetList90() local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftStage_Nop() local_unnamed_addr #5 !dbg !2266 {
  ret void, !dbg !2267
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @EftStage_GetTintScale() local_unnamed_addr #0 !dbg !2268 {
  %1 = alloca [4 x i32], align 16, !DIAssignID !2272
    #dbg_assign(i1 poison, !2270, !DIExpression(), !2272, ptr %1, !DIExpression(), !2273)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #16, !dbg !2274
    #dbg_value(float 1.000000e+00, !2271, !DIExpression(), !2273)
  call void @StgTint_GetColor0(ptr noundef nonnull %1) #15, !dbg !2275
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !2276
  %3 = load i32, ptr %2, align 4, !dbg !2276
  %4 = sitofp i32 %3 to float, !dbg !2277
  %5 = fdiv float %4, 1.000000e+02, !dbg !2278
  %6 = fsub float 1.000000e+00, %5, !dbg !2279
    #dbg_value(float %6, !2271, !DIExpression(), !2273)
  %7 = fcmp ogt float %6, 1.000000e+00, !dbg !2280
  %8 = select i1 %7, float 1.000000e+00, float %6, !dbg !2282
    #dbg_value(float %8, !2271, !DIExpression(), !2273)
  %9 = fcmp olt float %8, 5.000000e-01, !dbg !2283
  %10 = select i1 %9, float 5.000000e-01, float %8, !dbg !2285
    #dbg_value(float %10, !2271, !DIExpression(), !2273)
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #16, !dbg !2286
  ret float %10, !dbg !2287
}

; Function Attrs: noimplicitfloat
declare !dbg !2288 dso_local i32 @BtlStage_IsReady() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2289 dso_local void @EftTexSet_Load4(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStage_UpdateSprite() local_unnamed_addr #0 !dbg !2293 {
  %1 = tail call i32 @BtlStage_IsReady() #15, !dbg !2294
  %2 = icmp eq i32 %1, 0, !dbg !2296
  br i1 %2, label %12, label %3, !dbg !2297

3:                                                ; preds = %0
  %4 = load ptr addrspace(271), ptr @gEftStage, align 4, !dbg !2298
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !2299
  %6 = load i32, ptr addrspace(271) %5, align 8, !dbg !2299
  %7 = and i32 %6, 4, !dbg !2300
  %8 = icmp eq i32 %7, 0, !dbg !2301
  br i1 %8, label %12, label %9, !dbg !2302

9:                                                ; preds = %3
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !2303
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !2305
  tail call void @EftTexSet_Keep4(ptr noundef %11, i32 noundef 1, i32 noundef 0) #15, !dbg !2306
  br label %12, !dbg !2307

12:                                               ; preds = %9, %3, %0
  ret void, !dbg !2308
}

; Function Attrs: noimplicitfloat
declare !dbg !2309 dso_local void @EftTexSet_Keep4(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStage_DrawSprite(ptr noundef %0) local_unnamed_addr #0 !dbg !2312 {
  %2 = alloca %struct.EftVec, align 16, !DIAssignID !2319
    #dbg_assign(i1 poison, !2315, !DIExpression(), !2319, ptr %2, !DIExpression(), !2320)
    #dbg_value(ptr %0, !2314, !DIExpression(), !2321)
  %3 = tail call i32 @BtlStage_IsReady() #15, !dbg !2322
  %4 = icmp eq i32 %3, 0, !dbg !2323
  br i1 %4, label %18, label %5, !dbg !2324

5:                                                ; preds = %1
  %6 = load ptr addrspace(271), ptr @gEftStage, align 4, !dbg !2325
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !2326
  %8 = load i32, ptr addrspace(271) %7, align 8, !dbg !2326
  %9 = and i32 %8, 4, !dbg !2327
  %10 = icmp eq i32 %9, 0, !dbg !2328
  br i1 %10, label %18, label %11, !dbg !2329

11:                                               ; preds = %5
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #16, !dbg !2330
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %2, ptr noundef nonnull align 16 dereferenceable(16) @__const.EftStage_DrawSprite.color, i64 16, i1 false), !dbg !2331, !DIAssignID !2332
    #dbg_assign(i1 poison, !2315, !DIExpression(), !2332, ptr %2, !DIExpression(), !2320)
    #dbg_value(float 1.600000e+01, !2318, !DIExpression(), !2320)
  tail call void @Vu0Cur_Push() #15, !dbg !2333
  %12 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !2334
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 320, !dbg !2335
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !2336
  tail call void @Vu0Cur_LoadMtx(ptr noundef %14) #15, !dbg !2337
  %15 = load ptr addrspace(271), ptr @gEftStage, align 4, !dbg !2338
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 16, !dbg !2339
  %17 = load i64, ptr addrspace(271) %16, align 8, !dbg !2340
  call void @EftPrim_DrawQuadDepth(ptr noundef %0, ptr noundef nonnull %2, i32 noundef 0, i32 noundef 0, i64 noundef %17, float noundef 1.600000e+01, float noundef 1.600000e+01, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #15, !dbg !2341
  call void @Vu0Cur_Pop() #15, !dbg !2342
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #16, !dbg !2343
  br label %18, !dbg !2344

18:                                               ; preds = %11, %5, %1
  ret void, !dbg !2345
}

; Function Attrs: noimplicitfloat
declare !dbg !2346 dso_local void @EftPrim_DrawQuadDepth(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i64 noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSurf_Init() local_unnamed_addr #0 !dbg !2349 {
    #dbg_value(i64 4992, !2351, !DIExpression(), !2354)
  %1 = tail call i32 @BtlPool_GetCurrent() #15, !dbg !2355
    #dbg_value(i32 %1, !2353, !DIExpression(), !2354)
  %2 = tail call ptr @BtlPool_Alloc(i32 noundef %1, i32 noundef 4992) #15, !dbg !2356
  tail call fastcc void @EftSurf_InitWork(ptr noundef %2) #17, !dbg !2357
  ret void, !dbg !2358
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @EftSurf_InitWork(ptr noundef %0) unnamed_addr #0 !dbg !2359 {
    #dbg_value(ptr %0, !2432, !DIExpression(), !2454)
  %2 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !2455
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 36, !dbg !2456
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !2457
    #dbg_value(ptr addrspace(271) %4, !2433, !DIExpression(), !2454)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 52, !dbg !2458
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !2458
  %7 = and i32 %6, -4, !dbg !2459
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 %7, !dbg !2460
    #dbg_value(ptr addrspace(271) %8, !2434, !DIExpression(), !2454)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !2461
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !2461
  %11 = sub nsw i32 %10, %6, !dbg !2462
    #dbg_value(i32 %11, !2435, !DIExpression(), !2454)
  %12 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !2463
  store ptr addrspace(271) %12, ptr @gEftSurf, align 4, !dbg !2464
  %13 = tail call ptr @memset(ptr noundef %0, i32 noundef 0, i32 noundef 4992) #15, !dbg !2465
  %14 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !2466
  store ptr addrspace(271) %8, ptr addrspace(271) %14, align 8, !dbg !2467
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 64, !dbg !2468
  %16 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !2469
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 4, !dbg !2470
  store ptr addrspace(271) %15, ptr addrspace(271) %17, align 4, !dbg !2471
  %18 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !2472
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 8, !dbg !2473
  store i32 %11, ptr addrspace(271) %19, align 8, !dbg !2474
  %20 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !2475
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 576, !dbg !2476
    #dbg_value(ptr addrspace(271) %21, !2436, !DIExpression(), !2454)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !2477
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !2477
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !2478
    #dbg_value(ptr %24, !2479, !DIExpression(), !2488)
  %25 = ptrtoint ptr %24 to i64, !dbg !2490
  %26 = trunc i64 %25 to i32, !dbg !2490
  %27 = getelementptr inbounds nuw i8, ptr %24, i64 12, !dbg !2491
  %28 = load i32, ptr %27, align 4, !dbg !2492
  %29 = add nsw i32 %28, %26, !dbg !2493
  store i32 %29, ptr %27, align 4, !dbg !2494
  %30 = getelementptr inbounds nuw i8, ptr %24, i64 20, !dbg !2495
  %31 = load ptr addrspace(271), ptr %30, align 4, !dbg !2495
  %32 = ptrtoint ptr addrspace(271) %31 to i32, !dbg !2496
  %33 = add nsw i32 %32, %26, !dbg !2497
  %34 = inttoptr i32 %33 to ptr addrspace(271), !dbg !2498
  store ptr addrspace(271) %34, ptr %30, align 4, !dbg !2499
  %35 = getelementptr inbounds nuw i8, ptr %24, i64 28, !dbg !2500
  %36 = load ptr addrspace(271), ptr %35, align 4, !dbg !2500
  %37 = ptrtoint ptr addrspace(271) %36 to i32, !dbg !2501
  %38 = add nsw i32 %37, %26, !dbg !2502
  %39 = inttoptr i32 %38 to ptr addrspace(271), !dbg !2503
  store ptr addrspace(271) %39, ptr %35, align 4, !dbg !2504
  %40 = getelementptr inbounds nuw i8, ptr %24, i64 4, !dbg !2505
  %41 = load i32, ptr %40, align 4, !dbg !2505
  %42 = icmp eq i32 %41, 4, !dbg !2507
  br i1 %42, label %43, label %47, !dbg !2508

43:                                               ; preds = %1
  %44 = getelementptr inbounds nuw i8, ptr %24, i64 16
    #dbg_value(i32 0, !2487, !DIExpression(), !2488)
    #dbg_value(ptr addrspace(271) %34, !2485, !DIExpression(), !2488)
  %45 = load i32, ptr %44, align 4, !dbg !2509
  %46 = icmp sgt i32 %45, 0, !dbg !2511
  br i1 %46, label %50, label %66, !dbg !2512

47:                                               ; preds = %1
  %48 = getelementptr inbounds nuw i8, ptr %24, i64 24, !dbg !2513
  store i32 0, ptr %48, align 4, !dbg !2515
  %49 = getelementptr inbounds nuw i8, ptr %24, i64 16, !dbg !2516
  store i32 0, ptr %49, align 4, !dbg !2517
  br label %83, !dbg !2518

50:                                               ; preds = %43, %50
  %51 = phi i32 [ %61, %50 ], [ 0, %43 ]
  %52 = phi ptr addrspace(271) [ %60, %50 ], [ %34, %43 ]
    #dbg_value(i32 %51, !2487, !DIExpression(), !2488)
    #dbg_value(ptr addrspace(271) %52, !2485, !DIExpression(), !2488)
  %53 = load i32, ptr addrspace(271) %52, align 8, !dbg !2519
  %54 = add nsw i32 %53, %26, !dbg !2521
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 56, !dbg !2522
  store i32 %54, ptr addrspace(271) %55, align 8, !dbg !2523
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 4, !dbg !2524
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !2524
  %58 = add nsw i32 %57, %26, !dbg !2525
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 60, !dbg !2526
  store i32 %58, ptr addrspace(271) %59, align 4, !dbg !2527
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 64, !dbg !2528
    #dbg_value(ptr addrspace(271) %60, !2485, !DIExpression(), !2488)
  %61 = add nuw nsw i32 %51, 1, !dbg !2529
    #dbg_value(i32 %61, !2487, !DIExpression(), !2488)
  %62 = load i32, ptr %44, align 4, !dbg !2509
  %63 = icmp slt i32 %61, %62, !dbg !2530
  br i1 %63, label %50, label %64, !dbg !2531, !llvm.loop !2532

64:                                               ; preds = %50
  %65 = load ptr addrspace(271), ptr %35, align 4, !dbg !2535
  br label %66, !dbg !2535

66:                                               ; preds = %64, %43
  %67 = phi ptr addrspace(271) [ %65, %64 ], [ %39, %43 ], !dbg !2535
    #dbg_value(ptr addrspace(271) %67, !2486, !DIExpression(), !2488)
    #dbg_value(i32 0, !2487, !DIExpression(), !2488)
  %68 = getelementptr inbounds nuw i8, ptr %24, i64 24
  %69 = load i32, ptr %68, align 4, !dbg !2536
  %70 = icmp sgt i32 %69, 0, !dbg !2538
  br i1 %70, label %71, label %83, !dbg !2539

71:                                               ; preds = %66, %71
  %72 = phi i32 [ %80, %71 ], [ 0, %66 ]
  %73 = phi ptr addrspace(271) [ %79, %71 ], [ %67, %66 ]
    #dbg_value(i32 %72, !2487, !DIExpression(), !2488)
    #dbg_value(ptr addrspace(271) %73, !2486, !DIExpression(), !2488)
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 8, !dbg !2540
  %75 = load ptr addrspace(271), ptr addrspace(271) %74, align 4, !dbg !2540
  %76 = ptrtoint ptr addrspace(271) %75 to i32, !dbg !2542
  %77 = add nsw i32 %76, %26, !dbg !2543
  %78 = inttoptr i32 %77 to ptr addrspace(271), !dbg !2544
  store ptr addrspace(271) %78, ptr addrspace(271) %74, align 4, !dbg !2545
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 96, !dbg !2546
    #dbg_value(ptr addrspace(271) %79, !2486, !DIExpression(), !2488)
  %80 = add nuw nsw i32 %72, 1, !dbg !2547
    #dbg_value(i32 %80, !2487, !DIExpression(), !2488)
  %81 = load i32, ptr %68, align 4, !dbg !2536
  %82 = icmp slt i32 %80, %81, !dbg !2548
  br i1 %82, label %71, label %83, !dbg !2549, !llvm.loop !2550

83:                                               ; preds = %71, %47, %66
  %84 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !2553
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 4, !dbg !2554
  %86 = load ptr addrspace(271), ptr addrspace(271) %85, align 4, !dbg !2555
    #dbg_value(ptr addrspace(271) %86, !2438, !DIExpression(), !2454)
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 24, !dbg !2556
  %88 = load i32, ptr addrspace(271) %87, align 4, !dbg !2557
    #dbg_value(i32 %88, !2452, !DIExpression(), !2454)
    #dbg_value(ptr addrspace(271) poison, !2439, !DIExpression(), !2454)
    #dbg_value(i32 0, !2453, !DIExpression(), !2454)
  %89 = icmp sgt i32 %88, 0, !dbg !2558
  br i1 %89, label %90, label %196, !dbg !2560

90:                                               ; preds = %83
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 28, !dbg !2561
  %92 = load ptr addrspace(271), ptr addrspace(271) %91, align 4, !dbg !2562
    #dbg_value(ptr addrspace(271) %92, !2439, !DIExpression(), !2454)
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4948
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4240
  %95 = addrspacecast ptr addrspace(271) %94 to ptr
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 40
  %97 = addrspacecast ptr addrspace(271) %21 to ptr
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 1792
  %99 = addrspacecast ptr addrspace(271) %98 to ptr
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 3008
  %101 = addrspacecast ptr addrspace(271) %100 to ptr
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4784
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4932
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4936
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4940
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4800
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4804
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4808
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4812
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4816
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4820
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4824
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4828
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4832
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4836
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4840
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4844
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4848
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4852
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4856
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4792
  br label %122, !dbg !2560

122:                                              ; preds = %90, %192
  %123 = phi i32 [ 0, %90 ], [ %193, %192 ]
  %124 = phi ptr addrspace(271) [ %92, %90 ], [ %194, %192 ]
    #dbg_value(i32 %123, !2453, !DIExpression(), !2454)
    #dbg_value(ptr addrspace(271) %124, !2439, !DIExpression(), !2454)
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 32, !dbg !2563
  %126 = load i32, ptr addrspace(271) %125, align 4, !dbg !2563
  %127 = and i32 %126, 2048, !dbg !2566
  %128 = icmp eq i32 %127, 0, !dbg !2567
  br i1 %128, label %192, label %129, !dbg !2568

129:                                              ; preds = %122
  %130 = load i32, ptr addrspace(271) %93, align 4, !dbg !2569
  %131 = and i32 %130, 1, !dbg !2572
  %132 = icmp eq i32 %131, 0, !dbg !2573
  br i1 %132, label %133, label %192, !dbg !2574

133:                                              ; preds = %129
  %134 = load i32, ptr addrspace(271) %96, align 4, !dbg !2575
  %135 = and i32 %134, -4, !dbg !2577
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 %135, !dbg !2578
  %137 = addrspacecast ptr addrspace(271) %136 to ptr, !dbg !2579
  tail call void @EftTexSet_Load34(ptr noundef %95, ptr noundef %137) #15, !dbg !2580
  tail call void @GfxClut_InitPacket(ptr noundef %97, i32 noundef 16000) #15, !dbg !2581
  tail call void @GfxClut_InitPacket(ptr noundef %99, i32 noundef 16004) #15, !dbg !2582
  tail call void @GfxClut_InitPacket(ptr noundef %101, i32 noundef 16008) #15, !dbg !2583
  %138 = load i32, ptr addrspace(271) %102, align 8, !dbg !2584
  %139 = add nsw i32 %138, -4, !dbg !2585
  store i32 %139, ptr addrspace(271) %103, align 4, !dbg !2586
  store i32 %139, ptr addrspace(271) %104, align 8, !dbg !2587
  %140 = add nsw i32 %138, -2, !dbg !2588
  store i32 %140, ptr addrspace(271) %105, align 4, !dbg !2589
  %141 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !2590
  %142 = load ptr addrspace(271), ptr addrspace(271) %141, align 8, !dbg !2591
  %p32fix.1 = addrspacecast ptr addrspace(271) %106 to ptr
  %p32fix.2 = addrspacecast ptr addrspace(271) %142 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(64) %p32fix.1, ptr noundef align 4 dereferenceable(64) %p32fix.2, i64 64, i1 false), !dbg !2592
  %143 = tail call ptr @BtlStage_GetList58() #15, !dbg !2593
  %144 = addrspacecast ptr %143 to ptr addrspace(271), !dbg !2594
    #dbg_value(ptr addrspace(271) %144, !2440, !DIExpression(), !2454)
  %145 = icmp eq ptr addrspace(271) %144, null, !dbg !2595
  br i1 %145, label %146, label %148, !dbg !2597

146:                                              ; preds = %133
  %147 = load float, ptr addrspace(271) %120, align 8, !dbg !2598
  br label %185, !dbg !2597

148:                                              ; preds = %133
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 23, !dbg !2600
  %150 = load i8, ptr addrspace(271) %149, align 1, !dbg !2602
  %151 = uitofp i8 %150 to float, !dbg !2603
  store float %151, ptr addrspace(271) %106, align 8, !dbg !2604
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 24, !dbg !2605
  %153 = load i8, ptr addrspace(271) %152, align 1, !dbg !2606
  %154 = uitofp i8 %153 to float, !dbg !2607
  store float %154, ptr addrspace(271) %107, align 4, !dbg !2608
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 25, !dbg !2609
  %156 = load i8, ptr addrspace(271) %155, align 1, !dbg !2610
  %157 = uitofp i8 %156 to float, !dbg !2611
  store float %157, ptr addrspace(271) %108, align 8, !dbg !2612
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 26, !dbg !2613
  %159 = load i8, ptr addrspace(271) %158, align 1, !dbg !2614
  %160 = uitofp i8 %159 to float, !dbg !2615
  store float %160, ptr addrspace(271) %109, align 4, !dbg !2616
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 27, !dbg !2617
  %162 = load i8, ptr addrspace(271) %161, align 1, !dbg !2618
  %163 = uitofp i8 %162 to float, !dbg !2619
  store float %163, ptr addrspace(271) %110, align 8, !dbg !2620
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 28, !dbg !2621
  %165 = load i8, ptr addrspace(271) %164, align 1, !dbg !2622
  %166 = uitofp i8 %165 to float, !dbg !2623
  store float %166, ptr addrspace(271) %111, align 4, !dbg !2624
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 29, !dbg !2625
  %168 = load i8, ptr addrspace(271) %167, align 1, !dbg !2626
  %169 = uitofp i8 %168 to float, !dbg !2627
  store float %169, ptr addrspace(271) %112, align 8, !dbg !2628
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 30, !dbg !2629
  %171 = load i8, ptr addrspace(271) %170, align 1, !dbg !2630
  %172 = uitofp i8 %171 to float, !dbg !2631
  store float %172, ptr addrspace(271) %113, align 4, !dbg !2632
  %173 = load float, ptr addrspace(271) %144, align 4, !dbg !2633
  store float %173, ptr addrspace(271) %114, align 8, !dbg !2634
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 4, !dbg !2635
  %175 = load float, ptr addrspace(271) %174, align 4, !dbg !2636
  store float %175, ptr addrspace(271) %115, align 4, !dbg !2637
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 8, !dbg !2638
  %177 = load float, ptr addrspace(271) %176, align 4, !dbg !2639
  store float %177, ptr addrspace(271) %116, align 8, !dbg !2640
  store float 1.000000e+00, ptr addrspace(271) %117, align 4, !dbg !2641
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 12, !dbg !2642
  %179 = load float, ptr addrspace(271) %178, align 4, !dbg !2643
  store float %179, ptr addrspace(271) %118, align 8, !dbg !2644
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 20, !dbg !2645
  %181 = load i16, ptr addrspace(271) %180, align 4, !dbg !2646
  %182 = zext i16 %181 to i32, !dbg !2647
  store i32 %182, ptr addrspace(271) %119, align 4, !dbg !2648
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 16, !dbg !2649
  %184 = load float, ptr addrspace(271) %183, align 4, !dbg !2650
  store float %184, ptr addrspace(271) %120, align 8, !dbg !2651
  br label %185, !dbg !2652

185:                                              ; preds = %146, %148
  %186 = phi float [ %147, %146 ], [ %184, %148 ], !dbg !2598
  %187 = fcmp oeq float %186, 0.000000e+00, !dbg !2653
  br i1 %187, label %188, label %189, !dbg !2654

188:                                              ; preds = %185
  store float 1.000000e+03, ptr addrspace(271) %120, align 8, !dbg !2655
  br label %189, !dbg !2657

189:                                              ; preds = %188, %185
  store ptr addrspace(271) %94, ptr addrspace(271) %121, align 8, !dbg !2658
  %190 = load i32, ptr addrspace(271) %93, align 4, !dbg !2659
  %191 = or i32 %190, 9, !dbg !2660
  store i32 %191, ptr addrspace(271) %93, align 4, !dbg !2661
  br label %192, !dbg !2662

192:                                              ; preds = %122, %189, %129
  %193 = add nuw nsw i32 %123, 1, !dbg !2663
    #dbg_value(i32 %193, !2453, !DIExpression(), !2454)
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 96, !dbg !2664
    #dbg_value(ptr addrspace(271) %194, !2439, !DIExpression(), !2454)
  %195 = icmp eq i32 %193, %88, !dbg !2665
  br i1 %195, label %196, label %122, !dbg !2666, !llvm.loop !2667

196:                                              ; preds = %192, %83
  ret void, !dbg !2670
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StageSurfacePreviewInit(i32 noundef %0) local_unnamed_addr #0 !dbg !2671 {
    #dbg_value(i32 %0, !2673, !DIExpression(), !2681)
  %2 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !2682
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 36, !dbg !2683
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !2684
    #dbg_value(ptr addrspace(271) %4, !2674, !DIExpression(), !2681)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !2685
  %6 = icmp ult i32 %0, 60
  %7 = or i1 %6, %5, !dbg !2687
  br i1 %7, label %70, label %8, !dbg !2687

8:                                                ; preds = %1
  %9 = load i32, ptr addrspace(271) %4, align 4, !dbg !2688
  %10 = icmp slt i32 %9, 14, !dbg !2689
  br i1 %10, label %70, label %11, !dbg !2690

11:                                               ; preds = %8
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 52, !dbg !2691
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !2691
  %14 = and i32 %13, -4, !dbg !2692
    #dbg_value(i32 %13, !2675, !DIExpression(DW_OP_constu, 18446744073709551612, DW_OP_and, DW_OP_stack_value), !2681)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !2693
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !2693
  %17 = and i32 %16, -4, !dbg !2694
    #dbg_value(i32 %17, !2676, !DIExpression(), !2681)
  %18 = icmp slt i32 %13, 0, !dbg !2695
  %19 = icmp sgt i32 %17, %0
  %20 = icmp slt i32 %17, %14
  %21 = or i1 %19, %20, !dbg !2697
  %22 = select i1 %18, i1 true, i1 %21, !dbg !2697
  br i1 %22, label %70, label %23, !dbg !2697

23:                                               ; preds = %11
  %24 = sub nsw i32 %17, %14, !dbg !2698
  %25 = icmp ult i32 %24, 96, !dbg !2699
  br i1 %25, label %70, label %26, !dbg !2700

26:                                               ; preds = %23
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 %14, !dbg !2701
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 64, !dbg !2702
    #dbg_value(ptr addrspace(271) %28, !2680, !DIExpression(), !2681)
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !2703
  %30 = icmp eq i32 %29, 862741613, !dbg !2705
  br i1 %30, label %31, label %70, !dbg !2706

31:                                               ; preds = %26
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 68, !dbg !2707
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !2707
  %34 = icmp eq i32 %33, 4, !dbg !2708
  br i1 %34, label %35, label %70, !dbg !2709

35:                                               ; preds = %31
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 88, !dbg !2710
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !2710
  %38 = icmp slt i32 %37, 1, !dbg !2711
  br i1 %38, label %70, label %39, !dbg !2712

39:                                               ; preds = %35
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 80, !dbg !2713
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !2713
  %42 = icmp ugt i32 %41, 34, !dbg !2714
  br i1 %42, label %70, label %43, !dbg !2714

43:                                               ; preds = %39
  %44 = add i32 %24, -64, !dbg !2715
    #dbg_value(i32 %44, !2677, !DIExpression(), !2681)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 92, !dbg !2716
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !2717
  %47 = ptrtoint ptr addrspace(271) %46 to i32, !dbg !2718
    #dbg_value(i32 %47, !2678, !DIExpression(), !2681)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 84, !dbg !2719
  %49 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !2720
  %50 = ptrtoint ptr addrspace(271) %49 to i32, !dbg !2721
    #dbg_value(i32 %50, !2679, !DIExpression(), !2681)
  %51 = icmp ult ptr addrspace(271) %46, inttoptr (i32 32 to ptr addrspace(271)), !dbg !2722
  %52 = icmp slt i32 %44, %47
  %53 = or i1 %51, %52, !dbg !2724
  br i1 %53, label %70, label %54, !dbg !2724

54:                                               ; preds = %43
  %55 = sub nsw i32 %44, %47, !dbg !2725
  %56 = udiv i32 %55, 96, !dbg !2726
  %57 = icmp samesign ugt i32 %37, %56, !dbg !2727
  br i1 %57, label %70, label %58, !dbg !2728

58:                                               ; preds = %54
  %59 = icmp eq i32 %41, 0, !dbg !2729
  br i1 %59, label %68, label %60, !dbg !2731

60:                                               ; preds = %58
  %61 = icmp ult ptr addrspace(271) %49, inttoptr (i32 32 to ptr addrspace(271)), !dbg !2732
  %62 = icmp slt i32 %44, %50
  %63 = or i1 %61, %62, !dbg !2733
  br i1 %63, label %70, label %64, !dbg !2733

64:                                               ; preds = %60
  %65 = sub nsw i32 %44, %50, !dbg !2734
  %66 = lshr i32 %65, 6, !dbg !2735
  %67 = icmp samesign ugt i32 %41, %66, !dbg !2736
  br i1 %67, label %70, label %68, !dbg !2737

68:                                               ; preds = %64, %58
  tail call void @EftVram_Init() #15, !dbg !2738
  %69 = tail call ptr @Heap_Alloc(i32 noundef 4992, i32 noundef 32, i32 noundef 0, i32 noundef 2) #15, !dbg !2739
  tail call fastcc void @EftSurf_InitWork(ptr noundef %69) #17, !dbg !2740
  br label %70, !dbg !2741

70:                                               ; preds = %60, %64, %43, %54, %26, %31, %35, %39, %11, %23, %1, %8, %68
  ret void, !dbg !2742
}

; Function Attrs: noimplicitfloat
declare !dbg !2743 dso_local void @EftVram_Init() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2744 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StageSurfacePreviewDraw() local_unnamed_addr #0 !dbg !2748 {
  %1 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !2749
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !2751
  br i1 %2, label %41, label %3, !dbg !2752

3:                                                ; preds = %0
  %4 = tail call i32 @BtlStage_IsReady() #15, !dbg !2753
  %5 = icmp eq i32 %4, 0, !dbg !2754
  br i1 %5, label %41, label %6, !dbg !2755

6:                                                ; preds = %3
  %7 = tail call i32 @BtlStage_IsReady() #15, !dbg !2756
  %8 = icmp eq i32 %7, 0, !dbg !2760
  br i1 %8, label %25, label %9, !dbg !2761

9:                                                ; preds = %6
  %10 = tail call ptr @Battle_GetWork() #15, !dbg !2762
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 6640, !dbg !2765
  %12 = load i64, ptr %11, align 8, !dbg !2765
  %13 = and i64 %12, 256, !dbg !2766
  %14 = icmp eq i64 %13, 0, !dbg !2767
  br i1 %14, label %15, label %20, !dbg !2768

15:                                               ; preds = %9
  %16 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !2769
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 4, !dbg !2771
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !2771
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !2769
  tail call void @EftSurf_Animate(ptr noundef %19) #17, !dbg !2772
  br label %20, !dbg !2773

20:                                               ; preds = %15, %9
  %21 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !2774
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 4, !dbg !2775
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !2775
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !2774
  tail call void @EftSurf_UpdateTextures(ptr noundef %24) #17, !dbg !2776
  br label %25, !dbg !2777

25:                                               ; preds = %6, %20
  %26 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !2778
  %27 = icmp eq ptr addrspace(271) %26, null, !dbg !2784
  br i1 %27, label %40, label %28, !dbg !2785

28:                                               ; preds = %25
    #dbg_value(ptr addrspace(271) %26, !2782, !DIExpression(DW_OP_plus_uconst, 576, DW_OP_stack_value), !2786)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 4948, !dbg !2787
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !2787
  %31 = and i32 %30, 12, !dbg !2790
  %32 = icmp eq i32 %31, 8, !dbg !2790
  br i1 %32, label %33, label %40, !dbg !2790

33:                                               ; preds = %28
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 4944, !dbg !2791
  %35 = load i32, ptr addrspace(271) %34, align 8, !dbg !2791
  %36 = and i32 %35, 1, !dbg !2795
  %37 = xor i32 %36, 1, !dbg !2795
  store i32 %37, ptr addrspace(271) %34, align 8, !dbg !2796
  tail call void @EftSurf_RenderPalettes() #17, !dbg !2797
  %38 = load i32, ptr addrspace(271) %29, align 4, !dbg !2798
  %39 = or i32 %38, 4, !dbg !2799
  store i32 %39, ptr addrspace(271) %29, align 4, !dbg !2800
  br label %40, !dbg !2801

40:                                               ; preds = %25, %28, %33
  tail call void @EftVram_UploadAll() #15, !dbg !2802
  tail call void @EftVram_Reset() #15, !dbg !2803
  tail call void @EftSurf_DrawMeshes() #17, !dbg !2804
  br label %41, !dbg !2805

41:                                               ; preds = %0, %3, %40
  ret void, !dbg !2806
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSurf_Update() local_unnamed_addr #0 !dbg !2758 {
  %1 = tail call i32 @BtlStage_IsReady() #15, !dbg !2807
  %2 = icmp eq i32 %1, 0, !dbg !2808
  br i1 %2, label %19, label %3, !dbg !2809

3:                                                ; preds = %0
  %4 = tail call ptr @Battle_GetWork() #15, !dbg !2810
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 6640, !dbg !2811
  %6 = load i64, ptr %5, align 8, !dbg !2811
  %7 = and i64 %6, 256, !dbg !2812
  %8 = icmp eq i64 %7, 0, !dbg !2813
  br i1 %8, label %9, label %14, !dbg !2814

9:                                                ; preds = %3
  %10 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !2815
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !2816
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !2816
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !2815
  tail call void @EftSurf_Animate(ptr noundef %13) #17, !dbg !2817
  br label %14, !dbg !2818

14:                                               ; preds = %9, %3
  %15 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !2819
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 4, !dbg !2820
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !2820
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !2819
  tail call void @EftSurf_UpdateTextures(ptr noundef %18) #17, !dbg !2821
  br label %19, !dbg !2822

19:                                               ; preds = %14, %0
  ret void, !dbg !2823
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSurf_BuildPalettes() local_unnamed_addr #0 !dbg !2780 {
  %1 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !2824
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !2825
  br i1 %2, label %15, label %3, !dbg !2826

3:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) %1, !2782, !DIExpression(DW_OP_plus_uconst, 576, DW_OP_stack_value), !2827)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4948, !dbg !2828
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !2828
  %6 = and i32 %5, 12, !dbg !2829
  %7 = icmp eq i32 %6, 8, !dbg !2829
  br i1 %7, label %8, label %15, !dbg !2829

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4944, !dbg !2830
  %10 = load i32, ptr addrspace(271) %9, align 8, !dbg !2830
  %11 = and i32 %10, 1, !dbg !2831
  %12 = xor i32 %11, 1, !dbg !2831
  store i32 %12, ptr addrspace(271) %9, align 8, !dbg !2832
  tail call void @EftSurf_RenderPalettes() #17, !dbg !2833
  %13 = load i32, ptr addrspace(271) %4, align 4, !dbg !2834
  %14 = or i32 %13, 4, !dbg !2835
  store i32 %14, ptr addrspace(271) %4, align 4, !dbg !2836
  br label %15, !dbg !2837

15:                                               ; preds = %3, %8, %0
  ret void, !dbg !2838
}

; Function Attrs: noimplicitfloat
declare !dbg !2839 dso_local void @EftVram_UploadAll() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2840 dso_local void @EftVram_Reset() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSurf_DrawMeshes() local_unnamed_addr #0 !dbg !2841 {
  %1 = alloca [4 x i32], align 16, !DIAssignID !2884
  %2 = alloca [9 x %struct.EftSurfVtx], align 16, !DIAssignID !2885
    #dbg_assign(i1 poison, !2843, !DIExpression(), !2885, ptr %2, !DIExpression(), !2886)
  %3 = alloca [4 x float], align 16, !DIAssignID !2887
    #dbg_assign(i1 poison, !2847, !DIExpression(), !2887, ptr %3, !DIExpression(), !2886)
  %4 = alloca [4 x float], align 16, !DIAssignID !2888
    #dbg_assign(i1 poison, !2848, !DIExpression(), !2888, ptr %4, !DIExpression(), !2886)
  %5 = alloca [2 x i64], align 16, !DIAssignID !2889
    #dbg_assign(i1 poison, !2849, !DIExpression(), !2889, ptr %5, !DIExpression(), !2886)
  %6 = alloca [3 x float], align 4, !DIAssignID !2890
    #dbg_assign(i1 poison, !2850, !DIExpression(), !2890, ptr %6, !DIExpression(), !2886)
  %7 = alloca [3 x [4 x float]], align 16, !DIAssignID !2891
    #dbg_assign(i1 poison, !2851, !DIExpression(), !2891, ptr %7, !DIExpression(), !2886)
  %8 = alloca [4 x float], align 16, !DIAssignID !2892
    #dbg_assign(i1 poison, !2853, !DIExpression(), !2892, ptr %8, !DIExpression(), !2886)
  %9 = alloca float, align 4, !DIAssignID !2893
    #dbg_assign(i1 poison, !2854, !DIExpression(), !2893, ptr %9, !DIExpression(), !2886)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #16, !dbg !2894
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #16, !dbg !2895
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #16, !dbg !2896
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #16, !dbg !2897
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #16, !dbg !2898
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #16, !dbg !2899
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #16, !dbg !2900
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #16, !dbg !2901
  %10 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !2902
    #dbg_value(ptr addrspace(271) %10, !2855, !DIExpression(), !2886)
    #dbg_value(ptr addrspace(271) %10, !2857, !DIExpression(DW_OP_plus_uconst, 576, DW_OP_stack_value), !2886)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4800, !dbg !2903
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4856, !dbg !2904
  %13 = load float, ptr addrspace(271) %12, align 8, !dbg !2904
  %14 = fmul float %13, %13, !dbg !2905
    #dbg_value(float %14, !2858, !DIExpression(), !2886)
  %15 = fdiv float 1.000000e+00, %14, !dbg !2906
    #dbg_value(float %15, !2859, !DIExpression(), !2886)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !2907
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !2907
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 20, !dbg !2908
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !2909
    #dbg_value(ptr addrspace(271) %19, !2860, !DIExpression(), !2886)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 28, !dbg !2910
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !2911
    #dbg_value(ptr addrspace(271) %21, !2861, !DIExpression(), !2886)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 24, !dbg !2912
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !2913
    #dbg_value(i32 %23, !2862, !DIExpression(), !2886)
  %24 = call ptr @memset(ptr noundef nonnull %5, i32 noundef 0, i32 noundef 16) #15, !dbg !2914
  call void @EftGfx_UpdateClipPlanes() #15, !dbg !2915
  %25 = call ptr @EftGfx_GetClipPlanes() #15, !dbg !2916
  %26 = addrspacecast ptr %25 to ptr addrspace(271), !dbg !2917
  %27 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !2918
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 16, !dbg !2919
  store ptr addrspace(271) %26, ptr addrspace(271) %28, align 8, !dbg !2920
  %29 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !2921
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 544, !dbg !2922
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !2923
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef %31) #15, !dbg !2924
  call void @BtlStage_GetWaterLevel(ptr noundef nonnull %9) #15, !dbg !2925
  %32 = load float, ptr %9, align 4, !dbg !2926
  %33 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !2927
  store float %32, ptr %33, align 4, !dbg !2928, !DIAssignID !2929
    #dbg_assign(float %32, !2848, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2929, ptr %33, !DIExpression(), !2886)
    #dbg_assign(i1 poison, !2270, !DIExpression(), !2884, ptr %1, !DIExpression(), !2930)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #16, !dbg !2932
    #dbg_value(float 1.000000e+00, !2271, !DIExpression(), !2930)
  call void @StgTint_GetColor0(ptr noundef nonnull %1) #15, !dbg !2933
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !2934
  %35 = load i32, ptr %34, align 4, !dbg !2934
  %36 = sitofp i32 %35 to float, !dbg !2935
  %37 = fdiv float %36, 1.000000e+02, !dbg !2936
  %38 = fsub float 1.000000e+00, %37, !dbg !2937
    #dbg_value(float %38, !2271, !DIExpression(), !2930)
  %39 = fcmp ogt float %38, 1.000000e+00, !dbg !2938
  %40 = select i1 %39, float 1.000000e+00, float %38, !dbg !2939
    #dbg_value(float %40, !2271, !DIExpression(), !2930)
  %41 = fcmp olt float %40, 5.000000e-01, !dbg !2940
  %42 = select i1 %41, float 5.000000e-01, float %40, !dbg !2941
    #dbg_value(float %42, !2271, !DIExpression(), !2930)
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #16, !dbg !2942
    #dbg_value(float %42, !2863, !DIExpression(), !2886)
    #dbg_value(i32 0, !2943, !DIExpression(), !2950)
    #dbg_value(i32 0, !2946, !DIExpression(), !2950)
    #dbg_value(i32 poison, !2949, !DIExpression(), !2950)
  %43 = call ptr @Dma_BeginDirect() #15, !dbg !2952
  %44 = addrspacecast ptr %43 to ptr addrspace(271), !dbg !2953
    #dbg_value(ptr addrspace(271) %44, !2947, !DIExpression(), !2950)
  store i64 1152921504606879758, ptr addrspace(271) %44, align 8, !dbg !2954
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 8, !dbg !2955
  store i64 14, ptr addrspace(271) %45, align 8, !dbg !2956
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 16, !dbg !2957
    #dbg_value(ptr addrspace(271) %46, !2947, !DIExpression(), !2950)
  store i64 68, ptr addrspace(271) %46, align 8, !dbg !2958
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 24, !dbg !2958
  store i64 66, ptr addrspace(271) %47, align 8, !dbg !2958
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 32, !dbg !2958
    #dbg_value(ptr addrspace(271) %48, !2947, !DIExpression(), !2950)
  store i64 96, ptr addrspace(271) %48, align 8, !dbg !2960
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 40, !dbg !2961
  store i64 20, ptr addrspace(271) %49, align 8, !dbg !2962
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 48, !dbg !2963
    #dbg_value(ptr addrspace(271) %50, !2947, !DIExpression(), !2950)
  store i64 458752, ptr addrspace(271) %50, align 8, !dbg !2964
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 56, !dbg !2965
  store i64 71, ptr addrspace(271) %51, align 8, !dbg !2966
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 64, !dbg !2967
    #dbg_value(ptr addrspace(271) %52, !2947, !DIExpression(), !2950)
  store i64 0, ptr addrspace(271) %52, align 8, !dbg !2968
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 72, !dbg !2969
  store i64 8, ptr addrspace(271) %53, align 8, !dbg !2970
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 80, !dbg !2971
    #dbg_value(ptr addrspace(271) %54, !2947, !DIExpression(), !2950)
  store i64 5117051104, ptr addrspace(271) %54, align 8, !dbg !2972
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 88, !dbg !2973
  store i64 78, ptr addrspace(271) %55, align 8, !dbg !2974
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 96, !dbg !2975
    #dbg_value(ptr addrspace(271) %56, !2947, !DIExpression(), !2950)
  store i64 1, ptr addrspace(271) %56, align 8, !dbg !2976
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 104, !dbg !2977
  store i64 70, ptr addrspace(271) %57, align 8, !dbg !2978
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 112, !dbg !2979
    #dbg_value(ptr addrspace(271) %58, !2947, !DIExpression(), !2950)
  store i64 72, ptr addrspace(271) %58, align 8, !dbg !2980
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 120, !dbg !2981
  store i64 67, ptr addrspace(271) %59, align 8, !dbg !2982
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 128, !dbg !2983
    #dbg_value(ptr addrspace(271) %60, !2947, !DIExpression(), !2950)
  store i64 96, ptr addrspace(271) %60, align 8, !dbg !2984
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 136, !dbg !2985
  store i64 21, ptr addrspace(271) %61, align 8, !dbg !2986
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 144, !dbg !2987
    #dbg_value(ptr addrspace(271) %62, !2947, !DIExpression(), !2950)
  store i64 458752, ptr addrspace(271) %62, align 8, !dbg !2988
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 152, !dbg !2989
  store i64 72, ptr addrspace(271) %63, align 8, !dbg !2990
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 160, !dbg !2991
    #dbg_value(ptr addrspace(271) %64, !2947, !DIExpression(), !2950)
  store i64 0, ptr addrspace(271) %64, align 8, !dbg !2992
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 168, !dbg !2993
  store i64 9, ptr addrspace(271) %65, align 8, !dbg !2994
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 176, !dbg !2995
    #dbg_value(ptr addrspace(271) %66, !2947, !DIExpression(), !2950)
  store i64 5117051104, ptr addrspace(271) %66, align 8, !dbg !2996
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 184, !dbg !2997
  store i64 79, ptr addrspace(271) %67, align 8, !dbg !2998
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 192, !dbg !2999
    #dbg_value(ptr addrspace(271) %68, !2947, !DIExpression(), !2950)
  %69 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !3000
  %70 = and i32 %69, 1, !dbg !3001
  %71 = icmp eq i32 %70, 0, !dbg !3002
  %72 = select i1 %71, i64 524400, i64 524288, !dbg !3003
  store i64 %72, ptr addrspace(271) %68, align 8, !dbg !3004
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 200, !dbg !3005
  store i64 77, ptr addrspace(271) %73, align 8, !dbg !3006
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 208, !dbg !3007
    #dbg_value(ptr addrspace(271) %74, !2947, !DIExpression(), !2950)
  store i64 125344325595136, ptr addrspace(271) %74, align 8, !dbg !3008
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 216, !dbg !3009
  store i64 25, ptr addrspace(271) %75, align 8, !dbg !3010
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 224, !dbg !3011
    #dbg_value(ptr addrspace(271) %76, !2947, !DIExpression(), !2950)
  store i64 125819314623152128, ptr addrspace(271) %76, align 8, !dbg !3012
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 232, !dbg !3013
  store i64 65, ptr addrspace(271) %77, align 8, !dbg !3014
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 240, !dbg !3015
    #dbg_value(ptr addrspace(271) %78, !2947, !DIExpression(), !2950)
  %79 = addrspacecast ptr addrspace(271) %78 to ptr, !dbg !3016
  call void @Dma_EndDirect(ptr noundef %79) #15, !dbg !3017
  %80 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !3018
  call void @Vec3_Scale(ptr noundef nonnull %8, ptr noundef %80, float noundef %42) #15, !dbg !3019
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4812, !dbg !3020
  %82 = load float, ptr addrspace(271) %81, align 4, !dbg !3020
  %83 = fmul float %82, 7.812500e-03, !dbg !3021
  %84 = getelementptr inbounds nuw i8, ptr %8, i64 12, !dbg !3022
  store float %83, ptr %84, align 4, !dbg !3023, !DIAssignID !3024
    #dbg_assign(float %83, !2853, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3024, ptr %84, !DIExpression(), !2886)
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4792, !dbg !3025
  %86 = load ptr addrspace(271), ptr addrspace(271) %85, align 8, !dbg !3025
  %87 = icmp eq ptr addrspace(271) %86, null, !dbg !3027
  br i1 %87, label %108, label %88, !dbg !3028

88:                                               ; preds = %0
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 576, !dbg !3029
    #dbg_value(ptr addrspace(271) %89, !2857, !DIExpression(), !2886)
  %90 = addrspacecast ptr addrspace(271) %89 to ptr, !dbg !3030
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4936, !dbg !3032
  %92 = load i32, ptr addrspace(271) %91, align 8, !dbg !3032
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4944, !dbg !3033
  %94 = load i32, ptr addrspace(271) %93, align 8, !dbg !3033
    #dbg_value(ptr %90, !3034, !DIExpression(), !3041)
    #dbg_value(!DIArgList(i32 %92, i32 %94), !3040, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !3041)
  %95 = getelementptr inbounds nuw i8, ptr %90, i64 4216, !dbg !3043
  %96 = load ptr addrspace(271), ptr %95, align 8, !dbg !3043
  %97 = getelementptr %struct.EftTexEntry, ptr addrspace(271) %96, i32 %92, !dbg !3044
  %98 = getelementptr %struct.EftTexEntry, ptr addrspace(271) %97, i32 %94, !dbg !3044
  %99 = addrspacecast ptr addrspace(271) %98 to ptr, !dbg !3045
  %100 = load i64, ptr %99, align 8, !dbg !3046
  store i64 %100, ptr %5, align 16, !dbg !3047, !DIAssignID !3048
    #dbg_assign(i64 %100, !2849, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !3048, ptr %5, !DIExpression(), !2886)
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4940, !dbg !3049
  %102 = load i32, ptr addrspace(271) %101, align 4, !dbg !3049
    #dbg_value(ptr %90, !3034, !DIExpression(), !3050)
    #dbg_value(!DIArgList(i32 %102, i32 %94), !3040, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !3050)
  %103 = getelementptr %struct.EftTexEntry, ptr addrspace(271) %96, i32 %102, !dbg !3052
  %104 = getelementptr %struct.EftTexEntry, ptr addrspace(271) %103, i32 %94, !dbg !3052
  %105 = addrspacecast ptr addrspace(271) %104 to ptr, !dbg !3053
  %106 = load i64, ptr %105, align 8, !dbg !3054
  %107 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !3055
  store i64 %106, ptr %107, align 8, !dbg !3056, !DIAssignID !3057
    #dbg_assign(i64 %106, !2849, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !3057, ptr %107, !DIExpression(), !2886)
  br label %108, !dbg !3058

108:                                              ; preds = %88, %0
  call void @Vu0Cur_Push() #15, !dbg !3059
  %109 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !3060
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 320, !dbg !3061
  %111 = addrspacecast ptr addrspace(271) %110 to ptr, !dbg !3062
  call void @Vu0Cur_LoadMtx(ptr noundef %111) #15, !dbg !3063
    #dbg_value(i32 0, !2864, !DIExpression(), !2886)
    #dbg_value(ptr addrspace(271) %21, !2861, !DIExpression(), !2886)
  %112 = icmp sgt i32 %23, 0, !dbg !3064
  br i1 %112, label %113, label %285, !dbg !3065

113:                                              ; preds = %108
  %114 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %115 = getelementptr inbounds nuw i8, ptr %6, i64 8
  br label %116, !dbg !3065

116:                                              ; preds = %113, %281
  %117 = phi ptr addrspace(271) [ %21, %113 ], [ %283, %281 ]
  %118 = phi i32 [ 0, %113 ], [ %282, %281 ]
    #dbg_value(ptr addrspace(271) %117, !2861, !DIExpression(), !2886)
    #dbg_value(i32 %118, !2864, !DIExpression(), !2886)
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 32, !dbg !3066
  %120 = load i32, ptr addrspace(271) %119, align 4, !dbg !3067
    #dbg_value(i32 %120, !2870, !DIExpression(), !3068)
    #dbg_value(i64 0, !2866, !DIExpression(), !2886)
  %121 = and i32 %120, 2048, !dbg !3069
  %122 = icmp eq i32 %121, 0, !dbg !3071
  br i1 %122, label %123, label %135, !dbg !3072

123:                                              ; preds = %116
  %124 = load i32, ptr addrspace(271) %117, align 4, !dbg !3073
  %125 = icmp slt i32 %124, 0, !dbg !3076
  br i1 %125, label %281, label %126, !dbg !3077

126:                                              ; preds = %123
  %127 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !3078
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 16, !dbg !3079
  %129 = load i32, ptr addrspace(271) %128, align 4, !dbg !3079
  %130 = icmp slt i32 %124, %129, !dbg !3080
  br i1 %130, label %131, label %281, !dbg !3081

131:                                              ; preds = %126
  %132 = getelementptr inbounds nuw %struct.EftSurfTex, ptr addrspace(271) %19, i32 %124, !dbg !3082
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 40, !dbg !3083
  %134 = load i64, ptr addrspace(271) %133, align 8, !dbg !3084
    #dbg_value(i64 %134, !2866, !DIExpression(), !2886)
  br label %135, !dbg !3085

135:                                              ; preds = %131, %116
  %136 = phi i64 [ 0, %116 ], [ %134, %131 ], !dbg !3068
    #dbg_value(i64 %136, !2866, !DIExpression(), !2886)
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 20, !dbg !3086
  %138 = load float, ptr addrspace(271) %137, align 4, !dbg !3087
    #dbg_value(float %138, !2873, !DIExpression(), !3068)
    #dbg_value(float 1.000000e+00, !2874, !DIExpression(), !3068)
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 24, !dbg !3088
  %140 = load float, ptr addrspace(271) %139, align 4, !dbg !3089
    #dbg_value(float %140, !2875, !DIExpression(), !3068)
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 28, !dbg !3090
  %142 = load i32, ptr addrspace(271) %141, align 4, !dbg !3091
    #dbg_value(i32 %142, !2867, !DIExpression(), !2886)
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 8, !dbg !3092
  %144 = load ptr addrspace(271), ptr addrspace(271) %143, align 4, !dbg !3093
    #dbg_value(ptr addrspace(271) %144, !2876, !DIExpression(), !3068)
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 4, !dbg !3094
  %146 = load i32, ptr addrspace(271) %145, align 4, !dbg !3095
    #dbg_value(i32 %146, !2877, !DIExpression(), !3068)
  %147 = and i32 %120, 96, !dbg !3096
  %148 = icmp eq i32 %147, 0, !dbg !3098
  br i1 %148, label %149, label %281, !dbg !3099

149:                                              ; preds = %135
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 48, !dbg !3100
  %151 = addrspacecast ptr addrspace(271) %150 to ptr, !dbg !3102
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 64, !dbg !3103
  %153 = addrspacecast ptr addrspace(271) %152 to ptr, !dbg !3104
  %154 = call i32 @EftSurf_IsBoxVisible(ptr noundef %151, ptr noundef %153) #17, !dbg !3105
  %155 = icmp eq i32 %154, 0, !dbg !3106
  br i1 %155, label %281, label %156, !dbg !3107

156:                                              ; preds = %149
  %157 = and i32 %120, 512, !dbg !3108
  %158 = icmp eq i32 %157, 0, !dbg !3109
  br i1 %158, label %172, label %159, !dbg !3110

159:                                              ; preds = %156
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 80, !dbg !3111
  %161 = addrspacecast ptr addrspace(271) %160 to ptr, !dbg !3112
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef %161, ptr noundef nonnull %4) #15, !dbg !3113
  %162 = call float @Vec3_Dot(ptr noundef nonnull %3, ptr noundef nonnull %3) #15, !dbg !3114
    #dbg_value(float %162, !2878, !DIExpression(), !3115)
  %163 = fcmp ule float %162, 1.600000e+05, !dbg !3116
  %164 = fcmp ogt float %162, 4.000000e+04
  %165 = and i1 %163, %164, !dbg !3118
  br i1 %165, label %166, label %170, !dbg !3118

166:                                              ; preds = %159
  %167 = fadd float %162, -4.000000e+04, !dbg !3119
  %168 = fdiv float %167, 1.200000e+05, !dbg !3122
  %169 = fsub float 1.000000e+00, %168, !dbg !3123
    #dbg_value(float %169, !2874, !DIExpression(), !3068)
  br label %170, !dbg !3124

170:                                              ; preds = %166, %159
  %171 = phi float [ 1.000000e+00, %159 ], [ %169, %166 ], !dbg !3068
    #dbg_value(float %171, !2874, !DIExpression(), !3068)
  br i1 %163, label %172, label %281

172:                                              ; preds = %170, %156
  %173 = phi float [ %171, %170 ], [ 1.000000e+00, %156 ], !dbg !3125
    #dbg_value(float %173, !2874, !DIExpression(), !3068)
    #dbg_value(i32 1, !2869, !DIExpression(), !2886)
  %174 = and i32 %120, 8, !dbg !3126
  %175 = icmp eq i32 %174, 0, !dbg !3128
  %176 = lshr i32 %120, 3, !dbg !3129
  %177 = and i32 %176, 2, !dbg !3129
  %178 = select i1 %175, i32 %177, i32 1, !dbg !3129
    #dbg_value(i32 %178, !2869, !DIExpression(), !2886)
    #dbg_value(i32 0, !2865, !DIExpression(), !2886)
    #dbg_value(ptr addrspace(271) %144, !2876, !DIExpression(), !3068)
  %179 = icmp sgt i32 %146, 0, !dbg !3130
  br i1 %179, label %180, label %281, !dbg !3131

180:                                              ; preds = %172
  %181 = and i32 %120, 128
  %182 = icmp eq i32 %181, 0
  %183 = and i32 %120, 3072
  %184 = icmp eq i32 %183, 3072
  %185 = and i32 %120, 1024
  %186 = icmp eq i32 %185, 0
  br label %187, !dbg !3131

187:                                              ; preds = %180, %277
  %188 = phi ptr addrspace(271) [ %144, %180 ], [ %279, %277 ]
  %189 = phi i32 [ 0, %180 ], [ %278, %277 ]
    #dbg_value(ptr addrspace(271) %188, !2876, !DIExpression(), !3068)
    #dbg_value(i32 %189, !2865, !DIExpression(), !2886)
  %190 = addrspacecast ptr addrspace(271) %188 to ptr, !dbg !3132
  %191 = call float @Vec3_DistSq(ptr noundef %190, ptr noundef nonnull %4) #15, !dbg !3133
  store float %191, ptr %6, align 4, !dbg !3134, !DIAssignID !3135
    #dbg_assign(float %191, !2850, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3135, ptr %6, !DIExpression(), !2886)
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %188, i32 48, !dbg !3136
  %193 = addrspacecast ptr addrspace(271) %192 to ptr, !dbg !3137
  %194 = call float @Vec3_DistSq(ptr noundef %193, ptr noundef nonnull %4) #15, !dbg !3138
  store float %194, ptr %114, align 4, !dbg !3139, !DIAssignID !3140
    #dbg_assign(float %194, !2850, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3140, ptr %114, !DIExpression(), !2886)
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %188, i32 96, !dbg !3141
  %196 = addrspacecast ptr addrspace(271) %195 to ptr, !dbg !3142
  %197 = call float @Vec3_DistSq(ptr noundef %196, ptr noundef nonnull %4) #15, !dbg !3143
  store float %197, ptr %115, align 4, !dbg !3144, !DIAssignID !3145
    #dbg_assign(float %197, !2850, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3145, ptr %115, !DIExpression(), !2886)
    #dbg_value(i32 1, !2868, !DIExpression(), !2886)
    #dbg_value(i32 0, !2881, !DIExpression(), !3146)
  br label %198, !dbg !3147

198:                                              ; preds = %187, %259
  %199 = phi i64 [ 0, %187 ], [ %262, %259 ]
  %200 = phi i32 [ 1, %187 ], [ %260, %259 ]
    #dbg_value(i64 %199, !2881, !DIExpression(), !3146)
    #dbg_value(i32 %200, !2868, !DIExpression(), !2886)
  %201 = getelementptr inbounds nuw %struct.EftSurfVtx, ptr %2, i64 %199, !dbg !3148
  %202 = trunc nuw nsw i64 %199 to i32, !dbg !3151
  %203 = getelementptr inbounds nuw %struct.EftSurfVtx, ptr addrspace(271) %188, i32 %202, !dbg !3151
  %204 = addrspacecast ptr addrspace(271) %203 to ptr, !dbg !3151
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 16, !dbg !3152
  %206 = addrspacecast ptr addrspace(271) %205 to ptr, !dbg !3153
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 32, !dbg !3154
  %208 = addrspacecast ptr addrspace(271) %207 to ptr, !dbg !3155
  call void @ClipVtx_Set(ptr noundef nonnull %201, ptr noundef %204, ptr noundef %206, ptr noundef %208) #15, !dbg !3156
  %209 = getelementptr inbounds nuw i8, ptr %201, i64 12, !dbg !3157
  store float 1.000000e+00, ptr %209, align 4, !dbg !3158
  %210 = getelementptr inbounds nuw i8, ptr %201, i64 16, !dbg !3159
  %211 = getelementptr inbounds nuw i8, ptr %201, i64 24, !dbg !3160
  store float 1.000000e+00, ptr %211, align 8, !dbg !3161
  %212 = getelementptr inbounds nuw i8, ptr %201, i64 28, !dbg !3162
  store float 1.000000e+00, ptr %212, align 4, !dbg !3163
  br i1 %182, label %225, label %213, !dbg !3164

213:                                              ; preds = %198
  %214 = getelementptr inbounds nuw i8, ptr %201, i64 20, !dbg !3166
  %215 = load float, ptr %214, align 4, !dbg !3166
  %216 = fcmp olt float %215, 5.000000e-01, !dbg !3169
  %217 = call float @Mathf_Sin(float noundef %138) #15, !dbg !3170
  %218 = fmul float %217, 0x3FA9999980000000, !dbg !3170
  %219 = load float, ptr %210, align 16, !dbg !3170
  %220 = fneg float %218, !dbg !3171
  %221 = select i1 %216, float %218, float %220, !dbg !3171
  %222 = fadd float %219, %221, !dbg !3171
  store float %222, ptr %210, align 16, !dbg !3170
  %223 = load float, ptr %214, align 4, !dbg !3172
  %224 = fadd float %140, %223, !dbg !3173
  store float %224, ptr %214, align 4, !dbg !3174
  br label %259, !dbg !3175

225:                                              ; preds = %198
  br i1 %122, label %250, label %226, !dbg !3176

226:                                              ; preds = %225
  %227 = getelementptr inbounds nuw i8, ptr %201, i64 32, !dbg !3178
  call void @Vec4_Copy(ptr noundef nonnull %227, ptr noundef nonnull %8) #15, !dbg !3180
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 44, !dbg !3181
  %229 = load float, ptr addrspace(271) %228, align 4, !dbg !3181
  %230 = getelementptr inbounds nuw i8, ptr %201, i64 44, !dbg !3182
  %231 = load float, ptr %230, align 4, !dbg !3183
  %232 = fmul float %229, %231, !dbg !3184
  store float %232, ptr %230, align 4, !dbg !3185
  %233 = getelementptr inbounds nuw float, ptr %6, i64 %199, !dbg !3186
  %234 = load float, ptr %233, align 4, !dbg !3186
  %235 = fcmp ogt float %234, %14, !dbg !3188
  br i1 %235, label %236, label %237, !dbg !3189

236:                                              ; preds = %226
  store float %14, ptr %233, align 4, !dbg !3190
  br label %237, !dbg !3192

237:                                              ; preds = %236, %226
  %238 = phi float [ %14, %236 ], [ %234, %226 ], !dbg !3193
  %239 = fcmp ogt float %238, 2.025000e+05, !dbg !3195
  %240 = select i1 %239, i32 0, i32 %200, !dbg !3196
    #dbg_value(i32 %240, !2868, !DIExpression(), !2886)
  %241 = fmul float %15, %238, !dbg !3197
  %242 = fsub float 1.000000e+00, %241, !dbg !3198
  %243 = getelementptr inbounds nuw [4 x float], ptr %7, i64 %199, !dbg !3199
  %244 = getelementptr inbounds nuw i8, ptr %243, i64 12, !dbg !3199
  store float %242, ptr %244, align 4, !dbg !3200
  %245 = fcmp ogt float %242, 1.000000e+00, !dbg !3201
  br i1 %245, label %246, label %247, !dbg !3203

246:                                              ; preds = %237
  store float 1.000000e+00, ptr %244, align 4, !dbg !3204
  br label %259, !dbg !3206

247:                                              ; preds = %237
  %248 = fcmp olt float %242, 0.000000e+00, !dbg !3207
  br i1 %248, label %249, label %259, !dbg !3209

249:                                              ; preds = %247
  store float 0.000000e+00, ptr %244, align 4, !dbg !3210
  br label %259, !dbg !3212

250:                                              ; preds = %225
  %251 = load float, ptr %210, align 16, !dbg !3213
  %252 = fadd float %138, %251, !dbg !3215
  store float %252, ptr %210, align 16, !dbg !3216
  %253 = getelementptr inbounds nuw i8, ptr %201, i64 20, !dbg !3217
  %254 = load float, ptr %253, align 4, !dbg !3218
  %255 = fadd float %140, %254, !dbg !3219
  store float %255, ptr %253, align 4, !dbg !3220
  %256 = getelementptr inbounds nuw i8, ptr %201, i64 44, !dbg !3221
  %257 = load float, ptr %256, align 4, !dbg !3222
  %258 = fmul float %173, %257, !dbg !3223
  store float %258, ptr %256, align 4, !dbg !3224
  br label %259

259:                                              ; preds = %250, %247, %249, %246, %213
  %260 = phi i32 [ %200, %213 ], [ %240, %246 ], [ %240, %249 ], [ %240, %247 ], [ %200, %250 ], !dbg !3146
    #dbg_value(i32 %260, !2868, !DIExpression(), !2886)
  %261 = getelementptr inbounds nuw i8, ptr %201, i64 32, !dbg !3225
  call void @Vec3_Scale(ptr noundef nonnull %261, ptr noundef nonnull %261, float noundef %42) #15, !dbg !3226
  %262 = add nuw nsw i64 %199, 1, !dbg !3227
    #dbg_value(i64 %262, !2881, !DIExpression(), !3146)
  %263 = icmp eq i64 %262, 3, !dbg !3228
  br i1 %263, label %264, label %198, !dbg !3229, !llvm.loop !3230

264:                                              ; preds = %259
  br i1 %184, label %265, label %269, !dbg !3233

265:                                              ; preds = %264
  %266 = icmp eq i32 %260, 0, !dbg !3235
  br i1 %266, label %268, label %267, !dbg !3238

267:                                              ; preds = %265
  call void @EftSurf_DrawReflectTriClipped(ptr noundef nonnull %2, ptr noundef nonnull %5, ptr noundef nonnull %7) #17, !dbg !3239
  br label %277, !dbg !3241

268:                                              ; preds = %265
  call void @EftSurf_DrawReflectTri(ptr noundef nonnull %2, ptr noundef nonnull %5, ptr noundef nonnull %7) #17, !dbg !3242
  br label %277

269:                                              ; preds = %264
  br i1 %186, label %274, label %270, !dbg !3244

270:                                              ; preds = %269
  %271 = icmp eq i32 %260, 0, !dbg !3246
  br i1 %271, label %273, label %272, !dbg !3249

272:                                              ; preds = %270
  call void @EftSurf_DrawTriClipped(ptr noundef nonnull %2, i64 noundef %136) #17, !dbg !3250
  br label %277, !dbg !3252

273:                                              ; preds = %270
  call void @EftSurf_DrawTri(ptr noundef nonnull %2, i64 noundef %136) #17, !dbg !3253
  br label %277

274:                                              ; preds = %269
  br i1 %122, label %276, label %275, !dbg !3255

275:                                              ; preds = %274
  call void @EftSurf_DrawPolyOtClipped(ptr noundef nonnull %2, i32 noundef 0, ptr noundef nonnull %5, ptr noundef nonnull %7, i32 noundef %142) #15, !dbg !3257
  br label %277, !dbg !3259

276:                                              ; preds = %274
  call void @EftSurf_DrawTriOtClipped(ptr noundef nonnull %2, i32 noundef %178, i32 poison, i32 noundef 0, i64 noundef %136, i32 noundef %142) #17, !dbg !3260
  br label %277

277:                                              ; preds = %273, %272, %276, %275, %267, %268
  %278 = add nuw nsw i32 %189, 1, !dbg !3262
    #dbg_value(i32 %278, !2865, !DIExpression(), !2886)
  %279 = getelementptr inbounds nuw i8, ptr addrspace(271) %188, i32 144, !dbg !3263
    #dbg_value(ptr addrspace(271) %279, !2876, !DIExpression(), !3068)
  %280 = icmp eq i32 %278, %146, !dbg !3264
  br i1 %280, label %281, label %187, !dbg !3265, !llvm.loop !3266

281:                                              ; preds = %277, %172, %149, %135, %123, %126, %170
  %282 = add nuw nsw i32 %118, 1, !dbg !3269
    #dbg_value(i32 %282, !2864, !DIExpression(), !2886)
  %283 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 96, !dbg !3270
    #dbg_value(ptr addrspace(271) %283, !2861, !DIExpression(), !2886)
  %284 = icmp eq i32 %282, %23, !dbg !3271
  br i1 %284, label %285, label %116, !dbg !3272, !llvm.loop !3273

285:                                              ; preds = %281, %108
    #dbg_value(i32 0, !3276, !DIExpression(), !3281)
    #dbg_value(i1 true, !3280, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3281)
  %286 = call ptr @Dma_BeginDirect() #15, !dbg !3283
  %287 = addrspacecast ptr %286 to ptr addrspace(271), !dbg !3284
    #dbg_value(ptr addrspace(271) %287, !3279, !DIExpression(), !3281)
  store i64 1152921504606879755, ptr addrspace(271) %287, align 8, !dbg !3285
  %288 = getelementptr inbounds nuw i8, ptr addrspace(271) %287, i32 8, !dbg !3286
  store i64 14, ptr addrspace(271) %288, align 8, !dbg !3287
  %289 = getelementptr inbounds nuw i8, ptr addrspace(271) %287, i32 16, !dbg !3288
    #dbg_value(ptr addrspace(271) %289, !3279, !DIExpression(), !3281)
  store i64 68, ptr addrspace(271) %289, align 8, !dbg !3289
  %290 = getelementptr inbounds nuw i8, ptr addrspace(271) %287, i32 24, !dbg !3290
  store i64 66, ptr addrspace(271) %290, align 8, !dbg !3291
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %287, i32 32, !dbg !3292
    #dbg_value(ptr addrspace(271) %291, !3279, !DIExpression(), !3281)
  store i64 96, ptr addrspace(271) %291, align 8, !dbg !3293
  %292 = getelementptr inbounds nuw i8, ptr addrspace(271) %287, i32 40, !dbg !3294
  store i64 20, ptr addrspace(271) %292, align 8, !dbg !3295
  %293 = getelementptr inbounds nuw i8, ptr addrspace(271) %287, i32 48, !dbg !3296
    #dbg_value(ptr addrspace(271) %293, !3279, !DIExpression(), !3281)
  store i64 327680, ptr addrspace(271) %293, align 8, !dbg !3297
  %294 = getelementptr inbounds nuw i8, ptr addrspace(271) %287, i32 56, !dbg !3298
  store i64 71, ptr addrspace(271) %294, align 8, !dbg !3299
  %295 = getelementptr inbounds nuw i8, ptr addrspace(271) %287, i32 64, !dbg !3300
    #dbg_value(ptr addrspace(271) %295, !3279, !DIExpression(), !3281)
  store i64 5, ptr addrspace(271) %295, align 8, !dbg !3301
  %296 = getelementptr inbounds nuw i8, ptr addrspace(271) %287, i32 72, !dbg !3302
  store i64 8, ptr addrspace(271) %296, align 8, !dbg !3303
  %297 = getelementptr inbounds nuw i8, ptr addrspace(271) %287, i32 80, !dbg !3304
    #dbg_value(ptr addrspace(271) %297, !3279, !DIExpression(), !3281)
  store i64 822083808, ptr addrspace(271) %297, align 8, !dbg !3305
  %298 = getelementptr inbounds nuw i8, ptr addrspace(271) %287, i32 88, !dbg !3306
  store i64 78, ptr addrspace(271) %298, align 8, !dbg !3307
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %287, i32 96, !dbg !3308
    #dbg_value(ptr addrspace(271) %299, !3279, !DIExpression(), !3281)
  store i64 1, ptr addrspace(271) %299, align 8, !dbg !3309
  %300 = getelementptr inbounds nuw i8, ptr addrspace(271) %287, i32 104, !dbg !3310
  store i64 70, ptr addrspace(271) %300, align 8, !dbg !3311
  %301 = getelementptr inbounds nuw i8, ptr addrspace(271) %287, i32 112, !dbg !3312
    #dbg_value(ptr addrspace(271) %301, !3279, !DIExpression(), !3281)
  store i64 68, ptr addrspace(271) %301, align 8, !dbg !3313
  %302 = getelementptr inbounds nuw i8, ptr addrspace(271) %287, i32 120, !dbg !3314
  store i64 67, ptr addrspace(271) %302, align 8, !dbg !3315
  %303 = getelementptr inbounds nuw i8, ptr addrspace(271) %287, i32 128, !dbg !3316
    #dbg_value(ptr addrspace(271) %303, !3279, !DIExpression(), !3281)
  store i64 96, ptr addrspace(271) %303, align 8, !dbg !3317
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %287, i32 136, !dbg !3318
  store i64 21, ptr addrspace(271) %304, align 8, !dbg !3319
  %305 = getelementptr inbounds nuw i8, ptr addrspace(271) %287, i32 144, !dbg !3320
    #dbg_value(ptr addrspace(271) %305, !3279, !DIExpression(), !3281)
  store i64 327680, ptr addrspace(271) %305, align 8, !dbg !3321
  %306 = getelementptr inbounds nuw i8, ptr addrspace(271) %287, i32 152, !dbg !3322
  store i64 72, ptr addrspace(271) %306, align 8, !dbg !3323
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %287, i32 160, !dbg !3324
    #dbg_value(ptr addrspace(271) %307, !3279, !DIExpression(), !3281)
  store i64 5, ptr addrspace(271) %307, align 8, !dbg !3325
  %308 = getelementptr inbounds nuw i8, ptr addrspace(271) %287, i32 168, !dbg !3326
  store i64 9, ptr addrspace(271) %308, align 8, !dbg !3327
  %309 = getelementptr inbounds nuw i8, ptr addrspace(271) %287, i32 176, !dbg !3328
    #dbg_value(ptr addrspace(271) %309, !3279, !DIExpression(), !3281)
  store i64 822083808, ptr addrspace(271) %309, align 8, !dbg !3329
  %310 = getelementptr inbounds nuw i8, ptr addrspace(271) %287, i32 184, !dbg !3330
  store i64 79, ptr addrspace(271) %310, align 8, !dbg !3331
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %287, i32 192, !dbg !3332
    #dbg_value(ptr addrspace(271) %311, !3279, !DIExpression(), !3281)
  %312 = addrspacecast ptr addrspace(271) %311 to ptr, !dbg !3333
  call void @Dma_EndDirect(ptr noundef %312) #15, !dbg !3334
  call void @Vu0Cur_Pop() #15, !dbg !3335
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #16, !dbg !3336
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #16, !dbg !3336
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #16, !dbg !3336
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #16, !dbg !3336
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #16, !dbg !3336
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #16, !dbg !3336
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #16, !dbg !3336
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #16, !dbg !3336
  ret void, !dbg !3337
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StageSurfacePreviewTerm() local_unnamed_addr #0 !dbg !3338 {
  %1 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !3339
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !3341
  br i1 %2, label %73, label %3, !dbg !3342

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !3343
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !3343
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !3345
    #dbg_value(ptr %6, !3346, !DIExpression(), !3352)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 20, !dbg !3354
    #dbg_value(ptr addrspace(271) poison, !3349, !DIExpression(), !3352)
    #dbg_value(i32 0, !3351, !DIExpression(), !3352)
  %8 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %9 = load i32, ptr %8, align 4, !dbg !3355
  %10 = icmp sgt i32 %9, 0, !dbg !3357
  br i1 %10, label %11, label %29, !dbg !3358

11:                                               ; preds = %3
  %12 = load ptr addrspace(271), ptr %7, align 4, !dbg !3359
    #dbg_value(ptr addrspace(271) %12, !3349, !DIExpression(), !3352)
  %13 = ptrtoint ptr %6 to i64
  %14 = trunc i64 %13 to i32
  br label %15, !dbg !3358

15:                                               ; preds = %15, %11
  %16 = phi i32 [ 0, %11 ], [ %26, %15 ]
  %17 = phi ptr addrspace(271) [ %12, %11 ], [ %25, %15 ]
    #dbg_value(i32 %16, !3351, !DIExpression(), !3352)
    #dbg_value(ptr addrspace(271) %17, !3349, !DIExpression(), !3352)
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !3360
  %19 = sub nsw i32 %14, %18, !dbg !3362
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 56, !dbg !3363
  store i32 %19, ptr addrspace(271) %20, align 8, !dbg !3364
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !3365
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !3365
  %23 = sub nsw i32 %14, %22, !dbg !3366
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 60, !dbg !3367
  store i32 %23, ptr addrspace(271) %24, align 4, !dbg !3368
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 64, !dbg !3369
    #dbg_value(ptr addrspace(271) %25, !3349, !DIExpression(), !3352)
  %26 = add nuw nsw i32 %16, 1, !dbg !3370
    #dbg_value(i32 %26, !3351, !DIExpression(), !3352)
  %27 = load i32, ptr %8, align 4, !dbg !3355
  %28 = icmp slt i32 %26, %27, !dbg !3371
  br i1 %28, label %15, label %29, !dbg !3372, !llvm.loop !3373

29:                                               ; preds = %15, %3
  %30 = getelementptr inbounds nuw i8, ptr %6, i64 28, !dbg !3376
    #dbg_value(ptr addrspace(271) poison, !3350, !DIExpression(), !3352)
    #dbg_value(i32 0, !3351, !DIExpression(), !3352)
  %31 = getelementptr inbounds nuw i8, ptr %6, i64 24
  %32 = load i32, ptr %31, align 4, !dbg !3377
  %33 = icmp sgt i32 %32, 0, !dbg !3379
  br i1 %33, label %37, label %34, !dbg !3380

34:                                               ; preds = %29
  %35 = ptrtoint ptr %6 to i64, !dbg !3381
  %36 = trunc i64 %35 to i32, !dbg !3381
  br label %53, !dbg !3380

37:                                               ; preds = %29
  %38 = load ptr addrspace(271), ptr %30, align 4, !dbg !3382
    #dbg_value(ptr addrspace(271) %38, !3350, !DIExpression(), !3352)
  %39 = ptrtoint ptr %6 to i64
  %40 = trunc i64 %39 to i32
  br label %41, !dbg !3380

41:                                               ; preds = %41, %37
  %42 = phi i32 [ 0, %37 ], [ %50, %41 ]
  %43 = phi ptr addrspace(271) [ %38, %37 ], [ %49, %41 ]
    #dbg_value(i32 %42, !3351, !DIExpression(), !3352)
    #dbg_value(ptr addrspace(271) %43, !3350, !DIExpression(), !3352)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 8, !dbg !3383
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !3383
  %46 = ptrtoint ptr addrspace(271) %45 to i32, !dbg !3385
  %47 = sub nsw i32 %46, %40, !dbg !3386
  %48 = inttoptr i32 %47 to ptr addrspace(271), !dbg !3387
  store ptr addrspace(271) %48, ptr addrspace(271) %44, align 4, !dbg !3388
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 96, !dbg !3389
    #dbg_value(ptr addrspace(271) %49, !3350, !DIExpression(), !3352)
  %50 = add nuw nsw i32 %42, 1, !dbg !3390
    #dbg_value(i32 %50, !3351, !DIExpression(), !3352)
  %51 = load i32, ptr %31, align 4, !dbg !3377
  %52 = icmp slt i32 %50, %51, !dbg !3391
  br i1 %52, label %41, label %53, !dbg !3392, !llvm.loop !3393

53:                                               ; preds = %41, %34
  %54 = phi i32 [ %36, %34 ], [ %40, %41 ], !dbg !3381
  %55 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !3396
  %56 = load i32, ptr %55, align 4, !dbg !3397
  %57 = sub nsw i32 %56, %54, !dbg !3398
  store i32 %57, ptr %55, align 4, !dbg !3399
  %58 = load ptr addrspace(271), ptr %7, align 4, !dbg !3400
  %59 = ptrtoint ptr addrspace(271) %58 to i32, !dbg !3401
  %60 = sub nsw i32 %59, %54, !dbg !3402
  %61 = inttoptr i32 %60 to ptr addrspace(271), !dbg !3403
  store ptr addrspace(271) %61, ptr %7, align 4, !dbg !3404
  %62 = load ptr addrspace(271), ptr %30, align 4, !dbg !3405
  %63 = ptrtoint ptr addrspace(271) %62 to i32, !dbg !3406
  %64 = sub nsw i32 %63, %54, !dbg !3407
  %65 = inttoptr i32 %64 to ptr addrspace(271), !dbg !3408
  store ptr addrspace(271) %65, ptr %30, align 4, !dbg !3409
  %66 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !3410
  %67 = load i32, ptr %66, align 4, !dbg !3410
  %68 = icmp eq i32 %67, 4, !dbg !3412
  br i1 %68, label %70, label %69, !dbg !3413

69:                                               ; preds = %53
  store i32 0, ptr %31, align 4, !dbg !3414
  store i32 0, ptr %8, align 4, !dbg !3416
  br label %70, !dbg !3417

70:                                               ; preds = %53, %69
  %71 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !3418
  %72 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !3418
  tail call void @Heap_Free(ptr noundef %72) #15, !dbg !3419
  store ptr addrspace(271) null, ptr @gEftSurf, align 4, !dbg !3420
  tail call void @EftVram_Term() #15, !dbg !3421
  br label %73, !dbg !3422

73:                                               ; preds = %70, %0
  ret void, !dbg !3423
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftSurf_Unrelocate(ptr noundef %0) local_unnamed_addr #11 !dbg !3347 {
    #dbg_value(ptr %0, !3346, !DIExpression(), !3424)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !3425
    #dbg_value(ptr addrspace(271) poison, !3349, !DIExpression(), !3424)
    #dbg_value(i32 0, !3351, !DIExpression(), !3424)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load i32, ptr %3, align 4, !dbg !3426
  %5 = icmp sgt i32 %4, 0, !dbg !3427
  br i1 %5, label %6, label %24, !dbg !3428

6:                                                ; preds = %1
  %7 = load ptr addrspace(271), ptr %2, align 4, !dbg !3429
    #dbg_value(ptr addrspace(271) %7, !3349, !DIExpression(), !3424)
  %8 = ptrtoint ptr %0 to i64
  %9 = trunc i64 %8 to i32
  br label %10, !dbg !3428

10:                                               ; preds = %6, %10
  %11 = phi i32 [ 0, %6 ], [ %21, %10 ]
  %12 = phi ptr addrspace(271) [ %7, %6 ], [ %20, %10 ]
    #dbg_value(i32 %11, !3351, !DIExpression(), !3424)
    #dbg_value(ptr addrspace(271) %12, !3349, !DIExpression(), !3424)
  %13 = load i32, ptr addrspace(271) %12, align 8, !dbg !3430
  %14 = sub nsw i32 %9, %13, !dbg !3431
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 56, !dbg !3432
  store i32 %14, ptr addrspace(271) %15, align 8, !dbg !3433
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !3434
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !3434
  %18 = sub nsw i32 %9, %17, !dbg !3435
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 60, !dbg !3436
  store i32 %18, ptr addrspace(271) %19, align 4, !dbg !3437
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 64, !dbg !3438
    #dbg_value(ptr addrspace(271) %20, !3349, !DIExpression(), !3424)
  %21 = add nuw nsw i32 %11, 1, !dbg !3439
    #dbg_value(i32 %21, !3351, !DIExpression(), !3424)
  %22 = load i32, ptr %3, align 4, !dbg !3426
  %23 = icmp slt i32 %21, %22, !dbg !3440
  br i1 %23, label %10, label %24, !dbg !3441, !llvm.loop !3442

24:                                               ; preds = %10, %1
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !3445
    #dbg_value(ptr addrspace(271) poison, !3350, !DIExpression(), !3424)
    #dbg_value(i32 0, !3351, !DIExpression(), !3424)
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %27 = load i32, ptr %26, align 4, !dbg !3446
  %28 = icmp sgt i32 %27, 0, !dbg !3447
  br i1 %28, label %32, label %29, !dbg !3448

29:                                               ; preds = %24
  %30 = ptrtoint ptr %0 to i64, !dbg !3449
  %31 = trunc i64 %30 to i32, !dbg !3449
  br label %48, !dbg !3448

32:                                               ; preds = %24
  %33 = load ptr addrspace(271), ptr %25, align 4, !dbg !3450
    #dbg_value(ptr addrspace(271) %33, !3350, !DIExpression(), !3424)
  %34 = ptrtoint ptr %0 to i64
  %35 = trunc i64 %34 to i32
  br label %36, !dbg !3448

36:                                               ; preds = %32, %36
  %37 = phi i32 [ 0, %32 ], [ %45, %36 ]
  %38 = phi ptr addrspace(271) [ %33, %32 ], [ %44, %36 ]
    #dbg_value(i32 %37, !3351, !DIExpression(), !3424)
    #dbg_value(ptr addrspace(271) %38, !3350, !DIExpression(), !3424)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 8, !dbg !3451
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !3451
  %41 = ptrtoint ptr addrspace(271) %40 to i32, !dbg !3452
  %42 = sub nsw i32 %41, %35, !dbg !3453
  %43 = inttoptr i32 %42 to ptr addrspace(271), !dbg !3454
  store ptr addrspace(271) %43, ptr addrspace(271) %39, align 4, !dbg !3455
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 96, !dbg !3456
    #dbg_value(ptr addrspace(271) %44, !3350, !DIExpression(), !3424)
  %45 = add nuw nsw i32 %37, 1, !dbg !3457
    #dbg_value(i32 %45, !3351, !DIExpression(), !3424)
  %46 = load i32, ptr %26, align 4, !dbg !3446
  %47 = icmp slt i32 %45, %46, !dbg !3458
  br i1 %47, label %36, label %48, !dbg !3459, !llvm.loop !3460

48:                                               ; preds = %36, %29
  %49 = phi i32 [ %31, %29 ], [ %35, %36 ], !dbg !3449
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3463
  %51 = load i32, ptr %50, align 4, !dbg !3464
  %52 = sub nsw i32 %51, %49, !dbg !3465
  store i32 %52, ptr %50, align 4, !dbg !3466
  %53 = load ptr addrspace(271), ptr %2, align 4, !dbg !3467
  %54 = ptrtoint ptr addrspace(271) %53 to i32, !dbg !3468
  %55 = sub nsw i32 %54, %49, !dbg !3469
  %56 = inttoptr i32 %55 to ptr addrspace(271), !dbg !3470
  store ptr addrspace(271) %56, ptr %2, align 4, !dbg !3471
  %57 = load ptr addrspace(271), ptr %25, align 4, !dbg !3472
  %58 = ptrtoint ptr addrspace(271) %57 to i32, !dbg !3473
  %59 = sub nsw i32 %58, %49, !dbg !3474
  %60 = inttoptr i32 %59 to ptr addrspace(271), !dbg !3475
  store ptr addrspace(271) %60, ptr %25, align 4, !dbg !3476
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3477
  %62 = load i32, ptr %61, align 4, !dbg !3477
  %63 = icmp eq i32 %62, 4, !dbg !3478
  br i1 %63, label %65, label %64, !dbg !3479

64:                                               ; preds = %48
  store i32 0, ptr %26, align 4, !dbg !3480
  store i32 0, ptr %3, align 4, !dbg !3481
  br label %65, !dbg !3482

65:                                               ; preds = %64, %48
  ret void, !dbg !3483
}

; Function Attrs: noimplicitfloat
declare !dbg !3484 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3485 dso_local void @EftVram_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSurf_Term() local_unnamed_addr #0 !dbg !3486 {
  %1 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !3491
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !3492
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !3492
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !3491
    #dbg_value(ptr %4, !3346, !DIExpression(), !3493)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 20, !dbg !3495
    #dbg_value(ptr addrspace(271) poison, !3349, !DIExpression(), !3493)
    #dbg_value(i32 0, !3351, !DIExpression(), !3493)
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %7 = load i32, ptr %6, align 4, !dbg !3496
  %8 = icmp sgt i32 %7, 0, !dbg !3497
  br i1 %8, label %9, label %27, !dbg !3498

9:                                                ; preds = %0
  %10 = load ptr addrspace(271), ptr %5, align 4, !dbg !3499
    #dbg_value(ptr addrspace(271) %10, !3349, !DIExpression(), !3493)
  %11 = ptrtoint ptr %4 to i64
  %12 = trunc i64 %11 to i32
  br label %13, !dbg !3498

13:                                               ; preds = %13, %9
  %14 = phi i32 [ 0, %9 ], [ %24, %13 ]
  %15 = phi ptr addrspace(271) [ %10, %9 ], [ %23, %13 ]
    #dbg_value(i32 %14, !3351, !DIExpression(), !3493)
    #dbg_value(ptr addrspace(271) %15, !3349, !DIExpression(), !3493)
  %16 = load i32, ptr addrspace(271) %15, align 8, !dbg !3500
  %17 = sub nsw i32 %12, %16, !dbg !3501
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 56, !dbg !3502
  store i32 %17, ptr addrspace(271) %18, align 8, !dbg !3503
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 4, !dbg !3504
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !3504
  %21 = sub nsw i32 %12, %20, !dbg !3505
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 60, !dbg !3506
  store i32 %21, ptr addrspace(271) %22, align 4, !dbg !3507
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 64, !dbg !3508
    #dbg_value(ptr addrspace(271) %23, !3349, !DIExpression(), !3493)
  %24 = add nuw nsw i32 %14, 1, !dbg !3509
    #dbg_value(i32 %24, !3351, !DIExpression(), !3493)
  %25 = load i32, ptr %6, align 4, !dbg !3496
  %26 = icmp slt i32 %24, %25, !dbg !3510
  br i1 %26, label %13, label %27, !dbg !3511, !llvm.loop !3512

27:                                               ; preds = %13, %0
  %28 = getelementptr inbounds nuw i8, ptr %4, i64 28, !dbg !3515
    #dbg_value(ptr addrspace(271) poison, !3350, !DIExpression(), !3493)
    #dbg_value(i32 0, !3351, !DIExpression(), !3493)
  %29 = getelementptr inbounds nuw i8, ptr %4, i64 24
  %30 = load i32, ptr %29, align 4, !dbg !3516
  %31 = icmp sgt i32 %30, 0, !dbg !3517
  br i1 %31, label %35, label %32, !dbg !3518

32:                                               ; preds = %27
  %33 = ptrtoint ptr %4 to i64, !dbg !3519
  %34 = trunc i64 %33 to i32, !dbg !3519
  br label %51, !dbg !3518

35:                                               ; preds = %27
  %36 = load ptr addrspace(271), ptr %28, align 4, !dbg !3520
    #dbg_value(ptr addrspace(271) %36, !3350, !DIExpression(), !3493)
  %37 = ptrtoint ptr %4 to i64
  %38 = trunc i64 %37 to i32
  br label %39, !dbg !3518

39:                                               ; preds = %39, %35
  %40 = phi i32 [ 0, %35 ], [ %48, %39 ]
  %41 = phi ptr addrspace(271) [ %36, %35 ], [ %47, %39 ]
    #dbg_value(i32 %40, !3351, !DIExpression(), !3493)
    #dbg_value(ptr addrspace(271) %41, !3350, !DIExpression(), !3493)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 8, !dbg !3521
  %43 = load ptr addrspace(271), ptr addrspace(271) %42, align 4, !dbg !3521
  %44 = ptrtoint ptr addrspace(271) %43 to i32, !dbg !3522
  %45 = sub nsw i32 %44, %38, !dbg !3523
  %46 = inttoptr i32 %45 to ptr addrspace(271), !dbg !3524
  store ptr addrspace(271) %46, ptr addrspace(271) %42, align 4, !dbg !3525
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 96, !dbg !3526
    #dbg_value(ptr addrspace(271) %47, !3350, !DIExpression(), !3493)
  %48 = add nuw nsw i32 %40, 1, !dbg !3527
    #dbg_value(i32 %48, !3351, !DIExpression(), !3493)
  %49 = load i32, ptr %29, align 4, !dbg !3516
  %50 = icmp slt i32 %48, %49, !dbg !3528
  br i1 %50, label %39, label %51, !dbg !3529, !llvm.loop !3530

51:                                               ; preds = %39, %32
  %52 = phi i32 [ %34, %32 ], [ %38, %39 ], !dbg !3519
  %53 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !3533
  %54 = load i32, ptr %53, align 4, !dbg !3534
  %55 = sub nsw i32 %54, %52, !dbg !3535
  store i32 %55, ptr %53, align 4, !dbg !3536
  %56 = load ptr addrspace(271), ptr %5, align 4, !dbg !3537
  %57 = ptrtoint ptr addrspace(271) %56 to i32, !dbg !3538
  %58 = sub nsw i32 %57, %52, !dbg !3539
  %59 = inttoptr i32 %58 to ptr addrspace(271), !dbg !3540
  store ptr addrspace(271) %59, ptr %5, align 4, !dbg !3541
  %60 = load ptr addrspace(271), ptr %28, align 4, !dbg !3542
  %61 = ptrtoint ptr addrspace(271) %60 to i32, !dbg !3543
  %62 = sub nsw i32 %61, %52, !dbg !3544
  %63 = inttoptr i32 %62 to ptr addrspace(271), !dbg !3545
  store ptr addrspace(271) %63, ptr %28, align 4, !dbg !3546
  %64 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !3547
  %65 = load i32, ptr %64, align 4, !dbg !3547
  %66 = icmp eq i32 %65, 4, !dbg !3548
  br i1 %66, label %68, label %67, !dbg !3549

67:                                               ; preds = %51
  store i32 0, ptr %29, align 4, !dbg !3550
  store i32 0, ptr %6, align 4, !dbg !3551
  br label %68, !dbg !3552

68:                                               ; preds = %51, %67
  %69 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !3553
    #dbg_value(ptr addrspace(271) %69, !3488, !DIExpression(), !3554)
  %70 = tail call i32 @BtlPool_GetCurrent() #15, !dbg !3555
    #dbg_value(i32 %70, !3490, !DIExpression(), !3554)
  %71 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !3556
  tail call void @BtlPool_Free(i32 noundef %70, ptr noundef %71) #15, !dbg !3557
  store ptr addrspace(271) null, ptr @gEftSurf, align 4, !dbg !3558
  ret void, !dbg !3559
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSurf_Animate(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3560 {
    #dbg_value(ptr %0, !3562, !DIExpression(), !3567)
  %2 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !3568
    #dbg_value(ptr addrspace(271) %2, !3563, !DIExpression(DW_OP_plus_uconst, 576, DW_OP_stack_value), !3567)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !3569
  %4 = load i32, ptr %3, align 4, !dbg !3570
    #dbg_value(i32 %4, !3564, !DIExpression(), !3567)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !3571
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !3572
    #dbg_value(ptr addrspace(271) %6, !3565, !DIExpression(), !3567)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4948, !dbg !3573
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !3574
  %9 = and i32 %8, -3, !dbg !3575
  store i32 %9, ptr addrspace(271) %7, align 4, !dbg !3576
    #dbg_value(i32 0, !3566, !DIExpression(), !3567)
  %10 = icmp sgt i32 %4, 0, !dbg !3577
  br i1 %10, label %11, label %96, !dbg !3579

11:                                               ; preds = %1, %92
  %12 = phi i32 [ %93, %92 ], [ 0, %1 ]
  %13 = phi ptr addrspace(271) [ %94, %92 ], [ %6, %1 ]
    #dbg_value(i32 %12, !3566, !DIExpression(), !3567)
    #dbg_value(ptr addrspace(271) %13, !3565, !DIExpression(), !3567)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 32, !dbg !3580
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !3580
  %16 = and i32 %15, 256, !dbg !3583
  %17 = icmp eq i32 %16, 0, !dbg !3584
  br i1 %17, label %44, label %18, !dbg !3585

18:                                               ; preds = %11
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 16, !dbg !3586
  %20 = load float, ptr addrspace(271) %19, align 4, !dbg !3586
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 24, !dbg !3588
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !3589
  %23 = fadd float %20, %22, !dbg !3590
  store float %23, ptr addrspace(271) %21, align 4, !dbg !3591
  %24 = fcmp oeq float %20, 0.000000e+00, !dbg !3592
  br i1 %24, label %25, label %26, !dbg !3594

25:                                               ; preds = %18
  store float 0xBF50624DC0000000, ptr addrspace(271) %19, align 4, !dbg !3595
  store float 1.000000e+00, ptr addrspace(271) %21, align 4, !dbg !3597
  br label %34, !dbg !3598

26:                                               ; preds = %18
  %27 = fcmp ogt float %23, 1.000000e+00, !dbg !3600
  br i1 %27, label %28, label %30, !dbg !3601

28:                                               ; preds = %26
  store float 1.000000e+00, ptr addrspace(271) %21, align 4, !dbg !3602
  %29 = fneg float %20, !dbg !3604
  store float %29, ptr addrspace(271) %19, align 4, !dbg !3605
  br label %34, !dbg !3606

30:                                               ; preds = %26
  %31 = fcmp olt float %23, 0x3FEE666660000000, !dbg !3607
  br i1 %31, label %32, label %34, !dbg !3609

32:                                               ; preds = %30
  store float 0x3FEE666660000000, ptr addrspace(271) %21, align 4, !dbg !3610
  %33 = fneg float %20, !dbg !3612
  store float %33, ptr addrspace(271) %19, align 4, !dbg !3613
  br label %34, !dbg !3614

34:                                               ; preds = %28, %25, %32, %30
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 12, !dbg !3615
  %36 = load float, ptr addrspace(271) %35, align 4, !dbg !3615
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 20, !dbg !3616
  %38 = load float, ptr addrspace(271) %37, align 4, !dbg !3617
  %39 = fadd float %36, %38, !dbg !3618
  %40 = fcmp olt float %39, 0.000000e+00, !dbg !3619
  %41 = select i1 %40, float 0.000000e+00, float %39, !dbg !3621
  store float %41, ptr addrspace(271) %37, align 4, !dbg !3622
  %42 = fcmp ogt float %41, 0x401921FB40000000, !dbg !3623
  br i1 %42, label %43, label %92, !dbg !3625

43:                                               ; preds = %34
  store float 0xC01921FB40000000, ptr addrspace(271) %37, align 4, !dbg !3626
  br label %92, !dbg !3628

44:                                               ; preds = %11
  %45 = and i32 %15, 128, !dbg !3629
  %46 = icmp eq i32 %45, 0, !dbg !3631
  br i1 %46, label %64, label %47, !dbg !3632

47:                                               ; preds = %44
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 16, !dbg !3633
  %49 = load float, ptr addrspace(271) %48, align 4, !dbg !3633
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 24, !dbg !3635
  %51 = load float, ptr addrspace(271) %50, align 4, !dbg !3636
  %52 = fadd float %49, %51, !dbg !3637
  store float %52, ptr addrspace(271) %50, align 4, !dbg !3638
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 12, !dbg !3639
  %54 = load float, ptr addrspace(271) %53, align 4, !dbg !3639
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 20, !dbg !3640
  %56 = load float, ptr addrspace(271) %55, align 4, !dbg !3641
  %57 = fadd float %54, %56, !dbg !3642
  store float %57, ptr addrspace(271) %55, align 4, !dbg !3643
  %58 = fcmp ogt float %52, 1.000000e+00, !dbg !3644
  br i1 %58, label %59, label %61, !dbg !3646

59:                                               ; preds = %47
  %60 = fadd float %52, -1.000000e+00, !dbg !3647
  store float %60, ptr addrspace(271) %50, align 4, !dbg !3649
  br label %61, !dbg !3650

61:                                               ; preds = %59, %47
  %62 = fcmp ogt float %57, 0x401921FB40000000, !dbg !3651
  br i1 %62, label %63, label %92, !dbg !3653

63:                                               ; preds = %61
  store float 0xC01921FB40000000, ptr addrspace(271) %55, align 4, !dbg !3654
  br label %92, !dbg !3656

64:                                               ; preds = %44
  %65 = and i32 %15, 2048, !dbg !3657
  %66 = icmp eq i32 %65, 0, !dbg !3659
  br i1 %66, label %74, label %67, !dbg !3660

67:                                               ; preds = %64
  %68 = load i32, ptr addrspace(271) %7, align 4, !dbg !3661
  %69 = and i32 %68, 2, !dbg !3664
  %70 = icmp eq i32 %69, 0, !dbg !3665
  br i1 %70, label %71, label %92, !dbg !3666

71:                                               ; preds = %67
  tail call void @EftSurf_StepAnim() #17, !dbg !3667
  %72 = load i32, ptr addrspace(271) %7, align 4, !dbg !3669
  %73 = or i32 %72, 2, !dbg !3670
  store i32 %73, ptr addrspace(271) %7, align 4, !dbg !3671
  br label %92, !dbg !3672

74:                                               ; preds = %64
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 12, !dbg !3673
  %76 = load float, ptr addrspace(271) %75, align 4, !dbg !3673
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 20, !dbg !3675
  %78 = load float, ptr addrspace(271) %77, align 4, !dbg !3676
  %79 = fadd float %76, %78, !dbg !3677
  store float %79, ptr addrspace(271) %77, align 4, !dbg !3678
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 16, !dbg !3679
  %81 = load float, ptr addrspace(271) %80, align 4, !dbg !3679
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 24, !dbg !3680
  %83 = load float, ptr addrspace(271) %82, align 4, !dbg !3681
  %84 = fadd float %81, %83, !dbg !3682
  store float %84, ptr addrspace(271) %82, align 4, !dbg !3683
  %85 = fcmp ogt float %79, 1.000000e+00, !dbg !3684
  br i1 %85, label %86, label %88, !dbg !3686

86:                                               ; preds = %74
  %87 = fadd float %79, -1.000000e+00, !dbg !3687
  store float %87, ptr addrspace(271) %77, align 4, !dbg !3689
  br label %88, !dbg !3690

88:                                               ; preds = %86, %74
  %89 = fcmp ogt float %84, 1.000000e+00, !dbg !3691
  br i1 %89, label %90, label %92, !dbg !3693

90:                                               ; preds = %88
  %91 = fadd float %84, -1.000000e+00, !dbg !3694
  store float %91, ptr addrspace(271) %82, align 4, !dbg !3696
  br label %92, !dbg !3697

92:                                               ; preds = %43, %34, %71, %67, %90, %88, %61, %63
  %93 = add nuw nsw i32 %12, 1, !dbg !3698
    #dbg_value(i32 %93, !3566, !DIExpression(), !3567)
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 96, !dbg !3699
    #dbg_value(ptr addrspace(271) %94, !3565, !DIExpression(), !3567)
  %95 = icmp eq i32 %93, %4, !dbg !3700
  br i1 %95, label %96, label %11, !dbg !3701, !llvm.loop !3702

96:                                               ; preds = %92, %1
  ret void, !dbg !3705
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSurf_UpdateTextures(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3706 {
    #dbg_value(ptr %0, !3708, !DIExpression(), !3718)
  %2 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !3719
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 576, !dbg !3720
    #dbg_value(ptr addrspace(271) %3, !3709, !DIExpression(), !3718)
    #dbg_value(i64 -1, !3712, !DIExpression(), !3718)
  %4 = tail call i32 @BtlStage_GetId() #15, !dbg !3721
  %5 = icmp eq i32 %4, 12, !dbg !3722
  br i1 %5, label %6, label %83, !dbg !3723

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4948, !dbg !3724
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !3724
  %9 = and i32 %8, 8, !dbg !3725
  %10 = icmp eq i32 %9, 0, !dbg !3726
  br i1 %10, label %83, label %11, !dbg !3727

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !3728
  %13 = load i32, ptr %12, align 4, !dbg !3728
  %14 = icmp slt i32 %13, 65, !dbg !3729
  br i1 %14, label %15, label %83, !dbg !3730

15:                                               ; preds = %11
    #dbg_value(ptr addrspace(271) poison, !3713, !DIExpression(), !3731)
    #dbg_value(i64 0, !3712, !DIExpression(), !3718)
    #dbg_value(i32 0, !3711, !DIExpression(), !3718)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %17 = load i32, ptr %16, align 4
  %18 = icmp sgt i32 %17, 0, !dbg !3732
  br i1 %18, label %19, label %83, !dbg !3734

19:                                               ; preds = %15
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !3735
  %21 = load ptr addrspace(271), ptr %20, align 4, !dbg !3736
    #dbg_value(ptr addrspace(271) %21, !3713, !DIExpression(), !3731)
  %22 = and i32 %17, 1, !dbg !3737
  %23 = icmp eq i32 %17, 1, !dbg !3737
  br i1 %23, label %66, label %24, !dbg !3737

24:                                               ; preds = %19
  %25 = and i32 %17, 2147483646, !dbg !3737
  br label %26, !dbg !3737

26:                                               ; preds = %59, %24
  %27 = phi ptr addrspace(271) [ %21, %24 ], [ %61, %59 ]
  %28 = phi i64 [ 0, %24 ], [ %60, %59 ]
  %29 = phi i32 [ 0, %24 ], [ %62, %59 ]
    #dbg_value(ptr addrspace(271) %27, !3713, !DIExpression(), !3731)
    #dbg_value(i64 %28, !3712, !DIExpression(), !3718)
    #dbg_value(i32 poison, !3711, !DIExpression(), !3718)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 32, !dbg !3738
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !3738
  %32 = and i32 %31, 2048, !dbg !3741
  %33 = icmp eq i32 %32, 0, !dbg !3742
  br i1 %33, label %34, label %43, !dbg !3743

34:                                               ; preds = %26
  %35 = load i32, ptr addrspace(271) %27, align 4, !dbg !3744
  %36 = icmp sgt i32 %35, -1, !dbg !3745
  %37 = icmp slt i32 %35, %13
  %38 = and i1 %36, %37, !dbg !3746
  br i1 %38, label %39, label %43, !dbg !3746

39:                                               ; preds = %34
  %40 = zext nneg i32 %35 to i64, !dbg !3747
  %41 = shl nuw i64 1, %40, !dbg !3747
  %42 = or i64 %41, %28, !dbg !3749
    #dbg_value(i64 %42, !3712, !DIExpression(), !3718)
  br label %43, !dbg !3750

43:                                               ; preds = %26, %34, %39
  %44 = phi i64 [ %28, %26 ], [ %42, %39 ], [ %28, %34 ], !dbg !3731
    #dbg_value(i64 %44, !3712, !DIExpression(), !3718)
    #dbg_value(i32 poison, !3711, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3718)
    #dbg_value(ptr addrspace(271) %27, !3713, !DIExpression(DW_OP_plus_uconst, 96, DW_OP_stack_value), !3731)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 128, !dbg !3738
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !3738
  %47 = and i32 %46, 2048, !dbg !3741
  %48 = icmp eq i32 %47, 0, !dbg !3751
  br i1 %48, label %49, label %59, !dbg !3752

49:                                               ; preds = %43
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 96, !dbg !3753
    #dbg_value(ptr addrspace(271) %50, !3713, !DIExpression(), !3731)
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !3744
  %52 = icmp sgt i32 %51, -1, !dbg !3754
  %53 = icmp slt i32 %51, %13
  %54 = and i1 %52, %53, !dbg !3755
  br i1 %54, label %55, label %59, !dbg !3755

55:                                               ; preds = %49
  %56 = zext nneg i32 %51 to i64, !dbg !3747
  %57 = shl nuw i64 1, %56, !dbg !3747
  %58 = or i64 %57, %44, !dbg !3756
    #dbg_value(i64 %58, !3712, !DIExpression(), !3718)
  br label %59, !dbg !3750

59:                                               ; preds = %55, %49, %43
  %60 = phi i64 [ %44, %43 ], [ %58, %55 ], [ %44, %49 ], !dbg !3731
    #dbg_value(i64 %60, !3712, !DIExpression(), !3718)
    #dbg_value(i32 poison, !3711, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !3718)
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 192, !dbg !3757
    #dbg_value(ptr addrspace(271) %61, !3713, !DIExpression(), !3731)
  %62 = add i32 %29, 2, !dbg !3758
  %63 = icmp eq i32 %62, %25, !dbg !3758
  br i1 %63, label %64, label %26, !dbg !3758, !llvm.loop !3759

64:                                               ; preds = %59
  %65 = icmp eq i32 %22, 0, !dbg !3761
  br i1 %65, label %83, label %66, !dbg !3761

66:                                               ; preds = %64, %19
  %67 = phi ptr addrspace(271) [ %21, %19 ], [ %61, %64 ]
  %68 = phi i64 [ 0, %19 ], [ %60, %64 ]
  %69 = icmp ne i32 %22, 0, !dbg !3743
  tail call void @llvm.assume(i1 %69), !dbg !3743
    #dbg_value(ptr addrspace(271) %67, !3713, !DIExpression(), !3731)
    #dbg_value(i64 %68, !3712, !DIExpression(), !3718)
    #dbg_value(i32 poison, !3711, !DIExpression(), !3718)
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 32, !dbg !3738
  %71 = load i32, ptr addrspace(271) %70, align 4, !dbg !3738
  %72 = and i32 %71, 2048, !dbg !3741
  %73 = icmp eq i32 %72, 0, !dbg !3762
  br i1 %73, label %74, label %83, !dbg !3763

74:                                               ; preds = %66
  %75 = load i32, ptr addrspace(271) %67, align 4, !dbg !3744
  %76 = icmp sgt i32 %75, -1, !dbg !3764
  %77 = icmp slt i32 %75, %13
  %78 = and i1 %76, %77, !dbg !3765
  br i1 %78, label %79, label %83, !dbg !3765

79:                                               ; preds = %74
  %80 = zext nneg i32 %75 to i64, !dbg !3747
  %81 = shl nuw i64 1, %80, !dbg !3747
  %82 = or i64 %81, %68, !dbg !3766
    #dbg_value(i64 %82, !3712, !DIExpression(), !3718)
  br label %83, !dbg !3750

83:                                               ; preds = %64, %79, %74, %66, %15, %11, %6, %1
  %84 = phi i64 [ -1, %1 ], [ -1, %11 ], [ -1, %6 ], [ 0, %15 ], [ %60, %64 ], [ %68, %66 ], [ %82, %79 ], [ %68, %74 ], !dbg !3718
    #dbg_value(i64 %84, !3712, !DIExpression(), !3718)
    #dbg_value(ptr addrspace(271) poison, !3710, !DIExpression(), !3718)
    #dbg_value(i32 0, !3711, !DIExpression(), !3718)
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %86 = load i32, ptr %85, align 4, !dbg !3767
  %87 = icmp sgt i32 %86, 0, !dbg !3769
  br i1 %87, label %88, label %126, !dbg !3770

88:                                               ; preds = %83
  %89 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !3771
  %90 = load ptr addrspace(271), ptr %89, align 4, !dbg !3772
    #dbg_value(ptr addrspace(271) %90, !3710, !DIExpression(), !3718)
  br label %91, !dbg !3773

91:                                               ; preds = %88, %120
  %92 = phi i32 [ %86, %88 ], [ %122, %120 ]
  %93 = phi i64 [ 0, %88 ], [ %121, %120 ]
  %94 = phi ptr addrspace(271) [ %90, %88 ], [ %123, %120 ]
    #dbg_value(i64 %93, !3711, !DIExpression(), !3718)
    #dbg_value(ptr addrspace(271) %94, !3710, !DIExpression(), !3718)
  %95 = icmp samesign ult i64 %93, 64, !dbg !3774
  br i1 %95, label %96, label %102, !dbg !3777

96:                                               ; preds = %91
  %97 = shl nuw i64 1, %93, !dbg !3778
  %98 = and i64 %97, %84, !dbg !3779
  %99 = icmp eq i64 %98, 0, !dbg !3780
  br i1 %99, label %100, label %102, !dbg !3781

100:                                              ; preds = %96
  %101 = add nuw nsw i64 %93, 1, !dbg !3782
  br label %120, !dbg !3781

102:                                              ; preds = %96, %91
  %103 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !3783
  %104 = add nuw nsw i64 %93, 1, !dbg !3784
  %105 = trunc nuw nsw i64 %104 to i32, !dbg !3783
  %106 = getelementptr inbounds nuw %struct.EftSurfSlot, ptr addrspace(271) %103, i32 %105, !dbg !3783
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 16, !dbg !3785
  store ptr addrspace(271) %94, ptr addrspace(271) %107, align 8, !dbg !3786
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 48, !dbg !3787
  %109 = load i64, ptr addrspace(271) %108, align 8, !dbg !3788
  %110 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !3789
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 8, !dbg !3790
  %112 = getelementptr inbounds nuw %struct.EftSurfSlot, ptr addrspace(271) %111, i32 %105, !dbg !3789
  store i64 %109, ptr addrspace(271) %112, align 8, !dbg !3791
  %113 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !3792
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 8, !dbg !3793
  %115 = getelementptr inbounds nuw %struct.EftSurfSlot, ptr addrspace(271) %114, i32 %105, !dbg !3792
  %116 = addrspacecast ptr addrspace(271) %115 to ptr, !dbg !3794
  %117 = tail call i64 @EftVram_AddTex(ptr noundef %116, i32 noundef 1, i32 noundef 0) #15, !dbg !3795
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 40, !dbg !3796
  store i64 %117, ptr addrspace(271) %118, align 8, !dbg !3797
    #dbg_value(ptr addrspace(271) %94, !3710, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !3718)
  %119 = load i32, ptr %85, align 4, !dbg !3767
  br label %120, !dbg !3798

120:                                              ; preds = %100, %102
  %121 = phi i64 [ %101, %100 ], [ %104, %102 ], !dbg !3782
  %122 = phi i32 [ %92, %100 ], [ %119, %102 ], !dbg !3767
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 64, !dbg !3799
    #dbg_value(ptr addrspace(271) %123, !3710, !DIExpression(), !3718)
    #dbg_value(i64 %121, !3711, !DIExpression(), !3718)
  %124 = sext i32 %122 to i64, !dbg !3800
  %125 = icmp slt i64 %121, %124, !dbg !3800
  br i1 %125, label %91, label %126, !dbg !3801, !llvm.loop !3802

126:                                              ; preds = %120, %83
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4948, !dbg !3804
  %128 = load i32, ptr addrspace(271) %127, align 4, !dbg !3804
  %129 = and i32 %128, 8, !dbg !3806
  %130 = icmp eq i32 %129, 0, !dbg !3807
  br i1 %130, label %167, label %131, !dbg !3808

131:                                              ; preds = %126
  %132 = and i32 %128, -5, !dbg !3809
  store i32 %132, ptr addrspace(271) %127, align 4, !dbg !3811
  %133 = tail call i32 @BtlStage_GetId() #15, !dbg !3812
  %134 = icmp eq i32 %133, 12, !dbg !3814
  br i1 %134, label %135, label %167, !dbg !3815

135:                                              ; preds = %131
  %136 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !3816
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4944, !dbg !3818
  %138 = load i32, ptr addrspace(271) %137, align 8, !dbg !3818
  %139 = and i32 %138, 1, !dbg !3819
  %140 = xor i32 %139, 1, !dbg !3819
    #dbg_value(ptr %136, !3820, !DIExpression(), !3830)
    #dbg_value(i32 %140, !3825, !DIExpression(), !3830)
  %141 = getelementptr inbounds nuw i8, ptr %136, i64 4352, !dbg !3832
  %142 = load i32, ptr %141, align 8, !dbg !3832
    #dbg_value(ptr %136, !3034, !DIExpression(), !3833)
    #dbg_value(i32 %142, !3040, !DIExpression(), !3833)
  %143 = getelementptr inbounds nuw i8, ptr %136, i64 4216, !dbg !3835
  %144 = load ptr addrspace(271), ptr %143, align 8, !dbg !3835
  %145 = getelementptr inbounds %struct.EftTexEntry, ptr addrspace(271) %144, i32 %142, !dbg !3836
  %146 = addrspacecast ptr addrspace(271) %145 to ptr, !dbg !3837
    #dbg_value(ptr addrspace(271) %145, !3826, !DIExpression(), !3830)
  %147 = getelementptr inbounds nuw i8, ptr %136, i64 4360, !dbg !3838
  %148 = load i32, ptr %147, align 8, !dbg !3838
    #dbg_value(ptr %136, !3034, !DIExpression(), !3839)
    #dbg_value(!DIArgList(i32 %148, i32 %140), !3040, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !3839)
  %149 = getelementptr %struct.EftTexEntry, ptr addrspace(271) %144, i32 %148, !dbg !3841
  %150 = getelementptr %struct.EftTexEntry, ptr addrspace(271) %149, i32 %140, !dbg !3841
  %151 = addrspacecast ptr addrspace(271) %150 to ptr, !dbg !3842
    #dbg_value(ptr addrspace(271) %150, !3827, !DIExpression(), !3830)
  %152 = getelementptr inbounds nuw i8, ptr %136, i64 4364, !dbg !3843
  %153 = load i32, ptr %152, align 4, !dbg !3843
    #dbg_value(ptr %136, !3034, !DIExpression(), !3844)
    #dbg_value(!DIArgList(i32 %153, i32 %140), !3040, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !3844)
  %154 = getelementptr %struct.EftTexEntry, ptr addrspace(271) %144, i32 %153, !dbg !3846
  %155 = getelementptr %struct.EftTexEntry, ptr addrspace(271) %154, i32 %140, !dbg !3846
  %156 = addrspacecast ptr addrspace(271) %155 to ptr, !dbg !3847
    #dbg_value(ptr addrspace(271) %155, !3828, !DIExpression(), !3830)
  %157 = tail call i64 @EftVram_AddImage(ptr noundef %146, i32 noundef 1, i32 noundef 0) #15, !dbg !3848
  store i64 %157, ptr addrspace(271) %145, align 8, !dbg !3849
  %158 = and i64 %157, -2251662374731777, !dbg !3850
    #dbg_value(i64 %158, !3829, !DIExpression(), !3830)
  %159 = tail call i64 @EftVram_AddClut(ptr noundef %151) #15, !dbg !3851
  %160 = shl i64 %159, 37, !dbg !3852
  %161 = or i64 %160, %158, !dbg !3853
  store i64 %161, ptr addrspace(271) %150, align 8, !dbg !3854
  %162 = tail call i64 @EftVram_AddClut(ptr noundef %156) #15, !dbg !3855
  %163 = shl i64 %162, 37, !dbg !3856
  %164 = or i64 %163, %158, !dbg !3857
  store i64 %164, ptr addrspace(271) %155, align 8, !dbg !3858
  %165 = load i32, ptr addrspace(271) %127, align 4, !dbg !3859
  %166 = or i32 %165, 16, !dbg !3860
  store i32 %166, ptr addrspace(271) %127, align 4, !dbg !3861
  br label %167, !dbg !3862

167:                                              ; preds = %131, %135, %126
  ret void, !dbg !3863
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSurf_Draw() local_unnamed_addr #0 !dbg !3864 {
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !3865
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !3867
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !3867
  %4 = and i32 %3, 1, !dbg !3868
  %5 = icmp eq i32 %4, 0, !dbg !3869
  br i1 %5, label %6, label %18, !dbg !3870

6:                                                ; preds = %0
  %7 = tail call i32 @BtlStage_IsReady() #15, !dbg !3871
  %8 = icmp eq i32 %7, 0, !dbg !3872
  br i1 %8, label %18, label %9, !dbg !3873

9:                                                ; preds = %6
    #dbg_value(i32 0, !1532, !DIExpression(), !3874)
  %10 = load ptr addrspace(271), ptr @gEftStage, align 4, !dbg !3876
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !3877
  br i1 %11, label %18, label %12, !dbg !3878

12:                                               ; preds = %9
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !3879
  %14 = load i32, ptr addrspace(271) %13, align 8, !dbg !3879
    #dbg_value(i32 %14, !1532, !DIExpression(DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !3874)
  %15 = and i32 %14, 2, !dbg !3880
  %16 = icmp eq i32 %15, 0, !dbg !3880
  br i1 %16, label %18, label %17, !dbg !3881

17:                                               ; preds = %12
  tail call void @EftSurf_DrawMeshes() #17, !dbg !3882
  br label %18, !dbg !3884

18:                                               ; preds = %9, %17, %12, %6, %0
  ret void, !dbg !3885
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftSurf_PostUpdate() local_unnamed_addr #5 !dbg !3886 {
  ret void, !dbg !3887
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftSurf_Reset() local_unnamed_addr #5 !dbg !3888 {
  ret void, !dbg !3889
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftSurf_Relocate(ptr noundef %0) local_unnamed_addr #11 !dbg !2480 {
    #dbg_value(ptr %0, !2479, !DIExpression(), !3890)
  %2 = ptrtoint ptr %0 to i64, !dbg !3891
  %3 = trunc i64 %2 to i32, !dbg !3891
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3892
  %5 = load i32, ptr %4, align 4, !dbg !3893
  %6 = add nsw i32 %5, %3, !dbg !3894
  store i32 %6, ptr %4, align 4, !dbg !3895
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !3896
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !3896
  %9 = ptrtoint ptr addrspace(271) %8 to i32, !dbg !3897
  %10 = add nsw i32 %9, %3, !dbg !3898
  %11 = inttoptr i32 %10 to ptr addrspace(271), !dbg !3899
  store ptr addrspace(271) %11, ptr %7, align 4, !dbg !3900
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !3901
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !3901
  %14 = ptrtoint ptr addrspace(271) %13 to i32, !dbg !3902
  %15 = add nsw i32 %14, %3, !dbg !3903
  %16 = inttoptr i32 %15 to ptr addrspace(271), !dbg !3904
  store ptr addrspace(271) %16, ptr %12, align 4, !dbg !3905
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3906
  %18 = load i32, ptr %17, align 4, !dbg !3906
  %19 = icmp eq i32 %18, 4, !dbg !3907
  br i1 %19, label %20, label %24, !dbg !3908

20:                                               ; preds = %1
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 16
    #dbg_value(i32 0, !2487, !DIExpression(), !3890)
    #dbg_value(ptr addrspace(271) %11, !2485, !DIExpression(), !3890)
  %22 = load i32, ptr %21, align 4, !dbg !3909
  %23 = icmp sgt i32 %22, 0, !dbg !3910
  br i1 %23, label %27, label %43, !dbg !3911

24:                                               ; preds = %1
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !3912
  store i32 0, ptr %25, align 4, !dbg !3913
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !3914
  store i32 0, ptr %26, align 4, !dbg !3915
  br label %60, !dbg !3916

27:                                               ; preds = %20, %27
  %28 = phi i32 [ %38, %27 ], [ 0, %20 ]
  %29 = phi ptr addrspace(271) [ %37, %27 ], [ %11, %20 ]
    #dbg_value(i32 %28, !2487, !DIExpression(), !3890)
    #dbg_value(ptr addrspace(271) %29, !2485, !DIExpression(), !3890)
  %30 = load i32, ptr addrspace(271) %29, align 8, !dbg !3917
  %31 = add nsw i32 %30, %3, !dbg !3918
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 56, !dbg !3919
  store i32 %31, ptr addrspace(271) %32, align 8, !dbg !3920
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 4, !dbg !3921
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !3921
  %35 = add nsw i32 %34, %3, !dbg !3922
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 60, !dbg !3923
  store i32 %35, ptr addrspace(271) %36, align 4, !dbg !3924
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 64, !dbg !3925
    #dbg_value(ptr addrspace(271) %37, !2485, !DIExpression(), !3890)
  %38 = add nuw nsw i32 %28, 1, !dbg !3926
    #dbg_value(i32 %38, !2487, !DIExpression(), !3890)
  %39 = load i32, ptr %21, align 4, !dbg !3909
  %40 = icmp slt i32 %38, %39, !dbg !3927
  br i1 %40, label %27, label %41, !dbg !3928, !llvm.loop !3929

41:                                               ; preds = %27
  %42 = load ptr addrspace(271), ptr %12, align 4, !dbg !3932
  br label %43, !dbg !3932

43:                                               ; preds = %41, %20
  %44 = phi ptr addrspace(271) [ %42, %41 ], [ %16, %20 ], !dbg !3932
    #dbg_value(ptr addrspace(271) %44, !2486, !DIExpression(), !3890)
    #dbg_value(i32 0, !2487, !DIExpression(), !3890)
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %46 = load i32, ptr %45, align 4, !dbg !3933
  %47 = icmp sgt i32 %46, 0, !dbg !3934
  br i1 %47, label %48, label %60, !dbg !3935

48:                                               ; preds = %43, %48
  %49 = phi i32 [ %57, %48 ], [ 0, %43 ]
  %50 = phi ptr addrspace(271) [ %56, %48 ], [ %44, %43 ]
    #dbg_value(i32 %49, !2487, !DIExpression(), !3890)
    #dbg_value(ptr addrspace(271) %50, !2486, !DIExpression(), !3890)
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 8, !dbg !3936
  %52 = load ptr addrspace(271), ptr addrspace(271) %51, align 4, !dbg !3936
  %53 = ptrtoint ptr addrspace(271) %52 to i32, !dbg !3937
  %54 = add nsw i32 %53, %3, !dbg !3938
  %55 = inttoptr i32 %54 to ptr addrspace(271), !dbg !3939
  store ptr addrspace(271) %55, ptr addrspace(271) %51, align 4, !dbg !3940
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 96, !dbg !3941
    #dbg_value(ptr addrspace(271) %56, !2486, !DIExpression(), !3890)
  %57 = add nuw nsw i32 %49, 1, !dbg !3942
    #dbg_value(i32 %57, !2487, !DIExpression(), !3890)
  %58 = load i32, ptr %45, align 4, !dbg !3933
  %59 = icmp slt i32 %57, %58, !dbg !3943
  br i1 %59, label %48, label %60, !dbg !3944, !llvm.loop !3945

60:                                               ; preds = %48, %43, %24
  ret void, !dbg !3948
}

; Function Attrs: noimplicitfloat
declare !dbg !3949 dso_local i32 @BtlStage_GetId() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3950 dso_local i64 @EftVram_AddTex(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSurf_StepAnim() local_unnamed_addr #0 !dbg !3954 {
  %1 = alloca [3 x [4 x float]], align 16, !DIAssignID !3964
    #dbg_assign(i1 poison, !3960, !DIExpression(), !3964, ptr %1, !DIExpression(), !3965)
  %2 = alloca [3 x [4 x float]], align 16, !DIAssignID !3966
    #dbg_assign(i1 poison, !3961, !DIExpression(), !3966, ptr %2, !DIExpression(), !3965)
  %3 = alloca [4 x float], align 16, !DIAssignID !3967
    #dbg_assign(i1 poison, !3962, !DIExpression(), !3967, ptr %3, !DIExpression(), !3965)
  %4 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !3968
    #dbg_value(ptr addrspace(271) %4, !3956, !DIExpression(), !3965)
    #dbg_value(ptr addrspace(271) %4, !3957, !DIExpression(DW_OP_plus_uconst, 576, DW_OP_stack_value), !3965)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4864, !dbg !3969
    #dbg_value(ptr addrspace(271) %5, !3958, !DIExpression(), !3965)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4852, !dbg !3970
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !3970
  %8 = sitofp i32 %7 to float, !dbg !3971
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4932, !dbg !3972
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !3972
  %11 = sitofp i32 %10 to float, !dbg !3973
  %12 = fdiv float %8, %11, !dbg !3974
    #dbg_value(float %12, !3959, !DIExpression(), !3965)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #16, !dbg !3975
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) %1, i8 0, i64 48, i1 false), !dbg !3976, !DIAssignID !3977
    #dbg_assign(i8 0, !3960, !DIExpression(), !3977, ptr %1, !DIExpression(), !3965)
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !3978
  store float 1.000000e+00, ptr %13, align 4, !dbg !3976, !DIAssignID !3979
    #dbg_assign(float 1.000000e+00, !3960, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3979, ptr %13, !DIExpression(), !3965)
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !3978
  store float 1.000000e+01, ptr %14, align 16, !dbg !3976, !DIAssignID !3980
    #dbg_assign(float 1.000000e+01, !3960, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !3980, ptr %14, !DIExpression(), !3965)
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !3978
  store float 1.000000e+00, ptr %15, align 4, !dbg !3976, !DIAssignID !3981
    #dbg_assign(float 1.000000e+00, !3960, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !3981, ptr %15, !DIExpression(), !3965)
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !3978
  store float 1.000000e+01, ptr %16, align 8, !dbg !3976, !DIAssignID !3982
    #dbg_assign(float 1.000000e+01, !3960, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !3982, ptr %16, !DIExpression(), !3965)
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !3978
  store float 1.000000e+00, ptr %17, align 4, !dbg !3976, !DIAssignID !3983
    #dbg_assign(float 1.000000e+00, !3960, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !3983, ptr %17, !DIExpression(), !3965)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #16, !dbg !3984
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) %2, i8 0, i64 48, i1 false), !dbg !3985, !DIAssignID !3986
    #dbg_assign(i8 0, !3961, !DIExpression(), !3986, ptr %2, !DIExpression(), !3965)
  %18 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !3987
  store float 1.000000e+00, ptr %18, align 4, !dbg !3985, !DIAssignID !3988
    #dbg_assign(float 1.000000e+00, !3961, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3988, ptr %18, !DIExpression(), !3965)
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !3987
  store float 1.000000e+01, ptr %19, align 16, !dbg !3985, !DIAssignID !3989
    #dbg_assign(float 1.000000e+01, !3961, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !3989, ptr %19, !DIExpression(), !3965)
  %20 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !3987
  store float 1.000000e+00, ptr %20, align 4, !dbg !3985, !DIAssignID !3990
    #dbg_assign(float 1.000000e+00, !3961, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !3990, ptr %20, !DIExpression(), !3965)
  %21 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !3987
  store float 1.000000e+01, ptr %21, align 4, !dbg !3985, !DIAssignID !3991
    #dbg_assign(float 1.000000e+01, !3961, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !3991, ptr %21, !DIExpression(), !3965)
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 44, !dbg !3987
  store float 1.000000e+00, ptr %22, align 4, !dbg !3985, !DIAssignID !3992
    #dbg_assign(float 1.000000e+00, !3961, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !3992, ptr %22, !DIExpression(), !3965)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #16, !dbg !3993
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4832, !dbg !3994
  %24 = load float, ptr addrspace(271) %23, align 8, !dbg !3995
    #dbg_value(float %24, !3963, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3965)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4836, !dbg !3996
  %26 = load float, ptr addrspace(271) %25, align 4, !dbg !3997
    #dbg_value(float %26, !3963, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3965)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4840, !dbg !3998
  %28 = load float, ptr addrspace(271) %27, align 8, !dbg !3999
    #dbg_value(float %28, !3963, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3965)
    #dbg_value(float 1.000000e+00, !3963, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3965)
  %29 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !4000
  store float %24, ptr addrspace(271) %29, align 16, !dbg !4001, !DIAssignID !4002
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 4, !dbg !4001
  store float %26, ptr addrspace(271) %30, align 4, !dbg !4001, !DIAssignID !4003
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 8, !dbg !4001
  store float %28, ptr addrspace(271) %31, align 8, !dbg !4001, !DIAssignID !4004
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 12, !dbg !4001
  store float 1.000000e+00, ptr addrspace(271) %32, align 4, !dbg !4001, !DIAssignID !4005
    #dbg_assign(float %24, !3962, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4002, ptr addrspace(271) %29, !DIExpression(), !3965)
    #dbg_assign(float %26, !3962, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4003, ptr addrspace(271) %30, !DIExpression(), !3965)
    #dbg_assign(float %28, !3962, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4004, ptr addrspace(271) %31, !DIExpression(), !3965)
    #dbg_assign(float 1.000000e+00, !3962, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4005, ptr addrspace(271) %32, !DIExpression(), !3965)
  %33 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !4006
  call void @EftMath_CalcTangentFrame(ptr noundef %33, ptr noundef nonnull %1, ptr noundef nonnull %2) #15, !dbg !4007
  %34 = call float @Vec3_Dot(ptr noundef nonnull %3, ptr noundef %33) #15, !dbg !4008
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4224, !dbg !4009
  store float %34, ptr addrspace(271) %35, align 8, !dbg !4010
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4880, !dbg !4011
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !4012
  %38 = call float @Vec3_Dot(ptr noundef nonnull %3, ptr noundef %37) #15, !dbg !4013
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4228, !dbg !4014
  store float %38, ptr addrspace(271) %39, align 4, !dbg !4015
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4896, !dbg !4016
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !4017
  %42 = call float @Vec3_Dot(ptr noundef nonnull %3, ptr noundef %41) #15, !dbg !4018
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4232, !dbg !4019
  store float %42, ptr addrspace(271) %43, align 8, !dbg !4020
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4236, !dbg !4021
  store float 1.000000e+00, ptr addrspace(271) %44, align 4, !dbg !4022
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4952, !dbg !4023
  %46 = load float, ptr addrspace(271) %45, align 8, !dbg !4024
  %47 = fadd float %12, %46, !dbg !4025
  store float %47, ptr addrspace(271) %45, align 8, !dbg !4026
  %48 = fcmp ult float %47, 1.000000e+00, !dbg !4027
  br i1 %48, label %49, label %52, !dbg !4029

49:                                               ; preds = %0
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4928
  %51 = load i32, ptr addrspace(271) %50, align 8, !dbg !4030
  br label %56, !dbg !4029

52:                                               ; preds = %0
  store float 0.000000e+00, ptr addrspace(271) %45, align 8, !dbg !4032
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4928, !dbg !4034
  %54 = load i32, ptr addrspace(271) %53, align 8, !dbg !4035
  %55 = add nsw i32 %54, 1, !dbg !4036
  store i32 %55, ptr addrspace(271) %53, align 8, !dbg !4037
  br label %56, !dbg !4038

56:                                               ; preds = %49, %52
  %57 = phi i32 [ %51, %49 ], [ %55, %52 ], !dbg !4030
  %58 = load i32, ptr addrspace(271) %9, align 4, !dbg !4039
  %59 = icmp slt i32 %57, %58, !dbg !4040
  br i1 %59, label %62, label %60, !dbg !4041

60:                                               ; preds = %56
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4928, !dbg !4030
  store i32 0, ptr addrspace(271) %61, align 8, !dbg !4042
  br label %62, !dbg !4044

62:                                               ; preds = %60, %56
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #16, !dbg !4045
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #16, !dbg !4045
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #16, !dbg !4045
  ret void, !dbg !4046
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftSurf_IsBoxVisible(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !4047 {
  %3 = alloca [8 x %struct.Vec4], align 16, !DIAssignID !4061
    #dbg_assign(i1 poison, !4053, !DIExpression(), !4061, ptr %3, !DIExpression(), !4062)
  %4 = alloca [4 x i32], align 16, !DIAssignID !4063
    #dbg_assign(i1 poison, !4055, !DIExpression(), !4063, ptr %4, !DIExpression(), !4062)
  %5 = alloca [5 x i32], align 16, !DIAssignID !4064
    #dbg_assign(i1 poison, !4056, !DIExpression(), !4064, ptr %5, !DIExpression(), !4062)
    #dbg_value(ptr %0, !4051, !DIExpression(), !4062)
    #dbg_value(ptr %1, !4052, !DIExpression(), !4062)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #16, !dbg !4065
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #16, !dbg !4066
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #16, !dbg !4067
    #dbg_value(i32 0, !4058, !DIExpression(), !4062)
  %6 = call ptr @memset(ptr noundef nonnull %5, i32 noundef 0, i32 noundef 20) #15, !dbg !4068
  %7 = load float, ptr %0, align 4, !dbg !4069
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4070
  %9 = load float, ptr %8, align 4, !dbg !4070
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4071
  %11 = load float, ptr %10, align 4, !dbg !4071
  call void @Vec4_Set(ptr noundef nonnull %3, float noundef %7, float noundef %9, float noundef %11, float noundef 1.000000e+00) #15, !dbg !4072
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !4073
  %13 = load float, ptr %1, align 4, !dbg !4074
  %14 = load float, ptr %8, align 4, !dbg !4075
  %15 = load float, ptr %10, align 4, !dbg !4076
  call void @Vec4_Set(ptr noundef nonnull %12, float noundef %13, float noundef %14, float noundef %15, float noundef 1.000000e+00) #15, !dbg !4077
  %16 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !4078
  %17 = load float, ptr %0, align 4, !dbg !4079
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !4080
  %19 = load float, ptr %18, align 4, !dbg !4080
  %20 = load float, ptr %10, align 4, !dbg !4081
  call void @Vec4_Set(ptr noundef nonnull %16, float noundef %17, float noundef %19, float noundef %20, float noundef 1.000000e+00) #15, !dbg !4082
  %21 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !4083
  %22 = load float, ptr %1, align 4, !dbg !4084
  %23 = load float, ptr %18, align 4, !dbg !4085
  %24 = load float, ptr %10, align 4, !dbg !4086
  call void @Vec4_Set(ptr noundef nonnull %21, float noundef %22, float noundef %23, float noundef %24, float noundef 1.000000e+00) #15, !dbg !4087
  %25 = getelementptr inbounds nuw i8, ptr %3, i64 64, !dbg !4088
  %26 = load float, ptr %0, align 4, !dbg !4089
  %27 = load float, ptr %8, align 4, !dbg !4090
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !4091
  %29 = load float, ptr %28, align 4, !dbg !4091
  call void @Vec4_Set(ptr noundef nonnull %25, float noundef %26, float noundef %27, float noundef %29, float noundef 1.000000e+00) #15, !dbg !4092
  %30 = getelementptr inbounds nuw i8, ptr %3, i64 80, !dbg !4093
  %31 = load float, ptr %1, align 4, !dbg !4094
  %32 = load float, ptr %8, align 4, !dbg !4095
  %33 = load float, ptr %28, align 4, !dbg !4096
  call void @Vec4_Set(ptr noundef nonnull %30, float noundef %31, float noundef %32, float noundef %33, float noundef 1.000000e+00) #15, !dbg !4097
  %34 = getelementptr inbounds nuw i8, ptr %3, i64 96, !dbg !4098
  %35 = load float, ptr %0, align 4, !dbg !4099
  %36 = load float, ptr %18, align 4, !dbg !4100
  %37 = load float, ptr %28, align 4, !dbg !4101
  call void @Vec4_Set(ptr noundef nonnull %34, float noundef %35, float noundef %36, float noundef %37, float noundef 1.000000e+00) #15, !dbg !4102
  %38 = getelementptr inbounds nuw i8, ptr %3, i64 112, !dbg !4103
  %39 = load float, ptr %1, align 4, !dbg !4104
  %40 = load float, ptr %18, align 4, !dbg !4105
  %41 = load float, ptr %28, align 4, !dbg !4106
  call void @Vec4_Set(ptr noundef nonnull %38, float noundef %39, float noundef %40, float noundef %41, float noundef 1.000000e+00) #15, !dbg !4107
    #dbg_value(i32 0, !4059, !DIExpression(), !4062)
  %42 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %43 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %44 = getelementptr inbounds nuw i8, ptr %5, i64 4
  %45 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %46 = getelementptr inbounds nuw i8, ptr %5, i64 12
  %47 = getelementptr inbounds nuw i8, ptr %5, i64 16
  br label %48, !dbg !4108

48:                                               ; preds = %2, %103
  %49 = phi i64 [ 0, %2 ], [ %106, %103 ]
  %50 = phi i32 [ 0, %2 ], [ %105, %103 ]
    #dbg_value(i64 %49, !4059, !DIExpression(), !4062)
    #dbg_value(i32 %50, !4058, !DIExpression(), !4062)
  %51 = getelementptr inbounds nuw %struct.Vec4, ptr %3, i64 %49, !dbg !4109
  call void @Vu0Cur_ProjectInt(ptr noundef nonnull %4, ptr noundef nonnull %51) #15, !dbg !4112
  %52 = load i32, ptr %4, align 16, !dbg !4113
  %53 = add nsw i32 %52, -1792, !dbg !4114
  store i32 %53, ptr %4, align 16, !dbg !4115, !DIAssignID !4116
    #dbg_assign(i32 %53, !4055, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4116, ptr %4, !DIExpression(), !4062)
  %54 = load i32, ptr %42, align 4, !dbg !4117
  %55 = add nsw i32 %54, -1824, !dbg !4118
  store i32 %55, ptr %42, align 4, !dbg !4119, !DIAssignID !4120
    #dbg_assign(i32 %55, !4055, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4120, ptr %42, !DIExpression(), !4062)
  %56 = load i32, ptr %43, align 8, !dbg !4121
  %57 = icmp slt i32 %56, 0, !dbg !4123
  br i1 %57, label %58, label %61, !dbg !4124

58:                                               ; preds = %48
  %59 = load i32, ptr %47, align 16, !dbg !4125
  %60 = add nsw i32 %59, 1, !dbg !4127
  store i32 %60, ptr %47, align 16, !dbg !4128, !DIAssignID !4129
    #dbg_assign(i32 %60, !4056, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !4129, ptr %47, !DIExpression(), !4062)
    #dbg_value(i16 16, !4060, !DIExpression(), !4062)
    #dbg_value(!DIArgList(i32 %50, i32 16), !4058, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !4062)
  br label %103, !dbg !4130

61:                                               ; preds = %48
    #dbg_value(i16 32, !4060, !DIExpression(), !4062)
  %62 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !4132
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 512, !dbg !4135
  %64 = load i32, ptr addrspace(271) %63, align 16, !dbg !4135
  %65 = icmp slt i32 %53, %64, !dbg !4136
  br i1 %65, label %66, label %69, !dbg !4137

66:                                               ; preds = %61
  %67 = load i32, ptr %5, align 16, !dbg !4138
  %68 = add nsw i32 %67, 1, !dbg !4140
  store i32 %68, ptr %5, align 16, !dbg !4141, !DIAssignID !4142
    #dbg_assign(i32 %68, !4056, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4142, ptr %5, !DIExpression(), !4062)
    #dbg_value(i16 33, !4060, !DIExpression(), !4062)
  br label %69, !dbg !4143

69:                                               ; preds = %66, %61
  %70 = phi i16 [ 33, %66 ], [ 32, %61 ], !dbg !4144
    #dbg_value(i16 %70, !4060, !DIExpression(), !4062)
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 516, !dbg !4145
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !4145
  %73 = add nsw i32 %72, 1, !dbg !4147
  %74 = icmp slt i32 %73, %53, !dbg !4148
  br i1 %74, label %75, label %79, !dbg !4149

75:                                               ; preds = %69
  %76 = load i32, ptr %44, align 4, !dbg !4150
  %77 = add nsw i32 %76, 1, !dbg !4152
  store i32 %77, ptr %44, align 4, !dbg !4153, !DIAssignID !4154
    #dbg_assign(i32 %77, !4056, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4154, ptr %44, !DIExpression(), !4062)
  %78 = or disjoint i16 %70, 2, !dbg !4155
    #dbg_value(i16 %78, !4060, !DIExpression(), !4062)
  br label %79, !dbg !4156

79:                                               ; preds = %75, %69
  %80 = phi i16 [ %78, %75 ], [ %70, %69 ], !dbg !4144
    #dbg_value(i16 %80, !4060, !DIExpression(), !4062)
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 520, !dbg !4157
  %82 = load i32, ptr addrspace(271) %81, align 8, !dbg !4157
  %83 = icmp slt i32 %55, %82, !dbg !4159
  br i1 %83, label %84, label %88, !dbg !4160

84:                                               ; preds = %79
  %85 = load i32, ptr %45, align 8, !dbg !4161
  %86 = add nsw i32 %85, 1, !dbg !4163
  store i32 %86, ptr %45, align 8, !dbg !4164, !DIAssignID !4165
    #dbg_assign(i32 %86, !4056, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4165, ptr %45, !DIExpression(), !4062)
  %87 = or i16 %80, 4, !dbg !4166
    #dbg_value(i16 %87, !4060, !DIExpression(), !4062)
  br label %88, !dbg !4167

88:                                               ; preds = %84, %79
  %89 = phi i16 [ %87, %84 ], [ %80, %79 ], !dbg !4144
    #dbg_value(i16 %89, !4060, !DIExpression(), !4062)
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 524, !dbg !4168
  %91 = load i32, ptr addrspace(271) %90, align 4, !dbg !4168
  %92 = add nsw i32 %91, 1, !dbg !4170
  %93 = icmp slt i32 %92, %55, !dbg !4171
  br i1 %93, label %94, label %98, !dbg !4172

94:                                               ; preds = %88
  %95 = load i32, ptr %46, align 4, !dbg !4173
  %96 = add nsw i32 %95, 1, !dbg !4175
  store i32 %96, ptr %46, align 4, !dbg !4176, !DIAssignID !4177
    #dbg_assign(i32 %96, !4056, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4177, ptr %46, !DIExpression(), !4062)
  %97 = or i16 %89, 8, !dbg !4178
    #dbg_value(i16 %97, !4060, !DIExpression(), !4062)
  br label %98, !dbg !4179

98:                                               ; preds = %88, %94
  %99 = phi i16 [ %89, %88 ], [ %97, %94 ], !dbg !4180
    #dbg_value(i16 %99, !4060, !DIExpression(), !4062)
  %100 = zext nneg i16 %99 to i32, !dbg !4181
    #dbg_value(!DIArgList(i32 %50, i32 %100), !4058, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !4062)
  %101 = and i32 %100, 32735, !dbg !4182
  %102 = icmp eq i32 %101, 0, !dbg !4183
  br i1 %102, label %124, label %103, !dbg !4184

103:                                              ; preds = %58, %98
  %104 = phi i32 [ 16, %58 ], [ %100, %98 ]
  %105 = or i32 %104, %50, !dbg !4185
    #dbg_value(i32 %105, !4058, !DIExpression(), !4062)
  %106 = add nuw nsw i64 %49, 1, !dbg !4186
    #dbg_value(i64 %106, !4059, !DIExpression(), !4062)
  %107 = icmp eq i64 %106, 8, !dbg !4187
  br i1 %107, label %108, label %48, !dbg !4188, !llvm.loop !4189

108:                                              ; preds = %103
  %109 = and i32 %105, 1, !dbg !4192
  %110 = lshr i32 %105, 1, !dbg !4194
  %111 = and i32 %110, 1, !dbg !4194
  %112 = add nuw nsw i32 %111, %109, !dbg !4195
  %113 = lshr i32 %105, 2, !dbg !4196
  %114 = and i32 %113, 1, !dbg !4196
  %115 = add nuw nsw i32 %112, %114, !dbg !4197
  %116 = lshr i32 %105, 3, !dbg !4198
  %117 = and i32 %116, 1, !dbg !4198
  %118 = add nuw nsw i32 %115, %117, !dbg !4199
  %119 = icmp samesign ugt i32 %118, 1, !dbg !4200
  br i1 %119, label %124, label %120, !dbg !4201

120:                                              ; preds = %108
  %121 = and i32 %105, 48, !dbg !4202
  %122 = icmp eq i32 %121, 48, !dbg !4203
  %123 = zext i1 %122 to i32, !dbg !4204
  br label %124, !dbg !4205

124:                                              ; preds = %98, %108, %120
  %125 = phi i32 [ %123, %120 ], [ 1, %108 ], [ 1, %98 ], !dbg !4062
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #16, !dbg !4206
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #16, !dbg !4206
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #16, !dbg !4206
  ret i32 %125, !dbg !4207
}

; Function Attrs: noimplicitfloat
declare !dbg !4208 dso_local void @Vu0Cur_ProjectInt(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4211 dso_local void @EftGfx_UpdateClipPlanes() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4212 dso_local ptr @EftGfx_GetClipPlanes() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4213 dso_local void @BtlStage_GetWaterLevel(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSurf_BeginDraw(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2944 {
    #dbg_value(i32 %0, !2943, !DIExpression(), !4217)
    #dbg_value(i32 %1, !2946, !DIExpression(), !4217)
    #dbg_value(i32 3, !2949, !DIExpression(), !4217)
    #dbg_value(i32 poison, !2949, !DIExpression(), !4217)
  %3 = tail call ptr @Dma_BeginDirect() #15, !dbg !4218
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !4219
    #dbg_value(ptr addrspace(271) %4, !2947, !DIExpression(), !4217)
  store i64 1152921504606879758, ptr addrspace(271) %4, align 8, !dbg !4220
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !4221
  store i64 14, ptr addrspace(271) %5, align 8, !dbg !4222
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !4223
    #dbg_value(ptr addrspace(271) %6, !2947, !DIExpression(), !4217)
  %7 = icmp ult i32 %0, 3, !dbg !4224
  br i1 %7, label %8, label %14, !dbg !4224

8:                                                ; preds = %2
  %9 = zext nneg i32 %0 to i64, !dbg !4224
  %10 = getelementptr inbounds nuw i64, ptr @switch.table.EftSurf_BeginDraw, i64 %9, !dbg !4224
  %11 = load i64, ptr %10, align 8, !dbg !4224
  store i64 %11, ptr addrspace(271) %6, align 8, !dbg !4225
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 24, !dbg !4225
  store i64 66, ptr addrspace(271) %12, align 8, !dbg !4225
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !4225
  br label %14, !dbg !4226

14:                                               ; preds = %2, %8
  %15 = phi ptr addrspace(271) [ %6, %2 ], [ %13, %8 ], !dbg !4217
  %16 = icmp eq i32 %1, 0, !dbg !4226
    #dbg_value(i32 poison, !2949, !DIExpression(), !4217)
    #dbg_value(ptr addrspace(271) %15, !2947, !DIExpression(), !4217)
  store i64 96, ptr addrspace(271) %15, align 8, !dbg !4228
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 8, !dbg !4229
  store i64 20, ptr addrspace(271) %17, align 8, !dbg !4230
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 16, !dbg !4231
    #dbg_value(ptr addrspace(271) %18, !2947, !DIExpression(), !4217)
  %19 = select i1 %16, i64 458752, i64 196608, !dbg !4232
  store i64 %19, ptr addrspace(271) %18, align 8, !dbg !4233
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 24, !dbg !4234
  store i64 71, ptr addrspace(271) %20, align 8, !dbg !4235
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 32, !dbg !4236
    #dbg_value(ptr addrspace(271) %21, !2947, !DIExpression(), !4217)
  store i64 0, ptr addrspace(271) %21, align 8, !dbg !4237
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 40, !dbg !4238
  store i64 8, ptr addrspace(271) %22, align 8, !dbg !4239
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 48, !dbg !4240
    #dbg_value(ptr addrspace(271) %23, !2947, !DIExpression(), !4217)
  store i64 5117051104, ptr addrspace(271) %23, align 8, !dbg !4241
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 56, !dbg !4242
  store i64 78, ptr addrspace(271) %24, align 8, !dbg !4243
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 64, !dbg !4244
    #dbg_value(ptr addrspace(271) %25, !2947, !DIExpression(), !4217)
  store i64 1, ptr addrspace(271) %25, align 8, !dbg !4245
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 72, !dbg !4246
  store i64 70, ptr addrspace(271) %26, align 8, !dbg !4247
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 80, !dbg !4248
    #dbg_value(ptr addrspace(271) %27, !2947, !DIExpression(), !4217)
  store i64 72, ptr addrspace(271) %27, align 8, !dbg !4249
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 88, !dbg !4250
  store i64 67, ptr addrspace(271) %28, align 8, !dbg !4251
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 96, !dbg !4252
    #dbg_value(ptr addrspace(271) %29, !2947, !DIExpression(), !4217)
  store i64 96, ptr addrspace(271) %29, align 8, !dbg !4253
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 104, !dbg !4254
  store i64 21, ptr addrspace(271) %30, align 8, !dbg !4255
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 112, !dbg !4256
    #dbg_value(ptr addrspace(271) %31, !2947, !DIExpression(), !4217)
  store i64 %19, ptr addrspace(271) %31, align 8, !dbg !4257
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 120, !dbg !4258
  store i64 72, ptr addrspace(271) %32, align 8, !dbg !4259
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 128, !dbg !4260
    #dbg_value(ptr addrspace(271) %33, !2947, !DIExpression(), !4217)
  store i64 0, ptr addrspace(271) %33, align 8, !dbg !4261
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 136, !dbg !4262
  store i64 9, ptr addrspace(271) %34, align 8, !dbg !4263
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 144, !dbg !4264
    #dbg_value(ptr addrspace(271) %35, !2947, !DIExpression(), !4217)
  store i64 5117051104, ptr addrspace(271) %35, align 8, !dbg !4265
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 152, !dbg !4266
  store i64 79, ptr addrspace(271) %36, align 8, !dbg !4267
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 160, !dbg !4268
    #dbg_value(ptr addrspace(271) %37, !2947, !DIExpression(), !4217)
  %38 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !4269
  %39 = and i32 %38, 1, !dbg !4270
  %40 = icmp eq i32 %39, 0, !dbg !4271
  %41 = select i1 %40, i64 524400, i64 524288, !dbg !4272
  store i64 %41, ptr addrspace(271) %37, align 8, !dbg !4273
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 168, !dbg !4274
  store i64 77, ptr addrspace(271) %42, align 8, !dbg !4275
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 176, !dbg !4276
    #dbg_value(ptr addrspace(271) %43, !2947, !DIExpression(), !4217)
  store i64 125344325595136, ptr addrspace(271) %43, align 8, !dbg !4277
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 184, !dbg !4278
  store i64 25, ptr addrspace(271) %44, align 8, !dbg !4279
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 192, !dbg !4280
    #dbg_value(ptr addrspace(271) %45, !2947, !DIExpression(), !4217)
  store i64 125819314623152128, ptr addrspace(271) %45, align 8, !dbg !4281
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 200, !dbg !4282
  store i64 65, ptr addrspace(271) %46, align 8, !dbg !4283
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 208, !dbg !4284
    #dbg_value(ptr addrspace(271) %47, !2947, !DIExpression(), !4217)
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !4285
  tail call void @Dma_EndDirect(ptr noundef %48) #15, !dbg !4286
  ret void, !dbg !4287
}

; Function Attrs: noimplicitfloat
declare !dbg !4288 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4291 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4292 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4293 dso_local float @Vec3_DistSq(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4294 dso_local void @ClipVtx_Set(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4298 dso_local float @Mathf_Sin(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSurf_DrawReflectTriClipped(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !4301 {
  %4 = alloca [16 x %struct.EftSurfVtx], align 16, !DIAssignID !4321
    #dbg_assign(i1 poison, !4309, !DIExpression(), !4321, ptr %4, !DIExpression(), !4322)
  %5 = alloca [9 x [4 x i32]], align 16, !DIAssignID !4323
    #dbg_assign(i1 poison, !4313, !DIExpression(), !4323, ptr %5, !DIExpression(), !4322)
  %6 = alloca [9 x %struct.Vec4], align 16, !DIAssignID !4324
    #dbg_assign(i1 poison, !4316, !DIExpression(), !4324, ptr %6, !DIExpression(), !4322)
    #dbg_value(ptr %0, !4306, !DIExpression(), !4322)
    #dbg_value(ptr %1, !4307, !DIExpression(), !4322)
    #dbg_value(ptr %2, !4308, !DIExpression(), !4322)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #16, !dbg !4325
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(144) %4, ptr noundef nonnull align 16 dereferenceable(144) %0, i64 144, i1 false), !dbg !4326, !DIAssignID !4327
    #dbg_assign(i1 poison, !4309, !DIExpression(DW_OP_LLVM_fragment, 0, 1152), !4327, ptr %4, !DIExpression(), !4322)
    #dbg_value(ptr %4, !4306, !DIExpression(), !4322)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #16, !dbg !4328
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #16, !dbg !4329
  %7 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !4330
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !4331
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 8, !dbg !4332
    #dbg_value(i32 4, !4320, !DIExpression(), !4322)
    #dbg_value(i32 3, !4319, !DIExpression(), !4322)
    #dbg_value(ptr addrspace(271) %9, !4318, !DIExpression(), !4322)
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !4333
  %11 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %4, ptr noundef %10, i32 noundef 3) #15, !dbg !4336
    #dbg_value(i32 %11, !4319, !DIExpression(), !4322)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !4337
    #dbg_value(ptr addrspace(271) %12, !4318, !DIExpression(), !4322)
    #dbg_value(i32 3, !4320, !DIExpression(), !4322)
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !4333
  %14 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %4, ptr noundef %13, i32 noundef %11) #15, !dbg !4338
    #dbg_value(i32 %14, !4319, !DIExpression(), !4322)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 32, !dbg !4339
    #dbg_value(ptr addrspace(271) %15, !4318, !DIExpression(), !4322)
    #dbg_value(i32 2, !4320, !DIExpression(), !4322)
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !4333
  %17 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %4, ptr noundef %16, i32 noundef %14) #15, !dbg !4340
    #dbg_value(i32 %17, !4319, !DIExpression(), !4322)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 48, !dbg !4341
    #dbg_value(ptr addrspace(271) %18, !4318, !DIExpression(), !4322)
    #dbg_value(i32 1, !4320, !DIExpression(), !4322)
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !4333
  %20 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %4, ptr noundef %19, i32 noundef %17) #15, !dbg !4342
    #dbg_value(i32 %20, !4319, !DIExpression(), !4322)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 64, !dbg !4343
    #dbg_value(ptr addrspace(271) %21, !4318, !DIExpression(), !4322)
    #dbg_value(i32 0, !4320, !DIExpression(), !4322)
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !4333
  %23 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %4, ptr noundef %22, i32 noundef %20) #15, !dbg !4344
    #dbg_value(i32 %23, !4319, !DIExpression(), !4322)
    #dbg_value(ptr addrspace(271) %21, !4318, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !4322)
    #dbg_value(i32 -1, !4320, !DIExpression(), !4322)
  %24 = icmp eq i32 %23, 0, !dbg !4345
  br i1 %24, label %44, label %25, !dbg !4347

25:                                               ; preds = %3
  %26 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !4348
  call void @ClipPoly_ProjectCur(ptr addrspace(271) noundef %26, ptr noundef nonnull %6, ptr noundef nonnull %4, i32 noundef %23) #15, !dbg !4350
    #dbg_value(i32 2, !4320, !DIExpression(), !4322)
  %27 = icmp sgt i32 %23, 2, !dbg !4351
  br i1 %27, label %28, label %44, !dbg !4353

28:                                               ; preds = %25
  %29 = getelementptr inbounds nuw i8, ptr %4, i64 32
  %30 = zext nneg i32 %23 to i64, !dbg !4354
  br label %31, !dbg !4353

31:                                               ; preds = %28, %31
  %32 = phi i64 [ 2, %28 ], [ %42, %31 ]
    #dbg_value(i64 %32, !4320, !DIExpression(), !4322)
  %33 = add nsw i64 %32, -1, !dbg !4355
  %34 = getelementptr inbounds [4 x i32], ptr %5, i64 %33, !dbg !4357
  %35 = getelementptr inbounds nuw [4 x i32], ptr %5, i64 %32, !dbg !4358
  %36 = getelementptr inbounds %struct.EftSurfVtx, ptr %4, i64 %33, !dbg !4359
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 32, !dbg !4360
  %38 = getelementptr inbounds nuw %struct.EftSurfVtx, ptr %4, i64 %32, !dbg !4361
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 32, !dbg !4362
  %40 = getelementptr inbounds %struct.Vec4, ptr %6, i64 %33, !dbg !4363
  %41 = getelementptr inbounds nuw %struct.Vec4, ptr %6, i64 %32, !dbg !4364
  call void @EftSurf_DrawTriDirect(ptr noundef nonnull %5, ptr noundef nonnull %34, ptr noundef nonnull %35, ptr noundef nonnull %29, ptr noundef nonnull %37, ptr noundef nonnull %39, ptr noundef nonnull %6, ptr noundef nonnull %40, ptr noundef nonnull %41, i32 noundef 0, ptr noundef %1, ptr noundef %2, i32 noundef 2) #15, !dbg !4365
  %42 = add nuw nsw i64 %32, 1, !dbg !4366
    #dbg_value(i64 %42, !4320, !DIExpression(), !4322)
  %43 = icmp eq i64 %42, %30, !dbg !4354
  br i1 %43, label %44, label %31, !dbg !4367, !llvm.loop !4368

44:                                               ; preds = %31, %25, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #16, !dbg !4371
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #16, !dbg !4371
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #16, !dbg !4371
  ret void, !dbg !4372
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSurf_DrawReflectTri(ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !4373 {
  %4 = alloca [3 x [4 x i32]], align 16, !DIAssignID !4383
    #dbg_assign(i1 poison, !4378, !DIExpression(), !4383, ptr %4, !DIExpression(), !4384)
  %5 = alloca [3 x %struct.Vec4], align 16, !DIAssignID !4385
    #dbg_assign(i1 poison, !4381, !DIExpression(), !4385, ptr %5, !DIExpression(), !4384)
    #dbg_value(ptr %0, !4375, !DIExpression(), !4384)
    #dbg_value(ptr %1, !4376, !DIExpression(), !4384)
    #dbg_value(ptr %2, !4377, !DIExpression(), !4384)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #16, !dbg !4386
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #16, !dbg !4387
  %6 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !4388
  call void @ClipPoly_ProjectCur(ptr addrspace(271) noundef %6, ptr noundef nonnull %5, ptr noundef %0, i32 noundef 3) #15, !dbg !4389
    #dbg_value(ptr %4, !4390, !DIExpression(), !4399)
    #dbg_value(i32 1776, !4395, !DIExpression(), !4399)
    #dbg_value(i32 2320, !4396, !DIExpression(), !4399)
    #dbg_value(i32 2288, !4397, !DIExpression(), !4399)
    #dbg_value(i32 1808, !4398, !DIExpression(), !4399)
  %7 = call i32 @BtlScene_IsSingleView() #15, !dbg !4402
  %8 = icmp eq i32 %7, 0, !dbg !4404
  br i1 %8, label %9, label %14, !dbg !4405

9:                                                ; preds = %3
  %10 = call i32 @BtlScene_IsSecondView() #15, !dbg !4406
  %11 = icmp eq i32 %10, 0, !dbg !4409
  %12 = select i1 %11, i32 33024, i32 37120
  %13 = select i1 %11, i32 28416, i32 32512
  br label %14

14:                                               ; preds = %9, %3
  %15 = phi i32 [ 37120, %3 ], [ %12, %9 ], !dbg !4399
  %16 = phi i32 [ 28416, %3 ], [ %13, %9 ], !dbg !4399
    #dbg_value(i32 %16, !4395, !DIExpression(), !4399)
    #dbg_value(i32 %15, !4396, !DIExpression(), !4399)
  %17 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !4410
  %18 = load i32, ptr %17, align 8, !dbg !4410
  %19 = icmp slt i32 %18, 1, !dbg !4412
  br i1 %19, label %30, label %20, !dbg !4413

20:                                               ; preds = %14
  %21 = load i32, ptr %4, align 16, !dbg !4414
  %22 = icmp slt i32 %21, %15, !dbg !4416
  %23 = icmp sgt i32 %21, %16
  %24 = select i1 %22, i1 %23, i1 false, !dbg !4417
  br i1 %24, label %25, label %30, !dbg !4417

25:                                               ; preds = %20
  %26 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !4418
  %27 = load i32, ptr %26, align 4, !dbg !4418
  %28 = add i32 %27, -28929, !dbg !4420
  %29 = icmp ult i32 %28, 7679, !dbg !4420
  br i1 %29, label %80, label %30, !dbg !4420

30:                                               ; preds = %20, %14, %25
  %31 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !4421
    #dbg_value(ptr %31, !4390, !DIExpression(), !4422)
    #dbg_value(i32 1776, !4395, !DIExpression(), !4422)
    #dbg_value(i32 2320, !4396, !DIExpression(), !4422)
    #dbg_value(i32 2288, !4397, !DIExpression(), !4422)
    #dbg_value(i32 1808, !4398, !DIExpression(), !4422)
  %32 = call i32 @BtlScene_IsSingleView() #15, !dbg !4424
  %33 = icmp eq i32 %32, 0, !dbg !4425
  br i1 %33, label %34, label %39, !dbg !4426

34:                                               ; preds = %30
  %35 = call i32 @BtlScene_IsSecondView() #15, !dbg !4427
  %36 = icmp eq i32 %35, 0, !dbg !4428
  %37 = select i1 %36, i32 33024, i32 37120
  %38 = select i1 %36, i32 28416, i32 32512
  br label %39

39:                                               ; preds = %34, %30
  %40 = phi i32 [ 37120, %30 ], [ %37, %34 ], !dbg !4422
  %41 = phi i32 [ 28416, %30 ], [ %38, %34 ], !dbg !4422
    #dbg_value(i32 %41, !4395, !DIExpression(), !4422)
    #dbg_value(i32 %40, !4396, !DIExpression(), !4422)
  %42 = getelementptr inbounds nuw i8, ptr %4, i64 24, !dbg !4429
  %43 = load i32, ptr %42, align 8, !dbg !4429
  %44 = icmp slt i32 %43, 1, !dbg !4430
  br i1 %44, label %55, label %45, !dbg !4431

45:                                               ; preds = %39
  %46 = load i32, ptr %31, align 16, !dbg !4432
  %47 = icmp slt i32 %46, %40, !dbg !4433
  %48 = icmp sgt i32 %46, %41
  %49 = select i1 %47, i1 %48, i1 false, !dbg !4434
  br i1 %49, label %50, label %55, !dbg !4434

50:                                               ; preds = %45
  %51 = getelementptr inbounds nuw i8, ptr %4, i64 20, !dbg !4435
  %52 = load i32, ptr %51, align 4, !dbg !4435
  %53 = add i32 %52, -28929, !dbg !4436
  %54 = icmp ult i32 %53, 7679, !dbg !4436
  br i1 %54, label %80, label %55, !dbg !4436

55:                                               ; preds = %45, %39, %50
  %56 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !4437
    #dbg_value(ptr %56, !4390, !DIExpression(), !4438)
    #dbg_value(i32 1776, !4395, !DIExpression(), !4438)
    #dbg_value(i32 2320, !4396, !DIExpression(), !4438)
    #dbg_value(i32 2288, !4397, !DIExpression(), !4438)
    #dbg_value(i32 1808, !4398, !DIExpression(), !4438)
  %57 = call i32 @BtlScene_IsSingleView() #15, !dbg !4440
  %58 = icmp eq i32 %57, 0, !dbg !4441
  br i1 %58, label %59, label %64, !dbg !4442

59:                                               ; preds = %55
  %60 = call i32 @BtlScene_IsSecondView() #15, !dbg !4443
  %61 = icmp eq i32 %60, 0, !dbg !4444
  %62 = select i1 %61, i32 33024, i32 37120
  %63 = select i1 %61, i32 28416, i32 32512
  br label %64

64:                                               ; preds = %59, %55
  %65 = phi i32 [ 37120, %55 ], [ %62, %59 ], !dbg !4438
  %66 = phi i32 [ 28416, %55 ], [ %63, %59 ], !dbg !4438
    #dbg_value(i32 %66, !4395, !DIExpression(), !4438)
    #dbg_value(i32 %65, !4396, !DIExpression(), !4438)
  %67 = getelementptr inbounds nuw i8, ptr %4, i64 40, !dbg !4445
  %68 = load i32, ptr %67, align 8, !dbg !4445
  %69 = icmp slt i32 %68, 1, !dbg !4446
  br i1 %69, label %88, label %70, !dbg !4447

70:                                               ; preds = %64
  %71 = load i32, ptr %56, align 16, !dbg !4448
  %72 = icmp slt i32 %71, %65, !dbg !4449
  %73 = icmp sgt i32 %71, %66
  %74 = select i1 %72, i1 %73, i1 false, !dbg !4450
  br i1 %74, label %75, label %88, !dbg !4450

75:                                               ; preds = %70
  %76 = getelementptr inbounds nuw i8, ptr %4, i64 36, !dbg !4451
  %77 = load i32, ptr %76, align 4, !dbg !4451
  %78 = add i32 %77, -28929, !dbg !4452
  %79 = icmp ult i32 %78, 7679, !dbg !4452
  br i1 %79, label %80, label %88, !dbg !4452

80:                                               ; preds = %75, %50, %25
  %81 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !4453
  %82 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !4454
  %83 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !4455
  %84 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !4456
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !4457
  %86 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !4458
  %87 = getelementptr inbounds nuw i8, ptr %5, i64 32, !dbg !4459
  call void @EftSurf_DrawTriDirect(ptr noundef nonnull %4, ptr noundef nonnull %81, ptr noundef nonnull %82, ptr noundef nonnull %83, ptr noundef nonnull %84, ptr noundef nonnull %85, ptr noundef nonnull %5, ptr noundef nonnull %86, ptr noundef nonnull %87, i32 noundef 0, ptr noundef %1, ptr noundef %2, i32 noundef 2) #15, !dbg !4460
  br label %88, !dbg !4461

88:                                               ; preds = %70, %64, %75, %80
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #16, !dbg !4461
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #16, !dbg !4461
  ret void, !dbg !4462
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSurf_DrawTriClipped(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #0 !dbg !4463 {
  %3 = alloca [16 x %struct.EftSurfVtx], align 16, !DIAssignID !4483
    #dbg_assign(i1 poison, !4469, !DIExpression(), !4483, ptr %3, !DIExpression(), !4484)
  %4 = alloca [9 x %struct.EftScreenPos], align 16, !DIAssignID !4485
    #dbg_assign(i1 poison, !4470, !DIExpression(), !4485, ptr %4, !DIExpression(), !4484)
  %5 = alloca [9 x %struct.Vec4], align 16, !DIAssignID !4486
    #dbg_assign(i1 poison, !4479, !DIExpression(), !4486, ptr %5, !DIExpression(), !4484)
    #dbg_value(ptr %0, !4467, !DIExpression(), !4484)
    #dbg_value(i64 %1, !4468, !DIExpression(), !4484)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #16, !dbg !4487
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(144) %3, ptr noundef nonnull align 16 dereferenceable(144) %0, i64 144, i1 false), !dbg !4488, !DIAssignID !4489
    #dbg_assign(i1 poison, !4469, !DIExpression(DW_OP_LLVM_fragment, 0, 1152), !4489, ptr %3, !DIExpression(), !4484)
    #dbg_value(ptr %3, !4467, !DIExpression(), !4484)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #16, !dbg !4490
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #16, !dbg !4491
  %6 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !4492
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !4493
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 8, !dbg !4494
    #dbg_value(i32 4, !4482, !DIExpression(), !4484)
    #dbg_value(i32 3, !4481, !DIExpression(), !4484)
    #dbg_value(ptr addrspace(271) %8, !4480, !DIExpression(), !4484)
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !4495
  %10 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %3, ptr noundef %9, i32 noundef 3) #15, !dbg !4498
    #dbg_value(i32 %10, !4481, !DIExpression(), !4484)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !4499
    #dbg_value(ptr addrspace(271) %11, !4480, !DIExpression(), !4484)
    #dbg_value(i32 3, !4482, !DIExpression(), !4484)
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !4495
  %13 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %3, ptr noundef %12, i32 noundef %10) #15, !dbg !4500
    #dbg_value(i32 %13, !4481, !DIExpression(), !4484)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 32, !dbg !4501
    #dbg_value(ptr addrspace(271) %14, !4480, !DIExpression(), !4484)
    #dbg_value(i32 2, !4482, !DIExpression(), !4484)
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !4495
  %16 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %3, ptr noundef %15, i32 noundef %13) #15, !dbg !4502
    #dbg_value(i32 %16, !4481, !DIExpression(), !4484)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 48, !dbg !4503
    #dbg_value(ptr addrspace(271) %17, !4480, !DIExpression(), !4484)
    #dbg_value(i32 1, !4482, !DIExpression(), !4484)
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !4495
  %19 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %3, ptr noundef %18, i32 noundef %16) #15, !dbg !4504
    #dbg_value(i32 %19, !4481, !DIExpression(), !4484)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 64, !dbg !4505
    #dbg_value(ptr addrspace(271) %20, !4480, !DIExpression(), !4484)
    #dbg_value(i32 0, !4482, !DIExpression(), !4484)
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !4495
  %22 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %3, ptr noundef %21, i32 noundef %19) #15, !dbg !4506
    #dbg_value(i32 %22, !4481, !DIExpression(), !4484)
    #dbg_value(ptr addrspace(271) %20, !4480, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !4484)
    #dbg_value(i32 -1, !4482, !DIExpression(), !4484)
  %23 = icmp eq i32 %22, 0, !dbg !4507
  br i1 %23, label %58, label %24, !dbg !4509

24:                                               ; preds = %2
  %25 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !4510
  call void @ClipPoly_ProjectCur(ptr addrspace(271) noundef %25, ptr noundef nonnull %5, ptr noundef nonnull %3, i32 noundef %22) #15, !dbg !4512
    #dbg_value(i32 2, !4482, !DIExpression(), !4484)
  %26 = icmp sgt i32 %22, 2, !dbg !4513
  br i1 %26, label %27, label %58, !dbg !4515

27:                                               ; preds = %24
  %28 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %29 = getelementptr inbounds nuw i8, ptr %3, i64 32
  %30 = zext nneg i32 %22 to i64, !dbg !4516
  br label %31, !dbg !4515

31:                                               ; preds = %27, %49
  %32 = phi i64 [ 2, %27 ], [ %56, %49 ]
    #dbg_value(i64 %32, !4482, !DIExpression(), !4484)
  %33 = load i32, ptr %28, align 8, !dbg !4517
  %34 = icmp sgt i32 %33, 16777215, !dbg !4520
  br i1 %34, label %35, label %36, !dbg !4521

35:                                               ; preds = %31
  store i32 16777215, ptr %28, align 8, !dbg !4522, !DIAssignID !4524
    #dbg_assign(i32 16777215, !4470, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4524, ptr %28, !DIExpression(), !4484)
  br label %36, !dbg !4525

36:                                               ; preds = %35, %31
  %37 = add nsw i64 %32, -1, !dbg !4526
  %38 = getelementptr inbounds %struct.EftScreenPos, ptr %4, i64 %37, !dbg !4528
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 8, !dbg !4529
  %40 = load i32, ptr %39, align 8, !dbg !4529
  %41 = icmp sgt i32 %40, 16777215, !dbg !4530
  br i1 %41, label %42, label %43, !dbg !4531

42:                                               ; preds = %36
  store i32 16777215, ptr %39, align 8, !dbg !4532
  br label %43, !dbg !4534

43:                                               ; preds = %42, %36
  %44 = getelementptr inbounds nuw %struct.EftScreenPos, ptr %4, i64 %32, !dbg !4535
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 8, !dbg !4537
  %46 = load i32, ptr %45, align 8, !dbg !4537
  %47 = icmp sgt i32 %46, 16777215, !dbg !4538
  br i1 %47, label %48, label %49, !dbg !4539

48:                                               ; preds = %43
  store i32 16777215, ptr %45, align 8, !dbg !4540
  br label %49, !dbg !4542

49:                                               ; preds = %48, %43
  %50 = getelementptr inbounds %struct.Vec4, ptr %5, i64 %37, !dbg !4543
  %51 = getelementptr inbounds nuw %struct.Vec4, ptr %5, i64 %32, !dbg !4544
  %52 = getelementptr inbounds %struct.EftSurfVtx, ptr %3, i64 %37, !dbg !4545
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 32, !dbg !4546
  %54 = getelementptr inbounds nuw %struct.EftSurfVtx, ptr %3, i64 %32, !dbg !4547
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 32, !dbg !4548
  call void @EftSurf_PutTri(ptr noundef nonnull %4, ptr noundef nonnull %38, ptr noundef nonnull %44, ptr noundef nonnull %5, ptr noundef nonnull %50, ptr noundef nonnull %51, ptr noundef nonnull %29, ptr noundef nonnull %53, ptr noundef nonnull %55, i64 noundef %1) #17, !dbg !4549
  %56 = add nuw nsw i64 %32, 1, !dbg !4550
    #dbg_value(i64 %56, !4482, !DIExpression(), !4484)
  %57 = icmp eq i64 %56, %30, !dbg !4516
  br i1 %57, label %58, label %31, !dbg !4551, !llvm.loop !4552

58:                                               ; preds = %49, %24, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #16, !dbg !4555
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #16, !dbg !4555
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #16, !dbg !4555
  ret void, !dbg !4556
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSurf_DrawTri(ptr noundef %0, i64 noundef %1) local_unnamed_addr #0 !dbg !4557 {
  %3 = alloca [3 x [4 x i32]], align 16, !DIAssignID !4563
    #dbg_assign(i1 poison, !4561, !DIExpression(), !4563, ptr %3, !DIExpression(), !4564)
  %4 = alloca [3 x %struct.Vec4], align 16, !DIAssignID !4565
    #dbg_assign(i1 poison, !4562, !DIExpression(), !4565, ptr %4, !DIExpression(), !4564)
    #dbg_value(ptr %0, !4559, !DIExpression(), !4564)
    #dbg_value(i64 %1, !4560, !DIExpression(), !4564)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #16, !dbg !4566
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #16, !dbg !4567
  %5 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !4568
  call void @ClipPoly_ProjectCur(ptr addrspace(271) noundef %5, ptr noundef nonnull %4, ptr noundef %0, i32 noundef 3) #15, !dbg !4569
    #dbg_value(ptr %3, !4390, !DIExpression(), !4570)
    #dbg_value(i32 1776, !4395, !DIExpression(), !4570)
    #dbg_value(i32 2320, !4396, !DIExpression(), !4570)
    #dbg_value(i32 2288, !4397, !DIExpression(), !4570)
    #dbg_value(i32 1808, !4398, !DIExpression(), !4570)
  %6 = call i32 @BtlScene_IsSingleView() #15, !dbg !4573
  %7 = icmp eq i32 %6, 0, !dbg !4574
  br i1 %7, label %8, label %13, !dbg !4575

8:                                                ; preds = %2
  %9 = call i32 @BtlScene_IsSecondView() #15, !dbg !4576
  %10 = icmp eq i32 %9, 0, !dbg !4577
  %11 = select i1 %10, i32 33024, i32 37120
  %12 = select i1 %10, i32 28416, i32 32512
  br label %13

13:                                               ; preds = %8, %2
  %14 = phi i32 [ 37120, %2 ], [ %11, %8 ], !dbg !4570
  %15 = phi i32 [ 28416, %2 ], [ %12, %8 ], !dbg !4570
    #dbg_value(i32 %15, !4395, !DIExpression(), !4570)
    #dbg_value(i32 %14, !4396, !DIExpression(), !4570)
  %16 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !4578
  %17 = load i32, ptr %16, align 8, !dbg !4578
  %18 = icmp slt i32 %17, 1, !dbg !4579
  br i1 %18, label %29, label %19, !dbg !4580

19:                                               ; preds = %13
  %20 = load i32, ptr %3, align 16, !dbg !4581
  %21 = icmp slt i32 %20, %14, !dbg !4582
  %22 = icmp sgt i32 %20, %15
  %23 = select i1 %21, i1 %22, i1 false, !dbg !4583
  br i1 %23, label %24, label %29, !dbg !4583

24:                                               ; preds = %19
  %25 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !4584
  %26 = load i32, ptr %25, align 4, !dbg !4584
  %27 = add i32 %26, -28929, !dbg !4585
  %28 = icmp ult i32 %27, 7679, !dbg !4585
  br i1 %28, label %79, label %29, !dbg !4585

29:                                               ; preds = %19, %13, %24
  %30 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !4586
    #dbg_value(ptr %30, !4390, !DIExpression(), !4587)
    #dbg_value(i32 1776, !4395, !DIExpression(), !4587)
    #dbg_value(i32 2320, !4396, !DIExpression(), !4587)
    #dbg_value(i32 2288, !4397, !DIExpression(), !4587)
    #dbg_value(i32 1808, !4398, !DIExpression(), !4587)
  %31 = call i32 @BtlScene_IsSingleView() #15, !dbg !4589
  %32 = icmp eq i32 %31, 0, !dbg !4590
  br i1 %32, label %33, label %38, !dbg !4591

33:                                               ; preds = %29
  %34 = call i32 @BtlScene_IsSecondView() #15, !dbg !4592
  %35 = icmp eq i32 %34, 0, !dbg !4593
  %36 = select i1 %35, i32 33024, i32 37120
  %37 = select i1 %35, i32 28416, i32 32512
  br label %38

38:                                               ; preds = %33, %29
  %39 = phi i32 [ 37120, %29 ], [ %36, %33 ], !dbg !4587
  %40 = phi i32 [ 28416, %29 ], [ %37, %33 ], !dbg !4587
    #dbg_value(i32 %40, !4395, !DIExpression(), !4587)
    #dbg_value(i32 %39, !4396, !DIExpression(), !4587)
  %41 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !4594
  %42 = load i32, ptr %41, align 8, !dbg !4594
  %43 = icmp slt i32 %42, 1, !dbg !4595
  br i1 %43, label %54, label %44, !dbg !4596

44:                                               ; preds = %38
  %45 = load i32, ptr %30, align 16, !dbg !4597
  %46 = icmp slt i32 %45, %39, !dbg !4598
  %47 = icmp sgt i32 %45, %40
  %48 = select i1 %46, i1 %47, i1 false, !dbg !4599
  br i1 %48, label %49, label %54, !dbg !4599

49:                                               ; preds = %44
  %50 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !4600
  %51 = load i32, ptr %50, align 4, !dbg !4600
  %52 = add i32 %51, -28929, !dbg !4601
  %53 = icmp ult i32 %52, 7679, !dbg !4601
  br i1 %53, label %79, label %54, !dbg !4601

54:                                               ; preds = %44, %38, %49
  %55 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !4602
    #dbg_value(ptr %55, !4390, !DIExpression(), !4603)
    #dbg_value(i32 1776, !4395, !DIExpression(), !4603)
    #dbg_value(i32 2320, !4396, !DIExpression(), !4603)
    #dbg_value(i32 2288, !4397, !DIExpression(), !4603)
    #dbg_value(i32 1808, !4398, !DIExpression(), !4603)
  %56 = call i32 @BtlScene_IsSingleView() #15, !dbg !4605
  %57 = icmp eq i32 %56, 0, !dbg !4606
  br i1 %57, label %58, label %63, !dbg !4607

58:                                               ; preds = %54
  %59 = call i32 @BtlScene_IsSecondView() #15, !dbg !4608
  %60 = icmp eq i32 %59, 0, !dbg !4609
  %61 = select i1 %60, i32 33024, i32 37120
  %62 = select i1 %60, i32 28416, i32 32512
  br label %63

63:                                               ; preds = %58, %54
  %64 = phi i32 [ 37120, %54 ], [ %61, %58 ], !dbg !4603
  %65 = phi i32 [ 28416, %54 ], [ %62, %58 ], !dbg !4603
    #dbg_value(i32 %65, !4395, !DIExpression(), !4603)
    #dbg_value(i32 %64, !4396, !DIExpression(), !4603)
  %66 = getelementptr inbounds nuw i8, ptr %3, i64 40, !dbg !4610
  %67 = load i32, ptr %66, align 8, !dbg !4610
  %68 = icmp slt i32 %67, 1, !dbg !4611
  br i1 %68, label %87, label %69, !dbg !4612

69:                                               ; preds = %63
  %70 = load i32, ptr %55, align 16, !dbg !4613
  %71 = icmp slt i32 %70, %64, !dbg !4614
  %72 = icmp sgt i32 %70, %65
  %73 = select i1 %71, i1 %72, i1 false, !dbg !4615
  br i1 %73, label %74, label %87, !dbg !4615

74:                                               ; preds = %69
  %75 = getelementptr inbounds nuw i8, ptr %3, i64 36, !dbg !4616
  %76 = load i32, ptr %75, align 4, !dbg !4616
  %77 = add i32 %76, -28929, !dbg !4617
  %78 = icmp ult i32 %77, 7679, !dbg !4617
  br i1 %78, label %79, label %87, !dbg !4617

79:                                               ; preds = %74, %49, %24
  %80 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !4618
  %81 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !4619
  %82 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !4620
  %83 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !4621
  %84 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !4622
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !4623
  %86 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !4624
  call void @EftSurf_PutTri(ptr noundef nonnull %3, ptr noundef nonnull %80, ptr noundef nonnull %81, ptr noundef nonnull %4, ptr noundef nonnull %82, ptr noundef nonnull %83, ptr noundef nonnull %84, ptr noundef nonnull %85, ptr noundef nonnull %86, i64 noundef %1) #17, !dbg !4625
  br label %87, !dbg !4626

87:                                               ; preds = %69, %63, %74, %79
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #16, !dbg !4626
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #16, !dbg !4626
  ret void, !dbg !4627
}

; Function Attrs: noimplicitfloat
declare !dbg !4628 dso_local void @EftSurf_DrawPolyOtClipped(ptr noundef, i32 noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSurf_DrawTriOtClipped(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 %2, i32 noundef %3, i64 noundef %4, i32 noundef %5) local_unnamed_addr #0 !dbg !4631 {
  %7 = alloca [16 x %struct.EftSurfVtx], align 16, !DIAssignID !4652
    #dbg_assign(i1 poison, !4641, !DIExpression(), !4652, ptr %7, !DIExpression(), !4653)
  %8 = alloca [9 x %struct.EftScreenPos], align 16, !DIAssignID !4654
    #dbg_assign(i1 poison, !4642, !DIExpression(), !4654, ptr %8, !DIExpression(), !4653)
  %9 = alloca [9 x %struct.Vec4], align 16, !DIAssignID !4655
    #dbg_assign(i1 poison, !4643, !DIExpression(), !4655, ptr %9, !DIExpression(), !4653)
    #dbg_value(ptr %0, !4635, !DIExpression(), !4653)
    #dbg_value(i32 %1, !4636, !DIExpression(), !4653)
    #dbg_value(i32 poison, !4637, !DIExpression(), !4653)
    #dbg_value(i32 %3, !4638, !DIExpression(), !4653)
    #dbg_value(i64 %4, !4639, !DIExpression(), !4653)
    #dbg_value(i32 %5, !4640, !DIExpression(), !4653)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #16, !dbg !4656
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(144) %7, ptr noundef nonnull align 16 dereferenceable(144) %0, i64 144, i1 false), !dbg !4657, !DIAssignID !4658
    #dbg_assign(i1 poison, !4641, !DIExpression(DW_OP_LLVM_fragment, 0, 1152), !4658, ptr %7, !DIExpression(), !4653)
    #dbg_value(ptr %7, !4635, !DIExpression(), !4653)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #16, !dbg !4659
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #16, !dbg !4660
  %10 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !4661
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !4662
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 8, !dbg !4663
    #dbg_value(i32 4, !4646, !DIExpression(), !4653)
    #dbg_value(i32 3, !4645, !DIExpression(), !4653)
    #dbg_value(ptr addrspace(271) %12, !4644, !DIExpression(), !4653)
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !4664
  %14 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %7, ptr noundef %13, i32 noundef 3) #15, !dbg !4667
    #dbg_value(i32 %14, !4645, !DIExpression(), !4653)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !4668
    #dbg_value(ptr addrspace(271) %15, !4644, !DIExpression(), !4653)
    #dbg_value(i32 3, !4646, !DIExpression(), !4653)
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !4664
  %17 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %7, ptr noundef %16, i32 noundef %14) #15, !dbg !4669
    #dbg_value(i32 %17, !4645, !DIExpression(), !4653)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 32, !dbg !4670
    #dbg_value(ptr addrspace(271) %18, !4644, !DIExpression(), !4653)
    #dbg_value(i32 2, !4646, !DIExpression(), !4653)
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !4664
  %20 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %7, ptr noundef %19, i32 noundef %17) #15, !dbg !4671
    #dbg_value(i32 %20, !4645, !DIExpression(), !4653)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 48, !dbg !4672
    #dbg_value(ptr addrspace(271) %21, !4644, !DIExpression(), !4653)
    #dbg_value(i32 1, !4646, !DIExpression(), !4653)
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !4664
  %23 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %7, ptr noundef %22, i32 noundef %20) #15, !dbg !4673
    #dbg_value(i32 %23, !4645, !DIExpression(), !4653)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 64, !dbg !4674
    #dbg_value(ptr addrspace(271) %24, !4644, !DIExpression(), !4653)
    #dbg_value(i32 0, !4646, !DIExpression(), !4653)
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !4664
  %26 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %7, ptr noundef %25, i32 noundef %23) #15, !dbg !4675
    #dbg_value(i32 %26, !4645, !DIExpression(), !4653)
    #dbg_value(ptr addrspace(271) %24, !4644, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !4653)
    #dbg_value(i32 -1, !4646, !DIExpression(), !4653)
  %27 = icmp eq i32 %26, 0, !dbg !4676
  br i1 %27, label %240, label %28, !dbg !4677

28:                                               ; preds = %6
  %29 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !4678
  call void @ClipPoly_ProjectCur(ptr addrspace(271) noundef %29, ptr noundef nonnull %9, ptr noundef nonnull %7, i32 noundef %26) #15, !dbg !4679
    #dbg_value(i32 2, !4646, !DIExpression(), !4653)
  %30 = icmp sgt i32 %26, 2, !dbg !4680
  br i1 %30, label %31, label %240, !dbg !4681

31:                                               ; preds = %28
  %32 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %33 = icmp eq i32 %3, 0
  %34 = getelementptr inbounds nuw i8, ptr %7, i64 32
  %35 = getelementptr inbounds nuw i8, ptr %7, i64 44
  %36 = icmp slt i32 %1, 0
  %37 = select i1 %36, i64 27, i64 91
  %38 = call i32 @llvm.smax.i32(i32 %1, i32 0)
  %39 = getelementptr inbounds nuw i8, ptr %7, i64 36
  %40 = getelementptr inbounds nuw i8, ptr %7, i64 40
  %41 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %42 = icmp sgt i32 %1, 1
  %43 = add nsw i32 %38, -2
  %44 = select i1 %42, i32 %43, i32 %38
  %45 = getelementptr inbounds nuw i8, ptr %9, i64 4
  %46 = getelementptr inbounds nuw i8, ptr %8, i64 4
  %47 = zext nneg i32 %26 to i64, !dbg !4682
  br label %48, !dbg !4681

48:                                               ; preds = %31, %237
  %49 = phi i64 [ 2, %31 ], [ %238, %237 ]
    #dbg_value(i64 %49, !4646, !DIExpression(), !4653)
  %50 = load i32, ptr %32, align 8, !dbg !4683
  %51 = ashr i32 %50, 8, !dbg !4684
    #dbg_value(i32 %51, !4647, !DIExpression(), !4685)
  %52 = sub nsw i32 4096, %51
  %53 = select i1 %33, i32 %51, i32 %52, !dbg !4686
    #dbg_value(i32 %53, !4647, !DIExpression(), !4685)
  %54 = icmp sgt i32 %50, 16777215, !dbg !4688
  br i1 %54, label %55, label %56, !dbg !4690

55:                                               ; preds = %48
  store i32 16777215, ptr %32, align 8, !dbg !4691, !DIAssignID !4693
    #dbg_assign(i32 16777215, !4642, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4693, ptr %32, !DIExpression(), !4653)
  br label %56, !dbg !4694

56:                                               ; preds = %55, %48
  %57 = add nsw i64 %49, -1, !dbg !4695
  %58 = getelementptr inbounds %struct.EftScreenPos, ptr %8, i64 %57, !dbg !4697
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 8, !dbg !4698
  %60 = load i32, ptr %59, align 8, !dbg !4698
  %61 = icmp sgt i32 %60, 16777215, !dbg !4699
  br i1 %61, label %62, label %63, !dbg !4700

62:                                               ; preds = %56
  store i32 16777215, ptr %59, align 8, !dbg !4701
  br label %63, !dbg !4703

63:                                               ; preds = %62, %56
  %64 = getelementptr inbounds nuw %struct.EftScreenPos, ptr %8, i64 %49, !dbg !4704
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 8, !dbg !4706
  %66 = load i32, ptr %65, align 8, !dbg !4706
  %67 = icmp sgt i32 %66, 16777215, !dbg !4707
  br i1 %67, label %68, label %69, !dbg !4708

68:                                               ; preds = %63
  store i32 16777215, ptr %65, align 8, !dbg !4709
  br label %69, !dbg !4711

69:                                               ; preds = %68, %63
  %70 = getelementptr inbounds %struct.EftSurfVtx, ptr %7, i64 %57, !dbg !4712
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 32, !dbg !4713
  %72 = getelementptr inbounds nuw %struct.EftSurfVtx, ptr %7, i64 %49, !dbg !4714
  %73 = getelementptr inbounds nuw i8, ptr %72, i64 32, !dbg !4715
  %74 = getelementptr inbounds %struct.Vec4, ptr %9, i64 %57, !dbg !4716
  %75 = getelementptr inbounds nuw %struct.Vec4, ptr %9, i64 %49, !dbg !4717
  %76 = sub nsw i32 %53, %5, !dbg !4718
    #dbg_value(ptr %8, !4719, !DIExpression(), !4746)
    #dbg_value(ptr %58, !4725, !DIExpression(), !4746)
    #dbg_value(ptr %64, !4726, !DIExpression(), !4746)
    #dbg_value(ptr %34, !4727, !DIExpression(), !4746)
    #dbg_value(ptr %71, !4728, !DIExpression(), !4746)
    #dbg_value(ptr %73, !4729, !DIExpression(), !4746)
    #dbg_value(ptr %9, !4730, !DIExpression(), !4746)
    #dbg_value(ptr %74, !4731, !DIExpression(), !4746)
    #dbg_value(ptr %75, !4732, !DIExpression(), !4746)
    #dbg_value(i32 %1, !4733, !DIExpression(), !4746)
    #dbg_value(i32 %76, !4734, !DIExpression(), !4746)
    #dbg_value(i64 %4, !4735, !DIExpression(), !4746)
    #dbg_value(i32 1, !4736, !DIExpression(), !4746)
  %77 = load float, ptr %35, align 4, !dbg !4748
  %78 = fcmp olt float %77, 0x3FB9999980000000, !dbg !4750
  br i1 %78, label %79, label %87, !dbg !4751

79:                                               ; preds = %69
  %80 = getelementptr inbounds nuw i8, ptr %70, i64 44, !dbg !4752
  %81 = load float, ptr %80, align 4, !dbg !4752
  %82 = fcmp olt float %81, 0x3FB9999980000000, !dbg !4753
  br i1 %82, label %83, label %87, !dbg !4754

83:                                               ; preds = %79
  %84 = getelementptr inbounds nuw i8, ptr %72, i64 44, !dbg !4755
  %85 = load float, ptr %84, align 4, !dbg !4755
  %86 = fcmp olt float %85, 0x3FB9999980000000, !dbg !4756
  br i1 %86, label %237, label %87, !dbg !4757

87:                                               ; preds = %83, %79, %69
    #dbg_value(i32 %38, !4733, !DIExpression(), !4746)
    #dbg_value(i64 %37, !4736, !DIExpression(), !4746)
  %88 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !4758
    #dbg_value(ptr addrspace(271) %88, !4738, !DIExpression(), !4746)
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 128, !dbg !4759
  store ptr addrspace(271) %89, ptr @gOtCur, align 4, !dbg !4760
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 32, !dbg !4761
  store i64 %37, ptr addrspace(271) %90, align 8, !dbg !4762
  store i32 536870919, ptr addrspace(271) %88, align 8, !dbg !4763
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 8, !dbg !4764
  store i32 268435456, ptr addrspace(271) %91, align 8, !dbg !4765
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 12, !dbg !4766
  store i32 1342177287, ptr addrspace(271) %92, align 4, !dbg !4767
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 16, !dbg !4768
  store i64 -4323455642275643391, ptr addrspace(271) %93, align 8, !dbg !4769
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 24, !dbg !4770
  store i64 268423679713632, ptr addrspace(271) %94, align 8, !dbg !4771
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 4, !dbg !4772
  store ptr addrspace(271) null, ptr addrspace(271) %95, align 4, !dbg !4773
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 120, !dbg !4774
  store i64 0, ptr addrspace(271) %96, align 8, !dbg !4775
  %97 = load float, ptr %34, align 16, !dbg !4776
  %98 = fptoui float %97 to i8, !dbg !4777
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 48, !dbg !4778
  store i8 %98, ptr addrspace(271) %99, align 8, !dbg !4779
  %100 = load float, ptr %39, align 4, !dbg !4780
  %101 = fptoui float %100 to i8, !dbg !4781
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 49, !dbg !4782
  store i8 %101, ptr addrspace(271) %102, align 1, !dbg !4783
  %103 = load float, ptr %40, align 8, !dbg !4784
  %104 = fptoui float %103 to i8, !dbg !4785
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 50, !dbg !4786
  store i8 %104, ptr addrspace(271) %105, align 2, !dbg !4787
  %106 = load float, ptr %35, align 4, !dbg !4788
  %107 = fptoui float %106 to i8, !dbg !4789
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 51, !dbg !4790
  store i8 %107, ptr addrspace(271) %108, align 1, !dbg !4791
  %109 = load float, ptr %41, align 8, !dbg !4792
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 52, !dbg !4793
  store float %109, ptr addrspace(271) %110, align 4, !dbg !4794
  %111 = load float, ptr %71, align 16, !dbg !4795
  %112 = fptoui float %111 to i8, !dbg !4796
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 72, !dbg !4797
  store i8 %112, ptr addrspace(271) %113, align 8, !dbg !4798
  %114 = getelementptr inbounds nuw i8, ptr %70, i64 36, !dbg !4799
  %115 = load float, ptr %114, align 4, !dbg !4800
  %116 = fptoui float %115 to i8, !dbg !4801
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 73, !dbg !4802
  store i8 %116, ptr addrspace(271) %117, align 1, !dbg !4803
  %118 = getelementptr inbounds nuw i8, ptr %70, i64 40, !dbg !4804
  %119 = load float, ptr %118, align 8, !dbg !4805
  %120 = fptoui float %119 to i8, !dbg !4806
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 74, !dbg !4807
  store i8 %120, ptr addrspace(271) %121, align 2, !dbg !4808
  %122 = getelementptr inbounds nuw i8, ptr %70, i64 44, !dbg !4809
  %123 = load float, ptr %122, align 4, !dbg !4810
  %124 = fptoui float %123 to i8, !dbg !4811
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 75, !dbg !4812
  store i8 %124, ptr addrspace(271) %125, align 1, !dbg !4813
  %126 = getelementptr inbounds nuw i8, ptr %74, i64 8, !dbg !4814
  %127 = load float, ptr %126, align 8, !dbg !4815
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 76, !dbg !4816
  store float %127, ptr addrspace(271) %128, align 4, !dbg !4817
  %129 = load float, ptr %73, align 16, !dbg !4818
  %130 = fptoui float %129 to i8, !dbg !4819
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 96, !dbg !4820
  store i8 %130, ptr addrspace(271) %131, align 8, !dbg !4821
  %132 = getelementptr inbounds nuw i8, ptr %72, i64 36, !dbg !4822
  %133 = load float, ptr %132, align 4, !dbg !4823
  %134 = fptoui float %133 to i8, !dbg !4824
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 97, !dbg !4825
  store i8 %134, ptr addrspace(271) %135, align 1, !dbg !4826
  %136 = getelementptr inbounds nuw i8, ptr %72, i64 40, !dbg !4827
  %137 = load float, ptr %136, align 8, !dbg !4828
  %138 = fptoui float %137 to i8, !dbg !4829
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 98, !dbg !4830
  store i8 %138, ptr addrspace(271) %139, align 2, !dbg !4831
  %140 = getelementptr inbounds nuw i8, ptr %72, i64 44, !dbg !4832
  %141 = load float, ptr %140, align 4, !dbg !4833
  %142 = fptoui float %141 to i8, !dbg !4834
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 99, !dbg !4835
  store i8 %142, ptr addrspace(271) %143, align 1, !dbg !4836
    #dbg_value(i32 %44, !4737, !DIExpression(), !4746)
  %144 = getelementptr inbounds nuw i8, ptr %75, i64 8, !dbg !4837
  %145 = load float, ptr %144, align 8, !dbg !4838
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 100, !dbg !4839
  store float %145, ptr addrspace(271) %146, align 4, !dbg !4840
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 40, !dbg !4841
  store i64 %4, ptr addrspace(271) %147, align 8, !dbg !4842
  %148 = load float, ptr %9, align 16, !dbg !4843
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 56, !dbg !4844
  store float %148, ptr addrspace(271) %149, align 8, !dbg !4845
  %150 = load float, ptr %45, align 4, !dbg !4846
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 60, !dbg !4847
  store float %150, ptr addrspace(271) %151, align 4, !dbg !4848
  %152 = load float, ptr %74, align 16, !dbg !4849
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 80, !dbg !4850
  store float %152, ptr addrspace(271) %153, align 8, !dbg !4851
  %154 = getelementptr inbounds nuw i8, ptr %74, i64 4, !dbg !4852
  %155 = load float, ptr %154, align 4, !dbg !4853
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 84, !dbg !4854
  store float %155, ptr addrspace(271) %156, align 4, !dbg !4855
  %157 = load float, ptr %75, align 16, !dbg !4856
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 104, !dbg !4857
  store float %157, ptr addrspace(271) %158, align 8, !dbg !4858
  %159 = getelementptr inbounds nuw i8, ptr %75, i64 4, !dbg !4859
  %160 = load float, ptr %159, align 4, !dbg !4860
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 108, !dbg !4861
  store float %160, ptr addrspace(271) %161, align 4, !dbg !4862
  %162 = load i32, ptr %8, align 16, !dbg !4863
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 64, !dbg !4864
  %164 = load i64, ptr addrspace(271) %163, align 8, !dbg !4865
  %165 = and i32 %162, 65535, !dbg !4865
  %166 = zext nneg i32 %165 to i64, !dbg !4865
  %167 = and i64 %164, -65536, !dbg !4865
  %168 = or disjoint i64 %167, %166, !dbg !4866
  store i64 %168, ptr addrspace(271) %163, align 8, !dbg !4867
  %169 = load i32, ptr %46, align 4, !dbg !4868
  %170 = shl i32 %169, 16, !dbg !4869
  %171 = zext i32 %170 to i64, !dbg !4869
  %172 = and i64 %168, -4294901761, !dbg !4869
  %173 = or disjoint i64 %172, %171, !dbg !4870
  store i64 %173, ptr addrspace(271) %163, align 8, !dbg !4871
  %174 = load i32, ptr %32, align 8, !dbg !4872
  %175 = and i32 %174, 16777215, !dbg !4873
  %176 = zext nneg i32 %175 to i64, !dbg !4873
  %177 = shl nuw nsw i64 %176, 32, !dbg !4873
  %178 = and i64 %173, 4294967295, !dbg !4873
  %179 = or disjoint i64 %177, %178, !dbg !4874
  %180 = or disjoint i64 %179, -72057594037927936, !dbg !4875
  store i64 %180, ptr addrspace(271) %163, align 8, !dbg !4876
  %181 = load i32, ptr %58, align 16, !dbg !4877
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 88, !dbg !4878
  %183 = load i64, ptr addrspace(271) %182, align 8, !dbg !4879
  %184 = and i32 %181, 65535, !dbg !4879
  %185 = zext nneg i32 %184 to i64, !dbg !4879
  %186 = and i64 %183, -65536, !dbg !4879
  %187 = or disjoint i64 %186, %185, !dbg !4880
  store i64 %187, ptr addrspace(271) %182, align 8, !dbg !4881
  %188 = getelementptr inbounds nuw i8, ptr %58, i64 4, !dbg !4882
  %189 = load i32, ptr %188, align 4, !dbg !4882
  %190 = shl i32 %189, 16, !dbg !4883
  %191 = zext i32 %190 to i64, !dbg !4883
  %192 = and i64 %187, -4294901761, !dbg !4883
  %193 = or disjoint i64 %192, %191, !dbg !4884
  store i64 %193, ptr addrspace(271) %182, align 8, !dbg !4885
  %194 = load i32, ptr %59, align 8, !dbg !4886
  %195 = and i32 %194, 16777215, !dbg !4887
  %196 = zext nneg i32 %195 to i64, !dbg !4887
  %197 = shl nuw nsw i64 %196, 32, !dbg !4887
  %198 = and i64 %193, 4294967295, !dbg !4887
  %199 = or disjoint i64 %197, %198, !dbg !4888
  %200 = or disjoint i64 %199, -72057594037927936, !dbg !4889
  store i64 %200, ptr addrspace(271) %182, align 8, !dbg !4890
  %201 = load i32, ptr %64, align 16, !dbg !4891
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 112, !dbg !4892
  %203 = load i64, ptr addrspace(271) %202, align 8, !dbg !4893
  %204 = and i32 %201, 65535, !dbg !4893
  %205 = zext nneg i32 %204 to i64, !dbg !4893
  %206 = and i64 %203, -65536, !dbg !4893
  %207 = or disjoint i64 %206, %205, !dbg !4894
  store i64 %207, ptr addrspace(271) %202, align 8, !dbg !4895
  %208 = getelementptr inbounds nuw i8, ptr %64, i64 4, !dbg !4896
  %209 = load i32, ptr %208, align 4, !dbg !4896
  %210 = shl i32 %209, 16, !dbg !4897
  %211 = zext i32 %210 to i64, !dbg !4897
  %212 = and i64 %207, -4294901761, !dbg !4897
  %213 = or disjoint i64 %212, %211, !dbg !4898
  store i64 %213, ptr addrspace(271) %202, align 8, !dbg !4899
  %214 = load i32, ptr %65, align 8, !dbg !4900
  %215 = and i32 %214, 16777215, !dbg !4901
  %216 = zext nneg i32 %215 to i64, !dbg !4901
  %217 = shl nuw nsw i64 %216, 32, !dbg !4901
  %218 = and i64 %213, 4294967295, !dbg !4901
  %219 = or disjoint i64 %217, %218, !dbg !4902
  %220 = or disjoint i64 %219, -72057594037927936, !dbg !4903
  store i64 %220, ptr addrspace(271) %202, align 8, !dbg !4904
  %221 = icmp slt i32 %76, 0, !dbg !4905
  br i1 %221, label %222, label %224, !dbg !4907

222:                                              ; preds = %87
  %223 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !4908
    #dbg_value(ptr addrspace(271) %233, !4739, !DIExpression(), !4746)
  br label %231, !dbg !4910

224:                                              ; preds = %87
  %225 = icmp samesign ugt i32 %76, 4095, !dbg !4911
  %226 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !4913
    #dbg_value(ptr addrspace(271) %233, !4739, !DIExpression(), !4746)
  br i1 %225, label %227, label %229, !dbg !4914

227:                                              ; preds = %224
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %226, i32 65520, !dbg !4915
  br label %231, !dbg !4917

229:                                              ; preds = %224
  %230 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %226, i32 %76, !dbg !4918
  br label %231

231:                                              ; preds = %229, %227, %222
  %232 = phi ptr addrspace(271) [ %228, %227 ], [ %230, %229 ], [ %223, %222 ]
  %233 = getelementptr inbounds %struct.OtEntry, ptr addrspace(271) %232, i32 %44, !dbg !4920
    #dbg_value(ptr addrspace(271) %233, !4739, !DIExpression(), !4746)
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %233, i32 4, !dbg !4921
  %235 = load ptr addrspace(271), ptr addrspace(271) %234, align 4, !dbg !4921
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %235, i32 4, !dbg !4922
  store ptr addrspace(271) %88, ptr addrspace(271) %236, align 4, !dbg !4923
  store ptr addrspace(271) %88, ptr addrspace(271) %234, align 4, !dbg !4924
  br label %237, !dbg !4925

237:                                              ; preds = %83, %231
  %238 = add nuw nsw i64 %49, 1, !dbg !4926
    #dbg_value(i64 %238, !4646, !DIExpression(), !4653)
  %239 = icmp eq i64 %238, %47, !dbg !4682
  br i1 %239, label %240, label %48, !dbg !4927, !llvm.loop !4928

240:                                              ; preds = %237, %28, %6
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #16, !dbg !4931
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #16, !dbg !4931
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #16, !dbg !4931
  ret void, !dbg !4932
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSurf_EndDraw(i32 noundef %0) local_unnamed_addr #0 !dbg !3277 {
    #dbg_value(i32 %0, !3276, !DIExpression(), !4933)
  %2 = icmp eq i32 %0, 0, !dbg !4934
    #dbg_value(i1 %2, !3280, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !4933)
  %3 = tail call ptr @Dma_BeginDirect() #15, !dbg !4935
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !4936
    #dbg_value(ptr addrspace(271) %4, !3279, !DIExpression(), !4933)
  store i64 1152921504606879755, ptr addrspace(271) %4, align 8, !dbg !4937
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !4938
  store i64 14, ptr addrspace(271) %5, align 8, !dbg !4939
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !4940
    #dbg_value(ptr addrspace(271) %6, !3279, !DIExpression(), !4933)
  store i64 68, ptr addrspace(271) %6, align 8, !dbg !4941
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 24, !dbg !4942
  store i64 66, ptr addrspace(271) %7, align 8, !dbg !4943
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !4944
    #dbg_value(ptr addrspace(271) %8, !3279, !DIExpression(), !4933)
  store i64 96, ptr addrspace(271) %8, align 8, !dbg !4945
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 40, !dbg !4946
  store i64 20, ptr addrspace(271) %9, align 8, !dbg !4947
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !4948
    #dbg_value(ptr addrspace(271) %10, !3279, !DIExpression(), !4933)
  store i64 327680, ptr addrspace(271) %10, align 8, !dbg !4949
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !4950
  store i64 71, ptr addrspace(271) %11, align 8, !dbg !4951
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !4952
    #dbg_value(ptr addrspace(271) %12, !3279, !DIExpression(), !4933)
  %13 = select i1 %2, i64 5, i64 0, !dbg !4953
  store i64 %13, ptr addrspace(271) %12, align 8, !dbg !4954
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 72, !dbg !4955
  store i64 8, ptr addrspace(271) %14, align 8, !dbg !4956
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !4957
    #dbg_value(ptr addrspace(271) %15, !3279, !DIExpression(), !4933)
  store i64 822083808, ptr addrspace(271) %15, align 8, !dbg !4958
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 88, !dbg !4959
  store i64 78, ptr addrspace(271) %16, align 8, !dbg !4960
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !4961
    #dbg_value(ptr addrspace(271) %17, !3279, !DIExpression(), !4933)
  store i64 1, ptr addrspace(271) %17, align 8, !dbg !4962
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 104, !dbg !4963
  store i64 70, ptr addrspace(271) %18, align 8, !dbg !4964
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !4965
    #dbg_value(ptr addrspace(271) %19, !3279, !DIExpression(), !4933)
  store i64 68, ptr addrspace(271) %19, align 8, !dbg !4966
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 120, !dbg !4967
  store i64 67, ptr addrspace(271) %20, align 8, !dbg !4968
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !4969
    #dbg_value(ptr addrspace(271) %21, !3279, !DIExpression(), !4933)
  store i64 96, ptr addrspace(271) %21, align 8, !dbg !4970
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 136, !dbg !4971
  store i64 21, ptr addrspace(271) %22, align 8, !dbg !4972
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 144, !dbg !4973
    #dbg_value(ptr addrspace(271) %23, !3279, !DIExpression(), !4933)
  store i64 327680, ptr addrspace(271) %23, align 8, !dbg !4974
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 152, !dbg !4975
  store i64 72, ptr addrspace(271) %24, align 8, !dbg !4976
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 160, !dbg !4977
    #dbg_value(ptr addrspace(271) %25, !3279, !DIExpression(), !4933)
  store i64 %13, ptr addrspace(271) %25, align 8, !dbg !4978
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 168, !dbg !4979
  store i64 9, ptr addrspace(271) %26, align 8, !dbg !4980
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 176, !dbg !4981
    #dbg_value(ptr addrspace(271) %27, !3279, !DIExpression(), !4933)
  store i64 822083808, ptr addrspace(271) %27, align 8, !dbg !4982
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 184, !dbg !4983
  store i64 79, ptr addrspace(271) %28, align 8, !dbg !4984
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 192, !dbg !4985
    #dbg_value(ptr addrspace(271) %29, !3279, !DIExpression(), !4933)
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !4986
  tail call void @Dma_EndDirect(ptr noundef %30) #15, !dbg !4987
  ret void, !dbg !4988
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSurf_PutTri(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4, ptr noundef readonly captures(none) %5, ptr noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, ptr noundef readonly captures(none) %8, i64 noundef %9) local_unnamed_addr #0 !dbg !4989 {
    #dbg_value(ptr %0, !4993, !DIExpression(), !5004)
    #dbg_value(ptr %1, !4994, !DIExpression(), !5004)
    #dbg_value(ptr %2, !4995, !DIExpression(), !5004)
    #dbg_value(ptr %3, !4996, !DIExpression(), !5004)
    #dbg_value(ptr %4, !4997, !DIExpression(), !5004)
    #dbg_value(ptr %5, !4998, !DIExpression(), !5004)
    #dbg_value(ptr %6, !4999, !DIExpression(), !5004)
    #dbg_value(ptr %7, !5000, !DIExpression(), !5004)
    #dbg_value(ptr %8, !5001, !DIExpression(), !5004)
    #dbg_value(i64 %9, !5002, !DIExpression(), !5004)
  %11 = tail call ptr @Dma_BeginDirect() #15, !dbg !5005
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !5006
    #dbg_value(ptr addrspace(271) %12, !5003, !DIExpression(), !5004)
  store i64 -4323455642275643391, ptr addrspace(271) %12, align 8, !dbg !5007
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 8, !dbg !5008
  store i64 269523459842400, ptr addrspace(271) %13, align 8, !dbg !5009
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !5010
    #dbg_value(ptr addrspace(271) %14, !5003, !DIExpression(), !5004)
  store i64 91, ptr addrspace(271) %14, align 8, !dbg !5011
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 24, !dbg !5012
  store i64 %9, ptr addrspace(271) %15, align 8, !dbg !5013
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 32, !dbg !5014
    #dbg_value(ptr addrspace(271) %16, !5003, !DIExpression(), !5004)
  %17 = load float, ptr %6, align 4, !dbg !5015
  %18 = fptosi float %17 to i32, !dbg !5016
  %19 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !5017
  %20 = load float, ptr %19, align 4, !dbg !5017
  %21 = fptosi float %20 to i32, !dbg !5018
  %22 = shl i32 %21, 8, !dbg !5019
  %23 = or i32 %22, %18, !dbg !5020
  %24 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !5021
  %25 = load float, ptr %24, align 4, !dbg !5021
  %26 = fptosi float %25 to i32, !dbg !5022
  %27 = shl i32 %26, 16, !dbg !5023
  %28 = or i32 %23, %27, !dbg !5024
  %29 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !5025
  %30 = load float, ptr %29, align 4, !dbg !5025
  %31 = fptosi float %30 to i32, !dbg !5026
  %32 = shl i32 %31, 24, !dbg !5027
  %33 = or i32 %28, %32, !dbg !5028
  store i32 %33, ptr addrspace(271) %16, align 8, !dbg !5029
  %34 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !5030
  %35 = addrspacecast ptr %34 to ptr addrspace(271), !dbg !5031
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !5032
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 36, !dbg !5033
  store i32 %36, ptr addrspace(271) %37, align 4, !dbg !5034
  %38 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !5035
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !5036
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 40, !dbg !5037
  store i32 %39, ptr addrspace(271) %40, align 8, !dbg !5038
  %41 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !5039
  %42 = addrspacecast ptr %41 to ptr addrspace(271), !dbg !5040
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !5041
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 44, !dbg !5042
  store i32 %43, ptr addrspace(271) %44, align 4, !dbg !5043
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 48, !dbg !5044
    #dbg_value(ptr addrspace(271) %45, !5003, !DIExpression(), !5004)
  %46 = load i32, ptr %0, align 4, !dbg !5045
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !5046
  %48 = load i32, ptr %47, align 4, !dbg !5046
  %49 = shl i32 %48, 16, !dbg !5047
  %50 = or i32 %49, %46, !dbg !5048
  store i32 %50, ptr addrspace(271) %45, align 8, !dbg !5049
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !5050
  %52 = load i32, ptr %51, align 4, !dbg !5051
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 52, !dbg !5052
  store i32 %52, ptr addrspace(271) %53, align 4, !dbg !5053
  %54 = load float, ptr %7, align 4, !dbg !5054
  %55 = fptosi float %54 to i32, !dbg !5055
  %56 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !5056
  %57 = load float, ptr %56, align 4, !dbg !5056
  %58 = fptosi float %57 to i32, !dbg !5057
  %59 = shl i32 %58, 8, !dbg !5058
  %60 = or i32 %59, %55, !dbg !5059
  %61 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !5060
  %62 = load float, ptr %61, align 4, !dbg !5060
  %63 = fptosi float %62 to i32, !dbg !5061
  %64 = shl i32 %63, 16, !dbg !5062
  %65 = or i32 %60, %64, !dbg !5063
  %66 = getelementptr inbounds nuw i8, ptr %7, i64 12, !dbg !5064
  %67 = load float, ptr %66, align 4, !dbg !5064
  %68 = fptosi float %67 to i32, !dbg !5065
  %69 = shl i32 %68, 24, !dbg !5066
  %70 = or i32 %65, %69, !dbg !5067
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 56, !dbg !5068
  store i32 %70, ptr addrspace(271) %71, align 8, !dbg !5069
  %72 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !5070
  %73 = addrspacecast ptr %72 to ptr addrspace(271), !dbg !5071
  %74 = load i32, ptr addrspace(271) %73, align 4, !dbg !5072
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 60, !dbg !5073
  store i32 %74, ptr addrspace(271) %75, align 4, !dbg !5074
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 64, !dbg !5075
    #dbg_value(ptr addrspace(271) %76, !5003, !DIExpression(), !5004)
  %77 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !5076
  %78 = load i32, ptr addrspace(271) %77, align 4, !dbg !5077
  store i32 %78, ptr addrspace(271) %76, align 8, !dbg !5078
  %79 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !5079
  %80 = addrspacecast ptr %79 to ptr addrspace(271), !dbg !5080
  %81 = load i32, ptr addrspace(271) %80, align 4, !dbg !5081
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 68, !dbg !5082
  store i32 %81, ptr addrspace(271) %82, align 4, !dbg !5083
  %83 = load i32, ptr %1, align 4, !dbg !5084
  %84 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !5085
  %85 = load i32, ptr %84, align 4, !dbg !5085
  %86 = shl i32 %85, 16, !dbg !5086
  %87 = or i32 %86, %83, !dbg !5087
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 72, !dbg !5088
  store i32 %87, ptr addrspace(271) %88, align 8, !dbg !5089
  %89 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !5090
  %90 = load i32, ptr %89, align 4, !dbg !5091
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 76, !dbg !5092
  store i32 %90, ptr addrspace(271) %91, align 4, !dbg !5093
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 80, !dbg !5094
    #dbg_value(ptr addrspace(271) %92, !5003, !DIExpression(), !5004)
  %93 = load float, ptr %8, align 4, !dbg !5095
  %94 = fptosi float %93 to i32, !dbg !5096
  %95 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !5097
  %96 = load float, ptr %95, align 4, !dbg !5097
  %97 = fptosi float %96 to i32, !dbg !5098
  %98 = shl i32 %97, 8, !dbg !5099
  %99 = or i32 %98, %94, !dbg !5100
  %100 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !5101
  %101 = load float, ptr %100, align 4, !dbg !5101
  %102 = fptosi float %101 to i32, !dbg !5102
  %103 = shl i32 %102, 16, !dbg !5103
  %104 = or i32 %99, %103, !dbg !5104
  %105 = getelementptr inbounds nuw i8, ptr %8, i64 12, !dbg !5105
  %106 = load float, ptr %105, align 4, !dbg !5105
  %107 = fptosi float %106 to i32, !dbg !5106
  %108 = shl i32 %107, 24, !dbg !5107
  %109 = or i32 %104, %108, !dbg !5108
  store i32 %109, ptr addrspace(271) %92, align 8, !dbg !5109
  %110 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !5110
  %111 = addrspacecast ptr %110 to ptr addrspace(271), !dbg !5111
  %112 = load i32, ptr addrspace(271) %111, align 4, !dbg !5112
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 84, !dbg !5113
  store i32 %112, ptr addrspace(271) %113, align 4, !dbg !5114
  %114 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !5115
  %115 = load i32, ptr addrspace(271) %114, align 4, !dbg !5116
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 88, !dbg !5117
  store i32 %115, ptr addrspace(271) %116, align 8, !dbg !5118
  %117 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !5119
  %118 = addrspacecast ptr %117 to ptr addrspace(271), !dbg !5120
  %119 = load i32, ptr addrspace(271) %118, align 4, !dbg !5121
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 92, !dbg !5122
  store i32 %119, ptr addrspace(271) %120, align 4, !dbg !5123
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 96, !dbg !5124
    #dbg_value(ptr addrspace(271) %121, !5003, !DIExpression(), !5004)
  %122 = load i32, ptr %2, align 4, !dbg !5125
  %123 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !5126
  %124 = load i32, ptr %123, align 4, !dbg !5126
  %125 = shl i32 %124, 16, !dbg !5127
  %126 = or i32 %125, %122, !dbg !5128
  store i32 %126, ptr addrspace(271) %121, align 8, !dbg !5129
  %127 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !5130
  %128 = load i32, ptr %127, align 4, !dbg !5131
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 100, !dbg !5132
  store i32 %128, ptr addrspace(271) %129, align 4, !dbg !5133
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 104, !dbg !5134
  store i64 0, ptr addrspace(271) %130, align 8, !dbg !5135
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 112, !dbg !5136
    #dbg_value(ptr addrspace(271) %131, !5003, !DIExpression(), !5004)
  %132 = addrspacecast ptr addrspace(271) %131 to ptr, !dbg !5137
  tail call void @Dma_EndDirect(ptr noundef %132) #15, !dbg !5138
  ret void, !dbg !5139
}

; Function Attrs: noimplicitfloat
declare !dbg !5140 dso_local ptr @Dma_BeginDirect() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5144 dso_local void @Dma_EndDirect(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5147 dso_local void @ClipPoly_ProjectCur(ptr addrspace(271) noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5150 dso_local i32 @ClipPoly_ClipPlane(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5153 dso_local void @EftSurf_DrawTriDirect(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSurf_RenderPalettes() local_unnamed_addr #0 !dbg !5156 {
  %1 = alloca %struct.Mtx44, align 4, !DIAssignID !5163
    #dbg_assign(i1 poison, !5158, !DIExpression(), !5163, ptr %1, !DIExpression(), !5164)
  %2 = alloca %struct.Vec4, align 4
  %3 = alloca %struct.Mtx44, align 4
  %4 = alloca %struct.Mtx44, align 4
  %5 = alloca %struct.Vec4, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #16, !dbg !5165
  %6 = load ptr addrspace(271), ptr @gEftSurf, align 4, !dbg !5166
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !5168
  br i1 %7, label %125, label %8, !dbg !5169

8:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) %6, !5159, !DIExpression(DW_OP_plus_uconst, 576, DW_OP_stack_value), !5164)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4948, !dbg !5170
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !5170
  %11 = and i32 %10, 8, !dbg !5172
  %12 = icmp eq i32 %11, 0, !dbg !5173
  br i1 %12, label %125, label %13, !dbg !5174

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 576, !dbg !5175
    #dbg_value(ptr addrspace(271) %14, !5159, !DIExpression(), !5164)
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !5176
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4928, !dbg !5177
  %17 = load i32, ptr addrspace(271) %16, align 8, !dbg !5177
    #dbg_value(ptr %15, !3034, !DIExpression(), !5178)
    #dbg_value(i32 %17, !3040, !DIExpression(), !5178)
  %18 = getelementptr inbounds nuw i8, ptr %15, i64 4216, !dbg !5180
  %19 = load ptr addrspace(271), ptr %18, align 8, !dbg !5180
  %20 = getelementptr inbounds %struct.EftTexEntry, ptr addrspace(271) %19, i32 %17, !dbg !5181
    #dbg_value(ptr addrspace(271) %20, !5160, !DIExpression(), !5164)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1744, !dbg !5182
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 8, !dbg !5182
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 8, !dbg !5183
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 8, !dbg !5183
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 60, !dbg !5184
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !5184
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 96, !dbg !5185
  %p32fix.3 = addrspacecast ptr addrspace(271) %22 to ptr
  %p32fix.4 = addrspacecast ptr addrspace(271) %27 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 4 dereferenceable(1024) %p32fix.3, ptr noundef nonnull align 4 dereferenceable(1024) %p32fix.4, i64 1024, i1 false), !dbg !5186
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 2960, !dbg !5187
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 8, !dbg !5187
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !5188
  %31 = tail call ptr @memset(ptr noundef %30, i32 noundef 0, i32 noundef 1024) #15, !dbg !5189
  %32 = load ptr addrspace(271), ptr addrspace(271) %28, align 8, !dbg !5190
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !5191
  %34 = load ptr addrspace(271), ptr addrspace(271) %21, align 8, !dbg !5192
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !5193
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4224, !dbg !5194
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4816, !dbg !5195
  %38 = load float, ptr addrspace(271) %37, align 8, !dbg !5196
  %39 = fptoui float %38 to i32, !dbg !5197
  %40 = trunc i32 %39 to i8, !dbg !5197
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4820, !dbg !5198
  %42 = load float, ptr addrspace(271) %41, align 4, !dbg !5198
  %43 = fptoui float %42 to i32, !dbg !5199
  %44 = trunc i32 %43 to i8, !dbg !5199
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4824, !dbg !5200
  %46 = load float, ptr addrspace(271) %45, align 8, !dbg !5200
  %47 = fptoui float %46 to i32, !dbg !5201
  %48 = trunc i32 %47 to i8, !dbg !5201
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #16, !dbg !5202
  %p32fix.5 = addrspacecast ptr addrspace(271) %36 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %2, ptr noundef nonnull align 8 dereferenceable(16) %p32fix.5, i64 16, i1 false), !dbg !5202
  call void @EftGfx_LightClutDiffuse(ptr noundef %33, ptr noundef %35, ptr dead_on_return noundef nonnull %2, i8 noundef %40, i8 noundef %44, i8 noundef %48) #15, !dbg !5202
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #16, !dbg !5202
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4176, !dbg !5203
  %50 = load ptr addrspace(271), ptr addrspace(271) %49, align 8, !dbg !5203
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !5204
  %52 = call ptr @memset(ptr noundef %51, i32 noundef 0, i32 noundef 1024) #15, !dbg !5205
  call void @Mtx_StoreIdentity(ptr noundef nonnull %1) #15, !dbg !5206
  %53 = call i32 @Battle_IsSplitScreen() #15, !dbg !5207
  %54 = icmp eq i32 %53, 0, !dbg !5209
  br i1 %54, label %55, label %59, !dbg !5210

55:                                               ; preds = %13
  %56 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !5211
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 64, !dbg !5213
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !5214
  call void @Mtx_Copy(ptr noundef nonnull %1, ptr noundef %58) #15, !dbg !5215
  br label %61, !dbg !5216

59:                                               ; preds = %13
  %60 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !5217
  store float 5.000000e-01, ptr %60, align 4, !dbg !5219, !DIAssignID !5220
    #dbg_assign(float 5.000000e-01, !5158, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !5220, ptr %60, !DIExpression(), !5164)
  br label %61

61:                                               ; preds = %59, %55
  %62 = load ptr addrspace(271), ptr addrspace(271) %49, align 8, !dbg !5221
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !5222
  %64 = load ptr addrspace(271), ptr addrspace(271) %21, align 8, !dbg !5223
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !5224
  %66 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !5225
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4864, !dbg !5226
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4848, !dbg !5227
  %69 = load float, ptr addrspace(271) %68, align 8, !dbg !5227
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #16, !dbg !5228
  %p32fix.6 = addrspacecast ptr addrspace(271) %66 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(64) %3, ptr noundef align 4 dereferenceable(64) %p32fix.6, i64 64, i1 false), !dbg !5228
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #16, !dbg !5228
  %p32fix.7 = addrspacecast ptr addrspace(271) %67 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(64) %4, ptr noundef nonnull align 8 dereferenceable(64) %p32fix.7, i64 64, i1 false), !dbg !5228
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #16, !dbg !5228
  %p32fix.8 = addrspacecast ptr addrspace(271) %36 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %5, ptr noundef nonnull align 8 dereferenceable(16) %p32fix.8, i64 16, i1 false), !dbg !5228
  call void @EftGfx_LightClutSpecular(ptr noundef %63, ptr noundef %65, ptr dead_on_return noundef nonnull %3, ptr dead_on_return noundef nonnull %4, ptr dead_on_return noundef nonnull %5, float noundef %69) #15, !dbg !5228
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #16, !dbg !5228
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #16, !dbg !5228
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #16, !dbg !5228
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4936, !dbg !5229
  %71 = load i32, ptr addrspace(271) %70, align 8, !dbg !5229
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4944, !dbg !5230
  %73 = load i32, ptr addrspace(271) %72, align 8, !dbg !5230
    #dbg_value(ptr %15, !3034, !DIExpression(), !5231)
    #dbg_value(!DIArgList(i32 %71, i32 %73), !3040, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !5231)
  %74 = load ptr addrspace(271), ptr %18, align 8, !dbg !5233
  %75 = getelementptr %struct.EftTexEntry, ptr addrspace(271) %74, i32 %71, !dbg !5234
  %76 = getelementptr %struct.EftTexEntry, ptr addrspace(271) %75, i32 %73, !dbg !5234
    #dbg_value(ptr addrspace(271) %76, !5161, !DIExpression(), !5164)
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4940, !dbg !5235
  %78 = load i32, ptr addrspace(271) %77, align 4, !dbg !5235
    #dbg_value(ptr %15, !3034, !DIExpression(), !5236)
    #dbg_value(!DIArgList(i32 %78, i32 %73), !3040, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !5236)
  %79 = getelementptr %struct.EftTexEntry, ptr addrspace(271) %74, i32 %78, !dbg !5238
  %80 = getelementptr %struct.EftTexEntry, ptr addrspace(271) %79, i32 %73, !dbg !5238
    #dbg_value(ptr addrspace(271) %80, !5162, !DIExpression(), !5164)
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 8, !dbg !5239
  %82 = load ptr addrspace(271), ptr addrspace(271) %81, align 8, !dbg !5239
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 60, !dbg !5240
  %84 = load ptr addrspace(271), ptr addrspace(271) %83, align 4, !dbg !5240
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 96, !dbg !5241
  %86 = load ptr addrspace(271), ptr addrspace(271) %28, align 8, !dbg !5242
  %p32fix.9 = addrspacecast ptr addrspace(271) %85 to ptr
  %p32fix.10 = addrspacecast ptr addrspace(271) %86 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(1024) %p32fix.9, ptr noundef align 4 dereferenceable(1024) %p32fix.10, i64 1024, i1 false), !dbg !5243
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 8, !dbg !5244
  %88 = load ptr addrspace(271), ptr addrspace(271) %87, align 8, !dbg !5244
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 60, !dbg !5245
  %90 = load ptr addrspace(271), ptr addrspace(271) %89, align 4, !dbg !5245
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 96, !dbg !5246
  %92 = load ptr addrspace(271), ptr addrspace(271) %49, align 8, !dbg !5247
  %p32fix.11 = addrspacecast ptr addrspace(271) %91 to ptr
  %p32fix.12 = addrspacecast ptr addrspace(271) %92 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(1024) %p32fix.11, ptr noundef align 4 dereferenceable(1024) %p32fix.12, i64 1024, i1 false), !dbg !5248
  %93 = load i32, ptr addrspace(271) %9, align 4, !dbg !5249
  %94 = and i32 %93, 16, !dbg !5251
  %95 = icmp eq i32 %94, 0, !dbg !5252
  br i1 %95, label %96, label %122, !dbg !5253

96:                                               ; preds = %61
  %97 = load i32, ptr addrspace(271) %72, align 8, !dbg !5254
    #dbg_value(ptr %15, !3820, !DIExpression(), !5256)
    #dbg_value(i32 %97, !3825, !DIExpression(), !5256)
  %98 = getelementptr inbounds nuw i8, ptr %15, i64 4352, !dbg !5258
  %99 = load i32, ptr %98, align 8, !dbg !5258
    #dbg_value(ptr %15, !3034, !DIExpression(), !5259)
    #dbg_value(i32 %99, !3040, !DIExpression(), !5259)
  %100 = load ptr addrspace(271), ptr %18, align 8, !dbg !5261
  %101 = getelementptr inbounds %struct.EftTexEntry, ptr addrspace(271) %100, i32 %99, !dbg !5262
  %102 = addrspacecast ptr addrspace(271) %101 to ptr, !dbg !5263
    #dbg_value(ptr addrspace(271) %101, !3826, !DIExpression(), !5256)
  %103 = getelementptr inbounds nuw i8, ptr %15, i64 4360, !dbg !5264
  %104 = load i32, ptr %103, align 8, !dbg !5264
    #dbg_value(ptr %15, !3034, !DIExpression(), !5265)
    #dbg_value(!DIArgList(i32 %104, i32 %97), !3040, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !5265)
  %105 = getelementptr %struct.EftTexEntry, ptr addrspace(271) %100, i32 %104, !dbg !5267
  %106 = getelementptr %struct.EftTexEntry, ptr addrspace(271) %105, i32 %97, !dbg !5267
  %107 = addrspacecast ptr addrspace(271) %106 to ptr, !dbg !5268
    #dbg_value(ptr addrspace(271) %106, !3827, !DIExpression(), !5256)
  %108 = getelementptr inbounds nuw i8, ptr %15, i64 4364, !dbg !5269
  %109 = load i32, ptr %108, align 4, !dbg !5269
    #dbg_value(ptr %15, !3034, !DIExpression(), !5270)
    #dbg_value(!DIArgList(i32 %109, i32 %97), !3040, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !5270)
  %110 = getelementptr %struct.EftTexEntry, ptr addrspace(271) %100, i32 %109, !dbg !5272
  %111 = getelementptr %struct.EftTexEntry, ptr addrspace(271) %110, i32 %97, !dbg !5272
  %112 = addrspacecast ptr addrspace(271) %111 to ptr, !dbg !5273
    #dbg_value(ptr addrspace(271) %111, !3828, !DIExpression(), !5256)
  %113 = call i64 @EftVram_AddImage(ptr noundef %102, i32 noundef 1, i32 noundef 0) #15, !dbg !5274
  store i64 %113, ptr addrspace(271) %101, align 8, !dbg !5275
  %114 = and i64 %113, -2251662374731777, !dbg !5276
    #dbg_value(i64 %114, !3829, !DIExpression(), !5256)
  %115 = call i64 @EftVram_AddClut(ptr noundef %107) #15, !dbg !5277
  %116 = shl i64 %115, 37, !dbg !5278
  %117 = or i64 %116, %114, !dbg !5279
  store i64 %117, ptr addrspace(271) %106, align 8, !dbg !5280
  %118 = call i64 @EftVram_AddClut(ptr noundef %112) #15, !dbg !5281
  %119 = shl i64 %118, 37, !dbg !5282
  %120 = or i64 %119, %114, !dbg !5283
  store i64 %120, ptr addrspace(271) %111, align 8, !dbg !5284
  %121 = load i32, ptr addrspace(271) %9, align 4, !dbg !5285
  br label %122, !dbg !5286

122:                                              ; preds = %96, %61
  %123 = phi i32 [ %121, %96 ], [ %93, %61 ], !dbg !5285
  %124 = and i32 %123, -17, !dbg !5287
  store i32 %124, ptr addrspace(271) %9, align 4, !dbg !5288
  br label %125, !dbg !5289

125:                                              ; preds = %8, %0, %122
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #16, !dbg !5289
  ret void, !dbg !5290
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #12

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p271.i64(ptr addrspace(271) noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !5291 dso_local void @EftMath_CalcTangentFrame(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5295 dso_local void @EftGfx_LightClutDiffuse(ptr noundef, ptr noundef, ptr dead_on_return noundef, i8 noundef, i8 noundef, i8 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !5299 dso_local void @EftGfx_LightClutSpecular(ptr noundef, ptr noundef, ptr dead_on_return noundef, ptr dead_on_return noundef, ptr dead_on_return noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5302 dso_local void @EftTexSet_Load34(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5306 dso_local void @GfxClut_InitPacket(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5310 dso_local ptr @BtlStage_GetList58() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5314 dso_local i32 @BtlScene_IsSingleView() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5315 dso_local i64 @EftVram_AddImage(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5318 dso_local i64 @EftVram_AddClut(ptr noundef) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #13

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #14

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #11 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #12 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #13 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #14 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #15 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #16 = { nounwind }
attributes #17 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!207, !208, !209, !210, !211, !212, !213}
!llvm.ident = !{!214}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/tmp/bt3/port/build/gen/src/src/battle/eft_c.c", directory: "/tmp/bt3")
!2 = !{!3, !30, !40, !41, !42, !52, !54, !117, !37, !64, !82, !118, !75, !120, !121, !123, !131, !138, !149, !192}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGeyserView", file: !5, line: 82, baseType: !6)
!5 = !DIFile(filename: "include/battle/eft_c.h", directory: "/tmp/bt3")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGeyserView", file: !5, line: 73, size: 1952, elements: !7)
!7 = !{!8, !15, !25, !29, !31, !32, !36, !39}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !6, file: !5, line: 74, baseType: !9, size: 896)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 896, elements: !13)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !11, line: 14, baseType: !12)
!11 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3")
!12 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!13 = !{!14}
!14 = !DISubrange(count: 112)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !6, file: !5, line: 75, baseType: !16, size: 128, offset: 896)
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !17, line: 13, baseType: !18)
!17 = !DIFile(filename: "include/sys/math3d.h", directory: "/tmp/bt3")
!18 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !17, line: 8, size: 128, elements: !19)
!19 = !{!20, !22, !23, !24}
!20 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !18, file: !17, line: 9, baseType: !21, size: 32)
!21 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !18, file: !17, line: 10, baseType: !21, size: 32, offset: 32)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !18, file: !17, line: 11, baseType: !21, size: 32, offset: 64)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !18, file: !17, line: 12, baseType: !21, size: 32, offset: 96)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "unk80", scope: !6, file: !5, line: 76, baseType: !26, size: 384, offset: 1024)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 384, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 48)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "unkB0", scope: !6, file: !5, line: 77, baseType: !30, size: 32, offset: 1408)
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !11, line: 21, baseType: !21)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "unkB4", scope: !6, file: !5, line: 78, baseType: !30, size: 32, offset: 1440)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "unkB8", scope: !6, file: !5, line: 79, baseType: !33, size: 416, offset: 1472)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 416, elements: !34)
!34 = !{!35}
!35 = !DISubrange(count: 52)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "smoke", scope: !6, file: !5, line: 80, baseType: !37, size: 32, offset: 1888)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !11, line: 17, baseType: !38)
!38 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "steam", scope: !6, file: !5, line: 81, baseType: !37, size: 32, offset: 1920)
!40 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 32)
!41 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 32)
!42 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 32)
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftCommonResView", file: !44, line: 129, baseType: !45)
!44 = !DIFile(filename: "port/build/gen/src/src/battle/eft_c.c", directory: "/tmp/bt3")
!45 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftCommonResView", file: !44, line: 126, size: 320, elements: !46)
!46 = !{!47, !51}
!47 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !45, file: !44, line: 127, baseType: !48, size: 288)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 288, elements: !49)
!49 = !{!50}
!50 = !DISubrange(count: 36)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !45, file: !44, line: 128, baseType: !40, size: 32, offset: 288)
!52 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !11, line: 18, baseType: !53)
!53 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!54 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !55, size: 32)
!55 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSurfFile", file: !5, line: 260, baseType: !56)
!56 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSurfFile", file: !5, line: 251, size: 256, elements: !57)
!57 = !{!58, !59, !60, !61, !62, !63, !80, !81}
!58 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !56, file: !5, line: 252, baseType: !37, size: 32)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !56, file: !5, line: 253, baseType: !37, size: 32, offset: 32)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !56, file: !5, line: 254, baseType: !37, size: 32, offset: 64)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !56, file: !5, line: 255, baseType: !37, size: 32, offset: 96)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "texCount", scope: !56, file: !5, line: 256, baseType: !37, size: 32, offset: 128)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "texs", scope: !56, file: !5, line: 257, baseType: !64, size: 32, offset: 160)
!64 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !65, size: 32)
!65 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSurfTex", file: !5, line: 205, baseType: !66)
!66 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSurfTex", file: !5, line: 197, size: 512, elements: !67)
!67 = !{!68, !69, !70, !74, !77, !78, !79}
!68 = !DIDerivedType(tag: DW_TAG_member, name: "ofs0", scope: !66, file: !5, line: 198, baseType: !37, size: 32)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "ofs4", scope: !66, file: !5, line: 199, baseType: !37, size: 32, offset: 32)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !66, file: !5, line: 200, baseType: !71, size: 256, offset: 64)
!71 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 256, elements: !72)
!72 = !{!73}
!73 = !DISubrange(count: 32)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !66, file: !5, line: 201, baseType: !75, size: 64, offset: 320)
!75 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !11, line: 20, baseType: !76)
!76 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !66, file: !5, line: 202, baseType: !75, size: 64, offset: 384)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "ptr0", scope: !66, file: !5, line: 203, baseType: !37, size: 32, offset: 448)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "ptr4", scope: !66, file: !5, line: 204, baseType: !37, size: 32, offset: 480)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "meshCount", scope: !56, file: !5, line: 258, baseType: !37, size: 32, offset: 192)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "meshes", scope: !56, file: !5, line: 259, baseType: !82, size: 32, offset: 224)
!82 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !83, size: 32)
!83 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSurfMesh", file: !5, line: 231, baseType: !84)
!84 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSurfMesh", file: !5, line: 217, size: 768, elements: !85)
!85 = !{!86, !87, !88, !106, !107, !108, !109, !110, !111, !112, !114, !115, !116}
!86 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !84, file: !5, line: 218, baseType: !37, size: 32)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "triCount", scope: !84, file: !5, line: 219, baseType: !37, size: 32, offset: 32)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "tris", scope: !84, file: !5, line: 220, baseType: !89, size: 32, offset: 64)
!89 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !90, size: 32)
!90 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSurfTri", file: !5, line: 247, size: 1152, elements: !91)
!91 = !{!92}
!92 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !90, file: !5, line: 248, baseType: !93, size: 1152)
!93 = !DICompositeType(tag: DW_TAG_array_type, baseType: !94, size: 1152, elements: !104)
!94 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSurfVtx", file: !5, line: 237, baseType: !95)
!95 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSurfVtx", file: !5, line: 233, size: 384, elements: !96)
!96 = !{!97, !102, !103}
!97 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !95, file: !5, line: 234, baseType: !98, size: 128, align: 128)
!98 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftFVec", file: !5, line: 50, baseType: !99, align: 128)
!99 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 128, elements: !100)
!100 = !{!101}
!101 = !DISubrange(count: 4)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "st", scope: !95, file: !5, line: 235, baseType: !98, size: 128, align: 128, offset: 128)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !95, file: !5, line: 236, baseType: !98, size: 128, align: 128, offset: 256)
!104 = !{!105}
!105 = !DISubrange(count: 3)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "du", scope: !84, file: !5, line: 221, baseType: !30, size: 32, offset: 96)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "dv", scope: !84, file: !5, line: 222, baseType: !30, size: 32, offset: 128)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "u", scope: !84, file: !5, line: 223, baseType: !30, size: 32, offset: 160)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !84, file: !5, line: 224, baseType: !30, size: 32, offset: 192)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "zBias", scope: !84, file: !5, line: 225, baseType: !37, size: 32, offset: 224)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !84, file: !5, line: 226, baseType: !37, size: 32, offset: 256)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !84, file: !5, line: 227, baseType: !113, size: 96, offset: 288)
!113 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 96, elements: !104)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "boxMin", scope: !84, file: !5, line: 228, baseType: !16, size: 128, offset: 384)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "boxMax", scope: !84, file: !5, line: 229, baseType: !16, size: 128, offset: 512)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "center", scope: !84, file: !5, line: 230, baseType: !16, size: 128, offset: 640)
!117 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!118 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !119, size: 32)
!119 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSurfTri", file: !5, line: 249, baseType: !90)
!120 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 32)
!121 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !122, size: 32)
!122 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 128, elements: !100)
!123 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !124, size: 32)
!124 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVec", file: !5, line: 47, baseType: !125)
!125 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVec", file: !5, line: 42, size: 128, align: 128, elements: !126)
!126 = !{!127, !128, !129, !130}
!127 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !125, file: !5, line: 43, baseType: !30, size: 32)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !125, file: !5, line: 44, baseType: !30, size: 32, offset: 32)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !125, file: !5, line: 45, baseType: !30, size: 32, offset: 64)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !125, file: !5, line: 46, baseType: !30, size: 32, offset: 96)
!131 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !132, size: 32)
!132 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !17, line: 27, baseType: !133)
!133 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !17, line: 25, size: 512, elements: !134)
!134 = !{!135}
!135 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !133, file: !17, line: 26, baseType: !136, size: 512)
!136 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 512, elements: !137)
!137 = !{!101, !101}
!138 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !139, size: 32)
!139 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSurfParam", file: !5, line: 272, baseType: !140)
!140 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSurfParam", file: !5, line: 264, size: 512, elements: !141)
!141 = !{!142, !143, !144, !145, !146, !147, !148}
!142 = !DIDerivedType(tag: DW_TAG_member, name: "colorA", scope: !140, file: !5, line: 265, baseType: !99, size: 128)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "colorB", scope: !140, file: !5, line: 266, baseType: !99, size: 128, offset: 128)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "lightDir", scope: !140, file: !5, line: 267, baseType: !16, size: 128, offset: 256)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !140, file: !5, line: 268, baseType: !30, size: 32, offset: 384)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "animSpeed", scope: !140, file: !5, line: 269, baseType: !37, size: 32, offset: 416)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "fadeDist", scope: !140, file: !5, line: 270, baseType: !30, size: 32, offset: 448)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !140, file: !5, line: 271, baseType: !30, size: 32, offset: 480)
!149 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !150, size: 32)
!150 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSurfTriPkt", file: !44, line: 1849, baseType: !151)
!151 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSurfTriPkt", file: !44, line: 1830, size: 1024, elements: !152)
!152 = !{!153, !154, !156, !157, !158, !159, !160, !161, !162, !171, !177, !185, !186, !187, !188, !189, !190, !191}
!153 = !DIDerivedType(tag: DW_TAG_member, name: "dmaTag", scope: !151, file: !44, line: 1831, baseType: !52, size: 32)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !151, file: !44, line: 1832, baseType: !155, size: 32, offset: 32)
!155 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !151, size: 32)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !151, file: !44, line: 1833, baseType: !52, size: 32, offset: 64)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !151, file: !44, line: 1834, baseType: !52, size: 32, offset: 96)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "gifTag", scope: !151, file: !44, line: 1835, baseType: !75, size: 64, offset: 128)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "regs", scope: !151, file: !44, line: 1836, baseType: !75, size: 64, offset: 192)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !151, file: !44, line: 1837, baseType: !75, size: 64, offset: 256)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !151, file: !44, line: 1838, baseType: !75, size: 64, offset: 320)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq0", scope: !151, file: !44, line: 1839, baseType: !163, size: 64, offset: 384)
!163 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSurfRgbaq", file: !44, line: 1823, baseType: !164)
!164 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSurfRgbaq", file: !44, line: 1820, size: 64, elements: !165)
!165 = !{!166, !167, !168, !169, !170}
!166 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !164, file: !44, line: 1821, baseType: !10, size: 8)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !164, file: !44, line: 1821, baseType: !10, size: 8, offset: 8)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !164, file: !44, line: 1821, baseType: !10, size: 8, offset: 16)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !164, file: !44, line: 1821, baseType: !10, size: 8, offset: 24)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !164, file: !44, line: 1822, baseType: !30, size: 32, offset: 32)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "st0", scope: !151, file: !44, line: 1840, baseType: !172, size: 64, offset: 448)
!172 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSurfSt", file: !44, line: 1827, baseType: !173)
!173 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSurfSt", file: !44, line: 1825, size: 64, elements: !174)
!174 = !{!175, !176}
!175 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !173, file: !44, line: 1826, baseType: !30, size: 32)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !173, file: !44, line: 1826, baseType: !30, size: 32, offset: 32)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "xyz0", scope: !151, file: !44, line: 1841, baseType: !178, size: 64, offset: 512)
!178 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSurfXyzf", file: !44, line: 1818, baseType: !179)
!179 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSurfXyzf", file: !44, line: 1813, size: 64, elements: !180)
!180 = !{!181, !182, !183, !184}
!181 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !179, file: !44, line: 1814, baseType: !75, size: 16, flags: DIFlagBitField, extraData: i64 0)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !179, file: !44, line: 1815, baseType: !75, size: 16, offset: 16, flags: DIFlagBitField, extraData: i64 0)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !179, file: !44, line: 1816, baseType: !75, size: 24, offset: 32, flags: DIFlagBitField, extraData: i64 0)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !179, file: !44, line: 1817, baseType: !75, size: 8, offset: 56, flags: DIFlagBitField, extraData: i64 0)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq1", scope: !151, file: !44, line: 1842, baseType: !163, size: 64, offset: 576)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "st1", scope: !151, file: !44, line: 1843, baseType: !172, size: 64, offset: 640)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "xyz1", scope: !151, file: !44, line: 1844, baseType: !178, size: 64, offset: 704)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq2", scope: !151, file: !44, line: 1845, baseType: !163, size: 64, offset: 768)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "st2", scope: !151, file: !44, line: 1846, baseType: !172, size: 64, offset: 832)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "xyz2", scope: !151, file: !44, line: 1847, baseType: !178, size: 64, offset: 896)
!191 = !DIDerivedType(tag: DW_TAG_member, name: "nop", scope: !151, file: !44, line: 1848, baseType: !75, size: 64, offset: 960)
!192 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !193, size: 32)
!193 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtPrim", file: !194, line: 24, baseType: !195)
!194 = !DIFile(filename: "include/sys/gfx_ot.h", directory: "/tmp/bt3")
!195 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtPrim", file: !194, line: 19, size: 128, elements: !196)
!196 = !{!197, !200, !201, !203}
!197 = !DIDerivedType(tag: DW_TAG_member, name: "qwc", scope: !195, file: !194, line: 20, baseType: !198, size: 16)
!198 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !11, line: 16, baseType: !199)
!199 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "tagId", scope: !195, file: !194, line: 21, baseType: !198, size: 16, offset: 16)
!201 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !195, file: !194, line: 22, baseType: !202, size: 32, offset: 32)
!202 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !195, size: 32)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "vif", scope: !195, file: !194, line: 23, baseType: !204, size: 64, offset: 64)
!204 = !DICompositeType(tag: DW_TAG_array_type, baseType: !52, size: 64, elements: !205)
!205 = !{!206}
!206 = !DISubrange(count: 2)
!207 = !{i32 7, !"Dwarf Version", i32 4}
!208 = !{i32 2, !"Debug Info Version", i32 3}
!209 = !{i32 1, !"wchar_size", i32 2}
!210 = !{i32 8, !"PIC Level", i32 2}
!211 = !{i32 7, !"uwtable", i32 2}
!212 = !{i32 1, !"MaxTLSAlign", i32 65536}
!213 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!214 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!215 = distinct !DISubprogram(name: "EftGeyser_GetSmokePos", scope: !44, file: !44, line: 140, type: !216, scopeLine: 140, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !248, keyInstructions: true)
!216 = !DISubroutineType(types: !217)
!217 = !{!37, !218}
!218 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !219, size: 64)
!219 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTask", file: !5, line: 60, baseType: !220)
!220 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTask", file: !5, line: 53, size: 512, elements: !221)
!221 = !{!222, !223, !224, !241, !245, !247}
!222 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !220, file: !5, line: 54, baseType: !10, size: 8)
!223 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !220, file: !5, line: 55, baseType: !48, size: 288, offset: 8)
!224 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !220, file: !5, line: 56, baseType: !225, size: 32, offset: 320)
!225 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !226, size: 32)
!226 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTaskClass", file: !5, line: 62, size: 192, elements: !227)
!227 = !{!228, !232, !237, !238, !239, !240}
!228 = !DIDerivedType(tag: DW_TAG_member, name: "update", scope: !226, file: !5, line: 63, baseType: !229, size: 32)
!229 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !230, size: 32)
!230 = !DISubroutineType(types: !231)
!231 = !{null, !218}
!232 = !DIDerivedType(tag: DW_TAG_member, name: "init", scope: !226, file: !5, line: 64, baseType: !233, size: 32, offset: 32)
!233 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !234, size: 32)
!234 = !DISubroutineType(types: !235)
!235 = !{null, !218, !236}
!236 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!237 = !DIDerivedType(tag: DW_TAG_member, name: "term", scope: !226, file: !5, line: 65, baseType: !229, size: 32, offset: 64)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "postUpdate", scope: !226, file: !5, line: 66, baseType: !229, size: 32, offset: 96)
!239 = !DIDerivedType(tag: DW_TAG_member, name: "reset", scope: !226, file: !5, line: 67, baseType: !229, size: 32, offset: 128)
!240 = !DIDerivedType(tag: DW_TAG_member, name: "draw", scope: !226, file: !5, line: 68, baseType: !229, size: 32, offset: 160)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !220, file: !5, line: 57, baseType: !242, size: 96, offset: 352)
!242 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 96, elements: !243)
!243 = !{!244}
!244 = !DISubrange(count: 12)
!245 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !220, file: !5, line: 58, baseType: !246, size: 32, offset: 448)
!246 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !220, file: !5, line: 59, baseType: !37, size: 32, offset: 480)
!248 = !{!249, !250}
!249 = !DILocalVariable(name: "task", arg: 1, scope: !215, file: !44, line: 140, type: !218)
!250 = !DILocalVariable(name: "fx", scope: !215, file: !44, line: 141, type: !37)
!251 = !DILocation(line: 0, scope: !215)
!252 = !DILocation(line: 143, column: 14, scope: !253, atomGroup: 1, atomRank: 2)
!253 = distinct !DILexicalBlock(scope: !215, file: !44, line: 143, column: 9)
!254 = !DILocation(line: 143, column: 14, scope: !253, atomGroup: 1, atomRank: 1)
!255 = !DILocation(line: 146, column: 15, scope: !256)
!256 = distinct !DILexicalBlock(scope: !215, file: !44, line: 146, column: 9)
!257 = !DILocation(line: 146, column: 20, scope: !256)
!258 = !DILocation(line: 146, column: 27, scope: !256, atomGroup: 3, atomRank: 2)
!259 = !DILocation(line: 146, column: 27, scope: !256, atomGroup: 3, atomRank: 1)
!260 = !DILocalVariable(name: "task", arg: 1, scope: !261, file: !44, line: 135, type: !218)
!261 = distinct !DISubprogram(name: "EftTask_IsDead", scope: !44, file: !44, line: 135, type: !262, scopeLine: 135, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !264, keyInstructions: true)
!262 = !DISubroutineType(types: !263)
!263 = !{!10, !218}
!264 = !{!260}
!265 = !DILocation(line: 0, scope: !261, inlinedAt: !266)
!266 = distinct !DILocation(line: 149, column: 9, scope: !267)
!267 = distinct !DILexicalBlock(scope: !215, file: !44, line: 149, column: 9)
!268 = !DILocation(line: 136, column: 18, scope: !261, inlinedAt: !266)
!269 = !DILocation(line: 136, column: 24, scope: !261, inlinedAt: !266, atomGroup: 1, atomRank: 3)
!270 = !DILocation(line: 149, column: 9, scope: !267, atomGroup: 5, atomRank: 2)
!271 = !DILocation(line: 149, column: 9, scope: !267, atomGroup: 5, atomRank: 1)
!272 = !DILocation(line: 152, column: 50, scope: !215)
!273 = !DILocation(line: 152, column: 57, scope: !215)
!274 = !DILocation(line: 152, column: 57, scope: !215, atomGroup: 7, atomRank: 2)
!275 = !DILocation(line: 153, column: 12, scope: !276, atomGroup: 8, atomRank: 2)
!276 = distinct !DILexicalBlock(scope: !215, file: !44, line: 153, column: 9)
!277 = !DILocation(line: 153, column: 12, scope: !276, atomGroup: 8, atomRank: 1)
!278 = !DILocation(line: 156, column: 12, scope: !215, atomGroup: 10, atomRank: 2)
!279 = !DILocation(line: 156, column: 5, scope: !215, atomGroup: 10, atomRank: 1)
!280 = !DILocation(line: 157, column: 1, scope: !215, atomGroup: 11, atomRank: 1)
!281 = !DISubprogram(name: "EftSmoke_GetPos", scope: !44, file: !44, line: 85, type: !282, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!282 = !DISubroutineType(types: !283)
!283 = !{!37, !37}
!284 = distinct !DISubprogram(name: "EftGeyser_GetSteamWork", scope: !44, file: !44, line: 160, type: !216, scopeLine: 160, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !285, keyInstructions: true)
!285 = !{!286, !287}
!286 = !DILocalVariable(name: "task", arg: 1, scope: !284, file: !44, line: 160, type: !218)
!287 = !DILocalVariable(name: "fx", scope: !284, file: !44, line: 161, type: !37)
!288 = !DILocation(line: 0, scope: !284)
!289 = !DILocation(line: 163, column: 14, scope: !290, atomGroup: 1, atomRank: 2)
!290 = distinct !DILexicalBlock(scope: !284, file: !44, line: 163, column: 9)
!291 = !DILocation(line: 163, column: 14, scope: !290, atomGroup: 1, atomRank: 1)
!292 = !DILocation(line: 166, column: 15, scope: !293)
!293 = distinct !DILexicalBlock(scope: !284, file: !44, line: 166, column: 9)
!294 = !DILocation(line: 166, column: 20, scope: !293)
!295 = !DILocation(line: 166, column: 27, scope: !293, atomGroup: 3, atomRank: 2)
!296 = !DILocation(line: 166, column: 27, scope: !293, atomGroup: 3, atomRank: 1)
!297 = !DILocation(line: 0, scope: !261, inlinedAt: !298)
!298 = distinct !DILocation(line: 169, column: 9, scope: !299)
!299 = distinct !DILexicalBlock(scope: !284, file: !44, line: 169, column: 9)
!300 = !DILocation(line: 136, column: 18, scope: !261, inlinedAt: !298)
!301 = !DILocation(line: 136, column: 24, scope: !261, inlinedAt: !298, atomGroup: 1, atomRank: 3)
!302 = !DILocation(line: 169, column: 9, scope: !299, atomGroup: 5, atomRank: 2)
!303 = !DILocation(line: 169, column: 9, scope: !299, atomGroup: 5, atomRank: 1)
!304 = !DILocation(line: 172, column: 50, scope: !284)
!305 = !DILocation(line: 172, column: 57, scope: !284)
!306 = !DILocation(line: 172, column: 57, scope: !284, atomGroup: 7, atomRank: 2)
!307 = !DILocation(line: 173, column: 12, scope: !308, atomGroup: 8, atomRank: 2)
!308 = distinct !DILexicalBlock(scope: !284, file: !44, line: 173, column: 9)
!309 = !DILocation(line: 173, column: 12, scope: !308, atomGroup: 8, atomRank: 1)
!310 = !DILocation(line: 176, column: 12, scope: !284, atomGroup: 10, atomRank: 2)
!311 = !DILocation(line: 176, column: 5, scope: !284, atomGroup: 10, atomRank: 1)
!312 = !DILocation(line: 177, column: 1, scope: !284, atomGroup: 11, atomRank: 1)
!313 = !DISubprogram(name: "EftSteam_GetWork", scope: !44, file: !44, line: 88, type: !282, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!314 = distinct !DISubprogram(name: "EftGeyser_StartSmoke", scope: !44, file: !44, line: 195, type: !230, scopeLine: 195, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !315, keyInstructions: true)
!315 = !{!316, !317, !332, !333, !334, !335, !336}
!316 = !DILocalVariable(name: "task", arg: 1, scope: !314, file: !44, line: 195, type: !218)
!317 = !DILocalVariable(name: "arg", scope: !314, file: !44, line: 196, type: !318)
!318 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGeyserSmokeArg", file: !5, line: 97, baseType: !319)
!319 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGeyserSmokeArg", file: !5, line: 85, size: 640, elements: !320)
!320 = !{!321, !322, !323, !324, !325, !326, !327, !328, !329, !330, !331}
!321 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !319, file: !5, line: 86, baseType: !124, size: 128, align: 128)
!322 = !DIDerivedType(tag: DW_TAG_member, name: "colorA", scope: !319, file: !5, line: 87, baseType: !124, size: 128, align: 128, offset: 128)
!323 = !DIDerivedType(tag: DW_TAG_member, name: "colorB", scope: !319, file: !5, line: 88, baseType: !124, size: 128, align: 128, offset: 256)
!324 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !319, file: !5, line: 89, baseType: !30, size: 32, offset: 384)
!325 = !DIDerivedType(tag: DW_TAG_member, name: "unk34", scope: !319, file: !5, line: 90, baseType: !30, size: 32, offset: 416)
!326 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !319, file: !5, line: 91, baseType: !30, size: 32, offset: 448)
!327 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !319, file: !5, line: 92, baseType: !30, size: 32, offset: 480)
!328 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !319, file: !5, line: 93, baseType: !37, size: 32, offset: 512)
!329 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !319, file: !5, line: 94, baseType: !37, size: 32, offset: 544)
!330 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !319, file: !5, line: 95, baseType: !37, size: 32, offset: 576)
!331 = !DIDerivedType(tag: DW_TAG_member, name: "unk4C", scope: !319, file: !5, line: 96, baseType: !37, size: 32, offset: 608)
!332 = !DILocalVariable(name: "init", scope: !314, file: !44, line: 197, type: !318)
!333 = !DILocalVariable(name: "w", scope: !314, file: !44, line: 198, type: !3)
!334 = !DILocalVariable(name: "rec", scope: !314, file: !44, line: 199, type: !117)
!335 = !DILocalVariable(name: "r", scope: !314, file: !44, line: 200, type: !30)
!336 = !DILocalVariable(name: "pos", scope: !314, file: !44, line: 201, type: !41)
!337 = distinct !DIAssignID()
!338 = !DILocation(line: 0, scope: !314)
!339 = !DILocation(line: 196, column: 5, scope: !314)
!340 = !DILocation(line: 198, column: 46, scope: !314)
!341 = !DILocation(line: 198, column: 46, scope: !314, atomGroup: 1, atomRank: 2)
!342 = !DILocation(line: 201, column: 37, scope: !314, atomGroup: 3, atomRank: 2)
!343 = !DILocation(line: 203, column: 23, scope: !314, atomGroup: 4, atomRank: 2)
!344 = !DILocation(line: 204, column: 23, scope: !314)
!345 = !DILocation(line: 204, column: 23, scope: !314, atomGroup: 5, atomRank: 2)
!346 = !DILocation(line: 205, column: 23, scope: !314)
!347 = !DILocation(line: 205, column: 23, scope: !314, atomGroup: 6, atomRank: 2)
!348 = !DILocation(line: 222, column: 11, scope: !314, atomGroup: 23, atomRank: 1)
!349 = distinct !DIAssignID()
!350 = distinct !DIAssignID()
!351 = distinct !DIAssignID()
!352 = distinct !DIAssignID()
!353 = distinct !DIAssignID()
!354 = distinct !DIAssignID()
!355 = distinct !DIAssignID()
!356 = distinct !DIAssignID()
!357 = distinct !DIAssignID()
!358 = distinct !DIAssignID()
!359 = distinct !DIAssignID()
!360 = distinct !DIAssignID()
!361 = distinct !DIAssignID()
!362 = distinct !DIAssignID()
!363 = distinct !DIAssignID()
!364 = distinct !DIAssignID()
!365 = distinct !DIAssignID()
!366 = distinct !DIAssignID()
!367 = distinct !DIAssignID()
!368 = distinct !DIAssignID()
!369 = !DILocation(line: 223, column: 11, scope: !314, atomGroup: 24, atomRank: 3)
!370 = !DILocation(line: 223, column: 11, scope: !314, atomGroup: 24, atomRank: 2)
!371 = !DILocation(line: 224, column: 13, scope: !372, atomGroup: 25, atomRank: 2)
!372 = distinct !DILexicalBlock(scope: !314, file: !44, line: 224, column: 9)
!373 = !DILocation(line: 224, column: 13, scope: !372, atomGroup: 25, atomRank: 1)
!374 = !DILocation(line: 225, column: 24, scope: !375)
!375 = distinct !DILexicalBlock(scope: !372, file: !44, line: 224, column: 19)
!376 = !DILocation(line: 225, column: 24, scope: !375, atomGroup: 26, atomRank: 3)
!377 = !DILocation(line: 225, column: 24, scope: !375, atomGroup: 26, atomRank: 2)
!378 = !DILocation(line: 225, column: 22, scope: !375, atomGroup: 26, atomRank: 1)
!379 = distinct !DIAssignID()
!380 = !DILocation(line: 226, column: 24, scope: !375)
!381 = !DILocation(line: 226, column: 24, scope: !375, atomGroup: 27, atomRank: 3)
!382 = !DILocation(line: 226, column: 24, scope: !375, atomGroup: 27, atomRank: 2)
!383 = !DILocation(line: 226, column: 22, scope: !375, atomGroup: 27, atomRank: 1)
!384 = distinct !DIAssignID()
!385 = !DILocation(line: 227, column: 24, scope: !375)
!386 = !DILocation(line: 227, column: 24, scope: !375, atomGroup: 28, atomRank: 3)
!387 = !DILocation(line: 227, column: 24, scope: !375, atomGroup: 28, atomRank: 2)
!388 = !DILocation(line: 227, column: 22, scope: !375, atomGroup: 28, atomRank: 1)
!389 = distinct !DIAssignID()
!390 = !DILocation(line: 228, column: 24, scope: !375)
!391 = !DILocation(line: 228, column: 24, scope: !375, atomGroup: 29, atomRank: 3)
!392 = !DILocation(line: 228, column: 24, scope: !375, atomGroup: 29, atomRank: 2)
!393 = !DILocation(line: 228, column: 22, scope: !375, atomGroup: 29, atomRank: 1)
!394 = distinct !DIAssignID()
!395 = !DILocation(line: 229, column: 24, scope: !375)
!396 = !DILocation(line: 229, column: 24, scope: !375, atomGroup: 30, atomRank: 3)
!397 = !DILocation(line: 229, column: 24, scope: !375, atomGroup: 30, atomRank: 2)
!398 = !DILocation(line: 229, column: 22, scope: !375, atomGroup: 30, atomRank: 1)
!399 = distinct !DIAssignID()
!400 = !DILocation(line: 230, column: 24, scope: !375)
!401 = !DILocation(line: 230, column: 24, scope: !375, atomGroup: 31, atomRank: 3)
!402 = !DILocation(line: 230, column: 24, scope: !375, atomGroup: 31, atomRank: 2)
!403 = !DILocation(line: 230, column: 22, scope: !375, atomGroup: 31, atomRank: 1)
!404 = distinct !DIAssignID()
!405 = !DILocation(line: 231, column: 24, scope: !375)
!406 = !DILocation(line: 231, column: 24, scope: !375, atomGroup: 32, atomRank: 3)
!407 = !DILocation(line: 231, column: 24, scope: !375, atomGroup: 32, atomRank: 2)
!408 = !DILocation(line: 231, column: 22, scope: !375, atomGroup: 32, atomRank: 1)
!409 = distinct !DIAssignID()
!410 = !DILocation(line: 232, column: 24, scope: !375)
!411 = !DILocation(line: 232, column: 24, scope: !375, atomGroup: 33, atomRank: 3)
!412 = !DILocation(line: 232, column: 24, scope: !375, atomGroup: 33, atomRank: 2)
!413 = !DILocation(line: 232, column: 22, scope: !375, atomGroup: 33, atomRank: 1)
!414 = distinct !DIAssignID()
!415 = !DILocation(line: 233, column: 18, scope: !375)
!416 = !DILocation(line: 233, column: 13, scope: !375)
!417 = !DILocation(line: 233, column: 30, scope: !375)
!418 = !DILocation(line: 233, column: 44, scope: !375)
!419 = !DILocation(line: 233, column: 60, scope: !375, atomGroup: 34, atomRank: 2)
!420 = !DILocation(line: 234, column: 21, scope: !375)
!421 = !DILocation(line: 234, column: 33, scope: !375)
!422 = !DILocation(line: 234, column: 37, scope: !375, atomGroup: 35, atomRank: 2)
!423 = !DILocation(line: 234, column: 19, scope: !375, atomGroup: 35, atomRank: 1)
!424 = distinct !DIAssignID()
!425 = !DILocation(line: 235, column: 24, scope: !375)
!426 = !DILocation(line: 235, column: 30, scope: !375)
!427 = !DILocation(line: 235, column: 46, scope: !375, atomGroup: 36, atomRank: 2)
!428 = !DILocation(line: 235, column: 19, scope: !375, atomGroup: 36, atomRank: 1)
!429 = distinct !DIAssignID()
!430 = !DILocation(line: 236, column: 24, scope: !375)
!431 = !DILocation(line: 236, column: 30, scope: !375)
!432 = !DILocation(line: 236, column: 46, scope: !375, atomGroup: 37, atomRank: 2)
!433 = !DILocation(line: 236, column: 19, scope: !375, atomGroup: 37, atomRank: 1)
!434 = distinct !DIAssignID()
!435 = !DILocation(line: 237, column: 46, scope: !375, atomGroup: 38, atomRank: 3)
!436 = !DILocation(line: 237, column: 21, scope: !375, atomGroup: 38, atomRank: 2)
!437 = !DILocation(line: 237, column: 19, scope: !375, atomGroup: 38, atomRank: 1)
!438 = distinct !DIAssignID()
!439 = !DILocation(line: 238, column: 23, scope: !440, atomGroup: 39, atomRank: 2)
!440 = distinct !DILexicalBlock(scope: !375, file: !44, line: 238, column: 13)
!441 = !DILocation(line: 238, column: 23, scope: !440, atomGroup: 39, atomRank: 1)
!442 = !DILocation(line: 239, column: 25, scope: !443, atomGroup: 40, atomRank: 2)
!443 = distinct !DILexicalBlock(scope: !440, file: !44, line: 238, column: 33)
!444 = !DILocation(line: 239, column: 23, scope: !443, atomGroup: 40, atomRank: 1)
!445 = distinct !DIAssignID()
!446 = !DILocation(line: 240, column: 9, scope: !443)
!447 = !DILocation(line: 241, column: 16, scope: !448)
!448 = distinct !DILexicalBlock(scope: !375, file: !44, line: 241, column: 13)
!449 = !DILocation(line: 241, column: 22, scope: !448, atomGroup: 41, atomRank: 2)
!450 = !DILocation(line: 241, column: 22, scope: !448, atomGroup: 41, atomRank: 1)
!451 = !DILocation(line: 242, column: 24, scope: !452, atomGroup: 42, atomRank: 2)
!452 = distinct !DILexicalBlock(scope: !448, file: !44, line: 241, column: 28)
!453 = !DILocation(line: 242, column: 22, scope: !452, atomGroup: 42, atomRank: 1)
!454 = !DILocation(line: 243, column: 9, scope: !452)
!455 = !DILocation(line: 245, column: 1, scope: !314)
!456 = !DILocation(line: 245, column: 1, scope: !314, atomGroup: 43, atomRank: 1)
!457 = !DISubprogram(name: "BtlStage_GetFxResB2", scope: !44, file: !44, line: 52, type: !458, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!458 = !DISubroutineType(types: !459)
!459 = !{!460}
!460 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!461 = !DISubprogram(name: "Port_Rand", scope: !44, file: !44, line: 21, type: !462, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!462 = !DISubroutineType(types: !463)
!463 = !{!37}
!464 = !DISubprogram(name: "EftSmoke_Create", scope: !44, file: !44, line: 84, type: !465, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!465 = !DISubroutineType(types: !466)
!466 = !{!37, !467}
!467 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !318, size: 64)
!468 = distinct !DISubprogram(name: "EftGeyser_StartSteam", scope: !44, file: !44, line: 259, type: !230, scopeLine: 259, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !469, keyInstructions: true)
!469 = !{!470, !471, !488, !489, !490, !491}
!470 = !DILocalVariable(name: "task", arg: 1, scope: !468, file: !44, line: 259, type: !218)
!471 = !DILocalVariable(name: "arg", scope: !468, file: !44, line: 260, type: !472)
!472 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGeyserSteamArg", file: !5, line: 114, baseType: !473)
!473 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGeyserSteamArg", file: !5, line: 100, size: 768, elements: !474)
!474 = !{!475, !476, !477, !478, !479, !480, !481, !482, !483, !484, !485, !486, !487}
!475 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !473, file: !5, line: 101, baseType: !124, size: 128, align: 128)
!476 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !473, file: !5, line: 102, baseType: !124, size: 128, align: 128, offset: 128)
!477 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !473, file: !5, line: 103, baseType: !124, size: 128, align: 128, offset: 256)
!478 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !473, file: !5, line: 104, baseType: !30, size: 32, offset: 384)
!479 = !DIDerivedType(tag: DW_TAG_member, name: "gravity", scope: !473, file: !5, line: 105, baseType: !30, size: 32, offset: 416)
!480 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !473, file: !5, line: 106, baseType: !30, size: 32, offset: 448)
!481 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !473, file: !5, line: 107, baseType: !37, size: 32, offset: 480)
!482 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !473, file: !5, line: 108, baseType: !30, size: 32, offset: 512)
!483 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !473, file: !5, line: 109, baseType: !30, size: 32, offset: 544)
!484 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !473, file: !5, line: 110, baseType: !30, size: 32, offset: 576)
!485 = !DIDerivedType(tag: DW_TAG_member, name: "unk4C", scope: !473, file: !5, line: 111, baseType: !30, size: 32, offset: 608)
!486 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !473, file: !5, line: 112, baseType: !37, size: 32, offset: 640)
!487 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !473, file: !5, line: 113, baseType: !113, size: 96, offset: 672)
!488 = !DILocalVariable(name: "init", scope: !468, file: !44, line: 261, type: !472)
!489 = !DILocalVariable(name: "w", scope: !468, file: !44, line: 262, type: !3)
!490 = !DILocalVariable(name: "rec", scope: !468, file: !44, line: 263, type: !117)
!491 = !DILocalVariable(name: "pos", scope: !468, file: !44, line: 264, type: !41)
!492 = distinct !DIAssignID()
!493 = !DILocation(line: 0, scope: !468)
!494 = distinct !DIAssignID()
!495 = !DILocation(line: 260, column: 5, scope: !468)
!496 = !DILocation(line: 261, column: 5, scope: !468)
!497 = !DILocation(line: 262, column: 46, scope: !468)
!498 = !DILocation(line: 262, column: 46, scope: !468, atomGroup: 1, atomRank: 2)
!499 = !DILocation(line: 264, column: 37, scope: !468, atomGroup: 2, atomRank: 2)
!500 = !DILocation(line: 266, column: 23, scope: !468, atomGroup: 3, atomRank: 2)
!501 = !DILocation(line: 266, column: 16, scope: !468, atomGroup: 3, atomRank: 1)
!502 = distinct !DIAssignID()
!503 = !DILocation(line: 267, column: 23, scope: !468)
!504 = !DILocation(line: 267, column: 23, scope: !468, atomGroup: 4, atomRank: 2)
!505 = !DILocation(line: 267, column: 14, scope: !468)
!506 = !DILocation(line: 267, column: 16, scope: !468, atomGroup: 4, atomRank: 1)
!507 = distinct !DIAssignID()
!508 = !DILocation(line: 268, column: 23, scope: !468)
!509 = !DILocation(line: 268, column: 23, scope: !468, atomGroup: 5, atomRank: 2)
!510 = !DILocation(line: 268, column: 14, scope: !468)
!511 = !DILocation(line: 268, column: 16, scope: !468, atomGroup: 5, atomRank: 1)
!512 = distinct !DIAssignID()
!513 = !DILocation(line: 269, column: 14, scope: !468)
!514 = !DILocation(line: 269, column: 16, scope: !468, atomGroup: 6, atomRank: 1)
!515 = distinct !DIAssignID()
!516 = !DILocation(line: 270, column: 18, scope: !468)
!517 = !DILocation(line: 270, column: 5, scope: !468)
!518 = !DILocation(line: 271, column: 16, scope: !468)
!519 = !DILocation(line: 271, column: 18, scope: !468, atomGroup: 7, atomRank: 1)
!520 = distinct !DIAssignID()
!521 = !DILocation(line: 272, column: 10, scope: !468)
!522 = !DILocation(line: 272, column: 18, scope: !468, atomGroup: 8, atomRank: 1)
!523 = distinct !DIAssignID()
!524 = !DILocation(line: 273, column: 16, scope: !468)
!525 = !DILocation(line: 273, column: 18, scope: !468, atomGroup: 9, atomRank: 1)
!526 = distinct !DIAssignID()
!527 = !DILocation(line: 274, column: 16, scope: !468)
!528 = !DILocation(line: 274, column: 18, scope: !468, atomGroup: 10, atomRank: 1)
!529 = distinct !DIAssignID()
!530 = !DILocation(line: 275, column: 16, scope: !468)
!531 = !DILocation(line: 275, column: 18, scope: !468, atomGroup: 11, atomRank: 1)
!532 = distinct !DIAssignID()
!533 = !DILocation(line: 276, column: 10, scope: !468)
!534 = !DILocation(line: 276, column: 16, scope: !468, atomGroup: 12, atomRank: 1)
!535 = distinct !DIAssignID()
!536 = !DILocation(line: 277, column: 10, scope: !468)
!537 = !DILocation(line: 277, column: 18, scope: !468, atomGroup: 13, atomRank: 1)
!538 = distinct !DIAssignID()
!539 = !DILocation(line: 278, column: 10, scope: !468)
!540 = !DILocation(line: 278, column: 16, scope: !468, atomGroup: 14, atomRank: 1)
!541 = distinct !DIAssignID()
!542 = !DILocation(line: 279, column: 10, scope: !468)
!543 = !DILocation(line: 279, column: 16, scope: !468, atomGroup: 15, atomRank: 1)
!544 = distinct !DIAssignID()
!545 = !DILocation(line: 280, column: 10, scope: !468)
!546 = !DILocation(line: 280, column: 16, scope: !468, atomGroup: 16, atomRank: 1)
!547 = distinct !DIAssignID()
!548 = !DILocation(line: 281, column: 10, scope: !468)
!549 = !DILocation(line: 281, column: 16, scope: !468, atomGroup: 17, atomRank: 1)
!550 = distinct !DIAssignID()
!551 = !DILocation(line: 282, column: 10, scope: !468)
!552 = !DILocation(line: 282, column: 16, scope: !468, atomGroup: 18, atomRank: 1)
!553 = distinct !DIAssignID()
!554 = !DILocation(line: 283, column: 10, scope: !468)
!555 = !DILocation(line: 283, column: 16, scope: !468, atomGroup: 19, atomRank: 1)
!556 = distinct !DIAssignID()
!557 = !DILocation(line: 284, column: 10, scope: !468)
!558 = !DILocation(line: 284, column: 16, scope: !468, atomGroup: 20, atomRank: 1)
!559 = distinct !DIAssignID()
!560 = !DILocation(line: 285, column: 11, scope: !468, atomGroup: 21, atomRank: 1)
!561 = distinct !DIAssignID()
!562 = !DILocation(line: 286, column: 11, scope: !468, atomGroup: 22, atomRank: 3)
!563 = !DILocation(line: 286, column: 11, scope: !468, atomGroup: 22, atomRank: 2)
!564 = !DILocation(line: 287, column: 13, scope: !565, atomGroup: 23, atomRank: 2)
!565 = distinct !DILexicalBlock(scope: !468, file: !44, line: 287, column: 9)
!566 = !DILocation(line: 287, column: 13, scope: !565, atomGroup: 23, atomRank: 1)
!567 = !DILocation(line: 288, column: 23, scope: !568)
!568 = distinct !DILexicalBlock(scope: !565, file: !44, line: 287, column: 19)
!569 = !DILocation(line: 288, column: 23, scope: !568, atomGroup: 24, atomRank: 3)
!570 = !DILocation(line: 288, column: 23, scope: !568, atomGroup: 24, atomRank: 2)
!571 = !DILocation(line: 288, column: 13, scope: !568)
!572 = !DILocation(line: 288, column: 21, scope: !568, atomGroup: 24, atomRank: 1)
!573 = distinct !DIAssignID()
!574 = !DILocation(line: 289, column: 23, scope: !568)
!575 = !DILocation(line: 289, column: 23, scope: !568, atomGroup: 25, atomRank: 3)
!576 = !DILocation(line: 289, column: 23, scope: !568, atomGroup: 25, atomRank: 2)
!577 = !DILocation(line: 289, column: 19, scope: !568)
!578 = !DILocation(line: 289, column: 21, scope: !568, atomGroup: 25, atomRank: 1)
!579 = distinct !DIAssignID()
!580 = !DILocation(line: 290, column: 23, scope: !568)
!581 = !DILocation(line: 290, column: 23, scope: !568, atomGroup: 26, atomRank: 3)
!582 = !DILocation(line: 290, column: 23, scope: !568, atomGroup: 26, atomRank: 2)
!583 = !DILocation(line: 290, column: 19, scope: !568)
!584 = !DILocation(line: 290, column: 21, scope: !568, atomGroup: 26, atomRank: 1)
!585 = distinct !DIAssignID()
!586 = !DILocation(line: 291, column: 23, scope: !568)
!587 = !DILocation(line: 291, column: 23, scope: !568, atomGroup: 27, atomRank: 3)
!588 = !DILocation(line: 291, column: 23, scope: !568, atomGroup: 27, atomRank: 2)
!589 = !DILocation(line: 291, column: 19, scope: !568)
!590 = !DILocation(line: 291, column: 21, scope: !568, atomGroup: 27, atomRank: 1)
!591 = distinct !DIAssignID()
!592 = !DILocation(line: 292, column: 24, scope: !568)
!593 = !DILocation(line: 292, column: 30, scope: !568)
!594 = !DILocation(line: 292, column: 46, scope: !568, atomGroup: 28, atomRank: 2)
!595 = !DILocation(line: 292, column: 13, scope: !568)
!596 = !DILocation(line: 292, column: 19, scope: !568, atomGroup: 28, atomRank: 1)
!597 = distinct !DIAssignID()
!598 = !DILocation(line: 293, column: 24, scope: !568)
!599 = !DILocation(line: 293, column: 30, scope: !568)
!600 = !DILocation(line: 293, column: 46, scope: !568, atomGroup: 29, atomRank: 2)
!601 = !DILocation(line: 293, column: 13, scope: !568)
!602 = !DILocation(line: 293, column: 19, scope: !568, atomGroup: 29, atomRank: 1)
!603 = distinct !DIAssignID()
!604 = !DILocation(line: 294, column: 46, scope: !568, atomGroup: 30, atomRank: 3)
!605 = !DILocation(line: 294, column: 21, scope: !568, atomGroup: 30, atomRank: 2)
!606 = !DILocation(line: 294, column: 13, scope: !568)
!607 = !DILocation(line: 294, column: 19, scope: !568, atomGroup: 30, atomRank: 1)
!608 = distinct !DIAssignID()
!609 = !DILocation(line: 295, column: 16, scope: !610)
!610 = distinct !DILexicalBlock(scope: !568, file: !44, line: 295, column: 13)
!611 = !DILocation(line: 295, column: 22, scope: !610, atomGroup: 31, atomRank: 2)
!612 = !DILocation(line: 295, column: 22, scope: !610, atomGroup: 31, atomRank: 1)
!613 = !DILocation(line: 296, column: 24, scope: !614, atomGroup: 32, atomRank: 2)
!614 = distinct !DILexicalBlock(scope: !610, file: !44, line: 295, column: 28)
!615 = !DILocation(line: 296, column: 22, scope: !614, atomGroup: 32, atomRank: 1)
!616 = !DILocation(line: 297, column: 13, scope: !614)
!617 = !DILocation(line: 298, column: 9, scope: !614)
!618 = !DILocation(line: 300, column: 1, scope: !468)
!619 = !DILocation(line: 300, column: 1, scope: !468, atomGroup: 33, atomRank: 1)
!620 = !DISubprogram(name: "memset", scope: !44, file: !44, line: 20, type: !621, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!621 = !DISubroutineType(types: !622)
!622 = !{!236, !236, !37, !52}
!623 = !DISubprogram(name: "BtlStage_GetFxResC2", scope: !44, file: !44, line: 53, type: !458, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!624 = !DISubprogram(name: "EftSteam_Create", scope: !44, file: !44, line: 86, type: !625, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!625 = !DISubroutineType(types: !626)
!626 = !{!37, !627}
!627 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !472, size: 64)
!628 = !DISubprogram(name: "EftSteam_SetPaused", scope: !44, file: !44, line: 87, type: !629, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!629 = !DISubroutineType(types: !630)
!630 = !{null, !37, !37}
!631 = distinct !DISubprogram(name: "EftWeather_ClipCode", scope: !44, file: !44, line: 305, type: !632, scopeLine: 305, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !635, keyInstructions: true)
!632 = !DISubroutineType(types: !633)
!633 = !{!37, !634}
!634 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!635 = !{!636, !637}
!636 = !DILocalVariable(name: "v", arg: 1, scope: !631, file: !44, line: 305, type: !634)
!637 = !DILocalVariable(name: "code", scope: !631, file: !44, line: 306, type: !37)
!638 = !DILocation(line: 0, scope: !631)
!639 = !DILocation(line: 308, column: 12, scope: !640)
!640 = distinct !DILexicalBlock(scope: !631, file: !44, line: 308, column: 9)
!641 = !DILocation(line: 308, column: 19, scope: !640)
!642 = !DILocation(line: 308, column: 14, scope: !640, atomGroup: 2, atomRank: 2)
!643 = !DILocation(line: 308, column: 14, scope: !640, atomGroup: 2, atomRank: 1)
!644 = !DILocation(line: 311, column: 16, scope: !645)
!645 = distinct !DILexicalBlock(scope: !631, file: !44, line: 311, column: 9)
!646 = !DILocation(line: 311, column: 14, scope: !645, atomGroup: 4, atomRank: 2)
!647 = !DILocation(line: 311, column: 14, scope: !645, atomGroup: 4, atomRank: 1)
!648 = !DILocation(line: 314, column: 12, scope: !649)
!649 = distinct !DILexicalBlock(scope: !631, file: !44, line: 314, column: 9)
!650 = !DILocation(line: 314, column: 14, scope: !649, atomGroup: 6, atomRank: 2)
!651 = !DILocation(line: 314, column: 14, scope: !649, atomGroup: 6, atomRank: 1)
!652 = !DILocation(line: 317, column: 14, scope: !653, atomGroup: 8, atomRank: 2)
!653 = distinct !DILexicalBlock(scope: !631, file: !44, line: 317, column: 9)
!654 = !DILocation(line: 317, column: 14, scope: !653, atomGroup: 8, atomRank: 1)
!655 = !DILocation(line: 320, column: 12, scope: !656)
!656 = distinct !DILexicalBlock(scope: !631, file: !44, line: 320, column: 9)
!657 = !DILocation(line: 320, column: 14, scope: !656, atomGroup: 10, atomRank: 2)
!658 = !DILocation(line: 320, column: 14, scope: !656, atomGroup: 10, atomRank: 1)
!659 = !DILocation(line: 323, column: 14, scope: !660, atomGroup: 12, atomRank: 2)
!660 = distinct !DILexicalBlock(scope: !631, file: !44, line: 323, column: 9)
!661 = !DILocation(line: 323, column: 14, scope: !660, atomGroup: 12, atomRank: 1)
!662 = !DILocation(line: 326, column: 5, scope: !631, atomGroup: 15, atomRank: 1)
!663 = distinct !DISubprogram(name: "EftWeather_Init", scope: !44, file: !44, line: 330, type: !230, scopeLine: 330, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !664, keyInstructions: true)
!664 = !{!665, !666, !667, !678, !682, !683, !686}
!665 = !DILocalVariable(name: "task", arg: 1, scope: !663, file: !44, line: 330, type: !218)
!666 = !DILocalVariable(name: "pack", scope: !663, file: !44, line: 331, type: !40)
!667 = !DILocalVariable(name: "rec", scope: !663, file: !44, line: 332, type: !668)
!668 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !669, size: 32)
!669 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgWeatherRec", file: !5, line: 173, baseType: !670)
!670 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgWeatherRec", file: !5, line: 167, size: 192, elements: !671)
!671 = !{!672, !674, !675, !676, !677}
!672 = !DIDerivedType(tag: DW_TAG_member, name: "wind", scope: !670, file: !5, line: 168, baseType: !673, size: 96)
!673 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 96, elements: !104)
!674 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !670, file: !5, line: 169, baseType: !30, size: 32, offset: 96)
!675 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !670, file: !5, line: 170, baseType: !37, size: 32, offset: 128)
!676 = !DIDerivedType(tag: DW_TAG_member, name: "ptclFlags", scope: !670, file: !5, line: 171, baseType: !198, size: 16, offset: 160)
!677 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !670, file: !5, line: 172, baseType: !198, size: 16, offset: 176)
!678 = !DILocalVariable(name: "__r2l1", scope: !679, file: !44, line: 335, type: !76)
!679 = distinct !DILexicalBlock(scope: !680, file: !44, line: 335, column: 24)
!680 = distinct !DILexicalBlock(scope: !681, file: !44, line: 334, column: 39)
!681 = distinct !DILexicalBlock(scope: !663, file: !44, line: 334, column: 9)
!682 = !DILocalVariable(name: "__r2l2", scope: !679, file: !44, line: 335, type: !37)
!683 = !DILocalVariable(name: "__r2l3", scope: !684, file: !44, line: 348, type: !685)
!684 = distinct !DILexicalBlock(scope: !680, file: !44, line: 348, column: 10)
!685 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 64)
!686 = !DILocalVariable(name: "__r2l4", scope: !684, file: !44, line: 348, type: !687)
!687 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !688, size: 32)
!688 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTexTbl", file: !5, line: 141, baseType: !689)
!689 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTexTbl", file: !5, line: 137, size: 4160, elements: !690)
!690 = !{!691, !723, !724}
!691 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !689, file: !5, line: 138, baseType: !692, size: 4096)
!692 = !DICompositeType(tag: DW_TAG_array_type, baseType: !693, size: 4096, elements: !72)
!693 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTexEntry", file: !5, line: 135, baseType: !694)
!694 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTexEntry", file: !5, line: 131, size: 128, elements: !695)
!695 = !{!696, !697, !722}
!696 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !694, file: !5, line: 132, baseType: !75, size: 64)
!697 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !694, file: !5, line: 133, baseType: !698, size: 32, offset: 64)
!698 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !699, size: 32)
!699 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTexDef", file: !5, line: 303, size: 512, elements: !700)
!700 = !{!701, !705}
!701 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !699, file: !5, line: 304, baseType: !702, size: 480)
!702 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 480, elements: !703)
!703 = !{!704}
!704 = !DISubrange(count: 60)
!705 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !699, file: !5, line: 305, baseType: !706, size: 32, offset: 480)
!706 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !707, size: 32)
!707 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTexData", file: !5, line: 301, baseType: !708)
!708 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTexData", file: !5, line: 298, size: 8960, elements: !709)
!709 = !{!710, !714}
!710 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !708, file: !5, line: 299, baseType: !711, size: 768)
!711 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 768, elements: !712)
!712 = !{!713}
!713 = !DISubrange(count: 96)
!714 = !DIDerivedType(tag: DW_TAG_member, name: "clut", scope: !708, file: !5, line: 300, baseType: !715, size: 8192, offset: 768)
!715 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSurfClut", file: !5, line: 289, baseType: !716)
!716 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSurfClut", file: !5, line: 287, size: 8192, elements: !717)
!717 = !{!718}
!718 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !716, file: !5, line: 288, baseType: !719, size: 8192)
!719 = !DICompositeType(tag: DW_TAG_array_type, baseType: !52, size: 8192, elements: !720)
!720 = !{!721}
!721 = !DISubrange(count: 256)
!722 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !694, file: !5, line: 134, baseType: !37, size: 32, offset: 96)
!723 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !689, file: !5, line: 139, baseType: !37, size: 32, offset: 4096)
!724 = !DIDerivedType(tag: DW_TAG_member, name: "unk204", scope: !689, file: !5, line: 140, baseType: !37, size: 32, offset: 4128)
!725 = !DILocation(line: 0, scope: !663)
!726 = !DILocation(line: 331, column: 56, scope: !663, atomGroup: 1, atomRank: 3)
!727 = !DILocation(line: 331, column: 33, scope: !663, atomGroup: 1, atomRank: 2)
!728 = !DILocation(line: 332, column: 42, scope: !663, atomGroup: 2, atomRank: 3)
!729 = !DILocation(line: 332, column: 42, scope: !663, atomGroup: 2, atomRank: 2)
!730 = !DILocation(line: 334, column: 13, scope: !681, atomGroup: 3, atomRank: 2)
!731 = !DILocation(line: 334, column: 18, scope: !681, atomGroup: 3, atomRank: 1)
!732 = !DILocation(line: 334, column: 27, scope: !681)
!733 = !DILocation(line: 334, column: 33, scope: !681)
!734 = !DILocation(line: 334, column: 33, scope: !681, atomGroup: 4, atomRank: 2)
!735 = !DILocation(line: 334, column: 18, scope: !681, atomGroup: 4, atomRank: 1)
!736 = !DILocation(line: 0, scope: !679)
!737 = !DILocation(line: 335, column: 91, scope: !679, atomGroup: 7, atomRank: 2)
!738 = !DILocation(line: 335, column: 114, scope: !679, atomGroup: 5, atomRank: 2)
!739 = !DILocation(line: 335, column: 23, scope: !680, atomGroup: 5, atomRank: 2)
!740 = !DILocation(line: 335, column: 21, scope: !680, atomGroup: 5, atomRank: 1)
!741 = !DILocation(line: 336, column: 9, scope: !680)
!742 = !DILocation(line: 337, column: 9, scope: !680)
!743 = !DILocation(line: 337, column: 22, scope: !680)
!744 = !DILocation(line: 337, column: 28, scope: !680, atomGroup: 8, atomRank: 1)
!745 = !DILocation(line: 338, column: 9, scope: !680)
!746 = !DILocation(line: 338, column: 22, scope: !680)
!747 = !DILocation(line: 338, column: 31, scope: !680, atomGroup: 9, atomRank: 1)
!748 = !DILocation(line: 339, column: 9, scope: !680)
!749 = !DILocation(line: 339, column: 31, scope: !680, atomGroup: 10, atomRank: 1)
!750 = !DILocation(line: 340, column: 9, scope: !680)
!751 = !DILocation(line: 340, column: 31, scope: !680, atomGroup: 11, atomRank: 1)
!752 = !DILocation(line: 341, column: 9, scope: !680)
!753 = !DILocation(line: 341, column: 31, scope: !680, atomGroup: 12, atomRank: 1)
!754 = !DILocation(line: 342, column: 34, scope: !680)
!755 = !DILocation(line: 342, column: 34, scope: !680, atomGroup: 13, atomRank: 2)
!756 = !DILocation(line: 342, column: 9, scope: !680)
!757 = !DILocation(line: 342, column: 22, scope: !680)
!758 = !DILocation(line: 342, column: 27, scope: !680, atomGroup: 13, atomRank: 1)
!759 = !DILocation(line: 343, column: 35, scope: !680)
!760 = !DILocation(line: 343, column: 35, scope: !680, atomGroup: 14, atomRank: 3)
!761 = !DILocation(line: 343, column: 30, scope: !680, atomGroup: 14, atomRank: 2)
!762 = !DILocation(line: 343, column: 9, scope: !680)
!763 = !DILocation(line: 343, column: 22, scope: !680)
!764 = !DILocation(line: 343, column: 28, scope: !680, atomGroup: 14, atomRank: 1)
!765 = !DILocation(line: 344, column: 31, scope: !680, atomGroup: 15, atomRank: 2)
!766 = !DILocation(line: 344, column: 9, scope: !680)
!767 = !DILocation(line: 344, column: 22, scope: !680)
!768 = !DILocation(line: 344, column: 29, scope: !680, atomGroup: 15, atomRank: 1)
!769 = !DILocation(line: 345, column: 31, scope: !680)
!770 = !DILocation(line: 345, column: 31, scope: !680, atomGroup: 16, atomRank: 2)
!771 = !DILocation(line: 345, column: 9, scope: !680)
!772 = !DILocation(line: 345, column: 27, scope: !680)
!773 = !DILocation(line: 345, column: 29, scope: !680, atomGroup: 16, atomRank: 1)
!774 = !DILocation(line: 346, column: 31, scope: !680)
!775 = !DILocation(line: 346, column: 31, scope: !680, atomGroup: 17, atomRank: 2)
!776 = !DILocation(line: 346, column: 9, scope: !680)
!777 = !DILocation(line: 346, column: 27, scope: !680)
!778 = !DILocation(line: 346, column: 29, scope: !680, atomGroup: 17, atomRank: 1)
!779 = !DILocation(line: 347, column: 35, scope: !680)
!780 = !DILocation(line: 347, column: 35, scope: !680, atomGroup: 18, atomRank: 3)
!781 = !DILocation(line: 347, column: 30, scope: !680, atomGroup: 18, atomRank: 2)
!782 = !DILocation(line: 347, column: 9, scope: !680)
!783 = !DILocation(line: 347, column: 22, scope: !680)
!784 = !DILocation(line: 347, column: 28, scope: !680, atomGroup: 18, atomRank: 1)
!785 = !DILocation(line: 348, column: 56, scope: !684)
!786 = !DILocation(line: 348, column: 34, scope: !684, atomGroup: 19, atomRank: 2)
!787 = !DILocation(line: 0, scope: !684)
!788 = !DILocation(line: 348, column: 92, scope: !684)
!789 = !DILocation(line: 348, column: 105, scope: !684, atomGroup: 20, atomRank: 2)
!790 = !DILocation(line: 348, column: 128, scope: !684)
!791 = !DILocation(line: 348, column: 111, scope: !684)
!792 = !DILocation(line: 349, column: 29, scope: !680, atomGroup: 21, atomRank: 3)
!793 = !DILocation(line: 349, column: 29, scope: !680, atomGroup: 21, atomRank: 2)
!794 = !DILocation(line: 349, column: 9, scope: !680)
!795 = !DILocation(line: 349, column: 27, scope: !680, atomGroup: 21, atomRank: 1)
!796 = !DILocation(line: 350, column: 9, scope: !680)
!797 = !DILocation(line: 350, column: 22, scope: !680)
!798 = !DILocation(line: 350, column: 30, scope: !680, atomGroup: 22, atomRank: 1)
!799 = !DILocation(line: 351, column: 29, scope: !680)
!800 = !DILocation(line: 351, column: 42, scope: !680)
!801 = !DILocation(line: 351, column: 9, scope: !680)
!802 = !DILocation(line: 352, column: 5, scope: !680)
!803 = !DILocation(line: 353, column: 1, scope: !663, atomGroup: 23, atomRank: 1)
!804 = !DISubprogram(name: "BtlScene_GetStageData", scope: !805, file: !805, line: 141, type: !462, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!805 = !DIFile(filename: "include/battle/btl_scene.h", directory: "/tmp/bt3")
!806 = !DISubprogram(name: "BtlStage_GetList60", scope: !44, file: !44, line: 55, type: !807, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!807 = !DISubroutineType(types: !808)
!808 = !{!809}
!809 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !669, size: 64)
!810 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !811, file: !811, line: 49, type: !462, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!811 = !DIFile(filename: "include/battle/btl_pool.h", directory: "/tmp/bt3")
!812 = !DISubprogram(name: "BtlPool_Alloc", scope: !811, file: !811, line: 45, type: !813, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!813 = !DISubroutineType(types: !814)
!814 = !{!236, !37, !37}
!815 = !DISubprogram(name: "BtlScene_GetPackEntry", scope: !805, file: !805, line: 137, type: !816, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!816 = !DISubroutineType(types: !817)
!817 = !{!685, !685, !37}
!818 = !DISubprogram(name: "EftTexSet_Load32", scope: !44, file: !44, line: 63, type: !819, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!819 = !DISubroutineType(types: !820)
!820 = !{null, !821, !685}
!821 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !688, size: 64)
!822 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !44, file: !44, line: 45, type: !823, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!823 = !DISubroutineType(types: !824)
!824 = !{!236, !236, !37, !37}
!825 = !DISubprogram(name: "BtlTaskList_AddTail", scope: !44, file: !44, line: 46, type: !826, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!826 = !DISubroutineType(types: !827)
!827 = !{!236, !236, !236, !236}
!828 = distinct !DISubprogram(name: "EftWeather_Term", scope: !44, file: !44, line: 356, type: !829, scopeLine: 356, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !831, keyInstructions: true)
!829 = !DISubroutineType(types: !830)
!830 = !{null}
!831 = !{!832, !864}
!832 = !DILocalVariable(name: "__r2l5", scope: !833, file: !44, line: 358, type: !836)
!833 = distinct !DILexicalBlock(scope: !834, file: !44, line: 358, column: 10)
!834 = distinct !DILexicalBlock(scope: !835, file: !44, line: 357, column: 27)
!835 = distinct !DILexicalBlock(scope: !828, file: !44, line: 357, column: 9)
!836 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !837, size: 32)
!837 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftWeather", file: !5, line: 164, baseType: !838)
!838 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftWeather", file: !5, line: 149, size: 5632, elements: !839)
!839 = !{!840, !841, !842, !843, !844, !845, !846, !854, !858, !859, !860, !861, !862, !863}
!840 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !838, file: !5, line: 150, baseType: !246, size: 32)
!841 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !838, file: !5, line: 151, baseType: !37, size: 32, offset: 32)
!842 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !838, file: !5, line: 152, baseType: !688, size: 4160, offset: 64)
!843 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !838, file: !5, line: 153, baseType: !122, size: 128, offset: 4224)
!844 = !DIDerivedType(tag: DW_TAG_member, name: "wind", scope: !838, file: !5, line: 154, baseType: !16, size: 128, offset: 4352)
!845 = !DIDerivedType(tag: DW_TAG_member, name: "windNow", scope: !838, file: !5, line: 155, baseType: !16, size: 128, offset: 4480)
!846 = !DIDerivedType(tag: DW_TAG_member, name: "view", scope: !838, file: !5, line: 156, baseType: !847, size: 320, offset: 4608)
!847 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftWeatherView", file: !5, line: 147, baseType: !848)
!848 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftWeatherView", file: !5, line: 144, size: 320, elements: !849)
!849 = !{!850, !852}
!850 = !DIDerivedType(tag: DW_TAG_member, name: "camPos", scope: !848, file: !5, line: 145, baseType: !851, size: 256)
!851 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 256, elements: !205)
!852 = !DIDerivedType(tag: DW_TAG_member, name: "moveCnt", scope: !848, file: !5, line: 146, baseType: !853, size: 64, offset: 256)
!853 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 64, elements: !205)
!854 = !DIDerivedType(tag: DW_TAG_member, name: "unk268", scope: !838, file: !5, line: 157, baseType: !855, size: 448, offset: 4928)
!855 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 448, elements: !856)
!856 = !{!857}
!857 = !DISubrange(count: 56)
!858 = !DIDerivedType(tag: DW_TAG_member, name: "angle", scope: !838, file: !5, line: 158, baseType: !37, size: 32, offset: 5376)
!859 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !838, file: !5, line: 159, baseType: !37, size: 32, offset: 5408)
!860 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !838, file: !5, line: 160, baseType: !37, size: 32, offset: 5440)
!861 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !838, file: !5, line: 161, baseType: !30, size: 32, offset: 5472)
!862 = !DIDerivedType(tag: DW_TAG_member, name: "enabled", scope: !838, file: !5, line: 162, baseType: !37, size: 32, offset: 5504)
!863 = !DIDerivedType(tag: DW_TAG_member, name: "unk2B4", scope: !838, file: !5, line: 163, baseType: !113, size: 96, offset: 5536)
!864 = !DILocalVariable(name: "__r2l6", scope: !833, file: !44, line: 358, type: !37)
!865 = !DILocation(line: 357, column: 9, scope: !835)
!866 = !DILocation(line: 357, column: 21, scope: !835, atomGroup: 1, atomRank: 2)
!867 = !DILocation(line: 357, column: 21, scope: !835, atomGroup: 1, atomRank: 1)
!868 = !DILocation(line: 0, scope: !833)
!869 = !DILocation(line: 358, column: 70, scope: !833, atomGroup: 3, atomRank: 2)
!870 = !DILocation(line: 358, column: 114, scope: !833)
!871 = !DILocation(line: 358, column: 93, scope: !833)
!872 = !DILocation(line: 359, column: 21, scope: !834, atomGroup: 4, atomRank: 1)
!873 = !DILocation(line: 360, column: 5, scope: !834)
!874 = !DILocation(line: 361, column: 1, scope: !828, atomGroup: 5, atomRank: 1)
!875 = !DISubprogram(name: "BtlPool_Free", scope: !811, file: !811, line: 46, type: !876, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!876 = !DISubroutineType(types: !877)
!877 = !{null, !37, !236}
!878 = distinct !DISubprogram(name: "EftWeather_Update", scope: !44, file: !44, line: 364, type: !829, scopeLine: 364, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !879, keyInstructions: true)
!879 = !{!880}
!880 = !DILocalVariable(name: "angle", scope: !878, file: !44, line: 365, type: !30)
!881 = !DILocation(line: 367, column: 9, scope: !882)
!882 = distinct !DILexicalBlock(scope: !878, file: !44, line: 367, column: 9)
!883 = !DILocation(line: 367, column: 21, scope: !882, atomGroup: 1, atomRank: 2)
!884 = !DILocation(line: 367, column: 21, scope: !882, atomGroup: 1, atomRank: 1)
!885 = !DILocation(line: 368, column: 35, scope: !886)
!886 = distinct !DILexicalBlock(scope: !882, file: !44, line: 367, column: 27)
!887 = !DILocation(line: 368, column: 17, scope: !886)
!888 = !DILocation(line: 368, column: 41, scope: !886)
!889 = !DILocation(line: 368, column: 57, scope: !886, atomGroup: 2, atomRank: 2)
!890 = !DILocation(line: 0, scope: !878)
!891 = !DILocation(line: 369, column: 33, scope: !886)
!892 = !DILocation(line: 369, column: 19, scope: !886)
!893 = !DILocation(line: 369, column: 56, scope: !886)
!894 = !DILocation(line: 369, column: 42, scope: !886)
!895 = !DILocation(line: 369, column: 9, scope: !886)
!896 = !DILocation(line: 370, column: 35, scope: !886)
!897 = !DILocation(line: 370, column: 52, scope: !886)
!898 = !DILocation(line: 370, column: 9, scope: !886)
!899 = !DILocation(line: 370, column: 22, scope: !886)
!900 = !DILocation(line: 370, column: 32, scope: !886)
!901 = !DILocation(line: 370, column: 32, scope: !886, atomGroup: 3, atomRank: 2)
!902 = !DILocation(line: 370, column: 32, scope: !886, atomGroup: 3, atomRank: 1)
!903 = !DILocation(line: 371, column: 35, scope: !886)
!904 = !DILocation(line: 371, column: 52, scope: !886)
!905 = !DILocation(line: 371, column: 9, scope: !886)
!906 = !DILocation(line: 371, column: 30, scope: !886)
!907 = !DILocation(line: 371, column: 32, scope: !886)
!908 = !DILocation(line: 371, column: 32, scope: !886, atomGroup: 4, atomRank: 2)
!909 = !DILocation(line: 371, column: 32, scope: !886, atomGroup: 4, atomRank: 1)
!910 = !DILocation(line: 372, column: 31, scope: !886)
!911 = !DILocation(line: 372, column: 44, scope: !886)
!912 = !DILocation(line: 372, column: 53, scope: !886)
!913 = !DILocation(line: 372, column: 65, scope: !886)
!914 = !DILocation(line: 372, column: 50, scope: !886)
!915 = !DILocation(line: 372, column: 71, scope: !886, atomGroup: 5, atomRank: 2)
!916 = !DILocation(line: 372, column: 9, scope: !886)
!917 = !DILocation(line: 372, column: 22, scope: !886)
!918 = !DILocation(line: 372, column: 28, scope: !886, atomGroup: 5, atomRank: 1)
!919 = !DILocation(line: 373, column: 5, scope: !886)
!920 = !DILocation(line: 374, column: 1, scope: !878, atomGroup: 6, atomRank: 1)
!921 = !DISubprogram(name: "Vec4_Copy", scope: !44, file: !44, line: 26, type: !922, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!922 = !DISubroutineType(types: !923)
!923 = !{null, !634, !634}
!924 = !DISubprogram(name: "Port_sinf", scope: !44, file: !44, line: 22, type: !925, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!925 = !DISubroutineType(types: !926)
!926 = !{!21, !30}
!927 = distinct !DISubprogram(name: "EftWeatherPtcl_Init", scope: !44, file: !44, line: 377, type: !230, scopeLine: 377, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !928, keyInstructions: true)
!928 = !{!929}
!929 = !DILocalVariable(name: "task", arg: 1, scope: !927, file: !44, line: 377, type: !218)
!930 = !DILocation(line: 0, scope: !927)
!931 = !DILocation(line: 378, column: 5, scope: !927)
!932 = !DILocation(line: 379, column: 1, scope: !927, atomGroup: 1, atomRank: 1)
!933 = distinct !DISubprogram(name: "EftWeatherPtcl_Reset", scope: !44, file: !44, line: 588, type: !230, scopeLine: 588, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !934, keyInstructions: true)
!934 = !{!935, !936, !947}
!935 = !DILocalVariable(name: "task", arg: 1, scope: !933, file: !44, line: 588, type: !218)
!936 = !DILocalVariable(name: "p", scope: !933, file: !44, line: 589, type: !937)
!937 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !938, size: 32)
!938 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftWeatherPtcl", file: !5, line: 128, baseType: !939)
!939 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftWeatherPtcl", file: !5, line: 121, size: 512, elements: !940)
!940 = !{!941, !942, !943, !944, !945, !946}
!941 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !939, file: !5, line: 122, baseType: !16, size: 128)
!942 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !939, file: !5, line: 123, baseType: !16, size: 128, offset: 128)
!943 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !939, file: !5, line: 124, baseType: !16, size: 128, offset: 256)
!944 = !DIDerivedType(tag: DW_TAG_member, name: "wrap", scope: !939, file: !5, line: 125, baseType: !37, size: 32, offset: 384)
!945 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !939, file: !5, line: 126, baseType: !37, size: 32, offset: 416)
!946 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !939, file: !5, line: 127, baseType: !853, size: 64, offset: 448)
!947 = !DILocalVariable(name: "i", scope: !933, file: !44, line: 590, type: !37)
!948 = !DILocation(line: 0, scope: !933)
!949 = !DILocation(line: 589, column: 47, scope: !933)
!950 = !DILocation(line: 589, column: 47, scope: !933, atomGroup: 1, atomRank: 2)
!951 = !DILocation(line: 592, column: 5, scope: !933, atomGroup: 104, atomRank: 1)
!952 = !DILocation(line: 593, column: 27, scope: !953)
!953 = distinct !DILexicalBlock(scope: !954, file: !44, line: 592, column: 35)
!954 = distinct !DILexicalBlock(scope: !933, file: !44, line: 592, column: 5)
!955 = !DILocation(line: 593, column: 39, scope: !953)
!956 = !DILocation(line: 593, column: 48, scope: !953)
!957 = !DILocation(line: 593, column: 20, scope: !953)
!958 = !DILocation(line: 593, column: 57, scope: !953, atomGroup: 5, atomRank: 2)
!959 = !DILocation(line: 593, column: 18, scope: !953, atomGroup: 5, atomRank: 1)
!960 = !DILocation(line: 594, column: 27, scope: !953)
!961 = !DILocation(line: 594, column: 39, scope: !953)
!962 = !DILocation(line: 594, column: 48, scope: !953)
!963 = !DILocation(line: 594, column: 20, scope: !953)
!964 = !DILocation(line: 594, column: 57, scope: !953, atomGroup: 6, atomRank: 2)
!965 = !DILocation(line: 594, column: 16, scope: !953)
!966 = !DILocation(line: 594, column: 18, scope: !953, atomGroup: 6, atomRank: 1)
!967 = !DILocation(line: 595, column: 27, scope: !953)
!968 = !DILocation(line: 595, column: 39, scope: !953)
!969 = !DILocation(line: 595, column: 48, scope: !953)
!970 = !DILocation(line: 595, column: 20, scope: !953)
!971 = !DILocation(line: 595, column: 57, scope: !953, atomGroup: 7, atomRank: 2)
!972 = !DILocation(line: 595, column: 16, scope: !953)
!973 = !DILocation(line: 595, column: 18, scope: !953, atomGroup: 7, atomRank: 1)
!974 = !DILocation(line: 596, column: 16, scope: !953)
!975 = !DILocation(line: 596, column: 18, scope: !953, atomGroup: 8, atomRank: 1)
!976 = !DILocation(line: 597, column: 12, scope: !953)
!977 = !DILocation(line: 597, column: 18, scope: !953, atomGroup: 9, atomRank: 1)
!978 = !DILocation(line: 598, column: 16, scope: !953)
!979 = !DILocation(line: 598, column: 18, scope: !953, atomGroup: 10, atomRank: 1)
!980 = !DILocation(line: 599, column: 16, scope: !953)
!981 = !DILocation(line: 599, column: 18, scope: !953, atomGroup: 11, atomRank: 1)
!982 = !DILocation(line: 600, column: 16, scope: !953)
!983 = !DILocation(line: 600, column: 18, scope: !953, atomGroup: 12, atomRank: 1)
!984 = !DILocation(line: 601, column: 22, scope: !953)
!985 = !DILocation(line: 601, column: 18, scope: !953)
!986 = !DILocation(line: 601, column: 9, scope: !953)
!987 = !DILocation(line: 602, column: 12, scope: !953)
!988 = !DILocation(line: 602, column: 17, scope: !953, atomGroup: 13, atomRank: 1)
!989 = !DILocation(line: 603, column: 18, scope: !953)
!990 = !DILocation(line: 603, column: 32, scope: !953)
!991 = !DILocation(line: 603, column: 49, scope: !953)
!992 = !DILocation(line: 603, column: 30, scope: !953, atomGroup: 14, atomRank: 2)
!993 = !DILocation(line: 603, column: 12, scope: !953)
!994 = !DILocation(line: 603, column: 16, scope: !953, atomGroup: 14, atomRank: 1)
!995 = !DILocation(line: 604, column: 10, scope: !953, atomGroup: 15, atomRank: 2)
!996 = !DILocation(line: 592, column: 31, scope: !954, atomGroup: 16, atomRank: 2)
!997 = !DILocation(line: 592, column: 24, scope: !954, atomGroup: 3, atomRank: 1)
!998 = !DILocation(line: 592, column: 5, scope: !933, atomGroup: 4, atomRank: 1)
!999 = distinct !{!999, !1000, !1001}
!1000 = !DILocation(line: 592, column: 5, scope: !933)
!1001 = !DILocation(line: 605, column: 5, scope: !933)
!1002 = !DILocation(line: 606, column: 5, scope: !933)
!1003 = !DILocation(line: 606, column: 18, scope: !933)
!1004 = !DILocation(line: 606, column: 26, scope: !933, atomGroup: 18, atomRank: 1)
!1005 = !DILocation(line: 607, column: 1, scope: !933, atomGroup: 19, atomRank: 1)
!1006 = distinct !DISubprogram(name: "EftWeatherPtcl_Term", scope: !44, file: !44, line: 382, type: !829, scopeLine: 382, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1007 = !DILocation(line: 383, column: 1, scope: !1006, atomGroup: 1, atomRank: 1)
!1008 = distinct !DISubprogram(name: "EftWeather_Move", scope: !44, file: !44, line: 408, type: !1009, scopeLine: 408, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1013, keyInstructions: true)
!1009 = !DISubroutineType(types: !1010)
!1010 = !{null, !1011, !1012, !37}
!1011 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !938, size: 64)
!1012 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !847, size: 64)
!1013 = !{!1014, !1015, !1016, !1017, !1018, !1019, !1020, !1021, !1022, !1023, !1024, !1025, !1026, !1027, !1028, !1029, !1030, !1031, !1032, !1035, !1038, !1041, !1042, !1043, !1044, !1045}
!1014 = !DILocalVariable(name: "p", arg: 1, scope: !1008, file: !44, line: 408, type: !1011)
!1015 = !DILocalVariable(name: "view", arg: 2, scope: !1008, file: !44, line: 408, type: !1012)
!1016 = !DILocalVariable(name: "count", arg: 3, scope: !1008, file: !44, line: 408, type: !37)
!1017 = !DILocalVariable(name: "offs", scope: !1008, file: !44, line: 409, type: !16)
!1018 = !DILocalVariable(name: "pos", scope: !1008, file: !44, line: 410, type: !16)
!1019 = !DILocalVariable(name: "cam", scope: !1008, file: !44, line: 411, type: !16)
!1020 = !DILocalVariable(name: "m", scope: !1008, file: !44, line: 412, type: !132)
!1021 = !DILocalVariable(name: "inv", scope: !1008, file: !44, line: 413, type: !132)
!1022 = !DILocalVariable(name: "tint", scope: !1008, file: !44, line: 414, type: !122)
!1023 = !DILocalVariable(name: "second", scope: !1008, file: !44, line: 415, type: !37)
!1024 = !DILocalVariable(name: "moving", scope: !1008, file: !44, line: 416, type: !37)
!1025 = !DILocalVariable(name: "flags", scope: !1008, file: !44, line: 417, type: !37)
!1026 = !DILocalVariable(name: "size", scope: !1008, file: !44, line: 418, type: !30)
!1027 = !DILocalVariable(name: "a", scope: !1008, file: !44, line: 419, type: !30)
!1028 = !DILocalVariable(name: "y", scope: !1008, file: !44, line: 420, type: !30)
!1029 = !DILocalVariable(name: "code", scope: !1008, file: !44, line: 421, type: !37)
!1030 = !DILocalVariable(name: "n", scope: !1008, file: !44, line: 422, type: !37)
!1031 = !DILocalVariable(name: "i", scope: !1008, file: !44, line: 423, type: !37)
!1032 = !DILocalVariable(name: "q", scope: !1033, file: !44, line: 438, type: !41)
!1033 = distinct !DILexicalBlock(scope: !1034, file: !44, line: 437, column: 33)
!1034 = distinct !DILexicalBlock(scope: !1008, file: !44, line: 437, column: 5)
!1035 = !DILocalVariable(name: "wrap", scope: !1036, file: !44, line: 470, type: !30)
!1036 = distinct !DILexicalBlock(scope: !1037, file: !44, line: 469, column: 24)
!1037 = distinct !DILexicalBlock(scope: !1033, file: !44, line: 469, column: 13)
!1038 = !DILocalVariable(name: "r", scope: !1039, file: !44, line: 543, type: !37)
!1039 = distinct !DILexicalBlock(scope: !1040, file: !44, line: 542, column: 30)
!1040 = distinct !DILexicalBlock(scope: !1033, file: !44, line: 542, column: 13)
!1041 = !DILocalVariable(name: "g", scope: !1039, file: !44, line: 544, type: !37)
!1042 = !DILocalVariable(name: "b", scope: !1039, file: !44, line: 545, type: !37)
!1043 = !DILocalVariable(name: "max", scope: !1039, file: !44, line: 546, type: !30)
!1044 = !DILocalVariable(name: "rec", scope: !1039, file: !44, line: 547, type: !117)
!1045 = !DILocalVariable(name: "k", scope: !1039, file: !44, line: 548, type: !30)
!1046 = distinct !DIAssignID()
!1047 = !DILocation(line: 0, scope: !1008)
!1048 = distinct !DIAssignID()
!1049 = distinct !DIAssignID()
!1050 = distinct !DIAssignID()
!1051 = distinct !DIAssignID()
!1052 = distinct !DIAssignID()
!1053 = !DILocation(line: 409, column: 5, scope: !1008)
!1054 = !DILocation(line: 410, column: 5, scope: !1008)
!1055 = !DILocation(line: 411, column: 5, scope: !1008)
!1056 = !DILocation(line: 412, column: 5, scope: !1008)
!1057 = !DILocation(line: 413, column: 5, scope: !1008)
!1058 = !DILocation(line: 414, column: 5, scope: !1008)
!1059 = !DILocation(line: 415, column: 18, scope: !1008, atomGroup: 1, atomRank: 2)
!1060 = !DILocation(line: 425, column: 13, scope: !1008)
!1061 = !DILocation(line: 425, column: 26, scope: !1008)
!1062 = !DILocation(line: 425, column: 26, scope: !1008, atomGroup: 3, atomRank: 2)
!1063 = !DILocation(line: 426, column: 25, scope: !1008)
!1064 = !DILocation(line: 426, column: 25, scope: !1008, atomGroup: 4, atomRank: 2)
!1065 = !DILocation(line: 427, column: 5, scope: !1008)
!1066 = !DILocation(line: 428, column: 5, scope: !1008)
!1067 = !DILocation(line: 429, column: 9, scope: !1068)
!1068 = distinct !DILexicalBlock(scope: !1008, file: !44, line: 429, column: 9)
!1069 = !DILocation(line: 429, column: 21, scope: !1068, atomGroup: 5, atomRank: 2)
!1070 = !DILocation(line: 429, column: 21, scope: !1068, atomGroup: 5, atomRank: 1)
!1071 = !DILocation(line: 430, column: 36, scope: !1072)
!1072 = distinct !DILexicalBlock(scope: !1068, file: !44, line: 429, column: 27)
!1073 = !DILocation(line: 430, column: 22, scope: !1072)
!1074 = !DILocation(line: 430, column: 9, scope: !1072)
!1075 = !DILocation(line: 431, column: 9, scope: !1072)
!1076 = !DILocation(line: 432, column: 5, scope: !1072)
!1077 = !DILocation(line: 433, column: 45, scope: !1008)
!1078 = !DILocation(line: 433, column: 5, scope: !1008)
!1079 = !DILocalVariable(name: "cam", arg: 1, scope: !1080, file: !44, line: 387, type: !634)
!1080 = distinct !DISubprogram(name: "EftWeather_TrackCam", scope: !44, file: !44, line: 387, type: !1081, scopeLine: 387, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1083, keyInstructions: true)
!1081 = !DISubroutineType(types: !1082)
!1082 = !{null, !634, !1012, !37, !685}
!1083 = !{!1079, !1084, !1085, !1086, !1087}
!1084 = !DILocalVariable(name: "view", arg: 2, scope: !1080, file: !44, line: 387, type: !1012)
!1085 = !DILocalVariable(name: "second", arg: 3, scope: !1080, file: !44, line: 387, type: !37)
!1086 = !DILocalVariable(name: "moving", arg: 4, scope: !1080, file: !44, line: 387, type: !685)
!1087 = !DILocalVariable(name: "dist", scope: !1080, file: !44, line: 388, type: !30)
!1088 = !DILocation(line: 0, scope: !1080, inlinedAt: !1089)
!1089 = distinct !DILocation(line: 434, column: 5, scope: !1008)
!1090 = !DILocation(line: 388, column: 32, scope: !1080, inlinedAt: !1089)
!1091 = !DILocation(line: 388, column: 16, scope: !1080, inlinedAt: !1089, atomGroup: 1, atomRank: 2)
!1092 = !DILocation(line: 390, column: 14, scope: !1093, inlinedAt: !1089, atomGroup: 2, atomRank: 2)
!1093 = distinct !DILexicalBlock(scope: !1080, file: !44, line: 390, column: 9)
!1094 = !DILocation(line: 390, column: 14, scope: !1093, inlinedAt: !1089, atomGroup: 2, atomRank: 1)
!1095 = !DILocation(line: 392, column: 15, scope: !1096, inlinedAt: !1089)
!1096 = distinct !DILexicalBlock(scope: !1093, file: !44, line: 390, column: 31)
!1097 = !DILocation(line: 392, column: 9, scope: !1096, inlinedAt: !1089)
!1098 = !DILocation(line: 392, column: 31, scope: !1096, inlinedAt: !1089, atomGroup: 4, atomRank: 1)
!1099 = !DILocation(line: 393, column: 5, scope: !1096, inlinedAt: !1089)
!1100 = !DILocation(line: 393, column: 21, scope: !1101, inlinedAt: !1089, atomGroup: 5, atomRank: 2)
!1101 = distinct !DILexicalBlock(scope: !1093, file: !44, line: 393, column: 16)
!1102 = !DILocation(line: 0, scope: !1101, inlinedAt: !1089)
!1103 = !DILocation(line: 393, column: 21, scope: !1101, inlinedAt: !1089, atomGroup: 5, atomRank: 1)
!1104 = !DILocation(line: 395, column: 35, scope: !1105, inlinedAt: !1089, atomGroup: 7, atomRank: 2)
!1105 = distinct !DILexicalBlock(scope: !1106, file: !44, line: 395, column: 13)
!1106 = distinct !DILexicalBlock(scope: !1101, file: !44, line: 393, column: 38)
!1107 = !DILocation(line: 395, column: 35, scope: !1105, inlinedAt: !1089, atomGroup: 7, atomRank: 1)
!1108 = !DILocation(line: 396, column: 34, scope: !1109, inlinedAt: !1089, atomGroup: 8, atomRank: 2)
!1109 = distinct !DILexicalBlock(scope: !1105, file: !44, line: 395, column: 41)
!1110 = !DILocation(line: 396, column: 34, scope: !1109, inlinedAt: !1089, atomGroup: 8, atomRank: 1)
!1111 = !DILocation(line: 397, column: 9, scope: !1109, inlinedAt: !1089)
!1112 = !DILocation(line: 398, column: 38, scope: !1113, inlinedAt: !1089, atomGroup: 9, atomRank: 2)
!1113 = distinct !DILexicalBlock(scope: !1101, file: !44, line: 398, column: 16)
!1114 = !DILocation(line: 398, column: 38, scope: !1113, inlinedAt: !1089, atomGroup: 9, atomRank: 1)
!1115 = !DILocation(line: 399, column: 30, scope: !1116, inlinedAt: !1089, atomGroup: 10, atomRank: 2)
!1116 = distinct !DILexicalBlock(scope: !1113, file: !44, line: 398, column: 44)
!1117 = !DILocation(line: 399, column: 30, scope: !1116, inlinedAt: !1089, atomGroup: 10, atomRank: 1)
!1118 = !DILocation(line: 401, column: 5, scope: !1116, inlinedAt: !1089)
!1119 = !DILocation(line: 435, column: 5, scope: !1008)
!1120 = !DILocation(line: 436, column: 38, scope: !1008)
!1121 = !DILocation(line: 436, column: 5, scope: !1008)
!1122 = !DILocation(line: 437, column: 19, scope: !1034, atomGroup: 105, atomRank: 1)
!1123 = !DILocation(line: 437, column: 5, scope: !1008, atomGroup: 106, atomRank: 1)
!1124 = !DILocation(line: 440, column: 28, scope: !1033)
!1125 = !DILocation(line: 440, column: 40, scope: !1033)
!1126 = !DILocation(line: 440, column: 49, scope: !1033)
!1127 = !DILocation(line: 440, column: 21, scope: !1033)
!1128 = !DILocation(line: 440, column: 57, scope: !1033)
!1129 = !DILocation(line: 440, column: 73, scope: !1033)
!1130 = !DILocation(line: 440, column: 12, scope: !1033)
!1131 = !DILocation(line: 440, column: 18, scope: !1033)
!1132 = !DILocation(line: 440, column: 18, scope: !1033, atomGroup: 9, atomRank: 2)
!1133 = !DILocation(line: 440, column: 18, scope: !1033, atomGroup: 9, atomRank: 1)
!1134 = !DILocation(line: 441, column: 28, scope: !1033)
!1135 = !DILocation(line: 441, column: 40, scope: !1033)
!1136 = !DILocation(line: 441, column: 49, scope: !1033)
!1137 = !DILocation(line: 441, column: 21, scope: !1033)
!1138 = !DILocation(line: 441, column: 57, scope: !1033)
!1139 = !DILocation(line: 441, column: 73, scope: !1033)
!1140 = !DILocation(line: 441, column: 16, scope: !1033)
!1141 = !DILocation(line: 441, column: 18, scope: !1033)
!1142 = !DILocation(line: 441, column: 18, scope: !1033, atomGroup: 10, atomRank: 2)
!1143 = !DILocation(line: 441, column: 18, scope: !1033, atomGroup: 10, atomRank: 1)
!1144 = !DILocation(line: 442, column: 28, scope: !1033)
!1145 = !DILocation(line: 442, column: 40, scope: !1033)
!1146 = !DILocation(line: 442, column: 49, scope: !1033)
!1147 = !DILocation(line: 442, column: 21, scope: !1033)
!1148 = !DILocation(line: 442, column: 57, scope: !1033)
!1149 = !DILocation(line: 442, column: 73, scope: !1033)
!1150 = !DILocation(line: 442, column: 16, scope: !1033)
!1151 = !DILocation(line: 442, column: 18, scope: !1033)
!1152 = !DILocation(line: 442, column: 18, scope: !1033, atomGroup: 11, atomRank: 2)
!1153 = !DILocation(line: 442, column: 18, scope: !1033, atomGroup: 11, atomRank: 1)
!1154 = !DILocation(line: 443, column: 20, scope: !1155)
!1155 = distinct !DILexicalBlock(scope: !1033, file: !44, line: 443, column: 13)
!1156 = !DILocation(line: 443, column: 22, scope: !1155, atomGroup: 12, atomRank: 2)
!1157 = !DILocation(line: 443, column: 22, scope: !1155, atomGroup: 12, atomRank: 1)
!1158 = !DILocation(line: 444, column: 22, scope: !1159, atomGroup: 13, atomRank: 1)
!1159 = distinct !DILexicalBlock(scope: !1155, file: !44, line: 443, column: 42)
!1160 = !DILocation(line: 445, column: 9, scope: !1159)
!1161 = !DILocation(line: 446, column: 20, scope: !1162)
!1162 = distinct !DILexicalBlock(scope: !1033, file: !44, line: 446, column: 13)
!1163 = !DILocation(line: 446, column: 22, scope: !1162, atomGroup: 14, atomRank: 2)
!1164 = !DILocation(line: 446, column: 22, scope: !1162, atomGroup: 14, atomRank: 1)
!1165 = !DILocation(line: 447, column: 22, scope: !1166, atomGroup: 15, atomRank: 1)
!1166 = distinct !DILexicalBlock(scope: !1162, file: !44, line: 446, column: 42)
!1167 = !DILocation(line: 448, column: 9, scope: !1166)
!1168 = !DILocation(line: 449, column: 22, scope: !1169, atomGroup: 16, atomRank: 2)
!1169 = distinct !DILexicalBlock(scope: !1033, file: !44, line: 449, column: 13)
!1170 = !DILocation(line: 449, column: 22, scope: !1169, atomGroup: 16, atomRank: 1)
!1171 = !DILocation(line: 450, column: 22, scope: !1172, atomGroup: 17, atomRank: 1)
!1172 = distinct !DILexicalBlock(scope: !1169, file: !44, line: 449, column: 42)
!1173 = !DILocation(line: 451, column: 9, scope: !1172)
!1174 = !DILocation(line: 452, column: 22, scope: !1175, atomGroup: 18, atomRank: 2)
!1175 = distinct !DILexicalBlock(scope: !1033, file: !44, line: 452, column: 13)
!1176 = !DILocation(line: 452, column: 22, scope: !1175, atomGroup: 18, atomRank: 1)
!1177 = !DILocation(line: 453, column: 22, scope: !1178, atomGroup: 19, atomRank: 1)
!1178 = distinct !DILexicalBlock(scope: !1175, file: !44, line: 452, column: 39)
!1179 = !DILocation(line: 454, column: 9, scope: !1178)
!1180 = !DILocation(line: 455, column: 22, scope: !1181, atomGroup: 20, atomRank: 2)
!1181 = distinct !DILexicalBlock(scope: !1033, file: !44, line: 455, column: 13)
!1182 = !DILocation(line: 455, column: 22, scope: !1181, atomGroup: 20, atomRank: 1)
!1183 = !DILocation(line: 456, column: 22, scope: !1184, atomGroup: 21, atomRank: 1)
!1184 = distinct !DILexicalBlock(scope: !1181, file: !44, line: 455, column: 39)
!1185 = !DILocation(line: 457, column: 9, scope: !1184)
!1186 = !DILocation(line: 458, column: 22, scope: !1187, atomGroup: 22, atomRank: 2)
!1187 = distinct !DILexicalBlock(scope: !1033, file: !44, line: 458, column: 13)
!1188 = !DILocation(line: 458, column: 22, scope: !1187, atomGroup: 22, atomRank: 1)
!1189 = !DILocation(line: 459, column: 22, scope: !1190, atomGroup: 23, atomRank: 1)
!1190 = distinct !DILexicalBlock(scope: !1187, file: !44, line: 458, column: 39)
!1191 = !DILocation(line: 460, column: 9, scope: !1190)
!1192 = !DILocation(line: 461, column: 9, scope: !1033)
!1193 = !DILocation(line: 462, column: 31, scope: !1033)
!1194 = !DILocation(line: 462, column: 44, scope: !1033)
!1195 = !DILocation(line: 462, column: 30, scope: !1033)
!1196 = !DILocation(line: 462, column: 9, scope: !1033)
!1197 = !DILocation(line: 464, column: 9, scope: !1033)
!1198 = !DILocation(line: 465, column: 9, scope: !1033)
!1199 = !DILocation(line: 466, column: 15, scope: !1033, atomGroup: 25, atomRank: 1)
!1200 = distinct !DIAssignID()
!1201 = !DILocation(line: 0, scope: !1033)
!1202 = !DILocation(line: 0, scope: !631, inlinedAt: !1203)
!1203 = distinct !DILocation(line: 468, column: 16, scope: !1033)
!1204 = !DILocation(line: 308, column: 12, scope: !640, inlinedAt: !1203)
!1205 = !DILocation(line: 308, column: 14, scope: !640, inlinedAt: !1203, atomGroup: 2, atomRank: 2)
!1206 = !DILocation(line: 308, column: 14, scope: !640, inlinedAt: !1203, atomGroup: 2, atomRank: 1)
!1207 = !DILocation(line: 311, column: 14, scope: !645, inlinedAt: !1203, atomGroup: 4, atomRank: 2)
!1208 = !DILocation(line: 311, column: 14, scope: !645, inlinedAt: !1203, atomGroup: 4, atomRank: 1)
!1209 = !DILocation(line: 314, column: 12, scope: !649, inlinedAt: !1203)
!1210 = !DILocation(line: 314, column: 14, scope: !649, inlinedAt: !1203, atomGroup: 6, atomRank: 2)
!1211 = !DILocation(line: 314, column: 14, scope: !649, inlinedAt: !1203, atomGroup: 6, atomRank: 1)
!1212 = !DILocation(line: 317, column: 14, scope: !653, inlinedAt: !1203, atomGroup: 8, atomRank: 2)
!1213 = !DILocation(line: 317, column: 14, scope: !653, inlinedAt: !1203, atomGroup: 8, atomRank: 1)
!1214 = !DILocation(line: 320, column: 12, scope: !656, inlinedAt: !1203)
!1215 = !DILocation(line: 320, column: 14, scope: !656, inlinedAt: !1203, atomGroup: 10, atomRank: 2)
!1216 = !DILocation(line: 320, column: 14, scope: !656, inlinedAt: !1203, atomGroup: 10, atomRank: 1)
!1217 = !DILocation(line: 323, column: 14, scope: !660, inlinedAt: !1203, atomGroup: 12, atomRank: 2)
!1218 = !DILocation(line: 323, column: 14, scope: !660, inlinedAt: !1203, atomGroup: 12, atomRank: 1)
!1219 = !DILocation(line: 469, column: 18, scope: !1037, atomGroup: 28, atomRank: 2)
!1220 = !DILocation(line: 469, column: 18, scope: !1037, atomGroup: 28, atomRank: 1)
!1221 = !DILocation(line: 474, column: 26, scope: !1222)
!1222 = distinct !DILexicalBlock(scope: !1223, file: !44, line: 474, column: 21)
!1223 = distinct !DILexicalBlock(scope: !1036, file: !44, line: 472, column: 16)
!1224 = !DILocation(line: 474, column: 26, scope: !1222, atomGroup: 31, atomRank: 2)
!1225 = !DILocation(line: 474, column: 26, scope: !1222, atomGroup: 31, atomRank: 1)
!1226 = !DILocation(line: 477, column: 26, scope: !1227)
!1227 = distinct !DILexicalBlock(scope: !1223, file: !44, line: 477, column: 21)
!1228 = !DILocation(line: 477, column: 26, scope: !1227, atomGroup: 33, atomRank: 2)
!1229 = !DILocation(line: 477, column: 26, scope: !1227, atomGroup: 33, atomRank: 1)
!1230 = !DILocation(line: 480, column: 26, scope: !1231)
!1231 = distinct !DILexicalBlock(scope: !1223, file: !44, line: 480, column: 21)
!1232 = !DILocation(line: 480, column: 26, scope: !1231, atomGroup: 35, atomRank: 2)
!1233 = !DILocation(line: 480, column: 26, scope: !1231, atomGroup: 35, atomRank: 1)
!1234 = !DILocation(line: 483, column: 26, scope: !1235)
!1235 = distinct !DILexicalBlock(scope: !1223, file: !44, line: 483, column: 21)
!1236 = !DILocation(line: 483, column: 26, scope: !1235, atomGroup: 37, atomRank: 2)
!1237 = !DILocation(line: 483, column: 26, scope: !1235, atomGroup: 37, atomRank: 1)
!1238 = !DILocation(line: 486, column: 26, scope: !1239)
!1239 = distinct !DILexicalBlock(scope: !1223, file: !44, line: 486, column: 21)
!1240 = !DILocation(line: 486, column: 26, scope: !1239, atomGroup: 39, atomRank: 2)
!1241 = !DILocation(line: 486, column: 26, scope: !1239, atomGroup: 39, atomRank: 1)
!1242 = !DILocation(line: 489, column: 26, scope: !1243, atomGroup: 41, atomRank: 2)
!1243 = distinct !DILexicalBlock(scope: !1223, file: !44, line: 489, column: 21)
!1244 = !DILocation(line: 489, column: 26, scope: !1243, atomGroup: 41, atomRank: 1)
!1245 = !DILocation(line: 308, column: 14, scope: !640, inlinedAt: !1246, atomGroup: 2, atomRank: 2)
!1246 = distinct !DILocation(line: 492, column: 24, scope: !1223)
!1247 = !DILocation(line: 308, column: 14, scope: !640, inlinedAt: !1246)
!1248 = !DILocation(line: 0, scope: !631, inlinedAt: !1246)
!1249 = !DILocation(line: 308, column: 14, scope: !640, inlinedAt: !1246, atomGroup: 2, atomRank: 1)
!1250 = !DILocation(line: 311, column: 14, scope: !645, inlinedAt: !1246, atomGroup: 4, atomRank: 2)
!1251 = !DILocation(line: 311, column: 14, scope: !645, inlinedAt: !1246, atomGroup: 4, atomRank: 1)
!1252 = !DILocation(line: 314, column: 14, scope: !649, inlinedAt: !1246, atomGroup: 6, atomRank: 2)
!1253 = !DILocation(line: 314, column: 14, scope: !649, inlinedAt: !1246, atomGroup: 6, atomRank: 1)
!1254 = !DILocation(line: 317, column: 14, scope: !653, inlinedAt: !1246, atomGroup: 8, atomRank: 2)
!1255 = !DILocation(line: 317, column: 14, scope: !653, inlinedAt: !1246, atomGroup: 8, atomRank: 1)
!1256 = !DILocation(line: 320, column: 14, scope: !656, inlinedAt: !1246, atomGroup: 10, atomRank: 2)
!1257 = !DILocation(line: 320, column: 14, scope: !656, inlinedAt: !1246, atomGroup: 10, atomRank: 1)
!1258 = !DILocation(line: 323, column: 14, scope: !660, inlinedAt: !1246, atomGroup: 12, atomRank: 2)
!1259 = !DILocation(line: 323, column: 14, scope: !660, inlinedAt: !1246, atomGroup: 12, atomRank: 1)
!1260 = !DILocation(line: 493, column: 23, scope: !1261, atomGroup: 44, atomRank: 2)
!1261 = distinct !DILexicalBlock(scope: !1223, file: !44, line: 493, column: 21)
!1262 = !DILocation(line: 493, column: 23, scope: !1261, atomGroup: 44, atomRank: 1)
!1263 = distinct !{!1263, !1264, !1265}
!1264 = !DILocation(line: 472, column: 13, scope: !1036)
!1265 = !DILocation(line: 497, column: 31, scope: !1036)
!1266 = !DILocation(line: 473, column: 25, scope: !1223, atomGroup: 30, atomRank: 1)
!1267 = !DILocation(line: 499, column: 20, scope: !1268, atomGroup: 49, atomRank: 1)
!1268 = distinct !DILexicalBlock(scope: !1033, file: !44, line: 499, column: 13)
!1269 = !DILocation(line: 500, column: 16, scope: !1270)
!1270 = distinct !DILexicalBlock(scope: !1268, file: !44, line: 499, column: 26)
!1271 = !DILocation(line: 500, column: 21, scope: !1270, atomGroup: 50, atomRank: 1)
!1272 = !DILocation(line: 501, column: 9, scope: !1270)
!1273 = !DILocation(line: 502, column: 9, scope: !1033)
!1274 = !DILocation(line: 503, column: 15, scope: !1033, atomGroup: 51, atomRank: 1)
!1275 = distinct !DIAssignID()
!1276 = !DILocation(line: 504, column: 9, scope: !1033)
!1277 = !DILocation(line: 505, column: 17, scope: !1033, atomGroup: 52, atomRank: 2)
!1278 = !DILocation(line: 506, column: 25, scope: !1279, atomGroup: 53, atomRank: 1)
!1279 = distinct !DILexicalBlock(scope: !1033, file: !44, line: 506, column: 13)
!1280 = !DILocation(line: 509, column: 15, scope: !1281, atomGroup: 56, atomRank: 2)
!1281 = distinct !DILexicalBlock(scope: !1033, file: !44, line: 509, column: 13)
!1282 = !DILocation(line: 509, column: 15, scope: !1281, atomGroup: 56, atomRank: 1)
!1283 = !DILocation(line: 512, column: 31, scope: !1033)
!1284 = !DILocation(line: 512, column: 27, scope: !1033, atomGroup: 58, atomRank: 2)
!1285 = !DILocation(line: 513, column: 13, scope: !1033)
!1286 = !DILocation(line: 513, column: 32, scope: !1033, atomGroup: 59, atomRank: 2)
!1287 = !DILocation(line: 514, column: 15, scope: !1288, atomGroup: 60, atomRank: 2)
!1288 = distinct !DILexicalBlock(scope: !1033, file: !44, line: 514, column: 13)
!1289 = !DILocation(line: 514, column: 15, scope: !1288, atomGroup: 60, atomRank: 1)
!1290 = !DILocation(line: 516, column: 22, scope: !1291, atomGroup: 62, atomRank: 2)
!1291 = distinct !DILexicalBlock(scope: !1288, file: !44, line: 516, column: 20)
!1292 = !DILocation(line: 516, column: 22, scope: !1291, atomGroup: 62, atomRank: 1)
!1293 = !DILocation(line: 517, column: 19, scope: !1294, atomGroup: 63, atomRank: 2)
!1294 = distinct !DILexicalBlock(scope: !1295, file: !44, line: 517, column: 17)
!1295 = distinct !DILexicalBlock(scope: !1291, file: !44, line: 516, column: 39)
!1296 = !DILocation(line: 517, column: 19, scope: !1294, atomGroup: 63, atomRank: 1)
!1297 = !DILocation(line: 520, column: 24, scope: !1298)
!1298 = distinct !DILexicalBlock(scope: !1294, file: !44, line: 519, column: 20)
!1299 = !DILocation(line: 520, column: 41, scope: !1298, atomGroup: 65, atomRank: 2)
!1300 = !DILocation(line: 523, column: 36, scope: !1301)
!1301 = distinct !DILexicalBlock(scope: !1291, file: !44, line: 522, column: 16)
!1302 = !DILocation(line: 523, column: 53, scope: !1301)
!1303 = !DILocation(line: 523, column: 31, scope: !1301, atomGroup: 66, atomRank: 2)
!1304 = !DILocation(line: 0, scope: !1288)
!1305 = !DILocation(line: 525, column: 16, scope: !1306)
!1306 = distinct !DILexicalBlock(scope: !1033, file: !44, line: 525, column: 13)
!1307 = !DILocation(line: 525, column: 21, scope: !1306, atomGroup: 67, atomRank: 2)
!1308 = !DILocation(line: 525, column: 21, scope: !1306, atomGroup: 67, atomRank: 1)
!1309 = !DILocation(line: 526, column: 26, scope: !1310)
!1310 = distinct !DILexicalBlock(scope: !1306, file: !44, line: 525, column: 27)
!1311 = !DILocation(line: 526, column: 18, scope: !1310)
!1312 = !DILocation(line: 526, column: 37, scope: !1310)
!1313 = !DILocation(line: 526, column: 15, scope: !1310, atomGroup: 68, atomRank: 2)
!1314 = !DILocation(line: 527, column: 20, scope: !1310, atomGroup: 69, atomRank: 2)
!1315 = !DILocation(line: 527, column: 20, scope: !1310, atomGroup: 69, atomRank: 1)
!1316 = !DILocation(line: 528, column: 9, scope: !1310)
!1317 = !DILocation(line: 529, column: 25, scope: !1318, atomGroup: 70, atomRank: 1)
!1318 = distinct !DILexicalBlock(scope: !1033, file: !44, line: 529, column: 13)
!1319 = !DILocation(line: 529, column: 28, scope: !1318)
!1320 = !DILocation(line: 529, column: 50, scope: !1318, atomGroup: 71, atomRank: 2)
!1321 = !DILocation(line: 529, column: 25, scope: !1318, atomGroup: 71, atomRank: 1)
!1322 = !DILocation(line: 530, column: 27, scope: !1323)
!1323 = distinct !DILexicalBlock(scope: !1318, file: !44, line: 529, column: 56)
!1324 = !DILocation(line: 530, column: 18, scope: !1323)
!1325 = !DILocation(line: 530, column: 52, scope: !1323)
!1326 = !DILocation(line: 530, column: 15, scope: !1323, atomGroup: 72, atomRank: 2)
!1327 = !DILocation(line: 531, column: 9, scope: !1323)
!1328 = !DILocation(line: 532, column: 11, scope: !1033, atomGroup: 73, atomRank: 2)
!1329 = !DILocation(line: 533, column: 19, scope: !1330, atomGroup: 74, atomRank: 1)
!1330 = distinct !DILexicalBlock(scope: !1033, file: !44, line: 533, column: 13)
!1331 = !DILocation(line: 534, column: 21, scope: !1332)
!1332 = distinct !DILexicalBlock(scope: !1333, file: !44, line: 534, column: 17)
!1333 = distinct !DILexicalBlock(scope: !1330, file: !44, line: 533, column: 24)
!1334 = !DILocation(line: 534, column: 23, scope: !1332)
!1335 = !DILocation(line: 534, column: 48, scope: !1332, atomGroup: 75, atomRank: 2)
!1336 = !DILocation(line: 534, column: 48, scope: !1332, atomGroup: 75, atomRank: 1)
!1337 = !DILocation(line: 535, column: 27, scope: !1338)
!1338 = distinct !DILexicalBlock(scope: !1339, file: !44, line: 535, column: 21)
!1339 = distinct !DILexicalBlock(scope: !1332, file: !44, line: 534, column: 58)
!1340 = !DILocation(line: 535, column: 34, scope: !1338, atomGroup: 76, atomRank: 2)
!1341 = !DILocation(line: 535, column: 34, scope: !1338, atomGroup: 76, atomRank: 1)
!1342 = !DILocation(line: 536, column: 26, scope: !1343)
!1343 = distinct !DILexicalBlock(scope: !1338, file: !44, line: 535, column: 44)
!1344 = !DILocation(line: 536, column: 23, scope: !1343, atomGroup: 77, atomRank: 2)
!1345 = !DILocation(line: 537, column: 17, scope: !1343)
!1346 = !DILocation(line: 542, column: 13, scope: !1040)
!1347 = !DILocation(line: 542, column: 13, scope: !1040, atomGroup: 79, atomRank: 2)
!1348 = !DILocation(line: 542, column: 13, scope: !1040, atomGroup: 79, atomRank: 1)
!1349 = !DILocation(line: 543, column: 21, scope: !1039)
!1350 = !DILocation(line: 543, column: 34, scope: !1039)
!1351 = !DILocation(line: 543, column: 21, scope: !1039, atomGroup: 80, atomRank: 2)
!1352 = !DILocation(line: 0, scope: !1039)
!1353 = !DILocation(line: 544, column: 21, scope: !1039)
!1354 = !DILocation(line: 544, column: 21, scope: !1039, atomGroup: 81, atomRank: 2)
!1355 = !DILocation(line: 545, column: 21, scope: !1039)
!1356 = !DILocation(line: 545, column: 21, scope: !1039, atomGroup: 82, atomRank: 2)
!1357 = !DILocation(line: 547, column: 39, scope: !1039, atomGroup: 84, atomRank: 3)
!1358 = !DILocation(line: 547, column: 39, scope: !1039, atomGroup: 84, atomRank: 2)
!1359 = !DILocation(line: 550, column: 21, scope: !1360, atomGroup: 86, atomRank: 2)
!1360 = distinct !DILexicalBlock(scope: !1039, file: !44, line: 550, column: 17)
!1361 = !DILocation(line: 550, column: 21, scope: !1360, atomGroup: 86, atomRank: 1)
!1362 = !DILocation(line: 551, column: 23, scope: !1363)
!1363 = distinct !DILexicalBlock(scope: !1360, file: !44, line: 550, column: 27)
!1364 = !DILocation(line: 551, column: 23, scope: !1363, atomGroup: 87, atomRank: 3)
!1365 = !DILocation(line: 551, column: 23, scope: !1363, atomGroup: 87, atomRank: 2)
!1366 = !DILocation(line: 552, column: 13, scope: !1363)
!1367 = !DILocation(line: 553, column: 13, scope: !1039)
!1368 = !DILocation(line: 554, column: 17, scope: !1369)
!1369 = distinct !DILexicalBlock(scope: !1039, file: !44, line: 554, column: 17)
!1370 = !DILocation(line: 554, column: 25, scope: !1369, atomGroup: 88, atomRank: 2)
!1371 = !DILocation(line: 554, column: 25, scope: !1369, atomGroup: 88, atomRank: 1)
!1372 = !DILocation(line: 555, column: 19, scope: !1373, atomGroup: 89, atomRank: 2)
!1373 = distinct !DILexicalBlock(scope: !1369, file: !44, line: 554, column: 31)
!1374 = !DILocation(line: 556, column: 19, scope: !1373, atomGroup: 90, atomRank: 2)
!1375 = !DILocation(line: 557, column: 19, scope: !1373, atomGroup: 91, atomRank: 2)
!1376 = !DILocation(line: 558, column: 23, scope: !1377, atomGroup: 92, atomRank: 1)
!1377 = distinct !DILexicalBlock(scope: !1373, file: !44, line: 558, column: 21)
!1378 = !DILocation(line: 561, column: 23, scope: !1379, atomGroup: 94, atomRank: 1)
!1379 = distinct !DILexicalBlock(scope: !1373, file: !44, line: 561, column: 21)
!1380 = !DILocation(line: 564, column: 23, scope: !1381, atomGroup: 96, atomRank: 1)
!1381 = distinct !DILexicalBlock(scope: !1373, file: !44, line: 564, column: 21)
!1382 = !DILocation(line: 567, column: 22, scope: !1373)
!1383 = !DILocation(line: 567, column: 35, scope: !1373)
!1384 = !DILocation(line: 567, column: 19, scope: !1373, atomGroup: 98, atomRank: 2)
!1385 = !DILocation(line: 568, column: 13, scope: !1373)
!1386 = !DILocation(line: 569, column: 26, scope: !1039)
!1387 = !DILocation(line: 569, column: 33, scope: !1039)
!1388 = !DILocation(line: 569, column: 36, scope: !1039)
!1389 = !DILocation(line: 569, column: 39, scope: !1039)
!1390 = !DILocation(line: 569, column: 44, scope: !1039)
!1391 = !DILocation(line: 569, column: 60, scope: !1039)
!1392 = !DILocation(line: 569, column: 13, scope: !1039)
!1393 = !DILocation(line: 570, column: 9, scope: !1039)
!1394 = !DILocation(line: 571, column: 26, scope: !1395)
!1395 = distinct !DILexicalBlock(scope: !1040, file: !44, line: 570, column: 16)
!1396 = !DILocation(line: 571, column: 80, scope: !1395)
!1397 = !DILocation(line: 571, column: 13, scope: !1395)
!1398 = !DILocation(line: 573, column: 9, scope: !1033)
!1399 = !DILocation(line: 574, column: 10, scope: !1033, atomGroup: 99, atomRank: 2)
!1400 = !DILocation(line: 437, column: 29, scope: !1034, atomGroup: 100, atomRank: 2)
!1401 = !DILocation(line: 437, column: 19, scope: !1034, atomGroup: 7, atomRank: 1)
!1402 = !DILocation(line: 437, column: 5, scope: !1008, atomGroup: 8, atomRank: 1)
!1403 = distinct !{!1403, !1404, !1405}
!1404 = !DILocation(line: 437, column: 5, scope: !1008)
!1405 = !DILocation(line: 575, column: 5, scope: !1008)
!1406 = !DILocation(line: 576, column: 1, scope: !1008)
!1407 = !DILocation(line: 576, column: 1, scope: !1008, atomGroup: 102, atomRank: 1)
!1408 = !DISubprogram(name: "BtlScene_IsSecondView", scope: !805, file: !805, line: 148, type: !462, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1409 = !DISubprogram(name: "Vec4_Set", scope: !44, file: !44, line: 25, type: !1410, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1410 = !DISubroutineType(types: !1411)
!1411 = !{null, !634, !30, !30, !30, !30}
!1412 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !44, file: !44, line: 34, type: !1413, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1413 = !DISubroutineType(types: !1414)
!1414 = !{null, !1415}
!1415 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !132, size: 64)
!1416 = !DISubprogram(name: "Mtx_Copy", scope: !44, file: !44, line: 35, type: !1417, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1417 = !DISubroutineType(types: !1418)
!1418 = !{null, !1415, !1415}
!1419 = !DISubprogram(name: "Mtx_InverseRT", scope: !44, file: !44, line: 36, type: !1417, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1420 = !DISubprogram(name: "Vec3_Sub", scope: !44, file: !44, line: 30, type: !1421, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1421 = !DISubroutineType(types: !1422)
!1422 = !{null, !634, !634, !634}
!1423 = !DISubprogram(name: "Vec4_Add", scope: !44, file: !44, line: 27, type: !1421, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1424 = !DISubprogram(name: "Mtx_MulVec4", scope: !44, file: !44, line: 33, type: !1425, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1425 = !DISubroutineType(types: !1426)
!1426 = !{null, !634, !1415, !634}
!1427 = !DISubprogram(name: "Vec3_Add", scope: !44, file: !44, line: 29, type: !1421, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1428 = !DISubprogram(name: "Vec3_Dist", scope: !44, file: !44, line: 37, type: !1429, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1429 = !DISubroutineType(types: !1430)
!1430 = !{!30, !634, !634}
!1431 = !DISubprogram(name: "StgTint_IsOn", scope: !44, file: !44, line: 60, type: !282, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1432 = !DISubprogram(name: "BtlStage_GetList80", scope: !44, file: !44, line: 57, type: !458, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1433 = !DISubprogram(name: "StgTint_GetColor0", scope: !44, file: !44, line: 59, type: !1434, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1434 = !DISubroutineType(types: !1435)
!1435 = !{null, !685}
!1436 = distinct !DISubprogram(name: "EftWeatherPtcl_Update", scope: !44, file: !44, line: 579, type: !829, scopeLine: 579, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1437 = !DILocation(line: 580, column: 23, scope: !1436)
!1438 = !DILocation(line: 580, column: 36, scope: !1436)
!1439 = !DILocation(line: 580, column: 22, scope: !1436)
!1440 = !DILocation(line: 580, column: 5, scope: !1436)
!1441 = !DILocation(line: 581, column: 1, scope: !1436, atomGroup: 1, atomRank: 1)
!1442 = !DISubprogram(name: "EftTexSet_Keep32", scope: !44, file: !44, line: 66, type: !1443, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1443 = !DISubroutineType(types: !1444)
!1444 = !{null, !821, !37, !37}
!1445 = distinct !DISubprogram(name: "EftWeatherPtcl_PostUpdate", scope: !44, file: !44, line: 584, type: !829, scopeLine: 584, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1446 = !DILocation(line: 585, column: 1, scope: !1445, atomGroup: 1, atomRank: 1)
!1447 = distinct !DISubprogram(name: "EftWeather_DrawPtcls", scope: !44, file: !44, line: 610, type: !1448, scopeLine: 610, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1450, keyInstructions: true)
!1448 = !DISubroutineType(types: !1449)
!1449 = !{null, !1011, !37}
!1450 = !{!1451, !1452, !1453, !1454}
!1451 = !DILocalVariable(name: "p", arg: 1, scope: !1447, file: !44, line: 610, type: !1011)
!1452 = !DILocalVariable(name: "count", arg: 2, scope: !1447, file: !44, line: 610, type: !37)
!1453 = !DILocalVariable(name: "tex", scope: !1447, file: !44, line: 611, type: !687)
!1454 = !DILocalVariable(name: "i", scope: !1447, file: !44, line: 612, type: !37)
!1455 = !DILocation(line: 0, scope: !1447)
!1456 = !DILocation(line: 611, column: 39, scope: !1447)
!1457 = !DILocation(line: 611, column: 52, scope: !1447, atomGroup: 1, atomRank: 2)
!1458 = !DILocation(line: 614, column: 5, scope: !1447)
!1459 = !DILocation(line: 615, column: 21, scope: !1447)
!1460 = !DILocation(line: 615, column: 34, scope: !1447)
!1461 = !DILocation(line: 615, column: 20, scope: !1447)
!1462 = !DILocation(line: 615, column: 5, scope: !1447)
!1463 = !DILocation(line: 616, column: 19, scope: !1464, atomGroup: 107, atomRank: 1)
!1464 = distinct !DILexicalBlock(scope: !1447, file: !44, line: 616, column: 5)
!1465 = !DILocation(line: 616, column: 5, scope: !1447, atomGroup: 108, atomRank: 1)
!1466 = !DILocation(line: 617, column: 40, scope: !1467)
!1467 = distinct !DILexicalBlock(scope: !1464, file: !44, line: 616, column: 33)
!1468 = !DILocation(line: 617, column: 47, scope: !1467)
!1469 = !DILocation(line: 617, column: 60, scope: !1467)
!1470 = !DILocation(line: 617, column: 65, scope: !1467)
!1471 = !DILocation(line: 618, column: 56, scope: !1467)
!1472 = !DILocation(line: 618, column: 73, scope: !1467)
!1473 = !DILocation(line: 617, column: 9, scope: !1467)
!1474 = !DILocation(line: 619, column: 10, scope: !1467, atomGroup: 5, atomRank: 2)
!1475 = !DILocation(line: 616, column: 29, scope: !1464, atomGroup: 6, atomRank: 2)
!1476 = !DILocation(line: 616, column: 19, scope: !1464, atomGroup: 3, atomRank: 1)
!1477 = !DILocation(line: 616, column: 5, scope: !1447, atomGroup: 4, atomRank: 1)
!1478 = distinct !{!1478, !1479, !1480}
!1479 = !DILocation(line: 616, column: 5, scope: !1447)
!1480 = !DILocation(line: 620, column: 5, scope: !1447)
!1481 = !DILocation(line: 621, column: 5, scope: !1447)
!1482 = !DILocation(line: 622, column: 1, scope: !1447, atomGroup: 8, atomRank: 1)
!1483 = !DISubprogram(name: "Vu0Cur_Push", scope: !44, file: !44, line: 39, type: !829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1484 = !DISubprogram(name: "Vu0Cur_LoadMtx", scope: !44, file: !44, line: 40, type: !1413, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1485 = !DISubprogram(name: "EftGfx_DrawSprite", scope: !44, file: !44, line: 72, type: !1486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1486 = !DISubroutineType(types: !1487)
!1487 = !{null, !634, !634, !30, !30, !30, !30, !30, !30, !30, !37, !37, !75}
!1488 = !DISubprogram(name: "Vu0Cur_Pop", scope: !44, file: !44, line: 41, type: !829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1489 = distinct !DISubprogram(name: "EftWeatherPtcl_Draw", scope: !44, file: !44, line: 626, type: !230, scopeLine: 626, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1490, keyInstructions: true)
!1490 = !{!1491, !1492, !1493, !1494}
!1491 = !DILocalVariable(name: "task", arg: 1, scope: !1489, file: !44, line: 626, type: !218)
!1492 = !DILocalVariable(name: "second", scope: !1489, file: !44, line: 627, type: !37)
!1493 = !DILocalVariable(name: "p", scope: !1489, file: !44, line: 628, type: !937)
!1494 = !DILocalVariable(name: "count", scope: !1489, file: !44, line: 629, type: !37)
!1495 = !DILocation(line: 0, scope: !1489)
!1496 = !DILocation(line: 627, column: 18, scope: !1489, atomGroup: 1, atomRank: 2)
!1497 = !DILocation(line: 628, column: 47, scope: !1489)
!1498 = !DILocation(line: 628, column: 47, scope: !1489, atomGroup: 2, atomRank: 2)
!1499 = !DILocation(line: 629, column: 17, scope: !1489)
!1500 = !DILocation(line: 629, column: 30, scope: !1489)
!1501 = !DILocation(line: 629, column: 30, scope: !1489, atomGroup: 3, atomRank: 2)
!1502 = !DILocation(line: 631, column: 22, scope: !1503)
!1503 = distinct !DILexicalBlock(scope: !1489, file: !44, line: 631, column: 9)
!1504 = !DILocation(line: 631, column: 9, scope: !1503, atomGroup: 4, atomRank: 2)
!1505 = !DILocation(line: 631, column: 9, scope: !1503, atomGroup: 4, atomRank: 1)
!1506 = !DILocation(line: 632, column: 15, scope: !1507)
!1507 = distinct !DILexicalBlock(scope: !1508, file: !44, line: 632, column: 13)
!1508 = distinct !DILexicalBlock(scope: !1503, file: !44, line: 631, column: 31)
!1509 = !DILocation(line: 632, column: 33, scope: !1507)
!1510 = !DILocation(line: 632, column: 39, scope: !1507)
!1511 = !DILocation(line: 632, column: 39, scope: !1507, atomGroup: 5, atomRank: 2)
!1512 = !DILocation(line: 632, column: 13, scope: !1507, atomGroup: 5, atomRank: 1)
!1513 = !DILocation(line: 633, column: 17, scope: !1514)
!1514 = distinct !DILexicalBlock(scope: !1515, file: !44, line: 633, column: 17)
!1515 = distinct !DILexicalBlock(scope: !1507, file: !44, line: 632, column: 49)
!1516 = !DILocation(line: 633, column: 17, scope: !1514, atomGroup: 6, atomRank: 2)
!1517 = !DILocation(line: 633, column: 17, scope: !1514, atomGroup: 6, atomRank: 1)
!1518 = !DILocation(line: 634, column: 23, scope: !1519, atomGroup: 7, atomRank: 2)
!1519 = distinct !DILexicalBlock(scope: !1514, file: !44, line: 633, column: 41)
!1520 = !DILocation(line: 635, column: 22, scope: !1521, atomGroup: 8, atomRank: 2)
!1521 = distinct !DILexicalBlock(scope: !1519, file: !44, line: 635, column: 21)
!1522 = !DILocation(line: 635, column: 21, scope: !1521, atomGroup: 8, atomRank: 1)
!1523 = !DILocation(line: 642, column: 39, scope: !1524)
!1524 = distinct !DILexicalBlock(scope: !1514, file: !44, line: 641, column: 20)
!1525 = !DILocation(line: 0, scope: !1514)
!1526 = !DILocation(line: 645, column: 15, scope: !1527)
!1527 = distinct !DILexicalBlock(scope: !1508, file: !44, line: 645, column: 13)
!1528 = !DILocation(line: 645, column: 26, scope: !1527)
!1529 = !DILocation(line: 645, column: 32, scope: !1527)
!1530 = !DILocation(line: 645, column: 32, scope: !1527, atomGroup: 10, atomRank: 2)
!1531 = !DILocation(line: 645, column: 13, scope: !1527, atomGroup: 10, atomRank: 1)
!1532 = !DILocalVariable(name: "ret", scope: !1533, file: !44, line: 793, type: !37)
!1533 = distinct !DISubprogram(name: "EftStage_IsDrawOn", scope: !44, file: !44, line: 792, type: !462, scopeLine: 792, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1534, keyInstructions: true)
!1534 = !{!1532}
!1535 = !DILocation(line: 0, scope: !1533, inlinedAt: !1536)
!1536 = distinct !DILocation(line: 646, column: 17, scope: !1537)
!1537 = distinct !DILexicalBlock(scope: !1538, file: !44, line: 646, column: 17)
!1538 = distinct !DILexicalBlock(scope: !1527, file: !44, line: 645, column: 38)
!1539 = !DILocation(line: 795, column: 9, scope: !1540, inlinedAt: !1536)
!1540 = distinct !DILexicalBlock(scope: !1533, file: !44, line: 795, column: 9)
!1541 = !DILocation(line: 795, column: 19, scope: !1540, inlinedAt: !1536, atomGroup: 2, atomRank: 2)
!1542 = !DILocation(line: 795, column: 19, scope: !1540, inlinedAt: !1536, atomGroup: 2, atomRank: 1)
!1543 = !DILocation(line: 796, column: 27, scope: !1544, inlinedAt: !1536)
!1544 = distinct !DILexicalBlock(scope: !1540, file: !44, line: 795, column: 25)
!1545 = !DILocation(line: 646, column: 17, scope: !1537, atomGroup: 11, atomRank: 2)
!1546 = !DILocation(line: 646, column: 17, scope: !1537, atomGroup: 11, atomRank: 1)
!1547 = !DILocation(line: 647, column: 38, scope: !1548)
!1548 = distinct !DILexicalBlock(scope: !1537, file: !44, line: 646, column: 38)
!1549 = !DILocation(line: 647, column: 17, scope: !1548)
!1550 = !DILocation(line: 648, column: 13, scope: !1548)
!1551 = !DILocation(line: 651, column: 1, scope: !1489, atomGroup: 12, atomRank: 1)
!1552 = !DISubprogram(name: "Battle_GetWork", scope: !1553, file: !1553, line: 263, type: !1554, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1553 = !DIFile(filename: "include/battle/battle.h", directory: "/tmp/bt3")
!1554 = !DISubroutineType(types: !1555)
!1555 = !{!1556}
!1556 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1557, size: 64)
!1557 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleWork", file: !1553, line: 260, baseType: !1558)
!1558 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleWork", file: !1553, line: 252, size: 53248, elements: !1559)
!1559 = !{!1560, !1650, !1660, !1688, !1705, !1706, !1707}
!1560 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !1558, file: !1553, line: 253, baseType: !1561, size: 11584)
!1561 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSetup", file: !1553, line: 210, baseType: !1562)
!1562 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSetup", file: !1553, line: 201, size: 11584, elements: !1563)
!1563 = !{!1564, !1566, !1567, !1580, !1592, !1593, !1648, !1649}
!1564 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !1562, file: !1553, line: 202, baseType: !1565, size: 32)
!1565 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 32, elements: !100)
!1566 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !1562, file: !1553, line: 203, baseType: !37, size: 32, offset: 32)
!1567 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !1562, file: !1553, line: 204, baseType: !1568, size: 288, offset: 64)
!1568 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRule", file: !1553, line: 189, baseType: !1569)
!1569 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRule", file: !1553, line: 179, size: 288, elements: !1570)
!1570 = !{!1571, !1572, !1573, !1574, !1575, !1576, !1577, !1578, !1579}
!1571 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !1569, file: !1553, line: 180, baseType: !37, size: 32)
!1572 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !1569, file: !1553, line: 181, baseType: !37, size: 32, offset: 32)
!1573 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !1569, file: !1553, line: 182, baseType: !37, size: 32, offset: 64)
!1574 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !1569, file: !1553, line: 183, baseType: !37, size: 32, offset: 96)
!1575 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !1569, file: !1553, line: 184, baseType: !37, size: 32, offset: 128)
!1576 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !1569, file: !1553, line: 185, baseType: !37, size: 32, offset: 160)
!1577 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !1569, file: !1553, line: 186, baseType: !37, size: 32, offset: 192)
!1578 = !DIDerivedType(tag: DW_TAG_member, name: "screenMode", scope: !1569, file: !1553, line: 187, baseType: !37, size: 32, offset: 224)
!1579 = !DIDerivedType(tag: DW_TAG_member, name: "curStage", scope: !1569, file: !1553, line: 188, baseType: !37, size: 32, offset: 256)
!1580 = !DIDerivedType(tag: DW_TAG_member, name: "option", scope: !1562, file: !1553, line: 205, baseType: !1581, size: 1152, offset: 352)
!1581 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleOption", file: !1553, line: 198, baseType: !1582)
!1582 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleOption", file: !1553, line: 192, size: 1152, elements: !1583)
!1583 = !{!1584, !1585, !1586, !1587, !1588}
!1584 = !DIDerivedType(tag: DW_TAG_member, name: "isSet", scope: !1582, file: !1553, line: 193, baseType: !37, size: 32)
!1585 = !DIDerivedType(tag: DW_TAG_member, name: "optA", scope: !1582, file: !1553, line: 194, baseType: !853, size: 64, offset: 32)
!1586 = !DIDerivedType(tag: DW_TAG_member, name: "optB", scope: !1582, file: !1553, line: 195, baseType: !853, size: 64, offset: 96)
!1587 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !1582, file: !1553, line: 196, baseType: !37, size: 32, offset: 160)
!1588 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !1582, file: !1553, line: 197, baseType: !1589, size: 960, offset: 192)
!1589 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 960, elements: !1590)
!1590 = !{!1591}
!1591 = !DISubrange(count: 120)
!1592 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !1562, file: !1553, line: 206, baseType: !37, size: 32, offset: 1504)
!1593 = !DIDerivedType(tag: DW_TAG_member, name: "sides", scope: !1562, file: !1553, line: 207, baseType: !1594, size: 9984, offset: 1536)
!1594 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1595, size: 9984, elements: !205)
!1595 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSide", file: !1553, line: 176, baseType: !1596)
!1596 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSide", file: !1553, line: 162, size: 4992, elements: !1597)
!1597 = !{!1598, !1599, !1626, !1627, !1628, !1629, !1630, !1631, !1632, !1638, !1645, !1646, !1647}
!1598 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !1596, file: !1553, line: 163, baseType: !37, size: 32)
!1599 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !1596, file: !1553, line: 164, baseType: !1600, size: 4000, offset: 32)
!1600 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1601, size: 4000, elements: !1624)
!1601 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMember", file: !1553, line: 147, baseType: !1602)
!1602 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMember", file: !1553, line: 132, size: 800, elements: !1603)
!1603 = !{!1604, !1605, !1606, !1607, !1608, !1609, !1617, !1619, !1620, !1621, !1622}
!1604 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !1602, file: !1553, line: 133, baseType: !37, size: 32)
!1605 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !1602, file: !1553, line: 134, baseType: !37, size: 32, offset: 32)
!1606 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !1602, file: !1553, line: 135, baseType: !37, size: 32, offset: 64)
!1607 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !1602, file: !1553, line: 136, baseType: !37, size: 32, offset: 96)
!1608 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !1602, file: !1553, line: 137, baseType: !30, size: 32, offset: 128)
!1609 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !1602, file: !1553, line: 138, baseType: !1610, size: 128, offset: 160)
!1610 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleItemSet", file: !1553, line: 129, baseType: !1611)
!1611 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleItemSet", file: !1553, line: 127, size: 128, elements: !1612)
!1612 = !{!1613}
!1613 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !1611, file: !1553, line: 128, baseType: !1614, size: 128)
!1614 = !DICompositeType(tag: DW_TAG_array_type, baseType: !198, size: 128, elements: !1615)
!1615 = !{!1616}
!1616 = !DISubrange(count: 8)
!1617 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !1602, file: !1553, line: 139, baseType: !1618, size: 256, offset: 288)
!1618 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 256, elements: !1615)
!1619 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !1602, file: !1553, line: 141, baseType: !37, size: 32, offset: 544)
!1620 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !1602, file: !1553, line: 143, baseType: !122, size: 128, offset: 576)
!1621 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !1602, file: !1553, line: 144, baseType: !246, size: 32, offset: 704)
!1622 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !1602, file: !1553, line: 146, baseType: !1623, size: 64, offset: 736)
!1623 = !DICompositeType(tag: DW_TAG_array_type, baseType: !246, size: 64, elements: !205)
!1624 = !{!1625}
!1625 = !DISubrange(count: 5)
!1626 = !DIDerivedType(tag: DW_TAG_member, name: "lead", scope: !1596, file: !1553, line: 165, baseType: !37, size: 32, offset: 4032)
!1627 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FC", scope: !1596, file: !1553, line: 166, baseType: !37, size: 32, offset: 4064)
!1628 = !DIDerivedType(tag: DW_TAG_member, name: "unk200", scope: !1596, file: !1553, line: 167, baseType: !37, size: 32, offset: 4096)
!1629 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !1596, file: !1553, line: 168, baseType: !37, size: 32, offset: 4128)
!1630 = !DIDerivedType(tag: DW_TAG_member, name: "control", scope: !1596, file: !1553, line: 169, baseType: !37, size: 32, offset: 4160)
!1631 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !1596, file: !1553, line: 170, baseType: !37, size: 32, offset: 4192)
!1632 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !1596, file: !1553, line: 171, baseType: !1633, size: 512, offset: 4224)
!1633 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !1553, line: 159, baseType: !1634)
!1634 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !1553, line: 157, size: 512, elements: !1635)
!1635 = !{!1636}
!1636 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !1634, file: !1553, line: 158, baseType: !1637, size: 512)
!1637 = !DICompositeType(tag: DW_TAG_array_type, baseType: !75, size: 512, elements: !1615)
!1638 = !DIDerivedType(tag: DW_TAG_member, name: "startForm", scope: !1596, file: !1553, line: 172, baseType: !1639, size: 96, offset: 4736)
!1639 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleForm", file: !1553, line: 154, baseType: !1640)
!1640 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleForm", file: !1553, line: 150, size: 96, elements: !1641)
!1641 = !{!1642, !1643, !1644}
!1642 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !1640, file: !1553, line: 151, baseType: !37, size: 32)
!1643 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !1640, file: !1553, line: 152, baseType: !37, size: 32, offset: 32)
!1644 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !1640, file: !1553, line: 153, baseType: !37, size: 32, offset: 64)
!1645 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !1596, file: !1553, line: 173, baseType: !1639, size: 96, offset: 4832)
!1646 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !1596, file: !1553, line: 174, baseType: !37, size: 32, offset: 4928)
!1647 = !DIDerivedType(tag: DW_TAG_member, name: "modelSlot", scope: !1596, file: !1553, line: 175, baseType: !37, size: 32, offset: 4960)
!1648 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A0", scope: !1562, file: !1553, line: 208, baseType: !37, size: 32, offset: 11520)
!1649 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A4", scope: !1562, file: !1553, line: 209, baseType: !37, size: 32, offset: 11552)
!1650 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !1558, file: !1553, line: 254, baseType: !1651, size: 40064, offset: 11584)
!1651 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMemberPool", file: !1553, line: 217, baseType: !1652)
!1652 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMemberPool", file: !1553, line: 213, size: 40064, elements: !1653)
!1653 = !{!1654, !1655, !1656}
!1654 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !1652, file: !1553, line: 214, baseType: !37, size: 32)
!1655 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1652, file: !1553, line: 215, baseType: !37, size: 32, offset: 32)
!1656 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !1652, file: !1553, line: 216, baseType: !1657, size: 40000, offset: 64)
!1657 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1601, size: 40000, elements: !1658)
!1658 = !{!1659}
!1659 = !DISubrange(count: 50)
!1660 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !1558, file: !1553, line: 255, baseType: !1661, size: 576, offset: 51648)
!1661 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleResult", file: !1553, line: 233, baseType: !1662)
!1662 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleResult", file: !1553, line: 221, size: 576, elements: !1663)
!1663 = !{!1664, !1665, !1666, !1667, !1668, !1669, !1670, !1671, !1672, !1674, !1687}
!1664 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !1662, file: !1553, line: 222, baseType: !37, size: 32)
!1665 = !DIDerivedType(tag: DW_TAG_member, name: "reason", scope: !1662, file: !1553, line: 223, baseType: !37, size: 32, offset: 32)
!1666 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !1662, file: !1553, line: 224, baseType: !37, size: 32, offset: 64)
!1667 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !1662, file: !1553, line: 225, baseType: !37, size: 32, offset: 96)
!1668 = !DIDerivedType(tag: DW_TAG_member, name: "eventSummary", scope: !1662, file: !1553, line: 226, baseType: !75, size: 64, offset: 128)
!1669 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !1662, file: !1553, line: 227, baseType: !37, size: 32, offset: 192)
!1670 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !1662, file: !1553, line: 228, baseType: !853, size: 64, offset: 224)
!1671 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !1662, file: !1553, line: 229, baseType: !853, size: 64, offset: 288)
!1672 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !1662, file: !1553, line: 230, baseType: !1673, size: 64, offset: 352)
!1673 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 64, elements: !205)
!1674 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !1662, file: !1553, line: 231, baseType: !1675, size: 128, offset: 416)
!1675 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClock", file: !1553, line: 124, baseType: !1676)
!1676 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClock", file: !1553, line: 116, size: 128, elements: !1677)
!1677 = !{!1678, !1679, !1682, !1683, !1684, !1685, !1686}
!1678 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !1676, file: !1553, line: 117, baseType: !52, size: 32)
!1679 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !1676, file: !1553, line: 118, baseType: !1680, size: 16, offset: 32)
!1680 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !11, line: 15, baseType: !1681)
!1681 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!1682 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !1676, file: !1553, line: 119, baseType: !1680, size: 16, offset: 48)
!1683 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !1676, file: !1553, line: 120, baseType: !1680, size: 16, offset: 64)
!1684 = !DIDerivedType(tag: DW_TAG_member, name: "ms", scope: !1676, file: !1553, line: 121, baseType: !1680, size: 16, offset: 80)
!1685 = !DIDerivedType(tag: DW_TAG_member, name: "timeLeft", scope: !1676, file: !1553, line: 122, baseType: !1680, size: 16, offset: 96)
!1686 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !1676, file: !1553, line: 123, baseType: !1680, size: 16, offset: 112)
!1687 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !1662, file: !1553, line: 232, baseType: !37, size: 32, offset: 544)
!1688 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !1558, file: !1553, line: 256, baseType: !1689, size: 896, offset: 52224)
!1689 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEvents", file: !1553, line: 249, baseType: !1690)
!1690 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEvents", file: !1553, line: 243, size: 896, elements: !1691)
!1691 = !{!1692, !1693, !1694, !1703, !1704}
!1692 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !1690, file: !1553, line: 244, baseType: !37, size: 32)
!1693 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !1690, file: !1553, line: 245, baseType: !37, size: 32, offset: 32)
!1694 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !1690, file: !1553, line: 246, baseType: !1695, size: 768, offset: 64)
!1695 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1696, size: 768, elements: !205)
!1696 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEventSet", file: !1553, line: 240, baseType: !1697)
!1697 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEventSet", file: !1553, line: 236, size: 384, elements: !1698)
!1698 = !{!1699, !1701, !1702}
!1699 = !DIDerivedType(tag: DW_TAG_member, name: "now", scope: !1697, file: !1553, line: 237, baseType: !1700, size: 128)
!1700 = !DICompositeType(tag: DW_TAG_array_type, baseType: !75, size: 128, elements: !205)
!1701 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !1697, file: !1553, line: 238, baseType: !1700, size: 128, offset: 128)
!1702 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !1697, file: !1553, line: 239, baseType: !1700, size: 128, offset: 256)
!1703 = !DIDerivedType(tag: DW_TAG_member, name: "interrupt", scope: !1690, file: !1553, line: 247, baseType: !37, size: 32, offset: 832)
!1704 = !DIDerivedType(tag: DW_TAG_member, name: "waitFlag", scope: !1690, file: !1553, line: 248, baseType: !37, size: 32, offset: 864)
!1705 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1558, file: !1553, line: 257, baseType: !75, size: 64, offset: 53120)
!1706 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !1558, file: !1553, line: 258, baseType: !37, size: 32, offset: 53184)
!1707 = !DIDerivedType(tag: DW_TAG_member, name: "unk19FC", scope: !1558, file: !1553, line: 259, baseType: !37, size: 32, offset: 53216)
!1708 = !DISubprogram(name: "Battle_IsSplitScreen", scope: !1553, file: !1553, line: 269, type: !462, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1709 = !DILocation(line: 0, scope: !1533)
!1710 = !DILocation(line: 795, column: 9, scope: !1540)
!1711 = !DILocation(line: 795, column: 19, scope: !1540, atomGroup: 2, atomRank: 2)
!1712 = !DILocation(line: 795, column: 19, scope: !1540, atomGroup: 2, atomRank: 1)
!1713 = !DILocation(line: 796, column: 27, scope: !1544)
!1714 = !DILocation(line: 796, column: 33, scope: !1544)
!1715 = !DILocation(line: 796, column: 39, scope: !1544, atomGroup: 3, atomRank: 2)
!1716 = !DILocation(line: 797, column: 5, scope: !1544)
!1717 = !DILocation(line: 798, column: 5, scope: !1533, atomGroup: 5, atomRank: 1)
!1718 = distinct !DISubprogram(name: "EftWeather_SetCount", scope: !44, file: !44, line: 654, type: !1719, scopeLine: 654, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1721, keyInstructions: true)
!1719 = !DISubroutineType(types: !1720)
!1720 = !{null, !37}
!1721 = !{!1722}
!1722 = !DILocalVariable(name: "count", arg: 1, scope: !1718, file: !44, line: 654, type: !37)
!1723 = !DILocation(line: 0, scope: !1718)
!1724 = !DILocation(line: 655, column: 9, scope: !1725)
!1725 = distinct !DILexicalBlock(scope: !1718, file: !44, line: 655, column: 9)
!1726 = !DILocation(line: 655, column: 21, scope: !1725, atomGroup: 1, atomRank: 2)
!1727 = !DILocation(line: 655, column: 21, scope: !1725, atomGroup: 1, atomRank: 1)
!1728 = !DILocation(line: 656, column: 22, scope: !1729)
!1729 = distinct !DILexicalBlock(scope: !1725, file: !44, line: 655, column: 27)
!1730 = !DILocation(line: 656, column: 28, scope: !1729, atomGroup: 2, atomRank: 1)
!1731 = !DILocation(line: 657, column: 5, scope: !1729)
!1732 = !DILocation(line: 658, column: 1, scope: !1718, atomGroup: 3, atomRank: 1)
!1733 = distinct !DISubprogram(name: "EftWeather_GetCount", scope: !44, file: !44, line: 661, type: !462, scopeLine: 661, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1734 = !DILocation(line: 662, column: 9, scope: !1735)
!1735 = distinct !DILexicalBlock(scope: !1733, file: !44, line: 662, column: 9)
!1736 = !DILocation(line: 662, column: 21, scope: !1735, atomGroup: 1, atomRank: 2)
!1737 = !DILocation(line: 662, column: 21, scope: !1735, atomGroup: 1, atomRank: 1)
!1738 = !DILocation(line: 663, column: 29, scope: !1739)
!1739 = distinct !DILexicalBlock(scope: !1735, file: !44, line: 662, column: 27)
!1740 = !DILocation(line: 663, column: 29, scope: !1739, atomGroup: 2, atomRank: 2)
!1741 = !DILocation(line: 663, column: 9, scope: !1739, atomGroup: 2, atomRank: 1)
!1742 = !DILocation(line: 0, scope: !1733)
!1743 = !DILocation(line: 666, column: 1, scope: !1733, atomGroup: 4, atomRank: 1)
!1744 = distinct !DISubprogram(name: "EftWeather_SetFlags", scope: !44, file: !44, line: 669, type: !1719, scopeLine: 669, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1745, keyInstructions: true)
!1745 = !{!1746}
!1746 = !DILocalVariable(name: "flags", arg: 1, scope: !1744, file: !44, line: 669, type: !37)
!1747 = !DILocation(line: 0, scope: !1744)
!1748 = !DILocation(line: 670, column: 9, scope: !1749)
!1749 = distinct !DILexicalBlock(scope: !1744, file: !44, line: 670, column: 9)
!1750 = !DILocation(line: 670, column: 21, scope: !1749, atomGroup: 1, atomRank: 2)
!1751 = !DILocation(line: 670, column: 21, scope: !1749, atomGroup: 1, atomRank: 1)
!1752 = !DILocation(line: 671, column: 22, scope: !1753)
!1753 = distinct !DILexicalBlock(scope: !1749, file: !44, line: 670, column: 27)
!1754 = !DILocation(line: 671, column: 28, scope: !1753, atomGroup: 2, atomRank: 1)
!1755 = !DILocation(line: 672, column: 5, scope: !1753)
!1756 = !DILocation(line: 673, column: 1, scope: !1744, atomGroup: 3, atomRank: 1)
!1757 = distinct !DISubprogram(name: "EftWeather_GetFlags", scope: !44, file: !44, line: 676, type: !462, scopeLine: 676, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1758 = !DILocation(line: 677, column: 9, scope: !1759)
!1759 = distinct !DILexicalBlock(scope: !1757, file: !44, line: 677, column: 9)
!1760 = !DILocation(line: 677, column: 21, scope: !1759, atomGroup: 1, atomRank: 2)
!1761 = !DILocation(line: 677, column: 21, scope: !1759, atomGroup: 1, atomRank: 1)
!1762 = !DILocation(line: 678, column: 29, scope: !1763)
!1763 = distinct !DILexicalBlock(scope: !1759, file: !44, line: 677, column: 27)
!1764 = !DILocation(line: 678, column: 29, scope: !1763, atomGroup: 2, atomRank: 2)
!1765 = !DILocation(line: 678, column: 9, scope: !1763, atomGroup: 2, atomRank: 1)
!1766 = !DILocation(line: 0, scope: !1757)
!1767 = !DILocation(line: 681, column: 1, scope: !1757, atomGroup: 4, atomRank: 1)
!1768 = distinct !DISubprogram(name: "EftWeather_GetWindPtr", scope: !44, file: !44, line: 684, type: !1769, scopeLine: 684, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1769 = !DISubroutineType(types: !1770)
!1770 = !{!634}
!1771 = !DILocation(line: 685, column: 9, scope: !1772)
!1772 = distinct !DILexicalBlock(scope: !1768, file: !44, line: 685, column: 9)
!1773 = !DILocation(line: 685, column: 21, scope: !1772, atomGroup: 1, atomRank: 2)
!1774 = !DILocation(line: 685, column: 21, scope: !1772, atomGroup: 1, atomRank: 1)
!1775 = !DILocation(line: 689, column: 1, scope: !1768, atomGroup: 4, atomRank: 1)
!1776 = distinct !DISubprogram(name: "EftWeather_SetSize", scope: !44, file: !44, line: 692, type: !1777, scopeLine: 692, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1779, keyInstructions: true)
!1777 = !DISubroutineType(types: !1778)
!1778 = !{null, !30}
!1779 = !{!1780}
!1780 = !DILocalVariable(name: "size", arg: 1, scope: !1776, file: !44, line: 692, type: !30)
!1781 = !DILocation(line: 0, scope: !1776)
!1782 = !DILocation(line: 693, column: 9, scope: !1783)
!1783 = distinct !DILexicalBlock(scope: !1776, file: !44, line: 693, column: 9)
!1784 = !DILocation(line: 693, column: 21, scope: !1783, atomGroup: 1, atomRank: 2)
!1785 = !DILocation(line: 693, column: 21, scope: !1783, atomGroup: 1, atomRank: 1)
!1786 = !DILocation(line: 694, column: 22, scope: !1787)
!1787 = distinct !DILexicalBlock(scope: !1783, file: !44, line: 693, column: 27)
!1788 = !DILocation(line: 694, column: 27, scope: !1787, atomGroup: 2, atomRank: 1)
!1789 = !DILocation(line: 695, column: 5, scope: !1787)
!1790 = !DILocation(line: 696, column: 1, scope: !1776, atomGroup: 3, atomRank: 1)
!1791 = distinct !DISubprogram(name: "EftWeather_GetSize", scope: !44, file: !44, line: 699, type: !1792, scopeLine: 699, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1792 = !DISubroutineType(types: !1793)
!1793 = !{!30}
!1794 = !DILocation(line: 700, column: 9, scope: !1795)
!1795 = distinct !DILexicalBlock(scope: !1791, file: !44, line: 700, column: 9)
!1796 = !DILocation(line: 700, column: 21, scope: !1795, atomGroup: 1, atomRank: 2)
!1797 = !DILocation(line: 700, column: 21, scope: !1795, atomGroup: 1, atomRank: 1)
!1798 = !DILocation(line: 701, column: 29, scope: !1799)
!1799 = distinct !DILexicalBlock(scope: !1795, file: !44, line: 700, column: 27)
!1800 = !DILocation(line: 701, column: 29, scope: !1799, atomGroup: 2, atomRank: 2)
!1801 = !DILocation(line: 701, column: 9, scope: !1799, atomGroup: 2, atomRank: 1)
!1802 = !DILocation(line: 0, scope: !1791)
!1803 = !DILocation(line: 704, column: 1, scope: !1791, atomGroup: 4, atomRank: 1)
!1804 = distinct !DISubprogram(name: "EftWeather_SetColor", scope: !44, file: !44, line: 707, type: !1805, scopeLine: 707, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1807, keyInstructions: true)
!1805 = !DISubroutineType(types: !1806)
!1806 = !{null, !10, !10, !10}
!1807 = !{!1808, !1809, !1810}
!1808 = !DILocalVariable(name: "r", arg: 1, scope: !1804, file: !44, line: 707, type: !10)
!1809 = !DILocalVariable(name: "g", arg: 2, scope: !1804, file: !44, line: 707, type: !10)
!1810 = !DILocalVariable(name: "b", arg: 3, scope: !1804, file: !44, line: 707, type: !10)
!1811 = !DILocation(line: 0, scope: !1804)
!1812 = !DILocation(line: 708, column: 9, scope: !1813)
!1813 = distinct !DILexicalBlock(scope: !1804, file: !44, line: 708, column: 9)
!1814 = !DILocation(line: 708, column: 21, scope: !1813, atomGroup: 1, atomRank: 2)
!1815 = !DILocation(line: 708, column: 21, scope: !1813, atomGroup: 1, atomRank: 1)
!1816 = !DILocation(line: 709, column: 33, scope: !1817, atomGroup: 2, atomRank: 2)
!1817 = distinct !DILexicalBlock(scope: !1813, file: !44, line: 708, column: 27)
!1818 = !DILocation(line: 709, column: 22, scope: !1817)
!1819 = !DILocation(line: 709, column: 31, scope: !1817, atomGroup: 2, atomRank: 1)
!1820 = !DILocation(line: 710, column: 33, scope: !1817, atomGroup: 3, atomRank: 2)
!1821 = !DILocation(line: 710, column: 9, scope: !1817)
!1822 = !DILocation(line: 710, column: 31, scope: !1817, atomGroup: 3, atomRank: 1)
!1823 = !DILocation(line: 711, column: 33, scope: !1817, atomGroup: 4, atomRank: 2)
!1824 = !DILocation(line: 711, column: 9, scope: !1817)
!1825 = !DILocation(line: 711, column: 31, scope: !1817, atomGroup: 4, atomRank: 1)
!1826 = !DILocation(line: 712, column: 5, scope: !1817)
!1827 = !DILocation(line: 713, column: 1, scope: !1804, atomGroup: 5, atomRank: 1)
!1828 = distinct !DISubprogram(name: "EftWeather_GetColor", scope: !44, file: !44, line: 716, type: !1434, scopeLine: 716, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1829, keyInstructions: true)
!1829 = !{!1830}
!1830 = !DILocalVariable(name: "out", arg: 1, scope: !1828, file: !44, line: 716, type: !685)
!1831 = !DILocation(line: 0, scope: !1828)
!1832 = !DILocation(line: 717, column: 9, scope: !1833)
!1833 = distinct !DILexicalBlock(scope: !1828, file: !44, line: 717, column: 9)
!1834 = !DILocation(line: 717, column: 21, scope: !1833, atomGroup: 1, atomRank: 2)
!1835 = !DILocation(line: 717, column: 21, scope: !1833, atomGroup: 1, atomRank: 1)
!1836 = !DILocation(line: 718, column: 31, scope: !1837)
!1837 = distinct !DILexicalBlock(scope: !1833, file: !44, line: 717, column: 27)
!1838 = !DILocation(line: 718, column: 18, scope: !1837, atomGroup: 2, atomRank: 2)
!1839 = !DILocation(line: 718, column: 16, scope: !1837, atomGroup: 2, atomRank: 1)
!1840 = !DILocation(line: 719, column: 18, scope: !1837)
!1841 = !DILocation(line: 719, column: 18, scope: !1837, atomGroup: 3, atomRank: 2)
!1842 = !DILocation(line: 719, column: 9, scope: !1837)
!1843 = !DILocation(line: 719, column: 16, scope: !1837, atomGroup: 3, atomRank: 1)
!1844 = !DILocation(line: 720, column: 18, scope: !1837)
!1845 = !DILocation(line: 720, column: 18, scope: !1837, atomGroup: 4, atomRank: 2)
!1846 = !DILocation(line: 720, column: 9, scope: !1837)
!1847 = !DILocation(line: 720, column: 16, scope: !1837, atomGroup: 4, atomRank: 1)
!1848 = !DILocation(line: 721, column: 9, scope: !1837)
!1849 = !DILocation(line: 721, column: 16, scope: !1837, atomGroup: 5, atomRank: 1)
!1850 = !DILocation(line: 722, column: 5, scope: !1837)
!1851 = !DILocation(line: 723, column: 1, scope: !1828, atomGroup: 6, atomRank: 1)
!1852 = distinct !DISubprogram(name: "EftWeather_SetWind", scope: !44, file: !44, line: 726, type: !1853, scopeLine: 726, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1855, keyInstructions: true)
!1853 = !DISubroutineType(types: !1854)
!1854 = !{null, !30, !30, !30}
!1855 = !{!1856, !1857, !1858}
!1856 = !DILocalVariable(name: "x", arg: 1, scope: !1852, file: !44, line: 726, type: !30)
!1857 = !DILocalVariable(name: "y", arg: 2, scope: !1852, file: !44, line: 726, type: !30)
!1858 = !DILocalVariable(name: "z", arg: 3, scope: !1852, file: !44, line: 726, type: !30)
!1859 = !DILocation(line: 0, scope: !1852)
!1860 = !DILocation(line: 727, column: 9, scope: !1861)
!1861 = distinct !DILexicalBlock(scope: !1852, file: !44, line: 727, column: 9)
!1862 = !DILocation(line: 727, column: 21, scope: !1861, atomGroup: 1, atomRank: 2)
!1863 = !DILocation(line: 727, column: 21, scope: !1861, atomGroup: 1, atomRank: 1)
!1864 = !DILocation(line: 728, column: 22, scope: !1865)
!1865 = distinct !DILexicalBlock(scope: !1861, file: !44, line: 727, column: 27)
!1866 = !DILocation(line: 728, column: 29, scope: !1865, atomGroup: 2, atomRank: 1)
!1867 = !DILocation(line: 729, column: 9, scope: !1865)
!1868 = !DILocation(line: 729, column: 27, scope: !1865)
!1869 = !DILocation(line: 729, column: 29, scope: !1865, atomGroup: 3, atomRank: 1)
!1870 = !DILocation(line: 730, column: 9, scope: !1865)
!1871 = !DILocation(line: 730, column: 27, scope: !1865)
!1872 = !DILocation(line: 730, column: 29, scope: !1865, atomGroup: 4, atomRank: 1)
!1873 = !DILocation(line: 731, column: 5, scope: !1865)
!1874 = !DILocation(line: 732, column: 1, scope: !1852, atomGroup: 5, atomRank: 1)
!1875 = distinct !DISubprogram(name: "EftWeather_GetWind", scope: !44, file: !44, line: 735, type: !1876, scopeLine: 735, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1878, keyInstructions: true)
!1876 = !DISubroutineType(types: !1877)
!1877 = !{null, !634}
!1878 = !{!1879}
!1879 = !DILocalVariable(name: "out", arg: 1, scope: !1875, file: !44, line: 735, type: !634)
!1880 = !DILocation(line: 0, scope: !1875)
!1881 = !DILocation(line: 736, column: 9, scope: !1882)
!1882 = distinct !DILexicalBlock(scope: !1875, file: !44, line: 736, column: 9)
!1883 = !DILocation(line: 736, column: 21, scope: !1882, atomGroup: 1, atomRank: 2)
!1884 = !DILocation(line: 736, column: 21, scope: !1882, atomGroup: 1, atomRank: 1)
!1885 = !DILocation(line: 737, column: 36, scope: !1886)
!1886 = distinct !DILexicalBlock(scope: !1882, file: !44, line: 736, column: 27)
!1887 = !DILocation(line: 737, column: 41, scope: !1886)
!1888 = !DILocation(line: 737, column: 62, scope: !1886)
!1889 = !DILocation(line: 737, column: 83, scope: !1886)
!1890 = !DILocation(line: 737, column: 9, scope: !1886)
!1891 = !DILocation(line: 738, column: 5, scope: !1886)
!1892 = !DILocation(line: 739, column: 1, scope: !1875, atomGroup: 2, atomRank: 1)
!1893 = distinct !DISubprogram(name: "EftWeather_SetCount2", scope: !44, file: !44, line: 742, type: !1719, scopeLine: 742, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1894, keyInstructions: true)
!1894 = !{!1895}
!1895 = !DILocalVariable(name: "count", arg: 1, scope: !1893, file: !44, line: 742, type: !37)
!1896 = !DILocation(line: 0, scope: !1893)
!1897 = !DILocation(line: 743, column: 9, scope: !1898)
!1898 = distinct !DILexicalBlock(scope: !1893, file: !44, line: 743, column: 9)
!1899 = !DILocation(line: 743, column: 21, scope: !1898, atomGroup: 1, atomRank: 2)
!1900 = !DILocation(line: 743, column: 21, scope: !1898, atomGroup: 1, atomRank: 1)
!1901 = !DILocation(line: 744, column: 22, scope: !1902)
!1902 = distinct !DILexicalBlock(scope: !1898, file: !44, line: 743, column: 27)
!1903 = !DILocation(line: 744, column: 28, scope: !1902, atomGroup: 2, atomRank: 1)
!1904 = !DILocation(line: 745, column: 5, scope: !1902)
!1905 = !DILocation(line: 746, column: 1, scope: !1893, atomGroup: 3, atomRank: 1)
!1906 = distinct !DISubprogram(name: "EftWeather_GetCount2", scope: !44, file: !44, line: 749, type: !462, scopeLine: 749, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1907 = !DILocation(line: 750, column: 9, scope: !1908)
!1908 = distinct !DILexicalBlock(scope: !1906, file: !44, line: 750, column: 9)
!1909 = !DILocation(line: 750, column: 21, scope: !1908, atomGroup: 1, atomRank: 2)
!1910 = !DILocation(line: 750, column: 21, scope: !1908, atomGroup: 1, atomRank: 1)
!1911 = !DILocation(line: 751, column: 29, scope: !1912)
!1912 = distinct !DILexicalBlock(scope: !1908, file: !44, line: 750, column: 27)
!1913 = !DILocation(line: 751, column: 29, scope: !1912, atomGroup: 2, atomRank: 2)
!1914 = !DILocation(line: 751, column: 9, scope: !1912, atomGroup: 2, atomRank: 1)
!1915 = !DILocation(line: 0, scope: !1906)
!1916 = !DILocation(line: 754, column: 1, scope: !1906, atomGroup: 4, atomRank: 1)
!1917 = distinct !DISubprogram(name: "EftWeather_SetFlags2", scope: !44, file: !44, line: 757, type: !1719, scopeLine: 757, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1918, keyInstructions: true)
!1918 = !{!1919}
!1919 = !DILocalVariable(name: "flags", arg: 1, scope: !1917, file: !44, line: 757, type: !37)
!1920 = !DILocation(line: 0, scope: !1917)
!1921 = !DILocation(line: 758, column: 9, scope: !1922)
!1922 = distinct !DILexicalBlock(scope: !1917, file: !44, line: 758, column: 9)
!1923 = !DILocation(line: 758, column: 21, scope: !1922, atomGroup: 1, atomRank: 2)
!1924 = !DILocation(line: 758, column: 21, scope: !1922, atomGroup: 1, atomRank: 1)
!1925 = !DILocation(line: 759, column: 22, scope: !1926)
!1926 = distinct !DILexicalBlock(scope: !1922, file: !44, line: 758, column: 27)
!1927 = !DILocation(line: 759, column: 28, scope: !1926, atomGroup: 2, atomRank: 1)
!1928 = !DILocation(line: 760, column: 5, scope: !1926)
!1929 = !DILocation(line: 761, column: 1, scope: !1917, atomGroup: 3, atomRank: 1)
!1930 = distinct !DISubprogram(name: "EftWeather_GetFlags2", scope: !44, file: !44, line: 764, type: !462, scopeLine: 764, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1931 = !DILocation(line: 765, column: 9, scope: !1932)
!1932 = distinct !DILexicalBlock(scope: !1930, file: !44, line: 765, column: 9)
!1933 = !DILocation(line: 765, column: 21, scope: !1932, atomGroup: 1, atomRank: 2)
!1934 = !DILocation(line: 765, column: 21, scope: !1932, atomGroup: 1, atomRank: 1)
!1935 = !DILocation(line: 766, column: 29, scope: !1936)
!1936 = distinct !DILexicalBlock(scope: !1932, file: !44, line: 765, column: 27)
!1937 = !DILocation(line: 766, column: 29, scope: !1936, atomGroup: 2, atomRank: 2)
!1938 = !DILocation(line: 766, column: 9, scope: !1936, atomGroup: 2, atomRank: 1)
!1939 = !DILocation(line: 0, scope: !1930)
!1940 = !DILocation(line: 769, column: 1, scope: !1930, atomGroup: 4, atomRank: 1)
!1941 = distinct !DISubprogram(name: "EftWeather_SetEnabled", scope: !44, file: !44, line: 772, type: !1719, scopeLine: 772, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1942, keyInstructions: true)
!1942 = !{!1943}
!1943 = !DILocalVariable(name: "on", arg: 1, scope: !1941, file: !44, line: 772, type: !37)
!1944 = !DILocation(line: 0, scope: !1941)
!1945 = !DILocation(line: 773, column: 9, scope: !1946)
!1946 = distinct !DILexicalBlock(scope: !1941, file: !44, line: 773, column: 9)
!1947 = !DILocation(line: 773, column: 21, scope: !1946, atomGroup: 1, atomRank: 2)
!1948 = !DILocation(line: 773, column: 21, scope: !1946, atomGroup: 1, atomRank: 1)
!1949 = !DILocation(line: 774, column: 22, scope: !1950)
!1950 = distinct !DILexicalBlock(scope: !1946, file: !44, line: 773, column: 27)
!1951 = !DILocation(line: 774, column: 30, scope: !1950, atomGroup: 2, atomRank: 1)
!1952 = !DILocation(line: 775, column: 5, scope: !1950)
!1953 = !DILocation(line: 776, column: 1, scope: !1941, atomGroup: 3, atomRank: 1)
!1954 = distinct !DISubprogram(name: "EftStage_Recreate", scope: !44, file: !44, line: 779, type: !829, scopeLine: 779, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1955 = !DILocation(line: 780, column: 5, scope: !1954)
!1956 = !DILocation(line: 781, column: 5, scope: !1954)
!1957 = !DILocation(line: 782, column: 5, scope: !1954)
!1958 = !DILocation(line: 783, column: 1, scope: !1954, atomGroup: 1, atomRank: 1)
!1959 = !DISubprogram(name: "BtlScene_FreeLayer0", scope: !805, file: !805, line: 155, type: !829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1960 = !DISubprogram(name: "BtlScene_CreateLayer0", scope: !805, file: !805, line: 156, type: !829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1961 = !DISubprogram(name: "EftGndDust_InitTemplate", scope: !44, file: !44, line: 90, type: !829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1962 = distinct !DISubprogram(name: "EftStage_ResetAll", scope: !44, file: !44, line: 786, type: !829, scopeLine: 786, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1963 = !DILocation(line: 787, column: 5, scope: !1962)
!1964 = !DILocation(line: 836, column: 9, scope: !1965, inlinedAt: !1967)
!1965 = distinct !DILexicalBlock(scope: !1966, file: !44, line: 836, column: 9)
!1966 = distinct !DISubprogram(name: "EftStage_FreeKinds", scope: !44, file: !44, line: 835, type: !829, scopeLine: 835, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1967 = distinct !DILocation(line: 788, column: 5, scope: !1962)
!1968 = !DILocation(line: 836, column: 20, scope: !1965, inlinedAt: !1967)
!1969 = !DILocation(line: 836, column: 25, scope: !1965, inlinedAt: !1967, atomGroup: 1, atomRank: 2)
!1970 = !DILocation(line: 836, column: 25, scope: !1965, inlinedAt: !1967, atomGroup: 1, atomRank: 1)
!1971 = !DILocation(line: 837, column: 9, scope: !1972, inlinedAt: !1967)
!1972 = distinct !DILexicalBlock(scope: !1965, file: !44, line: 836, column: 31)
!1973 = !DILocation(line: 838, column: 34, scope: !1972, inlinedAt: !1967)
!1974 = !DILocation(line: 838, column: 45, scope: !1972, inlinedAt: !1967)
!1975 = !DILocation(line: 838, column: 9, scope: !1972, inlinedAt: !1967)
!1976 = !DILocation(line: 839, column: 9, scope: !1972, inlinedAt: !1967)
!1977 = !DILocation(line: 839, column: 25, scope: !1972, inlinedAt: !1967, atomGroup: 2, atomRank: 1)
!1978 = !DILocation(line: 840, column: 5, scope: !1972, inlinedAt: !1967)
!1979 = !DILocation(line: 789, column: 1, scope: !1962, atomGroup: 1, atomRank: 1)
!1980 = !DISubprogram(name: "BtlScene_Reset", scope: !805, file: !805, line: 133, type: !1719, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1981 = !DILocation(line: 836, column: 9, scope: !1965)
!1982 = !DILocation(line: 836, column: 20, scope: !1965)
!1983 = !DILocation(line: 836, column: 25, scope: !1965, atomGroup: 1, atomRank: 2)
!1984 = !DILocation(line: 836, column: 25, scope: !1965, atomGroup: 1, atomRank: 1)
!1985 = !DILocation(line: 837, column: 9, scope: !1972)
!1986 = !DILocation(line: 838, column: 34, scope: !1972)
!1987 = !DILocation(line: 838, column: 45, scope: !1972)
!1988 = !DILocation(line: 838, column: 9, scope: !1972)
!1989 = !DILocation(line: 839, column: 9, scope: !1972)
!1990 = !DILocation(line: 839, column: 25, scope: !1972, atomGroup: 2, atomRank: 1)
!1991 = !DILocation(line: 840, column: 5, scope: !1972)
!1992 = !DILocation(line: 841, column: 1, scope: !1966, atomGroup: 3, atomRank: 1)
!1993 = distinct !DISubprogram(name: "EftStage_SetDrawOn", scope: !44, file: !44, line: 802, type: !1719, scopeLine: 802, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1994, keyInstructions: true)
!1994 = !{!1995}
!1995 = !DILocalVariable(name: "on", arg: 1, scope: !1993, file: !44, line: 802, type: !37)
!1996 = !DILocation(line: 0, scope: !1993)
!1997 = !DILocation(line: 803, column: 9, scope: !1998)
!1998 = distinct !DILexicalBlock(scope: !1993, file: !44, line: 803, column: 9)
!1999 = !DILocation(line: 803, column: 19, scope: !1998, atomGroup: 1, atomRank: 2)
!2000 = !DILocation(line: 803, column: 19, scope: !1998, atomGroup: 1, atomRank: 1)
!2001 = !DILocation(line: 804, column: 13, scope: !2002, atomGroup: 2, atomRank: 2)
!2002 = distinct !DILexicalBlock(scope: !2003, file: !44, line: 804, column: 13)
!2003 = distinct !DILexicalBlock(scope: !1998, file: !44, line: 803, column: 25)
!2004 = !DILocation(line: 0, scope: !2002)
!2005 = !DILocation(line: 804, column: 13, scope: !2002, atomGroup: 2, atomRank: 1)
!2006 = !DILocation(line: 810, column: 1, scope: !1993, atomGroup: 5, atomRank: 1)
!2007 = distinct !DISubprogram(name: "EftStage_Init", scope: !44, file: !44, line: 813, type: !230, scopeLine: 813, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2008, keyInstructions: true)
!2008 = !{!2009, !2010, !2012}
!2009 = !DILocalVariable(name: "task", arg: 1, scope: !2007, file: !44, line: 813, type: !218)
!2010 = !DILocalVariable(name: "__r2l7", scope: !2011, file: !44, line: 815, type: !76)
!2011 = distinct !DILexicalBlock(scope: !2007, file: !44, line: 815, column: 18)
!2012 = !DILocalVariable(name: "__r2l8", scope: !2011, file: !44, line: 815, type: !37)
!2013 = !DILocation(line: 0, scope: !2007)
!2014 = !DILocation(line: 814, column: 5, scope: !2007)
!2015 = !DILocation(line: 0, scope: !2011)
!2016 = !DILocation(line: 815, column: 83, scope: !2011, atomGroup: 3, atomRank: 2)
!2017 = !DILocation(line: 815, column: 106, scope: !2011, atomGroup: 1, atomRank: 2)
!2018 = !DILocation(line: 815, column: 17, scope: !2007, atomGroup: 1, atomRank: 2)
!2019 = !DILocation(line: 815, column: 15, scope: !2007, atomGroup: 1, atomRank: 1)
!2020 = !DILocation(line: 816, column: 5, scope: !2007)
!2021 = !DILocation(line: 817, column: 23, scope: !2007, atomGroup: 4, atomRank: 2)
!2022 = !DILocation(line: 817, column: 5, scope: !2007)
!2023 = !DILocation(line: 817, column: 16, scope: !2007)
!2024 = !DILocation(line: 817, column: 21, scope: !2007, atomGroup: 4, atomRank: 1)
!2025 = !DILocation(line: 818, column: 5, scope: !2007)
!2026 = !DILocation(line: 0, scope: !1993, inlinedAt: !2027)
!2027 = distinct !DILocation(line: 819, column: 5, scope: !2007)
!2028 = !DILocation(line: 803, column: 9, scope: !1998, inlinedAt: !2027)
!2029 = !DILocation(line: 803, column: 19, scope: !1998, inlinedAt: !2027, atomGroup: 1, atomRank: 2)
!2030 = !DILocation(line: 803, column: 19, scope: !1998, inlinedAt: !2027, atomGroup: 1, atomRank: 1)
!2031 = !DILocation(line: 0, scope: !2002, inlinedAt: !2027)
!2032 = !DILocation(line: 804, column: 13, scope: !2002, inlinedAt: !2027, atomGroup: 2, atomRank: 1)
!2033 = !DILocation(line: 810, column: 1, scope: !1993, inlinedAt: !2027, atomGroup: 5, atomRank: 1)
!2034 = !DILocation(line: 820, column: 1, scope: !2007, atomGroup: 5, atomRank: 1)
!2035 = !DISubprogram(name: "BtlPool_SetCurrent", scope: !811, file: !811, line: 48, type: !1719, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2036 = distinct !DISubprogram(name: "EftStage_CreateKinds", scope: !44, file: !44, line: 844, type: !829, scopeLine: 844, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2037, keyInstructions: true)
!2037 = !{!2038, !2047}
!2038 = !DILocalVariable(name: "kind", scope: !2036, file: !44, line: 845, type: !2039)
!2039 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2040, size: 32)
!2040 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftStageKind", file: !5, line: 192, baseType: !2041)
!2041 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftStageKind", file: !5, line: 189, size: 64, elements: !2042)
!2042 = !{!2043, !2046}
!2043 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !2041, file: !5, line: 190, baseType: !2044, size: 32)
!2044 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2045, size: 32)
!2045 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTaskClass", file: !5, line: 69, baseType: !226)
!2046 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !2041, file: !5, line: 191, baseType: !37, size: 32, offset: 32)
!2047 = !DILocalVariable(name: "i", scope: !2036, file: !44, line: 846, type: !37)
!2048 = !DILocation(line: 848, column: 9, scope: !2049)
!2049 = distinct !DILexicalBlock(scope: !2036, file: !44, line: 848, column: 9)
!2050 = !DILocation(line: 848, column: 20, scope: !2049)
!2051 = !DILocation(line: 848, column: 25, scope: !2049, atomGroup: 1, atomRank: 2)
!2052 = !DILocation(line: 848, column: 25, scope: !2049, atomGroup: 1, atomRank: 1)
!2053 = !DILocation(line: 849, column: 62, scope: !2054)
!2054 = distinct !DILexicalBlock(scope: !2049, file: !44, line: 848, column: 31)
!2055 = !DILocation(line: 849, column: 51, scope: !2054)
!2056 = !DILocation(line: 849, column: 27, scope: !2054, atomGroup: 2, atomRank: 3)
!2057 = !DILocation(line: 849, column: 27, scope: !2054, atomGroup: 2, atomRank: 2)
!2058 = !DILocation(line: 849, column: 9, scope: !2054)
!2059 = !DILocation(line: 849, column: 25, scope: !2054, atomGroup: 2, atomRank: 1)
!2060 = !DILocation(line: 0, scope: !2036)
!2061 = !DILocation(line: 851, column: 9, scope: !2054, atomGroup: 111, atomRank: 1)
!2062 = !DILocation(line: 852, column: 23, scope: !2063)
!2063 = distinct !DILexicalBlock(scope: !2064, file: !44, line: 852, column: 17)
!2064 = distinct !DILexicalBlock(scope: !2065, file: !44, line: 851, column: 34)
!2065 = distinct !DILexicalBlock(scope: !2054, file: !44, line: 851, column: 9)
!2066 = !DILocation(line: 852, column: 27, scope: !2063, atomGroup: 7, atomRank: 2)
!2067 = !DILocation(line: 852, column: 27, scope: !2063, atomGroup: 7, atomRank: 1)
!2068 = !DILocation(line: 853, column: 44, scope: !2069)
!2069 = distinct !DILexicalBlock(scope: !2070, file: !44, line: 853, column: 21)
!2070 = distinct !DILexicalBlock(scope: !2063, file: !44, line: 852, column: 33)
!2071 = !DILocation(line: 853, column: 21, scope: !2069)
!2072 = !DILocation(line: 853, column: 21, scope: !2069, atomGroup: 8, atomRank: 2)
!2073 = !DILocation(line: 853, column: 21, scope: !2069, atomGroup: 8, atomRank: 1)
!2074 = !DILocation(line: 854, column: 41, scope: !2075)
!2075 = distinct !DILexicalBlock(scope: !2069, file: !44, line: 853, column: 51)
!2076 = !DILocation(line: 854, column: 52, scope: !2075)
!2077 = !DILocation(line: 854, column: 64, scope: !2075)
!2078 = !DILocation(line: 854, column: 58, scope: !2075)
!2079 = !DILocation(line: 854, column: 21, scope: !2075)
!2080 = !DILocation(line: 855, column: 17, scope: !2075)
!2081 = !DILocation(line: 857, column: 17, scope: !2064, atomGroup: 9, atomRank: 2)
!2082 = !DILocation(line: 851, column: 30, scope: !2065, atomGroup: 10, atomRank: 2)
!2083 = !DILocation(line: 851, column: 23, scope: !2065, atomGroup: 5, atomRank: 1)
!2084 = !DILocation(line: 851, column: 9, scope: !2054, atomGroup: 6, atomRank: 1)
!2085 = distinct !{!2085, !2086, !2087}
!2086 = !DILocation(line: 851, column: 9, scope: !2054)
!2087 = !DILocation(line: 858, column: 9, scope: !2054)
!2088 = !DILocation(line: 950, column: 71, scope: !2089, inlinedAt: !2100)
!2089 = distinct !DISubprogram(name: "EftStage_LoadSprite", scope: !44, file: !44, line: 949, type: !462, scopeLine: 949, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2090, keyInstructions: true)
!2090 = !{!2091, !2092, !2098}
!2091 = !DILocalVariable(name: "pack", scope: !2089, file: !44, line: 950, type: !40)
!2092 = !DILocalVariable(name: "__r2l11", scope: !2093, file: !44, line: 959, type: !685)
!2093 = distinct !DILexicalBlock(scope: !2094, file: !44, line: 959, column: 14)
!2094 = distinct !DILexicalBlock(scope: !2095, file: !44, line: 958, column: 35)
!2095 = distinct !DILexicalBlock(scope: !2096, file: !44, line: 958, column: 13)
!2096 = distinct !DILexicalBlock(scope: !2097, file: !44, line: 952, column: 29)
!2097 = distinct !DILexicalBlock(scope: !2089, file: !44, line: 952, column: 9)
!2098 = !DILocalVariable(name: "__r2l12", scope: !2093, file: !44, line: 959, type: !2099)
!2099 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !693, size: 32)
!2100 = distinct !DILocation(line: 859, column: 9, scope: !2054)
!2101 = !DILocation(line: 950, column: 84, scope: !2089, inlinedAt: !2100)
!2102 = !DILocation(line: 950, column: 84, scope: !2089, inlinedAt: !2100, atomGroup: 1, atomRank: 2)
!2103 = !DILocation(line: 0, scope: !2089, inlinedAt: !2100)
!2104 = !DILocation(line: 952, column: 9, scope: !2097, inlinedAt: !2100)
!2105 = !DILocation(line: 952, column: 9, scope: !2097, inlinedAt: !2100, atomGroup: 2, atomRank: 2)
!2106 = !DILocation(line: 952, column: 9, scope: !2097, inlinedAt: !2100, atomGroup: 2, atomRank: 1)
!2107 = !DILocation(line: 953, column: 39, scope: !2108, inlinedAt: !2100)
!2108 = distinct !DILexicalBlock(scope: !2096, file: !44, line: 953, column: 13)
!2109 = !DILocation(line: 953, column: 13, scope: !2108, inlinedAt: !2100)
!2110 = !DILocation(line: 953, column: 51, scope: !2108, inlinedAt: !2100, atomGroup: 3, atomRank: 2)
!2111 = !DILocation(line: 0, scope: !2108, inlinedAt: !2100)
!2112 = !DILocation(line: 953, column: 51, scope: !2108, inlinedAt: !2100, atomGroup: 3, atomRank: 1)
!2113 = !DILocation(line: 958, column: 13, scope: !2095, inlinedAt: !2100)
!2114 = !DILocation(line: 958, column: 24, scope: !2095, inlinedAt: !2100)
!2115 = !DILocation(line: 958, column: 30, scope: !2095, inlinedAt: !2100)
!2116 = !DILocation(line: 958, column: 30, scope: !2095, inlinedAt: !2100, atomGroup: 6, atomRank: 2)
!2117 = !DILocation(line: 958, column: 30, scope: !2095, inlinedAt: !2100, atomGroup: 6, atomRank: 1)
!2118 = !DILocation(line: 959, column: 39, scope: !2093, inlinedAt: !2100, atomGroup: 7, atomRank: 2)
!2119 = !DILocation(line: 0, scope: !2093, inlinedAt: !2100)
!2120 = !DILocation(line: 959, column: 99, scope: !2093, inlinedAt: !2100)
!2121 = !DILocation(line: 959, column: 110, scope: !2093, inlinedAt: !2100, atomGroup: 8, atomRank: 2)
!2122 = !DILocation(line: 959, column: 135, scope: !2093, inlinedAt: !2100)
!2123 = !DILocation(line: 959, column: 119, scope: !2093, inlinedAt: !2100)
!2124 = !DILocation(line: 960, column: 9, scope: !2094, inlinedAt: !2100)
!2125 = !DILocation(line: 861, column: 1, scope: !2036, atomGroup: 12, atomRank: 1)
!2126 = distinct !DISubprogram(name: "EftStage_Term", scope: !44, file: !44, line: 823, type: !829, scopeLine: 823, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2127, keyInstructions: true)
!2127 = !{!2128, !2140}
!2128 = !DILocalVariable(name: "__r2l9", scope: !2129, file: !44, line: 825, type: !2130)
!2129 = distinct !DILexicalBlock(scope: !2126, file: !44, line: 825, column: 6)
!2130 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2131, size: 32)
!2131 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftStage", file: !5, line: 187, baseType: !2132)
!2132 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftStage", file: !5, line: 180, size: 704, elements: !2133)
!2133 = !{!2134, !2135, !2136, !2137, !2138, !2139}
!2134 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !2132, file: !5, line: 181, baseType: !246, size: 32)
!2135 = !DIDerivedType(tag: DW_TAG_member, name: "task", scope: !2132, file: !5, line: 182, baseType: !246, size: 32, offset: 32)
!2136 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2132, file: !5, line: 183, baseType: !37, size: 32, offset: 64)
!2137 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !2132, file: !5, line: 184, baseType: !37, size: 32, offset: 96)
!2138 = !DIDerivedType(tag: DW_TAG_member, name: "sprite", scope: !2132, file: !5, line: 185, baseType: !693, size: 128, offset: 128)
!2139 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !2132, file: !5, line: 186, baseType: !855, size: 448, offset: 256)
!2140 = !DILocalVariable(name: "__r2l10", scope: !2129, file: !44, line: 825, type: !37)
!2141 = !DILocation(line: 824, column: 5, scope: !2126)
!2142 = !DILocation(line: 825, column: 30, scope: !2129, atomGroup: 1, atomRank: 2)
!2143 = !DILocation(line: 0, scope: !2129)
!2144 = !DILocation(line: 825, column: 65, scope: !2129, atomGroup: 2, atomRank: 2)
!2145 = !DILocation(line: 825, column: 110, scope: !2129)
!2146 = !DILocation(line: 825, column: 88, scope: !2129)
!2147 = !DILocation(line: 826, column: 15, scope: !2126, atomGroup: 3, atomRank: 1)
!2148 = !DILocation(line: 827, column: 5, scope: !2126)
!2149 = !DILocation(line: 828, column: 1, scope: !2126, atomGroup: 4, atomRank: 1)
!2150 = !DISubprogram(name: "BtlPool_Reset", scope: !811, file: !811, line: 47, type: !1719, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2151 = distinct !DISubprogram(name: "EftStage_Update", scope: !44, file: !44, line: 831, type: !829, scopeLine: 831, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2152 = !DILocation(line: 832, column: 1, scope: !2151, atomGroup: 1, atomRank: 1)
!2153 = !DISubprogram(name: "BtlTask_DestroyChildList", scope: !44, file: !44, line: 47, type: !2154, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2154 = !DISubroutineType(types: !2155)
!2155 = !{null, !236}
!2156 = distinct !DISubprogram(name: "EftStage_HasKind", scope: !44, file: !44, line: 864, type: !282, scopeLine: 864, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2157, keyInstructions: true)
!2157 = !{!2158, !2159, !2160}
!2158 = !DILocalVariable(name: "kind", arg: 1, scope: !2156, file: !44, line: 864, type: !37)
!2159 = !DILocalVariable(name: "pack", scope: !2156, file: !44, line: 865, type: !40)
!2160 = !DILocalVariable(name: "ret", scope: !2156, file: !44, line: 866, type: !37)
!2161 = !DILocation(line: 0, scope: !2156)
!2162 = !DILocation(line: 865, column: 71, scope: !2156)
!2163 = !DILocation(line: 865, column: 84, scope: !2156)
!2164 = !DILocation(line: 865, column: 84, scope: !2156, atomGroup: 1, atomRank: 2)
!2165 = !DILocation(line: 868, column: 14, scope: !2166, atomGroup: 3, atomRank: 1)
!2166 = distinct !DILexicalBlock(scope: !2156, file: !44, line: 868, column: 9)
!2167 = !DILocation(line: 873, column: 39, scope: !2168)
!2168 = distinct !DILexicalBlock(scope: !2169, file: !44, line: 873, column: 13)
!2169 = distinct !DILexicalBlock(scope: !2156, file: !44, line: 871, column: 19)
!2170 = !DILocation(line: 873, column: 13, scope: !2168)
!2171 = !DILocation(line: 873, column: 48, scope: !2168, atomGroup: 6, atomRank: 2)
!2172 = !DILocation(line: 873, column: 48, scope: !2168, atomGroup: 6, atomRank: 1)
!2173 = !DILocation(line: 878, column: 39, scope: !2174)
!2174 = distinct !DILexicalBlock(scope: !2169, file: !44, line: 878, column: 13)
!2175 = !DILocation(line: 878, column: 13, scope: !2174)
!2176 = !DILocation(line: 878, column: 50, scope: !2174, atomGroup: 9, atomRank: 2)
!2177 = !DILocation(line: 878, column: 50, scope: !2174, atomGroup: 9, atomRank: 1)
!2178 = !DILocation(line: 883, column: 39, scope: !2179)
!2179 = distinct !DILexicalBlock(scope: !2169, file: !44, line: 883, column: 13)
!2180 = !DILocation(line: 883, column: 13, scope: !2179)
!2181 = !DILocation(line: 883, column: 50, scope: !2179, atomGroup: 12, atomRank: 2)
!2182 = !DILocation(line: 883, column: 50, scope: !2179, atomGroup: 12, atomRank: 1)
!2183 = !DILocation(line: 888, column: 39, scope: !2184)
!2184 = distinct !DILexicalBlock(scope: !2169, file: !44, line: 888, column: 13)
!2185 = !DILocation(line: 888, column: 13, scope: !2184)
!2186 = !DILocation(line: 888, column: 50, scope: !2184, atomGroup: 15, atomRank: 2)
!2187 = !DILocation(line: 888, column: 50, scope: !2184, atomGroup: 15, atomRank: 1)
!2188 = !DILocation(line: 893, column: 13, scope: !2189)
!2189 = distinct !DILexicalBlock(scope: !2169, file: !44, line: 893, column: 13)
!2190 = !DILocation(line: 893, column: 35, scope: !2189, atomGroup: 18, atomRank: 2)
!2191 = !DILocation(line: 893, column: 35, scope: !2189, atomGroup: 18, atomRank: 1)
!2192 = !DILocation(line: 898, column: 13, scope: !2193)
!2193 = distinct !DILexicalBlock(scope: !2169, file: !44, line: 898, column: 13)
!2194 = !DILocation(line: 898, column: 35, scope: !2193, atomGroup: 21, atomRank: 2)
!2195 = !DILocation(line: 898, column: 35, scope: !2193, atomGroup: 21, atomRank: 1)
!2196 = !DILocation(line: 903, column: 13, scope: !2197)
!2197 = distinct !DILexicalBlock(scope: !2169, file: !44, line: 903, column: 13)
!2198 = !DILocation(line: 903, column: 35, scope: !2197, atomGroup: 24, atomRank: 2)
!2199 = !DILocation(line: 903, column: 35, scope: !2197, atomGroup: 24, atomRank: 1)
!2200 = !DILocation(line: 908, column: 13, scope: !2201)
!2201 = distinct !DILexicalBlock(scope: !2169, file: !44, line: 908, column: 13)
!2202 = !DILocation(line: 908, column: 34, scope: !2201, atomGroup: 27, atomRank: 2)
!2203 = !DILocation(line: 908, column: 34, scope: !2201, atomGroup: 27, atomRank: 1)
!2204 = !DILocation(line: 909, column: 18, scope: !2205)
!2205 = distinct !DILexicalBlock(scope: !2206, file: !44, line: 909, column: 17)
!2206 = distinct !DILexicalBlock(scope: !2201, file: !44, line: 908, column: 40)
!2207 = !DILocation(line: 909, column: 17, scope: !2205)
!2208 = !DILocation(line: 909, column: 39, scope: !2205)
!2209 = !DILocation(line: 909, column: 39, scope: !2205, atomGroup: 28, atomRank: 2)
!2210 = !DILocation(line: 909, column: 39, scope: !2205, atomGroup: 28, atomRank: 1)
!2211 = !DILocation(line: 910, column: 47, scope: !2212)
!2212 = distinct !DILexicalBlock(scope: !2213, file: !44, line: 910, column: 21)
!2213 = distinct !DILexicalBlock(scope: !2205, file: !44, line: 909, column: 44)
!2214 = !DILocation(line: 910, column: 21, scope: !2212)
!2215 = !DILocation(line: 910, column: 59, scope: !2212, atomGroup: 29, atomRank: 2)
!2216 = !DILocation(line: 910, column: 59, scope: !2212, atomGroup: 29, atomRank: 1)
!2217 = !DILocation(line: 917, column: 39, scope: !2218)
!2218 = distinct !DILexicalBlock(scope: !2169, file: !44, line: 917, column: 13)
!2219 = !DILocation(line: 917, column: 13, scope: !2218)
!2220 = !DILocation(line: 917, column: 51, scope: !2218, atomGroup: 32, atomRank: 2)
!2221 = !DILocation(line: 917, column: 51, scope: !2218, atomGroup: 32, atomRank: 1)
!2222 = !DILocation(line: 918, column: 17, scope: !2223)
!2223 = distinct !DILexicalBlock(scope: !2224, file: !44, line: 918, column: 17)
!2224 = distinct !DILexicalBlock(scope: !2218, file: !44, line: 917, column: 56)
!2225 = !DILocation(line: 918, column: 55, scope: !2223, atomGroup: 33, atomRank: 2)
!2226 = !DILocation(line: 918, column: 55, scope: !2223, atomGroup: 33, atomRank: 1)
!2227 = !DILocation(line: 919, column: 23, scope: !2228)
!2228 = distinct !DILexicalBlock(scope: !2223, file: !44, line: 918, column: 60)
!2229 = !DILocation(line: 919, column: 61, scope: !2228, atomGroup: 34, atomRank: 3)
!2230 = !DILocation(line: 920, column: 13, scope: !2228)
!2231 = !DILocation(line: 924, column: 5, scope: !2156, atomGroup: 36, atomRank: 1)
!2232 = !DILocation(line: 925, column: 1, scope: !2156, atomGroup: 37, atomRank: 1)
!2233 = !DILocation(line: 950, column: 71, scope: !2089)
!2234 = !DILocation(line: 950, column: 84, scope: !2089)
!2235 = !DILocation(line: 950, column: 84, scope: !2089, atomGroup: 1, atomRank: 2)
!2236 = !DILocation(line: 0, scope: !2089)
!2237 = !DILocation(line: 952, column: 9, scope: !2097)
!2238 = !DILocation(line: 952, column: 9, scope: !2097, atomGroup: 2, atomRank: 2)
!2239 = !DILocation(line: 952, column: 9, scope: !2097, atomGroup: 2, atomRank: 1)
!2240 = !DILocation(line: 953, column: 39, scope: !2108)
!2241 = !DILocation(line: 953, column: 13, scope: !2108)
!2242 = !DILocation(line: 953, column: 51, scope: !2108, atomGroup: 3, atomRank: 2)
!2243 = !DILocation(line: 0, scope: !2108)
!2244 = !DILocation(line: 953, column: 51, scope: !2108, atomGroup: 3, atomRank: 1)
!2245 = !DILocation(line: 958, column: 13, scope: !2095)
!2246 = !DILocation(line: 958, column: 24, scope: !2095)
!2247 = !DILocation(line: 958, column: 30, scope: !2095)
!2248 = !DILocation(line: 958, column: 30, scope: !2095, atomGroup: 6, atomRank: 2)
!2249 = !DILocation(line: 958, column: 30, scope: !2095, atomGroup: 6, atomRank: 1)
!2250 = !DILocation(line: 959, column: 39, scope: !2093, atomGroup: 7, atomRank: 2)
!2251 = !DILocation(line: 0, scope: !2093)
!2252 = !DILocation(line: 959, column: 99, scope: !2093)
!2253 = !DILocation(line: 959, column: 110, scope: !2093, atomGroup: 8, atomRank: 2)
!2254 = !DILocation(line: 959, column: 135, scope: !2093)
!2255 = !DILocation(line: 959, column: 119, scope: !2093)
!2256 = !DILocation(line: 960, column: 9, scope: !2094)
!2257 = !DILocation(line: 962, column: 1, scope: !2089, atomGroup: 9, atomRank: 1)
!2258 = !DISubprogram(name: "BtlScene_GetPackEntrySize", scope: !805, file: !805, line: 138, type: !2259, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2259 = !DISubroutineType(types: !2260)
!2260 = !{!37, !685, !37}
!2261 = !DISubprogram(name: "BtlStage_GetFxResA2", scope: !44, file: !44, line: 51, type: !458, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2262 = !DISubprogram(name: "BtlStage_GetList90", scope: !44, file: !44, line: 54, type: !2263, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2263 = !DISubroutineType(types: !2264)
!2264 = !{!2265}
!2265 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 64)
!2266 = distinct !DISubprogram(name: "EftStage_Nop", scope: !44, file: !44, line: 928, type: !829, scopeLine: 928, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2267 = !DILocation(line: 929, column: 1, scope: !2266, atomGroup: 1, atomRank: 1)
!2268 = distinct !DISubprogram(name: "EftStage_GetTintScale", scope: !44, file: !44, line: 932, type: !1792, scopeLine: 932, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2269, keyInstructions: true)
!2269 = !{!2270, !2271}
!2270 = !DILocalVariable(name: "color", scope: !2268, file: !44, line: 933, type: !122)
!2271 = !DILocalVariable(name: "scale", scope: !2268, file: !44, line: 934, type: !30)
!2272 = distinct !DIAssignID()
!2273 = !DILocation(line: 0, scope: !2268)
!2274 = !DILocation(line: 933, column: 5, scope: !2268)
!2275 = !DILocation(line: 936, column: 5, scope: !2268)
!2276 = !DILocation(line: 937, column: 19, scope: !2268)
!2277 = !DILocation(line: 937, column: 14, scope: !2268)
!2278 = !DILocation(line: 937, column: 28, scope: !2268)
!2279 = !DILocation(line: 937, column: 11, scope: !2268, atomGroup: 2, atomRank: 2)
!2280 = !DILocation(line: 938, column: 15, scope: !2281, atomGroup: 3, atomRank: 2)
!2281 = distinct !DILexicalBlock(scope: !2268, file: !44, line: 938, column: 9)
!2282 = !DILocation(line: 938, column: 15, scope: !2281, atomGroup: 3, atomRank: 1)
!2283 = !DILocation(line: 941, column: 15, scope: !2284, atomGroup: 5, atomRank: 2)
!2284 = distinct !DILexicalBlock(scope: !2268, file: !44, line: 941, column: 9)
!2285 = !DILocation(line: 941, column: 15, scope: !2284, atomGroup: 5, atomRank: 1)
!2286 = !DILocation(line: 945, column: 1, scope: !2268)
!2287 = !DILocation(line: 944, column: 5, scope: !2268, atomGroup: 8, atomRank: 1)
!2288 = !DISubprogram(name: "BtlStage_IsReady", scope: !44, file: !44, line: 48, type: !462, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2289 = !DISubprogram(name: "EftTexSet_Load4", scope: !44, file: !44, line: 64, type: !2290, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2290 = !DISubroutineType(types: !2291)
!2291 = !{null, !2292, !685}
!2292 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !693, size: 64)
!2293 = distinct !DISubprogram(name: "EftStage_UpdateSprite", scope: !44, file: !44, line: 965, type: !829, scopeLine: 965, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2294 = !DILocation(line: 966, column: 9, scope: !2295)
!2295 = distinct !DILexicalBlock(scope: !2293, file: !44, line: 966, column: 9)
!2296 = !DILocation(line: 966, column: 9, scope: !2295, atomGroup: 1, atomRank: 2)
!2297 = !DILocation(line: 966, column: 28, scope: !2295, atomGroup: 1, atomRank: 1)
!2298 = !DILocation(line: 966, column: 32, scope: !2295)
!2299 = !DILocation(line: 966, column: 43, scope: !2295)
!2300 = !DILocation(line: 966, column: 49, scope: !2295)
!2301 = !DILocation(line: 966, column: 49, scope: !2295, atomGroup: 2, atomRank: 2)
!2302 = !DILocation(line: 966, column: 28, scope: !2295, atomGroup: 2, atomRank: 1)
!2303 = !DILocation(line: 967, column: 37, scope: !2304)
!2304 = distinct !DILexicalBlock(scope: !2295, file: !44, line: 966, column: 55)
!2305 = !DILocation(line: 967, column: 25, scope: !2304)
!2306 = !DILocation(line: 967, column: 9, scope: !2304)
!2307 = !DILocation(line: 968, column: 5, scope: !2304)
!2308 = !DILocation(line: 969, column: 1, scope: !2293, atomGroup: 3, atomRank: 1)
!2309 = !DISubprogram(name: "EftTexSet_Keep4", scope: !44, file: !44, line: 67, type: !2310, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2310 = !DISubroutineType(types: !2311)
!2311 = !{null, !2292, !37, !37}
!2312 = distinct !DISubprogram(name: "EftStage_DrawSprite", scope: !44, file: !44, line: 972, type: !1876, scopeLine: 972, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2313, keyInstructions: true)
!2313 = !{!2314, !2315, !2318}
!2314 = !DILocalVariable(name: "pos", arg: 1, scope: !2312, file: !44, line: 972, type: !634)
!2315 = !DILocalVariable(name: "color", scope: !2316, file: !44, line: 974, type: !124)
!2316 = distinct !DILexicalBlock(scope: !2317, file: !44, line: 973, column: 55)
!2317 = distinct !DILexicalBlock(scope: !2312, file: !44, line: 973, column: 9)
!2318 = !DILocalVariable(name: "size", scope: !2316, file: !44, line: 975, type: !30)
!2319 = distinct !DIAssignID()
!2320 = !DILocation(line: 0, scope: !2316)
!2321 = !DILocation(line: 0, scope: !2312)
!2322 = !DILocation(line: 973, column: 9, scope: !2317)
!2323 = !DILocation(line: 973, column: 9, scope: !2317, atomGroup: 1, atomRank: 2)
!2324 = !DILocation(line: 973, column: 28, scope: !2317, atomGroup: 1, atomRank: 1)
!2325 = !DILocation(line: 973, column: 32, scope: !2317)
!2326 = !DILocation(line: 973, column: 43, scope: !2317)
!2327 = !DILocation(line: 973, column: 49, scope: !2317)
!2328 = !DILocation(line: 973, column: 49, scope: !2317, atomGroup: 2, atomRank: 2)
!2329 = !DILocation(line: 973, column: 28, scope: !2317, atomGroup: 2, atomRank: 1)
!2330 = !DILocation(line: 974, column: 9, scope: !2316)
!2331 = !DILocation(line: 974, column: 16, scope: !2316, atomGroup: 3, atomRank: 1)
!2332 = distinct !DIAssignID()
!2333 = !DILocation(line: 977, column: 9, scope: !2316)
!2334 = !DILocation(line: 978, column: 25, scope: !2316)
!2335 = !DILocation(line: 978, column: 38, scope: !2316)
!2336 = !DILocation(line: 978, column: 24, scope: !2316)
!2337 = !DILocation(line: 978, column: 9, scope: !2316)
!2338 = !DILocation(line: 979, column: 74, scope: !2316)
!2339 = !DILocation(line: 979, column: 85, scope: !2316)
!2340 = !DILocation(line: 979, column: 92, scope: !2316)
!2341 = !DILocation(line: 979, column: 9, scope: !2316)
!2342 = !DILocation(line: 980, column: 9, scope: !2316)
!2343 = !DILocation(line: 981, column: 5, scope: !2317)
!2344 = !DILocation(line: 981, column: 5, scope: !2316)
!2345 = !DILocation(line: 982, column: 1, scope: !2312, atomGroup: 5, atomRank: 1)
!2346 = !DISubprogram(name: "EftPrim_DrawQuadDepth", scope: !44, file: !44, line: 75, type: !2347, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2347 = !DISubroutineType(types: !2348)
!2348 = !{null, !634, !634, !37, !37, !75, !30, !30, !30, !30, !30, !30, !30}
!2349 = distinct !DISubprogram(name: "EftSurf_Init", scope: !44, file: !44, line: 1046, type: !829, scopeLine: 1046, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2350, keyInstructions: true)
!2350 = !{!2351, !2353}
!2351 = !DILocalVariable(name: "__r2l13", scope: !2352, file: !44, line: 1047, type: !76)
!2352 = distinct !DILexicalBlock(scope: !2349, file: !44, line: 1047, column: 23)
!2353 = !DILocalVariable(name: "__r2l14", scope: !2352, file: !44, line: 1047, type: !37)
!2354 = !DILocation(line: 0, scope: !2352)
!2355 = !DILocation(line: 1047, column: 89, scope: !2352, atomGroup: 2, atomRank: 2)
!2356 = !DILocation(line: 1047, column: 112, scope: !2352)
!2357 = !DILocation(line: 1047, column: 5, scope: !2349)
!2358 = !DILocation(line: 1048, column: 1, scope: !2349, atomGroup: 3, atomRank: 1)
!2359 = distinct !DISubprogram(name: "EftSurf_InitWork", scope: !44, file: !44, line: 986, type: !2360, scopeLine: 986, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2431, keyInstructions: true)
!2360 = !DISubroutineType(types: !2361)
!2361 = !{null, !2362}
!2362 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2363, size: 64)
!2363 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSurf", file: !5, line: 359, baseType: !2364)
!2364 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSurf", file: !5, line: 344, size: 39936, elements: !2365)
!2365 = !{!2366, !2367, !2368, !2388, !2389, !2430}
!2366 = !DIDerivedType(tag: DW_TAG_member, name: "param", scope: !2364, file: !5, line: 345, baseType: !138, size: 32)
!2367 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !2364, file: !5, line: 346, baseType: !54, size: 32, offset: 32)
!2368 = !DIDerivedType(tag: DW_TAG_member, name: "u", scope: !2364, file: !5, line: 355, baseType: !2369, size: 4480, offset: 64)
!2369 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !2364, file: !5, line: 347, size: 4480, elements: !2370)
!2370 = !{!2371, !2378}
!2371 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !2369, file: !5, line: 353, baseType: !2372, size: 128)
!2372 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !2369, file: !5, line: 348, size: 128, elements: !2373)
!2373 = !{!2374, !2375, !2376, !2377}
!2374 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !2372, file: !5, line: 349, baseType: !37, size: 32)
!2375 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !2372, file: !5, line: 350, baseType: !37, size: 32, offset: 32)
!2376 = !DIDerivedType(tag: DW_TAG_member, name: "planes", scope: !2372, file: !5, line: 351, baseType: !41, size: 32, offset: 64)
!2377 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !2372, file: !5, line: 352, baseType: !37, size: 32, offset: 96)
!2378 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !2369, file: !5, line: 354, baseType: !2379, size: 4480)
!2379 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2380, size: 4480, elements: !2386)
!2380 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSurfSlot", file: !5, line: 342, baseType: !2381)
!2381 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSurfSlot", file: !5, line: 338, size: 128, elements: !2382)
!2382 = !{!2383, !2384, !2385}
!2383 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !2381, file: !5, line: 339, baseType: !75, size: 64)
!2384 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !2381, file: !5, line: 340, baseType: !64, size: 32, offset: 64)
!2385 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !2381, file: !5, line: 341, baseType: !37, size: 32, offset: 96)
!2386 = !{!2387}
!2387 = !DISubrange(count: 35)
!2388 = !DIDerivedType(tag: DW_TAG_member, name: "unk238", scope: !2364, file: !5, line: 356, baseType: !853, size: 64, offset: 4544)
!2389 = !DIDerivedType(tag: DW_TAG_member, name: "rt", scope: !2364, file: !5, line: 357, baseType: !2390, size: 35072, offset: 4608)
!2390 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSurfRt", file: !5, line: 336, baseType: !2391)
!2391 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSurfRt", file: !5, line: 321, size: 35072, elements: !2392)
!2392 = !{!2393, !2408, !2409, !2419, !2420, !2421, !2422, !2423, !2424, !2425, !2426, !2427, !2428, !2429}
!2393 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !2391, file: !5, line: 322, baseType: !2394, size: 29184)
!2394 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2395, size: 29184, elements: !104)
!2395 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSurfBuf", file: !5, line: 296, baseType: !2396)
!2396 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSurfBuf", file: !5, line: 292, size: 9728, elements: !2397)
!2397 = !{!2398, !2402, !2404}
!2398 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !2396, file: !5, line: 293, baseType: !2399, size: 9344)
!2399 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 9344, elements: !2400)
!2400 = !{!2401}
!2401 = !DISubrange(count: 1168)
!2402 = !DIDerivedType(tag: DW_TAG_member, name: "clut", scope: !2396, file: !5, line: 294, baseType: !2403, size: 32, offset: 9344)
!2403 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !715, size: 32)
!2404 = !DIDerivedType(tag: DW_TAG_member, name: "unk494", scope: !2396, file: !5, line: 295, baseType: !2405, size: 352, offset: 9376)
!2405 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 352, elements: !2406)
!2406 = !{!2407}
!2407 = !DISubrange(count: 44)
!2408 = !DIDerivedType(tag: DW_TAG_member, name: "light", scope: !2391, file: !5, line: 323, baseType: !16, size: 128, offset: 29184)
!2409 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !2391, file: !5, line: 324, baseType: !2410, size: 4416, offset: 29312)
!2410 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSurfTexTbl", file: !5, line: 313, baseType: !2411)
!2411 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSurfTexTbl", file: !5, line: 309, size: 4416, elements: !2412)
!2412 = !{!2413, !2417, !2418}
!2413 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !2411, file: !5, line: 310, baseType: !2414, size: 4352)
!2414 = !DICompositeType(tag: DW_TAG_array_type, baseType: !693, size: 4352, elements: !2415)
!2415 = !{!2416}
!2416 = !DISubrange(count: 34)
!2417 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !2411, file: !5, line: 311, baseType: !37, size: 32, offset: 4352)
!2418 = !DIDerivedType(tag: DW_TAG_member, name: "unk224", scope: !2411, file: !5, line: 312, baseType: !37, size: 32, offset: 4384)
!2419 = !DIDerivedType(tag: DW_TAG_member, name: "texTbl", scope: !2391, file: !5, line: 325, baseType: !2099, size: 32, offset: 33728)
!2420 = !DIDerivedType(tag: DW_TAG_member, name: "unk107C", scope: !2391, file: !5, line: 326, baseType: !37, size: 32, offset: 33760)
!2421 = !DIDerivedType(tag: DW_TAG_member, name: "param", scope: !2391, file: !5, line: 327, baseType: !139, size: 512, offset: 33792)
!2422 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !2391, file: !5, line: 328, baseType: !132, size: 512, offset: 34304)
!2423 = !DIDerivedType(tag: DW_TAG_member, name: "animFrame", scope: !2391, file: !5, line: 329, baseType: !37, size: 32, offset: 34816)
!2424 = !DIDerivedType(tag: DW_TAG_member, name: "animCount", scope: !2391, file: !5, line: 330, baseType: !37, size: 32, offset: 34848)
!2425 = !DIDerivedType(tag: DW_TAG_member, name: "texA", scope: !2391, file: !5, line: 331, baseType: !37, size: 32, offset: 34880)
!2426 = !DIDerivedType(tag: DW_TAG_member, name: "texB", scope: !2391, file: !5, line: 332, baseType: !37, size: 32, offset: 34912)
!2427 = !DIDerivedType(tag: DW_TAG_member, name: "flip", scope: !2391, file: !5, line: 333, baseType: !37, size: 32, offset: 34944)
!2428 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2391, file: !5, line: 334, baseType: !37, size: 32, offset: 34976)
!2429 = !DIDerivedType(tag: DW_TAG_member, name: "animAcc", scope: !2391, file: !5, line: 335, baseType: !30, size: 32, offset: 35008)
!2430 = !DIDerivedType(tag: DW_TAG_member, name: "unk1360", scope: !2364, file: !5, line: 358, baseType: !71, size: 256, offset: 39680)
!2431 = !{!2432, !2433, !2434, !2435, !2436, !2438, !2439, !2440, !2452, !2453}
!2432 = !DILocalVariable(name: "work", arg: 1, scope: !2359, file: !44, line: 986, type: !2362)
!2433 = !DILocalVariable(name: "pack", scope: !2359, file: !44, line: 987, type: !40)
!2434 = !DILocalVariable(name: "param", scope: !2359, file: !44, line: 988, type: !138)
!2435 = !DILocalVariable(name: "size", scope: !2359, file: !44, line: 989, type: !37)
!2436 = !DILocalVariable(name: "rt", scope: !2359, file: !44, line: 990, type: !2437)
!2437 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2390, size: 32)
!2438 = !DILocalVariable(name: "file", scope: !2359, file: !44, line: 991, type: !54)
!2439 = !DILocalVariable(name: "mesh", scope: !2359, file: !44, line: 992, type: !82)
!2440 = !DILocalVariable(name: "rec", scope: !2359, file: !44, line: 993, type: !2441)
!2441 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2442, size: 32)
!2442 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgSurfRec", file: !5, line: 283, baseType: !2443)
!2443 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgSurfRec", file: !5, line: 275, size: 256, elements: !2444)
!2444 = !{!2445, !2446, !2447, !2448, !2449, !2450, !2451}
!2445 = !DIDerivedType(tag: DW_TAG_member, name: "lightDir", scope: !2443, file: !5, line: 276, baseType: !673, size: 96)
!2446 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !2443, file: !5, line: 277, baseType: !30, size: 32, offset: 96)
!2447 = !DIDerivedType(tag: DW_TAG_member, name: "fadeDist", scope: !2443, file: !5, line: 278, baseType: !30, size: 32, offset: 128)
!2448 = !DIDerivedType(tag: DW_TAG_member, name: "animSpeed", scope: !2443, file: !5, line: 279, baseType: !198, size: 16, offset: 160)
!2449 = !DIDerivedType(tag: DW_TAG_member, name: "unk16", scope: !2443, file: !5, line: 280, baseType: !10, size: 8, offset: 176)
!2450 = !DIDerivedType(tag: DW_TAG_member, name: "colorA", scope: !2443, file: !5, line: 281, baseType: !1565, size: 32, offset: 184)
!2451 = !DIDerivedType(tag: DW_TAG_member, name: "colorB", scope: !2443, file: !5, line: 282, baseType: !1565, size: 32, offset: 216)
!2452 = !DILocalVariable(name: "count", scope: !2359, file: !44, line: 994, type: !37)
!2453 = !DILocalVariable(name: "i", scope: !2359, file: !44, line: 995, type: !37)
!2454 = !DILocation(line: 0, scope: !2359)
!2455 = !DILocation(line: 987, column: 71, scope: !2359)
!2456 = !DILocation(line: 987, column: 84, scope: !2359)
!2457 = !DILocation(line: 987, column: 84, scope: !2359, atomGroup: 1, atomRank: 2)
!2458 = !DILocation(line: 988, column: 111, scope: !2359)
!2459 = !DILocation(line: 988, column: 126, scope: !2359)
!2460 = !DILocation(line: 988, column: 103, scope: !2359, atomGroup: 2, atomRank: 2)
!2461 = !DILocation(line: 989, column: 16, scope: !2359)
!2462 = !DILocation(line: 989, column: 26, scope: !2359, atomGroup: 3, atomRank: 2)
!2463 = !DILocation(line: 997, column: 16, scope: !2359, atomGroup: 4, atomRank: 2)
!2464 = !DILocation(line: 997, column: 14, scope: !2359, atomGroup: 4, atomRank: 1)
!2465 = !DILocation(line: 998, column: 5, scope: !2359)
!2466 = !DILocation(line: 999, column: 5, scope: !2359)
!2467 = !DILocation(line: 999, column: 21, scope: !2359, atomGroup: 5, atomRank: 1)
!2468 = !DILocation(line: 1000, column: 60, scope: !2359, atomGroup: 6, atomRank: 2)
!2469 = !DILocation(line: 1000, column: 5, scope: !2359)
!2470 = !DILocation(line: 1000, column: 15, scope: !2359)
!2471 = !DILocation(line: 1000, column: 20, scope: !2359, atomGroup: 6, atomRank: 1)
!2472 = !DILocation(line: 1001, column: 5, scope: !2359)
!2473 = !DILocation(line: 1001, column: 15, scope: !2359)
!2474 = !DILocation(line: 1001, column: 24, scope: !2359, atomGroup: 7, atomRank: 1)
!2475 = !DILocation(line: 1002, column: 11, scope: !2359)
!2476 = !DILocation(line: 1002, column: 21, scope: !2359, atomGroup: 8, atomRank: 2)
!2477 = !DILocation(line: 1003, column: 32, scope: !2359)
!2478 = !DILocation(line: 1003, column: 22, scope: !2359)
!2479 = !DILocalVariable(name: "file", arg: 1, scope: !2480, file: !44, line: 1148, type: !2483)
!2480 = distinct !DISubprogram(name: "EftSurf_Relocate", scope: !44, file: !44, line: 1148, type: !2481, scopeLine: 1148, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2484, keyInstructions: true)
!2481 = !DISubroutineType(types: !2482)
!2482 = !{null, !2483}
!2483 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !55, size: 64)
!2484 = !{!2479, !2485, !2486, !2487}
!2485 = !DILocalVariable(name: "tex", scope: !2480, file: !44, line: 1149, type: !64)
!2486 = !DILocalVariable(name: "mesh", scope: !2480, file: !44, line: 1150, type: !82)
!2487 = !DILocalVariable(name: "i", scope: !2480, file: !44, line: 1151, type: !37)
!2488 = !DILocation(line: 0, scope: !2480, inlinedAt: !2489)
!2489 = distinct !DILocation(line: 1003, column: 5, scope: !2359)
!2490 = !DILocation(line: 1153, column: 19, scope: !2480, inlinedAt: !2489)
!2491 = !DILocation(line: 1153, column: 11, scope: !2480, inlinedAt: !2489)
!2492 = !DILocation(line: 1153, column: 16, scope: !2480, inlinedAt: !2489)
!2493 = !DILocation(line: 1153, column: 16, scope: !2480, inlinedAt: !2489, atomGroup: 1, atomRank: 2)
!2494 = !DILocation(line: 1153, column: 16, scope: !2480, inlinedAt: !2489, atomGroup: 1, atomRank: 1)
!2495 = !DILocation(line: 1154, column: 60, scope: !2480, inlinedAt: !2489)
!2496 = !DILocation(line: 1154, column: 49, scope: !2480, inlinedAt: !2489)
!2497 = !DILocation(line: 1154, column: 65, scope: !2480, inlinedAt: !2489, atomGroup: 2, atomRank: 3)
!2498 = !DILocation(line: 1154, column: 18, scope: !2480, inlinedAt: !2489, atomGroup: 2, atomRank: 2)
!2499 = !DILocation(line: 1154, column: 16, scope: !2480, inlinedAt: !2489, atomGroup: 2, atomRank: 1)
!2500 = !DILocation(line: 1155, column: 63, scope: !2480, inlinedAt: !2489)
!2501 = !DILocation(line: 1155, column: 52, scope: !2480, inlinedAt: !2489)
!2502 = !DILocation(line: 1155, column: 70, scope: !2480, inlinedAt: !2489, atomGroup: 3, atomRank: 3)
!2503 = !DILocation(line: 1155, column: 20, scope: !2480, inlinedAt: !2489, atomGroup: 3, atomRank: 2)
!2504 = !DILocation(line: 1155, column: 18, scope: !2480, inlinedAt: !2489, atomGroup: 3, atomRank: 1)
!2505 = !DILocation(line: 1156, column: 15, scope: !2506, inlinedAt: !2489)
!2506 = distinct !DILexicalBlock(scope: !2480, file: !44, line: 1156, column: 9)
!2507 = !DILocation(line: 1156, column: 23, scope: !2506, inlinedAt: !2489, atomGroup: 4, atomRank: 2)
!2508 = !DILocation(line: 1156, column: 23, scope: !2506, inlinedAt: !2489, atomGroup: 4, atomRank: 1)
!2509 = !DILocation(line: 1162, column: 27, scope: !2510, inlinedAt: !2489)
!2510 = distinct !DILexicalBlock(scope: !2480, file: !44, line: 1162, column: 5)
!2511 = !DILocation(line: 1162, column: 19, scope: !2510, inlinedAt: !2489, atomGroup: 112, atomRank: 1)
!2512 = !DILocation(line: 1162, column: 5, scope: !2480, inlinedAt: !2489, atomGroup: 113, atomRank: 1)
!2513 = !DILocation(line: 1157, column: 15, scope: !2514, inlinedAt: !2489)
!2514 = distinct !DILexicalBlock(scope: !2506, file: !44, line: 1156, column: 29)
!2515 = !DILocation(line: 1157, column: 25, scope: !2514, inlinedAt: !2489, atomGroup: 5, atomRank: 1)
!2516 = !DILocation(line: 1158, column: 15, scope: !2514, inlinedAt: !2489)
!2517 = !DILocation(line: 1158, column: 24, scope: !2514, inlinedAt: !2489, atomGroup: 6, atomRank: 1)
!2518 = !DILocation(line: 1159, column: 9, scope: !2514, inlinedAt: !2489, atomGroup: 7, atomRank: 1)
!2519 = !DILocation(line: 1163, column: 26, scope: !2520, inlinedAt: !2489)
!2520 = distinct !DILexicalBlock(scope: !2510, file: !44, line: 1162, column: 42)
!2521 = !DILocation(line: 1163, column: 31, scope: !2520, inlinedAt: !2489, atomGroup: 12, atomRank: 2)
!2522 = !DILocation(line: 1163, column: 14, scope: !2520, inlinedAt: !2489)
!2523 = !DILocation(line: 1163, column: 19, scope: !2520, inlinedAt: !2489, atomGroup: 12, atomRank: 1)
!2524 = !DILocation(line: 1164, column: 26, scope: !2520, inlinedAt: !2489)
!2525 = !DILocation(line: 1164, column: 31, scope: !2520, inlinedAt: !2489, atomGroup: 13, atomRank: 2)
!2526 = !DILocation(line: 1164, column: 14, scope: !2520, inlinedAt: !2489)
!2527 = !DILocation(line: 1164, column: 19, scope: !2520, inlinedAt: !2489, atomGroup: 13, atomRank: 1)
!2528 = !DILocation(line: 1165, column: 12, scope: !2520, inlinedAt: !2489, atomGroup: 14, atomRank: 2)
!2529 = !DILocation(line: 1162, column: 38, scope: !2510, inlinedAt: !2489, atomGroup: 15, atomRank: 2)
!2530 = !DILocation(line: 1162, column: 19, scope: !2510, inlinedAt: !2489, atomGroup: 10, atomRank: 1)
!2531 = !DILocation(line: 1162, column: 5, scope: !2480, inlinedAt: !2489, atomGroup: 11, atomRank: 1)
!2532 = distinct !{!2532, !2533, !2534}
!2533 = !DILocation(line: 1162, column: 5, scope: !2480, inlinedAt: !2489)
!2534 = !DILocation(line: 1166, column: 5, scope: !2480, inlinedAt: !2489)
!2535 = !DILocation(line: 1167, column: 18, scope: !2480, inlinedAt: !2489, atomGroup: 17, atomRank: 2)
!2536 = !DILocation(line: 1168, column: 27, scope: !2537, inlinedAt: !2489)
!2537 = distinct !DILexicalBlock(scope: !2480, file: !44, line: 1168, column: 5)
!2538 = !DILocation(line: 1168, column: 19, scope: !2537, inlinedAt: !2489, atomGroup: 114, atomRank: 1)
!2539 = !DILocation(line: 1168, column: 5, scope: !2480, inlinedAt: !2489, atomGroup: 115, atomRank: 1)
!2540 = !DILocation(line: 1169, column: 64, scope: !2541, inlinedAt: !2489)
!2541 = distinct !DILexicalBlock(scope: !2537, file: !44, line: 1168, column: 43)
!2542 = !DILocation(line: 1169, column: 53, scope: !2541, inlinedAt: !2489)
!2543 = !DILocation(line: 1169, column: 69, scope: !2541, inlinedAt: !2489, atomGroup: 21, atomRank: 3)
!2544 = !DILocation(line: 1169, column: 22, scope: !2541, inlinedAt: !2489, atomGroup: 21, atomRank: 2)
!2545 = !DILocation(line: 1169, column: 20, scope: !2541, inlinedAt: !2489, atomGroup: 21, atomRank: 1)
!2546 = !DILocation(line: 1170, column: 13, scope: !2541, inlinedAt: !2489, atomGroup: 22, atomRank: 2)
!2547 = !DILocation(line: 1168, column: 39, scope: !2537, inlinedAt: !2489, atomGroup: 23, atomRank: 2)
!2548 = !DILocation(line: 1168, column: 19, scope: !2537, inlinedAt: !2489, atomGroup: 19, atomRank: 1)
!2549 = !DILocation(line: 1168, column: 5, scope: !2480, inlinedAt: !2489, atomGroup: 20, atomRank: 1)
!2550 = distinct !{!2550, !2551, !2552}
!2551 = !DILocation(line: 1168, column: 5, scope: !2480, inlinedAt: !2489)
!2552 = !DILocation(line: 1171, column: 5, scope: !2480, inlinedAt: !2489)
!2553 = !DILocation(line: 1004, column: 12, scope: !2359)
!2554 = !DILocation(line: 1004, column: 22, scope: !2359)
!2555 = !DILocation(line: 1004, column: 22, scope: !2359, atomGroup: 9, atomRank: 2)
!2556 = !DILocation(line: 1005, column: 19, scope: !2359)
!2557 = !DILocation(line: 1005, column: 19, scope: !2359, atomGroup: 10, atomRank: 2)
!2558 = !DILocation(line: 1007, column: 19, scope: !2559, atomGroup: 116, atomRank: 1)
!2559 = distinct !DILexicalBlock(scope: !2359, file: !44, line: 1007, column: 5)
!2560 = !DILocation(line: 1007, column: 5, scope: !2359, atomGroup: 117, atomRank: 1)
!2561 = !DILocation(line: 1006, column: 18, scope: !2359)
!2562 = !DILocation(line: 1006, column: 18, scope: !2359, atomGroup: 11, atomRank: 2)
!2563 = !DILocation(line: 1008, column: 19, scope: !2564)
!2564 = distinct !DILexicalBlock(scope: !2565, file: !44, line: 1008, column: 13)
!2565 = distinct !DILexicalBlock(scope: !2559, file: !44, line: 1007, column: 41)
!2566 = !DILocation(line: 1008, column: 25, scope: !2564)
!2567 = !DILocation(line: 1008, column: 25, scope: !2564, atomGroup: 15, atomRank: 2)
!2568 = !DILocation(line: 1008, column: 25, scope: !2564, atomGroup: 15, atomRank: 1)
!2569 = !DILocation(line: 1009, column: 23, scope: !2570)
!2570 = distinct !DILexicalBlock(scope: !2571, file: !44, line: 1009, column: 17)
!2571 = distinct !DILexicalBlock(scope: !2564, file: !44, line: 1008, column: 34)
!2572 = !DILocation(line: 1009, column: 29, scope: !2570)
!2573 = !DILocation(line: 1009, column: 29, scope: !2570, atomGroup: 16, atomRank: 2)
!2574 = !DILocation(line: 1009, column: 17, scope: !2570, atomGroup: 16, atomRank: 1)
!2575 = !DILocation(line: 1010, column: 103, scope: !2576)
!2576 = distinct !DILexicalBlock(scope: !2570, file: !44, line: 1009, column: 37)
!2577 = !DILocation(line: 1010, column: 118, scope: !2576)
!2578 = !DILocation(line: 1010, column: 95, scope: !2576)
!2579 = !DILocation(line: 1010, column: 44, scope: !2576)
!2580 = !DILocation(line: 1010, column: 17, scope: !2576)
!2581 = !DILocation(line: 1011, column: 17, scope: !2576)
!2582 = !DILocation(line: 1012, column: 17, scope: !2576)
!2583 = !DILocation(line: 1013, column: 17, scope: !2576)
!2584 = !DILocation(line: 1014, column: 41, scope: !2576)
!2585 = !DILocation(line: 1014, column: 47, scope: !2576, atomGroup: 17, atomRank: 2)
!2586 = !DILocation(line: 1014, column: 31, scope: !2576, atomGroup: 17, atomRank: 1)
!2587 = !DILocation(line: 1015, column: 26, scope: !2576, atomGroup: 18, atomRank: 1)
!2588 = !DILocation(line: 1016, column: 42, scope: !2576, atomGroup: 19, atomRank: 2)
!2589 = !DILocation(line: 1016, column: 26, scope: !2576, atomGroup: 19, atomRank: 1)
!2590 = !DILocation(line: 1017, column: 30, scope: !2576)
!2591 = !DILocation(line: 1017, column: 40, scope: !2576)
!2592 = !DILocation(line: 1017, column: 29, scope: !2576, atomGroup: 20, atomRank: 1)
!2593 = !DILocation(line: 1018, column: 23, scope: !2576, atomGroup: 21, atomRank: 3)
!2594 = !DILocation(line: 1018, column: 23, scope: !2576, atomGroup: 21, atomRank: 2)
!2595 = !DILocation(line: 1019, column: 25, scope: !2596, atomGroup: 22, atomRank: 2)
!2596 = distinct !DILexicalBlock(scope: !2576, file: !44, line: 1019, column: 21)
!2597 = !DILocation(line: 1019, column: 25, scope: !2596, atomGroup: 22, atomRank: 1)
!2598 = !DILocation(line: 1036, column: 31, scope: !2599)
!2599 = distinct !DILexicalBlock(scope: !2576, file: !44, line: 1036, column: 21)
!2600 = !DILocation(line: 1020, column: 48, scope: !2601)
!2601 = distinct !DILexicalBlock(scope: !2596, file: !44, line: 1019, column: 31)
!2602 = !DILocation(line: 1020, column: 43, scope: !2601, atomGroup: 23, atomRank: 3)
!2603 = !DILocation(line: 1020, column: 43, scope: !2601, atomGroup: 23, atomRank: 2)
!2604 = !DILocation(line: 1020, column: 41, scope: !2601, atomGroup: 23, atomRank: 1)
!2605 = !DILocation(line: 1021, column: 43, scope: !2601)
!2606 = !DILocation(line: 1021, column: 43, scope: !2601, atomGroup: 24, atomRank: 3)
!2607 = !DILocation(line: 1021, column: 43, scope: !2601, atomGroup: 24, atomRank: 2)
!2608 = !DILocation(line: 1021, column: 41, scope: !2601, atomGroup: 24, atomRank: 1)
!2609 = !DILocation(line: 1022, column: 43, scope: !2601)
!2610 = !DILocation(line: 1022, column: 43, scope: !2601, atomGroup: 25, atomRank: 3)
!2611 = !DILocation(line: 1022, column: 43, scope: !2601, atomGroup: 25, atomRank: 2)
!2612 = !DILocation(line: 1022, column: 41, scope: !2601, atomGroup: 25, atomRank: 1)
!2613 = !DILocation(line: 1023, column: 43, scope: !2601)
!2614 = !DILocation(line: 1023, column: 43, scope: !2601, atomGroup: 26, atomRank: 3)
!2615 = !DILocation(line: 1023, column: 43, scope: !2601, atomGroup: 26, atomRank: 2)
!2616 = !DILocation(line: 1023, column: 41, scope: !2601, atomGroup: 26, atomRank: 1)
!2617 = !DILocation(line: 1024, column: 48, scope: !2601)
!2618 = !DILocation(line: 1024, column: 43, scope: !2601, atomGroup: 27, atomRank: 3)
!2619 = !DILocation(line: 1024, column: 43, scope: !2601, atomGroup: 27, atomRank: 2)
!2620 = !DILocation(line: 1024, column: 41, scope: !2601, atomGroup: 27, atomRank: 1)
!2621 = !DILocation(line: 1025, column: 43, scope: !2601)
!2622 = !DILocation(line: 1025, column: 43, scope: !2601, atomGroup: 28, atomRank: 3)
!2623 = !DILocation(line: 1025, column: 43, scope: !2601, atomGroup: 28, atomRank: 2)
!2624 = !DILocation(line: 1025, column: 41, scope: !2601, atomGroup: 28, atomRank: 1)
!2625 = !DILocation(line: 1026, column: 43, scope: !2601)
!2626 = !DILocation(line: 1026, column: 43, scope: !2601, atomGroup: 29, atomRank: 3)
!2627 = !DILocation(line: 1026, column: 43, scope: !2601, atomGroup: 29, atomRank: 2)
!2628 = !DILocation(line: 1026, column: 41, scope: !2601, atomGroup: 29, atomRank: 1)
!2629 = !DILocation(line: 1027, column: 43, scope: !2601)
!2630 = !DILocation(line: 1027, column: 43, scope: !2601, atomGroup: 30, atomRank: 3)
!2631 = !DILocation(line: 1027, column: 43, scope: !2601, atomGroup: 30, atomRank: 2)
!2632 = !DILocation(line: 1027, column: 41, scope: !2601, atomGroup: 30, atomRank: 1)
!2633 = !DILocation(line: 1028, column: 44, scope: !2601, atomGroup: 31, atomRank: 2)
!2634 = !DILocation(line: 1028, column: 42, scope: !2601, atomGroup: 31, atomRank: 1)
!2635 = !DILocation(line: 1029, column: 44, scope: !2601)
!2636 = !DILocation(line: 1029, column: 44, scope: !2601, atomGroup: 32, atomRank: 2)
!2637 = !DILocation(line: 1029, column: 42, scope: !2601, atomGroup: 32, atomRank: 1)
!2638 = !DILocation(line: 1030, column: 44, scope: !2601)
!2639 = !DILocation(line: 1030, column: 44, scope: !2601, atomGroup: 33, atomRank: 2)
!2640 = !DILocation(line: 1030, column: 42, scope: !2601, atomGroup: 33, atomRank: 1)
!2641 = !DILocation(line: 1031, column: 42, scope: !2601, atomGroup: 34, atomRank: 1)
!2642 = !DILocation(line: 1032, column: 44, scope: !2601)
!2643 = !DILocation(line: 1032, column: 44, scope: !2601, atomGroup: 35, atomRank: 2)
!2644 = !DILocation(line: 1032, column: 37, scope: !2601, atomGroup: 35, atomRank: 1)
!2645 = !DILocation(line: 1033, column: 48, scope: !2601)
!2646 = !DILocation(line: 1033, column: 48, scope: !2601, atomGroup: 36, atomRank: 3)
!2647 = !DILocation(line: 1033, column: 43, scope: !2601, atomGroup: 36, atomRank: 2)
!2648 = !DILocation(line: 1033, column: 41, scope: !2601, atomGroup: 36, atomRank: 1)
!2649 = !DILocation(line: 1034, column: 47, scope: !2601)
!2650 = !DILocation(line: 1034, column: 47, scope: !2601, atomGroup: 37, atomRank: 2)
!2651 = !DILocation(line: 1034, column: 40, scope: !2601, atomGroup: 37, atomRank: 1)
!2652 = !DILocation(line: 1035, column: 17, scope: !2601)
!2653 = !DILocation(line: 1036, column: 40, scope: !2599, atomGroup: 38, atomRank: 2)
!2654 = !DILocation(line: 1036, column: 40, scope: !2599, atomGroup: 38, atomRank: 1)
!2655 = !DILocation(line: 1037, column: 40, scope: !2656, atomGroup: 39, atomRank: 1)
!2656 = distinct !DILexicalBlock(scope: !2599, file: !44, line: 1036, column: 51)
!2657 = !DILocation(line: 1038, column: 17, scope: !2656)
!2658 = !DILocation(line: 1039, column: 28, scope: !2576, atomGroup: 40, atomRank: 1)
!2659 = !DILocation(line: 1040, column: 27, scope: !2576)
!2660 = !DILocation(line: 1040, column: 27, scope: !2576, atomGroup: 41, atomRank: 2)
!2661 = !DILocation(line: 1040, column: 27, scope: !2576, atomGroup: 41, atomRank: 1)
!2662 = !DILocation(line: 1041, column: 13, scope: !2576)
!2663 = !DILocation(line: 1007, column: 29, scope: !2559, atomGroup: 42, atomRank: 2)
!2664 = !DILocation(line: 1007, column: 37, scope: !2559, atomGroup: 43, atomRank: 2)
!2665 = !DILocation(line: 1007, column: 19, scope: !2559, atomGroup: 13, atomRank: 1)
!2666 = !DILocation(line: 1007, column: 5, scope: !2359, atomGroup: 14, atomRank: 1)
!2667 = distinct !{!2667, !2668, !2669}
!2668 = !DILocation(line: 1007, column: 5, scope: !2359)
!2669 = !DILocation(line: 1043, column: 5, scope: !2359)
!2670 = !DILocation(line: 1044, column: 1, scope: !2359, atomGroup: 45, atomRank: 1)
!2671 = distinct !DISubprogram(name: "Port_StageSurfacePreviewInit", scope: !44, file: !44, line: 1057, type: !1719, scopeLine: 1057, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2672, keyInstructions: true)
!2672 = !{!2673, !2674, !2675, !2676, !2677, !2678, !2679, !2680}
!2673 = !DILocalVariable(name: "packSize", arg: 1, scope: !2671, file: !44, line: 1057, type: !37)
!2674 = !DILocalVariable(name: "pack", scope: !2671, file: !44, line: 1058, type: !40)
!2675 = !DILocalVariable(name: "start", scope: !2671, file: !44, line: 1059, type: !37)
!2676 = !DILocalVariable(name: "end", scope: !2671, file: !44, line: 1059, type: !37)
!2677 = !DILocalVariable(name: "fileSize", scope: !2671, file: !44, line: 1060, type: !37)
!2678 = !DILocalVariable(name: "meshOffset", scope: !2671, file: !44, line: 1060, type: !37)
!2679 = !DILocalVariable(name: "texOffset", scope: !2671, file: !44, line: 1060, type: !37)
!2680 = !DILocalVariable(name: "file", scope: !2671, file: !44, line: 1061, type: !54)
!2681 = !DILocation(line: 0, scope: !2671)
!2682 = !DILocation(line: 1058, column: 71, scope: !2671)
!2683 = !DILocation(line: 1058, column: 84, scope: !2671)
!2684 = !DILocation(line: 1058, column: 84, scope: !2671, atomGroup: 1, atomRank: 2)
!2685 = !DILocation(line: 1063, column: 14, scope: !2686, atomGroup: 2, atomRank: 2)
!2686 = distinct !DILexicalBlock(scope: !2671, file: !44, line: 1063, column: 9)
!2687 = !DILocation(line: 1063, column: 19, scope: !2686, atomGroup: 2, atomRank: 1)
!2688 = !DILocation(line: 1063, column: 55, scope: !2686)
!2689 = !DILocation(line: 1063, column: 63, scope: !2686, atomGroup: 4, atomRank: 2)
!2690 = !DILocation(line: 1063, column: 52, scope: !2686, atomGroup: 4, atomRank: 1)
!2691 = !DILocation(line: 1066, column: 18, scope: !2671)
!2692 = !DILocation(line: 1066, column: 28, scope: !2671, atomGroup: 6, atomRank: 2)
!2693 = !DILocation(line: 1067, column: 16, scope: !2671)
!2694 = !DILocation(line: 1067, column: 26, scope: !2671, atomGroup: 7, atomRank: 2)
!2695 = !DILocation(line: 1068, column: 15, scope: !2696, atomGroup: 8, atomRank: 2)
!2696 = distinct !DILexicalBlock(scope: !2671, file: !44, line: 1068, column: 9)
!2697 = !DILocation(line: 1068, column: 19, scope: !2696, atomGroup: 8, atomRank: 1)
!2698 = !DILocation(line: 1069, column: 13, scope: !2696)
!2699 = !DILocation(line: 1069, column: 21, scope: !2696, atomGroup: 11, atomRank: 2)
!2700 = !DILocation(line: 1068, column: 52, scope: !2696, atomGroup: 11, atomRank: 1)
!2701 = !DILocation(line: 1072, column: 71, scope: !2671)
!2702 = !DILocation(line: 1072, column: 79, scope: !2671, atomGroup: 13, atomRank: 2)
!2703 = !DILocation(line: 1073, column: 15, scope: !2704)
!2704 = distinct !DILexicalBlock(scope: !2671, file: !44, line: 1073, column: 9)
!2705 = !DILocation(line: 1073, column: 20, scope: !2704, atomGroup: 14, atomRank: 2)
!2706 = !DILocation(line: 1073, column: 34, scope: !2704, atomGroup: 14, atomRank: 1)
!2707 = !DILocation(line: 1073, column: 43, scope: !2704)
!2708 = !DILocation(line: 1073, column: 51, scope: !2704, atomGroup: 15, atomRank: 2)
!2709 = !DILocation(line: 1073, column: 56, scope: !2704, atomGroup: 15, atomRank: 1)
!2710 = !DILocation(line: 1073, column: 65, scope: !2704)
!2711 = !DILocation(line: 1073, column: 75, scope: !2704, atomGroup: 16, atomRank: 2)
!2712 = !DILocation(line: 1073, column: 80, scope: !2704, atomGroup: 16, atomRank: 1)
!2713 = !DILocation(line: 1074, column: 15, scope: !2704)
!2714 = !DILocation(line: 1074, column: 28, scope: !2704, atomGroup: 17, atomRank: 1)
!2715 = !DILocation(line: 1077, column: 28, scope: !2671, atomGroup: 20, atomRank: 3)
!2716 = !DILocation(line: 1078, column: 29, scope: !2671)
!2717 = !DILocation(line: 1078, column: 29, scope: !2671, atomGroup: 21, atomRank: 3)
!2718 = !DILocation(line: 1078, column: 18, scope: !2671, atomGroup: 21, atomRank: 2)
!2719 = !DILocation(line: 1079, column: 28, scope: !2671)
!2720 = !DILocation(line: 1079, column: 28, scope: !2671, atomGroup: 22, atomRank: 3)
!2721 = !DILocation(line: 1079, column: 17, scope: !2671, atomGroup: 22, atomRank: 2)
!2722 = !DILocation(line: 1080, column: 20, scope: !2723, atomGroup: 23, atomRank: 2)
!2723 = distinct !DILexicalBlock(scope: !2671, file: !44, line: 1080, column: 9)
!2724 = !DILocation(line: 1080, column: 36, scope: !2723, atomGroup: 23, atomRank: 1)
!2725 = !DILocation(line: 1081, column: 37, scope: !2723)
!2726 = !DILocation(line: 1081, column: 51, scope: !2723)
!2727 = !DILocation(line: 1081, column: 25, scope: !2723, atomGroup: 25, atomRank: 2)
!2728 = !DILocation(line: 1080, column: 61, scope: !2723, atomGroup: 25, atomRank: 1)
!2729 = !DILocation(line: 1084, column: 24, scope: !2730, atomGroup: 27, atomRank: 2)
!2730 = distinct !DILexicalBlock(scope: !2671, file: !44, line: 1084, column: 9)
!2731 = !DILocation(line: 1084, column: 29, scope: !2730, atomGroup: 27, atomRank: 1)
!2732 = !DILocation(line: 1085, column: 20, scope: !2730, atomGroup: 28, atomRank: 2)
!2733 = !DILocation(line: 1085, column: 36, scope: !2730, atomGroup: 28, atomRank: 1)
!2734 = !DILocation(line: 1086, column: 37, scope: !2730)
!2735 = !DILocation(line: 1086, column: 50, scope: !2730)
!2736 = !DILocation(line: 1086, column: 25, scope: !2730, atomGroup: 30, atomRank: 2)
!2737 = !DILocation(line: 1084, column: 29, scope: !2730, atomGroup: 30, atomRank: 1)
!2738 = !DILocation(line: 1089, column: 5, scope: !2671)
!2739 = !DILocation(line: 1090, column: 22, scope: !2671)
!2740 = !DILocation(line: 1090, column: 5, scope: !2671)
!2741 = !DILocation(line: 1091, column: 1, scope: !2671)
!2742 = !DILocation(line: 1091, column: 1, scope: !2671, atomGroup: 32, atomRank: 1)
!2743 = !DISubprogram(name: "EftVram_Init", scope: !44, file: !44, line: 1051, type: !829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2744 = !DISubprogram(name: "Heap_Alloc", scope: !2745, file: !2745, line: 23, type: !2746, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2745 = !DIFile(filename: "include/sys/heap.h", directory: "/tmp/bt3")
!2746 = !DISubroutineType(types: !2747)
!2747 = !{!236, !37, !52, !37, !37}
!2748 = distinct !DISubprogram(name: "Port_StageSurfacePreviewDraw", scope: !44, file: !44, line: 1093, type: !829, scopeLine: 1093, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2749 = !DILocation(line: 1094, column: 9, scope: !2750)
!2750 = distinct !DILexicalBlock(scope: !2748, file: !44, line: 1094, column: 9)
!2751 = !DILocation(line: 1094, column: 18, scope: !2750, atomGroup: 1, atomRank: 2)
!2752 = !DILocation(line: 1094, column: 23, scope: !2750, atomGroup: 1, atomRank: 1)
!2753 = !DILocation(line: 1094, column: 27, scope: !2750)
!2754 = !DILocation(line: 1094, column: 27, scope: !2750, atomGroup: 2, atomRank: 2)
!2755 = !DILocation(line: 1094, column: 23, scope: !2750, atomGroup: 2, atomRank: 1)
!2756 = !DILocation(line: 1124, column: 9, scope: !2757, inlinedAt: !2759)
!2757 = distinct !DILexicalBlock(scope: !2758, file: !44, line: 1124, column: 9)
!2758 = distinct !DISubprogram(name: "EftSurf_Update", scope: !44, file: !44, line: 1123, type: !829, scopeLine: 1123, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2759 = distinct !DILocation(line: 1098, column: 5, scope: !2748)
!2760 = !DILocation(line: 1124, column: 9, scope: !2757, inlinedAt: !2759, atomGroup: 1, atomRank: 2)
!2761 = !DILocation(line: 1124, column: 9, scope: !2757, inlinedAt: !2759, atomGroup: 1, atomRank: 1)
!2762 = !DILocation(line: 1125, column: 15, scope: !2763, inlinedAt: !2759)
!2763 = distinct !DILexicalBlock(scope: !2764, file: !44, line: 1125, column: 13)
!2764 = distinct !DILexicalBlock(scope: !2757, file: !44, line: 1124, column: 29)
!2765 = !DILocation(line: 1125, column: 33, scope: !2763, inlinedAt: !2759)
!2766 = !DILocation(line: 1125, column: 39, scope: !2763, inlinedAt: !2759)
!2767 = !DILocation(line: 1125, column: 39, scope: !2763, inlinedAt: !2759, atomGroup: 2, atomRank: 2)
!2768 = !DILocation(line: 1125, column: 13, scope: !2763, inlinedAt: !2759, atomGroup: 2, atomRank: 1)
!2769 = !DILocation(line: 1126, column: 29, scope: !2770, inlinedAt: !2759)
!2770 = distinct !DILexicalBlock(scope: !2763, file: !44, line: 1125, column: 49)
!2771 = !DILocation(line: 1126, column: 39, scope: !2770, inlinedAt: !2759)
!2772 = !DILocation(line: 1126, column: 13, scope: !2770, inlinedAt: !2759)
!2773 = !DILocation(line: 1127, column: 9, scope: !2770, inlinedAt: !2759)
!2774 = !DILocation(line: 1128, column: 32, scope: !2764, inlinedAt: !2759)
!2775 = !DILocation(line: 1128, column: 42, scope: !2764, inlinedAt: !2759)
!2776 = !DILocation(line: 1128, column: 9, scope: !2764, inlinedAt: !2759)
!2777 = !DILocation(line: 1129, column: 5, scope: !2764, inlinedAt: !2759)
!2778 = !DILocation(line: 1975, column: 9, scope: !2779, inlinedAt: !2783)
!2779 = distinct !DILexicalBlock(scope: !2780, file: !44, line: 1975, column: 9)
!2780 = distinct !DISubprogram(name: "EftSurf_BuildPalettes", scope: !44, file: !44, line: 1972, type: !829, scopeLine: 1972, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2781, keyInstructions: true)
!2781 = !{!2782}
!2782 = !DILocalVariable(name: "rt", scope: !2780, file: !44, line: 1973, type: !2437)
!2783 = distinct !DILocation(line: 1099, column: 5, scope: !2748)
!2784 = !DILocation(line: 1975, column: 18, scope: !2779, inlinedAt: !2783, atomGroup: 1, atomRank: 2)
!2785 = !DILocation(line: 1975, column: 18, scope: !2779, inlinedAt: !2783, atomGroup: 1, atomRank: 1)
!2786 = !DILocation(line: 0, scope: !2780, inlinedAt: !2783)
!2787 = !DILocation(line: 1977, column: 17, scope: !2788, inlinedAt: !2783)
!2788 = distinct !DILexicalBlock(scope: !2789, file: !44, line: 1977, column: 13)
!2789 = distinct !DILexicalBlock(scope: !2779, file: !44, line: 1975, column: 24)
!2790 = !DILocation(line: 1977, column: 23, scope: !2788, inlinedAt: !2783, atomGroup: 3, atomRank: 1)
!2791 = !DILocation(line: 1979, column: 33, scope: !2792, inlinedAt: !2783)
!2792 = distinct !DILexicalBlock(scope: !2793, file: !44, line: 1978, column: 37)
!2793 = distinct !DILexicalBlock(scope: !2794, file: !44, line: 1978, column: 17)
!2794 = distinct !DILexicalBlock(scope: !2788, file: !44, line: 1977, column: 30)
!2795 = !DILocation(line: 1979, column: 43, scope: !2792, inlinedAt: !2783, atomGroup: 5, atomRank: 2)
!2796 = !DILocation(line: 1979, column: 26, scope: !2792, inlinedAt: !2783, atomGroup: 5, atomRank: 1)
!2797 = !DILocation(line: 1980, column: 17, scope: !2792, inlinedAt: !2783)
!2798 = !DILocation(line: 1981, column: 27, scope: !2792, inlinedAt: !2783)
!2799 = !DILocation(line: 1981, column: 27, scope: !2792, inlinedAt: !2783, atomGroup: 6, atomRank: 2)
!2800 = !DILocation(line: 1981, column: 27, scope: !2792, inlinedAt: !2783, atomGroup: 6, atomRank: 1)
!2801 = !DILocation(line: 1982, column: 13, scope: !2792, inlinedAt: !2783)
!2802 = !DILocation(line: 1100, column: 5, scope: !2748)
!2803 = !DILocation(line: 1101, column: 5, scope: !2748)
!2804 = !DILocation(line: 1102, column: 5, scope: !2748)
!2805 = !DILocation(line: 1103, column: 1, scope: !2748)
!2806 = !DILocation(line: 1103, column: 1, scope: !2748, atomGroup: 4, atomRank: 1)
!2807 = !DILocation(line: 1124, column: 9, scope: !2757)
!2808 = !DILocation(line: 1124, column: 9, scope: !2757, atomGroup: 1, atomRank: 2)
!2809 = !DILocation(line: 1124, column: 9, scope: !2757, atomGroup: 1, atomRank: 1)
!2810 = !DILocation(line: 1125, column: 15, scope: !2763)
!2811 = !DILocation(line: 1125, column: 33, scope: !2763)
!2812 = !DILocation(line: 1125, column: 39, scope: !2763)
!2813 = !DILocation(line: 1125, column: 39, scope: !2763, atomGroup: 2, atomRank: 2)
!2814 = !DILocation(line: 1125, column: 13, scope: !2763, atomGroup: 2, atomRank: 1)
!2815 = !DILocation(line: 1126, column: 29, scope: !2770)
!2816 = !DILocation(line: 1126, column: 39, scope: !2770)
!2817 = !DILocation(line: 1126, column: 13, scope: !2770)
!2818 = !DILocation(line: 1127, column: 9, scope: !2770)
!2819 = !DILocation(line: 1128, column: 32, scope: !2764)
!2820 = !DILocation(line: 1128, column: 42, scope: !2764)
!2821 = !DILocation(line: 1128, column: 9, scope: !2764)
!2822 = !DILocation(line: 1129, column: 5, scope: !2764)
!2823 = !DILocation(line: 1130, column: 1, scope: !2758, atomGroup: 3, atomRank: 1)
!2824 = !DILocation(line: 1975, column: 9, scope: !2779)
!2825 = !DILocation(line: 1975, column: 18, scope: !2779, atomGroup: 1, atomRank: 2)
!2826 = !DILocation(line: 1975, column: 18, scope: !2779, atomGroup: 1, atomRank: 1)
!2827 = !DILocation(line: 0, scope: !2780)
!2828 = !DILocation(line: 1977, column: 17, scope: !2788)
!2829 = !DILocation(line: 1977, column: 23, scope: !2788, atomGroup: 3, atomRank: 1)
!2830 = !DILocation(line: 1979, column: 33, scope: !2792)
!2831 = !DILocation(line: 1979, column: 43, scope: !2792, atomGroup: 5, atomRank: 2)
!2832 = !DILocation(line: 1979, column: 26, scope: !2792, atomGroup: 5, atomRank: 1)
!2833 = !DILocation(line: 1980, column: 17, scope: !2792)
!2834 = !DILocation(line: 1981, column: 27, scope: !2792)
!2835 = !DILocation(line: 1981, column: 27, scope: !2792, atomGroup: 6, atomRank: 2)
!2836 = !DILocation(line: 1981, column: 27, scope: !2792, atomGroup: 6, atomRank: 1)
!2837 = !DILocation(line: 1982, column: 13, scope: !2792)
!2838 = !DILocation(line: 1985, column: 1, scope: !2780, atomGroup: 7, atomRank: 1)
!2839 = !DISubprogram(name: "EftVram_UploadAll", scope: !44, file: !44, line: 1053, type: !829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2840 = !DISubprogram(name: "EftVram_Reset", scope: !44, file: !44, line: 1054, type: !829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2841 = distinct !DISubprogram(name: "EftSurf_DrawMeshes", scope: !44, file: !44, line: 1376, type: !829, scopeLine: 1376, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2842, keyInstructions: true)
!2842 = !{!2843, !2847, !2848, !2849, !2850, !2851, !2853, !2854, !2855, !2857, !2858, !2859, !2860, !2861, !2862, !2863, !2864, !2865, !2866, !2867, !2868, !2869, !2870, !2873, !2874, !2875, !2876, !2877, !2878, !2881}
!2843 = !DILocalVariable(name: "out", scope: !2841, file: !44, line: 1377, type: !2844)
!2844 = !DICompositeType(tag: DW_TAG_array_type, baseType: !94, size: 3456, elements: !2845)
!2845 = !{!2846}
!2846 = !DISubrange(count: 9)
!2847 = !DILocalVariable(name: "diff", scope: !2841, file: !44, line: 1378, type: !98)
!2848 = !DILocalVariable(name: "cam", scope: !2841, file: !44, line: 1379, type: !98)
!2849 = !DILocalVariable(name: "tex", scope: !2841, file: !44, line: 1380, type: !1700)
!2850 = !DILocalVariable(name: "dist", scope: !2841, file: !44, line: 1381, type: !673)
!2851 = !DILocalVariable(name: "fog", scope: !2841, file: !44, line: 1382, type: !2852)
!2852 = !DICompositeType(tag: DW_TAG_array_type, baseType: !98, size: 384, align: 128, elements: !104)
!2853 = !DILocalVariable(name: "light", scope: !2841, file: !44, line: 1383, type: !98)
!2854 = !DILocalVariable(name: "height", scope: !2841, file: !44, line: 1384, type: !30)
!2855 = !DILocalVariable(name: "w", scope: !2841, file: !44, line: 1385, type: !2856)
!2856 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2363, size: 32)
!2857 = !DILocalVariable(name: "rt", scope: !2841, file: !44, line: 1386, type: !2437)
!2858 = !DILocalVariable(name: "distSq", scope: !2841, file: !44, line: 1387, type: !30)
!2859 = !DILocalVariable(name: "invDist", scope: !2841, file: !44, line: 1388, type: !30)
!2860 = !DILocalVariable(name: "texs", scope: !2841, file: !44, line: 1389, type: !64)
!2861 = !DILocalVariable(name: "mesh", scope: !2841, file: !44, line: 1390, type: !82)
!2862 = !DILocalVariable(name: "meshCount", scope: !2841, file: !44, line: 1391, type: !37)
!2863 = !DILocalVariable(name: "bright", scope: !2841, file: !44, line: 1392, type: !30)
!2864 = !DILocalVariable(name: "i", scope: !2841, file: !44, line: 1393, type: !37)
!2865 = !DILocalVariable(name: "j", scope: !2841, file: !44, line: 1394, type: !37)
!2866 = !DILocalVariable(name: "tex0", scope: !2841, file: !44, line: 1395, type: !75)
!2867 = !DILocalVariable(name: "zBias", scope: !2841, file: !44, line: 1396, type: !37)
!2868 = !DILocalVariable(name: "near", scope: !2841, file: !44, line: 1397, type: !37)
!2869 = !DILocalVariable(name: "layer", scope: !2841, file: !44, line: 1398, type: !37)
!2870 = !DILocalVariable(name: "flags", scope: !2871, file: !44, line: 1417, type: !37)
!2871 = distinct !DILexicalBlock(scope: !2872, file: !44, line: 1416, column: 45)
!2872 = distinct !DILexicalBlock(scope: !2841, file: !44, line: 1416, column: 5)
!2873 = !DILocalVariable(name: "u", scope: !2871, file: !44, line: 1418, type: !30)
!2874 = !DILocalVariable(name: "fade", scope: !2871, file: !44, line: 1419, type: !30)
!2875 = !DILocalVariable(name: "v", scope: !2871, file: !44, line: 1420, type: !30)
!2876 = !DILocalVariable(name: "tri", scope: !2871, file: !44, line: 1421, type: !118)
!2877 = !DILocalVariable(name: "triCount", scope: !2871, file: !44, line: 1422, type: !37)
!2878 = !DILocalVariable(name: "d", scope: !2879, file: !44, line: 1450, type: !30)
!2879 = distinct !DILexicalBlock(scope: !2880, file: !44, line: 1449, column: 28)
!2880 = distinct !DILexicalBlock(scope: !2871, file: !44, line: 1449, column: 13)
!2881 = !DILocalVariable(name: "k", scope: !2882, file: !44, line: 1466, type: !37)
!2882 = distinct !DILexicalBlock(scope: !2883, file: !44, line: 1465, column: 47)
!2883 = distinct !DILexicalBlock(scope: !2871, file: !44, line: 1465, column: 9)
!2884 = distinct !DIAssignID()
!2885 = distinct !DIAssignID()
!2886 = !DILocation(line: 0, scope: !2841)
!2887 = distinct !DIAssignID()
!2888 = distinct !DIAssignID()
!2889 = distinct !DIAssignID()
!2890 = distinct !DIAssignID()
!2891 = distinct !DIAssignID()
!2892 = distinct !DIAssignID()
!2893 = distinct !DIAssignID()
!2894 = !DILocation(line: 1377, column: 5, scope: !2841)
!2895 = !DILocation(line: 1378, column: 5, scope: !2841)
!2896 = !DILocation(line: 1379, column: 5, scope: !2841)
!2897 = !DILocation(line: 1380, column: 5, scope: !2841)
!2898 = !DILocation(line: 1381, column: 5, scope: !2841)
!2899 = !DILocation(line: 1382, column: 5, scope: !2841)
!2900 = !DILocation(line: 1383, column: 5, scope: !2841)
!2901 = !DILocation(line: 1384, column: 5, scope: !2841)
!2902 = !DILocation(line: 1385, column: 34, scope: !2841, atomGroup: 1, atomRank: 2)
!2903 = !DILocation(line: 1387, column: 22, scope: !2841)
!2904 = !DILocation(line: 1387, column: 28, scope: !2841)
!2905 = !DILocation(line: 1387, column: 37, scope: !2841, atomGroup: 3, atomRank: 2)
!2906 = !DILocation(line: 1388, column: 33, scope: !2841, atomGroup: 4, atomRank: 2)
!2907 = !DILocation(line: 1389, column: 43, scope: !2841)
!2908 = !DILocation(line: 1389, column: 49, scope: !2841)
!2909 = !DILocation(line: 1389, column: 49, scope: !2841, atomGroup: 5, atomRank: 2)
!2910 = !DILocation(line: 1390, column: 50, scope: !2841)
!2911 = !DILocation(line: 1390, column: 50, scope: !2841, atomGroup: 6, atomRank: 2)
!2912 = !DILocation(line: 1391, column: 30, scope: !2841)
!2913 = !DILocation(line: 1391, column: 30, scope: !2841, atomGroup: 7, atomRank: 2)
!2914 = !DILocation(line: 1400, column: 5, scope: !2841)
!2915 = !DILocation(line: 1401, column: 5, scope: !2841)
!2916 = !DILocation(line: 1402, column: 28, scope: !2841, atomGroup: 8, atomRank: 3)
!2917 = !DILocation(line: 1402, column: 28, scope: !2841, atomGroup: 8, atomRank: 2)
!2918 = !DILocation(line: 1402, column: 5, scope: !2841)
!2919 = !DILocation(line: 1402, column: 19, scope: !2841)
!2920 = !DILocation(line: 1402, column: 26, scope: !2841, atomGroup: 8, atomRank: 1)
!2921 = !DILocation(line: 1403, column: 45, scope: !2841)
!2922 = !DILocation(line: 1403, column: 58, scope: !2841)
!2923 = !DILocation(line: 1403, column: 44, scope: !2841)
!2924 = !DILocation(line: 1403, column: 5, scope: !2841)
!2925 = !DILocation(line: 1404, column: 5, scope: !2841)
!2926 = !DILocation(line: 1405, column: 14, scope: !2841, atomGroup: 9, atomRank: 2)
!2927 = !DILocation(line: 1405, column: 5, scope: !2841)
!2928 = !DILocation(line: 1405, column: 12, scope: !2841, atomGroup: 9, atomRank: 1)
!2929 = distinct !DIAssignID()
!2930 = !DILocation(line: 0, scope: !2268, inlinedAt: !2931)
!2931 = distinct !DILocation(line: 1406, column: 14, scope: !2841)
!2932 = !DILocation(line: 933, column: 5, scope: !2268, inlinedAt: !2931)
!2933 = !DILocation(line: 936, column: 5, scope: !2268, inlinedAt: !2931)
!2934 = !DILocation(line: 937, column: 19, scope: !2268, inlinedAt: !2931)
!2935 = !DILocation(line: 937, column: 14, scope: !2268, inlinedAt: !2931)
!2936 = !DILocation(line: 937, column: 28, scope: !2268, inlinedAt: !2931)
!2937 = !DILocation(line: 937, column: 11, scope: !2268, inlinedAt: !2931, atomGroup: 2, atomRank: 2)
!2938 = !DILocation(line: 938, column: 15, scope: !2281, inlinedAt: !2931, atomGroup: 3, atomRank: 2)
!2939 = !DILocation(line: 938, column: 15, scope: !2281, inlinedAt: !2931, atomGroup: 3, atomRank: 1)
!2940 = !DILocation(line: 941, column: 15, scope: !2284, inlinedAt: !2931, atomGroup: 5, atomRank: 2)
!2941 = !DILocation(line: 941, column: 15, scope: !2284, inlinedAt: !2931, atomGroup: 5, atomRank: 1)
!2942 = !DILocation(line: 945, column: 1, scope: !2268, inlinedAt: !2931)
!2943 = !DILocalVariable(name: "blend", arg: 1, scope: !2944, file: !44, line: 1574, type: !37)
!2944 = distinct !DISubprogram(name: "EftSurf_BeginDraw", scope: !44, file: !44, line: 1574, type: !629, scopeLine: 1574, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2945, keyInstructions: true)
!2945 = !{!2943, !2946, !2947, !2949}
!2946 = !DILocalVariable(name: "noDepthTest", arg: 2, scope: !2944, file: !44, line: 1574, type: !37)
!2947 = !DILocalVariable(name: "p", scope: !2944, file: !44, line: 1575, type: !2948)
!2948 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !75, size: 32)
!2949 = !DILocalVariable(name: "ztst", scope: !2944, file: !44, line: 1576, type: !37)
!2950 = !DILocation(line: 0, scope: !2944, inlinedAt: !2951)
!2951 = distinct !DILocation(line: 1407, column: 5, scope: !2841)
!2952 = !DILocation(line: 1581, column: 9, scope: !2944, inlinedAt: !2951, atomGroup: 4, atomRank: 3)
!2953 = !DILocation(line: 1581, column: 9, scope: !2944, inlinedAt: !2951, atomGroup: 4, atomRank: 2)
!2954 = !DILocation(line: 1582, column: 10, scope: !2944, inlinedAt: !2951, atomGroup: 5, atomRank: 1)
!2955 = !DILocation(line: 1583, column: 5, scope: !2944, inlinedAt: !2951)
!2956 = !DILocation(line: 1583, column: 10, scope: !2944, inlinedAt: !2951, atomGroup: 6, atomRank: 1)
!2957 = !DILocation(line: 1584, column: 7, scope: !2944, inlinedAt: !2951, atomGroup: 7, atomRank: 2)
!2958 = !DILocation(line: 0, scope: !2959, inlinedAt: !2951)
!2959 = distinct !DILexicalBlock(scope: !2944, file: !44, line: 1585, column: 9)
!2960 = !DILocation(line: 1598, column: 10, scope: !2944, inlinedAt: !2951, atomGroup: 20, atomRank: 1)
!2961 = !DILocation(line: 1599, column: 5, scope: !2944, inlinedAt: !2951)
!2962 = !DILocation(line: 1599, column: 10, scope: !2944, inlinedAt: !2951, atomGroup: 21, atomRank: 1)
!2963 = !DILocation(line: 1600, column: 7, scope: !2944, inlinedAt: !2951, atomGroup: 22, atomRank: 2)
!2964 = !DILocation(line: 1601, column: 10, scope: !2944, inlinedAt: !2951, atomGroup: 23, atomRank: 1)
!2965 = !DILocation(line: 1602, column: 5, scope: !2944, inlinedAt: !2951)
!2966 = !DILocation(line: 1602, column: 10, scope: !2944, inlinedAt: !2951, atomGroup: 24, atomRank: 1)
!2967 = !DILocation(line: 1603, column: 7, scope: !2944, inlinedAt: !2951, atomGroup: 25, atomRank: 2)
!2968 = !DILocation(line: 1604, column: 10, scope: !2944, inlinedAt: !2951, atomGroup: 26, atomRank: 1)
!2969 = !DILocation(line: 1605, column: 5, scope: !2944, inlinedAt: !2951)
!2970 = !DILocation(line: 1605, column: 10, scope: !2944, inlinedAt: !2951, atomGroup: 27, atomRank: 1)
!2971 = !DILocation(line: 1606, column: 7, scope: !2944, inlinedAt: !2951, atomGroup: 28, atomRank: 2)
!2972 = !DILocation(line: 1607, column: 10, scope: !2944, inlinedAt: !2951, atomGroup: 29, atomRank: 1)
!2973 = !DILocation(line: 1608, column: 5, scope: !2944, inlinedAt: !2951)
!2974 = !DILocation(line: 1608, column: 10, scope: !2944, inlinedAt: !2951, atomGroup: 30, atomRank: 1)
!2975 = !DILocation(line: 1609, column: 7, scope: !2944, inlinedAt: !2951, atomGroup: 31, atomRank: 2)
!2976 = !DILocation(line: 1610, column: 10, scope: !2944, inlinedAt: !2951, atomGroup: 32, atomRank: 1)
!2977 = !DILocation(line: 1611, column: 5, scope: !2944, inlinedAt: !2951)
!2978 = !DILocation(line: 1611, column: 10, scope: !2944, inlinedAt: !2951, atomGroup: 33, atomRank: 1)
!2979 = !DILocation(line: 1612, column: 7, scope: !2944, inlinedAt: !2951, atomGroup: 34, atomRank: 2)
!2980 = !DILocation(line: 1613, column: 10, scope: !2944, inlinedAt: !2951, atomGroup: 35, atomRank: 1)
!2981 = !DILocation(line: 1614, column: 5, scope: !2944, inlinedAt: !2951)
!2982 = !DILocation(line: 1614, column: 10, scope: !2944, inlinedAt: !2951, atomGroup: 36, atomRank: 1)
!2983 = !DILocation(line: 1615, column: 7, scope: !2944, inlinedAt: !2951, atomGroup: 37, atomRank: 2)
!2984 = !DILocation(line: 1616, column: 10, scope: !2944, inlinedAt: !2951, atomGroup: 38, atomRank: 1)
!2985 = !DILocation(line: 1617, column: 5, scope: !2944, inlinedAt: !2951)
!2986 = !DILocation(line: 1617, column: 10, scope: !2944, inlinedAt: !2951, atomGroup: 39, atomRank: 1)
!2987 = !DILocation(line: 1618, column: 7, scope: !2944, inlinedAt: !2951, atomGroup: 40, atomRank: 2)
!2988 = !DILocation(line: 1619, column: 10, scope: !2944, inlinedAt: !2951, atomGroup: 41, atomRank: 1)
!2989 = !DILocation(line: 1620, column: 5, scope: !2944, inlinedAt: !2951)
!2990 = !DILocation(line: 1620, column: 10, scope: !2944, inlinedAt: !2951, atomGroup: 42, atomRank: 1)
!2991 = !DILocation(line: 1621, column: 7, scope: !2944, inlinedAt: !2951, atomGroup: 43, atomRank: 2)
!2992 = !DILocation(line: 1622, column: 10, scope: !2944, inlinedAt: !2951, atomGroup: 44, atomRank: 1)
!2993 = !DILocation(line: 1623, column: 5, scope: !2944, inlinedAt: !2951)
!2994 = !DILocation(line: 1623, column: 10, scope: !2944, inlinedAt: !2951, atomGroup: 45, atomRank: 1)
!2995 = !DILocation(line: 1624, column: 7, scope: !2944, inlinedAt: !2951, atomGroup: 46, atomRank: 2)
!2996 = !DILocation(line: 1625, column: 10, scope: !2944, inlinedAt: !2951, atomGroup: 47, atomRank: 1)
!2997 = !DILocation(line: 1626, column: 5, scope: !2944, inlinedAt: !2951)
!2998 = !DILocation(line: 1626, column: 10, scope: !2944, inlinedAt: !2951, atomGroup: 48, atomRank: 1)
!2999 = !DILocation(line: 1627, column: 7, scope: !2944, inlinedAt: !2951, atomGroup: 49, atomRank: 2)
!3000 = !DILocation(line: 1628, column: 19, scope: !2944, inlinedAt: !2951)
!3001 = !DILocation(line: 1628, column: 25, scope: !2944, inlinedAt: !2951)
!3002 = !DILocation(line: 1628, column: 12, scope: !2944, inlinedAt: !2951)
!3003 = !DILocation(line: 1628, column: 12, scope: !2944, inlinedAt: !2951, atomGroup: 50, atomRank: 3)
!3004 = !DILocation(line: 1628, column: 10, scope: !2944, inlinedAt: !2951, atomGroup: 50, atomRank: 1)
!3005 = !DILocation(line: 1629, column: 5, scope: !2944, inlinedAt: !2951)
!3006 = !DILocation(line: 1629, column: 10, scope: !2944, inlinedAt: !2951, atomGroup: 51, atomRank: 1)
!3007 = !DILocation(line: 1630, column: 7, scope: !2944, inlinedAt: !2951, atomGroup: 52, atomRank: 2)
!3008 = !DILocation(line: 1631, column: 10, scope: !2944, inlinedAt: !2951, atomGroup: 53, atomRank: 1)
!3009 = !DILocation(line: 1632, column: 5, scope: !2944, inlinedAt: !2951)
!3010 = !DILocation(line: 1632, column: 10, scope: !2944, inlinedAt: !2951, atomGroup: 54, atomRank: 1)
!3011 = !DILocation(line: 1633, column: 7, scope: !2944, inlinedAt: !2951, atomGroup: 55, atomRank: 2)
!3012 = !DILocation(line: 1634, column: 10, scope: !2944, inlinedAt: !2951, atomGroup: 56, atomRank: 1)
!3013 = !DILocation(line: 1635, column: 5, scope: !2944, inlinedAt: !2951)
!3014 = !DILocation(line: 1635, column: 10, scope: !2944, inlinedAt: !2951, atomGroup: 57, atomRank: 1)
!3015 = !DILocation(line: 1636, column: 7, scope: !2944, inlinedAt: !2951, atomGroup: 58, atomRank: 2)
!3016 = !DILocation(line: 1637, column: 19, scope: !2944, inlinedAt: !2951)
!3017 = !DILocation(line: 1637, column: 5, scope: !2944, inlinedAt: !2951)
!3018 = !DILocation(line: 1408, column: 47, scope: !2841)
!3019 = !DILocation(line: 1408, column: 5, scope: !2841)
!3020 = !DILocation(line: 1409, column: 16, scope: !2841)
!3021 = !DILocation(line: 1409, column: 36, scope: !2841, atomGroup: 11, atomRank: 2)
!3022 = !DILocation(line: 1409, column: 5, scope: !2841)
!3023 = !DILocation(line: 1409, column: 14, scope: !2841, atomGroup: 11, atomRank: 1)
!3024 = distinct !DIAssignID()
!3025 = !DILocation(line: 1410, column: 13, scope: !3026)
!3026 = distinct !DILexicalBlock(scope: !2841, file: !44, line: 1410, column: 9)
!3027 = !DILocation(line: 1410, column: 20, scope: !3026, atomGroup: 12, atomRank: 2)
!3028 = !DILocation(line: 1410, column: 20, scope: !3026, atomGroup: 12, atomRank: 1)
!3029 = !DILocation(line: 1386, column: 41, scope: !2841, atomGroup: 2, atomRank: 2)
!3030 = !DILocation(line: 1411, column: 35, scope: !3031)
!3031 = distinct !DILexicalBlock(scope: !3026, file: !44, line: 1410, column: 26)
!3032 = !DILocation(line: 1411, column: 43, scope: !3031)
!3033 = !DILocation(line: 1411, column: 54, scope: !3031)
!3034 = !DILocalVariable(name: "rt", arg: 1, scope: !3035, file: !44, line: 1370, type: !3038)
!3035 = distinct !DISubprogram(name: "EftSurfRt_GetTex", scope: !44, file: !44, line: 1370, type: !3036, scopeLine: 1370, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3039, keyInstructions: true)
!3036 = !DISubroutineType(types: !3037)
!3037 = !{!2292, !3038, !37}
!3038 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2390, size: 64)
!3039 = !{!3034, !3040}
!3040 = !DILocalVariable(name: "idx", arg: 2, scope: !3035, file: !44, line: 1370, type: !37)
!3041 = !DILocation(line: 0, scope: !3035, inlinedAt: !3042)
!3042 = distinct !DILocation(line: 1411, column: 18, scope: !3031)
!3043 = !DILocation(line: 1371, column: 17, scope: !3035, inlinedAt: !3042)
!3044 = !DILocation(line: 1371, column: 13, scope: !3035, inlinedAt: !3042, atomGroup: 1, atomRank: 3)
!3045 = !DILocation(line: 1371, column: 12, scope: !3035, inlinedAt: !3042, atomGroup: 1, atomRank: 2)
!3046 = !DILocation(line: 1411, column: 61, scope: !3031, atomGroup: 13, atomRank: 2)
!3047 = !DILocation(line: 1411, column: 16, scope: !3031, atomGroup: 13, atomRank: 1)
!3048 = distinct !DIAssignID()
!3049 = !DILocation(line: 1412, column: 43, scope: !3031)
!3050 = !DILocation(line: 0, scope: !3035, inlinedAt: !3051)
!3051 = distinct !DILocation(line: 1412, column: 18, scope: !3031)
!3052 = !DILocation(line: 1371, column: 13, scope: !3035, inlinedAt: !3051, atomGroup: 1, atomRank: 3)
!3053 = !DILocation(line: 1371, column: 12, scope: !3035, inlinedAt: !3051, atomGroup: 1, atomRank: 2)
!3054 = !DILocation(line: 1412, column: 61, scope: !3031, atomGroup: 14, atomRank: 2)
!3055 = !DILocation(line: 1412, column: 9, scope: !3031)
!3056 = !DILocation(line: 1412, column: 16, scope: !3031, atomGroup: 14, atomRank: 1)
!3057 = distinct !DIAssignID()
!3058 = !DILocation(line: 1413, column: 5, scope: !3031)
!3059 = !DILocation(line: 1414, column: 5, scope: !2841)
!3060 = !DILocation(line: 1415, column: 21, scope: !2841)
!3061 = !DILocation(line: 1415, column: 34, scope: !2841)
!3062 = !DILocation(line: 1415, column: 20, scope: !2841)
!3063 = !DILocation(line: 1415, column: 5, scope: !2841)
!3064 = !DILocation(line: 1416, column: 19, scope: !2872, atomGroup: 211, atomRank: 1)
!3065 = !DILocation(line: 1416, column: 5, scope: !2841, atomGroup: 212, atomRank: 1)
!3066 = !DILocation(line: 1424, column: 23, scope: !2871)
!3067 = !DILocation(line: 1424, column: 23, scope: !2871, atomGroup: 18, atomRank: 2)
!3068 = !DILocation(line: 0, scope: !2871)
!3069 = !DILocation(line: 1428, column: 21, scope: !3070)
!3070 = distinct !DILexicalBlock(scope: !2871, file: !44, line: 1428, column: 13)
!3071 = !DILocation(line: 1428, column: 21, scope: !3070, atomGroup: 20, atomRank: 2)
!3072 = !DILocation(line: 1428, column: 13, scope: !3070, atomGroup: 20, atomRank: 1)
!3073 = !DILocation(line: 1429, column: 23, scope: !3074)
!3074 = distinct !DILexicalBlock(scope: !3075, file: !44, line: 1429, column: 17)
!3075 = distinct !DILexicalBlock(scope: !3070, file: !44, line: 1428, column: 31)
!3076 = !DILocation(line: 1429, column: 27, scope: !3074, atomGroup: 21, atomRank: 2)
!3077 = !DILocation(line: 1429, column: 31, scope: !3074, atomGroup: 21, atomRank: 1)
!3078 = !DILocation(line: 1429, column: 50, scope: !3074)
!3079 = !DILocation(line: 1429, column: 56, scope: !3074)
!3080 = !DILocation(line: 1429, column: 44, scope: !3074, atomGroup: 22, atomRank: 2)
!3081 = !DILocation(line: 1429, column: 31, scope: !3074, atomGroup: 22, atomRank: 1)
!3082 = !DILocation(line: 1432, column: 20, scope: !3075)
!3083 = !DILocation(line: 1432, column: 36, scope: !3075)
!3084 = !DILocation(line: 1432, column: 36, scope: !3075, atomGroup: 24, atomRank: 2)
!3085 = !DILocation(line: 1433, column: 9, scope: !3075)
!3086 = !DILocation(line: 1437, column: 19, scope: !2871)
!3087 = !DILocation(line: 1437, column: 19, scope: !2871, atomGroup: 25, atomRank: 2)
!3088 = !DILocation(line: 1439, column: 19, scope: !2871)
!3089 = !DILocation(line: 1439, column: 19, scope: !2871, atomGroup: 27, atomRank: 2)
!3090 = !DILocation(line: 1440, column: 23, scope: !2871)
!3091 = !DILocation(line: 1440, column: 23, scope: !2871, atomGroup: 28, atomRank: 2)
!3092 = !DILocation(line: 1441, column: 21, scope: !2871)
!3093 = !DILocation(line: 1441, column: 21, scope: !2871, atomGroup: 29, atomRank: 2)
!3094 = !DILocation(line: 1442, column: 26, scope: !2871)
!3095 = !DILocation(line: 1442, column: 26, scope: !2871, atomGroup: 30, atomRank: 2)
!3096 = !DILocation(line: 1443, column: 19, scope: !3097)
!3097 = distinct !DILexicalBlock(scope: !2871, file: !44, line: 1443, column: 13)
!3098 = !DILocation(line: 1443, column: 19, scope: !3097, atomGroup: 31, atomRank: 2)
!3099 = !DILocation(line: 1443, column: 19, scope: !3097, atomGroup: 31, atomRank: 1)
!3100 = !DILocation(line: 1446, column: 42, scope: !3101)
!3101 = distinct !DILexicalBlock(scope: !2871, file: !44, line: 1446, column: 13)
!3102 = !DILocation(line: 1446, column: 35, scope: !3101)
!3103 = !DILocation(line: 1446, column: 57, scope: !3101)
!3104 = !DILocation(line: 1446, column: 50, scope: !3101)
!3105 = !DILocation(line: 1446, column: 14, scope: !3101)
!3106 = !DILocation(line: 1446, column: 14, scope: !3101, atomGroup: 33, atomRank: 2)
!3107 = !DILocation(line: 1446, column: 13, scope: !3101, atomGroup: 33, atomRank: 1)
!3108 = !DILocation(line: 1449, column: 19, scope: !2880)
!3109 = !DILocation(line: 1449, column: 19, scope: !2880, atomGroup: 35, atomRank: 2)
!3110 = !DILocation(line: 1449, column: 19, scope: !2880, atomGroup: 35, atomRank: 1)
!3111 = !DILocation(line: 1452, column: 59, scope: !2879)
!3112 = !DILocation(line: 1452, column: 52, scope: !2879)
!3113 = !DILocation(line: 1452, column: 13, scope: !2879)
!3114 = !DILocation(line: 1453, column: 17, scope: !2879, atomGroup: 36, atomRank: 2)
!3115 = !DILocation(line: 0, scope: !2879)
!3116 = !DILocation(line: 1454, column: 19, scope: !3117, atomGroup: 37, atomRank: 2)
!3117 = distinct !DILexicalBlock(scope: !2879, file: !44, line: 1454, column: 17)
!3118 = !DILocation(line: 1454, column: 19, scope: !3117, atomGroup: 37, atomRank: 1)
!3119 = !DILocation(line: 1458, column: 28, scope: !3120)
!3120 = distinct !DILexicalBlock(scope: !3121, file: !44, line: 1457, column: 35)
!3121 = distinct !DILexicalBlock(scope: !2879, file: !44, line: 1457, column: 17)
!3122 = !DILocation(line: 1458, column: 44, scope: !3120)
!3123 = !DILocation(line: 1458, column: 22, scope: !3120, atomGroup: 40, atomRank: 2)
!3124 = !DILocation(line: 1459, column: 13, scope: !3120)
!3125 = !DILocation(line: 1438, column: 14, scope: !2871, atomGroup: 26, atomRank: 1)
!3126 = !DILocation(line: 1462, column: 21, scope: !3127)
!3127 = distinct !DILexicalBlock(scope: !2871, file: !44, line: 1462, column: 13)
!3128 = !DILocation(line: 1462, column: 21, scope: !3127, atomGroup: 42, atomRank: 2)
!3129 = !DILocation(line: 1462, column: 13, scope: !3127, atomGroup: 42, atomRank: 1)
!3130 = !DILocation(line: 1465, column: 23, scope: !2883, atomGroup: 209, atomRank: 1)
!3131 = !DILocation(line: 1465, column: 9, scope: !2871, atomGroup: 210, atomRank: 1)
!3132 = !DILocation(line: 1468, column: 35, scope: !2882)
!3133 = !DILocation(line: 1468, column: 23, scope: !2882, atomGroup: 47, atomRank: 2)
!3134 = !DILocation(line: 1468, column: 21, scope: !2882, atomGroup: 47, atomRank: 1)
!3135 = distinct !DIAssignID()
!3136 = !DILocation(line: 1469, column: 59, scope: !2882)
!3137 = !DILocation(line: 1469, column: 35, scope: !2882)
!3138 = !DILocation(line: 1469, column: 23, scope: !2882, atomGroup: 48, atomRank: 2)
!3139 = !DILocation(line: 1469, column: 21, scope: !2882, atomGroup: 48, atomRank: 1)
!3140 = distinct !DIAssignID()
!3141 = !DILocation(line: 1470, column: 59, scope: !2882)
!3142 = !DILocation(line: 1470, column: 35, scope: !2882)
!3143 = !DILocation(line: 1470, column: 23, scope: !2882, atomGroup: 49, atomRank: 2)
!3144 = !DILocation(line: 1470, column: 21, scope: !2882, atomGroup: 49, atomRank: 1)
!3145 = distinct !DIAssignID()
!3146 = !DILocation(line: 0, scope: !2882)
!3147 = !DILocation(line: 1472, column: 13, scope: !2882, atomGroup: 208, atomRank: 1)
!3148 = !DILocation(line: 1473, column: 30, scope: !3149)
!3149 = distinct !DILexicalBlock(scope: !3150, file: !44, line: 1472, column: 37)
!3150 = distinct !DILexicalBlock(scope: !2882, file: !44, line: 1472, column: 13)
!3151 = !DILocation(line: 1473, column: 38, scope: !3149)
!3152 = !DILocation(line: 1473, column: 63, scope: !3149)
!3153 = !DILocation(line: 1473, column: 53, scope: !3149)
!3154 = !DILocation(line: 1473, column: 77, scope: !3149)
!3155 = !DILocation(line: 1473, column: 67, scope: !3149)
!3156 = !DILocation(line: 1473, column: 17, scope: !3149)
!3157 = !DILocation(line: 1474, column: 17, scope: !3149)
!3158 = !DILocation(line: 1474, column: 31, scope: !3149, atomGroup: 54, atomRank: 1)
!3159 = !DILocation(line: 1475, column: 24, scope: !3149)
!3160 = !DILocation(line: 1475, column: 17, scope: !3149)
!3161 = !DILocation(line: 1475, column: 30, scope: !3149, atomGroup: 55, atomRank: 1)
!3162 = !DILocation(line: 1476, column: 17, scope: !3149)
!3163 = !DILocation(line: 1476, column: 30, scope: !3149, atomGroup: 56, atomRank: 1)
!3164 = !DILocation(line: 1477, column: 27, scope: !3165, atomGroup: 57, atomRank: 1)
!3165 = distinct !DILexicalBlock(scope: !3149, file: !44, line: 1477, column: 21)
!3166 = !DILocation(line: 1478, column: 25, scope: !3167)
!3167 = distinct !DILexicalBlock(scope: !3168, file: !44, line: 1478, column: 25)
!3168 = distinct !DILexicalBlock(scope: !3165, file: !44, line: 1477, column: 35)
!3169 = !DILocation(line: 1478, column: 38, scope: !3167, atomGroup: 58, atomRank: 2)
!3170 = !DILocation(line: 0, scope: !3167)
!3171 = !DILocation(line: 1478, column: 38, scope: !3167, atomGroup: 58, atomRank: 1)
!3172 = !DILocation(line: 1483, column: 34, scope: !3168)
!3173 = !DILocation(line: 1483, column: 34, scope: !3168, atomGroup: 61, atomRank: 2)
!3174 = !DILocation(line: 1483, column: 34, scope: !3168, atomGroup: 61, atomRank: 1)
!3175 = !DILocation(line: 1484, column: 17, scope: !3168)
!3176 = !DILocation(line: 1484, column: 34, scope: !3177, atomGroup: 62, atomRank: 1)
!3177 = distinct !DILexicalBlock(scope: !3165, file: !44, line: 1484, column: 28)
!3178 = !DILocation(line: 1485, column: 62, scope: !3179)
!3179 = distinct !DILexicalBlock(scope: !3177, file: !44, line: 1484, column: 43)
!3180 = !DILocation(line: 1485, column: 21, scope: !3179)
!3181 = !DILocation(line: 1486, column: 40, scope: !3179)
!3182 = !DILocation(line: 1486, column: 21, scope: !3179)
!3183 = !DILocation(line: 1486, column: 37, scope: !3179)
!3184 = !DILocation(line: 1486, column: 37, scope: !3179, atomGroup: 63, atomRank: 2)
!3185 = !DILocation(line: 1486, column: 37, scope: !3179, atomGroup: 63, atomRank: 1)
!3186 = !DILocation(line: 1487, column: 25, scope: !3187)
!3187 = distinct !DILexicalBlock(scope: !3179, file: !44, line: 1487, column: 25)
!3188 = !DILocation(line: 1487, column: 33, scope: !3187, atomGroup: 64, atomRank: 2)
!3189 = !DILocation(line: 1487, column: 33, scope: !3187, atomGroup: 64, atomRank: 1)
!3190 = !DILocation(line: 1488, column: 33, scope: !3191, atomGroup: 65, atomRank: 1)
!3191 = distinct !DILexicalBlock(scope: !3187, file: !44, line: 1487, column: 43)
!3192 = !DILocation(line: 1489, column: 21, scope: !3191)
!3193 = !DILocation(line: 1490, column: 25, scope: !3194)
!3194 = distinct !DILexicalBlock(scope: !3179, file: !44, line: 1490, column: 25)
!3195 = !DILocation(line: 1490, column: 33, scope: !3194, atomGroup: 66, atomRank: 2)
!3196 = !DILocation(line: 1490, column: 33, scope: !3194, atomGroup: 66, atomRank: 1)
!3197 = !DILocation(line: 1493, column: 57, scope: !3179)
!3198 = !DILocation(line: 1493, column: 47, scope: !3179, atomGroup: 68, atomRank: 2)
!3199 = !DILocation(line: 1493, column: 21, scope: !3179)
!3200 = !DILocation(line: 1493, column: 31, scope: !3179, atomGroup: 68, atomRank: 1)
!3201 = !DILocation(line: 1494, column: 35, scope: !3202, atomGroup: 69, atomRank: 2)
!3202 = distinct !DILexicalBlock(scope: !3179, file: !44, line: 1494, column: 25)
!3203 = !DILocation(line: 1494, column: 35, scope: !3202, atomGroup: 69, atomRank: 1)
!3204 = !DILocation(line: 1495, column: 35, scope: !3205, atomGroup: 70, atomRank: 1)
!3205 = distinct !DILexicalBlock(scope: !3202, file: !44, line: 1494, column: 52)
!3206 = !DILocation(line: 1496, column: 21, scope: !3205)
!3207 = !DILocation(line: 1496, column: 42, scope: !3208, atomGroup: 71, atomRank: 2)
!3208 = distinct !DILexicalBlock(scope: !3202, file: !44, line: 1496, column: 32)
!3209 = !DILocation(line: 1496, column: 42, scope: !3208, atomGroup: 71, atomRank: 1)
!3210 = !DILocation(line: 1497, column: 35, scope: !3211, atomGroup: 72, atomRank: 1)
!3211 = distinct !DILexicalBlock(scope: !3208, file: !44, line: 1496, column: 52)
!3212 = !DILocation(line: 1498, column: 21, scope: !3211)
!3213 = !DILocation(line: 1500, column: 34, scope: !3214)
!3214 = distinct !DILexicalBlock(scope: !3177, file: !44, line: 1499, column: 24)
!3215 = !DILocation(line: 1500, column: 34, scope: !3214, atomGroup: 73, atomRank: 2)
!3216 = !DILocation(line: 1500, column: 34, scope: !3214, atomGroup: 73, atomRank: 1)
!3217 = !DILocation(line: 1501, column: 21, scope: !3214)
!3218 = !DILocation(line: 1501, column: 34, scope: !3214)
!3219 = !DILocation(line: 1501, column: 34, scope: !3214, atomGroup: 74, atomRank: 2)
!3220 = !DILocation(line: 1501, column: 34, scope: !3214, atomGroup: 74, atomRank: 1)
!3221 = !DILocation(line: 1502, column: 21, scope: !3214)
!3222 = !DILocation(line: 1502, column: 37, scope: !3214)
!3223 = !DILocation(line: 1502, column: 37, scope: !3214, atomGroup: 75, atomRank: 2)
!3224 = !DILocation(line: 1502, column: 37, scope: !3214, atomGroup: 75, atomRank: 1)
!3225 = !DILocation(line: 1504, column: 59, scope: !3149)
!3226 = !DILocation(line: 1504, column: 17, scope: !3149)
!3227 = !DILocation(line: 1472, column: 33, scope: !3150, atomGroup: 76, atomRank: 2)
!3228 = !DILocation(line: 1472, column: 27, scope: !3150, atomGroup: 52, atomRank: 1)
!3229 = !DILocation(line: 1472, column: 13, scope: !2882, atomGroup: 53, atomRank: 1)
!3230 = distinct !{!3230, !3231, !3232}
!3231 = !DILocation(line: 1472, column: 13, scope: !2882)
!3232 = !DILocation(line: 1505, column: 13, scope: !2882)
!3233 = !DILocation(line: 1506, column: 43, scope: !3234, atomGroup: 78, atomRank: 1)
!3234 = distinct !DILexicalBlock(scope: !2882, file: !44, line: 1506, column: 17)
!3235 = !DILocation(line: 1507, column: 21, scope: !3236, atomGroup: 79, atomRank: 2)
!3236 = distinct !DILexicalBlock(scope: !3237, file: !44, line: 1507, column: 21)
!3237 = distinct !DILexicalBlock(scope: !3234, file: !44, line: 1506, column: 63)
!3238 = !DILocation(line: 1507, column: 21, scope: !3236, atomGroup: 79, atomRank: 1)
!3239 = !DILocation(line: 1508, column: 21, scope: !3240)
!3240 = distinct !DILexicalBlock(scope: !3236, file: !44, line: 1507, column: 27)
!3241 = !DILocation(line: 1509, column: 17, scope: !3240)
!3242 = !DILocation(line: 1510, column: 21, scope: !3243)
!3243 = distinct !DILexicalBlock(scope: !3236, file: !44, line: 1509, column: 24)
!3244 = !DILocation(line: 1512, column: 30, scope: !3245, atomGroup: 80, atomRank: 1)
!3245 = distinct !DILexicalBlock(scope: !3234, file: !44, line: 1512, column: 24)
!3246 = !DILocation(line: 1513, column: 21, scope: !3247, atomGroup: 81, atomRank: 2)
!3247 = distinct !DILexicalBlock(scope: !3248, file: !44, line: 1513, column: 21)
!3248 = distinct !DILexicalBlock(scope: !3245, file: !44, line: 1512, column: 39)
!3249 = !DILocation(line: 1513, column: 21, scope: !3247, atomGroup: 81, atomRank: 1)
!3250 = !DILocation(line: 1514, column: 21, scope: !3251)
!3251 = distinct !DILexicalBlock(scope: !3247, file: !44, line: 1513, column: 27)
!3252 = !DILocation(line: 1515, column: 17, scope: !3251)
!3253 = !DILocation(line: 1516, column: 21, scope: !3254)
!3254 = distinct !DILexicalBlock(scope: !3247, file: !44, line: 1515, column: 24)
!3255 = !DILocation(line: 1518, column: 30, scope: !3256, atomGroup: 82, atomRank: 1)
!3256 = distinct !DILexicalBlock(scope: !3245, file: !44, line: 1518, column: 24)
!3257 = !DILocation(line: 1519, column: 17, scope: !3258)
!3258 = distinct !DILexicalBlock(scope: !3256, file: !44, line: 1518, column: 39)
!3259 = !DILocation(line: 1520, column: 13, scope: !3258)
!3260 = !DILocation(line: 1521, column: 17, scope: !3261)
!3261 = distinct !DILexicalBlock(scope: !3256, file: !44, line: 1520, column: 20)
!3262 = !DILocation(line: 1465, column: 36, scope: !2883, atomGroup: 83, atomRank: 2)
!3263 = !DILocation(line: 1465, column: 43, scope: !2883, atomGroup: 84, atomRank: 2)
!3264 = !DILocation(line: 1465, column: 23, scope: !2883, atomGroup: 45, atomRank: 1)
!3265 = !DILocation(line: 1465, column: 9, scope: !2871, atomGroup: 46, atomRank: 1)
!3266 = distinct !{!3266, !3267, !3268}
!3267 = !DILocation(line: 1465, column: 9, scope: !2871)
!3268 = !DILocation(line: 1523, column: 9, scope: !2871)
!3269 = !DILocation(line: 1416, column: 33, scope: !2872, atomGroup: 86, atomRank: 2)
!3270 = !DILocation(line: 1416, column: 41, scope: !2872, atomGroup: 87, atomRank: 2)
!3271 = !DILocation(line: 1416, column: 19, scope: !2872, atomGroup: 16, atomRank: 1)
!3272 = !DILocation(line: 1416, column: 5, scope: !2841, atomGroup: 17, atomRank: 1)
!3273 = distinct !{!3273, !3274, !3275}
!3274 = !DILocation(line: 1416, column: 5, scope: !2841)
!3275 = !DILocation(line: 1524, column: 5, scope: !2841)
!3276 = !DILocalVariable(name: "arg", arg: 1, scope: !3277, file: !44, line: 1642, type: !37)
!3277 = distinct !DISubprogram(name: "EftSurf_EndDraw", scope: !44, file: !44, line: 1642, type: !1719, scopeLine: 1642, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3278, keyInstructions: true)
!3278 = !{!3276, !3279, !3280}
!3279 = !DILocalVariable(name: "p", scope: !3277, file: !44, line: 1643, type: !2948)
!3280 = !DILocalVariable(name: "clamp", scope: !3277, file: !44, line: 1644, type: !37)
!3281 = !DILocation(line: 0, scope: !3277, inlinedAt: !3282)
!3282 = distinct !DILocation(line: 1525, column: 5, scope: !2841)
!3283 = !DILocation(line: 1646, column: 9, scope: !3277, inlinedAt: !3282, atomGroup: 2, atomRank: 3)
!3284 = !DILocation(line: 1646, column: 9, scope: !3277, inlinedAt: !3282, atomGroup: 2, atomRank: 2)
!3285 = !DILocation(line: 1647, column: 10, scope: !3277, inlinedAt: !3282, atomGroup: 3, atomRank: 1)
!3286 = !DILocation(line: 1648, column: 5, scope: !3277, inlinedAt: !3282)
!3287 = !DILocation(line: 1648, column: 10, scope: !3277, inlinedAt: !3282, atomGroup: 4, atomRank: 1)
!3288 = !DILocation(line: 1649, column: 7, scope: !3277, inlinedAt: !3282, atomGroup: 5, atomRank: 2)
!3289 = !DILocation(line: 1650, column: 10, scope: !3277, inlinedAt: !3282, atomGroup: 6, atomRank: 1)
!3290 = !DILocation(line: 1651, column: 5, scope: !3277, inlinedAt: !3282)
!3291 = !DILocation(line: 1651, column: 10, scope: !3277, inlinedAt: !3282, atomGroup: 7, atomRank: 1)
!3292 = !DILocation(line: 1652, column: 7, scope: !3277, inlinedAt: !3282, atomGroup: 8, atomRank: 2)
!3293 = !DILocation(line: 1653, column: 10, scope: !3277, inlinedAt: !3282, atomGroup: 9, atomRank: 1)
!3294 = !DILocation(line: 1654, column: 5, scope: !3277, inlinedAt: !3282)
!3295 = !DILocation(line: 1654, column: 10, scope: !3277, inlinedAt: !3282, atomGroup: 10, atomRank: 1)
!3296 = !DILocation(line: 1655, column: 7, scope: !3277, inlinedAt: !3282, atomGroup: 11, atomRank: 2)
!3297 = !DILocation(line: 1656, column: 10, scope: !3277, inlinedAt: !3282, atomGroup: 12, atomRank: 1)
!3298 = !DILocation(line: 1657, column: 5, scope: !3277, inlinedAt: !3282)
!3299 = !DILocation(line: 1657, column: 10, scope: !3277, inlinedAt: !3282, atomGroup: 13, atomRank: 1)
!3300 = !DILocation(line: 1658, column: 7, scope: !3277, inlinedAt: !3282, atomGroup: 14, atomRank: 2)
!3301 = !DILocation(line: 1659, column: 10, scope: !3277, inlinedAt: !3282, atomGroup: 15, atomRank: 1)
!3302 = !DILocation(line: 1660, column: 5, scope: !3277, inlinedAt: !3282)
!3303 = !DILocation(line: 1660, column: 10, scope: !3277, inlinedAt: !3282, atomGroup: 16, atomRank: 1)
!3304 = !DILocation(line: 1661, column: 7, scope: !3277, inlinedAt: !3282, atomGroup: 17, atomRank: 2)
!3305 = !DILocation(line: 1662, column: 10, scope: !3277, inlinedAt: !3282, atomGroup: 18, atomRank: 1)
!3306 = !DILocation(line: 1663, column: 5, scope: !3277, inlinedAt: !3282)
!3307 = !DILocation(line: 1663, column: 10, scope: !3277, inlinedAt: !3282, atomGroup: 19, atomRank: 1)
!3308 = !DILocation(line: 1664, column: 7, scope: !3277, inlinedAt: !3282, atomGroup: 20, atomRank: 2)
!3309 = !DILocation(line: 1665, column: 10, scope: !3277, inlinedAt: !3282, atomGroup: 21, atomRank: 1)
!3310 = !DILocation(line: 1666, column: 5, scope: !3277, inlinedAt: !3282)
!3311 = !DILocation(line: 1666, column: 10, scope: !3277, inlinedAt: !3282, atomGroup: 22, atomRank: 1)
!3312 = !DILocation(line: 1667, column: 7, scope: !3277, inlinedAt: !3282, atomGroup: 23, atomRank: 2)
!3313 = !DILocation(line: 1668, column: 10, scope: !3277, inlinedAt: !3282, atomGroup: 24, atomRank: 1)
!3314 = !DILocation(line: 1669, column: 5, scope: !3277, inlinedAt: !3282)
!3315 = !DILocation(line: 1669, column: 10, scope: !3277, inlinedAt: !3282, atomGroup: 25, atomRank: 1)
!3316 = !DILocation(line: 1670, column: 7, scope: !3277, inlinedAt: !3282, atomGroup: 26, atomRank: 2)
!3317 = !DILocation(line: 1671, column: 10, scope: !3277, inlinedAt: !3282, atomGroup: 27, atomRank: 1)
!3318 = !DILocation(line: 1672, column: 5, scope: !3277, inlinedAt: !3282)
!3319 = !DILocation(line: 1672, column: 10, scope: !3277, inlinedAt: !3282, atomGroup: 28, atomRank: 1)
!3320 = !DILocation(line: 1673, column: 7, scope: !3277, inlinedAt: !3282, atomGroup: 29, atomRank: 2)
!3321 = !DILocation(line: 1674, column: 10, scope: !3277, inlinedAt: !3282, atomGroup: 30, atomRank: 1)
!3322 = !DILocation(line: 1675, column: 5, scope: !3277, inlinedAt: !3282)
!3323 = !DILocation(line: 1675, column: 10, scope: !3277, inlinedAt: !3282, atomGroup: 31, atomRank: 1)
!3324 = !DILocation(line: 1676, column: 7, scope: !3277, inlinedAt: !3282, atomGroup: 32, atomRank: 2)
!3325 = !DILocation(line: 1677, column: 10, scope: !3277, inlinedAt: !3282, atomGroup: 33, atomRank: 1)
!3326 = !DILocation(line: 1678, column: 5, scope: !3277, inlinedAt: !3282)
!3327 = !DILocation(line: 1678, column: 10, scope: !3277, inlinedAt: !3282, atomGroup: 34, atomRank: 1)
!3328 = !DILocation(line: 1679, column: 7, scope: !3277, inlinedAt: !3282, atomGroup: 35, atomRank: 2)
!3329 = !DILocation(line: 1680, column: 10, scope: !3277, inlinedAt: !3282, atomGroup: 36, atomRank: 1)
!3330 = !DILocation(line: 1681, column: 5, scope: !3277, inlinedAt: !3282)
!3331 = !DILocation(line: 1681, column: 10, scope: !3277, inlinedAt: !3282, atomGroup: 37, atomRank: 1)
!3332 = !DILocation(line: 1682, column: 7, scope: !3277, inlinedAt: !3282, atomGroup: 38, atomRank: 2)
!3333 = !DILocation(line: 1683, column: 19, scope: !3277, inlinedAt: !3282)
!3334 = !DILocation(line: 1683, column: 5, scope: !3277, inlinedAt: !3282)
!3335 = !DILocation(line: 1526, column: 5, scope: !2841)
!3336 = !DILocation(line: 1527, column: 1, scope: !2841)
!3337 = !DILocation(line: 1527, column: 1, scope: !2841, atomGroup: 89, atomRank: 1)
!3338 = distinct !DISubprogram(name: "Port_StageSurfacePreviewTerm", scope: !44, file: !44, line: 1105, type: !829, scopeLine: 1105, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!3339 = !DILocation(line: 1106, column: 9, scope: !3340)
!3340 = distinct !DILexicalBlock(scope: !3338, file: !44, line: 1106, column: 9)
!3341 = !DILocation(line: 1106, column: 18, scope: !3340, atomGroup: 1, atomRank: 2)
!3342 = !DILocation(line: 1106, column: 18, scope: !3340, atomGroup: 1, atomRank: 1)
!3343 = !DILocation(line: 1107, column: 38, scope: !3344)
!3344 = distinct !DILexicalBlock(scope: !3340, file: !44, line: 1106, column: 24)
!3345 = !DILocation(line: 1107, column: 28, scope: !3344)
!3346 = !DILocalVariable(name: "file", arg: 1, scope: !3347, file: !44, line: 1175, type: !2483)
!3347 = distinct !DISubprogram(name: "EftSurf_Unrelocate", scope: !44, file: !44, line: 1175, type: !2481, scopeLine: 1175, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3348, keyInstructions: true)
!3348 = !{!3346, !3349, !3350, !3351}
!3349 = !DILocalVariable(name: "tex", scope: !3347, file: !44, line: 1176, type: !64)
!3350 = !DILocalVariable(name: "mesh", scope: !3347, file: !44, line: 1177, type: !82)
!3351 = !DILocalVariable(name: "i", scope: !3347, file: !44, line: 1178, type: !37)
!3352 = !DILocation(line: 0, scope: !3347, inlinedAt: !3353)
!3353 = distinct !DILocation(line: 1107, column: 9, scope: !3344)
!3354 = !DILocation(line: 1180, column: 17, scope: !3347, inlinedAt: !3353)
!3355 = !DILocation(line: 1181, column: 27, scope: !3356, inlinedAt: !3353)
!3356 = distinct !DILexicalBlock(scope: !3347, file: !44, line: 1181, column: 5)
!3357 = !DILocation(line: 1181, column: 19, scope: !3356, inlinedAt: !3353, atomGroup: 213, atomRank: 1)
!3358 = !DILocation(line: 1181, column: 5, scope: !3347, inlinedAt: !3353, atomGroup: 214, atomRank: 1)
!3359 = !DILocation(line: 1180, column: 17, scope: !3347, inlinedAt: !3353, atomGroup: 1, atomRank: 2)
!3360 = !DILocation(line: 1182, column: 38, scope: !3361, inlinedAt: !3353)
!3361 = distinct !DILexicalBlock(scope: !3356, file: !44, line: 1181, column: 42)
!3362 = !DILocation(line: 1182, column: 31, scope: !3361, inlinedAt: !3353, atomGroup: 5, atomRank: 2)
!3363 = !DILocation(line: 1182, column: 14, scope: !3361, inlinedAt: !3353)
!3364 = !DILocation(line: 1182, column: 19, scope: !3361, inlinedAt: !3353, atomGroup: 5, atomRank: 1)
!3365 = !DILocation(line: 1183, column: 38, scope: !3361, inlinedAt: !3353)
!3366 = !DILocation(line: 1183, column: 31, scope: !3361, inlinedAt: !3353, atomGroup: 6, atomRank: 2)
!3367 = !DILocation(line: 1183, column: 14, scope: !3361, inlinedAt: !3353)
!3368 = !DILocation(line: 1183, column: 19, scope: !3361, inlinedAt: !3353, atomGroup: 6, atomRank: 1)
!3369 = !DILocation(line: 1184, column: 12, scope: !3361, inlinedAt: !3353, atomGroup: 7, atomRank: 2)
!3370 = !DILocation(line: 1181, column: 38, scope: !3356, inlinedAt: !3353, atomGroup: 8, atomRank: 2)
!3371 = !DILocation(line: 1181, column: 19, scope: !3356, inlinedAt: !3353, atomGroup: 3, atomRank: 1)
!3372 = !DILocation(line: 1181, column: 5, scope: !3347, inlinedAt: !3353, atomGroup: 4, atomRank: 1)
!3373 = distinct !{!3373, !3374, !3375}
!3374 = !DILocation(line: 1181, column: 5, scope: !3347, inlinedAt: !3353)
!3375 = !DILocation(line: 1185, column: 5, scope: !3347, inlinedAt: !3353)
!3376 = !DILocation(line: 1186, column: 18, scope: !3347, inlinedAt: !3353)
!3377 = !DILocation(line: 1187, column: 27, scope: !3378, inlinedAt: !3353)
!3378 = distinct !DILexicalBlock(scope: !3347, file: !44, line: 1187, column: 5)
!3379 = !DILocation(line: 1187, column: 19, scope: !3378, inlinedAt: !3353, atomGroup: 215, atomRank: 1)
!3380 = !DILocation(line: 1187, column: 5, scope: !3347, inlinedAt: !3353, atomGroup: 216, atomRank: 1)
!3381 = !DILocation(line: 1191, column: 19, scope: !3347, inlinedAt: !3353)
!3382 = !DILocation(line: 1186, column: 18, scope: !3347, inlinedAt: !3353, atomGroup: 10, atomRank: 2)
!3383 = !DILocation(line: 1188, column: 64, scope: !3384, inlinedAt: !3353)
!3384 = distinct !DILexicalBlock(scope: !3378, file: !44, line: 1187, column: 43)
!3385 = !DILocation(line: 1188, column: 53, scope: !3384, inlinedAt: !3353)
!3386 = !DILocation(line: 1188, column: 69, scope: !3384, inlinedAt: !3353, atomGroup: 14, atomRank: 3)
!3387 = !DILocation(line: 1188, column: 22, scope: !3384, inlinedAt: !3353, atomGroup: 14, atomRank: 2)
!3388 = !DILocation(line: 1188, column: 20, scope: !3384, inlinedAt: !3353, atomGroup: 14, atomRank: 1)
!3389 = !DILocation(line: 1189, column: 13, scope: !3384, inlinedAt: !3353, atomGroup: 15, atomRank: 2)
!3390 = !DILocation(line: 1187, column: 39, scope: !3378, inlinedAt: !3353, atomGroup: 16, atomRank: 2)
!3391 = !DILocation(line: 1187, column: 19, scope: !3378, inlinedAt: !3353, atomGroup: 12, atomRank: 1)
!3392 = !DILocation(line: 1187, column: 5, scope: !3347, inlinedAt: !3353, atomGroup: 13, atomRank: 1)
!3393 = distinct !{!3393, !3394, !3395}
!3394 = !DILocation(line: 1187, column: 5, scope: !3347, inlinedAt: !3353)
!3395 = !DILocation(line: 1190, column: 5, scope: !3347, inlinedAt: !3353)
!3396 = !DILocation(line: 1191, column: 11, scope: !3347, inlinedAt: !3353)
!3397 = !DILocation(line: 1191, column: 16, scope: !3347, inlinedAt: !3353)
!3398 = !DILocation(line: 1191, column: 16, scope: !3347, inlinedAt: !3353, atomGroup: 18, atomRank: 2)
!3399 = !DILocation(line: 1191, column: 16, scope: !3347, inlinedAt: !3353, atomGroup: 18, atomRank: 1)
!3400 = !DILocation(line: 1192, column: 60, scope: !3347, inlinedAt: !3353)
!3401 = !DILocation(line: 1192, column: 49, scope: !3347, inlinedAt: !3353)
!3402 = !DILocation(line: 1192, column: 65, scope: !3347, inlinedAt: !3353, atomGroup: 19, atomRank: 3)
!3403 = !DILocation(line: 1192, column: 18, scope: !3347, inlinedAt: !3353, atomGroup: 19, atomRank: 2)
!3404 = !DILocation(line: 1192, column: 16, scope: !3347, inlinedAt: !3353, atomGroup: 19, atomRank: 1)
!3405 = !DILocation(line: 1193, column: 63, scope: !3347, inlinedAt: !3353)
!3406 = !DILocation(line: 1193, column: 52, scope: !3347, inlinedAt: !3353)
!3407 = !DILocation(line: 1193, column: 70, scope: !3347, inlinedAt: !3353, atomGroup: 20, atomRank: 3)
!3408 = !DILocation(line: 1193, column: 20, scope: !3347, inlinedAt: !3353, atomGroup: 20, atomRank: 2)
!3409 = !DILocation(line: 1193, column: 18, scope: !3347, inlinedAt: !3353, atomGroup: 20, atomRank: 1)
!3410 = !DILocation(line: 1194, column: 15, scope: !3411, inlinedAt: !3353)
!3411 = distinct !DILexicalBlock(scope: !3347, file: !44, line: 1194, column: 9)
!3412 = !DILocation(line: 1194, column: 23, scope: !3411, inlinedAt: !3353, atomGroup: 21, atomRank: 2)
!3413 = !DILocation(line: 1194, column: 23, scope: !3411, inlinedAt: !3353, atomGroup: 21, atomRank: 1)
!3414 = !DILocation(line: 1195, column: 25, scope: !3415, inlinedAt: !3353, atomGroup: 22, atomRank: 1)
!3415 = distinct !DILexicalBlock(scope: !3411, file: !44, line: 1194, column: 29)
!3416 = !DILocation(line: 1196, column: 24, scope: !3415, inlinedAt: !3353, atomGroup: 23, atomRank: 1)
!3417 = !DILocation(line: 1197, column: 5, scope: !3415, inlinedAt: !3353)
!3418 = !DILocation(line: 1108, column: 19, scope: !3344)
!3419 = !DILocation(line: 1108, column: 9, scope: !3344)
!3420 = !DILocation(line: 1109, column: 18, scope: !3344, atomGroup: 2, atomRank: 1)
!3421 = !DILocation(line: 1110, column: 9, scope: !3344)
!3422 = !DILocation(line: 1111, column: 5, scope: !3344)
!3423 = !DILocation(line: 1112, column: 1, scope: !3338, atomGroup: 3, atomRank: 1)
!3424 = !DILocation(line: 0, scope: !3347)
!3425 = !DILocation(line: 1180, column: 17, scope: !3347)
!3426 = !DILocation(line: 1181, column: 27, scope: !3356)
!3427 = !DILocation(line: 1181, column: 19, scope: !3356, atomGroup: 213, atomRank: 1)
!3428 = !DILocation(line: 1181, column: 5, scope: !3347, atomGroup: 214, atomRank: 1)
!3429 = !DILocation(line: 1180, column: 17, scope: !3347, atomGroup: 1, atomRank: 2)
!3430 = !DILocation(line: 1182, column: 38, scope: !3361)
!3431 = !DILocation(line: 1182, column: 31, scope: !3361, atomGroup: 5, atomRank: 2)
!3432 = !DILocation(line: 1182, column: 14, scope: !3361)
!3433 = !DILocation(line: 1182, column: 19, scope: !3361, atomGroup: 5, atomRank: 1)
!3434 = !DILocation(line: 1183, column: 38, scope: !3361)
!3435 = !DILocation(line: 1183, column: 31, scope: !3361, atomGroup: 6, atomRank: 2)
!3436 = !DILocation(line: 1183, column: 14, scope: !3361)
!3437 = !DILocation(line: 1183, column: 19, scope: !3361, atomGroup: 6, atomRank: 1)
!3438 = !DILocation(line: 1184, column: 12, scope: !3361, atomGroup: 7, atomRank: 2)
!3439 = !DILocation(line: 1181, column: 38, scope: !3356, atomGroup: 8, atomRank: 2)
!3440 = !DILocation(line: 1181, column: 19, scope: !3356, atomGroup: 3, atomRank: 1)
!3441 = !DILocation(line: 1181, column: 5, scope: !3347, atomGroup: 4, atomRank: 1)
!3442 = distinct !{!3442, !3443, !3444}
!3443 = !DILocation(line: 1181, column: 5, scope: !3347)
!3444 = !DILocation(line: 1185, column: 5, scope: !3347)
!3445 = !DILocation(line: 1186, column: 18, scope: !3347)
!3446 = !DILocation(line: 1187, column: 27, scope: !3378)
!3447 = !DILocation(line: 1187, column: 19, scope: !3378, atomGroup: 215, atomRank: 1)
!3448 = !DILocation(line: 1187, column: 5, scope: !3347, atomGroup: 216, atomRank: 1)
!3449 = !DILocation(line: 1191, column: 19, scope: !3347)
!3450 = !DILocation(line: 1186, column: 18, scope: !3347, atomGroup: 10, atomRank: 2)
!3451 = !DILocation(line: 1188, column: 64, scope: !3384)
!3452 = !DILocation(line: 1188, column: 53, scope: !3384)
!3453 = !DILocation(line: 1188, column: 69, scope: !3384, atomGroup: 14, atomRank: 3)
!3454 = !DILocation(line: 1188, column: 22, scope: !3384, atomGroup: 14, atomRank: 2)
!3455 = !DILocation(line: 1188, column: 20, scope: !3384, atomGroup: 14, atomRank: 1)
!3456 = !DILocation(line: 1189, column: 13, scope: !3384, atomGroup: 15, atomRank: 2)
!3457 = !DILocation(line: 1187, column: 39, scope: !3378, atomGroup: 16, atomRank: 2)
!3458 = !DILocation(line: 1187, column: 19, scope: !3378, atomGroup: 12, atomRank: 1)
!3459 = !DILocation(line: 1187, column: 5, scope: !3347, atomGroup: 13, atomRank: 1)
!3460 = distinct !{!3460, !3461, !3462}
!3461 = !DILocation(line: 1187, column: 5, scope: !3347)
!3462 = !DILocation(line: 1190, column: 5, scope: !3347)
!3463 = !DILocation(line: 1191, column: 11, scope: !3347)
!3464 = !DILocation(line: 1191, column: 16, scope: !3347)
!3465 = !DILocation(line: 1191, column: 16, scope: !3347, atomGroup: 18, atomRank: 2)
!3466 = !DILocation(line: 1191, column: 16, scope: !3347, atomGroup: 18, atomRank: 1)
!3467 = !DILocation(line: 1192, column: 60, scope: !3347)
!3468 = !DILocation(line: 1192, column: 49, scope: !3347)
!3469 = !DILocation(line: 1192, column: 65, scope: !3347, atomGroup: 19, atomRank: 3)
!3470 = !DILocation(line: 1192, column: 18, scope: !3347, atomGroup: 19, atomRank: 2)
!3471 = !DILocation(line: 1192, column: 16, scope: !3347, atomGroup: 19, atomRank: 1)
!3472 = !DILocation(line: 1193, column: 63, scope: !3347)
!3473 = !DILocation(line: 1193, column: 52, scope: !3347)
!3474 = !DILocation(line: 1193, column: 70, scope: !3347, atomGroup: 20, atomRank: 3)
!3475 = !DILocation(line: 1193, column: 20, scope: !3347, atomGroup: 20, atomRank: 2)
!3476 = !DILocation(line: 1193, column: 18, scope: !3347, atomGroup: 20, atomRank: 1)
!3477 = !DILocation(line: 1194, column: 15, scope: !3411)
!3478 = !DILocation(line: 1194, column: 23, scope: !3411, atomGroup: 21, atomRank: 2)
!3479 = !DILocation(line: 1194, column: 23, scope: !3411, atomGroup: 21, atomRank: 1)
!3480 = !DILocation(line: 1195, column: 25, scope: !3415, atomGroup: 22, atomRank: 1)
!3481 = !DILocation(line: 1196, column: 24, scope: !3415, atomGroup: 23, atomRank: 1)
!3482 = !DILocation(line: 1197, column: 5, scope: !3415)
!3483 = !DILocation(line: 1198, column: 1, scope: !3347, atomGroup: 24, atomRank: 1)
!3484 = !DISubprogram(name: "Heap_Free", scope: !2745, file: !2745, line: 24, type: !2154, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3485 = !DISubprogram(name: "EftVram_Term", scope: !44, file: !44, line: 1052, type: !829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3486 = distinct !DISubprogram(name: "EftSurf_Term", scope: !44, file: !44, line: 1116, type: !829, scopeLine: 1116, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3487, keyInstructions: true)
!3487 = !{!3488, !3490}
!3488 = !DILocalVariable(name: "__r2l15", scope: !3489, file: !44, line: 1118, type: !2856)
!3489 = distinct !DILexicalBlock(scope: !3486, file: !44, line: 1118, column: 6)
!3490 = !DILocalVariable(name: "__r2l16", scope: !3489, file: !44, line: 1118, type: !37)
!3491 = !DILocation(line: 1117, column: 24, scope: !3486)
!3492 = !DILocation(line: 1117, column: 34, scope: !3486)
!3493 = !DILocation(line: 0, scope: !3347, inlinedAt: !3494)
!3494 = distinct !DILocation(line: 1117, column: 5, scope: !3486)
!3495 = !DILocation(line: 1180, column: 17, scope: !3347, inlinedAt: !3494)
!3496 = !DILocation(line: 1181, column: 27, scope: !3356, inlinedAt: !3494)
!3497 = !DILocation(line: 1181, column: 19, scope: !3356, inlinedAt: !3494, atomGroup: 213, atomRank: 1)
!3498 = !DILocation(line: 1181, column: 5, scope: !3347, inlinedAt: !3494, atomGroup: 214, atomRank: 1)
!3499 = !DILocation(line: 1180, column: 17, scope: !3347, inlinedAt: !3494, atomGroup: 1, atomRank: 2)
!3500 = !DILocation(line: 1182, column: 38, scope: !3361, inlinedAt: !3494)
!3501 = !DILocation(line: 1182, column: 31, scope: !3361, inlinedAt: !3494, atomGroup: 5, atomRank: 2)
!3502 = !DILocation(line: 1182, column: 14, scope: !3361, inlinedAt: !3494)
!3503 = !DILocation(line: 1182, column: 19, scope: !3361, inlinedAt: !3494, atomGroup: 5, atomRank: 1)
!3504 = !DILocation(line: 1183, column: 38, scope: !3361, inlinedAt: !3494)
!3505 = !DILocation(line: 1183, column: 31, scope: !3361, inlinedAt: !3494, atomGroup: 6, atomRank: 2)
!3506 = !DILocation(line: 1183, column: 14, scope: !3361, inlinedAt: !3494)
!3507 = !DILocation(line: 1183, column: 19, scope: !3361, inlinedAt: !3494, atomGroup: 6, atomRank: 1)
!3508 = !DILocation(line: 1184, column: 12, scope: !3361, inlinedAt: !3494, atomGroup: 7, atomRank: 2)
!3509 = !DILocation(line: 1181, column: 38, scope: !3356, inlinedAt: !3494, atomGroup: 8, atomRank: 2)
!3510 = !DILocation(line: 1181, column: 19, scope: !3356, inlinedAt: !3494, atomGroup: 3, atomRank: 1)
!3511 = !DILocation(line: 1181, column: 5, scope: !3347, inlinedAt: !3494, atomGroup: 4, atomRank: 1)
!3512 = distinct !{!3512, !3513, !3514}
!3513 = !DILocation(line: 1181, column: 5, scope: !3347, inlinedAt: !3494)
!3514 = !DILocation(line: 1185, column: 5, scope: !3347, inlinedAt: !3494)
!3515 = !DILocation(line: 1186, column: 18, scope: !3347, inlinedAt: !3494)
!3516 = !DILocation(line: 1187, column: 27, scope: !3378, inlinedAt: !3494)
!3517 = !DILocation(line: 1187, column: 19, scope: !3378, inlinedAt: !3494, atomGroup: 215, atomRank: 1)
!3518 = !DILocation(line: 1187, column: 5, scope: !3347, inlinedAt: !3494, atomGroup: 216, atomRank: 1)
!3519 = !DILocation(line: 1191, column: 19, scope: !3347, inlinedAt: !3494)
!3520 = !DILocation(line: 1186, column: 18, scope: !3347, inlinedAt: !3494, atomGroup: 10, atomRank: 2)
!3521 = !DILocation(line: 1188, column: 64, scope: !3384, inlinedAt: !3494)
!3522 = !DILocation(line: 1188, column: 53, scope: !3384, inlinedAt: !3494)
!3523 = !DILocation(line: 1188, column: 69, scope: !3384, inlinedAt: !3494, atomGroup: 14, atomRank: 3)
!3524 = !DILocation(line: 1188, column: 22, scope: !3384, inlinedAt: !3494, atomGroup: 14, atomRank: 2)
!3525 = !DILocation(line: 1188, column: 20, scope: !3384, inlinedAt: !3494, atomGroup: 14, atomRank: 1)
!3526 = !DILocation(line: 1189, column: 13, scope: !3384, inlinedAt: !3494, atomGroup: 15, atomRank: 2)
!3527 = !DILocation(line: 1187, column: 39, scope: !3378, inlinedAt: !3494, atomGroup: 16, atomRank: 2)
!3528 = !DILocation(line: 1187, column: 19, scope: !3378, inlinedAt: !3494, atomGroup: 12, atomRank: 1)
!3529 = !DILocation(line: 1187, column: 5, scope: !3347, inlinedAt: !3494, atomGroup: 13, atomRank: 1)
!3530 = distinct !{!3530, !3531, !3532}
!3531 = !DILocation(line: 1187, column: 5, scope: !3347, inlinedAt: !3494)
!3532 = !DILocation(line: 1190, column: 5, scope: !3347, inlinedAt: !3494)
!3533 = !DILocation(line: 1191, column: 11, scope: !3347, inlinedAt: !3494)
!3534 = !DILocation(line: 1191, column: 16, scope: !3347, inlinedAt: !3494)
!3535 = !DILocation(line: 1191, column: 16, scope: !3347, inlinedAt: !3494, atomGroup: 18, atomRank: 2)
!3536 = !DILocation(line: 1191, column: 16, scope: !3347, inlinedAt: !3494, atomGroup: 18, atomRank: 1)
!3537 = !DILocation(line: 1192, column: 60, scope: !3347, inlinedAt: !3494)
!3538 = !DILocation(line: 1192, column: 49, scope: !3347, inlinedAt: !3494)
!3539 = !DILocation(line: 1192, column: 65, scope: !3347, inlinedAt: !3494, atomGroup: 19, atomRank: 3)
!3540 = !DILocation(line: 1192, column: 18, scope: !3347, inlinedAt: !3494, atomGroup: 19, atomRank: 2)
!3541 = !DILocation(line: 1192, column: 16, scope: !3347, inlinedAt: !3494, atomGroup: 19, atomRank: 1)
!3542 = !DILocation(line: 1193, column: 63, scope: !3347, inlinedAt: !3494)
!3543 = !DILocation(line: 1193, column: 52, scope: !3347, inlinedAt: !3494)
!3544 = !DILocation(line: 1193, column: 70, scope: !3347, inlinedAt: !3494, atomGroup: 20, atomRank: 3)
!3545 = !DILocation(line: 1193, column: 20, scope: !3347, inlinedAt: !3494, atomGroup: 20, atomRank: 2)
!3546 = !DILocation(line: 1193, column: 18, scope: !3347, inlinedAt: !3494, atomGroup: 20, atomRank: 1)
!3547 = !DILocation(line: 1194, column: 15, scope: !3411, inlinedAt: !3494)
!3548 = !DILocation(line: 1194, column: 23, scope: !3411, inlinedAt: !3494, atomGroup: 21, atomRank: 2)
!3549 = !DILocation(line: 1194, column: 23, scope: !3411, inlinedAt: !3494, atomGroup: 21, atomRank: 1)
!3550 = !DILocation(line: 1195, column: 25, scope: !3415, inlinedAt: !3494, atomGroup: 22, atomRank: 1)
!3551 = !DILocation(line: 1196, column: 24, scope: !3415, inlinedAt: !3494, atomGroup: 23, atomRank: 1)
!3552 = !DILocation(line: 1197, column: 5, scope: !3415, inlinedAt: !3494)
!3553 = !DILocation(line: 1118, column: 31, scope: !3489, atomGroup: 1, atomRank: 2)
!3554 = !DILocation(line: 0, scope: !3489)
!3555 = !DILocation(line: 1118, column: 65, scope: !3489, atomGroup: 2, atomRank: 2)
!3556 = !DILocation(line: 1118, column: 110, scope: !3489)
!3557 = !DILocation(line: 1118, column: 88, scope: !3489)
!3558 = !DILocation(line: 1119, column: 14, scope: !3486, atomGroup: 3, atomRank: 1)
!3559 = !DILocation(line: 1120, column: 1, scope: !3486, atomGroup: 4, atomRank: 1)
!3560 = distinct !DISubprogram(name: "EftSurf_Animate", scope: !44, file: !44, line: 1257, type: !2481, scopeLine: 1257, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3561, keyInstructions: true)
!3561 = !{!3562, !3563, !3564, !3565, !3566}
!3562 = !DILocalVariable(name: "file", arg: 1, scope: !3560, file: !44, line: 1257, type: !2483)
!3563 = !DILocalVariable(name: "rt", scope: !3560, file: !44, line: 1258, type: !2437)
!3564 = !DILocalVariable(name: "count", scope: !3560, file: !44, line: 1259, type: !37)
!3565 = !DILocalVariable(name: "mesh", scope: !3560, file: !44, line: 1260, type: !82)
!3566 = !DILocalVariable(name: "i", scope: !3560, file: !44, line: 1261, type: !37)
!3567 = !DILocation(line: 0, scope: !3560)
!3568 = !DILocation(line: 1258, column: 38, scope: !3560)
!3569 = !DILocation(line: 1259, column: 23, scope: !3560)
!3570 = !DILocation(line: 1259, column: 23, scope: !3560, atomGroup: 2, atomRank: 2)
!3571 = !DILocation(line: 1260, column: 47, scope: !3560)
!3572 = !DILocation(line: 1260, column: 47, scope: !3560, atomGroup: 3, atomRank: 2)
!3573 = !DILocation(line: 1263, column: 9, scope: !3560)
!3574 = !DILocation(line: 1263, column: 15, scope: !3560)
!3575 = !DILocation(line: 1263, column: 15, scope: !3560, atomGroup: 4, atomRank: 2)
!3576 = !DILocation(line: 1263, column: 15, scope: !3560, atomGroup: 4, atomRank: 1)
!3577 = !DILocation(line: 1264, column: 19, scope: !3578, atomGroup: 120, atomRank: 1)
!3578 = distinct !DILexicalBlock(scope: !3560, file: !44, line: 1264, column: 5)
!3579 = !DILocation(line: 1264, column: 5, scope: !3560, atomGroup: 121, atomRank: 1)
!3580 = !DILocation(line: 1265, column: 19, scope: !3581)
!3581 = distinct !DILexicalBlock(scope: !3582, file: !44, line: 1265, column: 13)
!3582 = distinct !DILexicalBlock(scope: !3578, file: !44, line: 1264, column: 41)
!3583 = !DILocation(line: 1265, column: 25, scope: !3581)
!3584 = !DILocation(line: 1265, column: 25, scope: !3581, atomGroup: 8, atomRank: 2)
!3585 = !DILocation(line: 1265, column: 25, scope: !3581, atomGroup: 8, atomRank: 1)
!3586 = !DILocation(line: 1266, column: 30, scope: !3587)
!3587 = distinct !DILexicalBlock(scope: !3581, file: !44, line: 1265, column: 34)
!3588 = !DILocation(line: 1266, column: 19, scope: !3587)
!3589 = !DILocation(line: 1266, column: 21, scope: !3587)
!3590 = !DILocation(line: 1266, column: 21, scope: !3587, atomGroup: 9, atomRank: 2)
!3591 = !DILocation(line: 1266, column: 21, scope: !3587, atomGroup: 9, atomRank: 1)
!3592 = !DILocation(line: 1267, column: 26, scope: !3593, atomGroup: 10, atomRank: 2)
!3593 = distinct !DILexicalBlock(scope: !3587, file: !44, line: 1267, column: 17)
!3594 = !DILocation(line: 1267, column: 26, scope: !3593, atomGroup: 10, atomRank: 1)
!3595 = !DILocation(line: 1268, column: 26, scope: !3596, atomGroup: 11, atomRank: 1)
!3596 = distinct !DILexicalBlock(scope: !3593, file: !44, line: 1267, column: 37)
!3597 = !DILocation(line: 1269, column: 25, scope: !3596, atomGroup: 12, atomRank: 1)
!3598 = !DILocation(line: 1271, column: 25, scope: !3599, atomGroup: 118, atomRank: 1)
!3599 = distinct !DILexicalBlock(scope: !3587, file: !44, line: 1271, column: 17)
!3600 = !DILocation(line: 1271, column: 25, scope: !3599, atomGroup: 13, atomRank: 2)
!3601 = !DILocation(line: 1271, column: 25, scope: !3599, atomGroup: 13, atomRank: 1)
!3602 = !DILocation(line: 1272, column: 25, scope: !3603, atomGroup: 14, atomRank: 1)
!3603 = distinct !DILexicalBlock(scope: !3599, file: !44, line: 1271, column: 42)
!3604 = !DILocation(line: 1273, column: 28, scope: !3603, atomGroup: 15, atomRank: 2)
!3605 = !DILocation(line: 1273, column: 26, scope: !3603, atomGroup: 15, atomRank: 1)
!3606 = !DILocation(line: 1274, column: 13, scope: !3603)
!3607 = !DILocation(line: 1275, column: 25, scope: !3608, atomGroup: 16, atomRank: 2)
!3608 = distinct !DILexicalBlock(scope: !3587, file: !44, line: 1275, column: 17)
!3609 = !DILocation(line: 1275, column: 25, scope: !3608, atomGroup: 16, atomRank: 1)
!3610 = !DILocation(line: 1276, column: 25, scope: !3611, atomGroup: 17, atomRank: 1)
!3611 = distinct !DILexicalBlock(scope: !3608, file: !44, line: 1275, column: 42)
!3612 = !DILocation(line: 1277, column: 28, scope: !3611, atomGroup: 18, atomRank: 2)
!3613 = !DILocation(line: 1277, column: 26, scope: !3611, atomGroup: 18, atomRank: 1)
!3614 = !DILocation(line: 1278, column: 13, scope: !3611)
!3615 = !DILocation(line: 1279, column: 30, scope: !3587)
!3616 = !DILocation(line: 1279, column: 19, scope: !3587)
!3617 = !DILocation(line: 1279, column: 21, scope: !3587)
!3618 = !DILocation(line: 1279, column: 21, scope: !3587, atomGroup: 19, atomRank: 2)
!3619 = !DILocation(line: 1280, column: 25, scope: !3620, atomGroup: 20, atomRank: 2)
!3620 = distinct !DILexicalBlock(scope: !3587, file: !44, line: 1280, column: 17)
!3621 = !DILocation(line: 1280, column: 25, scope: !3620, atomGroup: 20, atomRank: 1)
!3622 = !DILocation(line: 0, scope: !3587)
!3623 = !DILocation(line: 1283, column: 25, scope: !3624, atomGroup: 22, atomRank: 2)
!3624 = distinct !DILexicalBlock(scope: !3587, file: !44, line: 1283, column: 17)
!3625 = !DILocation(line: 1283, column: 25, scope: !3624, atomGroup: 22, atomRank: 1)
!3626 = !DILocation(line: 1284, column: 25, scope: !3627, atomGroup: 23, atomRank: 1)
!3627 = distinct !DILexicalBlock(scope: !3624, file: !44, line: 1283, column: 42)
!3628 = !DILocation(line: 1285, column: 13, scope: !3627)
!3629 = !DILocation(line: 1286, column: 32, scope: !3630)
!3630 = distinct !DILexicalBlock(scope: !3581, file: !44, line: 1286, column: 20)
!3631 = !DILocation(line: 1286, column: 32, scope: !3630, atomGroup: 24, atomRank: 2)
!3632 = !DILocation(line: 1286, column: 32, scope: !3630, atomGroup: 24, atomRank: 1)
!3633 = !DILocation(line: 1287, column: 30, scope: !3634)
!3634 = distinct !DILexicalBlock(scope: !3630, file: !44, line: 1286, column: 40)
!3635 = !DILocation(line: 1287, column: 19, scope: !3634)
!3636 = !DILocation(line: 1287, column: 21, scope: !3634)
!3637 = !DILocation(line: 1287, column: 21, scope: !3634, atomGroup: 25, atomRank: 2)
!3638 = !DILocation(line: 1287, column: 21, scope: !3634, atomGroup: 25, atomRank: 1)
!3639 = !DILocation(line: 1288, column: 30, scope: !3634)
!3640 = !DILocation(line: 1288, column: 19, scope: !3634)
!3641 = !DILocation(line: 1288, column: 21, scope: !3634)
!3642 = !DILocation(line: 1288, column: 21, scope: !3634, atomGroup: 26, atomRank: 2)
!3643 = !DILocation(line: 1288, column: 21, scope: !3634, atomGroup: 26, atomRank: 1)
!3644 = !DILocation(line: 1289, column: 25, scope: !3645, atomGroup: 27, atomRank: 2)
!3645 = distinct !DILexicalBlock(scope: !3634, file: !44, line: 1289, column: 17)
!3646 = !DILocation(line: 1289, column: 25, scope: !3645, atomGroup: 27, atomRank: 1)
!3647 = !DILocation(line: 1290, column: 25, scope: !3648, atomGroup: 28, atomRank: 2)
!3648 = distinct !DILexicalBlock(scope: !3645, file: !44, line: 1289, column: 42)
!3649 = !DILocation(line: 1290, column: 25, scope: !3648, atomGroup: 28, atomRank: 1)
!3650 = !DILocation(line: 1291, column: 13, scope: !3648)
!3651 = !DILocation(line: 1292, column: 25, scope: !3652, atomGroup: 29, atomRank: 2)
!3652 = distinct !DILexicalBlock(scope: !3634, file: !44, line: 1292, column: 17)
!3653 = !DILocation(line: 1292, column: 25, scope: !3652, atomGroup: 29, atomRank: 1)
!3654 = !DILocation(line: 1293, column: 25, scope: !3655, atomGroup: 30, atomRank: 1)
!3655 = distinct !DILexicalBlock(scope: !3652, file: !44, line: 1292, column: 42)
!3656 = !DILocation(line: 1294, column: 13, scope: !3655)
!3657 = !DILocation(line: 1295, column: 32, scope: !3658)
!3658 = distinct !DILexicalBlock(scope: !3630, file: !44, line: 1295, column: 20)
!3659 = !DILocation(line: 1295, column: 32, scope: !3658, atomGroup: 31, atomRank: 2)
!3660 = !DILocation(line: 1295, column: 32, scope: !3658, atomGroup: 31, atomRank: 1)
!3661 = !DILocation(line: 1296, column: 23, scope: !3662)
!3662 = distinct !DILexicalBlock(scope: !3663, file: !44, line: 1296, column: 17)
!3663 = distinct !DILexicalBlock(scope: !3658, file: !44, line: 1295, column: 41)
!3664 = !DILocation(line: 1296, column: 29, scope: !3662)
!3665 = !DILocation(line: 1296, column: 29, scope: !3662, atomGroup: 32, atomRank: 2)
!3666 = !DILocation(line: 1296, column: 17, scope: !3662, atomGroup: 32, atomRank: 1)
!3667 = !DILocation(line: 1297, column: 17, scope: !3668)
!3668 = distinct !DILexicalBlock(scope: !3662, file: !44, line: 1296, column: 37)
!3669 = !DILocation(line: 1298, column: 27, scope: !3668)
!3670 = !DILocation(line: 1298, column: 27, scope: !3668, atomGroup: 33, atomRank: 2)
!3671 = !DILocation(line: 1298, column: 27, scope: !3668, atomGroup: 33, atomRank: 1)
!3672 = !DILocation(line: 1299, column: 13, scope: !3668)
!3673 = !DILocation(line: 1301, column: 30, scope: !3674)
!3674 = distinct !DILexicalBlock(scope: !3658, file: !44, line: 1300, column: 16)
!3675 = !DILocation(line: 1301, column: 19, scope: !3674)
!3676 = !DILocation(line: 1301, column: 21, scope: !3674)
!3677 = !DILocation(line: 1301, column: 21, scope: !3674, atomGroup: 34, atomRank: 2)
!3678 = !DILocation(line: 1301, column: 21, scope: !3674, atomGroup: 34, atomRank: 1)
!3679 = !DILocation(line: 1302, column: 30, scope: !3674)
!3680 = !DILocation(line: 1302, column: 19, scope: !3674)
!3681 = !DILocation(line: 1302, column: 21, scope: !3674)
!3682 = !DILocation(line: 1302, column: 21, scope: !3674, atomGroup: 35, atomRank: 2)
!3683 = !DILocation(line: 1302, column: 21, scope: !3674, atomGroup: 35, atomRank: 1)
!3684 = !DILocation(line: 1303, column: 25, scope: !3685, atomGroup: 36, atomRank: 2)
!3685 = distinct !DILexicalBlock(scope: !3674, file: !44, line: 1303, column: 17)
!3686 = !DILocation(line: 1303, column: 25, scope: !3685, atomGroup: 36, atomRank: 1)
!3687 = !DILocation(line: 1304, column: 25, scope: !3688, atomGroup: 37, atomRank: 2)
!3688 = distinct !DILexicalBlock(scope: !3685, file: !44, line: 1303, column: 42)
!3689 = !DILocation(line: 1304, column: 25, scope: !3688, atomGroup: 37, atomRank: 1)
!3690 = !DILocation(line: 1305, column: 13, scope: !3688)
!3691 = !DILocation(line: 1306, column: 25, scope: !3692, atomGroup: 38, atomRank: 2)
!3692 = distinct !DILexicalBlock(scope: !3674, file: !44, line: 1306, column: 17)
!3693 = !DILocation(line: 1306, column: 25, scope: !3692, atomGroup: 38, atomRank: 1)
!3694 = !DILocation(line: 1307, column: 25, scope: !3695, atomGroup: 39, atomRank: 2)
!3695 = distinct !DILexicalBlock(scope: !3692, file: !44, line: 1306, column: 42)
!3696 = !DILocation(line: 1307, column: 25, scope: !3695, atomGroup: 39, atomRank: 1)
!3697 = !DILocation(line: 1308, column: 13, scope: !3695)
!3698 = !DILocation(line: 1264, column: 29, scope: !3578, atomGroup: 40, atomRank: 2)
!3699 = !DILocation(line: 1264, column: 37, scope: !3578, atomGroup: 41, atomRank: 2)
!3700 = !DILocation(line: 1264, column: 19, scope: !3578, atomGroup: 6, atomRank: 1)
!3701 = !DILocation(line: 1264, column: 5, scope: !3560, atomGroup: 7, atomRank: 1)
!3702 = distinct !{!3702, !3703, !3704}
!3703 = !DILocation(line: 1264, column: 5, scope: !3560)
!3704 = !DILocation(line: 1310, column: 5, scope: !3560)
!3705 = !DILocation(line: 1311, column: 1, scope: !3560, atomGroup: 43, atomRank: 1)
!3706 = distinct !DISubprogram(name: "EftSurf_UpdateTextures", scope: !44, file: !44, line: 1206, type: !2481, scopeLine: 1206, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3707, keyInstructions: true)
!3707 = !{!3708, !3709, !3710, !3711, !3712, !3713}
!3708 = !DILocalVariable(name: "file", arg: 1, scope: !3706, file: !44, line: 1206, type: !2483)
!3709 = !DILocalVariable(name: "rt", scope: !3706, file: !44, line: 1207, type: !2437)
!3710 = !DILocalVariable(name: "tex", scope: !3706, file: !44, line: 1208, type: !64)
!3711 = !DILocalVariable(name: "i", scope: !3706, file: !44, line: 1209, type: !37)
!3712 = !DILocalVariable(name: "usedTextures", scope: !3706, file: !44, line: 1212, type: !75)
!3713 = !DILocalVariable(name: "mesh", scope: !3714, file: !44, line: 1217, type: !3716)
!3714 = distinct !DILexicalBlock(scope: !3715, file: !44, line: 1216, column: 31)
!3715 = distinct !DILexicalBlock(scope: !3706, file: !44, line: 1215, column: 9)
!3716 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3717, size: 32)
!3717 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !83)
!3718 = !DILocation(line: 0, scope: !3706)
!3719 = !DILocation(line: 1207, column: 38, scope: !3706)
!3720 = !DILocation(line: 1207, column: 48, scope: !3706, atomGroup: 1, atomRank: 2)
!3721 = !DILocation(line: 1215, column: 9, scope: !3715)
!3722 = !DILocation(line: 1215, column: 26, scope: !3715, atomGroup: 3, atomRank: 2)
!3723 = !DILocation(line: 1215, column: 32, scope: !3715, atomGroup: 3, atomRank: 1)
!3724 = !DILocation(line: 1215, column: 40, scope: !3715)
!3725 = !DILocation(line: 1215, column: 46, scope: !3715)
!3726 = !DILocation(line: 1215, column: 46, scope: !3715, atomGroup: 4, atomRank: 2)
!3727 = !DILocation(line: 1215, column: 53, scope: !3715, atomGroup: 4, atomRank: 1)
!3728 = !DILocation(line: 1216, column: 15, scope: !3715)
!3729 = !DILocation(line: 1216, column: 24, scope: !3715, atomGroup: 5, atomRank: 2)
!3730 = !DILocation(line: 1215, column: 53, scope: !3715, atomGroup: 5, atomRank: 1)
!3731 = !DILocation(line: 0, scope: !3714)
!3732 = !DILocation(line: 1222, column: 23, scope: !3733, atomGroup: 122, atomRank: 1)
!3733 = distinct !DILexicalBlock(scope: !3714, file: !44, line: 1222, column: 9)
!3734 = !DILocation(line: 1222, column: 9, scope: !3714, atomGroup: 123, atomRank: 1)
!3735 = !DILocation(line: 1217, column: 57, scope: !3714)
!3736 = !DILocation(line: 1217, column: 57, scope: !3714, atomGroup: 6, atomRank: 2)
!3737 = !DILocation(line: 1222, column: 9, scope: !3714)
!3738 = !DILocation(line: 1223, column: 25, scope: !3739)
!3739 = distinct !DILexicalBlock(scope: !3740, file: !44, line: 1223, column: 17)
!3740 = distinct !DILexicalBlock(scope: !3733, file: !44, line: 1222, column: 55)
!3741 = !DILocation(line: 1223, column: 31, scope: !3739)
!3742 = !DILocation(line: 1223, column: 31, scope: !3739, atomGroup: 11, atomRank: 2)
!3743 = !DILocation(line: 1223, column: 40, scope: !3739, atomGroup: 11, atomRank: 1)
!3744 = !DILocation(line: 1223, column: 49, scope: !3739)
!3745 = !DILocation(line: 1223, column: 53, scope: !3739, atomGroup: 12, atomRank: 2)
!3746 = !DILocation(line: 1223, column: 58, scope: !3739, atomGroup: 12, atomRank: 1)
!3747 = !DILocation(line: 1225, column: 38, scope: !3748)
!3748 = distinct !DILexicalBlock(scope: !3739, file: !44, line: 1224, column: 45)
!3749 = !DILocation(line: 1225, column: 30, scope: !3748, atomGroup: 14, atomRank: 2)
!3750 = !DILocation(line: 1226, column: 13, scope: !3748)
!3751 = !DILocation(line: 1223, column: 31, scope: !3739, atomGroup: 225, atomRank: 2)
!3752 = !DILocation(line: 1223, column: 40, scope: !3739, atomGroup: 225, atomRank: 1)
!3753 = !DILocation(line: 1222, column: 51, scope: !3733, atomGroup: 16, atomRank: 2)
!3754 = !DILocation(line: 1223, column: 53, scope: !3739, atomGroup: 226, atomRank: 2)
!3755 = !DILocation(line: 1223, column: 58, scope: !3739, atomGroup: 226, atomRank: 1)
!3756 = !DILocation(line: 1225, column: 30, scope: !3748, atomGroup: 227, atomRank: 2)
!3757 = !DILocation(line: 1222, column: 51, scope: !3733, atomGroup: 229, atomRank: 2)
!3758 = !DILocation(line: 1222, column: 9, scope: !3714, atomGroup: 231, atomRank: 1)
!3759 = distinct !{!3759, !3737, !3760}
!3760 = !DILocation(line: 1227, column: 9, scope: !3714)
!3761 = !DILocation(line: 1223, column: 40, scope: !3739)
!3762 = !DILocation(line: 1223, column: 31, scope: !3739, atomGroup: 218, atomRank: 2)
!3763 = !DILocation(line: 1223, column: 40, scope: !3739, atomGroup: 218, atomRank: 1)
!3764 = !DILocation(line: 1223, column: 53, scope: !3739, atomGroup: 219, atomRank: 2)
!3765 = !DILocation(line: 1223, column: 58, scope: !3739, atomGroup: 219, atomRank: 1)
!3766 = !DILocation(line: 1225, column: 30, scope: !3748, atomGroup: 220, atomRank: 2)
!3767 = !DILocation(line: 1231, column: 27, scope: !3768)
!3768 = distinct !DILexicalBlock(scope: !3706, file: !44, line: 1231, column: 5)
!3769 = !DILocation(line: 1231, column: 19, scope: !3768, atomGroup: 124, atomRank: 1)
!3770 = !DILocation(line: 1231, column: 5, scope: !3706, atomGroup: 125, atomRank: 1)
!3771 = !DILocation(line: 1230, column: 17, scope: !3706)
!3772 = !DILocation(line: 1230, column: 17, scope: !3706, atomGroup: 18, atomRank: 2)
!3773 = !DILocation(line: 1231, column: 5, scope: !3706)
!3774 = !DILocation(line: 1233, column: 15, scope: !3775, atomGroup: 22, atomRank: 2)
!3775 = distinct !DILexicalBlock(scope: !3776, file: !44, line: 1233, column: 13)
!3776 = distinct !DILexicalBlock(scope: !3768, file: !44, line: 1231, column: 42)
!3777 = !DILocation(line: 1233, column: 20, scope: !3775, atomGroup: 22, atomRank: 1)
!3778 = !DILocation(line: 1233, column: 46, scope: !3775)
!3779 = !DILocation(line: 1233, column: 38, scope: !3775)
!3780 = !DILocation(line: 1233, column: 38, scope: !3775, atomGroup: 23, atomRank: 2)
!3781 = !DILocation(line: 1233, column: 20, scope: !3775, atomGroup: 23, atomRank: 1)
!3782 = !DILocation(line: 1231, column: 38, scope: !3768, atomGroup: 30, atomRank: 2)
!3783 = !DILocation(line: 1238, column: 9, scope: !3776)
!3784 = !DILocation(line: 1238, column: 28, scope: !3776)
!3785 = !DILocation(line: 1238, column: 33, scope: !3776)
!3786 = !DILocation(line: 1238, column: 37, scope: !3776, atomGroup: 26, atomRank: 1)
!3787 = !DILocation(line: 1239, column: 45, scope: !3776)
!3788 = !DILocation(line: 1239, column: 45, scope: !3776, atomGroup: 27, atomRank: 2)
!3789 = !DILocation(line: 1239, column: 9, scope: !3776)
!3790 = !DILocation(line: 1239, column: 19, scope: !3776)
!3791 = !DILocation(line: 1239, column: 38, scope: !3776, atomGroup: 27, atomRank: 1)
!3792 = !DILocation(line: 1240, column: 37, scope: !3776)
!3793 = !DILocation(line: 1240, column: 47, scope: !3776)
!3794 = !DILocation(line: 1240, column: 36, scope: !3776)
!3795 = !DILocation(line: 1240, column: 21, scope: !3776, atomGroup: 28, atomRank: 2)
!3796 = !DILocation(line: 1240, column: 14, scope: !3776)
!3797 = !DILocation(line: 1240, column: 19, scope: !3776, atomGroup: 28, atomRank: 1)
!3798 = !DILocation(line: 1242, column: 5, scope: !3776, atomGroup: 31, atomRank: 1)
!3799 = !DILocation(line: 0, scope: !3776)
!3800 = !DILocation(line: 1231, column: 19, scope: !3768, atomGroup: 20, atomRank: 1)
!3801 = !DILocation(line: 1231, column: 5, scope: !3706, atomGroup: 21, atomRank: 1)
!3802 = distinct !{!3802, !3773, !3803}
!3803 = !DILocation(line: 1242, column: 5, scope: !3706)
!3804 = !DILocation(line: 1243, column: 13, scope: !3805)
!3805 = distinct !DILexicalBlock(scope: !3706, file: !44, line: 1243, column: 9)
!3806 = !DILocation(line: 1243, column: 19, scope: !3805)
!3807 = !DILocation(line: 1243, column: 19, scope: !3805, atomGroup: 32, atomRank: 2)
!3808 = !DILocation(line: 1243, column: 19, scope: !3805, atomGroup: 32, atomRank: 1)
!3809 = !DILocation(line: 1244, column: 19, scope: !3810, atomGroup: 33, atomRank: 2)
!3810 = distinct !DILexicalBlock(scope: !3805, file: !44, line: 1243, column: 26)
!3811 = !DILocation(line: 1244, column: 19, scope: !3810, atomGroup: 33, atomRank: 1)
!3812 = !DILocation(line: 1248, column: 13, scope: !3813)
!3813 = distinct !DILexicalBlock(scope: !3810, file: !44, line: 1248, column: 13)
!3814 = !DILocation(line: 1248, column: 30, scope: !3813, atomGroup: 34, atomRank: 2)
!3815 = !DILocation(line: 1248, column: 30, scope: !3813, atomGroup: 34, atomRank: 1)
!3816 = !DILocation(line: 1249, column: 37, scope: !3817)
!3817 = distinct !DILexicalBlock(scope: !3813, file: !44, line: 1248, column: 37)
!3818 = !DILocation(line: 1249, column: 46, scope: !3817)
!3819 = !DILocation(line: 1249, column: 56, scope: !3817)
!3820 = !DILocalVariable(name: "rt", arg: 1, scope: !3821, file: !44, line: 2020, type: !3038)
!3821 = distinct !DISubprogram(name: "EftSurf_QueueReflection", scope: !44, file: !44, line: 2020, type: !3822, scopeLine: 2020, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3824, keyInstructions: true)
!3822 = !DISubroutineType(types: !3823)
!3823 = !{null, !3038, !37}
!3824 = !{!3820, !3825, !3826, !3827, !3828, !3829}
!3825 = !DILocalVariable(name: "flip", arg: 2, scope: !3821, file: !44, line: 2020, type: !37)
!3826 = !DILocalVariable(name: "src", scope: !3821, file: !44, line: 2021, type: !2099)
!3827 = !DILocalVariable(name: "diffuse", scope: !3821, file: !44, line: 2022, type: !2099)
!3828 = !DILocalVariable(name: "specular", scope: !3821, file: !44, line: 2023, type: !2099)
!3829 = !DILocalVariable(name: "image", scope: !3821, file: !44, line: 2024, type: !75)
!3830 = !DILocation(line: 0, scope: !3821, inlinedAt: !3831)
!3831 = distinct !DILocation(line: 1249, column: 13, scope: !3817)
!3832 = !DILocation(line: 2021, column: 65, scope: !3821, inlinedAt: !3831)
!3833 = !DILocation(line: 0, scope: !3035, inlinedAt: !3834)
!3834 = distinct !DILocation(line: 2021, column: 40, scope: !3821, inlinedAt: !3831)
!3835 = !DILocation(line: 1371, column: 17, scope: !3035, inlinedAt: !3834)
!3836 = !DILocation(line: 1371, column: 13, scope: !3035, inlinedAt: !3834, atomGroup: 1, atomRank: 3)
!3837 = !DILocation(line: 1371, column: 12, scope: !3035, inlinedAt: !3834, atomGroup: 1, atomRank: 2)
!3838 = !DILocation(line: 2022, column: 69, scope: !3821, inlinedAt: !3831)
!3839 = !DILocation(line: 0, scope: !3035, inlinedAt: !3840)
!3840 = distinct !DILocation(line: 2022, column: 44, scope: !3821, inlinedAt: !3831)
!3841 = !DILocation(line: 1371, column: 13, scope: !3035, inlinedAt: !3840, atomGroup: 1, atomRank: 3)
!3842 = !DILocation(line: 1371, column: 12, scope: !3035, inlinedAt: !3840, atomGroup: 1, atomRank: 2)
!3843 = !DILocation(line: 2023, column: 70, scope: !3821, inlinedAt: !3831)
!3844 = !DILocation(line: 0, scope: !3035, inlinedAt: !3845)
!3845 = distinct !DILocation(line: 2023, column: 45, scope: !3821, inlinedAt: !3831)
!3846 = !DILocation(line: 1371, column: 13, scope: !3035, inlinedAt: !3845, atomGroup: 1, atomRank: 3)
!3847 = !DILocation(line: 1371, column: 12, scope: !3035, inlinedAt: !3845, atomGroup: 1, atomRank: 2)
!3848 = !DILocation(line: 2026, column: 17, scope: !3821, inlinedAt: !3831, atomGroup: 4, atomRank: 2)
!3849 = !DILocation(line: 2026, column: 15, scope: !3821, inlinedAt: !3831, atomGroup: 4, atomRank: 1)
!3850 = !DILocation(line: 2027, column: 23, scope: !3821, inlinedAt: !3831, atomGroup: 5, atomRank: 2)
!3851 = !DILocation(line: 2028, column: 35, scope: !3821, inlinedAt: !3831)
!3852 = !DILocation(line: 2028, column: 60, scope: !3821, inlinedAt: !3831)
!3853 = !DILocation(line: 2028, column: 27, scope: !3821, inlinedAt: !3831, atomGroup: 6, atomRank: 2)
!3854 = !DILocation(line: 2028, column: 19, scope: !3821, inlinedAt: !3831, atomGroup: 6, atomRank: 1)
!3855 = !DILocation(line: 2029, column: 36, scope: !3821, inlinedAt: !3831)
!3856 = !DILocation(line: 2029, column: 62, scope: !3821, inlinedAt: !3831)
!3857 = !DILocation(line: 2029, column: 28, scope: !3821, inlinedAt: !3831, atomGroup: 7, atomRank: 2)
!3858 = !DILocation(line: 2029, column: 20, scope: !3821, inlinedAt: !3831, atomGroup: 7, atomRank: 1)
!3859 = !DILocation(line: 1250, column: 23, scope: !3817)
!3860 = !DILocation(line: 1250, column: 23, scope: !3817, atomGroup: 35, atomRank: 2)
!3861 = !DILocation(line: 1250, column: 23, scope: !3817, atomGroup: 35, atomRank: 1)
!3862 = !DILocation(line: 1251, column: 9, scope: !3817)
!3863 = !DILocation(line: 1254, column: 1, scope: !3706, atomGroup: 36, atomRank: 1)
!3864 = distinct !DISubprogram(name: "EftSurf_Draw", scope: !44, file: !44, line: 1133, type: !829, scopeLine: 1133, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!3865 = !DILocation(line: 1134, column: 11, scope: !3866)
!3866 = distinct !DILexicalBlock(scope: !3864, file: !44, line: 1134, column: 9)
!3867 = !DILocation(line: 1134, column: 22, scope: !3866)
!3868 = !DILocation(line: 1134, column: 28, scope: !3866)
!3869 = !DILocation(line: 1134, column: 28, scope: !3866, atomGroup: 1, atomRank: 2)
!3870 = !DILocation(line: 1134, column: 33, scope: !3866, atomGroup: 1, atomRank: 1)
!3871 = !DILocation(line: 1134, column: 36, scope: !3866)
!3872 = !DILocation(line: 1134, column: 36, scope: !3866, atomGroup: 2, atomRank: 2)
!3873 = !DILocation(line: 1134, column: 55, scope: !3866, atomGroup: 2, atomRank: 1)
!3874 = !DILocation(line: 0, scope: !1533, inlinedAt: !3875)
!3875 = distinct !DILocation(line: 1134, column: 58, scope: !3866)
!3876 = !DILocation(line: 795, column: 9, scope: !1540, inlinedAt: !3875)
!3877 = !DILocation(line: 795, column: 19, scope: !1540, inlinedAt: !3875, atomGroup: 2, atomRank: 2)
!3878 = !DILocation(line: 795, column: 19, scope: !1540, inlinedAt: !3875, atomGroup: 2, atomRank: 1)
!3879 = !DILocation(line: 796, column: 27, scope: !1544, inlinedAt: !3875)
!3880 = !DILocation(line: 1134, column: 58, scope: !3866, atomGroup: 3, atomRank: 2)
!3881 = !DILocation(line: 1134, column: 55, scope: !3866, atomGroup: 3, atomRank: 1)
!3882 = !DILocation(line: 1135, column: 9, scope: !3883)
!3883 = distinct !DILexicalBlock(scope: !3866, file: !44, line: 1134, column: 79)
!3884 = !DILocation(line: 1136, column: 5, scope: !3883)
!3885 = !DILocation(line: 1137, column: 1, scope: !3864, atomGroup: 4, atomRank: 1)
!3886 = distinct !DISubprogram(name: "EftSurf_PostUpdate", scope: !44, file: !44, line: 1140, type: !829, scopeLine: 1140, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!3887 = !DILocation(line: 1141, column: 1, scope: !3886, atomGroup: 1, atomRank: 1)
!3888 = distinct !DISubprogram(name: "EftSurf_Reset", scope: !44, file: !44, line: 1144, type: !829, scopeLine: 1144, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!3889 = !DILocation(line: 1145, column: 1, scope: !3888, atomGroup: 1, atomRank: 1)
!3890 = !DILocation(line: 0, scope: !2480)
!3891 = !DILocation(line: 1153, column: 19, scope: !2480)
!3892 = !DILocation(line: 1153, column: 11, scope: !2480)
!3893 = !DILocation(line: 1153, column: 16, scope: !2480)
!3894 = !DILocation(line: 1153, column: 16, scope: !2480, atomGroup: 1, atomRank: 2)
!3895 = !DILocation(line: 1153, column: 16, scope: !2480, atomGroup: 1, atomRank: 1)
!3896 = !DILocation(line: 1154, column: 60, scope: !2480)
!3897 = !DILocation(line: 1154, column: 49, scope: !2480)
!3898 = !DILocation(line: 1154, column: 65, scope: !2480, atomGroup: 2, atomRank: 3)
!3899 = !DILocation(line: 1154, column: 18, scope: !2480, atomGroup: 2, atomRank: 2)
!3900 = !DILocation(line: 1154, column: 16, scope: !2480, atomGroup: 2, atomRank: 1)
!3901 = !DILocation(line: 1155, column: 63, scope: !2480)
!3902 = !DILocation(line: 1155, column: 52, scope: !2480)
!3903 = !DILocation(line: 1155, column: 70, scope: !2480, atomGroup: 3, atomRank: 3)
!3904 = !DILocation(line: 1155, column: 20, scope: !2480, atomGroup: 3, atomRank: 2)
!3905 = !DILocation(line: 1155, column: 18, scope: !2480, atomGroup: 3, atomRank: 1)
!3906 = !DILocation(line: 1156, column: 15, scope: !2506)
!3907 = !DILocation(line: 1156, column: 23, scope: !2506, atomGroup: 4, atomRank: 2)
!3908 = !DILocation(line: 1156, column: 23, scope: !2506, atomGroup: 4, atomRank: 1)
!3909 = !DILocation(line: 1162, column: 27, scope: !2510)
!3910 = !DILocation(line: 1162, column: 19, scope: !2510, atomGroup: 112, atomRank: 1)
!3911 = !DILocation(line: 1162, column: 5, scope: !2480, atomGroup: 113, atomRank: 1)
!3912 = !DILocation(line: 1157, column: 15, scope: !2514)
!3913 = !DILocation(line: 1157, column: 25, scope: !2514, atomGroup: 5, atomRank: 1)
!3914 = !DILocation(line: 1158, column: 15, scope: !2514)
!3915 = !DILocation(line: 1158, column: 24, scope: !2514, atomGroup: 6, atomRank: 1)
!3916 = !DILocation(line: 1159, column: 9, scope: !2514, atomGroup: 7, atomRank: 1)
!3917 = !DILocation(line: 1163, column: 26, scope: !2520)
!3918 = !DILocation(line: 1163, column: 31, scope: !2520, atomGroup: 12, atomRank: 2)
!3919 = !DILocation(line: 1163, column: 14, scope: !2520)
!3920 = !DILocation(line: 1163, column: 19, scope: !2520, atomGroup: 12, atomRank: 1)
!3921 = !DILocation(line: 1164, column: 26, scope: !2520)
!3922 = !DILocation(line: 1164, column: 31, scope: !2520, atomGroup: 13, atomRank: 2)
!3923 = !DILocation(line: 1164, column: 14, scope: !2520)
!3924 = !DILocation(line: 1164, column: 19, scope: !2520, atomGroup: 13, atomRank: 1)
!3925 = !DILocation(line: 1165, column: 12, scope: !2520, atomGroup: 14, atomRank: 2)
!3926 = !DILocation(line: 1162, column: 38, scope: !2510, atomGroup: 15, atomRank: 2)
!3927 = !DILocation(line: 1162, column: 19, scope: !2510, atomGroup: 10, atomRank: 1)
!3928 = !DILocation(line: 1162, column: 5, scope: !2480, atomGroup: 11, atomRank: 1)
!3929 = distinct !{!3929, !3930, !3931}
!3930 = !DILocation(line: 1162, column: 5, scope: !2480)
!3931 = !DILocation(line: 1166, column: 5, scope: !2480)
!3932 = !DILocation(line: 1167, column: 18, scope: !2480, atomGroup: 17, atomRank: 2)
!3933 = !DILocation(line: 1168, column: 27, scope: !2537)
!3934 = !DILocation(line: 1168, column: 19, scope: !2537, atomGroup: 114, atomRank: 1)
!3935 = !DILocation(line: 1168, column: 5, scope: !2480, atomGroup: 115, atomRank: 1)
!3936 = !DILocation(line: 1169, column: 64, scope: !2541)
!3937 = !DILocation(line: 1169, column: 53, scope: !2541)
!3938 = !DILocation(line: 1169, column: 69, scope: !2541, atomGroup: 21, atomRank: 3)
!3939 = !DILocation(line: 1169, column: 22, scope: !2541, atomGroup: 21, atomRank: 2)
!3940 = !DILocation(line: 1169, column: 20, scope: !2541, atomGroup: 21, atomRank: 1)
!3941 = !DILocation(line: 1170, column: 13, scope: !2541, atomGroup: 22, atomRank: 2)
!3942 = !DILocation(line: 1168, column: 39, scope: !2537, atomGroup: 23, atomRank: 2)
!3943 = !DILocation(line: 1168, column: 19, scope: !2537, atomGroup: 19, atomRank: 1)
!3944 = !DILocation(line: 1168, column: 5, scope: !2480, atomGroup: 20, atomRank: 1)
!3945 = distinct !{!3945, !3946, !3947}
!3946 = !DILocation(line: 1168, column: 5, scope: !2480)
!3947 = !DILocation(line: 1171, column: 5, scope: !2480)
!3948 = !DILocation(line: 1172, column: 1, scope: !2480, atomGroup: 25, atomRank: 1)
!3949 = !DISubprogram(name: "BtlStage_GetId", scope: !44, file: !44, line: 1213, type: !462, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3950 = !DISubprogram(name: "EftVram_AddTex", scope: !44, file: !44, line: 68, type: !3951, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3951 = !DISubroutineType(types: !3952)
!3952 = !{!75, !3953, !37, !37}
!3953 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2380, size: 64)
!3954 = distinct !DISubprogram(name: "EftSurf_StepAnim", scope: !44, file: !44, line: 1989, type: !829, scopeLine: 1989, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3955, keyInstructions: true)
!3955 = !{!3956, !3957, !3958, !3959, !3960, !3961, !3962, !3963}
!3956 = !DILocalVariable(name: "w", scope: !3954, file: !44, line: 1990, type: !2856)
!3957 = !DILocalVariable(name: "rt", scope: !3954, file: !44, line: 1991, type: !2437)
!3958 = !DILocalVariable(name: "frame", scope: !3954, file: !44, line: 1992, type: !131)
!3959 = !DILocalVariable(name: "step", scope: !3954, file: !44, line: 1993, type: !30)
!3960 = !DILocalVariable(name: "a", scope: !3954, file: !44, line: 1994, type: !2852)
!3961 = !DILocalVariable(name: "b", scope: !3954, file: !44, line: 1995, type: !2852)
!3962 = !DILocalVariable(name: "dir", scope: !3954, file: !44, line: 1996, type: !98)
!3963 = !DILocalVariable(name: "tmp", scope: !3954, file: !44, line: 1997, type: !98)
!3964 = distinct !DIAssignID()
!3965 = !DILocation(line: 0, scope: !3954)
!3966 = distinct !DIAssignID()
!3967 = distinct !DIAssignID()
!3968 = !DILocation(line: 1990, column: 34, scope: !3954, atomGroup: 1, atomRank: 2)
!3969 = !DILocation(line: 1992, column: 43, scope: !3954, atomGroup: 3, atomRank: 2)
!3970 = !DILocation(line: 1993, column: 31, scope: !3954)
!3971 = !DILocation(line: 1993, column: 16, scope: !3954)
!3972 = !DILocation(line: 1993, column: 52, scope: !3954)
!3973 = !DILocation(line: 1993, column: 43, scope: !3954)
!3974 = !DILocation(line: 1993, column: 41, scope: !3954, atomGroup: 4, atomRank: 2)
!3975 = !DILocation(line: 1994, column: 5, scope: !3954)
!3976 = !DILocation(line: 1994, column: 13, scope: !3954, atomGroup: 5, atomRank: 1)
!3977 = distinct !DIAssignID()
!3978 = !DILocation(line: 1994, column: 13, scope: !3954)
!3979 = distinct !DIAssignID()
!3980 = distinct !DIAssignID()
!3981 = distinct !DIAssignID()
!3982 = distinct !DIAssignID()
!3983 = distinct !DIAssignID()
!3984 = !DILocation(line: 1995, column: 5, scope: !3954)
!3985 = !DILocation(line: 1995, column: 13, scope: !3954, atomGroup: 6, atomRank: 1)
!3986 = distinct !DIAssignID()
!3987 = !DILocation(line: 1995, column: 13, scope: !3954)
!3988 = distinct !DIAssignID()
!3989 = distinct !DIAssignID()
!3990 = distinct !DIAssignID()
!3991 = distinct !DIAssignID()
!3992 = distinct !DIAssignID()
!3993 = !DILocation(line: 1996, column: 5, scope: !3954)
!3994 = !DILocation(line: 1999, column: 24, scope: !3954)
!3995 = !DILocation(line: 1999, column: 33, scope: !3954, atomGroup: 7, atomRank: 2)
!3996 = !DILocation(line: 2000, column: 33, scope: !3954)
!3997 = !DILocation(line: 2000, column: 33, scope: !3954, atomGroup: 8, atomRank: 2)
!3998 = !DILocation(line: 2001, column: 33, scope: !3954)
!3999 = !DILocation(line: 2001, column: 33, scope: !3954, atomGroup: 9, atomRank: 2)
!4000 = !DILocation(line: 2003, column: 5, scope: !3954)
!4001 = !DILocation(line: 2003, column: 38, scope: !3954, atomGroup: 11, atomRank: 1)
!4002 = distinct !DIAssignID()
!4003 = distinct !DIAssignID()
!4004 = distinct !DIAssignID()
!4005 = distinct !DIAssignID()
!4006 = !DILocation(line: 2004, column: 30, scope: !3954)
!4007 = !DILocation(line: 2004, column: 5, scope: !3954)
!4008 = !DILocation(line: 2005, column: 19, scope: !3954, atomGroup: 12, atomRank: 2)
!4009 = !DILocation(line: 2005, column: 9, scope: !3954)
!4010 = !DILocation(line: 2005, column: 17, scope: !3954, atomGroup: 12, atomRank: 1)
!4011 = !DILocation(line: 2006, column: 81, scope: !3954)
!4012 = !DILocation(line: 2006, column: 57, scope: !3954)
!4013 = !DILocation(line: 2006, column: 19, scope: !3954, atomGroup: 13, atomRank: 2)
!4014 = !DILocation(line: 2006, column: 15, scope: !3954)
!4015 = !DILocation(line: 2006, column: 17, scope: !3954, atomGroup: 13, atomRank: 1)
!4016 = !DILocation(line: 2007, column: 81, scope: !3954)
!4017 = !DILocation(line: 2007, column: 57, scope: !3954)
!4018 = !DILocation(line: 2007, column: 19, scope: !3954, atomGroup: 14, atomRank: 2)
!4019 = !DILocation(line: 2007, column: 15, scope: !3954)
!4020 = !DILocation(line: 2007, column: 17, scope: !3954, atomGroup: 14, atomRank: 1)
!4021 = !DILocation(line: 2008, column: 15, scope: !3954)
!4022 = !DILocation(line: 2008, column: 17, scope: !3954, atomGroup: 15, atomRank: 1)
!4023 = !DILocation(line: 2009, column: 9, scope: !3954)
!4024 = !DILocation(line: 2009, column: 17, scope: !3954)
!4025 = !DILocation(line: 2009, column: 17, scope: !3954, atomGroup: 16, atomRank: 2)
!4026 = !DILocation(line: 2009, column: 17, scope: !3954, atomGroup: 16, atomRank: 1)
!4027 = !DILocation(line: 2010, column: 21, scope: !4028, atomGroup: 17, atomRank: 2)
!4028 = distinct !DILexicalBlock(scope: !3954, file: !44, line: 2010, column: 9)
!4029 = !DILocation(line: 2010, column: 21, scope: !4028, atomGroup: 17, atomRank: 1)
!4030 = !DILocation(line: 2014, column: 13, scope: !4031)
!4031 = distinct !DILexicalBlock(scope: !3954, file: !44, line: 2014, column: 9)
!4032 = !DILocation(line: 2011, column: 21, scope: !4033, atomGroup: 18, atomRank: 1)
!4033 = distinct !DILexicalBlock(scope: !4028, file: !44, line: 2010, column: 39)
!4034 = !DILocation(line: 2012, column: 13, scope: !4033)
!4035 = !DILocation(line: 2012, column: 22, scope: !4033)
!4036 = !DILocation(line: 2012, column: 22, scope: !4033, atomGroup: 19, atomRank: 2)
!4037 = !DILocation(line: 2012, column: 22, scope: !4033, atomGroup: 19, atomRank: 1)
!4038 = !DILocation(line: 2013, column: 5, scope: !4033)
!4039 = !DILocation(line: 2014, column: 29, scope: !4031)
!4040 = !DILocation(line: 2014, column: 23, scope: !4031, atomGroup: 20, atomRank: 2)
!4041 = !DILocation(line: 2014, column: 23, scope: !4031, atomGroup: 20, atomRank: 1)
!4042 = !DILocation(line: 2015, column: 23, scope: !4043, atomGroup: 21, atomRank: 1)
!4043 = distinct !DILexicalBlock(scope: !4031, file: !44, line: 2014, column: 44)
!4044 = !DILocation(line: 2016, column: 5, scope: !4043)
!4045 = !DILocation(line: 2017, column: 1, scope: !3954)
!4046 = !DILocation(line: 2017, column: 1, scope: !3954, atomGroup: 22, atomRank: 1)
!4047 = distinct !DISubprogram(name: "EftSurf_IsBoxVisible", scope: !44, file: !44, line: 1315, type: !4048, scopeLine: 1315, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4050, keyInstructions: true)
!4048 = !DISubroutineType(types: !4049)
!4049 = !{!37, !634, !634}
!4050 = !{!4051, !4052, !4053, !4055, !4056, !4058, !4059, !4060}
!4051 = !DILocalVariable(name: "min", arg: 1, scope: !4047, file: !44, line: 1315, type: !634)
!4052 = !DILocalVariable(name: "max", arg: 2, scope: !4047, file: !44, line: 1315, type: !634)
!4053 = !DILocalVariable(name: "corner", scope: !4047, file: !44, line: 1316, type: !4054)
!4054 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 1024, elements: !1615)
!4055 = !DILocalVariable(name: "sc", scope: !4047, file: !44, line: 1317, type: !122)
!4056 = !DILocalVariable(name: "count", scope: !4047, file: !44, line: 1318, type: !4057)
!4057 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 160, elements: !1624)
!4058 = !DILocalVariable(name: "all", scope: !4047, file: !44, line: 1319, type: !37)
!4059 = !DILocalVariable(name: "i", scope: !4047, file: !44, line: 1320, type: !37)
!4060 = !DILocalVariable(name: "code", scope: !4047, file: !44, line: 1321, type: !1680)
!4061 = distinct !DIAssignID()
!4062 = !DILocation(line: 0, scope: !4047)
!4063 = distinct !DIAssignID()
!4064 = distinct !DIAssignID()
!4065 = !DILocation(line: 1316, column: 5, scope: !4047)
!4066 = !DILocation(line: 1317, column: 5, scope: !4047)
!4067 = !DILocation(line: 1318, column: 5, scope: !4047)
!4068 = !DILocation(line: 1323, column: 5, scope: !4047)
!4069 = !DILocation(line: 1324, column: 31, scope: !4047)
!4070 = !DILocation(line: 1324, column: 39, scope: !4047)
!4071 = !DILocation(line: 1324, column: 47, scope: !4047)
!4072 = !DILocation(line: 1324, column: 5, scope: !4047)
!4073 = !DILocation(line: 1325, column: 15, scope: !4047)
!4074 = !DILocation(line: 1325, column: 31, scope: !4047)
!4075 = !DILocation(line: 1325, column: 39, scope: !4047)
!4076 = !DILocation(line: 1325, column: 47, scope: !4047)
!4077 = !DILocation(line: 1325, column: 5, scope: !4047)
!4078 = !DILocation(line: 1326, column: 15, scope: !4047)
!4079 = !DILocation(line: 1326, column: 31, scope: !4047)
!4080 = !DILocation(line: 1326, column: 39, scope: !4047)
!4081 = !DILocation(line: 1326, column: 47, scope: !4047)
!4082 = !DILocation(line: 1326, column: 5, scope: !4047)
!4083 = !DILocation(line: 1327, column: 15, scope: !4047)
!4084 = !DILocation(line: 1327, column: 31, scope: !4047)
!4085 = !DILocation(line: 1327, column: 39, scope: !4047)
!4086 = !DILocation(line: 1327, column: 47, scope: !4047)
!4087 = !DILocation(line: 1327, column: 5, scope: !4047)
!4088 = !DILocation(line: 1328, column: 15, scope: !4047)
!4089 = !DILocation(line: 1328, column: 31, scope: !4047)
!4090 = !DILocation(line: 1328, column: 39, scope: !4047)
!4091 = !DILocation(line: 1328, column: 47, scope: !4047)
!4092 = !DILocation(line: 1328, column: 5, scope: !4047)
!4093 = !DILocation(line: 1329, column: 15, scope: !4047)
!4094 = !DILocation(line: 1329, column: 31, scope: !4047)
!4095 = !DILocation(line: 1329, column: 39, scope: !4047)
!4096 = !DILocation(line: 1329, column: 47, scope: !4047)
!4097 = !DILocation(line: 1329, column: 5, scope: !4047)
!4098 = !DILocation(line: 1330, column: 15, scope: !4047)
!4099 = !DILocation(line: 1330, column: 31, scope: !4047)
!4100 = !DILocation(line: 1330, column: 39, scope: !4047)
!4101 = !DILocation(line: 1330, column: 47, scope: !4047)
!4102 = !DILocation(line: 1330, column: 5, scope: !4047)
!4103 = !DILocation(line: 1331, column: 15, scope: !4047)
!4104 = !DILocation(line: 1331, column: 31, scope: !4047)
!4105 = !DILocation(line: 1331, column: 39, scope: !4047)
!4106 = !DILocation(line: 1331, column: 47, scope: !4047)
!4107 = !DILocation(line: 1331, column: 5, scope: !4047)
!4108 = !DILocation(line: 1332, column: 5, scope: !4047, atomGroup: 128, atomRank: 1)
!4109 = !DILocation(line: 1333, column: 32, scope: !4110)
!4110 = distinct !DILexicalBlock(scope: !4111, file: !44, line: 1332, column: 29)
!4111 = distinct !DILexicalBlock(scope: !4047, file: !44, line: 1332, column: 5)
!4112 = !DILocation(line: 1333, column: 9, scope: !4110)
!4113 = !DILocation(line: 1334, column: 15, scope: !4110)
!4114 = !DILocation(line: 1334, column: 15, scope: !4110, atomGroup: 5, atomRank: 2)
!4115 = !DILocation(line: 1334, column: 15, scope: !4110, atomGroup: 5, atomRank: 1)
!4116 = distinct !DIAssignID()
!4117 = !DILocation(line: 1335, column: 15, scope: !4110)
!4118 = !DILocation(line: 1335, column: 15, scope: !4110, atomGroup: 6, atomRank: 2)
!4119 = !DILocation(line: 1335, column: 15, scope: !4110, atomGroup: 6, atomRank: 1)
!4120 = distinct !DIAssignID()
!4121 = !DILocation(line: 1336, column: 13, scope: !4122)
!4122 = distinct !DILexicalBlock(scope: !4110, file: !44, line: 1336, column: 13)
!4123 = !DILocation(line: 1336, column: 19, scope: !4122, atomGroup: 7, atomRank: 2)
!4124 = !DILocation(line: 1336, column: 19, scope: !4122, atomGroup: 7, atomRank: 1)
!4125 = !DILocation(line: 1337, column: 21, scope: !4126)
!4126 = distinct !DILexicalBlock(scope: !4122, file: !44, line: 1336, column: 24)
!4127 = !DILocation(line: 1337, column: 21, scope: !4126, atomGroup: 8, atomRank: 2)
!4128 = !DILocation(line: 1337, column: 21, scope: !4126, atomGroup: 8, atomRank: 1)
!4129 = distinct !DIAssignID()
!4130 = !DILocation(line: 1359, column: 28, scope: !4131, atomGroup: 126, atomRank: 1)
!4131 = distinct !DILexicalBlock(scope: !4110, file: !44, line: 1359, column: 13)
!4132 = !DILocation(line: 1341, column: 25, scope: !4133)
!4133 = distinct !DILexicalBlock(scope: !4134, file: !44, line: 1341, column: 17)
!4134 = distinct !DILexicalBlock(scope: !4122, file: !44, line: 1339, column: 16)
!4135 = !DILocation(line: 1341, column: 38, scope: !4133)
!4136 = !DILocation(line: 1341, column: 23, scope: !4133, atomGroup: 11, atomRank: 2)
!4137 = !DILocation(line: 1341, column: 23, scope: !4133, atomGroup: 11, atomRank: 1)
!4138 = !DILocation(line: 1342, column: 25, scope: !4139)
!4139 = distinct !DILexicalBlock(scope: !4133, file: !44, line: 1341, column: 49)
!4140 = !DILocation(line: 1342, column: 25, scope: !4139, atomGroup: 12, atomRank: 2)
!4141 = !DILocation(line: 1342, column: 25, scope: !4139, atomGroup: 12, atomRank: 1)
!4142 = distinct !DIAssignID()
!4143 = !DILocation(line: 1344, column: 13, scope: !4139)
!4144 = !DILocation(line: 0, scope: !4134)
!4145 = !DILocation(line: 1345, column: 30, scope: !4146)
!4146 = distinct !DILexicalBlock(scope: !4134, file: !44, line: 1345, column: 17)
!4147 = !DILocation(line: 1345, column: 40, scope: !4146)
!4148 = !DILocation(line: 1345, column: 44, scope: !4146, atomGroup: 14, atomRank: 2)
!4149 = !DILocation(line: 1345, column: 44, scope: !4146, atomGroup: 14, atomRank: 1)
!4150 = !DILocation(line: 1346, column: 25, scope: !4151)
!4151 = distinct !DILexicalBlock(scope: !4146, file: !44, line: 1345, column: 53)
!4152 = !DILocation(line: 1346, column: 25, scope: !4151, atomGroup: 15, atomRank: 2)
!4153 = !DILocation(line: 1346, column: 25, scope: !4151, atomGroup: 15, atomRank: 1)
!4154 = distinct !DIAssignID()
!4155 = !DILocation(line: 1347, column: 22, scope: !4151, atomGroup: 16, atomRank: 3)
!4156 = !DILocation(line: 1348, column: 13, scope: !4151)
!4157 = !DILocation(line: 1349, column: 38, scope: !4158)
!4158 = distinct !DILexicalBlock(scope: !4134, file: !44, line: 1349, column: 17)
!4159 = !DILocation(line: 1349, column: 23, scope: !4158, atomGroup: 17, atomRank: 2)
!4160 = !DILocation(line: 1349, column: 23, scope: !4158, atomGroup: 17, atomRank: 1)
!4161 = !DILocation(line: 1350, column: 25, scope: !4162)
!4162 = distinct !DILexicalBlock(scope: !4158, file: !44, line: 1349, column: 49)
!4163 = !DILocation(line: 1350, column: 25, scope: !4162, atomGroup: 18, atomRank: 2)
!4164 = !DILocation(line: 1350, column: 25, scope: !4162, atomGroup: 18, atomRank: 1)
!4165 = distinct !DIAssignID()
!4166 = !DILocation(line: 1351, column: 22, scope: !4162, atomGroup: 19, atomRank: 3)
!4167 = !DILocation(line: 1352, column: 13, scope: !4162)
!4168 = !DILocation(line: 1353, column: 30, scope: !4169)
!4169 = distinct !DILexicalBlock(scope: !4134, file: !44, line: 1353, column: 17)
!4170 = !DILocation(line: 1353, column: 40, scope: !4169)
!4171 = !DILocation(line: 1353, column: 44, scope: !4169, atomGroup: 20, atomRank: 2)
!4172 = !DILocation(line: 1353, column: 44, scope: !4169, atomGroup: 20, atomRank: 1)
!4173 = !DILocation(line: 1354, column: 25, scope: !4174)
!4174 = distinct !DILexicalBlock(scope: !4169, file: !44, line: 1353, column: 53)
!4175 = !DILocation(line: 1354, column: 25, scope: !4174, atomGroup: 21, atomRank: 2)
!4176 = !DILocation(line: 1354, column: 25, scope: !4174, atomGroup: 21, atomRank: 1)
!4177 = distinct !DIAssignID()
!4178 = !DILocation(line: 1355, column: 22, scope: !4174, atomGroup: 22, atomRank: 3)
!4179 = !DILocation(line: 1356, column: 13, scope: !4174)
!4180 = !DILocation(line: 0, scope: !4122)
!4181 = !DILocation(line: 1358, column: 16, scope: !4110)
!4182 = !DILocation(line: 1359, column: 19, scope: !4131)
!4183 = !DILocation(line: 1359, column: 28, scope: !4131, atomGroup: 24, atomRank: 2)
!4184 = !DILocation(line: 1359, column: 28, scope: !4131, atomGroup: 24, atomRank: 1)
!4185 = !DILocation(line: 1358, column: 13, scope: !4110, atomGroup: 23, atomRank: 2)
!4186 = !DILocation(line: 1332, column: 25, scope: !4111, atomGroup: 26, atomRank: 2)
!4187 = !DILocation(line: 1332, column: 19, scope: !4111, atomGroup: 3, atomRank: 1)
!4188 = !DILocation(line: 1332, column: 5, scope: !4047, atomGroup: 4, atomRank: 1)
!4189 = distinct !{!4189, !4190, !4191}
!4190 = !DILocation(line: 1332, column: 5, scope: !4047)
!4191 = !DILocation(line: 1362, column: 5, scope: !4047)
!4192 = !DILocation(line: 1363, column: 14, scope: !4193)
!4193 = distinct !DILexicalBlock(scope: !4047, file: !44, line: 1363, column: 9)
!4194 = !DILocation(line: 1363, column: 32, scope: !4193)
!4195 = !DILocation(line: 1363, column: 19, scope: !4193)
!4196 = !DILocation(line: 1363, column: 51, scope: !4193)
!4197 = !DILocation(line: 1363, column: 38, scope: !4193)
!4198 = !DILocation(line: 1363, column: 70, scope: !4193)
!4199 = !DILocation(line: 1363, column: 57, scope: !4193)
!4200 = !DILocation(line: 1363, column: 76, scope: !4193, atomGroup: 28, atomRank: 2)
!4201 = !DILocation(line: 1363, column: 76, scope: !4193, atomGroup: 28, atomRank: 1)
!4202 = !DILocation(line: 1366, column: 17, scope: !4047)
!4203 = !DILocation(line: 1366, column: 25, scope: !4047, atomGroup: 30, atomRank: 3)
!4204 = !DILocation(line: 1366, column: 25, scope: !4047, atomGroup: 30, atomRank: 2)
!4205 = !DILocation(line: 1366, column: 5, scope: !4047, atomGroup: 30, atomRank: 1)
!4206 = !DILocation(line: 1367, column: 1, scope: !4047)
!4207 = !DILocation(line: 1367, column: 1, scope: !4047, atomGroup: 31, atomRank: 1)
!4208 = !DISubprogram(name: "Vu0Cur_ProjectInt", scope: !44, file: !44, line: 42, type: !4209, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4209 = !DISubroutineType(types: !4210)
!4210 = !{null, !685, !634}
!4211 = !DISubprogram(name: "EftGfx_UpdateClipPlanes", scope: !44, file: !44, line: 93, type: !829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4212 = !DISubprogram(name: "EftGfx_GetClipPlanes", scope: !44, file: !44, line: 94, type: !1769, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4213 = !DISubprogram(name: "BtlStage_GetWaterLevel", scope: !44, file: !44, line: 58, type: !4214, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4214 = !DISubroutineType(types: !4215)
!4215 = !{null, !4216}
!4216 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !30, size: 64)
!4217 = !DILocation(line: 0, scope: !2944)
!4218 = !DILocation(line: 1581, column: 9, scope: !2944, atomGroup: 4, atomRank: 3)
!4219 = !DILocation(line: 1581, column: 9, scope: !2944, atomGroup: 4, atomRank: 2)
!4220 = !DILocation(line: 1582, column: 10, scope: !2944, atomGroup: 5, atomRank: 1)
!4221 = !DILocation(line: 1583, column: 5, scope: !2944)
!4222 = !DILocation(line: 1583, column: 10, scope: !2944, atomGroup: 6, atomRank: 1)
!4223 = !DILocation(line: 1584, column: 7, scope: !2944, atomGroup: 7, atomRank: 2)
!4224 = !DILocation(line: 1585, column: 15, scope: !2959, atomGroup: 8, atomRank: 1)
!4225 = !DILocation(line: 0, scope: !2959)
!4226 = !DILocation(line: 1578, column: 9, scope: !4227, atomGroup: 2, atomRank: 2)
!4227 = distinct !DILexicalBlock(scope: !2944, file: !44, line: 1578, column: 9)
!4228 = !DILocation(line: 1598, column: 10, scope: !2944, atomGroup: 20, atomRank: 1)
!4229 = !DILocation(line: 1599, column: 5, scope: !2944)
!4230 = !DILocation(line: 1599, column: 10, scope: !2944, atomGroup: 21, atomRank: 1)
!4231 = !DILocation(line: 1600, column: 7, scope: !2944, atomGroup: 22, atomRank: 2)
!4232 = !DILocation(line: 1601, column: 30, scope: !2944, atomGroup: 23, atomRank: 2)
!4233 = !DILocation(line: 1601, column: 10, scope: !2944, atomGroup: 23, atomRank: 1)
!4234 = !DILocation(line: 1602, column: 5, scope: !2944)
!4235 = !DILocation(line: 1602, column: 10, scope: !2944, atomGroup: 24, atomRank: 1)
!4236 = !DILocation(line: 1603, column: 7, scope: !2944, atomGroup: 25, atomRank: 2)
!4237 = !DILocation(line: 1604, column: 10, scope: !2944, atomGroup: 26, atomRank: 1)
!4238 = !DILocation(line: 1605, column: 5, scope: !2944)
!4239 = !DILocation(line: 1605, column: 10, scope: !2944, atomGroup: 27, atomRank: 1)
!4240 = !DILocation(line: 1606, column: 7, scope: !2944, atomGroup: 28, atomRank: 2)
!4241 = !DILocation(line: 1607, column: 10, scope: !2944, atomGroup: 29, atomRank: 1)
!4242 = !DILocation(line: 1608, column: 5, scope: !2944)
!4243 = !DILocation(line: 1608, column: 10, scope: !2944, atomGroup: 30, atomRank: 1)
!4244 = !DILocation(line: 1609, column: 7, scope: !2944, atomGroup: 31, atomRank: 2)
!4245 = !DILocation(line: 1610, column: 10, scope: !2944, atomGroup: 32, atomRank: 1)
!4246 = !DILocation(line: 1611, column: 5, scope: !2944)
!4247 = !DILocation(line: 1611, column: 10, scope: !2944, atomGroup: 33, atomRank: 1)
!4248 = !DILocation(line: 1612, column: 7, scope: !2944, atomGroup: 34, atomRank: 2)
!4249 = !DILocation(line: 1613, column: 10, scope: !2944, atomGroup: 35, atomRank: 1)
!4250 = !DILocation(line: 1614, column: 5, scope: !2944)
!4251 = !DILocation(line: 1614, column: 10, scope: !2944, atomGroup: 36, atomRank: 1)
!4252 = !DILocation(line: 1615, column: 7, scope: !2944, atomGroup: 37, atomRank: 2)
!4253 = !DILocation(line: 1616, column: 10, scope: !2944, atomGroup: 38, atomRank: 1)
!4254 = !DILocation(line: 1617, column: 5, scope: !2944)
!4255 = !DILocation(line: 1617, column: 10, scope: !2944, atomGroup: 39, atomRank: 1)
!4256 = !DILocation(line: 1618, column: 7, scope: !2944, atomGroup: 40, atomRank: 2)
!4257 = !DILocation(line: 1619, column: 10, scope: !2944, atomGroup: 41, atomRank: 1)
!4258 = !DILocation(line: 1620, column: 5, scope: !2944)
!4259 = !DILocation(line: 1620, column: 10, scope: !2944, atomGroup: 42, atomRank: 1)
!4260 = !DILocation(line: 1621, column: 7, scope: !2944, atomGroup: 43, atomRank: 2)
!4261 = !DILocation(line: 1622, column: 10, scope: !2944, atomGroup: 44, atomRank: 1)
!4262 = !DILocation(line: 1623, column: 5, scope: !2944)
!4263 = !DILocation(line: 1623, column: 10, scope: !2944, atomGroup: 45, atomRank: 1)
!4264 = !DILocation(line: 1624, column: 7, scope: !2944, atomGroup: 46, atomRank: 2)
!4265 = !DILocation(line: 1625, column: 10, scope: !2944, atomGroup: 47, atomRank: 1)
!4266 = !DILocation(line: 1626, column: 5, scope: !2944)
!4267 = !DILocation(line: 1626, column: 10, scope: !2944, atomGroup: 48, atomRank: 1)
!4268 = !DILocation(line: 1627, column: 7, scope: !2944, atomGroup: 49, atomRank: 2)
!4269 = !DILocation(line: 1628, column: 19, scope: !2944)
!4270 = !DILocation(line: 1628, column: 25, scope: !2944)
!4271 = !DILocation(line: 1628, column: 12, scope: !2944)
!4272 = !DILocation(line: 1628, column: 12, scope: !2944, atomGroup: 50, atomRank: 3)
!4273 = !DILocation(line: 1628, column: 10, scope: !2944, atomGroup: 50, atomRank: 1)
!4274 = !DILocation(line: 1629, column: 5, scope: !2944)
!4275 = !DILocation(line: 1629, column: 10, scope: !2944, atomGroup: 51, atomRank: 1)
!4276 = !DILocation(line: 1630, column: 7, scope: !2944, atomGroup: 52, atomRank: 2)
!4277 = !DILocation(line: 1631, column: 10, scope: !2944, atomGroup: 53, atomRank: 1)
!4278 = !DILocation(line: 1632, column: 5, scope: !2944)
!4279 = !DILocation(line: 1632, column: 10, scope: !2944, atomGroup: 54, atomRank: 1)
!4280 = !DILocation(line: 1633, column: 7, scope: !2944, atomGroup: 55, atomRank: 2)
!4281 = !DILocation(line: 1634, column: 10, scope: !2944, atomGroup: 56, atomRank: 1)
!4282 = !DILocation(line: 1635, column: 5, scope: !2944)
!4283 = !DILocation(line: 1635, column: 10, scope: !2944, atomGroup: 57, atomRank: 1)
!4284 = !DILocation(line: 1636, column: 7, scope: !2944, atomGroup: 58, atomRank: 2)
!4285 = !DILocation(line: 1637, column: 19, scope: !2944)
!4286 = !DILocation(line: 1637, column: 5, scope: !2944)
!4287 = !DILocation(line: 1638, column: 1, scope: !2944, atomGroup: 59, atomRank: 1)
!4288 = !DISubprogram(name: "Vec3_Scale", scope: !44, file: !44, line: 31, type: !4289, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4289 = !DISubroutineType(types: !4290)
!4290 = !{null, !634, !634, !30}
!4291 = !DISubprogram(name: "Vec4_Sub", scope: !44, file: !44, line: 28, type: !1421, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4292 = !DISubprogram(name: "Vec3_Dot", scope: !44, file: !44, line: 32, type: !1429, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4293 = !DISubprogram(name: "Vec3_DistSq", scope: !44, file: !44, line: 38, type: !1429, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4294 = !DISubprogram(name: "ClipVtx_Set", scope: !44, file: !44, line: 43, type: !4295, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4295 = !DISubroutineType(types: !4296)
!4296 = !{null, !4297, !4216, !4216, !4216}
!4297 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !94, size: 64)
!4298 = !DISubprogram(name: "Mathf_Sin", scope: !44, file: !44, line: 23, type: !4299, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4299 = !DISubroutineType(types: !4300)
!4300 = !{!30, !30}
!4301 = distinct !DISubprogram(name: "EftSurf_DrawReflectTriClipped", scope: !44, file: !44, line: 1784, type: !4302, scopeLine: 1784, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4305, keyInstructions: true)
!4302 = !DISubroutineType(types: !4303)
!4303 = !{null, !4297, !4304, !634}
!4304 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !75, size: 64)
!4305 = !{!4306, !4307, !4308, !4309, !4313, !4316, !4318, !4319, !4320}
!4306 = !DILocalVariable(name: "tri", arg: 1, scope: !4301, file: !44, line: 1784, type: !4297)
!4307 = !DILocalVariable(name: "tex", arg: 2, scope: !4301, file: !44, line: 1784, type: !4304)
!4308 = !DILocalVariable(name: "fog", arg: 3, scope: !4301, file: !44, line: 1784, type: !634)
!4309 = !DILocalVariable(name: "portPoly", scope: !4301, file: !44, line: 1789, type: !4310)
!4310 = !DICompositeType(tag: DW_TAG_array_type, baseType: !94, size: 6144, elements: !4311)
!4311 = !{!4312}
!4312 = !DISubrange(count: 16)
!4313 = !DILocalVariable(name: "xyz", scope: !4301, file: !44, line: 1793, type: !4314)
!4314 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 1152, elements: !4315)
!4315 = !{!2846, !101}
!4316 = !DILocalVariable(name: "st", scope: !4301, file: !44, line: 1794, type: !4317)
!4317 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 1152, elements: !2845)
!4318 = !DILocalVariable(name: "plane", scope: !4301, file: !44, line: 1795, type: !41)
!4319 = !DILocalVariable(name: "count", scope: !4301, file: !44, line: 1796, type: !37)
!4320 = !DILocalVariable(name: "i", scope: !4301, file: !44, line: 1797, type: !37)
!4321 = distinct !DIAssignID()
!4322 = !DILocation(line: 0, scope: !4301)
!4323 = distinct !DIAssignID()
!4324 = distinct !DIAssignID()
!4325 = !DILocation(line: 1789, column: 5, scope: !4301)
!4326 = !DILocation(line: 1790, column: 5, scope: !4301, atomGroup: 1, atomRank: 1)
!4327 = distinct !DIAssignID()
!4328 = !DILocation(line: 1793, column: 5, scope: !4301)
!4329 = !DILocation(line: 1794, column: 5, scope: !4301)
!4330 = !DILocation(line: 1795, column: 35, scope: !4301)
!4331 = !DILocation(line: 1795, column: 49, scope: !4301)
!4332 = !DILocation(line: 1795, column: 49, scope: !4301, atomGroup: 3, atomRank: 2)
!4333 = !DILocation(line: 1800, column: 41, scope: !4334)
!4334 = distinct !DILexicalBlock(scope: !4335, file: !44, line: 1799, column: 30)
!4335 = distinct !DILexicalBlock(scope: !4301, file: !44, line: 1799, column: 5)
!4336 = !DILocation(line: 1800, column: 17, scope: !4334, atomGroup: 8, atomRank: 2)
!4337 = !DILocation(line: 1801, column: 14, scope: !4334, atomGroup: 9, atomRank: 2)
!4338 = !DILocation(line: 1800, column: 17, scope: !4334, atomGroup: 133, atomRank: 2)
!4339 = !DILocation(line: 1801, column: 14, scope: !4334, atomGroup: 134, atomRank: 2)
!4340 = !DILocation(line: 1800, column: 17, scope: !4334, atomGroup: 138, atomRank: 2)
!4341 = !DILocation(line: 1801, column: 14, scope: !4334, atomGroup: 139, atomRank: 2)
!4342 = !DILocation(line: 1800, column: 17, scope: !4334, atomGroup: 143, atomRank: 2)
!4343 = !DILocation(line: 1801, column: 14, scope: !4334, atomGroup: 144, atomRank: 2)
!4344 = !DILocation(line: 1800, column: 17, scope: !4334, atomGroup: 148, atomRank: 2)
!4345 = !DILocation(line: 1803, column: 15, scope: !4346, atomGroup: 12, atomRank: 2)
!4346 = distinct !DILexicalBlock(scope: !4301, file: !44, line: 1803, column: 9)
!4347 = !DILocation(line: 1803, column: 15, scope: !4346, atomGroup: 12, atomRank: 1)
!4348 = !DILocation(line: 1804, column: 29, scope: !4349)
!4349 = distinct !DILexicalBlock(scope: !4346, file: !44, line: 1803, column: 21)
!4350 = !DILocation(line: 1804, column: 9, scope: !4349)
!4351 = !DILocation(line: 1805, column: 23, scope: !4352, atomGroup: 131, atomRank: 1)
!4352 = distinct !DILexicalBlock(scope: !4349, file: !44, line: 1805, column: 9)
!4353 = !DILocation(line: 1805, column: 9, scope: !4349, atomGroup: 132, atomRank: 1)
!4354 = !DILocation(line: 1805, column: 23, scope: !4352, atomGroup: 14, atomRank: 1)
!4355 = !DILocation(line: 1806, column: 49, scope: !4356)
!4356 = distinct !DILexicalBlock(scope: !4352, file: !44, line: 1805, column: 37)
!4357 = !DILocation(line: 1806, column: 43, scope: !4356)
!4358 = !DILocation(line: 1806, column: 55, scope: !4356)
!4359 = !DILocation(line: 1806, column: 125, scope: !4356)
!4360 = !DILocation(line: 1806, column: 136, scope: !4356)
!4361 = !DILocation(line: 1807, column: 59, scope: !4356)
!4362 = !DILocation(line: 1807, column: 66, scope: !4356)
!4363 = !DILocation(line: 1807, column: 82, scope: !4356)
!4364 = !DILocation(line: 1807, column: 94, scope: !4356)
!4365 = !DILocation(line: 1806, column: 13, scope: !4356)
!4366 = !DILocation(line: 1805, column: 33, scope: !4352, atomGroup: 16, atomRank: 2)
!4367 = !DILocation(line: 1805, column: 9, scope: !4349, atomGroup: 15, atomRank: 1)
!4368 = distinct !{!4368, !4369, !4370}
!4369 = !DILocation(line: 1805, column: 9, scope: !4349)
!4370 = !DILocation(line: 1808, column: 9, scope: !4349)
!4371 = !DILocation(line: 1810, column: 1, scope: !4301)
!4372 = !DILocation(line: 1810, column: 1, scope: !4301, atomGroup: 18, atomRank: 1)
!4373 = distinct !DISubprogram(name: "EftSurf_DrawReflectTri", scope: !44, file: !44, line: 1771, type: !4302, scopeLine: 1771, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4374, keyInstructions: true)
!4374 = !{!4375, !4376, !4377, !4378, !4381}
!4375 = !DILocalVariable(name: "tri", arg: 1, scope: !4373, file: !44, line: 1771, type: !4297)
!4376 = !DILocalVariable(name: "tex", arg: 2, scope: !4373, file: !44, line: 1771, type: !4304)
!4377 = !DILocalVariable(name: "fog", arg: 3, scope: !4373, file: !44, line: 1771, type: !634)
!4378 = !DILocalVariable(name: "xyz", scope: !4373, file: !44, line: 1772, type: !4379)
!4379 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 384, elements: !4380)
!4380 = !{!105, !101}
!4381 = !DILocalVariable(name: "st", scope: !4373, file: !44, line: 1773, type: !4382)
!4382 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 384, elements: !104)
!4383 = distinct !DIAssignID()
!4384 = !DILocation(line: 0, scope: !4373)
!4385 = distinct !DIAssignID()
!4386 = !DILocation(line: 1772, column: 5, scope: !4373)
!4387 = !DILocation(line: 1773, column: 5, scope: !4373)
!4388 = !DILocation(line: 1775, column: 25, scope: !4373)
!4389 = !DILocation(line: 1775, column: 5, scope: !4373)
!4390 = !DILocalVariable(name: "xyz", arg: 1, scope: !4391, file: !44, line: 1688, type: !685)
!4391 = distinct !DISubprogram(name: "EftSurf_IsOffScreen", scope: !44, file: !44, line: 1688, type: !4392, scopeLine: 1688, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4394, keyInstructions: true)
!4392 = !DISubroutineType(types: !4393)
!4393 = !{!37, !685}
!4394 = !{!4390, !4395, !4396, !4397, !4398}
!4395 = !DILocalVariable(name: "xMin", scope: !4391, file: !44, line: 1689, type: !37)
!4396 = !DILocalVariable(name: "xMax", scope: !4391, file: !44, line: 1690, type: !37)
!4397 = !DILocalVariable(name: "yMax", scope: !4391, file: !44, line: 1691, type: !37)
!4398 = !DILocalVariable(name: "yMin", scope: !4391, file: !44, line: 1692, type: !37)
!4399 = !DILocation(line: 0, scope: !4391, inlinedAt: !4400)
!4400 = distinct !DILocation(line: 1776, column: 9, scope: !4401)
!4401 = distinct !DILexicalBlock(scope: !4373, file: !44, line: 1776, column: 9)
!4402 = !DILocation(line: 1694, column: 10, scope: !4403, inlinedAt: !4400)
!4403 = distinct !DILexicalBlock(scope: !4391, file: !44, line: 1694, column: 9)
!4404 = !DILocation(line: 1694, column: 10, scope: !4403, inlinedAt: !4400, atomGroup: 5, atomRank: 2)
!4405 = !DILocation(line: 1694, column: 9, scope: !4403, inlinedAt: !4400, atomGroup: 5, atomRank: 1)
!4406 = !DILocation(line: 1695, column: 14, scope: !4407, inlinedAt: !4400)
!4407 = distinct !DILexicalBlock(scope: !4408, file: !44, line: 1695, column: 13)
!4408 = distinct !DILexicalBlock(scope: !4403, file: !44, line: 1694, column: 35)
!4409 = !DILocation(line: 1695, column: 14, scope: !4407, inlinedAt: !4400, atomGroup: 6, atomRank: 2)
!4410 = !DILocation(line: 1701, column: 9, scope: !4411, inlinedAt: !4400)
!4411 = distinct !DILexicalBlock(scope: !4391, file: !44, line: 1701, column: 9)
!4412 = !DILocation(line: 1701, column: 16, scope: !4411, inlinedAt: !4400, atomGroup: 9, atomRank: 2)
!4413 = !DILocation(line: 1701, column: 16, scope: !4411, inlinedAt: !4400, atomGroup: 9, atomRank: 1)
!4414 = !DILocation(line: 1704, column: 9, scope: !4415, inlinedAt: !4400)
!4415 = distinct !DILexicalBlock(scope: !4391, file: !44, line: 1704, column: 9)
!4416 = !DILocation(line: 1704, column: 16, scope: !4415, inlinedAt: !4400, atomGroup: 11, atomRank: 2)
!4417 = !DILocation(line: 1704, column: 16, scope: !4415, inlinedAt: !4400, atomGroup: 11, atomRank: 1)
!4418 = !DILocation(line: 1710, column: 9, scope: !4419, inlinedAt: !4400)
!4419 = distinct !DILexicalBlock(scope: !4391, file: !44, line: 1710, column: 9)
!4420 = !DILocation(line: 1710, column: 16, scope: !4419, inlinedAt: !4400, atomGroup: 15, atomRank: 1)
!4421 = !DILocation(line: 1776, column: 60, scope: !4401)
!4422 = !DILocation(line: 0, scope: !4391, inlinedAt: !4423)
!4423 = distinct !DILocation(line: 1776, column: 40, scope: !4401)
!4424 = !DILocation(line: 1694, column: 10, scope: !4403, inlinedAt: !4423)
!4425 = !DILocation(line: 1694, column: 10, scope: !4403, inlinedAt: !4423, atomGroup: 5, atomRank: 2)
!4426 = !DILocation(line: 1694, column: 9, scope: !4403, inlinedAt: !4423, atomGroup: 5, atomRank: 1)
!4427 = !DILocation(line: 1695, column: 14, scope: !4407, inlinedAt: !4423)
!4428 = !DILocation(line: 1695, column: 14, scope: !4407, inlinedAt: !4423, atomGroup: 6, atomRank: 2)
!4429 = !DILocation(line: 1701, column: 9, scope: !4411, inlinedAt: !4423)
!4430 = !DILocation(line: 1701, column: 16, scope: !4411, inlinedAt: !4423, atomGroup: 9, atomRank: 2)
!4431 = !DILocation(line: 1701, column: 16, scope: !4411, inlinedAt: !4423, atomGroup: 9, atomRank: 1)
!4432 = !DILocation(line: 1704, column: 9, scope: !4415, inlinedAt: !4423)
!4433 = !DILocation(line: 1704, column: 16, scope: !4415, inlinedAt: !4423, atomGroup: 11, atomRank: 2)
!4434 = !DILocation(line: 1704, column: 16, scope: !4415, inlinedAt: !4423, atomGroup: 11, atomRank: 1)
!4435 = !DILocation(line: 1710, column: 9, scope: !4419, inlinedAt: !4423)
!4436 = !DILocation(line: 1710, column: 16, scope: !4419, inlinedAt: !4423, atomGroup: 15, atomRank: 1)
!4437 = !DILocation(line: 1776, column: 91, scope: !4401)
!4438 = !DILocation(line: 0, scope: !4391, inlinedAt: !4439)
!4439 = distinct !DILocation(line: 1776, column: 71, scope: !4401)
!4440 = !DILocation(line: 1694, column: 10, scope: !4403, inlinedAt: !4439)
!4441 = !DILocation(line: 1694, column: 10, scope: !4403, inlinedAt: !4439, atomGroup: 5, atomRank: 2)
!4442 = !DILocation(line: 1694, column: 9, scope: !4403, inlinedAt: !4439, atomGroup: 5, atomRank: 1)
!4443 = !DILocation(line: 1695, column: 14, scope: !4407, inlinedAt: !4439)
!4444 = !DILocation(line: 1695, column: 14, scope: !4407, inlinedAt: !4439, atomGroup: 6, atomRank: 2)
!4445 = !DILocation(line: 1701, column: 9, scope: !4411, inlinedAt: !4439)
!4446 = !DILocation(line: 1701, column: 16, scope: !4411, inlinedAt: !4439, atomGroup: 9, atomRank: 2)
!4447 = !DILocation(line: 1701, column: 16, scope: !4411, inlinedAt: !4439, atomGroup: 9, atomRank: 1)
!4448 = !DILocation(line: 1704, column: 9, scope: !4415, inlinedAt: !4439)
!4449 = !DILocation(line: 1704, column: 16, scope: !4415, inlinedAt: !4439, atomGroup: 11, atomRank: 2)
!4450 = !DILocation(line: 1704, column: 16, scope: !4415, inlinedAt: !4439, atomGroup: 11, atomRank: 1)
!4451 = !DILocation(line: 1710, column: 9, scope: !4419, inlinedAt: !4439)
!4452 = !DILocation(line: 1710, column: 16, scope: !4419, inlinedAt: !4439, atomGroup: 15, atomRank: 1)
!4453 = !DILocation(line: 1779, column: 35, scope: !4373)
!4454 = !DILocation(line: 1779, column: 43, scope: !4373)
!4455 = !DILocation(line: 1779, column: 82, scope: !4373)
!4456 = !DILocation(line: 1779, column: 120, scope: !4373)
!4457 = !DILocation(line: 1779, column: 158, scope: !4373)
!4458 = !DILocation(line: 1779, column: 174, scope: !4373)
!4459 = !DILocation(line: 1780, column: 28, scope: !4373)
!4460 = !DILocation(line: 1779, column: 5, scope: !4373)
!4461 = !DILocation(line: 1781, column: 1, scope: !4373)
!4462 = !DILocation(line: 1781, column: 1, scope: !4373, atomGroup: 5, atomRank: 1)
!4463 = distinct !DISubprogram(name: "EftSurf_DrawTriClipped", scope: !44, file: !44, line: 1733, type: !4464, scopeLine: 1733, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4466, keyInstructions: true)
!4464 = !DISubroutineType(types: !4465)
!4465 = !{null, !4297, !75}
!4466 = !{!4467, !4468, !4469, !4470, !4479, !4480, !4481, !4482}
!4467 = !DILocalVariable(name: "tri", arg: 1, scope: !4463, file: !44, line: 1733, type: !4297)
!4468 = !DILocalVariable(name: "tex0", arg: 2, scope: !4463, file: !44, line: 1733, type: !75)
!4469 = !DILocalVariable(name: "portPoly", scope: !4463, file: !44, line: 1738, type: !4310)
!4470 = !DILocalVariable(name: "xyz", scope: !4463, file: !44, line: 1742, type: !4471)
!4471 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4472, size: 1152, elements: !2845)
!4472 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftScreenPos", file: !5, line: 245, baseType: !4473)
!4473 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftScreenPos", file: !5, line: 240, size: 128, elements: !4474)
!4474 = !{!4475, !4476, !4477, !4478}
!4475 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !4473, file: !5, line: 241, baseType: !37, size: 32)
!4476 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !4473, file: !5, line: 242, baseType: !37, size: 32, offset: 32)
!4477 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !4473, file: !5, line: 243, baseType: !37, size: 32, offset: 64)
!4478 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !4473, file: !5, line: 244, baseType: !37, size: 32, offset: 96)
!4479 = !DILocalVariable(name: "st", scope: !4463, file: !44, line: 1743, type: !4317)
!4480 = !DILocalVariable(name: "plane", scope: !4463, file: !44, line: 1744, type: !41)
!4481 = !DILocalVariable(name: "count", scope: !4463, file: !44, line: 1745, type: !37)
!4482 = !DILocalVariable(name: "i", scope: !4463, file: !44, line: 1746, type: !37)
!4483 = distinct !DIAssignID()
!4484 = !DILocation(line: 0, scope: !4463)
!4485 = distinct !DIAssignID()
!4486 = distinct !DIAssignID()
!4487 = !DILocation(line: 1738, column: 5, scope: !4463)
!4488 = !DILocation(line: 1739, column: 5, scope: !4463, atomGroup: 1, atomRank: 1)
!4489 = distinct !DIAssignID()
!4490 = !DILocation(line: 1742, column: 5, scope: !4463)
!4491 = !DILocation(line: 1743, column: 5, scope: !4463)
!4492 = !DILocation(line: 1744, column: 35, scope: !4463)
!4493 = !DILocation(line: 1744, column: 49, scope: !4463)
!4494 = !DILocation(line: 1744, column: 49, scope: !4463, atomGroup: 3, atomRank: 2)
!4495 = !DILocation(line: 1749, column: 41, scope: !4496)
!4496 = distinct !DILexicalBlock(scope: !4497, file: !44, line: 1748, column: 30)
!4497 = distinct !DILexicalBlock(scope: !4463, file: !44, line: 1748, column: 5)
!4498 = !DILocation(line: 1749, column: 17, scope: !4496, atomGroup: 8, atomRank: 2)
!4499 = !DILocation(line: 1750, column: 14, scope: !4496, atomGroup: 9, atomRank: 2)
!4500 = !DILocation(line: 1749, column: 17, scope: !4496, atomGroup: 160, atomRank: 2)
!4501 = !DILocation(line: 1750, column: 14, scope: !4496, atomGroup: 161, atomRank: 2)
!4502 = !DILocation(line: 1749, column: 17, scope: !4496, atomGroup: 165, atomRank: 2)
!4503 = !DILocation(line: 1750, column: 14, scope: !4496, atomGroup: 166, atomRank: 2)
!4504 = !DILocation(line: 1749, column: 17, scope: !4496, atomGroup: 170, atomRank: 2)
!4505 = !DILocation(line: 1750, column: 14, scope: !4496, atomGroup: 171, atomRank: 2)
!4506 = !DILocation(line: 1749, column: 17, scope: !4496, atomGroup: 175, atomRank: 2)
!4507 = !DILocation(line: 1752, column: 15, scope: !4508, atomGroup: 12, atomRank: 2)
!4508 = distinct !DILexicalBlock(scope: !4463, file: !44, line: 1752, column: 9)
!4509 = !DILocation(line: 1752, column: 15, scope: !4508, atomGroup: 12, atomRank: 1)
!4510 = !DILocation(line: 1753, column: 29, scope: !4511)
!4511 = distinct !DILexicalBlock(scope: !4508, file: !44, line: 1752, column: 21)
!4512 = !DILocation(line: 1753, column: 9, scope: !4511)
!4513 = !DILocation(line: 1754, column: 23, scope: !4514, atomGroup: 158, atomRank: 1)
!4514 = distinct !DILexicalBlock(scope: !4511, file: !44, line: 1754, column: 9)
!4515 = !DILocation(line: 1754, column: 9, scope: !4511, atomGroup: 159, atomRank: 1)
!4516 = !DILocation(line: 1754, column: 23, scope: !4514, atomGroup: 14, atomRank: 1)
!4517 = !DILocation(line: 1755, column: 24, scope: !4518)
!4518 = distinct !DILexicalBlock(scope: !4519, file: !44, line: 1755, column: 17)
!4519 = distinct !DILexicalBlock(scope: !4514, file: !44, line: 1754, column: 37)
!4520 = !DILocation(line: 1755, column: 26, scope: !4518, atomGroup: 16, atomRank: 2)
!4521 = !DILocation(line: 1755, column: 26, scope: !4518, atomGroup: 16, atomRank: 1)
!4522 = !DILocation(line: 1756, column: 26, scope: !4523, atomGroup: 17, atomRank: 1)
!4523 = distinct !DILexicalBlock(scope: !4518, file: !44, line: 1755, column: 38)
!4524 = distinct !DIAssignID()
!4525 = !DILocation(line: 1757, column: 13, scope: !4523)
!4526 = !DILocation(line: 1758, column: 23, scope: !4527)
!4527 = distinct !DILexicalBlock(scope: !4519, file: !44, line: 1758, column: 17)
!4528 = !DILocation(line: 1758, column: 17, scope: !4527)
!4529 = !DILocation(line: 1758, column: 28, scope: !4527)
!4530 = !DILocation(line: 1758, column: 30, scope: !4527, atomGroup: 18, atomRank: 2)
!4531 = !DILocation(line: 1758, column: 30, scope: !4527, atomGroup: 18, atomRank: 1)
!4532 = !DILocation(line: 1759, column: 30, scope: !4533, atomGroup: 19, atomRank: 1)
!4533 = distinct !DILexicalBlock(scope: !4527, file: !44, line: 1758, column: 42)
!4534 = !DILocation(line: 1760, column: 13, scope: !4533)
!4535 = !DILocation(line: 1761, column: 17, scope: !4536)
!4536 = distinct !DILexicalBlock(scope: !4519, file: !44, line: 1761, column: 17)
!4537 = !DILocation(line: 1761, column: 24, scope: !4536)
!4538 = !DILocation(line: 1761, column: 26, scope: !4536, atomGroup: 20, atomRank: 2)
!4539 = !DILocation(line: 1761, column: 26, scope: !4536, atomGroup: 20, atomRank: 1)
!4540 = !DILocation(line: 1762, column: 26, scope: !4541, atomGroup: 21, atomRank: 1)
!4541 = distinct !DILexicalBlock(scope: !4536, file: !44, line: 1761, column: 38)
!4542 = !DILocation(line: 1763, column: 13, scope: !4541)
!4543 = !DILocation(line: 1764, column: 74, scope: !4519)
!4544 = !DILocation(line: 1764, column: 86, scope: !4519)
!4545 = !DILocation(line: 1765, column: 52, scope: !4519)
!4546 = !DILocation(line: 1765, column: 63, scope: !4519)
!4547 = !DILocation(line: 1765, column: 94, scope: !4519)
!4548 = !DILocation(line: 1765, column: 101, scope: !4519)
!4549 = !DILocation(line: 1764, column: 13, scope: !4519)
!4550 = !DILocation(line: 1754, column: 33, scope: !4514, atomGroup: 22, atomRank: 2)
!4551 = !DILocation(line: 1754, column: 9, scope: !4511, atomGroup: 15, atomRank: 1)
!4552 = distinct !{!4552, !4553, !4554}
!4553 = !DILocation(line: 1754, column: 9, scope: !4511)
!4554 = !DILocation(line: 1766, column: 9, scope: !4511)
!4555 = !DILocation(line: 1768, column: 1, scope: !4463)
!4556 = !DILocation(line: 1768, column: 1, scope: !4463, atomGroup: 24, atomRank: 1)
!4557 = distinct !DISubprogram(name: "EftSurf_DrawTri", scope: !44, file: !44, line: 1720, type: !4464, scopeLine: 1720, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4558, keyInstructions: true)
!4558 = !{!4559, !4560, !4561, !4562}
!4559 = !DILocalVariable(name: "tri", arg: 1, scope: !4557, file: !44, line: 1720, type: !4297)
!4560 = !DILocalVariable(name: "tex0", arg: 2, scope: !4557, file: !44, line: 1720, type: !75)
!4561 = !DILocalVariable(name: "xyz", scope: !4557, file: !44, line: 1721, type: !4379)
!4562 = !DILocalVariable(name: "st", scope: !4557, file: !44, line: 1722, type: !4382)
!4563 = distinct !DIAssignID()
!4564 = !DILocation(line: 0, scope: !4557)
!4565 = distinct !DIAssignID()
!4566 = !DILocation(line: 1721, column: 5, scope: !4557)
!4567 = !DILocation(line: 1722, column: 5, scope: !4557)
!4568 = !DILocation(line: 1724, column: 25, scope: !4557)
!4569 = !DILocation(line: 1724, column: 5, scope: !4557)
!4570 = !DILocation(line: 0, scope: !4391, inlinedAt: !4571)
!4571 = distinct !DILocation(line: 1725, column: 9, scope: !4572)
!4572 = distinct !DILexicalBlock(scope: !4557, file: !44, line: 1725, column: 9)
!4573 = !DILocation(line: 1694, column: 10, scope: !4403, inlinedAt: !4571)
!4574 = !DILocation(line: 1694, column: 10, scope: !4403, inlinedAt: !4571, atomGroup: 5, atomRank: 2)
!4575 = !DILocation(line: 1694, column: 9, scope: !4403, inlinedAt: !4571, atomGroup: 5, atomRank: 1)
!4576 = !DILocation(line: 1695, column: 14, scope: !4407, inlinedAt: !4571)
!4577 = !DILocation(line: 1695, column: 14, scope: !4407, inlinedAt: !4571, atomGroup: 6, atomRank: 2)
!4578 = !DILocation(line: 1701, column: 9, scope: !4411, inlinedAt: !4571)
!4579 = !DILocation(line: 1701, column: 16, scope: !4411, inlinedAt: !4571, atomGroup: 9, atomRank: 2)
!4580 = !DILocation(line: 1701, column: 16, scope: !4411, inlinedAt: !4571, atomGroup: 9, atomRank: 1)
!4581 = !DILocation(line: 1704, column: 9, scope: !4415, inlinedAt: !4571)
!4582 = !DILocation(line: 1704, column: 16, scope: !4415, inlinedAt: !4571, atomGroup: 11, atomRank: 2)
!4583 = !DILocation(line: 1704, column: 16, scope: !4415, inlinedAt: !4571, atomGroup: 11, atomRank: 1)
!4584 = !DILocation(line: 1710, column: 9, scope: !4419, inlinedAt: !4571)
!4585 = !DILocation(line: 1710, column: 16, scope: !4419, inlinedAt: !4571, atomGroup: 15, atomRank: 1)
!4586 = !DILocation(line: 1725, column: 60, scope: !4572)
!4587 = !DILocation(line: 0, scope: !4391, inlinedAt: !4588)
!4588 = distinct !DILocation(line: 1725, column: 40, scope: !4572)
!4589 = !DILocation(line: 1694, column: 10, scope: !4403, inlinedAt: !4588)
!4590 = !DILocation(line: 1694, column: 10, scope: !4403, inlinedAt: !4588, atomGroup: 5, atomRank: 2)
!4591 = !DILocation(line: 1694, column: 9, scope: !4403, inlinedAt: !4588, atomGroup: 5, atomRank: 1)
!4592 = !DILocation(line: 1695, column: 14, scope: !4407, inlinedAt: !4588)
!4593 = !DILocation(line: 1695, column: 14, scope: !4407, inlinedAt: !4588, atomGroup: 6, atomRank: 2)
!4594 = !DILocation(line: 1701, column: 9, scope: !4411, inlinedAt: !4588)
!4595 = !DILocation(line: 1701, column: 16, scope: !4411, inlinedAt: !4588, atomGroup: 9, atomRank: 2)
!4596 = !DILocation(line: 1701, column: 16, scope: !4411, inlinedAt: !4588, atomGroup: 9, atomRank: 1)
!4597 = !DILocation(line: 1704, column: 9, scope: !4415, inlinedAt: !4588)
!4598 = !DILocation(line: 1704, column: 16, scope: !4415, inlinedAt: !4588, atomGroup: 11, atomRank: 2)
!4599 = !DILocation(line: 1704, column: 16, scope: !4415, inlinedAt: !4588, atomGroup: 11, atomRank: 1)
!4600 = !DILocation(line: 1710, column: 9, scope: !4419, inlinedAt: !4588)
!4601 = !DILocation(line: 1710, column: 16, scope: !4419, inlinedAt: !4588, atomGroup: 15, atomRank: 1)
!4602 = !DILocation(line: 1725, column: 91, scope: !4572)
!4603 = !DILocation(line: 0, scope: !4391, inlinedAt: !4604)
!4604 = distinct !DILocation(line: 1725, column: 71, scope: !4572)
!4605 = !DILocation(line: 1694, column: 10, scope: !4403, inlinedAt: !4604)
!4606 = !DILocation(line: 1694, column: 10, scope: !4403, inlinedAt: !4604, atomGroup: 5, atomRank: 2)
!4607 = !DILocation(line: 1694, column: 9, scope: !4403, inlinedAt: !4604, atomGroup: 5, atomRank: 1)
!4608 = !DILocation(line: 1695, column: 14, scope: !4407, inlinedAt: !4604)
!4609 = !DILocation(line: 1695, column: 14, scope: !4407, inlinedAt: !4604, atomGroup: 6, atomRank: 2)
!4610 = !DILocation(line: 1701, column: 9, scope: !4411, inlinedAt: !4604)
!4611 = !DILocation(line: 1701, column: 16, scope: !4411, inlinedAt: !4604, atomGroup: 9, atomRank: 2)
!4612 = !DILocation(line: 1701, column: 16, scope: !4411, inlinedAt: !4604, atomGroup: 9, atomRank: 1)
!4613 = !DILocation(line: 1704, column: 9, scope: !4415, inlinedAt: !4604)
!4614 = !DILocation(line: 1704, column: 16, scope: !4415, inlinedAt: !4604, atomGroup: 11, atomRank: 2)
!4615 = !DILocation(line: 1704, column: 16, scope: !4415, inlinedAt: !4604, atomGroup: 11, atomRank: 1)
!4616 = !DILocation(line: 1710, column: 9, scope: !4419, inlinedAt: !4604)
!4617 = !DILocation(line: 1710, column: 16, scope: !4419, inlinedAt: !4604, atomGroup: 15, atomRank: 1)
!4618 = !DILocation(line: 1728, column: 28, scope: !4557)
!4619 = !DILocation(line: 1728, column: 36, scope: !4557)
!4620 = !DILocation(line: 1728, column: 53, scope: !4557)
!4621 = !DILocation(line: 1728, column: 61, scope: !4557)
!4622 = !DILocation(line: 1728, column: 99, scope: !4557)
!4623 = !DILocation(line: 1728, column: 137, scope: !4557)
!4624 = !DILocation(line: 1728, column: 175, scope: !4557)
!4625 = !DILocation(line: 1728, column: 5, scope: !4557)
!4626 = !DILocation(line: 1730, column: 1, scope: !4557)
!4627 = !DILocation(line: 1730, column: 1, scope: !4557, atomGroup: 5, atomRank: 1)
!4628 = !DISubprogram(name: "EftSurf_DrawPolyOtClipped", scope: !44, file: !44, line: 114, type: !4629, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4629 = !DISubroutineType(types: !4630)
!4630 = !{null, !4297, !37, !4304, !634, !37}
!4631 = distinct !DISubprogram(name: "EftSurf_DrawTriOtClipped", scope: !44, file: !44, line: 1928, type: !4632, scopeLine: 1928, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4634, keyInstructions: true)
!4632 = !DISubroutineType(types: !4633)
!4633 = !{null, !4297, !37, !37, !37, !75, !37}
!4634 = !{!4635, !4636, !4637, !4638, !4639, !4640, !4641, !4642, !4643, !4644, !4645, !4646, !4647}
!4635 = !DILocalVariable(name: "tri", arg: 1, scope: !4631, file: !44, line: 1928, type: !4297)
!4636 = !DILocalVariable(name: "layer", arg: 2, scope: !4631, file: !44, line: 1928, type: !37)
!4637 = !DILocalVariable(name: "unused", arg: 3, scope: !4631, file: !44, line: 1928, type: !37)
!4638 = !DILocalVariable(name: "flipZ", arg: 4, scope: !4631, file: !44, line: 1928, type: !37)
!4639 = !DILocalVariable(name: "tex0", arg: 5, scope: !4631, file: !44, line: 1928, type: !75)
!4640 = !DILocalVariable(name: "zBias", arg: 6, scope: !4631, file: !44, line: 1928, type: !37)
!4641 = !DILocalVariable(name: "portPoly", scope: !4631, file: !44, line: 1933, type: !4310)
!4642 = !DILocalVariable(name: "xyz", scope: !4631, file: !44, line: 1937, type: !4471)
!4643 = !DILocalVariable(name: "st", scope: !4631, file: !44, line: 1938, type: !4317)
!4644 = !DILocalVariable(name: "plane", scope: !4631, file: !44, line: 1939, type: !41)
!4645 = !DILocalVariable(name: "count", scope: !4631, file: !44, line: 1940, type: !37)
!4646 = !DILocalVariable(name: "i", scope: !4631, file: !44, line: 1941, type: !37)
!4647 = !DILocalVariable(name: "z", scope: !4648, file: !44, line: 1950, type: !37)
!4648 = distinct !DILexicalBlock(scope: !4649, file: !44, line: 1949, column: 37)
!4649 = distinct !DILexicalBlock(scope: !4650, file: !44, line: 1949, column: 9)
!4650 = distinct !DILexicalBlock(scope: !4651, file: !44, line: 1947, column: 21)
!4651 = distinct !DILexicalBlock(scope: !4631, file: !44, line: 1947, column: 9)
!4652 = distinct !DIAssignID()
!4653 = !DILocation(line: 0, scope: !4631)
!4654 = distinct !DIAssignID()
!4655 = distinct !DIAssignID()
!4656 = !DILocation(line: 1933, column: 5, scope: !4631)
!4657 = !DILocation(line: 1934, column: 5, scope: !4631, atomGroup: 1, atomRank: 1)
!4658 = distinct !DIAssignID()
!4659 = !DILocation(line: 1937, column: 5, scope: !4631)
!4660 = !DILocation(line: 1938, column: 5, scope: !4631)
!4661 = !DILocation(line: 1939, column: 35, scope: !4631)
!4662 = !DILocation(line: 1939, column: 49, scope: !4631)
!4663 = !DILocation(line: 1939, column: 49, scope: !4631, atomGroup: 3, atomRank: 2)
!4664 = !DILocation(line: 1944, column: 41, scope: !4665)
!4665 = distinct !DILexicalBlock(scope: !4666, file: !44, line: 1943, column: 30)
!4666 = distinct !DILexicalBlock(scope: !4631, file: !44, line: 1943, column: 5)
!4667 = !DILocation(line: 1944, column: 17, scope: !4665, atomGroup: 8, atomRank: 2)
!4668 = !DILocation(line: 1945, column: 14, scope: !4665, atomGroup: 9, atomRank: 2)
!4669 = !DILocation(line: 1944, column: 17, scope: !4665, atomGroup: 187, atomRank: 2)
!4670 = !DILocation(line: 1945, column: 14, scope: !4665, atomGroup: 188, atomRank: 2)
!4671 = !DILocation(line: 1944, column: 17, scope: !4665, atomGroup: 192, atomRank: 2)
!4672 = !DILocation(line: 1945, column: 14, scope: !4665, atomGroup: 193, atomRank: 2)
!4673 = !DILocation(line: 1944, column: 17, scope: !4665, atomGroup: 197, atomRank: 2)
!4674 = !DILocation(line: 1945, column: 14, scope: !4665, atomGroup: 198, atomRank: 2)
!4675 = !DILocation(line: 1944, column: 17, scope: !4665, atomGroup: 202, atomRank: 2)
!4676 = !DILocation(line: 1947, column: 15, scope: !4651, atomGroup: 12, atomRank: 2)
!4677 = !DILocation(line: 1947, column: 15, scope: !4651, atomGroup: 12, atomRank: 1)
!4678 = !DILocation(line: 1948, column: 29, scope: !4650)
!4679 = !DILocation(line: 1948, column: 9, scope: !4650)
!4680 = !DILocation(line: 1949, column: 23, scope: !4649, atomGroup: 185, atomRank: 1)
!4681 = !DILocation(line: 1949, column: 9, scope: !4650, atomGroup: 186, atomRank: 1)
!4682 = !DILocation(line: 1949, column: 23, scope: !4649, atomGroup: 14, atomRank: 1)
!4683 = !DILocation(line: 1950, column: 28, scope: !4648)
!4684 = !DILocation(line: 1950, column: 30, scope: !4648, atomGroup: 16, atomRank: 2)
!4685 = !DILocation(line: 0, scope: !4648)
!4686 = !DILocation(line: 1952, column: 17, scope: !4687, atomGroup: 17, atomRank: 1)
!4687 = distinct !DILexicalBlock(scope: !4648, file: !44, line: 1952, column: 17)
!4688 = !DILocation(line: 1955, column: 26, scope: !4689, atomGroup: 19, atomRank: 2)
!4689 = distinct !DILexicalBlock(scope: !4648, file: !44, line: 1955, column: 17)
!4690 = !DILocation(line: 1955, column: 26, scope: !4689, atomGroup: 19, atomRank: 1)
!4691 = !DILocation(line: 1956, column: 26, scope: !4692, atomGroup: 20, atomRank: 1)
!4692 = distinct !DILexicalBlock(scope: !4689, file: !44, line: 1955, column: 38)
!4693 = distinct !DIAssignID()
!4694 = !DILocation(line: 1957, column: 13, scope: !4692)
!4695 = !DILocation(line: 1958, column: 23, scope: !4696)
!4696 = distinct !DILexicalBlock(scope: !4648, file: !44, line: 1958, column: 17)
!4697 = !DILocation(line: 1958, column: 17, scope: !4696)
!4698 = !DILocation(line: 1958, column: 28, scope: !4696)
!4699 = !DILocation(line: 1958, column: 30, scope: !4696, atomGroup: 21, atomRank: 2)
!4700 = !DILocation(line: 1958, column: 30, scope: !4696, atomGroup: 21, atomRank: 1)
!4701 = !DILocation(line: 1959, column: 30, scope: !4702, atomGroup: 22, atomRank: 1)
!4702 = distinct !DILexicalBlock(scope: !4696, file: !44, line: 1958, column: 42)
!4703 = !DILocation(line: 1960, column: 13, scope: !4702)
!4704 = !DILocation(line: 1961, column: 17, scope: !4705)
!4705 = distinct !DILexicalBlock(scope: !4648, file: !44, line: 1961, column: 17)
!4706 = !DILocation(line: 1961, column: 24, scope: !4705)
!4707 = !DILocation(line: 1961, column: 26, scope: !4705, atomGroup: 23, atomRank: 2)
!4708 = !DILocation(line: 1961, column: 26, scope: !4705, atomGroup: 23, atomRank: 1)
!4709 = !DILocation(line: 1962, column: 26, scope: !4710, atomGroup: 24, atomRank: 1)
!4710 = distinct !DILexicalBlock(scope: !4705, file: !44, line: 1961, column: 38)
!4711 = !DILocation(line: 1963, column: 13, scope: !4710)
!4712 = !DILocation(line: 1964, column: 75, scope: !4648)
!4713 = !DILocation(line: 1964, column: 86, scope: !4648)
!4714 = !DILocation(line: 1964, column: 93, scope: !4648)
!4715 = !DILocation(line: 1964, column: 100, scope: !4648)
!4716 = !DILocation(line: 1965, column: 31, scope: !4648)
!4717 = !DILocation(line: 1965, column: 43, scope: !4648)
!4718 = !DILocation(line: 1965, column: 59, scope: !4648)
!4719 = !DILocalVariable(name: "v0", arg: 1, scope: !4720, file: !44, line: 1853, type: !4723)
!4720 = distinct !DISubprogram(name: "EftSurf_QueueTri", scope: !44, file: !44, line: 1853, type: !4721, scopeLine: 1854, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4724, keyInstructions: true)
!4721 = !DISubroutineType(types: !4722)
!4722 = !{null, !4723, !4723, !4723, !4216, !4216, !4216, !634, !634, !634, !37, !37, !75}
!4723 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4472, size: 64)
!4724 = !{!4719, !4725, !4726, !4727, !4728, !4729, !4730, !4731, !4732, !4733, !4734, !4735, !4736, !4737, !4738, !4739}
!4725 = !DILocalVariable(name: "v1", arg: 2, scope: !4720, file: !44, line: 1853, type: !4723)
!4726 = !DILocalVariable(name: "v2", arg: 3, scope: !4720, file: !44, line: 1853, type: !4723)
!4727 = !DILocalVariable(name: "c0", arg: 4, scope: !4720, file: !44, line: 1853, type: !4216)
!4728 = !DILocalVariable(name: "c1", arg: 5, scope: !4720, file: !44, line: 1853, type: !4216)
!4729 = !DILocalVariable(name: "c2", arg: 6, scope: !4720, file: !44, line: 1853, type: !4216)
!4730 = !DILocalVariable(name: "uv0", arg: 7, scope: !4720, file: !44, line: 1854, type: !634)
!4731 = !DILocalVariable(name: "uv1", arg: 8, scope: !4720, file: !44, line: 1854, type: !634)
!4732 = !DILocalVariable(name: "uv2", arg: 9, scope: !4720, file: !44, line: 1854, type: !634)
!4733 = !DILocalVariable(name: "layer", arg: 10, scope: !4720, file: !44, line: 1854, type: !37)
!4734 = !DILocalVariable(name: "z", arg: 11, scope: !4720, file: !44, line: 1854, type: !37)
!4735 = !DILocalVariable(name: "tex0", arg: 12, scope: !4720, file: !44, line: 1854, type: !75)
!4736 = !DILocalVariable(name: "abe", scope: !4720, file: !44, line: 1855, type: !37)
!4737 = !DILocalVariable(name: "l", scope: !4720, file: !44, line: 1856, type: !37)
!4738 = !DILocalVariable(name: "p", scope: !4720, file: !44, line: 1857, type: !149)
!4739 = !DILocalVariable(name: "e", scope: !4720, file: !44, line: 1858, type: !4740)
!4740 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4741, size: 32)
!4741 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtEntry", file: !194, line: 30, baseType: !4742)
!4742 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtEntry", file: !194, line: 27, size: 64, elements: !4743)
!4743 = !{!4744, !4745}
!4744 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !4742, file: !194, line: 28, baseType: !192, size: 32)
!4745 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !4742, file: !194, line: 29, baseType: !192, size: 32, offset: 32)
!4746 = !DILocation(line: 0, scope: !4720, inlinedAt: !4747)
!4747 = distinct !DILocation(line: 1964, column: 13, scope: !4648)
!4748 = !DILocation(line: 1860, column: 9, scope: !4749, inlinedAt: !4747)
!4749 = distinct !DILexicalBlock(scope: !4720, file: !44, line: 1860, column: 9)
!4750 = !DILocation(line: 1860, column: 15, scope: !4749, inlinedAt: !4747, atomGroup: 2, atomRank: 2)
!4751 = !DILocation(line: 1860, column: 31, scope: !4749, inlinedAt: !4747, atomGroup: 2, atomRank: 1)
!4752 = !DILocation(line: 1860, column: 34, scope: !4749, inlinedAt: !4747)
!4753 = !DILocation(line: 1860, column: 40, scope: !4749, inlinedAt: !4747, atomGroup: 3, atomRank: 2)
!4754 = !DILocation(line: 1860, column: 56, scope: !4749, inlinedAt: !4747, atomGroup: 3, atomRank: 1)
!4755 = !DILocation(line: 1860, column: 59, scope: !4749, inlinedAt: !4747)
!4756 = !DILocation(line: 1860, column: 65, scope: !4749, inlinedAt: !4747, atomGroup: 4, atomRank: 2)
!4757 = !DILocation(line: 1860, column: 56, scope: !4749, inlinedAt: !4747, atomGroup: 4, atomRank: 1)
!4758 = !DILocation(line: 1867, column: 42, scope: !4720, inlinedAt: !4747, atomGroup: 9, atomRank: 2)
!4759 = !DILocation(line: 1868, column: 40, scope: !4720, inlinedAt: !4747, atomGroup: 10, atomRank: 2)
!4760 = !DILocation(line: 1868, column: 12, scope: !4720, inlinedAt: !4747, atomGroup: 10, atomRank: 1)
!4761 = !DILocation(line: 1869, column: 8, scope: !4720, inlinedAt: !4747)
!4762 = !DILocation(line: 1869, column: 13, scope: !4720, inlinedAt: !4747, atomGroup: 11, atomRank: 1)
!4763 = !DILocation(line: 1870, column: 15, scope: !4720, inlinedAt: !4747, atomGroup: 12, atomRank: 1)
!4764 = !DILocation(line: 1871, column: 8, scope: !4720, inlinedAt: !4747)
!4765 = !DILocation(line: 1871, column: 13, scope: !4720, inlinedAt: !4747, atomGroup: 13, atomRank: 1)
!4766 = !DILocation(line: 1872, column: 8, scope: !4720, inlinedAt: !4747)
!4767 = !DILocation(line: 1872, column: 13, scope: !4720, inlinedAt: !4747, atomGroup: 14, atomRank: 1)
!4768 = !DILocation(line: 1873, column: 8, scope: !4720, inlinedAt: !4747)
!4769 = !DILocation(line: 1873, column: 15, scope: !4720, inlinedAt: !4747, atomGroup: 15, atomRank: 1)
!4770 = !DILocation(line: 1874, column: 8, scope: !4720, inlinedAt: !4747)
!4771 = !DILocation(line: 1874, column: 13, scope: !4720, inlinedAt: !4747, atomGroup: 16, atomRank: 1)
!4772 = !DILocation(line: 1875, column: 8, scope: !4720, inlinedAt: !4747)
!4773 = !DILocation(line: 1875, column: 13, scope: !4720, inlinedAt: !4747, atomGroup: 17, atomRank: 1)
!4774 = !DILocation(line: 1876, column: 8, scope: !4720, inlinedAt: !4747)
!4775 = !DILocation(line: 1876, column: 12, scope: !4720, inlinedAt: !4747, atomGroup: 18, atomRank: 1)
!4776 = !DILocation(line: 1877, column: 19, scope: !4720, inlinedAt: !4747, atomGroup: 19, atomRank: 3)
!4777 = !DILocation(line: 1877, column: 19, scope: !4720, inlinedAt: !4747, atomGroup: 19, atomRank: 2)
!4778 = !DILocation(line: 1877, column: 8, scope: !4720, inlinedAt: !4747)
!4779 = !DILocation(line: 1877, column: 17, scope: !4720, inlinedAt: !4747, atomGroup: 19, atomRank: 1)
!4780 = !DILocation(line: 1878, column: 19, scope: !4720, inlinedAt: !4747, atomGroup: 20, atomRank: 3)
!4781 = !DILocation(line: 1878, column: 19, scope: !4720, inlinedAt: !4747, atomGroup: 20, atomRank: 2)
!4782 = !DILocation(line: 1878, column: 15, scope: !4720, inlinedAt: !4747)
!4783 = !DILocation(line: 1878, column: 17, scope: !4720, inlinedAt: !4747, atomGroup: 20, atomRank: 1)
!4784 = !DILocation(line: 1879, column: 19, scope: !4720, inlinedAt: !4747, atomGroup: 21, atomRank: 3)
!4785 = !DILocation(line: 1879, column: 19, scope: !4720, inlinedAt: !4747, atomGroup: 21, atomRank: 2)
!4786 = !DILocation(line: 1879, column: 15, scope: !4720, inlinedAt: !4747)
!4787 = !DILocation(line: 1879, column: 17, scope: !4720, inlinedAt: !4747, atomGroup: 21, atomRank: 1)
!4788 = !DILocation(line: 1880, column: 19, scope: !4720, inlinedAt: !4747, atomGroup: 22, atomRank: 3)
!4789 = !DILocation(line: 1880, column: 19, scope: !4720, inlinedAt: !4747, atomGroup: 22, atomRank: 2)
!4790 = !DILocation(line: 1880, column: 15, scope: !4720, inlinedAt: !4747)
!4791 = !DILocation(line: 1880, column: 17, scope: !4720, inlinedAt: !4747, atomGroup: 22, atomRank: 1)
!4792 = !DILocation(line: 1881, column: 24, scope: !4720, inlinedAt: !4747, atomGroup: 23, atomRank: 2)
!4793 = !DILocation(line: 1881, column: 15, scope: !4720, inlinedAt: !4747)
!4794 = !DILocation(line: 1881, column: 17, scope: !4720, inlinedAt: !4747, atomGroup: 23, atomRank: 1)
!4795 = !DILocation(line: 1882, column: 19, scope: !4720, inlinedAt: !4747, atomGroup: 24, atomRank: 3)
!4796 = !DILocation(line: 1882, column: 19, scope: !4720, inlinedAt: !4747, atomGroup: 24, atomRank: 2)
!4797 = !DILocation(line: 1882, column: 8, scope: !4720, inlinedAt: !4747)
!4798 = !DILocation(line: 1882, column: 17, scope: !4720, inlinedAt: !4747, atomGroup: 24, atomRank: 1)
!4799 = !DILocation(line: 1883, column: 19, scope: !4720, inlinedAt: !4747)
!4800 = !DILocation(line: 1883, column: 19, scope: !4720, inlinedAt: !4747, atomGroup: 25, atomRank: 3)
!4801 = !DILocation(line: 1883, column: 19, scope: !4720, inlinedAt: !4747, atomGroup: 25, atomRank: 2)
!4802 = !DILocation(line: 1883, column: 15, scope: !4720, inlinedAt: !4747)
!4803 = !DILocation(line: 1883, column: 17, scope: !4720, inlinedAt: !4747, atomGroup: 25, atomRank: 1)
!4804 = !DILocation(line: 1884, column: 19, scope: !4720, inlinedAt: !4747)
!4805 = !DILocation(line: 1884, column: 19, scope: !4720, inlinedAt: !4747, atomGroup: 26, atomRank: 3)
!4806 = !DILocation(line: 1884, column: 19, scope: !4720, inlinedAt: !4747, atomGroup: 26, atomRank: 2)
!4807 = !DILocation(line: 1884, column: 15, scope: !4720, inlinedAt: !4747)
!4808 = !DILocation(line: 1884, column: 17, scope: !4720, inlinedAt: !4747, atomGroup: 26, atomRank: 1)
!4809 = !DILocation(line: 1885, column: 19, scope: !4720, inlinedAt: !4747)
!4810 = !DILocation(line: 1885, column: 19, scope: !4720, inlinedAt: !4747, atomGroup: 27, atomRank: 3)
!4811 = !DILocation(line: 1885, column: 19, scope: !4720, inlinedAt: !4747, atomGroup: 27, atomRank: 2)
!4812 = !DILocation(line: 1885, column: 15, scope: !4720, inlinedAt: !4747)
!4813 = !DILocation(line: 1885, column: 17, scope: !4720, inlinedAt: !4747, atomGroup: 27, atomRank: 1)
!4814 = !DILocation(line: 1886, column: 24, scope: !4720, inlinedAt: !4747)
!4815 = !DILocation(line: 1886, column: 24, scope: !4720, inlinedAt: !4747, atomGroup: 28, atomRank: 2)
!4816 = !DILocation(line: 1886, column: 15, scope: !4720, inlinedAt: !4747)
!4817 = !DILocation(line: 1886, column: 17, scope: !4720, inlinedAt: !4747, atomGroup: 28, atomRank: 1)
!4818 = !DILocation(line: 1887, column: 19, scope: !4720, inlinedAt: !4747, atomGroup: 29, atomRank: 3)
!4819 = !DILocation(line: 1887, column: 19, scope: !4720, inlinedAt: !4747, atomGroup: 29, atomRank: 2)
!4820 = !DILocation(line: 1887, column: 8, scope: !4720, inlinedAt: !4747)
!4821 = !DILocation(line: 1887, column: 17, scope: !4720, inlinedAt: !4747, atomGroup: 29, atomRank: 1)
!4822 = !DILocation(line: 1888, column: 19, scope: !4720, inlinedAt: !4747)
!4823 = !DILocation(line: 1888, column: 19, scope: !4720, inlinedAt: !4747, atomGroup: 30, atomRank: 3)
!4824 = !DILocation(line: 1888, column: 19, scope: !4720, inlinedAt: !4747, atomGroup: 30, atomRank: 2)
!4825 = !DILocation(line: 1888, column: 15, scope: !4720, inlinedAt: !4747)
!4826 = !DILocation(line: 1888, column: 17, scope: !4720, inlinedAt: !4747, atomGroup: 30, atomRank: 1)
!4827 = !DILocation(line: 1889, column: 19, scope: !4720, inlinedAt: !4747)
!4828 = !DILocation(line: 1889, column: 19, scope: !4720, inlinedAt: !4747, atomGroup: 31, atomRank: 3)
!4829 = !DILocation(line: 1889, column: 19, scope: !4720, inlinedAt: !4747, atomGroup: 31, atomRank: 2)
!4830 = !DILocation(line: 1889, column: 15, scope: !4720, inlinedAt: !4747)
!4831 = !DILocation(line: 1889, column: 17, scope: !4720, inlinedAt: !4747, atomGroup: 31, atomRank: 1)
!4832 = !DILocation(line: 1890, column: 19, scope: !4720, inlinedAt: !4747)
!4833 = !DILocation(line: 1890, column: 19, scope: !4720, inlinedAt: !4747, atomGroup: 32, atomRank: 3)
!4834 = !DILocation(line: 1890, column: 19, scope: !4720, inlinedAt: !4747, atomGroup: 32, atomRank: 2)
!4835 = !DILocation(line: 1890, column: 15, scope: !4720, inlinedAt: !4747)
!4836 = !DILocation(line: 1890, column: 17, scope: !4720, inlinedAt: !4747, atomGroup: 32, atomRank: 1)
!4837 = !DILocation(line: 1895, column: 24, scope: !4720, inlinedAt: !4747)
!4838 = !DILocation(line: 1895, column: 24, scope: !4720, inlinedAt: !4747, atomGroup: 36, atomRank: 2)
!4839 = !DILocation(line: 1895, column: 15, scope: !4720, inlinedAt: !4747)
!4840 = !DILocation(line: 1895, column: 17, scope: !4720, inlinedAt: !4747, atomGroup: 36, atomRank: 1)
!4841 = !DILocation(line: 1896, column: 8, scope: !4720, inlinedAt: !4747)
!4842 = !DILocation(line: 1896, column: 13, scope: !4720, inlinedAt: !4747, atomGroup: 37, atomRank: 1)
!4843 = !DILocation(line: 1897, column: 21, scope: !4720, inlinedAt: !4747, atomGroup: 38, atomRank: 2)
!4844 = !DILocation(line: 1897, column: 8, scope: !4720, inlinedAt: !4747)
!4845 = !DILocation(line: 1897, column: 14, scope: !4720, inlinedAt: !4747, atomGroup: 38, atomRank: 1)
!4846 = !DILocation(line: 1898, column: 21, scope: !4720, inlinedAt: !4747, atomGroup: 39, atomRank: 2)
!4847 = !DILocation(line: 1898, column: 12, scope: !4720, inlinedAt: !4747)
!4848 = !DILocation(line: 1898, column: 14, scope: !4720, inlinedAt: !4747, atomGroup: 39, atomRank: 1)
!4849 = !DILocation(line: 1899, column: 21, scope: !4720, inlinedAt: !4747, atomGroup: 40, atomRank: 2)
!4850 = !DILocation(line: 1899, column: 8, scope: !4720, inlinedAt: !4747)
!4851 = !DILocation(line: 1899, column: 14, scope: !4720, inlinedAt: !4747, atomGroup: 40, atomRank: 1)
!4852 = !DILocation(line: 1900, column: 21, scope: !4720, inlinedAt: !4747)
!4853 = !DILocation(line: 1900, column: 21, scope: !4720, inlinedAt: !4747, atomGroup: 41, atomRank: 2)
!4854 = !DILocation(line: 1900, column: 12, scope: !4720, inlinedAt: !4747)
!4855 = !DILocation(line: 1900, column: 14, scope: !4720, inlinedAt: !4747, atomGroup: 41, atomRank: 1)
!4856 = !DILocation(line: 1901, column: 21, scope: !4720, inlinedAt: !4747, atomGroup: 42, atomRank: 2)
!4857 = !DILocation(line: 1901, column: 8, scope: !4720, inlinedAt: !4747)
!4858 = !DILocation(line: 1901, column: 14, scope: !4720, inlinedAt: !4747, atomGroup: 42, atomRank: 1)
!4859 = !DILocation(line: 1902, column: 21, scope: !4720, inlinedAt: !4747)
!4860 = !DILocation(line: 1902, column: 21, scope: !4720, inlinedAt: !4747, atomGroup: 43, atomRank: 2)
!4861 = !DILocation(line: 1902, column: 12, scope: !4720, inlinedAt: !4747)
!4862 = !DILocation(line: 1902, column: 14, scope: !4720, inlinedAt: !4747, atomGroup: 43, atomRank: 1)
!4863 = !DILocation(line: 1903, column: 21, scope: !4720, inlinedAt: !4747)
!4864 = !DILocation(line: 1903, column: 8, scope: !4720, inlinedAt: !4747)
!4865 = !DILocation(line: 1903, column: 15, scope: !4720, inlinedAt: !4747)
!4866 = !DILocation(line: 1903, column: 15, scope: !4720, inlinedAt: !4747, atomGroup: 44, atomRank: 2)
!4867 = !DILocation(line: 1903, column: 15, scope: !4720, inlinedAt: !4747, atomGroup: 44, atomRank: 1)
!4868 = !DILocation(line: 1904, column: 21, scope: !4720, inlinedAt: !4747)
!4869 = !DILocation(line: 1904, column: 15, scope: !4720, inlinedAt: !4747)
!4870 = !DILocation(line: 1904, column: 15, scope: !4720, inlinedAt: !4747, atomGroup: 45, atomRank: 2)
!4871 = !DILocation(line: 1904, column: 15, scope: !4720, inlinedAt: !4747, atomGroup: 45, atomRank: 1)
!4872 = !DILocation(line: 1905, column: 21, scope: !4720, inlinedAt: !4747)
!4873 = !DILocation(line: 1905, column: 15, scope: !4720, inlinedAt: !4747)
!4874 = !DILocation(line: 1905, column: 15, scope: !4720, inlinedAt: !4747, atomGroup: 46, atomRank: 2)
!4875 = !DILocation(line: 1906, column: 15, scope: !4720, inlinedAt: !4747, atomGroup: 47, atomRank: 2)
!4876 = !DILocation(line: 1906, column: 15, scope: !4720, inlinedAt: !4747, atomGroup: 47, atomRank: 1)
!4877 = !DILocation(line: 1907, column: 21, scope: !4720, inlinedAt: !4747)
!4878 = !DILocation(line: 1907, column: 8, scope: !4720, inlinedAt: !4747)
!4879 = !DILocation(line: 1907, column: 15, scope: !4720, inlinedAt: !4747)
!4880 = !DILocation(line: 1907, column: 15, scope: !4720, inlinedAt: !4747, atomGroup: 48, atomRank: 2)
!4881 = !DILocation(line: 1907, column: 15, scope: !4720, inlinedAt: !4747, atomGroup: 48, atomRank: 1)
!4882 = !DILocation(line: 1908, column: 21, scope: !4720, inlinedAt: !4747)
!4883 = !DILocation(line: 1908, column: 15, scope: !4720, inlinedAt: !4747)
!4884 = !DILocation(line: 1908, column: 15, scope: !4720, inlinedAt: !4747, atomGroup: 49, atomRank: 2)
!4885 = !DILocation(line: 1908, column: 15, scope: !4720, inlinedAt: !4747, atomGroup: 49, atomRank: 1)
!4886 = !DILocation(line: 1909, column: 21, scope: !4720, inlinedAt: !4747)
!4887 = !DILocation(line: 1909, column: 15, scope: !4720, inlinedAt: !4747)
!4888 = !DILocation(line: 1909, column: 15, scope: !4720, inlinedAt: !4747, atomGroup: 50, atomRank: 2)
!4889 = !DILocation(line: 1910, column: 15, scope: !4720, inlinedAt: !4747, atomGroup: 51, atomRank: 2)
!4890 = !DILocation(line: 1910, column: 15, scope: !4720, inlinedAt: !4747, atomGroup: 51, atomRank: 1)
!4891 = !DILocation(line: 1911, column: 21, scope: !4720, inlinedAt: !4747)
!4892 = !DILocation(line: 1911, column: 8, scope: !4720, inlinedAt: !4747)
!4893 = !DILocation(line: 1911, column: 15, scope: !4720, inlinedAt: !4747)
!4894 = !DILocation(line: 1911, column: 15, scope: !4720, inlinedAt: !4747, atomGroup: 52, atomRank: 2)
!4895 = !DILocation(line: 1911, column: 15, scope: !4720, inlinedAt: !4747, atomGroup: 52, atomRank: 1)
!4896 = !DILocation(line: 1912, column: 21, scope: !4720, inlinedAt: !4747)
!4897 = !DILocation(line: 1912, column: 15, scope: !4720, inlinedAt: !4747)
!4898 = !DILocation(line: 1912, column: 15, scope: !4720, inlinedAt: !4747, atomGroup: 53, atomRank: 2)
!4899 = !DILocation(line: 1912, column: 15, scope: !4720, inlinedAt: !4747, atomGroup: 53, atomRank: 1)
!4900 = !DILocation(line: 1913, column: 21, scope: !4720, inlinedAt: !4747)
!4901 = !DILocation(line: 1913, column: 15, scope: !4720, inlinedAt: !4747)
!4902 = !DILocation(line: 1913, column: 15, scope: !4720, inlinedAt: !4747, atomGroup: 54, atomRank: 2)
!4903 = !DILocation(line: 1914, column: 15, scope: !4720, inlinedAt: !4747, atomGroup: 55, atomRank: 2)
!4904 = !DILocation(line: 1914, column: 15, scope: !4720, inlinedAt: !4747, atomGroup: 55, atomRank: 1)
!4905 = !DILocation(line: 1915, column: 11, scope: !4906, inlinedAt: !4747, atomGroup: 56, atomRank: 2)
!4906 = distinct !DILexicalBlock(scope: !4720, file: !44, line: 1915, column: 9)
!4907 = !DILocation(line: 1915, column: 11, scope: !4906, inlinedAt: !4747, atomGroup: 56, atomRank: 1)
!4908 = !DILocation(line: 1916, column: 14, scope: !4909, inlinedAt: !4747)
!4909 = distinct !DILexicalBlock(scope: !4906, file: !44, line: 1915, column: 16)
!4910 = !DILocation(line: 1917, column: 5, scope: !4909, inlinedAt: !4747)
!4911 = !DILocation(line: 1917, column: 18, scope: !4912, inlinedAt: !4747, atomGroup: 58, atomRank: 2)
!4912 = distinct !DILexicalBlock(scope: !4906, file: !44, line: 1917, column: 16)
!4913 = !DILocation(line: 0, scope: !4912, inlinedAt: !4747)
!4914 = !DILocation(line: 1917, column: 18, scope: !4912, inlinedAt: !4747, atomGroup: 58, atomRank: 1)
!4915 = !DILocation(line: 1918, column: 14, scope: !4916, inlinedAt: !4747)
!4916 = distinct !DILexicalBlock(scope: !4912, file: !44, line: 1917, column: 29)
!4917 = !DILocation(line: 1919, column: 5, scope: !4916, inlinedAt: !4747)
!4918 = !DILocation(line: 1920, column: 14, scope: !4919, inlinedAt: !4747)
!4919 = distinct !DILexicalBlock(scope: !4912, file: !44, line: 1919, column: 12)
!4920 = !DILocation(line: 0, scope: !4906, inlinedAt: !4747)
!4921 = !DILocation(line: 1922, column: 8, scope: !4720, inlinedAt: !4747)
!4922 = !DILocation(line: 1922, column: 14, scope: !4720, inlinedAt: !4747)
!4923 = !DILocation(line: 1922, column: 19, scope: !4720, inlinedAt: !4747, atomGroup: 61, atomRank: 1)
!4924 = !DILocation(line: 1923, column: 13, scope: !4720, inlinedAt: !4747, atomGroup: 62, atomRank: 1)
!4925 = !DILocation(line: 1924, column: 1, scope: !4720, inlinedAt: !4747)
!4926 = !DILocation(line: 1949, column: 33, scope: !4649, atomGroup: 25, atomRank: 2)
!4927 = !DILocation(line: 1949, column: 9, scope: !4650, atomGroup: 15, atomRank: 1)
!4928 = distinct !{!4928, !4929, !4930}
!4929 = !DILocation(line: 1949, column: 9, scope: !4650)
!4930 = !DILocation(line: 1966, column: 9, scope: !4650)
!4931 = !DILocation(line: 1968, column: 1, scope: !4631)
!4932 = !DILocation(line: 1968, column: 1, scope: !4631, atomGroup: 27, atomRank: 1)
!4933 = !DILocation(line: 0, scope: !3277)
!4934 = !DILocation(line: 1644, column: 21, scope: !3277, atomGroup: 1, atomRank: 3)
!4935 = !DILocation(line: 1646, column: 9, scope: !3277, atomGroup: 2, atomRank: 3)
!4936 = !DILocation(line: 1646, column: 9, scope: !3277, atomGroup: 2, atomRank: 2)
!4937 = !DILocation(line: 1647, column: 10, scope: !3277, atomGroup: 3, atomRank: 1)
!4938 = !DILocation(line: 1648, column: 5, scope: !3277)
!4939 = !DILocation(line: 1648, column: 10, scope: !3277, atomGroup: 4, atomRank: 1)
!4940 = !DILocation(line: 1649, column: 7, scope: !3277, atomGroup: 5, atomRank: 2)
!4941 = !DILocation(line: 1650, column: 10, scope: !3277, atomGroup: 6, atomRank: 1)
!4942 = !DILocation(line: 1651, column: 5, scope: !3277)
!4943 = !DILocation(line: 1651, column: 10, scope: !3277, atomGroup: 7, atomRank: 1)
!4944 = !DILocation(line: 1652, column: 7, scope: !3277, atomGroup: 8, atomRank: 2)
!4945 = !DILocation(line: 1653, column: 10, scope: !3277, atomGroup: 9, atomRank: 1)
!4946 = !DILocation(line: 1654, column: 5, scope: !3277)
!4947 = !DILocation(line: 1654, column: 10, scope: !3277, atomGroup: 10, atomRank: 1)
!4948 = !DILocation(line: 1655, column: 7, scope: !3277, atomGroup: 11, atomRank: 2)
!4949 = !DILocation(line: 1656, column: 10, scope: !3277, atomGroup: 12, atomRank: 1)
!4950 = !DILocation(line: 1657, column: 5, scope: !3277)
!4951 = !DILocation(line: 1657, column: 10, scope: !3277, atomGroup: 13, atomRank: 1)
!4952 = !DILocation(line: 1658, column: 7, scope: !3277, atomGroup: 14, atomRank: 2)
!4953 = !DILocation(line: 1659, column: 42, scope: !3277)
!4954 = !DILocation(line: 1659, column: 10, scope: !3277, atomGroup: 15, atomRank: 1)
!4955 = !DILocation(line: 1660, column: 5, scope: !3277)
!4956 = !DILocation(line: 1660, column: 10, scope: !3277, atomGroup: 16, atomRank: 1)
!4957 = !DILocation(line: 1661, column: 7, scope: !3277, atomGroup: 17, atomRank: 2)
!4958 = !DILocation(line: 1662, column: 10, scope: !3277, atomGroup: 18, atomRank: 1)
!4959 = !DILocation(line: 1663, column: 5, scope: !3277)
!4960 = !DILocation(line: 1663, column: 10, scope: !3277, atomGroup: 19, atomRank: 1)
!4961 = !DILocation(line: 1664, column: 7, scope: !3277, atomGroup: 20, atomRank: 2)
!4962 = !DILocation(line: 1665, column: 10, scope: !3277, atomGroup: 21, atomRank: 1)
!4963 = !DILocation(line: 1666, column: 5, scope: !3277)
!4964 = !DILocation(line: 1666, column: 10, scope: !3277, atomGroup: 22, atomRank: 1)
!4965 = !DILocation(line: 1667, column: 7, scope: !3277, atomGroup: 23, atomRank: 2)
!4966 = !DILocation(line: 1668, column: 10, scope: !3277, atomGroup: 24, atomRank: 1)
!4967 = !DILocation(line: 1669, column: 5, scope: !3277)
!4968 = !DILocation(line: 1669, column: 10, scope: !3277, atomGroup: 25, atomRank: 1)
!4969 = !DILocation(line: 1670, column: 7, scope: !3277, atomGroup: 26, atomRank: 2)
!4970 = !DILocation(line: 1671, column: 10, scope: !3277, atomGroup: 27, atomRank: 1)
!4971 = !DILocation(line: 1672, column: 5, scope: !3277)
!4972 = !DILocation(line: 1672, column: 10, scope: !3277, atomGroup: 28, atomRank: 1)
!4973 = !DILocation(line: 1673, column: 7, scope: !3277, atomGroup: 29, atomRank: 2)
!4974 = !DILocation(line: 1674, column: 10, scope: !3277, atomGroup: 30, atomRank: 1)
!4975 = !DILocation(line: 1675, column: 5, scope: !3277)
!4976 = !DILocation(line: 1675, column: 10, scope: !3277, atomGroup: 31, atomRank: 1)
!4977 = !DILocation(line: 1676, column: 7, scope: !3277, atomGroup: 32, atomRank: 2)
!4978 = !DILocation(line: 1677, column: 10, scope: !3277, atomGroup: 33, atomRank: 1)
!4979 = !DILocation(line: 1678, column: 5, scope: !3277)
!4980 = !DILocation(line: 1678, column: 10, scope: !3277, atomGroup: 34, atomRank: 1)
!4981 = !DILocation(line: 1679, column: 7, scope: !3277, atomGroup: 35, atomRank: 2)
!4982 = !DILocation(line: 1680, column: 10, scope: !3277, atomGroup: 36, atomRank: 1)
!4983 = !DILocation(line: 1681, column: 5, scope: !3277)
!4984 = !DILocation(line: 1681, column: 10, scope: !3277, atomGroup: 37, atomRank: 1)
!4985 = !DILocation(line: 1682, column: 7, scope: !3277, atomGroup: 38, atomRank: 2)
!4986 = !DILocation(line: 1683, column: 19, scope: !3277)
!4987 = !DILocation(line: 1683, column: 5, scope: !3277)
!4988 = !DILocation(line: 1684, column: 1, scope: !3277, atomGroup: 39, atomRank: 1)
!4989 = distinct !DISubprogram(name: "EftSurf_PutTri", scope: !44, file: !44, line: 1534, type: !4990, scopeLine: 1535, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4992, keyInstructions: true)
!4990 = !DISubroutineType(types: !4991)
!4991 = !{null, !685, !685, !685, !634, !634, !634, !634, !634, !634, !75}
!4992 = !{!4993, !4994, !4995, !4996, !4997, !4998, !4999, !5000, !5001, !5002, !5003}
!4993 = !DILocalVariable(name: "xyz0", arg: 1, scope: !4989, file: !44, line: 1534, type: !685)
!4994 = !DILocalVariable(name: "xyz1", arg: 2, scope: !4989, file: !44, line: 1534, type: !685)
!4995 = !DILocalVariable(name: "xyz2", arg: 3, scope: !4989, file: !44, line: 1534, type: !685)
!4996 = !DILocalVariable(name: "st0", arg: 4, scope: !4989, file: !44, line: 1534, type: !634)
!4997 = !DILocalVariable(name: "st1", arg: 5, scope: !4989, file: !44, line: 1534, type: !634)
!4998 = !DILocalVariable(name: "st2", arg: 6, scope: !4989, file: !44, line: 1534, type: !634)
!4999 = !DILocalVariable(name: "rgba0", arg: 7, scope: !4989, file: !44, line: 1534, type: !634)
!5000 = !DILocalVariable(name: "rgba1", arg: 8, scope: !4989, file: !44, line: 1534, type: !634)
!5001 = !DILocalVariable(name: "rgba2", arg: 9, scope: !4989, file: !44, line: 1535, type: !634)
!5002 = !DILocalVariable(name: "tex0", arg: 10, scope: !4989, file: !44, line: 1535, type: !75)
!5003 = !DILocalVariable(name: "p", scope: !4989, file: !44, line: 1536, type: !2948)
!5004 = !DILocation(line: 0, scope: !4989)
!5005 = !DILocation(line: 1538, column: 9, scope: !4989, atomGroup: 1, atomRank: 3)
!5006 = !DILocation(line: 1538, column: 9, scope: !4989, atomGroup: 1, atomRank: 2)
!5007 = !DILocation(line: 1539, column: 10, scope: !4989, atomGroup: 2, atomRank: 1)
!5008 = !DILocation(line: 1540, column: 5, scope: !4989)
!5009 = !DILocation(line: 1540, column: 10, scope: !4989, atomGroup: 3, atomRank: 1)
!5010 = !DILocation(line: 1541, column: 7, scope: !4989, atomGroup: 4, atomRank: 2)
!5011 = !DILocation(line: 1542, column: 10, scope: !4989, atomGroup: 5, atomRank: 1)
!5012 = !DILocation(line: 1543, column: 5, scope: !4989)
!5013 = !DILocation(line: 1543, column: 10, scope: !4989, atomGroup: 6, atomRank: 1)
!5014 = !DILocation(line: 1544, column: 7, scope: !4989, atomGroup: 7, atomRank: 2)
!5015 = !DILocation(line: 1545, column: 57, scope: !4989)
!5016 = !DILocation(line: 1545, column: 43, scope: !4989)
!5017 = !DILocation(line: 1545, column: 81, scope: !4989)
!5018 = !DILocation(line: 1545, column: 67, scope: !4989)
!5019 = !DILocation(line: 1545, column: 83, scope: !4989)
!5020 = !DILocation(line: 1545, column: 59, scope: !4989)
!5021 = !DILocation(line: 1545, column: 111, scope: !4989)
!5022 = !DILocation(line: 1545, column: 97, scope: !4989)
!5023 = !DILocation(line: 1545, column: 113, scope: !4989)
!5024 = !DILocation(line: 1545, column: 89, scope: !4989)
!5025 = !DILocation(line: 1545, column: 142, scope: !4989)
!5026 = !DILocation(line: 1545, column: 128, scope: !4989)
!5027 = !DILocation(line: 1545, column: 144, scope: !4989)
!5028 = !DILocation(line: 1545, column: 120, scope: !4989, atomGroup: 8, atomRank: 3)
!5029 = !DILocation(line: 1545, column: 35, scope: !4989, atomGroup: 8, atomRank: 1)
!5030 = !DILocation(line: 1546, column: 67, scope: !4989)
!5031 = !DILocation(line: 1546, column: 37, scope: !4989)
!5032 = !DILocation(line: 1546, column: 37, scope: !4989, atomGroup: 9, atomRank: 2)
!5033 = !DILocation(line: 1546, column: 5, scope: !4989)
!5034 = !DILocation(line: 1546, column: 35, scope: !4989, atomGroup: 9, atomRank: 1)
!5035 = !DILocation(line: 1547, column: 37, scope: !4989)
!5036 = !DILocation(line: 1547, column: 37, scope: !4989, atomGroup: 10, atomRank: 2)
!5037 = !DILocation(line: 1547, column: 5, scope: !4989)
!5038 = !DILocation(line: 1547, column: 35, scope: !4989, atomGroup: 10, atomRank: 1)
!5039 = !DILocation(line: 1548, column: 67, scope: !4989)
!5040 = !DILocation(line: 1548, column: 37, scope: !4989)
!5041 = !DILocation(line: 1548, column: 37, scope: !4989, atomGroup: 11, atomRank: 2)
!5042 = !DILocation(line: 1548, column: 5, scope: !4989)
!5043 = !DILocation(line: 1548, column: 35, scope: !4989, atomGroup: 11, atomRank: 1)
!5044 = !DILocation(line: 1549, column: 7, scope: !4989, atomGroup: 12, atomRank: 2)
!5045 = !DILocation(line: 1550, column: 37, scope: !4989)
!5046 = !DILocation(line: 1550, column: 48, scope: !4989)
!5047 = !DILocation(line: 1550, column: 56, scope: !4989)
!5048 = !DILocation(line: 1550, column: 45, scope: !4989, atomGroup: 13, atomRank: 2)
!5049 = !DILocation(line: 1550, column: 35, scope: !4989, atomGroup: 13, atomRank: 1)
!5050 = !DILocation(line: 1551, column: 37, scope: !4989)
!5051 = !DILocation(line: 1551, column: 37, scope: !4989, atomGroup: 14, atomRank: 2)
!5052 = !DILocation(line: 1551, column: 5, scope: !4989)
!5053 = !DILocation(line: 1551, column: 35, scope: !4989, atomGroup: 14, atomRank: 1)
!5054 = !DILocation(line: 1552, column: 57, scope: !4989)
!5055 = !DILocation(line: 1552, column: 43, scope: !4989)
!5056 = !DILocation(line: 1552, column: 81, scope: !4989)
!5057 = !DILocation(line: 1552, column: 67, scope: !4989)
!5058 = !DILocation(line: 1552, column: 83, scope: !4989)
!5059 = !DILocation(line: 1552, column: 59, scope: !4989)
!5060 = !DILocation(line: 1552, column: 111, scope: !4989)
!5061 = !DILocation(line: 1552, column: 97, scope: !4989)
!5062 = !DILocation(line: 1552, column: 113, scope: !4989)
!5063 = !DILocation(line: 1552, column: 89, scope: !4989)
!5064 = !DILocation(line: 1552, column: 142, scope: !4989)
!5065 = !DILocation(line: 1552, column: 128, scope: !4989)
!5066 = !DILocation(line: 1552, column: 144, scope: !4989)
!5067 = !DILocation(line: 1552, column: 120, scope: !4989, atomGroup: 15, atomRank: 3)
!5068 = !DILocation(line: 1552, column: 5, scope: !4989)
!5069 = !DILocation(line: 1552, column: 35, scope: !4989, atomGroup: 15, atomRank: 1)
!5070 = !DILocation(line: 1553, column: 67, scope: !4989)
!5071 = !DILocation(line: 1553, column: 37, scope: !4989)
!5072 = !DILocation(line: 1553, column: 37, scope: !4989, atomGroup: 16, atomRank: 2)
!5073 = !DILocation(line: 1553, column: 5, scope: !4989)
!5074 = !DILocation(line: 1553, column: 35, scope: !4989, atomGroup: 16, atomRank: 1)
!5075 = !DILocation(line: 1554, column: 7, scope: !4989, atomGroup: 17, atomRank: 2)
!5076 = !DILocation(line: 1555, column: 37, scope: !4989)
!5077 = !DILocation(line: 1555, column: 37, scope: !4989, atomGroup: 18, atomRank: 2)
!5078 = !DILocation(line: 1555, column: 35, scope: !4989, atomGroup: 18, atomRank: 1)
!5079 = !DILocation(line: 1556, column: 67, scope: !4989)
!5080 = !DILocation(line: 1556, column: 37, scope: !4989)
!5081 = !DILocation(line: 1556, column: 37, scope: !4989, atomGroup: 19, atomRank: 2)
!5082 = !DILocation(line: 1556, column: 5, scope: !4989)
!5083 = !DILocation(line: 1556, column: 35, scope: !4989, atomGroup: 19, atomRank: 1)
!5084 = !DILocation(line: 1557, column: 37, scope: !4989)
!5085 = !DILocation(line: 1557, column: 48, scope: !4989)
!5086 = !DILocation(line: 1557, column: 56, scope: !4989)
!5087 = !DILocation(line: 1557, column: 45, scope: !4989, atomGroup: 20, atomRank: 2)
!5088 = !DILocation(line: 1557, column: 5, scope: !4989)
!5089 = !DILocation(line: 1557, column: 35, scope: !4989, atomGroup: 20, atomRank: 1)
!5090 = !DILocation(line: 1558, column: 37, scope: !4989)
!5091 = !DILocation(line: 1558, column: 37, scope: !4989, atomGroup: 21, atomRank: 2)
!5092 = !DILocation(line: 1558, column: 5, scope: !4989)
!5093 = !DILocation(line: 1558, column: 35, scope: !4989, atomGroup: 21, atomRank: 1)
!5094 = !DILocation(line: 1559, column: 7, scope: !4989, atomGroup: 22, atomRank: 2)
!5095 = !DILocation(line: 1560, column: 57, scope: !4989)
!5096 = !DILocation(line: 1560, column: 43, scope: !4989)
!5097 = !DILocation(line: 1560, column: 81, scope: !4989)
!5098 = !DILocation(line: 1560, column: 67, scope: !4989)
!5099 = !DILocation(line: 1560, column: 83, scope: !4989)
!5100 = !DILocation(line: 1560, column: 59, scope: !4989)
!5101 = !DILocation(line: 1560, column: 111, scope: !4989)
!5102 = !DILocation(line: 1560, column: 97, scope: !4989)
!5103 = !DILocation(line: 1560, column: 113, scope: !4989)
!5104 = !DILocation(line: 1560, column: 89, scope: !4989)
!5105 = !DILocation(line: 1560, column: 142, scope: !4989)
!5106 = !DILocation(line: 1560, column: 128, scope: !4989)
!5107 = !DILocation(line: 1560, column: 144, scope: !4989)
!5108 = !DILocation(line: 1560, column: 120, scope: !4989, atomGroup: 23, atomRank: 3)
!5109 = !DILocation(line: 1560, column: 35, scope: !4989, atomGroup: 23, atomRank: 1)
!5110 = !DILocation(line: 1561, column: 67, scope: !4989)
!5111 = !DILocation(line: 1561, column: 37, scope: !4989)
!5112 = !DILocation(line: 1561, column: 37, scope: !4989, atomGroup: 24, atomRank: 2)
!5113 = !DILocation(line: 1561, column: 5, scope: !4989)
!5114 = !DILocation(line: 1561, column: 35, scope: !4989, atomGroup: 24, atomRank: 1)
!5115 = !DILocation(line: 1562, column: 37, scope: !4989)
!5116 = !DILocation(line: 1562, column: 37, scope: !4989, atomGroup: 25, atomRank: 2)
!5117 = !DILocation(line: 1562, column: 5, scope: !4989)
!5118 = !DILocation(line: 1562, column: 35, scope: !4989, atomGroup: 25, atomRank: 1)
!5119 = !DILocation(line: 1563, column: 67, scope: !4989)
!5120 = !DILocation(line: 1563, column: 37, scope: !4989)
!5121 = !DILocation(line: 1563, column: 37, scope: !4989, atomGroup: 26, atomRank: 2)
!5122 = !DILocation(line: 1563, column: 5, scope: !4989)
!5123 = !DILocation(line: 1563, column: 35, scope: !4989, atomGroup: 26, atomRank: 1)
!5124 = !DILocation(line: 1564, column: 7, scope: !4989, atomGroup: 27, atomRank: 2)
!5125 = !DILocation(line: 1565, column: 37, scope: !4989)
!5126 = !DILocation(line: 1565, column: 48, scope: !4989)
!5127 = !DILocation(line: 1565, column: 56, scope: !4989)
!5128 = !DILocation(line: 1565, column: 45, scope: !4989, atomGroup: 28, atomRank: 2)
!5129 = !DILocation(line: 1565, column: 35, scope: !4989, atomGroup: 28, atomRank: 1)
!5130 = !DILocation(line: 1566, column: 37, scope: !4989)
!5131 = !DILocation(line: 1566, column: 37, scope: !4989, atomGroup: 29, atomRank: 2)
!5132 = !DILocation(line: 1566, column: 5, scope: !4989)
!5133 = !DILocation(line: 1566, column: 35, scope: !4989, atomGroup: 29, atomRank: 1)
!5134 = !DILocation(line: 1567, column: 5, scope: !4989)
!5135 = !DILocation(line: 1567, column: 10, scope: !4989, atomGroup: 30, atomRank: 1)
!5136 = !DILocation(line: 1568, column: 7, scope: !4989, atomGroup: 31, atomRank: 2)
!5137 = !DILocation(line: 1569, column: 19, scope: !4989)
!5138 = !DILocation(line: 1569, column: 5, scope: !4989)
!5139 = !DILocation(line: 1570, column: 1, scope: !4989, atomGroup: 32, atomRank: 1)
!5140 = !DISubprogram(name: "Dma_BeginDirect", scope: !5141, file: !5141, line: 125, type: !5142, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5141 = !DIFile(filename: "include/sys/dma.h", directory: "/tmp/bt3")
!5142 = !DISubroutineType(types: !5143)
!5143 = !{!4304}
!5144 = !DISubprogram(name: "Dma_EndDirect", scope: !5141, file: !5141, line: 126, type: !5145, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5145 = !DISubroutineType(types: !5146)
!5146 = !{null, !4304}
!5147 = !DISubprogram(name: "ClipPoly_ProjectCur", scope: !44, file: !44, line: 96, type: !5148, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5148 = !DISubroutineType(types: !5149)
!5149 = !{null, !121, !634, !4297, !37}
!5150 = !DISubprogram(name: "ClipPoly_ClipPlane", scope: !44, file: !44, line: 95, type: !5151, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5151 = !DISubroutineType(types: !5152)
!5152 = !{!37, !4297, !634, !37}
!5153 = !DISubprogram(name: "EftSurf_DrawTriDirect", scope: !44, file: !44, line: 115, type: !5154, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5154 = !DISubroutineType(types: !5155)
!5155 = !{null, !685, !685, !685, !634, !634, !634, !634, !634, !634, !37, !4304, !634, !37}
!5156 = distinct !DISubprogram(name: "EftSurf_RenderPalettes", scope: !44, file: !44, line: 2035, type: !829, scopeLine: 2035, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !5157, keyInstructions: true)
!5157 = !{!5158, !5159, !5160, !5161, !5162}
!5158 = !DILocalVariable(name: "view", scope: !5156, file: !44, line: 2036, type: !132)
!5159 = !DILocalVariable(name: "rt", scope: !5156, file: !44, line: 2037, type: !2437)
!5160 = !DILocalVariable(name: "src", scope: !5156, file: !44, line: 2038, type: !2099)
!5161 = !DILocalVariable(name: "dst", scope: !5156, file: !44, line: 2039, type: !2099)
!5162 = !DILocalVariable(name: "dst2", scope: !5156, file: !44, line: 2040, type: !2099)
!5163 = distinct !DIAssignID()
!5164 = !DILocation(line: 0, scope: !5156)
!5165 = !DILocation(line: 2036, column: 5, scope: !5156)
!5166 = !DILocation(line: 2042, column: 9, scope: !5167)
!5167 = distinct !DILexicalBlock(scope: !5156, file: !44, line: 2042, column: 9)
!5168 = !DILocation(line: 2042, column: 18, scope: !5167, atomGroup: 1, atomRank: 2)
!5169 = !DILocation(line: 2042, column: 18, scope: !5167, atomGroup: 1, atomRank: 1)
!5170 = !DILocation(line: 2046, column: 15, scope: !5171)
!5171 = distinct !DILexicalBlock(scope: !5156, file: !44, line: 2046, column: 9)
!5172 = !DILocation(line: 2046, column: 21, scope: !5171)
!5173 = !DILocation(line: 2046, column: 21, scope: !5171, atomGroup: 4, atomRank: 2)
!5174 = !DILocation(line: 2046, column: 9, scope: !5171, atomGroup: 4, atomRank: 1)
!5175 = !DILocation(line: 2045, column: 21, scope: !5156, atomGroup: 3, atomRank: 2)
!5176 = !DILocation(line: 2049, column: 28, scope: !5156)
!5177 = !DILocation(line: 2049, column: 36, scope: !5156)
!5178 = !DILocation(line: 0, scope: !3035, inlinedAt: !5179)
!5179 = distinct !DILocation(line: 2049, column: 11, scope: !5156)
!5180 = !DILocation(line: 1371, column: 17, scope: !3035, inlinedAt: !5179)
!5181 = !DILocation(line: 1371, column: 13, scope: !3035, inlinedAt: !5179, atomGroup: 1, atomRank: 3)
!5182 = !DILocation(line: 2050, column: 17, scope: !5156)
!5183 = !DILocation(line: 2050, column: 29, scope: !5156)
!5184 = !DILocation(line: 2050, column: 34, scope: !5156)
!5185 = !DILocation(line: 2050, column: 40, scope: !5156)
!5186 = !DILocation(line: 2050, column: 40, scope: !5156, atomGroup: 7, atomRank: 1)
!5187 = !DILocation(line: 2051, column: 23, scope: !5156)
!5188 = !DILocation(line: 2051, column: 12, scope: !5156)
!5189 = !DILocation(line: 2051, column: 5, scope: !5156)
!5190 = !DILocation(line: 2052, column: 40, scope: !5156)
!5191 = !DILocation(line: 2052, column: 29, scope: !5156)
!5192 = !DILocation(line: 2052, column: 57, scope: !5156)
!5193 = !DILocation(line: 2052, column: 46, scope: !5156)
!5194 = !DILocation(line: 2052, column: 94, scope: !5156)
!5195 = !DILocation(line: 2052, column: 117, scope: !5156)
!5196 = !DILocation(line: 2052, column: 107, scope: !5156)
!5197 = !DILocation(line: 2052, column: 102, scope: !5156)
!5198 = !DILocation(line: 2052, column: 133, scope: !5156)
!5199 = !DILocation(line: 2052, column: 128, scope: !5156)
!5200 = !DILocation(line: 2052, column: 159, scope: !5156)
!5201 = !DILocation(line: 2052, column: 154, scope: !5156)
!5202 = !DILocation(line: 2052, column: 5, scope: !5156)
!5203 = !DILocation(line: 2054, column: 23, scope: !5156)
!5204 = !DILocation(line: 2054, column: 12, scope: !5156)
!5205 = !DILocation(line: 2054, column: 5, scope: !5156)
!5206 = !DILocation(line: 2055, column: 5, scope: !5156)
!5207 = !DILocation(line: 2056, column: 10, scope: !5208)
!5208 = distinct !DILexicalBlock(scope: !5156, file: !44, line: 2056, column: 9)
!5209 = !DILocation(line: 2056, column: 10, scope: !5208, atomGroup: 8, atomRank: 2)
!5210 = !DILocation(line: 2056, column: 9, scope: !5208, atomGroup: 8, atomRank: 1)
!5211 = !DILocation(line: 2057, column: 26, scope: !5212)
!5212 = distinct !DILexicalBlock(scope: !5208, file: !44, line: 2056, column: 34)
!5213 = !DILocation(line: 2057, column: 39, scope: !5212)
!5214 = !DILocation(line: 2057, column: 25, scope: !5212)
!5215 = !DILocation(line: 2057, column: 9, scope: !5212)
!5216 = !DILocation(line: 2058, column: 5, scope: !5212)
!5217 = !DILocation(line: 2059, column: 9, scope: !5218)
!5218 = distinct !DILexicalBlock(scope: !5208, file: !44, line: 2058, column: 12)
!5219 = !DILocation(line: 2059, column: 22, scope: !5218, atomGroup: 9, atomRank: 1)
!5220 = distinct !DIAssignID()
!5221 = !DILocation(line: 2061, column: 41, scope: !5156)
!5222 = !DILocation(line: 2061, column: 30, scope: !5156)
!5223 = !DILocation(line: 2061, column: 58, scope: !5156)
!5224 = !DILocation(line: 2061, column: 47, scope: !5156)
!5225 = !DILocation(line: 2061, column: 64, scope: !5156)
!5226 = !DILocation(line: 2061, column: 131, scope: !5156)
!5227 = !DILocation(line: 2061, column: 188, scope: !5156)
!5228 = !DILocation(line: 2061, column: 5, scope: !5156)
!5229 = !DILocation(line: 2063, column: 36, scope: !5156)
!5230 = !DILocation(line: 2063, column: 47, scope: !5156)
!5231 = !DILocation(line: 0, scope: !3035, inlinedAt: !5232)
!5232 = distinct !DILocation(line: 2063, column: 11, scope: !5156)
!5233 = !DILocation(line: 1371, column: 17, scope: !3035, inlinedAt: !5232)
!5234 = !DILocation(line: 1371, column: 13, scope: !3035, inlinedAt: !5232, atomGroup: 1, atomRank: 3)
!5235 = !DILocation(line: 2064, column: 37, scope: !5156)
!5236 = !DILocation(line: 0, scope: !3035, inlinedAt: !5237)
!5237 = distinct !DILocation(line: 2064, column: 12, scope: !5156)
!5238 = !DILocation(line: 1371, column: 13, scope: !3035, inlinedAt: !5237, atomGroup: 1, atomRank: 3)
!5239 = !DILocation(line: 2065, column: 10, scope: !5156)
!5240 = !DILocation(line: 2065, column: 15, scope: !5156)
!5241 = !DILocation(line: 2065, column: 21, scope: !5156)
!5242 = !DILocation(line: 2065, column: 40, scope: !5156)
!5243 = !DILocation(line: 2065, column: 28, scope: !5156, atomGroup: 12, atomRank: 1)
!5244 = !DILocation(line: 2066, column: 11, scope: !5156)
!5245 = !DILocation(line: 2066, column: 16, scope: !5156)
!5246 = !DILocation(line: 2066, column: 22, scope: !5156)
!5247 = !DILocation(line: 2066, column: 41, scope: !5156)
!5248 = !DILocation(line: 2066, column: 29, scope: !5156, atomGroup: 13, atomRank: 1)
!5249 = !DILocation(line: 2067, column: 15, scope: !5250)
!5250 = distinct !DILexicalBlock(scope: !5156, file: !44, line: 2067, column: 9)
!5251 = !DILocation(line: 2067, column: 21, scope: !5250)
!5252 = !DILocation(line: 2067, column: 21, scope: !5250, atomGroup: 14, atomRank: 2)
!5253 = !DILocation(line: 2067, column: 9, scope: !5250, atomGroup: 14, atomRank: 1)
!5254 = !DILocation(line: 2068, column: 41, scope: !5255)
!5255 = distinct !DILexicalBlock(scope: !5250, file: !44, line: 2067, column: 30)
!5256 = !DILocation(line: 0, scope: !3821, inlinedAt: !5257)
!5257 = distinct !DILocation(line: 2068, column: 9, scope: !5255)
!5258 = !DILocation(line: 2021, column: 65, scope: !3821, inlinedAt: !5257)
!5259 = !DILocation(line: 0, scope: !3035, inlinedAt: !5260)
!5260 = distinct !DILocation(line: 2021, column: 40, scope: !3821, inlinedAt: !5257)
!5261 = !DILocation(line: 1371, column: 17, scope: !3035, inlinedAt: !5260)
!5262 = !DILocation(line: 1371, column: 13, scope: !3035, inlinedAt: !5260, atomGroup: 1, atomRank: 3)
!5263 = !DILocation(line: 1371, column: 12, scope: !3035, inlinedAt: !5260, atomGroup: 1, atomRank: 2)
!5264 = !DILocation(line: 2022, column: 69, scope: !3821, inlinedAt: !5257)
!5265 = !DILocation(line: 0, scope: !3035, inlinedAt: !5266)
!5266 = distinct !DILocation(line: 2022, column: 44, scope: !3821, inlinedAt: !5257)
!5267 = !DILocation(line: 1371, column: 13, scope: !3035, inlinedAt: !5266, atomGroup: 1, atomRank: 3)
!5268 = !DILocation(line: 1371, column: 12, scope: !3035, inlinedAt: !5266, atomGroup: 1, atomRank: 2)
!5269 = !DILocation(line: 2023, column: 70, scope: !3821, inlinedAt: !5257)
!5270 = !DILocation(line: 0, scope: !3035, inlinedAt: !5271)
!5271 = distinct !DILocation(line: 2023, column: 45, scope: !3821, inlinedAt: !5257)
!5272 = !DILocation(line: 1371, column: 13, scope: !3035, inlinedAt: !5271, atomGroup: 1, atomRank: 3)
!5273 = !DILocation(line: 1371, column: 12, scope: !3035, inlinedAt: !5271, atomGroup: 1, atomRank: 2)
!5274 = !DILocation(line: 2026, column: 17, scope: !3821, inlinedAt: !5257, atomGroup: 4, atomRank: 2)
!5275 = !DILocation(line: 2026, column: 15, scope: !3821, inlinedAt: !5257, atomGroup: 4, atomRank: 1)
!5276 = !DILocation(line: 2027, column: 23, scope: !3821, inlinedAt: !5257, atomGroup: 5, atomRank: 2)
!5277 = !DILocation(line: 2028, column: 35, scope: !3821, inlinedAt: !5257)
!5278 = !DILocation(line: 2028, column: 60, scope: !3821, inlinedAt: !5257)
!5279 = !DILocation(line: 2028, column: 27, scope: !3821, inlinedAt: !5257, atomGroup: 6, atomRank: 2)
!5280 = !DILocation(line: 2028, column: 19, scope: !3821, inlinedAt: !5257, atomGroup: 6, atomRank: 1)
!5281 = !DILocation(line: 2029, column: 36, scope: !3821, inlinedAt: !5257)
!5282 = !DILocation(line: 2029, column: 62, scope: !3821, inlinedAt: !5257)
!5283 = !DILocation(line: 2029, column: 28, scope: !3821, inlinedAt: !5257, atomGroup: 7, atomRank: 2)
!5284 = !DILocation(line: 2029, column: 20, scope: !3821, inlinedAt: !5257, atomGroup: 7, atomRank: 1)
!5285 = !DILocation(line: 2070, column: 15, scope: !5156)
!5286 = !DILocation(line: 2069, column: 5, scope: !5255)
!5287 = !DILocation(line: 2070, column: 15, scope: !5156, atomGroup: 15, atomRank: 2)
!5288 = !DILocation(line: 2070, column: 15, scope: !5156, atomGroup: 15, atomRank: 1)
!5289 = !DILocation(line: 2080, column: 1, scope: !5156)
!5290 = !DILocation(line: 2080, column: 1, scope: !5156, atomGroup: 16, atomRank: 1)
!5291 = !DISubprogram(name: "EftMath_CalcTangentFrame", scope: !44, file: !44, line: 97, type: !5292, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5292 = !DISubroutineType(types: !5293)
!5293 = !{null, !1415, !5294, !5294}
!5294 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !124, size: 64)
!5295 = !DISubprogram(name: "EftGfx_LightClutDiffuse", scope: !44, file: !44, line: 99, type: !5296, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5296 = !DISubroutineType(types: !5297)
!5297 = !{null, !5298, !5298, !16, !10, !10, !10}
!5298 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !715, size: 64)
!5299 = !DISubprogram(name: "EftGfx_LightClutSpecular", scope: !44, file: !44, line: 105, type: !5300, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5300 = !DISubroutineType(types: !5301)
!5301 = !{null, !5298, !5298, !132, !132, !16, !30}
!5302 = !DISubprogram(name: "EftTexSet_Load34", scope: !44, file: !44, line: 65, type: !5303, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5303 = !DISubroutineType(types: !5304)
!5304 = !{null, !5305, !685}
!5305 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2410, size: 64)
!5306 = !DISubprogram(name: "GfxClut_InitPacket", scope: !44, file: !44, line: 69, type: !5307, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5307 = !DISubroutineType(types: !5308)
!5308 = !{null, !5309, !37}
!5309 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2395, size: 64)
!5310 = !DISubprogram(name: "BtlStage_GetList58", scope: !44, file: !44, line: 56, type: !5311, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5311 = !DISubroutineType(types: !5312)
!5312 = !{!5313}
!5313 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2442, size: 64)
!5314 = !DISubprogram(name: "BtlScene_IsSingleView", scope: !805, file: !805, line: 153, type: !462, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5315 = !DISubprogram(name: "EftVram_AddImage", scope: !44, file: !44, line: 110, type: !5316, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5316 = !DISubroutineType(types: !5317)
!5317 = !{!75, !2292, !37, !37}
!5318 = !DISubprogram(name: "EftVram_AddClut", scope: !44, file: !44, line: 111, type: !5319, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5319 = !DISubroutineType(types: !5320)
!5320 = !{!75, !2292}
