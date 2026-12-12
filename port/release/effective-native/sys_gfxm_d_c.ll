; ModuleID = '/tmp/bt3-wish-pomulos/src/sys/gfxm_d_c.c'
source_filename = "/tmp/bt3-wish-pomulos/src/sys/gfxm_d_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }
%struct.ObjDrawVec = type { float, float, float, float }
%struct.Gfx = type { %struct.sceGsDBuff, i32, i32, [24 x i8] }
%struct.sceGsDBuff = type { [2 x %struct.sceGsDispEnv], [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear, [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear }
%struct.sceGsDispEnv = type { i64, i64, i64, i64, i64 }
%struct.sceGsDrawEnv1 = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.sceGsClear = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.ObjSeamWork = type { %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, %struct.Vec4 }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.ObjSeamVtx = type { %struct.Vec4, [3 x float], i32, %struct.Vec4, %union.anon, [16 x i8], %struct.u128, %struct.u128 }
%union.anon = type { %struct.u128 }
%struct.u128 = type { i64, i64 }
%struct.ObjSeamTri = type { [3 x i32], i32, i64, i64 }
%struct.TexEntry = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, [8 x i8], i64, i32, i32 }

@D_002EC2C0 = external global %struct.Vec4, align 4
@__const.ObjDraw_MakeFacingMtx.up = private unnamed_addr constant %struct.ObjDrawVec { float 0.000000e+00, float -1.000000e+00, float 0.000000e+00, float 1.000000e+00 }, align 8
@gBtlCamView = external local_unnamed_addr global i32, align 4
@D_002C3440 = external global %struct.Vec4, align 4
@gGfx = external local_unnamed_addr global %struct.Gfx, align 8
@__const.ObjGs_AddTexEnv.pkt = private unnamed_addr constant [48 x i32] [i32 268435467, i32 0, i32 268435456, i32 1342177291, i32 32778, i32 268435456, i32 14, i32 0, i32 100, i32 128, i32 66, i32 0, i32 327680, i32 0, i32 71, i32 0, i32 0, i32 0, i32 74, i32 0, i32 96, i32 0, i32 20, i32 0, i32 0, i32 0, i32 8, i32 0, i32 327680, i32 0, i32 72, i32 0, i32 96, i32 0, i32 21, i32 0, i32 5, i32 0, i32 9, i32 0, i32 1, i32 0, i32 70, i32 0, i32 0, i32 0, i32 75, i32 0], align 16

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjSeam_Transform(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !121 {
  %3 = alloca %struct.ObjSeamWork, align 4, !DIAssignID !276
    #dbg_assign(i1 poison, !243, !DIExpression(), !276, ptr %3, !DIExpression(), !277)
    #dbg_value(ptr %0, !241, !DIExpression(), !277)
    #dbg_value(ptr %1, !242, !DIExpression(), !277)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !278
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !279
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !279
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 112, !dbg !280
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !280
  %8 = icmp eq i32 %7, 0, !dbg !281
  br i1 %8, label %38, label %9, !dbg !282

9:                                                ; preds = %2
  %10 = getelementptr inbounds i8, ptr addrspace(271) %5, i32 %7, !dbg !283
    #dbg_value(ptr addrspace(271) %10, !257, !DIExpression(), !277)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !284
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !284
  %13 = getelementptr inbounds i8, ptr addrspace(271) %5, i32 %12, !dbg !285
    #dbg_value(ptr addrspace(271) %13, !258, !DIExpression(), !277)
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 128, !dbg !286
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !287
  call void @Mtx_MakeNormalLight(ptr noundef nonnull %14, ptr noundef nonnull %15, ptr noundef nonnull @D_002EC2C0, ptr noundef nonnull @D_002EC2C0) #7, !dbg !288
  %16 = getelementptr inbounds nuw i8, ptr %3, i64 204, !dbg !289
  store float 5.000000e-01, ptr %16, align 4, !dbg !290, !DIAssignID !291
    #dbg_assign(float 5.000000e-01, !243, !DIExpression(DW_OP_LLVM_fragment, 1632, 32), !291, ptr %16, !DIExpression(), !277)
    #dbg_value(i32 0, !259, !DIExpression(), !277)
  %17 = load i32, ptr addrspace(271) %10, align 4, !dbg !292
  %18 = icmp sgt i32 %17, 0, !dbg !293
  br i1 %18, label %19, label %37, !dbg !294

19:                                               ; preds = %9, %19
  %20 = phi i32 [ %34, %19 ], [ 0, %9 ]
    #dbg_value(i32 %20, !259, !DIExpression(), !277)
  %21 = getelementptr inbounds nuw %struct.ObjSeamVtx, ptr addrspace(271) %13, i32 %20, !dbg !295
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 28, !dbg !296
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !296
  %24 = call ptr @BtlObj_FindBound(ptr noundef nonnull %0, i32 noundef %23) #7, !dbg !297
  %25 = addrspacecast ptr %24 to ptr addrspace(271), !dbg !298
    #dbg_value(ptr addrspace(271) %25, !260, !DIExpression(), !299)
  %26 = load i32, ptr addrspace(271) %22, align 4, !dbg !300
  %27 = call ptr @BtlObj_GetNode(ptr noundef nonnull %0, i32 noundef %26) #7, !dbg !301
  %28 = addrspacecast ptr %27 to ptr addrspace(271), !dbg !302
    #dbg_value(ptr addrspace(271) %28, !265, !DIExpression(), !299)
  %29 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !303
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 16, !dbg !304
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !305
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 16, !dbg !306
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !307
  call void @ObjSeam_TransformVtx(ptr noundef %29, ptr noundef nonnull %3, ptr noundef %31, ptr noundef %33) #7, !dbg !308
  %34 = add nuw nsw i32 %20, 1, !dbg !309
    #dbg_value(i32 %34, !259, !DIExpression(), !277)
  %35 = load i32, ptr addrspace(271) %10, align 4, !dbg !292
  %36 = icmp slt i32 %34, %35, !dbg !310
  br i1 %36, label %19, label %37, !dbg !311, !llvm.loop !312

37:                                               ; preds = %19, %9
  call void @Vu0_InitAxisRegs() #7, !dbg !315
  br label %38, !dbg !316

38:                                               ; preds = %37, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !317
  ret void, !dbg !318
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !319 dso_local void @Mtx_MakeNormalLight(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !324 dso_local ptr @BtlObj_FindBound(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !328 dso_local ptr @BtlObj_GetNode(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !332 dso_local void @ObjSeam_TransformVtx(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !337 dso_local void @Vu0_InitAxisRegs() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjSeam_Draw(ptr noundef readonly captures(none) %0, ptr readnone captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !340 {
    #dbg_value(ptr %0, !345, !DIExpression(), !378)
    #dbg_value(ptr poison, !346, !DIExpression(), !378)
    #dbg_value(ptr %2, !347, !DIExpression(), !378)
    #dbg_value(i32 128, !348, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !378)
    #dbg_value(i32 128, !348, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !378)
    #dbg_value(i32 128, !348, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !378)
    #dbg_value(i32 128, !348, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !378)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !379
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !379
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 112, !dbg !381
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !381
  %8 = icmp eq i32 %7, 0, !dbg !382
  br i1 %8, label %262, label %9, !dbg !383

9:                                                ; preds = %3
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !384
  %11 = getelementptr inbounds i8, ptr addrspace(271) %5, i32 %7, !dbg !385
    #dbg_value(ptr addrspace(271) %11, !357, !DIExpression(), !378)
  %12 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !387
    #dbg_value(ptr addrspace(271) %12, !354, !DIExpression(), !378)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 40, !dbg !388
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !389
    #dbg_value(ptr addrspace(271) %14, !356, !DIExpression(), !378)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 12, !dbg !390
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !390
  %17 = getelementptr inbounds i8, ptr addrspace(271) %14, i32 %16, !dbg !391
    #dbg_value(ptr addrspace(271) %17, !358, !DIExpression(), !378)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 88, !dbg !392
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !393
    #dbg_value(i32 %19, !376, !DIExpression(), !378)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 96, !dbg !394
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !395
    #dbg_value(i32 %21, !377, !DIExpression(), !378)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 16, !dbg !396
  %23 = load i64, ptr addrspace(271) %22, align 8, !dbg !397
    #dbg_value(i64 %23, !360, !DIExpression(), !378)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 24, !dbg !398
  %25 = load i64, ptr addrspace(271) %24, align 8, !dbg !399
    #dbg_value(i64 %25, !361, !DIExpression(), !378)
  %26 = trunc i64 %23 to i32, !dbg !400
  %27 = and i32 %26, 16383, !dbg !400
  %28 = add nsw i32 %27, %19, !dbg !401
    #dbg_value(i32 %28, !372, !DIExpression(), !378)
  %29 = lshr i64 %23, 37, !dbg !402
  %30 = trunc nuw nsw i64 %29 to i32, !dbg !403
  %31 = and i32 %30, 16383, !dbg !403
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 92, !dbg !404
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !404
  %34 = add nsw i32 %31, %33, !dbg !405
    #dbg_value(i32 %34, !373, !DIExpression(), !378)
  %35 = and i64 %25, 16383, !dbg !406
  %36 = add nuw nsw i64 %35, 15680, !dbg !407
    #dbg_value(i64 %25, !374, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 16383, DW_OP_and, DW_OP_plus_uconst, 15680, DW_OP_stack_value), !378)
  %37 = lshr i64 %25, 37, !dbg !408
  %38 = trunc nuw nsw i64 %37 to i32, !dbg !409
  %39 = and i32 %38, 16383, !dbg !409
  %40 = add nsw i32 %39, %21, !dbg !410
    #dbg_value(i32 %40, !375, !DIExpression(), !378)
  %41 = and i64 %23, -2251679554617344, !dbg !411
  %42 = sext i32 %28 to i64, !dbg !412
    #dbg_value(!DIArgList(i64 %23, i64 %42), !362, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18444492394154934272, DW_OP_and, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !378)
  %43 = and i64 %25, -2251679554617344, !dbg !413
    #dbg_value(!DIArgList(i64 %25, i64 %36), !363, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18444492394154934272, DW_OP_and, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !378)
  %44 = and i64 %42, -2251679554600961, !dbg !414
  %45 = zext i32 %34 to i64, !dbg !415
  %46 = shl i64 %45, 37, !dbg !416
    #dbg_value(!DIArgList(i64 %41, i64 %46, i64 %44), !362, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 2, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !378)
  %47 = zext i32 %40 to i64, !dbg !417
  %48 = shl i64 %47, 37, !dbg !418
    #dbg_value(!DIArgList(i64 poison, i64 poison), !363, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !378)
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !419
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !419
  %51 = getelementptr inbounds i8, ptr addrspace(271) %14, i32 %50, !dbg !420
    #dbg_value(ptr addrspace(271) %51, !359, !DIExpression(), !378)
  %52 = tail call ptr @Dma_BeginDirect() #7, !dbg !421
  %53 = addrspacecast ptr %52 to ptr addrspace(271), !dbg !422
    #dbg_value(ptr addrspace(271) %53, !366, !DIExpression(), !378)
  %54 = or i64 %41, %44, !dbg !423
  %55 = or i64 %54, %46, !dbg !424
  %56 = or disjoint i64 %55, 17179869184, !dbg !424
    #dbg_value(i64 %56, !364, !DIExpression(), !378)
  %57 = or i64 %43, %36, !dbg !425
  %58 = or i64 %57, %48, !dbg !426
  %59 = or disjoint i64 %58, 17179869184, !dbg !426
    #dbg_value(i64 %59, !365, !DIExpression(), !378)
    #dbg_value(i32 0, !369, !DIExpression(), !378)
    #dbg_value(i32 128, !348, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !378)
    #dbg_value(i32 128, !348, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !378)
    #dbg_value(i32 128, !348, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !378)
    #dbg_value(ptr addrspace(271) %53, !366, !DIExpression(), !378)
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4
  %61 = getelementptr inbounds nuw i8, ptr %2, i64 32
  %62 = getelementptr inbounds nuw i8, ptr %2, i64 36
  %63 = getelementptr inbounds nuw i8, ptr %2, i64 40
  br label %64, !dbg !427

64:                                               ; preds = %9, %254
  %65 = phi i32 [ 128, %9 ], [ %258, %254 ]
  %66 = phi i32 [ 128, %9 ], [ %257, %254 ]
  %67 = phi i32 [ 128, %9 ], [ %256, %254 ]
  %68 = phi ptr addrspace(271) [ %53, %9 ], [ %255, %254 ]
  %69 = phi i1 [ true, %9 ], [ false, %254 ]
    #dbg_value(i32 %65, !348, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !378)
    #dbg_value(i32 %66, !348, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !378)
    #dbg_value(i32 %67, !348, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !378)
    #dbg_value(ptr addrspace(271) %68, !366, !DIExpression(), !378)
    #dbg_value(i32 poison, !369, !DIExpression(), !378)
  br i1 %69, label %70, label %165, !dbg !428

70:                                               ; preds = %64
  %71 = load float, ptr %61, align 4, !dbg !432
  %72 = fptosi float %71 to i32, !dbg !434
    #dbg_value(i32 %72, !348, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !378)
  %73 = load float, ptr %62, align 4, !dbg !435
  %74 = fptosi float %73 to i32, !dbg !436
    #dbg_value(i32 %74, !348, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !378)
  %75 = load float, ptr %63, align 4, !dbg !437
  %76 = fptosi float %75 to i32, !dbg !438
    #dbg_value(i32 %76, !348, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !378)
  store i64 1152921504606846978, ptr addrspace(271) %68, align 8, !dbg !439
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 8, !dbg !440
  store i64 14, ptr addrspace(271) %77, align 8, !dbg !441
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 16, !dbg !442
    #dbg_value(ptr addrspace(271) %78, !366, !DIExpression(), !378)
  store i64 0, ptr addrspace(271) %78, align 8, !dbg !443
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 24, !dbg !444
  store i64 63, ptr addrspace(271) %79, align 8, !dbg !445
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 32, !dbg !446
    #dbg_value(ptr addrspace(271) %80, !366, !DIExpression(), !378)
  store i64 %56, ptr addrspace(271) %80, align 8, !dbg !447
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 40, !dbg !448
  store i64 6, ptr addrspace(271) %81, align 8, !dbg !449
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 48, !dbg !450
    #dbg_value(ptr addrspace(271) %82, !366, !DIExpression(), !378)
    #dbg_value(ptr addrspace(271) %82, !368, !DIExpression(), !378)
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 64, !dbg !451
    #dbg_value(ptr addrspace(271) %83, !366, !DIExpression(), !378)
    #dbg_value(i32 0, !370, !DIExpression(), !378)
    #dbg_value(i32 0, !371, !DIExpression(), !378)
    #dbg_value(ptr addrspace(271) %83, !366, !DIExpression(), !378)
    #dbg_value(i32 0, !371, !DIExpression(), !378)
    #dbg_value(i32 0, !370, !DIExpression(), !378)
  %84 = load i32, ptr addrspace(271) %60, align 4, !dbg !452
  %85 = icmp sgt i32 %84, 0, !dbg !454
  br i1 %85, label %86, label %162, !dbg !455

86:                                               ; preds = %70, %151
  %87 = phi i32 [ %152, %151 ], [ %84, %70 ]
  %88 = phi ptr addrspace(271) [ %154, %151 ], [ %83, %70 ]
  %89 = phi i32 [ %153, %151 ], [ 0, %70 ]
  %90 = phi i32 [ %155, %151 ], [ 0, %70 ]
    #dbg_value(ptr addrspace(271) %88, !366, !DIExpression(), !378)
    #dbg_value(i32 %89, !371, !DIExpression(), !378)
    #dbg_value(i32 %90, !370, !DIExpression(), !378)
  %91 = getelementptr inbounds nuw %struct.ObjSeamTri, ptr addrspace(271) %17, i32 %90, !dbg !456
  %92 = load i32, ptr addrspace(271) %91, align 8, !dbg !456
  %93 = getelementptr inbounds %struct.ObjSeamVtx, ptr addrspace(271) %51, i32 %92, !dbg !459
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 60, !dbg !459
  %95 = load i32, ptr addrspace(271) %94, align 4, !dbg !459
  %96 = and i32 %95, 32768, !dbg !460
  %97 = icmp eq i32 %96, 0, !dbg !461
  br i1 %97, label %98, label %151, !dbg !462

98:                                               ; preds = %86
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 4, !dbg !463
  %100 = load i32, ptr addrspace(271) %99, align 4, !dbg !463
  %101 = getelementptr inbounds %struct.ObjSeamVtx, ptr addrspace(271) %51, i32 %100, !dbg !465
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 60, !dbg !465
  %103 = load i32, ptr addrspace(271) %102, align 4, !dbg !465
  %104 = and i32 %103, 32768, !dbg !466
  %105 = icmp eq i32 %104, 0, !dbg !467
  br i1 %105, label %106, label %151, !dbg !468

106:                                              ; preds = %98
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 8, !dbg !469
  %108 = load i32, ptr addrspace(271) %107, align 8, !dbg !469
  %109 = getelementptr inbounds %struct.ObjSeamVtx, ptr addrspace(271) %51, i32 %108, !dbg !471
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 60, !dbg !471
  %111 = load i32, ptr addrspace(271) %110, align 4, !dbg !471
  %112 = and i32 %111, 32768, !dbg !472
  %113 = icmp eq i32 %112, 0, !dbg !473
  br i1 %113, label %114, label %151, !dbg !474

114:                                              ; preds = %106
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 80, !dbg !475
  %p32fix.1 = addrspacecast ptr addrspace(271) %88 to ptr
  %p32fix.2 = addrspacecast ptr addrspace(271) %115 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 16 dereferenceable(16) %p32fix.1, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.2, i64 16, i1 false), !dbg !476
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 16, !dbg !477
    #dbg_value(ptr addrspace(271) %116, !366, !DIExpression(), !378)
  store i32 %72, ptr addrspace(271) %116, align 16, !dbg !478
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 20, !dbg !478
  store i32 %74, ptr addrspace(271) %117, align 4, !dbg !478
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 24, !dbg !478
  store i32 %76, ptr addrspace(271) %118, align 8, !dbg !478
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 28, !dbg !478
  store i32 128, ptr addrspace(271) %119, align 4, !dbg !478
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 32, !dbg !479
    #dbg_value(ptr addrspace(271) %120, !366, !DIExpression(), !378)
  %121 = load i32, ptr addrspace(271) %91, align 8, !dbg !480
  %122 = getelementptr inbounds %struct.ObjSeamVtx, ptr addrspace(271) %51, i32 %121, !dbg !481
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 48, !dbg !482
  %p32fix.3 = addrspacecast ptr addrspace(271) %120 to ptr
  %p32fix.4 = addrspacecast ptr addrspace(271) %123 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %p32fix.3, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.4, i64 16, i1 false), !dbg !483
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 48, !dbg !484
    #dbg_value(ptr addrspace(271) %124, !366, !DIExpression(), !378)
  %125 = load i32, ptr addrspace(271) %99, align 4, !dbg !485
  %126 = getelementptr inbounds %struct.ObjSeamVtx, ptr addrspace(271) %51, i32 %125, !dbg !486
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 80, !dbg !487
  %p32fix.5 = addrspacecast ptr addrspace(271) %124 to ptr
  %p32fix.6 = addrspacecast ptr addrspace(271) %127 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %p32fix.5, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.6, i64 16, i1 false), !dbg !488
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 64, !dbg !489
    #dbg_value(ptr addrspace(271) %128, !366, !DIExpression(), !378)
  store i32 %72, ptr addrspace(271) %128, align 16, !dbg !490
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 68, !dbg !490
  store i32 %74, ptr addrspace(271) %129, align 4, !dbg !490
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 72, !dbg !490
  store i32 %76, ptr addrspace(271) %130, align 8, !dbg !490
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 76, !dbg !490
  store i32 128, ptr addrspace(271) %131, align 4, !dbg !490
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 80, !dbg !491
    #dbg_value(ptr addrspace(271) %132, !366, !DIExpression(), !378)
  %133 = load i32, ptr addrspace(271) %99, align 4, !dbg !492
  %134 = getelementptr inbounds %struct.ObjSeamVtx, ptr addrspace(271) %51, i32 %133, !dbg !493
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 48, !dbg !494
  %p32fix.7 = addrspacecast ptr addrspace(271) %132 to ptr
  %p32fix.8 = addrspacecast ptr addrspace(271) %135 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %p32fix.7, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.8, i64 16, i1 false), !dbg !495
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 96, !dbg !496
    #dbg_value(ptr addrspace(271) %136, !366, !DIExpression(), !378)
  %137 = load i32, ptr addrspace(271) %107, align 8, !dbg !497
  %138 = getelementptr inbounds %struct.ObjSeamVtx, ptr addrspace(271) %51, i32 %137, !dbg !498
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 80, !dbg !499
  %p32fix.9 = addrspacecast ptr addrspace(271) %136 to ptr
  %p32fix.10 = addrspacecast ptr addrspace(271) %139 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %p32fix.9, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.10, i64 16, i1 false), !dbg !500
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 112, !dbg !501
    #dbg_value(ptr addrspace(271) %140, !366, !DIExpression(), !378)
  store i32 %72, ptr addrspace(271) %140, align 16, !dbg !502
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 116, !dbg !502
  store i32 %74, ptr addrspace(271) %141, align 4, !dbg !502
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 120, !dbg !502
  store i32 %76, ptr addrspace(271) %142, align 8, !dbg !502
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 124, !dbg !502
  store i32 128, ptr addrspace(271) %143, align 4, !dbg !502
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 128, !dbg !503
    #dbg_value(ptr addrspace(271) %144, !366, !DIExpression(), !378)
  %145 = load i32, ptr addrspace(271) %107, align 8, !dbg !504
  %146 = getelementptr inbounds %struct.ObjSeamVtx, ptr addrspace(271) %51, i32 %145, !dbg !505
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 48, !dbg !506
  %p32fix.11 = addrspacecast ptr addrspace(271) %144 to ptr
  %p32fix.12 = addrspacecast ptr addrspace(271) %147 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %p32fix.11, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.12, i64 16, i1 false), !dbg !507
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 144, !dbg !508
    #dbg_value(ptr addrspace(271) %148, !366, !DIExpression(), !378)
  %149 = add nsw i32 %89, 1, !dbg !509
    #dbg_value(i32 %149, !371, !DIExpression(), !378)
  %150 = load i32, ptr addrspace(271) %60, align 4, !dbg !452
  br label %151, !dbg !510

151:                                              ; preds = %106, %98, %86, %114
  %152 = phi i32 [ %87, %86 ], [ %87, %98 ], [ %87, %106 ], [ %150, %114 ], !dbg !452
  %153 = phi i32 [ %89, %86 ], [ %89, %98 ], [ %89, %106 ], [ %149, %114 ], !dbg !511
  %154 = phi ptr addrspace(271) [ %88, %86 ], [ %88, %98 ], [ %88, %106 ], [ %148, %114 ], !dbg !511
    #dbg_value(ptr addrspace(271) %154, !366, !DIExpression(), !378)
    #dbg_value(i32 %153, !371, !DIExpression(), !378)
  %155 = add nuw nsw i32 %90, 1, !dbg !512
    #dbg_value(i32 %155, !370, !DIExpression(), !378)
  %156 = icmp slt i32 %155, %152, !dbg !513
  br i1 %156, label %86, label %157, !dbg !514, !llvm.loop !515

157:                                              ; preds = %151
  %158 = mul nsw i32 %153, 3, !dbg !518
  %159 = or i32 %158, 32768, !dbg !519
  %160 = sext i32 %159 to i64, !dbg !520
  %161 = or i64 %160, 3471641994005053440, !dbg !521
  br label %162, !dbg !518

162:                                              ; preds = %157, %70
  %163 = phi i64 [ 3471641994005086208, %70 ], [ %161, %157 ], !dbg !522
  %164 = phi ptr addrspace(271) [ %83, %70 ], [ %154, %157 ], !dbg !523
  store i64 %163, ptr addrspace(271) %82, align 8, !dbg !524
  br label %254, !dbg !525

165:                                              ; preds = %64
  store i64 1152921504606846978, ptr addrspace(271) %68, align 8, !dbg !526
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 8, !dbg !529
  store i64 14, ptr addrspace(271) %166, align 8, !dbg !530
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 16, !dbg !531
    #dbg_value(ptr addrspace(271) %167, !366, !DIExpression(), !378)
  store i64 0, ptr addrspace(271) %167, align 8, !dbg !532
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 24, !dbg !533
  store i64 63, ptr addrspace(271) %168, align 8, !dbg !534
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 32, !dbg !535
    #dbg_value(ptr addrspace(271) %169, !366, !DIExpression(), !378)
  store i64 %59, ptr addrspace(271) %169, align 8, !dbg !536
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 40, !dbg !537
  store i64 7, ptr addrspace(271) %170, align 8, !dbg !538
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 48, !dbg !539
    #dbg_value(ptr addrspace(271) %171, !366, !DIExpression(), !378)
    #dbg_value(ptr addrspace(271) %171, !368, !DIExpression(), !378)
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 64, !dbg !540
    #dbg_value(ptr addrspace(271) %172, !366, !DIExpression(), !378)
    #dbg_value(i32 0, !370, !DIExpression(), !378)
    #dbg_value(i32 0, !371, !DIExpression(), !378)
    #dbg_value(ptr addrspace(271) %172, !366, !DIExpression(), !378)
    #dbg_value(i32 0, !371, !DIExpression(), !378)
    #dbg_value(i32 0, !370, !DIExpression(), !378)
  %173 = load i32, ptr addrspace(271) %60, align 4, !dbg !541
  %174 = icmp sgt i32 %173, 0, !dbg !543
  br i1 %174, label %175, label %251, !dbg !544

175:                                              ; preds = %165, %240
  %176 = phi i32 [ %241, %240 ], [ %173, %165 ]
  %177 = phi ptr addrspace(271) [ %243, %240 ], [ %172, %165 ]
  %178 = phi i32 [ %242, %240 ], [ 0, %165 ]
  %179 = phi i32 [ %244, %240 ], [ 0, %165 ]
    #dbg_value(ptr addrspace(271) %177, !366, !DIExpression(), !378)
    #dbg_value(i32 %178, !371, !DIExpression(), !378)
    #dbg_value(i32 %179, !370, !DIExpression(), !378)
  %180 = getelementptr inbounds nuw %struct.ObjSeamTri, ptr addrspace(271) %17, i32 %179, !dbg !545
  %181 = load i32, ptr addrspace(271) %180, align 8, !dbg !545
  %182 = getelementptr inbounds %struct.ObjSeamVtx, ptr addrspace(271) %51, i32 %181, !dbg !548
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 60, !dbg !548
  %184 = load i32, ptr addrspace(271) %183, align 4, !dbg !548
  %185 = and i32 %184, 32768, !dbg !549
  %186 = icmp eq i32 %185, 0, !dbg !550
  br i1 %186, label %187, label %240, !dbg !551

187:                                              ; preds = %175
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 4, !dbg !552
  %189 = load i32, ptr addrspace(271) %188, align 4, !dbg !552
  %190 = getelementptr inbounds %struct.ObjSeamVtx, ptr addrspace(271) %51, i32 %189, !dbg !554
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %190, i32 60, !dbg !554
  %192 = load i32, ptr addrspace(271) %191, align 4, !dbg !554
  %193 = and i32 %192, 32768, !dbg !555
  %194 = icmp eq i32 %193, 0, !dbg !556
  br i1 %194, label %195, label %240, !dbg !557

195:                                              ; preds = %187
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 8, !dbg !558
  %197 = load i32, ptr addrspace(271) %196, align 8, !dbg !558
  %198 = getelementptr inbounds %struct.ObjSeamVtx, ptr addrspace(271) %51, i32 %197, !dbg !560
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 60, !dbg !560
  %200 = load i32, ptr addrspace(271) %199, align 4, !dbg !560
  %201 = and i32 %200, 32768, !dbg !561
  %202 = icmp eq i32 %201, 0, !dbg !562
  br i1 %202, label %203, label %240, !dbg !563

203:                                              ; preds = %195
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 96, !dbg !564
  %p32fix.13 = addrspacecast ptr addrspace(271) %177 to ptr
  %p32fix.14 = addrspacecast ptr addrspace(271) %204 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 16 dereferenceable(16) %p32fix.13, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.14, i64 16, i1 false), !dbg !565
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 16, !dbg !566
    #dbg_value(ptr addrspace(271) %205, !366, !DIExpression(), !378)
  store i32 %67, ptr addrspace(271) %205, align 16, !dbg !567
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 20, !dbg !567
  store i32 %66, ptr addrspace(271) %206, align 4, !dbg !567
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 24, !dbg !567
  store i32 %65, ptr addrspace(271) %207, align 8, !dbg !567
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 28, !dbg !567
  store i32 128, ptr addrspace(271) %208, align 4, !dbg !567
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 32, !dbg !568
    #dbg_value(ptr addrspace(271) %209, !366, !DIExpression(), !378)
  %210 = load i32, ptr addrspace(271) %180, align 8, !dbg !569
  %211 = getelementptr inbounds %struct.ObjSeamVtx, ptr addrspace(271) %51, i32 %210, !dbg !570
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 48, !dbg !571
  %p32fix.15 = addrspacecast ptr addrspace(271) %209 to ptr
  %p32fix.16 = addrspacecast ptr addrspace(271) %212 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %p32fix.15, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.16, i64 16, i1 false), !dbg !572
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 48, !dbg !573
    #dbg_value(ptr addrspace(271) %213, !366, !DIExpression(), !378)
  %214 = load i32, ptr addrspace(271) %188, align 4, !dbg !574
  %215 = getelementptr inbounds %struct.ObjSeamVtx, ptr addrspace(271) %51, i32 %214, !dbg !575
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 96, !dbg !576
  %p32fix.17 = addrspacecast ptr addrspace(271) %213 to ptr
  %p32fix.18 = addrspacecast ptr addrspace(271) %216 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %p32fix.17, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.18, i64 16, i1 false), !dbg !577
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 64, !dbg !578
    #dbg_value(ptr addrspace(271) %217, !366, !DIExpression(), !378)
  store i32 %67, ptr addrspace(271) %217, align 16, !dbg !579
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 68, !dbg !579
  store i32 %66, ptr addrspace(271) %218, align 4, !dbg !579
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 72, !dbg !579
  store i32 %65, ptr addrspace(271) %219, align 8, !dbg !579
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 76, !dbg !579
  store i32 128, ptr addrspace(271) %220, align 4, !dbg !579
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 80, !dbg !580
    #dbg_value(ptr addrspace(271) %221, !366, !DIExpression(), !378)
  %222 = load i32, ptr addrspace(271) %188, align 4, !dbg !581
  %223 = getelementptr inbounds %struct.ObjSeamVtx, ptr addrspace(271) %51, i32 %222, !dbg !582
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %223, i32 48, !dbg !583
  %p32fix.19 = addrspacecast ptr addrspace(271) %221 to ptr
  %p32fix.20 = addrspacecast ptr addrspace(271) %224 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %p32fix.19, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.20, i64 16, i1 false), !dbg !584
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 96, !dbg !585
    #dbg_value(ptr addrspace(271) %225, !366, !DIExpression(), !378)
  %226 = load i32, ptr addrspace(271) %196, align 8, !dbg !586
  %227 = getelementptr inbounds %struct.ObjSeamVtx, ptr addrspace(271) %51, i32 %226, !dbg !587
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 96, !dbg !588
  %p32fix.21 = addrspacecast ptr addrspace(271) %225 to ptr
  %p32fix.22 = addrspacecast ptr addrspace(271) %228 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %p32fix.21, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.22, i64 16, i1 false), !dbg !589
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 112, !dbg !590
    #dbg_value(ptr addrspace(271) %229, !366, !DIExpression(), !378)
  store i32 %67, ptr addrspace(271) %229, align 16, !dbg !591
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 116, !dbg !591
  store i32 %66, ptr addrspace(271) %230, align 4, !dbg !591
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 120, !dbg !591
  store i32 %65, ptr addrspace(271) %231, align 8, !dbg !591
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 124, !dbg !591
  store i32 128, ptr addrspace(271) %232, align 4, !dbg !591
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 128, !dbg !592
    #dbg_value(ptr addrspace(271) %233, !366, !DIExpression(), !378)
  %234 = load i32, ptr addrspace(271) %196, align 8, !dbg !593
  %235 = getelementptr inbounds %struct.ObjSeamVtx, ptr addrspace(271) %51, i32 %234, !dbg !594
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %235, i32 48, !dbg !595
  %p32fix.23 = addrspacecast ptr addrspace(271) %233 to ptr
  %p32fix.24 = addrspacecast ptr addrspace(271) %236 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %p32fix.23, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.24, i64 16, i1 false), !dbg !596
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 144, !dbg !597
    #dbg_value(ptr addrspace(271) %237, !366, !DIExpression(), !378)
  %238 = add nsw i32 %178, 1, !dbg !598
    #dbg_value(i32 %238, !371, !DIExpression(), !378)
  %239 = load i32, ptr addrspace(271) %60, align 4, !dbg !541
  br label %240, !dbg !599

240:                                              ; preds = %195, %187, %175, %203
  %241 = phi i32 [ %176, %175 ], [ %176, %187 ], [ %176, %195 ], [ %239, %203 ], !dbg !541
  %242 = phi i32 [ %178, %175 ], [ %178, %187 ], [ %178, %195 ], [ %238, %203 ], !dbg !600
  %243 = phi ptr addrspace(271) [ %177, %175 ], [ %177, %187 ], [ %177, %195 ], [ %237, %203 ], !dbg !600
    #dbg_value(ptr addrspace(271) %243, !366, !DIExpression(), !378)
    #dbg_value(i32 %242, !371, !DIExpression(), !378)
  %244 = add nuw nsw i32 %179, 1, !dbg !601
    #dbg_value(i32 %244, !370, !DIExpression(), !378)
  %245 = icmp slt i32 %244, %241, !dbg !602
  br i1 %245, label %175, label %246, !dbg !603, !llvm.loop !604

246:                                              ; preds = %240
  %247 = mul nsw i32 %242, 3, !dbg !607
  %248 = or i32 %247, 32768, !dbg !608
  %249 = sext i32 %248 to i64, !dbg !609
  %250 = or i64 %249, 3543699588042981376, !dbg !610
  br label %251, !dbg !607

251:                                              ; preds = %246, %165
  %252 = phi i64 [ 3543699588043014144, %165 ], [ %250, %246 ], !dbg !611
  %253 = phi ptr addrspace(271) [ %172, %165 ], [ %243, %246 ], !dbg !612
  store i64 %252, ptr addrspace(271) %171, align 8, !dbg !613
  br label %254, !dbg !614

254:                                              ; preds = %162, %251
  %255 = phi ptr addrspace(271) [ %164, %162 ], [ %253, %251 ], !dbg !615
  %256 = phi i32 [ %72, %162 ], [ %67, %251 ], !dbg !378
  %257 = phi i32 [ %74, %162 ], [ %66, %251 ], !dbg !378
  %258 = phi i32 [ %76, %162 ], [ %65, %251 ], !dbg !378
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 56, !dbg !616
  store i64 1042, ptr addrspace(271) %259, align 8, !dbg !616
    #dbg_value(i32 %258, !348, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !378)
    #dbg_value(i32 %257, !348, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !378)
    #dbg_value(i32 %256, !348, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !378)
    #dbg_value(ptr addrspace(271) %255, !366, !DIExpression(), !378)
    #dbg_value(i32 %258, !348, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !378)
    #dbg_value(i32 %257, !348, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !378)
    #dbg_value(i32 %256, !348, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !378)
    #dbg_value(i32 poison, !369, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !378)
  br i1 %69, label %64, label %260, !dbg !617, !llvm.loop !618

260:                                              ; preds = %254
  %261 = addrspacecast ptr addrspace(271) %255 to ptr, !dbg !621
  tail call void @Dma_EndDirect(ptr noundef %261) #7, !dbg !622
  br label %262, !dbg !623

262:                                              ; preds = %260, %3
  ret void, !dbg !624
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !625 dso_local ptr @Dma_BeginDirect() local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p271.i64(ptr addrspace(271) noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !629 dso_local void @Dma_EndDirect(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjDraw_MakeFacingMtx(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !632 {
  %3 = alloca %struct.ObjDrawVec, align 8, !DIAssignID !647
    #dbg_assign(i1 poison, !638, !DIExpression(), !647, ptr %3, !DIExpression(), !648)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !649
    #dbg_assign(i1 poison, !646, !DIExpression(), !649, ptr %4, !DIExpression(), !648)
    #dbg_value(ptr %0, !636, !DIExpression(), !648)
    #dbg_value(ptr %1, !637, !DIExpression(), !648)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !650
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %3, ptr noundef nonnull align 8 dereferenceable(16) @__const.ObjDraw_MakeFacingMtx.up, i64 16, i1 false), !dbg !651, !DIAssignID !652
    #dbg_assign(i1 poison, !638, !DIExpression(), !652, ptr %3, !DIExpression(), !648)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !653
  call void @Vec3_Cross(ptr noundef nonnull %4, ptr noundef %1, ptr noundef nonnull %3) #7, !dbg !654
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #7, !dbg !655
  call void @Vec3_Cross(ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef %1) #7, !dbg !656
  call void @Vec3_Normalize(ptr noundef nonnull %3, ptr noundef nonnull %3) #7, !dbg !657
  call void @Mtx_StoreIdentity(ptr noundef %0) #7, !dbg !658
  %5 = load float, ptr %4, align 4, !dbg !659
  store float %5, ptr %0, align 4, !dbg !660
  %6 = load float, ptr %3, align 8, !dbg !661
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !662
  store float %6, ptr %7, align 4, !dbg !663
  %8 = load float, ptr %1, align 4, !dbg !664
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !665
  store float %8, ptr %9, align 4, !dbg !666
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !667
  %11 = load float, ptr %10, align 4, !dbg !668
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !669
  store float %11, ptr %12, align 4, !dbg !670
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !671
  %14 = load float, ptr %13, align 4, !dbg !672
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !673
  store float %14, ptr %15, align 4, !dbg !674
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !675
  %17 = load float, ptr %16, align 4, !dbg !676
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !677
  store float %17, ptr %18, align 4, !dbg !678
  %19 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !679
  %20 = load float, ptr %19, align 4, !dbg !680
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !681
  store float %20, ptr %21, align 4, !dbg !682
  %22 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !683
  %23 = load float, ptr %22, align 8, !dbg !684
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !685
  store float %23, ptr %24, align 4, !dbg !686
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !687
  %26 = load float, ptr %25, align 4, !dbg !688
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !689
  store float %26, ptr %27, align 4, !dbg !690
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !691
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !691
  ret void, !dbg !692
}

; Function Attrs: noimplicitfloat
declare !dbg !693 dso_local void @Vec3_Cross(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !696 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !699 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjDraw_UploadTextures(ptr noundef %0) local_unnamed_addr #0 !dbg !702 {
  %2 = alloca [12 x i32], align 16, !DIAssignID !719
    #dbg_assign(i1 poison, !707, !DIExpression(), !719, ptr %2, !DIExpression(), !720)
    #dbg_value(ptr %0, !706, !DIExpression(), !720)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !721
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) %2, i8 0, i64 48, i1 false), !dbg !722, !DIAssignID !723
    #dbg_assign(i8 0, !707, !DIExpression(), !723, ptr %2, !DIExpression(), !720)
  store i32 268435458, ptr %2, align 16, !dbg !722, !DIAssignID !724
    #dbg_assign(i32 268435458, !707, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !724, ptr %2, !DIExpression(), !720)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !725
  store i32 1342177282, ptr %3, align 4, !dbg !722, !DIAssignID !726
    #dbg_assign(i32 1342177282, !707, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !726, ptr %3, !DIExpression(), !720)
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !725
  store i32 32769, ptr %4, align 16, !dbg !722, !DIAssignID !727
    #dbg_assign(i32 32769, !707, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !727, ptr %4, !DIExpression(), !720)
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !725
  store i32 268435456, ptr %5, align 4, !dbg !722, !DIAssignID !728
    #dbg_assign(i32 268435456, !707, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !728, ptr %5, !DIExpression(), !720)
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !725
  store i32 14, ptr %6, align 8, !dbg !722, !DIAssignID !729
    #dbg_assign(i32 14, !707, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !729, ptr %6, !DIExpression(), !720)
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !725
  store i32 80, ptr %7, align 8, !dbg !722, !DIAssignID !730
    #dbg_assign(i32 80, !707, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !730, ptr %7, !DIExpression(), !720)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !731
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !732
    #dbg_value(ptr addrspace(271) %9, !709, !DIExpression(), !720)
    #dbg_value(i32 0, !713, !DIExpression(), !720)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !733
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !734
    #dbg_value(ptr addrspace(271) %11, !710, !DIExpression(), !720)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !735
    #dbg_value(i8 poison, !718, !DIExpression(), !720)
    #dbg_value(i8 poison, !717, !DIExpression(), !720)
  %13 = load i32, ptr addrspace(271) %11, align 4, !dbg !736
  %14 = icmp eq i32 %13, 0, !dbg !738
  br i1 %14, label %105, label %15, !dbg !739

15:                                               ; preds = %1
  %16 = load ptr addrspace(271), ptr %12, align 4, !dbg !735
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 79, !dbg !740
  %18 = load i8, ptr addrspace(271) %17, align 1, !dbg !741
    #dbg_value(i8 %18, !717, !DIExpression(), !720)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 78, !dbg !742
  %20 = load i8, ptr addrspace(271) %19, align 2, !dbg !743
    #dbg_value(i8 %20, !718, !DIExpression(), !720)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16
  %22 = zext i8 %20 to i32
  %23 = zext i8 %18 to i32
  %24 = add nuw nsw i32 %23, %22
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 40
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 32
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 36
  br label %28, !dbg !739

28:                                               ; preds = %15, %101
  %29 = phi i32 [ 0, %15 ], [ %102, %101 ]
    #dbg_value(i32 %29, !713, !DIExpression(), !720)
  %30 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !744
  %31 = getelementptr inbounds nuw %struct.TexEntry, ptr addrspace(271) %30, i32 %29, !dbg !746
    #dbg_value(ptr addrspace(271) %31, !711, !DIExpression(), !720)
  %32 = icmp samesign uge i32 %29, %22, !dbg !747
  %33 = icmp samesign ult i32 %29, %24
  %34 = select i1 %32, i1 %33, i1 false, !dbg !749
  br i1 %34, label %35, label %101, !dbg !749

35:                                               ; preds = %28
  %36 = load ptr addrspace(271), ptr %12, align 4, !dbg !750
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 76, !dbg !751
  %38 = load i8, ptr addrspace(271) %37, align 4, !dbg !751
  %39 = zext i8 %38 to i32, !dbg !752
  %40 = icmp eq i32 %29, %39, !dbg !753
  br i1 %40, label %53, label %41, !dbg !754

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 32, !dbg !755
  %43 = load i32, ptr addrspace(271) %42, align 8, !dbg !755
  %44 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !757
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 88, !dbg !758
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !758
  %47 = add nsw i32 %46, %43, !dbg !759
    #dbg_value(i32 %47, !715, !DIExpression(), !720)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 36, !dbg !760
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !760
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 92, !dbg !761
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !761
  %52 = add nsw i32 %51, %49, !dbg !762
    #dbg_value(i32 %52, !716, !DIExpression(), !720)
  store i32 0, ptr %26, align 16, !dbg !763, !DIAssignID !764
    #dbg_assign(i32 0, !707, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !764, ptr %26, !DIExpression(), !720)
    #dbg_assign(i32 %81, !707, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !765, ptr %27, !DIExpression(), !720)
    #dbg_assign(i32 0, !707, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !766, ptr %26, !DIExpression(), !720)
    #dbg_assign(i32 %95, !707, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !767, ptr %27, !DIExpression(), !720)
  br label %69, !dbg !768

53:                                               ; preds = %35
  %54 = call ptr @BtlObj_GetFaceTexture(ptr noundef nonnull %0) #7, !dbg !769
  %55 = addrspacecast ptr %54 to ptr addrspace(271), !dbg !772
    #dbg_value(ptr addrspace(271) %55, !712, !DIExpression(), !720)
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 32, !dbg !773
  %57 = load i32, ptr addrspace(271) %56, align 8, !dbg !773
  %58 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !774
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 88, !dbg !775
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !775
  %61 = add nsw i32 %60, %57, !dbg !776
    #dbg_value(i32 %61, !715, !DIExpression(), !720)
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 36, !dbg !777
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !777
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 92, !dbg !778
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !778
  %66 = add nsw i32 %65, %63, !dbg !779
    #dbg_value(i32 %66, !716, !DIExpression(), !720)
  %67 = icmp eq ptr addrspace(271) %55, null, !dbg !780
  store i32 0, ptr %26, align 16, !dbg !782, !DIAssignID !783
    #dbg_assign(i32 %95, !707, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !767, ptr %27, !DIExpression(), !720)
    #dbg_assign(i32 %95, !707, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !767, ptr %27, !DIExpression(), !720)
  %68 = select i1 %67, ptr addrspace(271) %31, ptr addrspace(271) %55
  br label %69

69:                                               ; preds = %53, %41
  %70 = phi ptr addrspace(271) [ %31, %41 ], [ %68, %53 ]
  %71 = phi i32 [ %47, %41 ], [ %61, %53 ]
  %72 = phi i32 [ %52, %41 ], [ %66, %53 ]
  %73 = sext i32 %71 to i64, !dbg !784
  %74 = shl nsw i64 %73, 32, !dbg !784
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 24, !dbg !784
  %76 = load i32, ptr addrspace(271) %75, align 8, !dbg !784
  %77 = zext i32 %76 to i64, !dbg !784
  %78 = shl i64 %77, 48, !dbg !784
  %79 = or i64 %78, %74, !dbg !784
  %80 = lshr exact i64 %79, 32, !dbg !784
  %81 = trunc nuw i64 %80 to i32, !dbg !784
  store i32 %81, ptr %27, align 4, !dbg !784, !DIAssignID !765
  call void @Dma_AddData(ptr noundef nonnull %2, i32 noundef 48) #7, !dbg !784
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 56, !dbg !784
  %83 = load ptr addrspace(271), ptr addrspace(271) %82, align 8, !dbg !784
  %84 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !784
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 8, !dbg !784
  %86 = load i32, ptr addrspace(271) %85, align 8, !dbg !784
  call void @Dma_AddRef(ptr noundef %84, i32 noundef %86) #7, !dbg !784
  store i32 0, ptr %26, align 16, !dbg !784, !DIAssignID !766
  %87 = sext i32 %72 to i64, !dbg !784
  %88 = shl nsw i64 %87, 32, !dbg !784
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 28, !dbg !784
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !784
  %91 = zext i32 %90 to i64, !dbg !784
  %92 = shl i64 %91, 48, !dbg !784
  %93 = or i64 %92, %88, !dbg !784
  %94 = lshr exact i64 %93, 32, !dbg !784
  %95 = trunc nuw i64 %94 to i32, !dbg !784
  store i32 %95, ptr %27, align 4, !dbg !784, !DIAssignID !767
  call void @Dma_AddData(ptr noundef nonnull %2, i32 noundef 48) #7, !dbg !784
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 60, !dbg !784
  %97 = load ptr addrspace(271), ptr addrspace(271) %96, align 4, !dbg !784
  %98 = addrspacecast ptr addrspace(271) %97 to ptr, !dbg !784
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 12, !dbg !784
  %100 = load i32, ptr addrspace(271) %99, align 4, !dbg !784
  call void @Dma_AddRef(ptr noundef %98, i32 noundef %100) #7, !dbg !784
  br label %101, !dbg !785

101:                                              ; preds = %69, %28
  %102 = add nuw nsw i32 %29, 1, !dbg !785
    #dbg_value(i32 %102, !713, !DIExpression(), !720)
  %103 = load i32, ptr addrspace(271) %11, align 4, !dbg !736
  %104 = icmp ult i32 %102, %103, !dbg !786
  br i1 %104, label %28, label %105, !dbg !787, !llvm.loop !788

105:                                              ; preds = %101, %1
  %106 = getelementptr inbounds nuw i8, ptr %0, i64 2624, !dbg !791
  %107 = addrspacecast ptr %106 to ptr addrspace(271), !dbg !793
  %108 = load i32, ptr addrspace(271) %107, align 4, !dbg !793
  %109 = and i32 %108, 196608, !dbg !794
  %110 = icmp eq i32 %109, 0, !dbg !794
  br i1 %110, label %137, label %111, !dbg !794

111:                                              ; preds = %105
    #dbg_value(i32 0, !714, !DIExpression(), !720)
  %112 = load ptr addrspace(271), ptr %12, align 4, !dbg !795
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 81, !dbg !798
  %114 = load i8, ptr addrspace(271) %113, align 1, !dbg !798
  %115 = icmp eq i8 %114, 0, !dbg !799
  br i1 %115, label %218, label %116, !dbg !800

116:                                              ; preds = %111
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 40
  br label %118, !dbg !800

118:                                              ; preds = %116, %118
  %119 = phi i32 [ 0, %116 ], [ %131, %118 ]
    #dbg_value(i32 %119, !714, !DIExpression(), !720)
  %120 = load ptr addrspace(271), ptr %10, align 4, !dbg !801
  %121 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !803
  %122 = load ptr addrspace(271), ptr addrspace(271) %117, align 4, !dbg !804
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 80, !dbg !805
  %124 = load i8, ptr addrspace(271) %123, align 4, !dbg !805
  %125 = zext i8 %124 to i32, !dbg !806
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 81, !dbg !807
  %127 = load i8, ptr addrspace(271) %126, align 1, !dbg !807
  %128 = zext i8 %127 to i32, !dbg !808
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 96, !dbg !809
  %130 = load i32, ptr addrspace(271) %129, align 4, !dbg !809
  call void @TexFile_UploadRange(ptr noundef %121, i32 noundef %125, i32 noundef %128, i32 noundef %130, i32 noundef -1) #7, !dbg !810
  %131 = add nuw nsw i32 %119, 1, !dbg !811
    #dbg_value(i32 %131, !714, !DIExpression(), !720)
  %132 = load ptr addrspace(271), ptr %12, align 4, !dbg !795
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 81, !dbg !798
  %134 = load i8, ptr addrspace(271) %133, align 1, !dbg !798
  %135 = zext i8 %134 to i32, !dbg !812
  %136 = icmp samesign ult i32 %131, %135, !dbg !813
  br i1 %136, label %118, label %218, !dbg !814, !llvm.loop !815

137:                                              ; preds = %105
  %138 = and i32 %108, 524288, !dbg !818
  %139 = icmp eq i32 %138, 0, !dbg !820
  br i1 %139, label %160, label %140, !dbg !821

140:                                              ; preds = %137
    #dbg_value(i32 0, !714, !DIExpression(), !720)
  %141 = load ptr addrspace(271), ptr %12, align 4, !dbg !822
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 81, !dbg !825
  %143 = load i8, ptr addrspace(271) %142, align 1, !dbg !825
  %144 = icmp eq i8 %143, 0, !dbg !826
  br i1 %144, label %218, label %145, !dbg !827

145:                                              ; preds = %140
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 40
  br label %147, !dbg !827

147:                                              ; preds = %145, %147
  %148 = phi i32 [ 0, %145 ], [ %154, %147 ]
    #dbg_value(i32 %148, !714, !DIExpression(), !720)
  %149 = load ptr addrspace(271), ptr addrspace(271) %146, align 4, !dbg !828
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 96, !dbg !830
  %151 = load i32, ptr addrspace(271) %150, align 4, !dbg !830
  %152 = shl nuw nsw i32 %148, 2, !dbg !831
  %153 = add nsw i32 %151, %152, !dbg !832
  call void @BtlObjLight_FindRes1(i32 noundef %153) #7, !dbg !833
  %154 = add nuw nsw i32 %148, 1, !dbg !834
    #dbg_value(i32 %154, !714, !DIExpression(), !720)
  %155 = load ptr addrspace(271), ptr %12, align 4, !dbg !822
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 81, !dbg !825
  %157 = load i8, ptr addrspace(271) %156, align 1, !dbg !825
  %158 = zext i8 %157 to i32, !dbg !835
  %159 = icmp samesign ult i32 %154, %158, !dbg !836
  br i1 %159, label %147, label %218, !dbg !837, !llvm.loop !838

160:                                              ; preds = %137
  %161 = and i32 %108, 262144, !dbg !841
  %162 = icmp eq i32 %161, 0, !dbg !843
  br i1 %162, label %189, label %163, !dbg !844

163:                                              ; preds = %160
    #dbg_value(i32 0, !714, !DIExpression(), !720)
  %164 = load ptr addrspace(271), ptr %12, align 4, !dbg !845
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 81, !dbg !848
  %166 = load i8, ptr addrspace(271) %165, align 1, !dbg !848
  %167 = icmp eq i8 %166, 0, !dbg !849
  br i1 %167, label %218, label %168, !dbg !850

168:                                              ; preds = %163
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 40
  br label %170, !dbg !850

170:                                              ; preds = %168, %170
  %171 = phi i32 [ 0, %168 ], [ %183, %170 ]
    #dbg_value(i32 %171, !714, !DIExpression(), !720)
  %172 = load ptr addrspace(271), ptr %10, align 4, !dbg !851
  %173 = addrspacecast ptr addrspace(271) %172 to ptr, !dbg !853
  %174 = load ptr addrspace(271), ptr addrspace(271) %169, align 4, !dbg !854
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 80, !dbg !855
  %176 = load i8, ptr addrspace(271) %175, align 4, !dbg !855
  %177 = zext i8 %176 to i32, !dbg !856
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 81, !dbg !857
  %179 = load i8, ptr addrspace(271) %178, align 1, !dbg !857
  %180 = zext i8 %179 to i32, !dbg !858
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 96, !dbg !859
  %182 = load i32, ptr addrspace(271) %181, align 4, !dbg !859
  call void @TexFile_UploadRange(ptr noundef %173, i32 noundef %177, i32 noundef %180, i32 noundef %182, i32 noundef -1) #7, !dbg !860
  %183 = add nuw nsw i32 %171, 1, !dbg !861
    #dbg_value(i32 %183, !714, !DIExpression(), !720)
  %184 = load ptr addrspace(271), ptr %12, align 4, !dbg !845
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 81, !dbg !848
  %186 = load i8, ptr addrspace(271) %185, align 1, !dbg !848
  %187 = zext i8 %186 to i32, !dbg !862
  %188 = icmp samesign ult i32 %183, %187, !dbg !863
  br i1 %188, label %170, label %218, !dbg !864, !llvm.loop !865

189:                                              ; preds = %160
  %190 = and i32 %108, 4194304, !dbg !868
  %191 = icmp eq i32 %190, 0, !dbg !870
  br i1 %191, label %218, label %192, !dbg !871

192:                                              ; preds = %189
    #dbg_value(i32 0, !714, !DIExpression(), !720)
  %193 = load ptr addrspace(271), ptr %12, align 4, !dbg !872
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %193, i32 81, !dbg !875
  %195 = load i8, ptr addrspace(271) %194, align 1, !dbg !875
  %196 = icmp eq i8 %195, 0, !dbg !876
  br i1 %196, label %218, label %197, !dbg !877

197:                                              ; preds = %192
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 40
  br label %199, !dbg !877

199:                                              ; preds = %197, %199
  %200 = phi i32 [ 0, %197 ], [ %212, %199 ]
    #dbg_value(i32 %200, !714, !DIExpression(), !720)
  %201 = load ptr addrspace(271), ptr %10, align 4, !dbg !878
  %202 = addrspacecast ptr addrspace(271) %201 to ptr, !dbg !880
  %203 = load ptr addrspace(271), ptr addrspace(271) %198, align 4, !dbg !881
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 80, !dbg !882
  %205 = load i8, ptr addrspace(271) %204, align 4, !dbg !882
  %206 = zext i8 %205 to i32, !dbg !883
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 81, !dbg !884
  %208 = load i8, ptr addrspace(271) %207, align 1, !dbg !884
  %209 = zext i8 %208 to i32, !dbg !885
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 96, !dbg !886
  %211 = load i32, ptr addrspace(271) %210, align 4, !dbg !886
  call void @TexFile_UploadRange(ptr noundef %202, i32 noundef %206, i32 noundef %209, i32 noundef %211, i32 noundef -1) #7, !dbg !887
  %212 = add nuw nsw i32 %200, 1, !dbg !888
    #dbg_value(i32 %212, !714, !DIExpression(), !720)
  %213 = load ptr addrspace(271), ptr %12, align 4, !dbg !872
  %214 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 81, !dbg !875
  %215 = load i8, ptr addrspace(271) %214, align 1, !dbg !875
  %216 = zext i8 %215 to i32, !dbg !889
  %217 = icmp samesign ult i32 %212, %216, !dbg !890
  br i1 %217, label %199, label %218, !dbg !891, !llvm.loop !892

218:                                              ; preds = %118, %147, %170, %199, %111, %140, %163, %192, %189
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !895
  ret void, !dbg !896
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !897 dso_local void @Dma_AddData(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !901 dso_local void @Dma_AddRef(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !902 dso_local ptr @BtlObj_GetFaceTexture(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !906 dso_local void @TexFile_UploadRange(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !910 dso_local void @BtlObjLight_FindRes1(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjDraw_AddClutPass(ptr noundef %0, ptr noundef readonly captures(none) %1, ptr readnone captures(none) %2, i32 noundef %3) local_unnamed_addr #0 !dbg !913 {
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !935
    #dbg_assign(i1 poison, !921, !DIExpression(), !935, ptr %5, !DIExpression(), !936)
  %6 = alloca float, align 4, !DIAssignID !937
    #dbg_assign(i1 poison, !923, !DIExpression(), !937, ptr %6, !DIExpression(), !936)
    #dbg_value(ptr %0, !917, !DIExpression(), !936)
    #dbg_value(ptr %1, !918, !DIExpression(), !936)
    #dbg_value(ptr poison, !919, !DIExpression(), !936)
    #dbg_value(i32 %3, !920, !DIExpression(), !936)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !938
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #6, !dbg !939
  %7 = tail call ptr @Dma_BeginDirect() #7, !dbg !940
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !941
    #dbg_value(ptr addrspace(271) %8, !924, !DIExpression(), !936)
  store i64 1152921504606846987, ptr addrspace(271) %8, align 8, !dbg !942
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 8, !dbg !943
  store i64 14, ptr addrspace(271) %9, align 8, !dbg !944
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !945
    #dbg_value(ptr addrspace(271) %10, !924, !DIExpression(), !936)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !946
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !947
    #dbg_value(ptr addrspace(271) %12, !925, !DIExpression(), !936)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 40, !dbg !948
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !948
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 92, !dbg !949
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !949
  %17 = lshr i32 %16, 5, !dbg !950
  %18 = or i32 %17, 65536, !dbg !951
  %19 = zext nneg i32 %18 to i64, !dbg !952
  store i64 %19, ptr addrspace(271) %10, align 8, !dbg !953
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 24, !dbg !954
  store i64 76, ptr addrspace(271) %20, align 8, !dbg !955
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 32, !dbg !956
    #dbg_value(ptr addrspace(271) %21, !924, !DIExpression(), !936)
  store i64 5117051104, ptr addrspace(271) %21, align 8, !dbg !957
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 40, !dbg !958
  store i64 78, ptr addrspace(271) %22, align 8, !dbg !959
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 48, !dbg !960
    #dbg_value(ptr addrspace(271) %23, !924, !DIExpression(), !936)
  store i64 138538465132032, ptr addrspace(271) %23, align 8, !dbg !961
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 56, !dbg !962
  store i64 24, ptr addrspace(271) %24, align 8, !dbg !963
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 64, !dbg !964
    #dbg_value(ptr addrspace(271) %25, !924, !DIExpression(), !936)
  store i64 17732923536900096, ptr addrspace(271) %25, align 8, !dbg !965
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 72, !dbg !966
  store i64 64, ptr addrspace(271) %26, align 8, !dbg !967
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 80, !dbg !968
    #dbg_value(ptr addrspace(271) %27, !924, !DIExpression(), !936)
  store i64 1082332790794, ptr addrspace(271) %27, align 8, !dbg !969
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 88, !dbg !970
  store i64 8, ptr addrspace(271) %28, align 8, !dbg !971
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 96, !dbg !972
    #dbg_value(ptr addrspace(271) %29, !924, !DIExpression(), !936)
  store i64 196608, ptr addrspace(271) %29, align 8, !dbg !973
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 104, !dbg !974
  store i64 71, ptr addrspace(271) %30, align 8, !dbg !975
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 112, !dbg !976
    #dbg_value(ptr addrspace(271) %31, !924, !DIExpression(), !936)
  store i64 549755813988, ptr addrspace(271) %31, align 8, !dbg !977
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 120, !dbg !978
  store i64 66, ptr addrspace(271) %32, align 8, !dbg !979
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 128, !dbg !980
    #dbg_value(ptr addrspace(271) %33, !924, !DIExpression(), !936)
  store i64 0, ptr addrspace(271) %33, align 8, !dbg !981
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 136, !dbg !982
  store i64 20, ptr addrspace(271) %34, align 8, !dbg !983
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 144, !dbg !984
    #dbg_value(ptr addrspace(271) %35, !924, !DIExpression(), !936)
  store i64 0, ptr addrspace(271) %35, align 8, !dbg !985
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 152, !dbg !986
  store i64 63, ptr addrspace(271) %36, align 8, !dbg !987
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 160, !dbg !988
    #dbg_value(ptr addrspace(271) %37, !924, !DIExpression(), !936)
  store i64 342, ptr addrspace(271) %37, align 8, !dbg !989
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 168, !dbg !990
  store i64 0, ptr addrspace(271) %38, align 8, !dbg !991
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 176, !dbg !992
    #dbg_value(ptr addrspace(271) %39, !924, !DIExpression(), !936)
  store i64 4575657223564329088, ptr addrspace(271) %39, align 8, !dbg !993
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 184, !dbg !994
  store i64 1, ptr addrspace(271) %40, align 8, !dbg !995
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 192, !dbg !996
    #dbg_value(ptr addrspace(271) %41, !924, !DIExpression(), !936)
  %42 = icmp eq i32 %3, 0, !dbg !997
  br i1 %42, label %68, label %43, !dbg !998

43:                                               ; preds = %4
    #dbg_value(ptr %11, !999, !DIExpression(), !1005)
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 2332, !dbg !1007
  %45 = load ptr addrspace(271), ptr %44, align 4, !dbg !1007
  %46 = icmp eq ptr addrspace(271) %45, null, !dbg !1009
  br i1 %46, label %54, label %47, !dbg !1010

47:                                               ; preds = %43
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 3, !dbg !1011
  %49 = load i8, ptr addrspace(271) %48, align 1, !dbg !1011
  %50 = add i8 %49, -12, !dbg !1012
  %51 = zext i8 %50 to i64, !dbg !1013
  %52 = shl nuw nsw i64 %51, 24, !dbg !1014
  %53 = or disjoint i64 %52, 4575657221408424191, !dbg !1015
  br label %54, !dbg !1016

54:                                               ; preds = %43, %47
  %55 = phi i64 [ %53, %47 ], [ 4575657225502064895, %43 ], !dbg !1005
    #dbg_value(i64 %55, !926, !DIExpression(), !1017)
  store i64 1152921504606846979, ptr addrspace(271) %41, align 8, !dbg !1018
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 200, !dbg !1019
  store i64 14, ptr addrspace(271) %56, align 8, !dbg !1020
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 208, !dbg !1021
    #dbg_value(ptr addrspace(271) %57, !924, !DIExpression(), !936)
  store i64 70, ptr addrspace(271) %57, align 8, !dbg !1022
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 216, !dbg !1023
  store i64 0, ptr addrspace(271) %58, align 8, !dbg !1024
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 224, !dbg !1025
    #dbg_value(ptr addrspace(271) %59, !924, !DIExpression(), !936)
  store i64 %55, ptr addrspace(271) %59, align 8, !dbg !1026
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 232, !dbg !1027
  store i64 1, ptr addrspace(271) %60, align 8, !dbg !1028
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 240, !dbg !1029
    #dbg_value(ptr addrspace(271) %61, !924, !DIExpression(), !936)
  store i64 68, ptr addrspace(271) %61, align 8, !dbg !1030
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 248, !dbg !1031
  store i64 66, ptr addrspace(271) %62, align 8, !dbg !1032
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 256, !dbg !1033
    #dbg_value(ptr addrspace(271) %63, !924, !DIExpression(), !936)
  store i64 2594073385365405697, ptr addrspace(271) %63, align 8, !dbg !1034
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 264, !dbg !1035
  store i64 85, ptr addrspace(271) %64, align 8, !dbg !1036
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 272, !dbg !1037
    #dbg_value(ptr addrspace(271) %65, !924, !DIExpression(), !936)
  store i64 2113961472, ptr addrspace(271) %65, align 8, !dbg !1038
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 280, !dbg !1039
  store i64 2181071360, ptr addrspace(271) %66, align 8, !dbg !1040
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 288, !dbg !1041
    #dbg_value(ptr addrspace(271) %67, !924, !DIExpression(), !936)
  br label %68, !dbg !1042

68:                                               ; preds = %54, %4
  %69 = phi ptr addrspace(271) [ %67, %54 ], [ %41, %4 ], !dbg !936
    #dbg_value(ptr addrspace(271) %69, !924, !DIExpression(), !936)
  %70 = call i32 @BtlObjFade_Get(ptr noundef %0, ptr noundef nonnull %6) #7, !dbg !1043
  %71 = icmp eq i32 %70, 0, !dbg !1044
  br i1 %71, label %99, label %72, !dbg !1045

72:                                               ; preds = %68
  %73 = load float, ptr %6, align 4, !dbg !1046
  %74 = fmul float %73, 7.000000e+01, !dbg !1047
  %75 = fptosi float %74 to i32, !dbg !1048
    #dbg_value(i32 %75, !929, !DIExpression(), !1049)
  store i64 1152921504606846980, ptr addrspace(271) %69, align 8, !dbg !1050
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 8, !dbg !1051
  store i64 14, ptr addrspace(271) %76, align 8, !dbg !1052
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 16, !dbg !1053
    #dbg_value(ptr addrspace(271) %77, !924, !DIExpression(), !936)
  %78 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !1054
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 92, !dbg !1055
  %80 = load i32, ptr addrspace(271) %79, align 4, !dbg !1055
  %81 = lshr i32 %80, 5, !dbg !1056
  %82 = zext nneg i32 %81 to i64, !dbg !1057
  %83 = or i64 %82, -72057594037862400, !dbg !1058
  store i64 %83, ptr addrspace(271) %77, align 8, !dbg !1059
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 24, !dbg !1060
  store i64 76, ptr addrspace(271) %84, align 8, !dbg !1061
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 32, !dbg !1062
    #dbg_value(ptr addrspace(271) %85, !924, !DIExpression(), !936)
  store i64 70, ptr addrspace(271) %85, align 8, !dbg !1063
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 40, !dbg !1064
  store i64 0, ptr addrspace(271) %86, align 8, !dbg !1065
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 48, !dbg !1066
    #dbg_value(ptr addrspace(271) %87, !924, !DIExpression(), !936)
  store i64 4575657221415126271, ptr addrspace(271) %87, align 8, !dbg !1067
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 56, !dbg !1068
  store i64 1, ptr addrspace(271) %88, align 8, !dbg !1069
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 64, !dbg !1070
    #dbg_value(ptr addrspace(271) %89, !924, !DIExpression(), !936)
  %90 = sext i32 %75 to i64, !dbg !1071
  %91 = shl nsw i64 %90, 32, !dbg !1072
  %92 = or disjoint i64 %91, 100, !dbg !1073
  store i64 %92, ptr addrspace(271) %89, align 8, !dbg !1074
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 72, !dbg !1075
  store i64 66, ptr addrspace(271) %93, align 8, !dbg !1076
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 80, !dbg !1077
    #dbg_value(ptr addrspace(271) %94, !924, !DIExpression(), !936)
  store i64 2594073385365405697, ptr addrspace(271) %94, align 8, !dbg !1078
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 88, !dbg !1079
  store i64 85, ptr addrspace(271) %95, align 8, !dbg !1080
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 96, !dbg !1081
    #dbg_value(ptr addrspace(271) %96, !924, !DIExpression(), !936)
  store i64 2113961472, ptr addrspace(271) %96, align 8, !dbg !1082
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 104, !dbg !1083
  store i64 2181071360, ptr addrspace(271) %97, align 8, !dbg !1084
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 112, !dbg !1085
    #dbg_value(ptr addrspace(271) %98, !924, !DIExpression(), !936)
  br label %99, !dbg !1086

99:                                               ; preds = %72, %68
  %100 = phi ptr addrspace(271) [ %98, %72 ], [ %69, %68 ], !dbg !936
    #dbg_value(ptr addrspace(271) %100, !924, !DIExpression(), !936)
  %101 = getelementptr inbounds nuw i8, ptr %0, i64 2624, !dbg !1087
  %102 = load i32, ptr %101, align 4, !dbg !1089
  %103 = and i32 %102, 4194304, !dbg !1090
  %104 = icmp eq i32 %103, 0, !dbg !1091
  br i1 %104, label %151, label %105, !dbg !1092

105:                                              ; preds = %99
  %106 = getelementptr inbounds nuw i8, ptr %1, i64 204, !dbg !1093
  %107 = load float, ptr %106, align 4, !dbg !1095
  %108 = fptoui float %107 to i32, !dbg !1096
    #dbg_value(i32 %108, !922, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 0, 8), !936)
  %109 = getelementptr inbounds nuw i8, ptr %1, i64 208, !dbg !1097
  %110 = load float, ptr %109, align 4, !dbg !1098
  %111 = fptoui float %110 to i32, !dbg !1099
    #dbg_value(i32 %111, !922, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 8, 8), !936)
  %112 = getelementptr inbounds nuw i8, ptr %1, i64 212, !dbg !1100
  %113 = load float, ptr %112, align 4, !dbg !1101
  %114 = fptoui float %113 to i32, !dbg !1102
    #dbg_value(i32 %114, !922, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 16, 8), !936)
  %115 = getelementptr inbounds nuw i8, ptr %1, i64 216, !dbg !1103
  %116 = load float, ptr %115, align 4, !dbg !1104
  %117 = fptoui float %116 to i32, !dbg !1105
    #dbg_value(i32 %117, !922, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 24, 8), !936)
  store i64 1152921504606846980, ptr addrspace(271) %100, align 8, !dbg !1106
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 8, !dbg !1107
  store i64 14, ptr addrspace(271) %118, align 8, !dbg !1108
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 16, !dbg !1109
    #dbg_value(ptr addrspace(271) %119, !924, !DIExpression(), !936)
  %120 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !1110
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 92, !dbg !1111
  %122 = load i32, ptr addrspace(271) %121, align 4, !dbg !1111
  %123 = lshr i32 %122, 5, !dbg !1112
  %124 = zext nneg i32 %123 to i64, !dbg !1113
  %125 = or i64 %124, -72057594037862400, !dbg !1114
  store i64 %125, ptr addrspace(271) %119, align 8, !dbg !1115
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 24, !dbg !1116
  store i64 76, ptr addrspace(271) %126, align 8, !dbg !1117
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 32, !dbg !1118
    #dbg_value(ptr addrspace(271) %127, !924, !DIExpression(), !936)
  store i64 70, ptr addrspace(271) %127, align 8, !dbg !1119
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 40, !dbg !1120
  store i64 0, ptr addrspace(271) %128, align 8, !dbg !1121
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 48, !dbg !1122
    #dbg_value(ptr addrspace(271) %129, !924, !DIExpression(), !936)
  %130 = and i32 %108, 255, !dbg !1123
  %131 = shl i32 %111, 8, !dbg !1124
  %132 = and i32 %131, 65280, !dbg !1124
  %133 = or disjoint i32 %132, %130, !dbg !1125
  %134 = shl i32 %114, 16, !dbg !1126
  %135 = and i32 %134, 16711680, !dbg !1126
  %136 = or disjoint i32 %133, %135, !dbg !1127
  %137 = zext nneg i32 %136 to i64, !dbg !1127
  %138 = or disjoint i64 %137, 4575657221408423936, !dbg !1128
  store i64 %138, ptr addrspace(271) %129, align 8, !dbg !1129
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 56, !dbg !1130
  store i64 1, ptr addrspace(271) %139, align 8, !dbg !1131
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 64, !dbg !1132
    #dbg_value(ptr addrspace(271) %140, !924, !DIExpression(), !936)
  %141 = and i32 %117, 255, !dbg !1133
  %142 = zext nneg i32 %141 to i64, !dbg !1133
  %143 = shl nuw nsw i64 %142, 32, !dbg !1134
  %144 = or disjoint i64 %143, 104, !dbg !1135
  store i64 %144, ptr addrspace(271) %140, align 8, !dbg !1136
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 72, !dbg !1137
  store i64 66, ptr addrspace(271) %145, align 8, !dbg !1138
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 80, !dbg !1139
    #dbg_value(ptr addrspace(271) %146, !924, !DIExpression(), !936)
  store i64 2594073385365405697, ptr addrspace(271) %146, align 8, !dbg !1140
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 88, !dbg !1141
  store i64 85, ptr addrspace(271) %147, align 8, !dbg !1142
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 96, !dbg !1143
    #dbg_value(ptr addrspace(271) %148, !924, !DIExpression(), !936)
  store i64 2113961472, ptr addrspace(271) %148, align 8, !dbg !1144
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 104, !dbg !1145
  store i64 2181071360, ptr addrspace(271) %149, align 8, !dbg !1146
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 112, !dbg !1147
    #dbg_value(ptr addrspace(271) %150, !924, !DIExpression(), !936)
  br label %151, !dbg !1148

151:                                              ; preds = %105, %99
  %152 = phi ptr addrspace(271) [ %150, %105 ], [ %100, %99 ], !dbg !936
    #dbg_value(ptr addrspace(271) %152, !924, !DIExpression(), !936)
  %153 = call i32 @BtlObjFlash_GetColor(ptr noundef nonnull %0, ptr noundef nonnull %5, ptr noundef nonnull %6) #7, !dbg !1149
  %154 = icmp eq i32 %153, 0, !dbg !1150
  br i1 %154, label %200, label %155, !dbg !1151

155:                                              ; preds = %151
  %156 = load float, ptr %6, align 4, !dbg !1152
  %157 = fmul float %156, 1.280000e+02, !dbg !1153
  %158 = fptosi float %157 to i32, !dbg !1154
    #dbg_value(i32 %158, !932, !DIExpression(), !1155)
  %159 = call i32 @llvm.smin.i32(i32 %158, i32 128), !dbg !1156
    #dbg_value(i32 %159, !932, !DIExpression(), !1155)
  store i64 1152921504606846980, ptr addrspace(271) %152, align 8, !dbg !1158
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 8, !dbg !1159
  store i64 14, ptr addrspace(271) %160, align 8, !dbg !1160
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 16, !dbg !1161
    #dbg_value(ptr addrspace(271) %161, !924, !DIExpression(), !936)
  %162 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !1162
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 92, !dbg !1163
  %164 = load i32, ptr addrspace(271) %163, align 4, !dbg !1163
  %165 = lshr i32 %164, 5, !dbg !1164
  %166 = zext nneg i32 %165 to i64, !dbg !1165
  %167 = or i64 %166, -72057594037862400, !dbg !1166
  store i64 %167, ptr addrspace(271) %161, align 8, !dbg !1167
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 24, !dbg !1168
  store i64 76, ptr addrspace(271) %168, align 8, !dbg !1169
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 32, !dbg !1170
    #dbg_value(ptr addrspace(271) %169, !924, !DIExpression(), !936)
  store i64 70, ptr addrspace(271) %169, align 8, !dbg !1171
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 40, !dbg !1172
  store i64 0, ptr addrspace(271) %170, align 8, !dbg !1173
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 48, !dbg !1174
    #dbg_value(ptr addrspace(271) %171, !924, !DIExpression(), !936)
  %172 = load float, ptr %5, align 4, !dbg !1175
  %173 = fptoui float %172 to i32, !dbg !1176
  %174 = and i32 %173, 255, !dbg !1177
  %175 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !1178
  %176 = load float, ptr %175, align 4, !dbg !1178
  %177 = fptoui float %176 to i32, !dbg !1179
  %178 = shl i32 %177, 16, !dbg !1180
  %179 = and i32 %178, 16711680, !dbg !1180
  %180 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1181
  %181 = load float, ptr %180, align 4, !dbg !1181
  %182 = fptoui float %181 to i32, !dbg !1182
  %183 = shl i32 %182, 8, !dbg !1183
  %184 = and i32 %183, 65280, !dbg !1183
  %185 = or disjoint i32 %179, %174, !dbg !1184
  %186 = or disjoint i32 %185, %184, !dbg !1185
  %187 = zext nneg i32 %186 to i64, !dbg !1185
  %188 = or disjoint i64 %187, 4575657221408423936, !dbg !1186
  store i64 %188, ptr addrspace(271) %171, align 8, !dbg !1187
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 56, !dbg !1188
  store i64 1, ptr addrspace(271) %189, align 8, !dbg !1189
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 64, !dbg !1190
    #dbg_value(ptr addrspace(271) %190, !924, !DIExpression(), !936)
  %191 = sext i32 %159 to i64, !dbg !1191
  %192 = shl nsw i64 %191, 32, !dbg !1192
  %193 = or disjoint i64 %192, 104, !dbg !1193
  store i64 %193, ptr addrspace(271) %190, align 8, !dbg !1194
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 72, !dbg !1195
  store i64 66, ptr addrspace(271) %194, align 8, !dbg !1196
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 80, !dbg !1197
    #dbg_value(ptr addrspace(271) %195, !924, !DIExpression(), !936)
  store i64 2594073385365405697, ptr addrspace(271) %195, align 8, !dbg !1198
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 88, !dbg !1199
  store i64 85, ptr addrspace(271) %196, align 8, !dbg !1200
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 96, !dbg !1201
    #dbg_value(ptr addrspace(271) %197, !924, !DIExpression(), !936)
  store i64 2113961472, ptr addrspace(271) %197, align 8, !dbg !1202
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 104, !dbg !1203
  store i64 2181071360, ptr addrspace(271) %198, align 8, !dbg !1204
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 112, !dbg !1205
    #dbg_value(ptr addrspace(271) %199, !924, !DIExpression(), !936)
  br label %200, !dbg !1206

200:                                              ; preds = %155, %151
  %201 = phi ptr addrspace(271) [ %199, %155 ], [ %152, %151 ], !dbg !936
    #dbg_value(ptr addrspace(271) %201, !924, !DIExpression(), !936)
  %202 = addrspacecast ptr addrspace(271) %201 to ptr, !dbg !1207
  call void @Dma_EndDirect(ptr noundef %202) #7, !dbg !1208
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #6, !dbg !1209
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !1209
  ret void, !dbg !1210
}

; Function Attrs: noimplicitfloat
declare !dbg !1211 dso_local i32 @BtlObjFade_Get(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1215 dso_local i32 @BtlObjFlash_GetColor(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjDraw_DrawParts(ptr noundef %0, ptr noundef %1, i32 noundef %2, i64 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #0 !dbg !1218 {
  %7 = alloca %struct.ObjDrawVec, align 8, !DIAssignID !1282
    #dbg_assign(i1 poison, !638, !DIExpression(), !1282, ptr %7, !DIExpression(), !1283)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !1287
  %9 = alloca %struct.Mtx44, align 4, !DIAssignID !1288
    #dbg_assign(i1 poison, !1228, !DIExpression(), !1288, ptr %9, !DIExpression(), !1289)
  %10 = alloca %struct.Mtx44, align 4, !DIAssignID !1290
    #dbg_assign(i1 poison, !1229, !DIExpression(), !1290, ptr %10, !DIExpression(), !1289)
  %11 = alloca %struct.Mtx44, align 4, !DIAssignID !1291
    #dbg_assign(i1 poison, !1230, !DIExpression(), !1291, ptr %11, !DIExpression(), !1289)
  %12 = alloca %struct.Vec4, align 4, !DIAssignID !1292
    #dbg_assign(i1 poison, !1231, !DIExpression(), !1292, ptr %12, !DIExpression(), !1289)
  %13 = alloca %struct.Vec4, align 4, !DIAssignID !1293
    #dbg_assign(i1 poison, !1232, !DIExpression(), !1293, ptr %13, !DIExpression(), !1289)
    #dbg_value(ptr %0, !1222, !DIExpression(), !1289)
    #dbg_value(ptr %1, !1223, !DIExpression(), !1289)
    #dbg_value(i32 %2, !1224, !DIExpression(), !1289)
    #dbg_value(i64 %3, !1225, !DIExpression(), !1289)
    #dbg_value(i32 %4, !1226, !DIExpression(), !1289)
    #dbg_value(i32 %5, !1227, !DIExpression(), !1289)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #6, !dbg !1294
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #6, !dbg !1295
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #6, !dbg !1296
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #6, !dbg !1297
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #6, !dbg !1298
    #dbg_value(ptr addrspace(271) null, !1234, !DIExpression(), !1289)
    #dbg_value(ptr addrspace(271) null, !1235, !DIExpression(), !1289)
  %14 = icmp eq i32 %2, 1, !dbg !1299
  br i1 %14, label %15, label %47, !dbg !1300

15:                                               ; preds = %6
  %16 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1301
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 72, !dbg !1301
  %18 = load float, ptr addrspace(271) %17, align 8, !dbg !1302
  store float %18, ptr %12, align 4, !dbg !1303, !DIAssignID !1304
    #dbg_assign(float %18, !1231, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1304, ptr %12, !DIExpression(), !1289)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 88, !dbg !1305
  %20 = load float, ptr addrspace(271) %19, align 8, !dbg !1306
  %21 = getelementptr inbounds nuw i8, ptr %12, i64 4, !dbg !1307
  store float %20, ptr %21, align 4, !dbg !1308, !DIAssignID !1309
    #dbg_assign(float %20, !1231, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1309, ptr %21, !DIExpression(), !1289)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 104, !dbg !1310
  %23 = load float, ptr addrspace(271) %22, align 8, !dbg !1311
  %24 = getelementptr inbounds nuw i8, ptr %12, i64 8, !dbg !1312
  store float %23, ptr %24, align 4, !dbg !1313, !DIAssignID !1314
    #dbg_assign(float %23, !1231, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1314, ptr %24, !DIExpression(), !1289)
  %25 = getelementptr inbounds nuw i8, ptr %12, i64 12, !dbg !1315
  store float 1.000000e+00, ptr %25, align 4, !dbg !1316, !DIAssignID !1317
    #dbg_assign(float 1.000000e+00, !1231, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1317, ptr %25, !DIExpression(), !1289)
    #dbg_assign(i1 poison, !646, !DIExpression(), !1287, ptr %8, !DIExpression(), !1283)
    #dbg_value(ptr %9, !636, !DIExpression(), !1283)
    #dbg_value(ptr %12, !637, !DIExpression(), !1283)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #6, !dbg !1318
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %7, ptr noundef nonnull align 8 dereferenceable(16) @__const.ObjDraw_MakeFacingMtx.up, i64 16, i1 false), !dbg !1319, !DIAssignID !1320
    #dbg_assign(i1 poison, !638, !DIExpression(), !1320, ptr %7, !DIExpression(), !1283)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #6, !dbg !1321
  call void @Vec3_Cross(ptr noundef nonnull %8, ptr noundef nonnull %12, ptr noundef nonnull %7) #7, !dbg !1322
  call void @Vec3_Normalize(ptr noundef nonnull %8, ptr noundef nonnull %8) #7, !dbg !1323
  call void @Vec3_Cross(ptr noundef nonnull %7, ptr noundef nonnull %8, ptr noundef nonnull %12) #7, !dbg !1324
  call void @Vec3_Normalize(ptr noundef nonnull %7, ptr noundef nonnull %7) #7, !dbg !1325
  call void @Mtx_StoreIdentity(ptr noundef nonnull %9) #7, !dbg !1326
  %26 = load float, ptr %8, align 4, !dbg !1327
  store float %26, ptr %9, align 4, !dbg !1328, !DIAssignID !1329
    #dbg_assign(float %26, !1228, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1329, ptr %9, !DIExpression(), !1289)
  %27 = load float, ptr %7, align 8, !dbg !1330
  %28 = getelementptr inbounds nuw i8, ptr %9, i64 16, !dbg !1331
  store float %27, ptr %28, align 4, !dbg !1332, !DIAssignID !1333
    #dbg_assign(float %27, !1228, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1333, ptr %28, !DIExpression(), !1289)
  %29 = load float, ptr %12, align 4, !dbg !1334
  %30 = getelementptr inbounds nuw i8, ptr %9, i64 32, !dbg !1335
  store float %29, ptr %30, align 4, !dbg !1336, !DIAssignID !1337
    #dbg_assign(float %29, !1228, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1337, ptr %30, !DIExpression(), !1289)
  %31 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !1338
  %32 = load float, ptr %31, align 4, !dbg !1339
  %33 = getelementptr inbounds nuw i8, ptr %9, i64 4, !dbg !1340
  store float %32, ptr %33, align 4, !dbg !1341, !DIAssignID !1342
    #dbg_assign(float %32, !1228, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1342, ptr %33, !DIExpression(), !1289)
  %34 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !1343
  %35 = load float, ptr %34, align 4, !dbg !1344
  %36 = getelementptr inbounds nuw i8, ptr %9, i64 20, !dbg !1345
  store float %35, ptr %36, align 4, !dbg !1346, !DIAssignID !1347
    #dbg_assign(float %35, !1228, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1347, ptr %36, !DIExpression(), !1289)
  %37 = load float, ptr %21, align 4, !dbg !1348
  %38 = getelementptr inbounds nuw i8, ptr %9, i64 36, !dbg !1349
  store float %37, ptr %38, align 4, !dbg !1350, !DIAssignID !1351
    #dbg_assign(float %37, !1228, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !1351, ptr %38, !DIExpression(), !1289)
  %39 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !1352
  %40 = load float, ptr %39, align 4, !dbg !1353
  %41 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !1354
  store float %40, ptr %41, align 4, !dbg !1355, !DIAssignID !1356
    #dbg_assign(float %40, !1228, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1356, ptr %41, !DIExpression(), !1289)
  %42 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !1357
  %43 = load float, ptr %42, align 8, !dbg !1358
  %44 = getelementptr inbounds nuw i8, ptr %9, i64 24, !dbg !1359
  store float %43, ptr %44, align 4, !dbg !1360, !DIAssignID !1361
    #dbg_assign(float %43, !1228, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1361, ptr %44, !DIExpression(), !1289)
  %45 = load float, ptr %24, align 4, !dbg !1362
  %46 = getelementptr inbounds nuw i8, ptr %9, i64 40, !dbg !1363
  store float %45, ptr %46, align 4, !dbg !1364, !DIAssignID !1365
    #dbg_assign(float %45, !1228, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1365, ptr %46, !DIExpression(), !1289)
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #6, !dbg !1366
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #6, !dbg !1366
  call void @Mtx_InverseRT(ptr noundef nonnull %9, ptr noundef nonnull %9) #7, !dbg !1367
  br label %51, !dbg !1368

47:                                               ; preds = %6
  %48 = icmp eq i32 %2, 2, !dbg !1370
  br i1 %48, label %49, label %51, !dbg !1371

49:                                               ; preds = %47
  %50 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !1372
  call void @Vec4_Copy(ptr noundef nonnull %13, ptr noundef nonnull %50) #7, !dbg !1374
  br label %51, !dbg !1375

51:                                               ; preds = %15, %49, %47
  %52 = phi i1 [ false, %15 ], [ true, %49 ], [ false, %47 ]
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1376
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !1377
  %55 = load ptr addrspace(271), ptr %54, align 4, !dbg !1378
    #dbg_value(ptr addrspace(271) %55, !1236, !DIExpression(), !1289)
  %56 = addrspacecast ptr %53 to ptr addrspace(271), !dbg !1379
    #dbg_value(ptr addrspace(271) %56, !1233, !DIExpression(), !1289)
    #dbg_value(float 1.280000e+02, !1238, !DIExpression(), !1289)
  %57 = icmp eq i32 %2, 0
  %58 = getelementptr inbounds nuw i8, ptr %1, i64 64
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %60 = getelementptr inbounds nuw i8, ptr %10, i64 52
  %61 = getelementptr inbounds nuw i8, ptr %10, i64 56
  %62 = addrspacecast ptr %0 to ptr addrspace(271)
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 16
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 68
  %65 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %66 = getelementptr inbounds nuw i8, ptr %1, i64 32
  br label %67, !dbg !1380

67:                                               ; preds = %211, %51
  %68 = phi ptr addrspace(271) [ %55, %51 ], [ %213, %211 ], !dbg !1289
  %69 = phi ptr addrspace(271) [ null, %51 ], [ %206, %211 ], !dbg !1289
  %70 = phi ptr addrspace(271) [ null, %51 ], [ %207, %211 ], !dbg !1289
    #dbg_value(ptr addrspace(271) %70, !1234, !DIExpression(), !1289)
    #dbg_value(ptr addrspace(271) %69, !1235, !DIExpression(), !1289)
    #dbg_value(ptr addrspace(271) %68, !1236, !DIExpression(), !1289)
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 8, !dbg !1381
  %72 = load i16, ptr addrspace(271) %71, align 4, !dbg !1381
  %73 = icmp eq i16 %72, 0, !dbg !1382
  br i1 %73, label %205, label %74, !dbg !1383

74:                                               ; preds = %67
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 10, !dbg !1384
  %76 = load i16, ptr addrspace(271) %75, align 2, !dbg !1384
  %77 = zext i16 %76 to i32, !dbg !1385
  %78 = call ptr @BtlObj_GetNode(ptr noundef %0, i32 noundef %77) #7, !dbg !1386
  %79 = addrspacecast ptr %78 to ptr addrspace(271), !dbg !1387
    #dbg_value(ptr addrspace(271) %79, !1237, !DIExpression(), !1289)
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 12, !dbg !1388
  %81 = load i8, ptr addrspace(271) %80, align 4, !dbg !1388
  %82 = icmp eq i8 %81, 0, !dbg !1389
  br i1 %82, label %205, label %83, !dbg !1390

83:                                               ; preds = %74
  br i1 %57, label %84, label %134, !dbg !1391

84:                                               ; preds = %83
  %85 = load i16, ptr addrspace(271) %75, align 2, !dbg !1392
  %86 = icmp eq i16 %85, 51, !dbg !1393
  br i1 %86, label %205, label %87, !dbg !1394

87:                                               ; preds = %84
  %88 = zext i16 %85 to i32, !dbg !1395
    #dbg_value(ptr %0, !1396, !DIExpression(), !1403)
    #dbg_value(i32 %88, !1401, !DIExpression(), !1403)
  %89 = load i32, ptr addrspace(271) %62, align 4, !dbg !1405
  %90 = load i32, ptr addrspace(271) %63, align 4, !dbg !1406
  %91 = call i32 @Port_BloodSurfaceActor(i32 noundef %89, i32 noundef %90) #7, !dbg !1407
    #dbg_value(i32 %91, !1402, !DIExpression(), !1403)
  call void @Port_GsBloodPart(i32 noundef 0, i32 noundef %91, i32 noundef range(i32 -1, 65536) %88) #7, !dbg !1408
  %92 = load i16, ptr addrspace(271) %75, align 2, !dbg !1409
  %93 = icmp eq i16 %92, 48, !dbg !1410
  br i1 %93, label %94, label %101, !dbg !1411

94:                                               ; preds = %87
  %95 = call i32 @BtlObj_GetSubState(ptr noundef %0) #7, !dbg !1412
  %96 = icmp eq i32 %95, -1, !dbg !1413
  br i1 %96, label %101, label %97, !dbg !1414

97:                                               ; preds = %94
  %98 = call i32 @BtlObj_GetSubState(ptr noundef %0) #7, !dbg !1415
  %99 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %64, i32 %98, !dbg !1416
  %100 = load ptr addrspace(271), ptr addrspace(271) %99, align 4, !dbg !1416
  br label %103, !dbg !1417

101:                                              ; preds = %94, %87
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 96, !dbg !1418
  br label %103, !dbg !1417

103:                                              ; preds = %101, %97
  %104 = phi ptr addrspace(271) [ %100, %97 ], [ %102, %101 ], !dbg !1417
  %105 = addrspacecast ptr addrspace(271) %104 to ptr, !dbg !1417
  %106 = call ptr @Vu1Pkt_CallProg0(ptr noundef %105) #7, !dbg !1419
  %107 = addrspacecast ptr %106 to ptr addrspace(271), !dbg !1420
    #dbg_value(ptr addrspace(271) %107, !1239, !DIExpression(), !1421)
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 80, !dbg !1422
  %109 = addrspacecast ptr addrspace(271) %108 to ptr, !dbg !1423
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 80, !dbg !1424
  %111 = addrspacecast ptr addrspace(271) %110 to ptr, !dbg !1425
  call void @Mtx_Copy(ptr noundef %109, ptr noundef %111) #7, !dbg !1426
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 16, !dbg !1427
  %113 = addrspacecast ptr addrspace(271) %112 to ptr, !dbg !1428
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 16, !dbg !1429
  %115 = addrspacecast ptr addrspace(271) %114 to ptr, !dbg !1430
  call void @Mtx_Copy(ptr noundef %113, ptr noundef %115) #7, !dbg !1431
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 144, !dbg !1432
  %117 = addrspacecast ptr addrspace(271) %116 to ptr, !dbg !1433
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 16, !dbg !1434
  %119 = addrspacecast ptr addrspace(271) %118 to ptr, !dbg !1435
  call void @Vec4_Copy(ptr noundef %117, ptr noundef %119) #7, !dbg !1436
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 160, !dbg !1437
  %121 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !1438
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 32, !dbg !1439
  %123 = addrspacecast ptr addrspace(271) %122 to ptr, !dbg !1440
  call void @Vec4_Copy(ptr noundef %121, ptr noundef %123) #7, !dbg !1441
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 176, !dbg !1442
  %125 = addrspacecast ptr addrspace(271) %124 to ptr, !dbg !1443
  call void @Mtx_MakeNormalLight(ptr noundef %125, ptr noundef nonnull %65, ptr noundef nonnull @D_002EC2C0, ptr noundef nonnull @D_002EC2C0) #7, !dbg !1444
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 368, !dbg !1445
  %127 = addrspacecast ptr addrspace(271) %126 to ptr, !dbg !1446
  call void @Vec4_Copy(ptr noundef %127, ptr noundef nonnull %66) #7, !dbg !1447
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 384, !dbg !1448
  %129 = addrspacecast ptr addrspace(271) %128 to ptr, !dbg !1449
  call void @Vec4_Copy(ptr noundef %129, ptr noundef nonnull @D_002C3440) #7, !dbg !1450
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 240, !dbg !1451
  %131 = addrspacecast ptr addrspace(271) %130 to ptr, !dbg !1452
  call void @Vu0Screen_StoreMtx(ptr noundef %131) #7, !dbg !1453
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 304, !dbg !1454
  %133 = addrspacecast ptr addrspace(271) %132 to ptr, !dbg !1455
  call void @Vu0Clip_StoreMtx(ptr noundef %133) #7, !dbg !1456
  br label %205

134:                                              ; preds = %83
  br i1 %14, label %135, label %181, !dbg !1457

135:                                              ; preds = %134
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 12, !dbg !1458
  %137 = load i16, ptr addrspace(271) %136, align 4, !dbg !1458
  %138 = and i16 %137, 1, !dbg !1459
  %139 = icmp eq i16 %138, 0, !dbg !1460
  br i1 %139, label %205, label %140, !dbg !1461

140:                                              ; preds = %135
  %141 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !1462
  %142 = call ptr @Vu1Pkt_CallProg1(ptr noundef %141) #7, !dbg !1463
  %143 = addrspacecast ptr %142 to ptr addrspace(271), !dbg !1464
    #dbg_value(ptr addrspace(271) %143, !1271, !DIExpression(), !1465)
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 432, !dbg !1466
  store i64 %3, ptr addrspace(271) %144, align 4, !dbg !1465
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 440, !dbg !1467
  store i32 7, ptr addrspace(271) %145, align 4, !dbg !1468
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 444, !dbg !1469
  store i32 0, ptr addrspace(271) %146, align 4, !dbg !1470
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 80, !dbg !1471
  %148 = addrspacecast ptr addrspace(271) %147 to ptr, !dbg !1472
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 80, !dbg !1473
  %150 = addrspacecast ptr addrspace(271) %149 to ptr, !dbg !1474
  call void @Mtx_Copy(ptr noundef %148, ptr noundef %150) #7, !dbg !1475
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 16, !dbg !1476
  %152 = addrspacecast ptr addrspace(271) %151 to ptr, !dbg !1477
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 16, !dbg !1478
  %154 = addrspacecast ptr addrspace(271) %153 to ptr, !dbg !1479
  call void @Mtx_Copy(ptr noundef %152, ptr noundef %154) #7, !dbg !1480
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 144, !dbg !1481
  %156 = addrspacecast ptr addrspace(271) %155 to ptr, !dbg !1482
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 16, !dbg !1483
  %158 = addrspacecast ptr addrspace(271) %157 to ptr, !dbg !1484
  call void @Vec4_Copy(ptr noundef %156, ptr noundef %158) #7, !dbg !1485
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 160, !dbg !1486
  %160 = addrspacecast ptr addrspace(271) %159 to ptr, !dbg !1487
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 32, !dbg !1488
  %162 = addrspacecast ptr addrspace(271) %161 to ptr, !dbg !1489
  call void @Vec4_Copy(ptr noundef %160, ptr noundef %162) #7, !dbg !1490
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 368, !dbg !1491
  store float 1.280000e+02, ptr addrspace(271) %163, align 4, !dbg !1492
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 372, !dbg !1493
  store float 1.280000e+02, ptr addrspace(271) %164, align 4, !dbg !1494
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 376, !dbg !1495
  store float 1.280000e+02, ptr addrspace(271) %165, align 4, !dbg !1496
  %166 = load float, ptr %58, align 4, !dbg !1497
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 380, !dbg !1498
  store float %166, ptr addrspace(271) %167, align 4, !dbg !1499
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 384, !dbg !1500
  store float 1.280000e+02, ptr addrspace(271) %168, align 4, !dbg !1501
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 388, !dbg !1502
  store float 1.280000e+02, ptr addrspace(271) %169, align 4, !dbg !1503
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 392, !dbg !1504
  store float 1.280000e+02, ptr addrspace(271) %170, align 4, !dbg !1505
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 396, !dbg !1506
  store float 1.280000e+02, ptr addrspace(271) %171, align 4, !dbg !1507
  call void @Mtx_Copy(ptr noundef nonnull %10, ptr noundef %154) #7, !dbg !1508
  store float 0.000000e+00, ptr %59, align 4, !dbg !1509, !DIAssignID !1510
    #dbg_assign(float 0.000000e+00, !1229, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !1510, ptr %59, !DIExpression(), !1289)
  store float 0.000000e+00, ptr %60, align 4, !dbg !1511, !DIAssignID !1512
    #dbg_assign(float 0.000000e+00, !1229, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !1512, ptr %60, !DIExpression(), !1289)
  store float 0.000000e+00, ptr %61, align 4, !dbg !1513, !DIAssignID !1514
    #dbg_assign(float 0.000000e+00, !1229, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !1514, ptr %61, !DIExpression(), !1289)
  call void @Mtx_Mul(ptr noundef nonnull %11, ptr noundef nonnull %9, ptr noundef nonnull %10) #7, !dbg !1515
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 176, !dbg !1516
  %173 = addrspacecast ptr addrspace(271) %172 to ptr, !dbg !1517
  call void @Mtx_Copy(ptr noundef %173, ptr noundef nonnull %11) #7, !dbg !1518
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 224, !dbg !1519
  store float 0.000000e+00, ptr addrspace(271) %174, align 4, !dbg !1520
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 228, !dbg !1521
  store float 0.000000e+00, ptr addrspace(271) %175, align 4, !dbg !1522
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 232, !dbg !1523
  store float 0.000000e+00, ptr addrspace(271) %176, align 4, !dbg !1524
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 240, !dbg !1525
  %178 = addrspacecast ptr addrspace(271) %177 to ptr, !dbg !1526
  call void @Vu0Screen_StoreMtx(ptr noundef %178) #7, !dbg !1527
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 304, !dbg !1528
  %180 = addrspacecast ptr addrspace(271) %179 to ptr, !dbg !1529
  call void @Vu0Clip_StoreMtx(ptr noundef %180) #7, !dbg !1530
  br label %205, !dbg !1531

181:                                              ; preds = %134
  br i1 %52, label %182, label %205, !dbg !1532

182:                                              ; preds = %181
  %183 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !1533
  %184 = call ptr @Vu1Pkt_CallProg2(ptr noundef %183) #7, !dbg !1534
  %185 = addrspacecast ptr %184 to ptr addrspace(271), !dbg !1535
    #dbg_value(ptr addrspace(271) %185, !1276, !DIExpression(), !1536)
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 80, !dbg !1537
  %187 = addrspacecast ptr addrspace(271) %186 to ptr, !dbg !1538
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 80, !dbg !1539
  %189 = addrspacecast ptr addrspace(271) %188 to ptr, !dbg !1540
  call void @Mtx_Copy(ptr noundef %187, ptr noundef %189) #7, !dbg !1541
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 16, !dbg !1542
  %191 = addrspacecast ptr addrspace(271) %190 to ptr, !dbg !1543
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 16, !dbg !1544
  %193 = addrspacecast ptr addrspace(271) %192 to ptr, !dbg !1545
  call void @Mtx_Copy(ptr noundef %191, ptr noundef %193) #7, !dbg !1546
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 144, !dbg !1547
  %195 = addrspacecast ptr addrspace(271) %194 to ptr, !dbg !1548
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 16, !dbg !1549
  %197 = addrspacecast ptr addrspace(271) %196 to ptr, !dbg !1550
  call void @Vec4_Copy(ptr noundef %195, ptr noundef %197) #7, !dbg !1551
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 160, !dbg !1552
  %199 = addrspacecast ptr addrspace(271) %198 to ptr, !dbg !1553
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 32, !dbg !1554
  %201 = addrspacecast ptr addrspace(271) %200 to ptr, !dbg !1555
  call void @Vec4_Copy(ptr noundef %199, ptr noundef %201) #7, !dbg !1556
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 176, !dbg !1557
  %203 = addrspacecast ptr addrspace(271) %202 to ptr, !dbg !1558
  call void @Vec4_Copy(ptr noundef %203, ptr noundef nonnull %13) #7, !dbg !1559
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 188, !dbg !1560
  store float 1.280000e+02, ptr addrspace(271) %204, align 4, !dbg !1561
  br label %205, !dbg !1562

205:                                              ; preds = %84, %74, %140, %135, %182, %181, %103, %67
  %206 = phi ptr addrspace(271) [ %69, %67 ], [ %69, %103 ], [ %69, %140 ], [ %69, %135 ], [ %69, %182 ], [ %69, %181 ], [ %69, %74 ], [ %68, %84 ], !dbg !1289
  %207 = phi ptr addrspace(271) [ %70, %67 ], [ %70, %103 ], [ %70, %140 ], [ %70, %135 ], [ %70, %182 ], [ %70, %181 ], [ %70, %74 ], [ %79, %84 ], !dbg !1289
    #dbg_value(ptr addrspace(271) %207, !1234, !DIExpression(), !1289)
    #dbg_value(ptr addrspace(271) %206, !1235, !DIExpression(), !1289)
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 6, !dbg !1563
  %209 = load i16, ptr addrspace(271) %208, align 2, !dbg !1563
  %210 = icmp eq i16 %209, 0, !dbg !1565
  br i1 %210, label %211, label %214, !dbg !1566

211:                                              ; preds = %205
  %212 = load i32, ptr addrspace(271) %68, align 4, !dbg !1567
  %213 = getelementptr inbounds i8, ptr addrspace(271) %68, i32 %212, !dbg !1568
    #dbg_value(ptr addrspace(271) %213, !1236, !DIExpression(), !1289)
  br label %67, !dbg !1380, !llvm.loop !1569

214:                                              ; preds = %205
  %215 = icmp eq ptr addrspace(271) %207, null, !dbg !1571
  br i1 %215, label %257, label %216, !dbg !1572

216:                                              ; preds = %214
  %217 = icmp eq i32 %5, 0, !dbg !1573
  br i1 %217, label %218, label %219, !dbg !1575

218:                                              ; preds = %216
  call void @ObjGs_AddFrameMaskOpaque(i32 noundef %4) #7, !dbg !1576
  br label %219, !dbg !1578

219:                                              ; preds = %218, %216
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %206, i32 10, !dbg !1579
  %221 = load i16, ptr addrspace(271) %220, align 2, !dbg !1579
  %222 = zext i16 %221 to i32, !dbg !1580
    #dbg_value(ptr %0, !1396, !DIExpression(), !1581)
    #dbg_value(i32 %222, !1401, !DIExpression(), !1581)
  %223 = load i32, ptr addrspace(271) %62, align 4, !dbg !1583
  %224 = load i32, ptr addrspace(271) %63, align 4, !dbg !1584
  %225 = call i32 @Port_BloodSurfaceActor(i32 noundef %223, i32 noundef %224) #7, !dbg !1585
    #dbg_value(i32 %225, !1402, !DIExpression(), !1581)
  call void @Port_GsBloodPart(i32 noundef 0, i32 noundef %225, i32 noundef range(i32 -1, 65536) %222) #7, !dbg !1586
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %206, i32 96, !dbg !1587
  %227 = addrspacecast ptr addrspace(271) %226 to ptr, !dbg !1588
  %228 = call ptr @Vu1Pkt_CallProg0(ptr noundef %227) #7, !dbg !1589
  %229 = addrspacecast ptr %228 to ptr addrspace(271), !dbg !1590
    #dbg_value(ptr addrspace(271) %229, !1279, !DIExpression(), !1591)
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %229, i32 80, !dbg !1592
  %231 = addrspacecast ptr addrspace(271) %230 to ptr, !dbg !1593
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 80, !dbg !1594
  %233 = addrspacecast ptr addrspace(271) %232 to ptr, !dbg !1595
  call void @Mtx_Copy(ptr noundef %231, ptr noundef %233) #7, !dbg !1596
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %229, i32 16, !dbg !1597
  %235 = addrspacecast ptr addrspace(271) %234 to ptr, !dbg !1598
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 16, !dbg !1599
  %237 = addrspacecast ptr addrspace(271) %236 to ptr, !dbg !1600
  call void @Mtx_Copy(ptr noundef %235, ptr noundef %237) #7, !dbg !1601
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %229, i32 144, !dbg !1602
  %239 = addrspacecast ptr addrspace(271) %238 to ptr, !dbg !1603
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %206, i32 16, !dbg !1604
  %241 = addrspacecast ptr addrspace(271) %240 to ptr, !dbg !1605
  call void @Vec4_Copy(ptr noundef %239, ptr noundef %241) #7, !dbg !1606
  %242 = getelementptr inbounds nuw i8, ptr addrspace(271) %229, i32 160, !dbg !1607
  %243 = addrspacecast ptr addrspace(271) %242 to ptr, !dbg !1608
  %244 = getelementptr inbounds nuw i8, ptr addrspace(271) %206, i32 32, !dbg !1609
  %245 = addrspacecast ptr addrspace(271) %244 to ptr, !dbg !1610
  call void @Vec4_Copy(ptr noundef %243, ptr noundef %245) #7, !dbg !1611
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %229, i32 176, !dbg !1612
  %247 = addrspacecast ptr addrspace(271) %246 to ptr, !dbg !1613
  call void @Mtx_MakeNormalLight(ptr noundef %247, ptr noundef nonnull %65, ptr noundef nonnull @D_002EC2C0, ptr noundef nonnull @D_002EC2C0) #7, !dbg !1614
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %229, i32 368, !dbg !1615
  %249 = addrspacecast ptr addrspace(271) %248 to ptr, !dbg !1616
  call void @Vec4_Copy(ptr noundef %249, ptr noundef nonnull %66) #7, !dbg !1617
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %229, i32 384, !dbg !1618
  %251 = addrspacecast ptr addrspace(271) %250 to ptr, !dbg !1619
  call void @Vec4_Copy(ptr noundef %251, ptr noundef nonnull @D_002C3440) #7, !dbg !1620
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %229, i32 240, !dbg !1621
  %253 = addrspacecast ptr addrspace(271) %252 to ptr, !dbg !1622
  call void @Vu0Screen_StoreMtx(ptr noundef %253) #7, !dbg !1623
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %229, i32 304, !dbg !1624
  %255 = addrspacecast ptr addrspace(271) %254 to ptr, !dbg !1625
  call void @Vu0Clip_StoreMtx(ptr noundef %255) #7, !dbg !1626
  br i1 %217, label %256, label %257, !dbg !1627

256:                                              ; preds = %219
  call void @ObjGs_AddFrameMaskBlend(i32 noundef %4) #7, !dbg !1629
  br label %257, !dbg !1631

257:                                              ; preds = %219, %256, %214
    #dbg_value(ptr %0, !1396, !DIExpression(), !1632)
    #dbg_value(i32 -1, !1401, !DIExpression(), !1632)
  %258 = load i32, ptr addrspace(271) %62, align 4, !dbg !1634
  %259 = load i32, ptr addrspace(271) %63, align 4, !dbg !1635
  %260 = call i32 @Port_BloodSurfaceActor(i32 noundef %258, i32 noundef %259) #7, !dbg !1636
    #dbg_value(i32 %260, !1402, !DIExpression(), !1632)
  call void @Port_GsBloodPart(i32 noundef 0, i32 noundef %260, i32 noundef -1) #7, !dbg !1637
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #6, !dbg !1638
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #6, !dbg !1638
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #6, !dbg !1638
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #6, !dbg !1638
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #6, !dbg !1638
  ret void, !dbg !1639
}

; Function Attrs: noimplicitfloat
declare !dbg !1640 dso_local void @Mtx_InverseRT(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1643 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1644 dso_local ptr @Vu1Pkt_CallProg0(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1649 dso_local i32 @BtlObj_GetSubState(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1652 dso_local void @Mtx_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1653 dso_local void @Vu0Screen_StoreMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1654 dso_local void @Vu0Clip_StoreMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1655 dso_local ptr @Vu1Pkt_CallProg1(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1658 dso_local void @Mtx_Mul(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1661 dso_local ptr @Vu1Pkt_CallProg2(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1662 dso_local void @ObjGs_AddFrameMaskOpaque(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1665 dso_local void @ObjGs_AddFrameMaskBlend(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 16777215, 1) i32 @ObjDraw_SetLight(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1666 {
  %3 = alloca [16 x i32], align 16, !DIAssignID !1693
  %4 = alloca [16 x i32], align 16, !DIAssignID !1694
  %5 = alloca [24 x i32], align 16, !DIAssignID !1695
  %6 = alloca [16 x i32], align 16, !DIAssignID !1696
  %7 = alloca [16 x i32], align 16, !DIAssignID !1697
  %8 = alloca [24 x i32], align 16, !DIAssignID !1698
  %9 = alloca [16 x i32], align 16, !DIAssignID !1699
  %10 = alloca [16 x i32], align 16, !DIAssignID !1700
  %11 = alloca [24 x i32], align 16, !DIAssignID !1701
  %12 = alloca [24 x i32], align 16, !DIAssignID !1702
  %13 = alloca [16 x i32], align 16, !DIAssignID !1703
  %14 = alloca [16 x i32], align 16, !DIAssignID !1704
  %15 = alloca [24 x i32], align 16, !DIAssignID !1705
  %16 = alloca [16 x i32], align 16, !DIAssignID !1706
  %17 = alloca [16 x i32], align 16, !DIAssignID !1707
  %18 = alloca [24 x i32], align 16, !DIAssignID !1708
  %19 = alloca %struct.Vec4, align 4, !DIAssignID !1709
    #dbg_assign(i1 poison, !1672, !DIExpression(), !1709, ptr %19, !DIExpression(), !1710)
  %20 = alloca %struct.Vec4, align 4, !DIAssignID !1711
    #dbg_assign(i1 poison, !1673, !DIExpression(), !1711, ptr %20, !DIExpression(), !1710)
  %21 = alloca %struct.Mtx44, align 4, !DIAssignID !1712
    #dbg_assign(i1 poison, !1674, !DIExpression(), !1712, ptr %21, !DIExpression(), !1710)
  %22 = alloca float, align 4, !DIAssignID !1713
    #dbg_assign(i1 poison, !1675, !DIExpression(), !1713, ptr %22, !DIExpression(), !1710)
    #dbg_value(ptr %0, !1670, !DIExpression(), !1710)
    #dbg_value(ptr %1, !1671, !DIExpression(), !1710)
  call void @llvm.lifetime.start.p0(ptr nonnull %19) #6, !dbg !1714
  call void @llvm.lifetime.start.p0(ptr nonnull %20) #6, !dbg !1715
  call void @llvm.lifetime.start.p0(ptr nonnull %21) #6, !dbg !1716
  call void @llvm.lifetime.start.p0(ptr nonnull %22) #6, !dbg !1717
    #dbg_value(i32 -16777216, !1676, !DIExpression(), !1710)
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 2624, !dbg !1718
  %24 = addrspacecast ptr %23 to ptr addrspace(271), !dbg !1720
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1720
  %26 = and i32 %25, 6, !dbg !1721
  %27 = icmp eq i32 %26, 6, !dbg !1721
  %28 = select i1 %27, i32 0, i32 -16777216, !dbg !1721
    #dbg_value(i32 %28, !1676, !DIExpression(), !1710)
  %29 = load i32, ptr %1, align 4, !dbg !1722
    #dbg_value(i32 %29, !1677, !DIExpression(), !1710)
  %30 = and i32 %29, 65536, !dbg !1723
  %31 = icmp eq i32 %30, 0, !dbg !1724
  br i1 %31, label %94, label %32, !dbg !1725

32:                                               ; preds = %2
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1726
  tail call void @BtlObjLight_GetDir(ptr noundef nonnull %33) #7, !dbg !1728
    #dbg_assign(i1 poison, !1729, !DIExpression(), !1708, ptr %18, !DIExpression(), !1737)
    #dbg_value(i32 %28, !1734, !DIExpression(), !1737)
    #dbg_value(i32 0, !1735, !DIExpression(), !1737)
  call void @llvm.lifetime.start.p0(ptr nonnull %18) #6, !dbg !1739
  store i32 268435461, ptr %18, align 16, !dbg !1740, !DIAssignID !1741
    #dbg_assign(i32 268435461, !1729, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1741, ptr %18, !DIExpression(), !1737)
  %34 = getelementptr inbounds nuw i8, ptr %18, i64 4, !dbg !1742
  store i32 0, ptr %34, align 4, !dbg !1740, !DIAssignID !1743
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1743, ptr %34, !DIExpression(), !1737)
  %35 = getelementptr inbounds nuw i8, ptr %18, i64 8, !dbg !1742
  store i32 268435456, ptr %35, align 8, !dbg !1740, !DIAssignID !1744
    #dbg_assign(i32 268435456, !1729, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1744, ptr %35, !DIExpression(), !1737)
  %36 = getelementptr inbounds nuw i8, ptr %18, i64 12, !dbg !1742
  store i32 1342177285, ptr %36, align 4, !dbg !1740, !DIAssignID !1745
    #dbg_assign(i32 1342177285, !1729, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1745, ptr %36, !DIExpression(), !1737)
  %37 = getelementptr inbounds nuw i8, ptr %18, i64 16, !dbg !1742
  store i32 32772, ptr %37, align 16, !dbg !1740, !DIAssignID !1746
    #dbg_assign(i32 32772, !1729, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1746, ptr %37, !DIExpression(), !1737)
  %38 = getelementptr inbounds nuw i8, ptr %18, i64 20, !dbg !1742
  store i32 268435456, ptr %38, align 4, !dbg !1740, !DIAssignID !1747
    #dbg_assign(i32 268435456, !1729, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1747, ptr %38, !DIExpression(), !1737)
  %39 = getelementptr inbounds nuw i8, ptr %18, i64 24, !dbg !1742
  store i32 14, ptr %39, align 8, !dbg !1740, !DIAssignID !1748
    #dbg_assign(i32 14, !1729, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1748, ptr %39, !DIExpression(), !1737)
  %40 = getelementptr inbounds nuw i8, ptr %18, i64 28, !dbg !1742
  store i32 0, ptr %40, align 4, !dbg !1740, !DIAssignID !1749
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1749, ptr %40, !DIExpression(), !1737)
  %41 = getelementptr inbounds nuw i8, ptr %18, i64 32, !dbg !1742
  %42 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !1750
  %43 = and i32 %42, 1, !dbg !1751
  %44 = icmp eq i32 %43, 0, !dbg !1752
  %45 = select i1 %44, i32 524400, i32 524288, !dbg !1753
  store i32 %45, ptr %41, align 16, !dbg !1740, !DIAssignID !1754
    #dbg_assign(i32 %45, !1729, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1754, ptr %41, !DIExpression(), !1737)
  %46 = getelementptr inbounds nuw i8, ptr %18, i64 36, !dbg !1742
  store i32 %28, ptr %46, align 4, !dbg !1740, !DIAssignID !1755
    #dbg_assign(i32 %28, !1729, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !1755, ptr %46, !DIExpression(), !1737)
  %47 = getelementptr inbounds nuw i8, ptr %18, i64 40, !dbg !1742
  store i32 76, ptr %47, align 8, !dbg !1740, !DIAssignID !1756
    #dbg_assign(i32 76, !1729, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1756, ptr %47, !DIExpression(), !1737)
  %48 = getelementptr inbounds nuw i8, ptr %18, i64 44, !dbg !1742
  store i32 0, ptr %48, align 4, !dbg !1740, !DIAssignID !1757
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1757, ptr %48, !DIExpression(), !1737)
  %49 = getelementptr inbounds nuw i8, ptr %18, i64 48, !dbg !1742
  store i32 100, ptr %49, align 16, !dbg !1740, !DIAssignID !1758
    #dbg_assign(i32 100, !1729, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !1758, ptr %49, !DIExpression(), !1737)
  %50 = getelementptr inbounds nuw i8, ptr %18, i64 52, !dbg !1742
  store i32 128, ptr %50, align 4, !dbg !1740, !DIAssignID !1759
    #dbg_assign(i32 128, !1729, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !1759, ptr %50, !DIExpression(), !1737)
  %51 = getelementptr inbounds nuw i8, ptr %18, i64 56, !dbg !1742
  store i32 66, ptr %51, align 8, !dbg !1740, !DIAssignID !1760
    #dbg_assign(i32 66, !1729, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !1760, ptr %51, !DIExpression(), !1737)
  %52 = getelementptr inbounds nuw i8, ptr %18, i64 60, !dbg !1742
  store i32 0, ptr %52, align 4, !dbg !1740, !DIAssignID !1761
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !1761, ptr %52, !DIExpression(), !1737)
  %53 = getelementptr inbounds nuw i8, ptr %18, i64 64, !dbg !1742
  store i32 327680, ptr %53, align 16, !dbg !1740, !DIAssignID !1762
    #dbg_assign(i32 327680, !1729, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !1762, ptr %53, !DIExpression(), !1737)
  %54 = getelementptr inbounds nuw i8, ptr %18, i64 68, !dbg !1742
  store i32 0, ptr %54, align 4, !dbg !1740, !DIAssignID !1763
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !1763, ptr %54, !DIExpression(), !1737)
  %55 = getelementptr inbounds nuw i8, ptr %18, i64 72, !dbg !1742
  store i32 71, ptr %55, align 8, !dbg !1740, !DIAssignID !1764
    #dbg_assign(i32 71, !1729, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !1764, ptr %55, !DIExpression(), !1737)
  %56 = getelementptr inbounds nuw i8, ptr %18, i64 76, !dbg !1742
  store i32 0, ptr %56, align 4, !dbg !1740, !DIAssignID !1765
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !1765, ptr %56, !DIExpression(), !1737)
  %57 = getelementptr inbounds nuw i8, ptr %18, i64 80, !dbg !1742
  store i32 0, ptr %57, align 16, !dbg !1740, !DIAssignID !1766
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !1766, ptr %57, !DIExpression(), !1737)
  %58 = getelementptr inbounds nuw i8, ptr %18, i64 84, !dbg !1742
  store i32 0, ptr %58, align 4, !dbg !1740, !DIAssignID !1767
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !1767, ptr %58, !DIExpression(), !1737)
  %59 = getelementptr inbounds nuw i8, ptr %18, i64 88, !dbg !1742
  store i32 74, ptr %59, align 8, !dbg !1740, !DIAssignID !1768
    #dbg_assign(i32 74, !1729, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !1768, ptr %59, !DIExpression(), !1737)
  %60 = getelementptr inbounds nuw i8, ptr %18, i64 92, !dbg !1742
  store i32 0, ptr %60, align 4, !dbg !1740, !DIAssignID !1769
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !1769, ptr %60, !DIExpression(), !1737)
  call void @Dma_AddData(ptr noundef nonnull %18, i32 noundef 96) #7, !dbg !1770
  call void @llvm.lifetime.end.p0(ptr nonnull %18) #6, !dbg !1771
    #dbg_assign(i1 poison, !1772, !DIExpression(), !1707, ptr %17, !DIExpression(), !1780)
    #dbg_value(i32 -16777216, !1777, !DIExpression(), !1780)
    #dbg_value(i64 549755813986, !1778, !DIExpression(), !1780)
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #6, !dbg !1782
  store i32 268435459, ptr %17, align 16, !dbg !1783, !DIAssignID !1784
    #dbg_assign(i32 268435459, !1772, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1784, ptr %17, !DIExpression(), !1780)
  %61 = getelementptr inbounds nuw i8, ptr %17, i64 4, !dbg !1785
  store i32 0, ptr %61, align 4, !dbg !1783, !DIAssignID !1786
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1786, ptr %61, !DIExpression(), !1780)
  %62 = getelementptr inbounds nuw i8, ptr %17, i64 8, !dbg !1785
  store i32 268435456, ptr %62, align 8, !dbg !1783, !DIAssignID !1787
    #dbg_assign(i32 268435456, !1772, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1787, ptr %62, !DIExpression(), !1780)
  %63 = getelementptr inbounds nuw i8, ptr %17, i64 12, !dbg !1785
  store i32 1342177283, ptr %63, align 4, !dbg !1783, !DIAssignID !1788
    #dbg_assign(i32 1342177283, !1772, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1788, ptr %63, !DIExpression(), !1780)
  %64 = getelementptr inbounds nuw i8, ptr %17, i64 16, !dbg !1785
  store i32 32770, ptr %64, align 16, !dbg !1783, !DIAssignID !1789
    #dbg_assign(i32 32770, !1772, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1789, ptr %64, !DIExpression(), !1780)
  %65 = getelementptr inbounds nuw i8, ptr %17, i64 20, !dbg !1785
  store i32 268435456, ptr %65, align 4, !dbg !1783, !DIAssignID !1790
    #dbg_assign(i32 268435456, !1772, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1790, ptr %65, !DIExpression(), !1780)
  %66 = getelementptr inbounds nuw i8, ptr %17, i64 24, !dbg !1785
  store i32 14, ptr %66, align 8, !dbg !1783, !DIAssignID !1791
    #dbg_assign(i32 14, !1772, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1791, ptr %66, !DIExpression(), !1780)
  %67 = getelementptr inbounds nuw i8, ptr %17, i64 28, !dbg !1785
  store i32 0, ptr %67, align 4, !dbg !1783, !DIAssignID !1792
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1792, ptr %67, !DIExpression(), !1780)
  %68 = getelementptr inbounds nuw i8, ptr %17, i64 32, !dbg !1785
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1793, ptr %68, !DIExpression(), !1780)
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !1794, ptr %17, !DIExpression(DW_OP_plus_uconst, 36), !1780)
  %69 = getelementptr inbounds nuw i8, ptr %17, i64 40, !dbg !1785
  store i32 67, ptr %69, align 8, !dbg !1783, !DIAssignID !1795
    #dbg_assign(i32 67, !1772, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1795, ptr %69, !DIExpression(), !1780)
  %70 = getelementptr inbounds nuw i8, ptr %17, i64 44, !dbg !1785
  store i32 0, ptr %70, align 4, !dbg !1783, !DIAssignID !1796
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1796, ptr %70, !DIExpression(), !1780)
  %71 = getelementptr inbounds nuw i8, ptr %17, i64 48, !dbg !1785
  %72 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !1797
  %73 = and i32 %72, 1, !dbg !1798
  %74 = icmp eq i32 %73, 0, !dbg !1799
  %75 = select i1 %74, i32 524400, i32 524288, !dbg !1800
  store i32 %75, ptr %71, align 16, !dbg !1783, !DIAssignID !1801
    #dbg_assign(i32 %75, !1772, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !1801, ptr %71, !DIExpression(), !1780)
  %76 = getelementptr inbounds nuw i8, ptr %17, i64 52, !dbg !1785
  store i32 -16777216, ptr %76, align 4, !dbg !1783, !DIAssignID !1802
    #dbg_assign(i32 -16777216, !1772, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !1802, ptr %76, !DIExpression(), !1780)
  %77 = getelementptr inbounds nuw i8, ptr %17, i64 56, !dbg !1785
  store i32 77, ptr %77, align 8, !dbg !1783, !DIAssignID !1803
    #dbg_assign(i32 77, !1772, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !1803, ptr %77, !DIExpression(), !1780)
  %78 = getelementptr inbounds nuw i8, ptr %17, i64 60, !dbg !1785
  store i32 0, ptr %78, align 4, !dbg !1783, !DIAssignID !1804
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !1804, ptr %78, !DIExpression(), !1780)
  store i64 549755813986, ptr %68, align 16, !dbg !1780, !DIAssignID !1805
    #dbg_assign(i64 549755813986, !1772, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 256, 32), !1805, ptr %68, !DIExpression(), !1780)
    #dbg_assign(i64 549755813986, !1772, !DIExpression(DW_OP_constu, 32, DW_OP_shr, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 288, 32), !1805, ptr %17, !DIExpression(DW_OP_plus_uconst, 36), !1780)
  call void @Dma_AddData(ptr noundef nonnull %17, i32 noundef 64) #7, !dbg !1806
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #6, !dbg !1807
    #dbg_assign(i1 poison, !1808, !DIExpression(), !1706, ptr %16, !DIExpression(), !1815)
    #dbg_value(i32 224, !1813, !DIExpression(), !1815)
    #dbg_value(i32 0, !1814, !DIExpression(), !1815)
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #6, !dbg !1817
  store i32 268435459, ptr %16, align 16, !dbg !1818, !DIAssignID !1819
    #dbg_assign(i32 268435459, !1808, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1819, ptr %16, !DIExpression(), !1815)
  %79 = getelementptr inbounds nuw i8, ptr %16, i64 4, !dbg !1820
  store i32 0, ptr %79, align 4, !dbg !1818, !DIAssignID !1821
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1821, ptr %79, !DIExpression(), !1815)
  %80 = getelementptr inbounds nuw i8, ptr %16, i64 8, !dbg !1820
  store i32 268435456, ptr %80, align 8, !dbg !1818, !DIAssignID !1822
    #dbg_assign(i32 268435456, !1808, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1822, ptr %80, !DIExpression(), !1815)
  %81 = getelementptr inbounds nuw i8, ptr %16, i64 12, !dbg !1820
  store i32 1342177283, ptr %81, align 4, !dbg !1818, !DIAssignID !1823
    #dbg_assign(i32 1342177283, !1808, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1823, ptr %81, !DIExpression(), !1815)
  %82 = getelementptr inbounds nuw i8, ptr %16, i64 16, !dbg !1820
  store i32 32770, ptr %82, align 16, !dbg !1818, !DIAssignID !1824
    #dbg_assign(i32 32770, !1808, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1824, ptr %82, !DIExpression(), !1815)
  %83 = getelementptr inbounds nuw i8, ptr %16, i64 20, !dbg !1820
  store i32 268435456, ptr %83, align 4, !dbg !1818, !DIAssignID !1825
    #dbg_assign(i32 268435456, !1808, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1825, ptr %83, !DIExpression(), !1815)
  %84 = getelementptr inbounds nuw i8, ptr %16, i64 24, !dbg !1820
  store i32 14, ptr %84, align 8, !dbg !1818, !DIAssignID !1826
    #dbg_assign(i32 14, !1808, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1826, ptr %84, !DIExpression(), !1815)
  %85 = getelementptr inbounds nuw i8, ptr %16, i64 28, !dbg !1820
  store i32 0, ptr %85, align 4, !dbg !1818, !DIAssignID !1827
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1827, ptr %85, !DIExpression(), !1815)
  %86 = getelementptr inbounds nuw i8, ptr %16, i64 32, !dbg !1820
  store i32 822083808, ptr %86, align 16, !dbg !1818, !DIAssignID !1828
    #dbg_assign(i32 224, !1808, !DIExpression(DW_OP_constu, 822083584, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 256, 32), !1828, ptr %86, !DIExpression(), !1815)
  %87 = getelementptr inbounds nuw i8, ptr %16, i64 36, !dbg !1820
  store i32 0, ptr %87, align 4, !dbg !1818, !DIAssignID !1829
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !1829, ptr %87, !DIExpression(), !1815)
  %88 = getelementptr inbounds nuw i8, ptr %16, i64 40, !dbg !1820
  store i32 78, ptr %88, align 8, !dbg !1818, !DIAssignID !1830
    #dbg_assign(i32 78, !1808, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1830, ptr %88, !DIExpression(), !1815)
  %89 = getelementptr inbounds nuw i8, ptr %16, i64 44, !dbg !1820
  store i32 0, ptr %89, align 4, !dbg !1818, !DIAssignID !1831
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1831, ptr %89, !DIExpression(), !1815)
  %90 = getelementptr inbounds nuw i8, ptr %16, i64 48, !dbg !1820
  store i32 822083808, ptr %90, align 16, !dbg !1818, !DIAssignID !1832
    #dbg_assign(i32 224, !1808, !DIExpression(DW_OP_constu, 822083584, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 384, 32), !1832, ptr %90, !DIExpression(), !1815)
  %91 = getelementptr inbounds nuw i8, ptr %16, i64 52, !dbg !1820
  store i32 0, ptr %91, align 4, !dbg !1818, !DIAssignID !1833
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !1833, ptr %91, !DIExpression(), !1815)
  %92 = getelementptr inbounds nuw i8, ptr %16, i64 56, !dbg !1820
  store i32 79, ptr %92, align 8, !dbg !1818, !DIAssignID !1834
    #dbg_assign(i32 79, !1808, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !1834, ptr %92, !DIExpression(), !1815)
  %93 = getelementptr inbounds nuw i8, ptr %16, i64 60, !dbg !1820
  store i32 0, ptr %93, align 4, !dbg !1818, !DIAssignID !1835
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !1835, ptr %93, !DIExpression(), !1815)
  call void @Dma_AddData(ptr noundef nonnull %16, i32 noundef 64) #7, !dbg !1836
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #6, !dbg !1837
  br label %513, !dbg !1838

94:                                               ; preds = %2
  %95 = and i32 %29, 131072, !dbg !1839
  %96 = icmp eq i32 %95, 0, !dbg !1840
  br i1 %96, label %169, label %97, !dbg !1841

97:                                               ; preds = %94
  %98 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1842
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 72, !dbg !1842
  %100 = load float, ptr addrspace(271) %99, align 8, !dbg !1844
  %101 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1845
  store float %100, ptr %101, align 4, !dbg !1846
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 88, !dbg !1847
  %103 = load float, ptr addrspace(271) %102, align 8, !dbg !1848
  %104 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !1849
  store float %103, ptr %104, align 4, !dbg !1850
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 104, !dbg !1851
  %106 = load float, ptr addrspace(271) %105, align 8, !dbg !1852
  %107 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !1853
  store float %106, ptr %107, align 4, !dbg !1854
  %108 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !1855
  store float 1.000000e+00, ptr %108, align 4, !dbg !1856
    #dbg_assign(i1 poison, !1729, !DIExpression(), !1705, ptr %15, !DIExpression(), !1857)
    #dbg_value(i32 %28, !1734, !DIExpression(), !1857)
    #dbg_value(i32 0, !1735, !DIExpression(), !1857)
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #6, !dbg !1859
  store i32 268435461, ptr %15, align 16, !dbg !1860, !DIAssignID !1861
    #dbg_assign(i32 268435461, !1729, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1861, ptr %15, !DIExpression(), !1857)
  %109 = getelementptr inbounds nuw i8, ptr %15, i64 4, !dbg !1862
  store i32 0, ptr %109, align 4, !dbg !1860, !DIAssignID !1863
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1863, ptr %109, !DIExpression(), !1857)
  %110 = getelementptr inbounds nuw i8, ptr %15, i64 8, !dbg !1862
  store i32 268435456, ptr %110, align 8, !dbg !1860, !DIAssignID !1864
    #dbg_assign(i32 268435456, !1729, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1864, ptr %110, !DIExpression(), !1857)
  %111 = getelementptr inbounds nuw i8, ptr %15, i64 12, !dbg !1862
  store i32 1342177285, ptr %111, align 4, !dbg !1860, !DIAssignID !1865
    #dbg_assign(i32 1342177285, !1729, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1865, ptr %111, !DIExpression(), !1857)
  %112 = getelementptr inbounds nuw i8, ptr %15, i64 16, !dbg !1862
  store i32 32772, ptr %112, align 16, !dbg !1860, !DIAssignID !1866
    #dbg_assign(i32 32772, !1729, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1866, ptr %112, !DIExpression(), !1857)
  %113 = getelementptr inbounds nuw i8, ptr %15, i64 20, !dbg !1862
  store i32 268435456, ptr %113, align 4, !dbg !1860, !DIAssignID !1867
    #dbg_assign(i32 268435456, !1729, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1867, ptr %113, !DIExpression(), !1857)
  %114 = getelementptr inbounds nuw i8, ptr %15, i64 24, !dbg !1862
  store i32 14, ptr %114, align 8, !dbg !1860, !DIAssignID !1868
    #dbg_assign(i32 14, !1729, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1868, ptr %114, !DIExpression(), !1857)
  %115 = getelementptr inbounds nuw i8, ptr %15, i64 28, !dbg !1862
  store i32 0, ptr %115, align 4, !dbg !1860, !DIAssignID !1869
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1869, ptr %115, !DIExpression(), !1857)
  %116 = getelementptr inbounds nuw i8, ptr %15, i64 32, !dbg !1862
  %117 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !1870
  %118 = and i32 %117, 1, !dbg !1871
  %119 = icmp eq i32 %118, 0, !dbg !1872
  %120 = select i1 %119, i32 524400, i32 524288, !dbg !1873
  store i32 %120, ptr %116, align 16, !dbg !1860, !DIAssignID !1874
    #dbg_assign(i32 %120, !1729, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1874, ptr %116, !DIExpression(), !1857)
  %121 = getelementptr inbounds nuw i8, ptr %15, i64 36, !dbg !1862
  store i32 %28, ptr %121, align 4, !dbg !1860, !DIAssignID !1875
    #dbg_assign(i32 %28, !1729, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !1875, ptr %121, !DIExpression(), !1857)
  %122 = getelementptr inbounds nuw i8, ptr %15, i64 40, !dbg !1862
  store i32 76, ptr %122, align 8, !dbg !1860, !DIAssignID !1876
    #dbg_assign(i32 76, !1729, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1876, ptr %122, !DIExpression(), !1857)
  %123 = getelementptr inbounds nuw i8, ptr %15, i64 44, !dbg !1862
  store i32 0, ptr %123, align 4, !dbg !1860, !DIAssignID !1877
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1877, ptr %123, !DIExpression(), !1857)
  %124 = getelementptr inbounds nuw i8, ptr %15, i64 48, !dbg !1862
  store i32 100, ptr %124, align 16, !dbg !1860, !DIAssignID !1878
    #dbg_assign(i32 100, !1729, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !1878, ptr %124, !DIExpression(), !1857)
  %125 = getelementptr inbounds nuw i8, ptr %15, i64 52, !dbg !1862
  store i32 128, ptr %125, align 4, !dbg !1860, !DIAssignID !1879
    #dbg_assign(i32 128, !1729, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !1879, ptr %125, !DIExpression(), !1857)
  %126 = getelementptr inbounds nuw i8, ptr %15, i64 56, !dbg !1862
  store i32 66, ptr %126, align 8, !dbg !1860, !DIAssignID !1880
    #dbg_assign(i32 66, !1729, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !1880, ptr %126, !DIExpression(), !1857)
  %127 = getelementptr inbounds nuw i8, ptr %15, i64 60, !dbg !1862
  store i32 0, ptr %127, align 4, !dbg !1860, !DIAssignID !1881
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !1881, ptr %127, !DIExpression(), !1857)
  %128 = getelementptr inbounds nuw i8, ptr %15, i64 64, !dbg !1862
  store i32 327680, ptr %128, align 16, !dbg !1860, !DIAssignID !1882
    #dbg_assign(i32 327680, !1729, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !1882, ptr %128, !DIExpression(), !1857)
  %129 = getelementptr inbounds nuw i8, ptr %15, i64 68, !dbg !1862
  store i32 0, ptr %129, align 4, !dbg !1860, !DIAssignID !1883
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !1883, ptr %129, !DIExpression(), !1857)
  %130 = getelementptr inbounds nuw i8, ptr %15, i64 72, !dbg !1862
  store i32 71, ptr %130, align 8, !dbg !1860, !DIAssignID !1884
    #dbg_assign(i32 71, !1729, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !1884, ptr %130, !DIExpression(), !1857)
  %131 = getelementptr inbounds nuw i8, ptr %15, i64 76, !dbg !1862
  store i32 0, ptr %131, align 4, !dbg !1860, !DIAssignID !1885
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !1885, ptr %131, !DIExpression(), !1857)
  %132 = getelementptr inbounds nuw i8, ptr %15, i64 80, !dbg !1862
  store i32 0, ptr %132, align 16, !dbg !1860, !DIAssignID !1886
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !1886, ptr %132, !DIExpression(), !1857)
  %133 = getelementptr inbounds nuw i8, ptr %15, i64 84, !dbg !1862
  store i32 0, ptr %133, align 4, !dbg !1860, !DIAssignID !1887
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !1887, ptr %133, !DIExpression(), !1857)
  %134 = getelementptr inbounds nuw i8, ptr %15, i64 88, !dbg !1862
  store i32 74, ptr %134, align 8, !dbg !1860, !DIAssignID !1888
    #dbg_assign(i32 74, !1729, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !1888, ptr %134, !DIExpression(), !1857)
  %135 = getelementptr inbounds nuw i8, ptr %15, i64 92, !dbg !1862
  store i32 0, ptr %135, align 4, !dbg !1860, !DIAssignID !1889
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !1889, ptr %135, !DIExpression(), !1857)
  call void @Dma_AddData(ptr noundef nonnull %15, i32 noundef 96) #7, !dbg !1890
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #6, !dbg !1891
    #dbg_assign(i1 poison, !1772, !DIExpression(), !1704, ptr %14, !DIExpression(), !1892)
    #dbg_value(i32 -16777216, !1777, !DIExpression(), !1892)
    #dbg_value(i64 549755813986, !1778, !DIExpression(), !1892)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #6, !dbg !1894
  store i32 268435459, ptr %14, align 16, !dbg !1895, !DIAssignID !1896
    #dbg_assign(i32 268435459, !1772, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1896, ptr %14, !DIExpression(), !1892)
  %136 = getelementptr inbounds nuw i8, ptr %14, i64 4, !dbg !1897
  store i32 0, ptr %136, align 4, !dbg !1895, !DIAssignID !1898
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1898, ptr %136, !DIExpression(), !1892)
  %137 = getelementptr inbounds nuw i8, ptr %14, i64 8, !dbg !1897
  store i32 268435456, ptr %137, align 8, !dbg !1895, !DIAssignID !1899
    #dbg_assign(i32 268435456, !1772, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1899, ptr %137, !DIExpression(), !1892)
  %138 = getelementptr inbounds nuw i8, ptr %14, i64 12, !dbg !1897
  store i32 1342177283, ptr %138, align 4, !dbg !1895, !DIAssignID !1900
    #dbg_assign(i32 1342177283, !1772, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1900, ptr %138, !DIExpression(), !1892)
  %139 = getelementptr inbounds nuw i8, ptr %14, i64 16, !dbg !1897
  store i32 32770, ptr %139, align 16, !dbg !1895, !DIAssignID !1901
    #dbg_assign(i32 32770, !1772, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1901, ptr %139, !DIExpression(), !1892)
  %140 = getelementptr inbounds nuw i8, ptr %14, i64 20, !dbg !1897
  store i32 268435456, ptr %140, align 4, !dbg !1895, !DIAssignID !1902
    #dbg_assign(i32 268435456, !1772, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1902, ptr %140, !DIExpression(), !1892)
  %141 = getelementptr inbounds nuw i8, ptr %14, i64 24, !dbg !1897
  store i32 14, ptr %141, align 8, !dbg !1895, !DIAssignID !1903
    #dbg_assign(i32 14, !1772, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1903, ptr %141, !DIExpression(), !1892)
  %142 = getelementptr inbounds nuw i8, ptr %14, i64 28, !dbg !1897
  store i32 0, ptr %142, align 4, !dbg !1895, !DIAssignID !1904
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1904, ptr %142, !DIExpression(), !1892)
  %143 = getelementptr inbounds nuw i8, ptr %14, i64 32, !dbg !1897
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1905, ptr %143, !DIExpression(), !1892)
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !1906, ptr %14, !DIExpression(DW_OP_plus_uconst, 36), !1892)
  %144 = getelementptr inbounds nuw i8, ptr %14, i64 40, !dbg !1897
  store i32 67, ptr %144, align 8, !dbg !1895, !DIAssignID !1907
    #dbg_assign(i32 67, !1772, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1907, ptr %144, !DIExpression(), !1892)
  %145 = getelementptr inbounds nuw i8, ptr %14, i64 44, !dbg !1897
  store i32 0, ptr %145, align 4, !dbg !1895, !DIAssignID !1908
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1908, ptr %145, !DIExpression(), !1892)
  %146 = getelementptr inbounds nuw i8, ptr %14, i64 48, !dbg !1897
  %147 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !1909
  %148 = and i32 %147, 1, !dbg !1910
  %149 = icmp eq i32 %148, 0, !dbg !1911
  %150 = select i1 %149, i32 524400, i32 524288, !dbg !1912
  store i32 %150, ptr %146, align 16, !dbg !1895, !DIAssignID !1913
    #dbg_assign(i32 %150, !1772, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !1913, ptr %146, !DIExpression(), !1892)
  %151 = getelementptr inbounds nuw i8, ptr %14, i64 52, !dbg !1897
  store i32 -16777216, ptr %151, align 4, !dbg !1895, !DIAssignID !1914
    #dbg_assign(i32 -16777216, !1772, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !1914, ptr %151, !DIExpression(), !1892)
  %152 = getelementptr inbounds nuw i8, ptr %14, i64 56, !dbg !1897
  store i32 77, ptr %152, align 8, !dbg !1895, !DIAssignID !1915
    #dbg_assign(i32 77, !1772, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !1915, ptr %152, !DIExpression(), !1892)
  %153 = getelementptr inbounds nuw i8, ptr %14, i64 60, !dbg !1897
  store i32 0, ptr %153, align 4, !dbg !1895, !DIAssignID !1916
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !1916, ptr %153, !DIExpression(), !1892)
  store i64 549755813986, ptr %143, align 16, !dbg !1892, !DIAssignID !1917
    #dbg_assign(i64 549755813986, !1772, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 256, 32), !1917, ptr %143, !DIExpression(), !1892)
    #dbg_assign(i64 549755813986, !1772, !DIExpression(DW_OP_constu, 32, DW_OP_shr, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 288, 32), !1917, ptr %14, !DIExpression(DW_OP_plus_uconst, 36), !1892)
  call void @Dma_AddData(ptr noundef nonnull %14, i32 noundef 64) #7, !dbg !1918
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #6, !dbg !1919
    #dbg_assign(i1 poison, !1808, !DIExpression(), !1703, ptr %13, !DIExpression(), !1920)
    #dbg_value(i32 224, !1813, !DIExpression(), !1920)
    #dbg_value(i32 0, !1814, !DIExpression(), !1920)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #6, !dbg !1922
  store i32 268435459, ptr %13, align 16, !dbg !1923, !DIAssignID !1924
    #dbg_assign(i32 268435459, !1808, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1924, ptr %13, !DIExpression(), !1920)
  %154 = getelementptr inbounds nuw i8, ptr %13, i64 4, !dbg !1925
  store i32 0, ptr %154, align 4, !dbg !1923, !DIAssignID !1926
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1926, ptr %154, !DIExpression(), !1920)
  %155 = getelementptr inbounds nuw i8, ptr %13, i64 8, !dbg !1925
  store i32 268435456, ptr %155, align 8, !dbg !1923, !DIAssignID !1927
    #dbg_assign(i32 268435456, !1808, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1927, ptr %155, !DIExpression(), !1920)
  %156 = getelementptr inbounds nuw i8, ptr %13, i64 12, !dbg !1925
  store i32 1342177283, ptr %156, align 4, !dbg !1923, !DIAssignID !1928
    #dbg_assign(i32 1342177283, !1808, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1928, ptr %156, !DIExpression(), !1920)
  %157 = getelementptr inbounds nuw i8, ptr %13, i64 16, !dbg !1925
  store i32 32770, ptr %157, align 16, !dbg !1923, !DIAssignID !1929
    #dbg_assign(i32 32770, !1808, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1929, ptr %157, !DIExpression(), !1920)
  %158 = getelementptr inbounds nuw i8, ptr %13, i64 20, !dbg !1925
  store i32 268435456, ptr %158, align 4, !dbg !1923, !DIAssignID !1930
    #dbg_assign(i32 268435456, !1808, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1930, ptr %158, !DIExpression(), !1920)
  %159 = getelementptr inbounds nuw i8, ptr %13, i64 24, !dbg !1925
  store i32 14, ptr %159, align 8, !dbg !1923, !DIAssignID !1931
    #dbg_assign(i32 14, !1808, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1931, ptr %159, !DIExpression(), !1920)
  %160 = getelementptr inbounds nuw i8, ptr %13, i64 28, !dbg !1925
  store i32 0, ptr %160, align 4, !dbg !1923, !DIAssignID !1932
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1932, ptr %160, !DIExpression(), !1920)
  %161 = getelementptr inbounds nuw i8, ptr %13, i64 32, !dbg !1925
  store i32 822083808, ptr %161, align 16, !dbg !1923, !DIAssignID !1933
    #dbg_assign(i32 224, !1808, !DIExpression(DW_OP_constu, 822083584, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 256, 32), !1933, ptr %161, !DIExpression(), !1920)
  %162 = getelementptr inbounds nuw i8, ptr %13, i64 36, !dbg !1925
  store i32 0, ptr %162, align 4, !dbg !1923, !DIAssignID !1934
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !1934, ptr %162, !DIExpression(), !1920)
  %163 = getelementptr inbounds nuw i8, ptr %13, i64 40, !dbg !1925
  store i32 78, ptr %163, align 8, !dbg !1923, !DIAssignID !1935
    #dbg_assign(i32 78, !1808, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1935, ptr %163, !DIExpression(), !1920)
  %164 = getelementptr inbounds nuw i8, ptr %13, i64 44, !dbg !1925
  store i32 0, ptr %164, align 4, !dbg !1923, !DIAssignID !1936
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1936, ptr %164, !DIExpression(), !1920)
  %165 = getelementptr inbounds nuw i8, ptr %13, i64 48, !dbg !1925
  store i32 822083808, ptr %165, align 16, !dbg !1923, !DIAssignID !1937
    #dbg_assign(i32 224, !1808, !DIExpression(DW_OP_constu, 822083584, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 384, 32), !1937, ptr %165, !DIExpression(), !1920)
  %166 = getelementptr inbounds nuw i8, ptr %13, i64 52, !dbg !1925
  store i32 0, ptr %166, align 4, !dbg !1923, !DIAssignID !1938
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !1938, ptr %166, !DIExpression(), !1920)
  %167 = getelementptr inbounds nuw i8, ptr %13, i64 56, !dbg !1925
  store i32 79, ptr %167, align 8, !dbg !1923, !DIAssignID !1939
    #dbg_assign(i32 79, !1808, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !1939, ptr %167, !DIExpression(), !1920)
  %168 = getelementptr inbounds nuw i8, ptr %13, i64 60, !dbg !1925
  store i32 0, ptr %168, align 4, !dbg !1923, !DIAssignID !1940
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !1940, ptr %168, !DIExpression(), !1920)
  call void @Dma_AddData(ptr noundef nonnull %13, i32 noundef 64) #7, !dbg !1941
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #6, !dbg !1942
  br label %513, !dbg !1943

169:                                              ; preds = %94
  %170 = and i32 %29, 4194304, !dbg !1944
  %171 = icmp eq i32 %170, 0, !dbg !1945
  br i1 %171, label %314, label %172, !dbg !1946

172:                                              ; preds = %169
  %173 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1947
  %174 = load ptr addrspace(271), ptr %173, align 4, !dbg !1947
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 12, !dbg !1948
  %176 = load i32, ptr addrspace(271) %175, align 4, !dbg !1948
  %177 = and i32 %176, 16777216, !dbg !1949
  %178 = icmp eq i32 %177, 0, !dbg !1950
  br i1 %178, label %218, label %179, !dbg !1951

179:                                              ; preds = %172
  %180 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1952
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 72, !dbg !1952
  %182 = load float, ptr addrspace(271) %181, align 8, !dbg !1954
  %183 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1955
  store float %182, ptr %183, align 4, !dbg !1956
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 88, !dbg !1957
  %185 = load float, ptr addrspace(271) %184, align 8, !dbg !1958
  %186 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !1959
  store float %185, ptr %186, align 4, !dbg !1960
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 104, !dbg !1961
  %188 = load float, ptr addrspace(271) %187, align 8, !dbg !1962
  %189 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !1963
  store float %188, ptr %189, align 4, !dbg !1964
  %190 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !1965
  store float 1.000000e+00, ptr %190, align 4, !dbg !1966
    #dbg_assign(i1 poison, !1729, !DIExpression(), !1702, ptr %12, !DIExpression(), !1967)
    #dbg_value(i32 %28, !1734, !DIExpression(), !1967)
    #dbg_value(i32 0, !1735, !DIExpression(), !1967)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #6, !dbg !1969
  store i32 268435461, ptr %12, align 16, !dbg !1970, !DIAssignID !1971
    #dbg_assign(i32 268435461, !1729, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1971, ptr %12, !DIExpression(), !1967)
  %191 = getelementptr inbounds nuw i8, ptr %12, i64 4, !dbg !1972
  store i32 0, ptr %191, align 4, !dbg !1970, !DIAssignID !1973
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1973, ptr %191, !DIExpression(), !1967)
  %192 = getelementptr inbounds nuw i8, ptr %12, i64 8, !dbg !1972
  store i32 268435456, ptr %192, align 8, !dbg !1970, !DIAssignID !1974
    #dbg_assign(i32 268435456, !1729, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1974, ptr %192, !DIExpression(), !1967)
  %193 = getelementptr inbounds nuw i8, ptr %12, i64 12, !dbg !1972
  store i32 1342177285, ptr %193, align 4, !dbg !1970, !DIAssignID !1975
    #dbg_assign(i32 1342177285, !1729, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1975, ptr %193, !DIExpression(), !1967)
  %194 = getelementptr inbounds nuw i8, ptr %12, i64 16, !dbg !1972
  store i32 32772, ptr %194, align 16, !dbg !1970, !DIAssignID !1976
    #dbg_assign(i32 32772, !1729, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1976, ptr %194, !DIExpression(), !1967)
  %195 = getelementptr inbounds nuw i8, ptr %12, i64 20, !dbg !1972
  store i32 268435456, ptr %195, align 4, !dbg !1970, !DIAssignID !1977
    #dbg_assign(i32 268435456, !1729, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1977, ptr %195, !DIExpression(), !1967)
  %196 = getelementptr inbounds nuw i8, ptr %12, i64 24, !dbg !1972
  store i32 14, ptr %196, align 8, !dbg !1970, !DIAssignID !1978
    #dbg_assign(i32 14, !1729, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1978, ptr %196, !DIExpression(), !1967)
  %197 = getelementptr inbounds nuw i8, ptr %12, i64 28, !dbg !1972
  store i32 0, ptr %197, align 4, !dbg !1970, !DIAssignID !1979
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1979, ptr %197, !DIExpression(), !1967)
  %198 = getelementptr inbounds nuw i8, ptr %12, i64 32, !dbg !1972
  %199 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !1980
  %200 = and i32 %199, 1, !dbg !1981
  %201 = icmp eq i32 %200, 0, !dbg !1982
  %202 = select i1 %201, i32 524400, i32 524288, !dbg !1983
  store i32 %202, ptr %198, align 16, !dbg !1970, !DIAssignID !1984
    #dbg_assign(i32 %202, !1729, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1984, ptr %198, !DIExpression(), !1967)
  %203 = getelementptr inbounds nuw i8, ptr %12, i64 36, !dbg !1972
  store i32 %28, ptr %203, align 4, !dbg !1970, !DIAssignID !1985
    #dbg_assign(i32 %28, !1729, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !1985, ptr %203, !DIExpression(), !1967)
  %204 = getelementptr inbounds nuw i8, ptr %12, i64 40, !dbg !1972
  store i32 76, ptr %204, align 8, !dbg !1970, !DIAssignID !1986
    #dbg_assign(i32 76, !1729, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1986, ptr %204, !DIExpression(), !1967)
  %205 = getelementptr inbounds nuw i8, ptr %12, i64 44, !dbg !1972
  store i32 0, ptr %205, align 4, !dbg !1970, !DIAssignID !1987
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1987, ptr %205, !DIExpression(), !1967)
  %206 = getelementptr inbounds nuw i8, ptr %12, i64 48, !dbg !1972
  store i32 100, ptr %206, align 16, !dbg !1970, !DIAssignID !1988
    #dbg_assign(i32 100, !1729, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !1988, ptr %206, !DIExpression(), !1967)
  %207 = getelementptr inbounds nuw i8, ptr %12, i64 52, !dbg !1972
  store i32 128, ptr %207, align 4, !dbg !1970, !DIAssignID !1989
    #dbg_assign(i32 128, !1729, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !1989, ptr %207, !DIExpression(), !1967)
  %208 = getelementptr inbounds nuw i8, ptr %12, i64 56, !dbg !1972
  store i32 66, ptr %208, align 8, !dbg !1970, !DIAssignID !1990
    #dbg_assign(i32 66, !1729, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !1990, ptr %208, !DIExpression(), !1967)
  %209 = getelementptr inbounds nuw i8, ptr %12, i64 60, !dbg !1972
  store i32 0, ptr %209, align 4, !dbg !1970, !DIAssignID !1991
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !1991, ptr %209, !DIExpression(), !1967)
  %210 = getelementptr inbounds nuw i8, ptr %12, i64 64, !dbg !1972
  store i32 327680, ptr %210, align 16, !dbg !1970, !DIAssignID !1992
    #dbg_assign(i32 327680, !1729, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !1992, ptr %210, !DIExpression(), !1967)
  %211 = getelementptr inbounds nuw i8, ptr %12, i64 68, !dbg !1972
  store i32 0, ptr %211, align 4, !dbg !1970, !DIAssignID !1993
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !1993, ptr %211, !DIExpression(), !1967)
  %212 = getelementptr inbounds nuw i8, ptr %12, i64 72, !dbg !1972
  store i32 71, ptr %212, align 8, !dbg !1970, !DIAssignID !1994
    #dbg_assign(i32 71, !1729, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !1994, ptr %212, !DIExpression(), !1967)
  %213 = getelementptr inbounds nuw i8, ptr %12, i64 76, !dbg !1972
  store i32 0, ptr %213, align 4, !dbg !1970, !DIAssignID !1995
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !1995, ptr %213, !DIExpression(), !1967)
  %214 = getelementptr inbounds nuw i8, ptr %12, i64 80, !dbg !1972
  store i32 0, ptr %214, align 16, !dbg !1970, !DIAssignID !1996
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !1996, ptr %214, !DIExpression(), !1967)
  %215 = getelementptr inbounds nuw i8, ptr %12, i64 84, !dbg !1972
  store i32 0, ptr %215, align 4, !dbg !1970, !DIAssignID !1997
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !1997, ptr %215, !DIExpression(), !1967)
  %216 = getelementptr inbounds nuw i8, ptr %12, i64 88, !dbg !1972
  store i32 74, ptr %216, align 8, !dbg !1970, !DIAssignID !1998
    #dbg_assign(i32 74, !1729, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !1998, ptr %216, !DIExpression(), !1967)
  %217 = getelementptr inbounds nuw i8, ptr %12, i64 92, !dbg !1972
  store i32 0, ptr %217, align 4, !dbg !1970, !DIAssignID !1999
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !1999, ptr %217, !DIExpression(), !1967)
  call void @Dma_AddData(ptr noundef nonnull %12, i32 noundef 96) #7, !dbg !2000
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #6, !dbg !2001
  br label %280, !dbg !2002

218:                                              ; preds = %172
    #dbg_value(float 1.000000e+00, !1678, !DIExpression(), !2003)
  %219 = tail call ptr @BtlObj_GetNode(ptr noundef nonnull %0, i32 noundef 3) #7, !dbg !2004
  %220 = addrspacecast ptr %219 to ptr addrspace(271), !dbg !2005
    #dbg_value(ptr addrspace(271) %220, !1685, !DIExpression(), !2003)
  %221 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !2006
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %221, i32 64, !dbg !2007
  %223 = addrspacecast ptr addrspace(271) %222 to ptr, !dbg !2008
  call void @Mtx_InverseRT(ptr noundef nonnull %21, ptr noundef %223) #7, !dbg !2009
  %224 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2010
    #dbg_value(ptr addrspace(271) poison, !1686, !DIExpression(), !2003)
  %225 = getelementptr inbounds nuw i8, ptr %21, i64 48, !dbg !2011
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 64, !dbg !2012
  %227 = addrspacecast ptr addrspace(271) %226 to ptr, !dbg !2013
  call void @Vec4_Sub(ptr noundef nonnull %19, ptr noundef nonnull %225, ptr noundef %227) #7, !dbg !2014
  call void @Vec3_Normalize(ptr noundef nonnull %19, ptr noundef nonnull %19) #7, !dbg !2015
  %228 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !2016
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %228, i32 64, !dbg !2017
  %230 = load float, ptr addrspace(271) %229, align 16, !dbg !2016
  %231 = fmul float %230, 0x3FE6666660000000, !dbg !2018
  %232 = load float, ptr %19, align 4, !dbg !2019
  %233 = fadd float %232, %231, !dbg !2020
  store float %233, ptr %19, align 4, !dbg !2021, !DIAssignID !2022
    #dbg_assign(float %233, !1672, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2022, ptr %19, !DIExpression(), !1710)
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %228, i32 80, !dbg !2023
  %235 = load float, ptr addrspace(271) %234, align 16, !dbg !2024
  %236 = getelementptr inbounds nuw i8, ptr %19, i64 4, !dbg !2025
  store float %235, ptr %236, align 4, !dbg !2026, !DIAssignID !2027
    #dbg_assign(float %235, !1672, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2027, ptr %236, !DIExpression(), !1710)
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %228, i32 96, !dbg !2028
  %238 = load float, ptr addrspace(271) %237, align 16, !dbg !2028
  %239 = fmul float %238, 0x3FE6666660000000, !dbg !2029
  %240 = getelementptr inbounds nuw i8, ptr %19, i64 8, !dbg !2030
  %241 = load float, ptr %240, align 4, !dbg !2031
  %242 = fadd float %241, %239, !dbg !2032
  store float %242, ptr %240, align 4, !dbg !2033, !DIAssignID !2034
    #dbg_assign(float %242, !1672, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2034, ptr %240, !DIExpression(), !1710)
  %243 = getelementptr inbounds nuw i8, ptr %19, i64 12, !dbg !2035
  store float 1.000000e+00, ptr %243, align 4, !dbg !2036, !DIAssignID !2037
    #dbg_assign(float 1.000000e+00, !1672, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2037, ptr %243, !DIExpression(), !1710)
  call void @Vec3_Normalize(ptr noundef nonnull %19, ptr noundef nonnull %19) #7, !dbg !2038
  call void @Vec3_Scale(ptr noundef nonnull %19, ptr noundef nonnull %19, float noundef 1.000000e+00) #7, !dbg !2039
  call void @BtlObjLight_GetDir(ptr noundef nonnull %20) #7, !dbg !2040
  %244 = load float, ptr %20, align 4, !dbg !2041
  %245 = fmul float %244, 0.000000e+00, !dbg !2042
  store float %245, ptr %20, align 4, !dbg !2043, !DIAssignID !2044
    #dbg_assign(float %245, !1673, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2044, ptr %20, !DIExpression(), !1710)
  %246 = getelementptr inbounds nuw i8, ptr %20, i64 4, !dbg !2045
  %247 = load float, ptr %246, align 4, !dbg !2046
  %248 = fmul float %247, 0.000000e+00, !dbg !2047
  store float %248, ptr %246, align 4, !dbg !2048, !DIAssignID !2049
    #dbg_assign(float %248, !1673, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2049, ptr %246, !DIExpression(), !1710)
  %249 = getelementptr inbounds nuw i8, ptr %20, i64 8, !dbg !2050
  %250 = load float, ptr %249, align 4, !dbg !2051
  %251 = fmul float %250, 0.000000e+00, !dbg !2052
  store float %251, ptr %249, align 4, !dbg !2053, !DIAssignID !2054
    #dbg_assign(float %251, !1673, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2054, ptr %249, !DIExpression(), !1710)
  %252 = getelementptr inbounds nuw i8, ptr %20, i64 12, !dbg !2055
  store float 1.000000e+00, ptr %252, align 4, !dbg !2056, !DIAssignID !2057
    #dbg_assign(float 1.000000e+00, !1673, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2057, ptr %252, !DIExpression(), !1710)
  call void @Vec4_Add(ptr noundef nonnull %224, ptr noundef nonnull %19, ptr noundef nonnull %20) #7, !dbg !2058
  call void @Vec3_Normalize(ptr noundef nonnull %224, ptr noundef nonnull %224) #7, !dbg !2059
    #dbg_assign(i1 poison, !1729, !DIExpression(), !1701, ptr %11, !DIExpression(), !2060)
    #dbg_value(i32 %28, !1734, !DIExpression(), !2060)
    #dbg_value(i32 0, !1735, !DIExpression(), !2060)
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #6, !dbg !2062
  store i32 268435461, ptr %11, align 16, !dbg !2063, !DIAssignID !2064
    #dbg_assign(i32 268435461, !1729, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2064, ptr %11, !DIExpression(), !2060)
  %253 = getelementptr inbounds nuw i8, ptr %11, i64 4, !dbg !2065
  store i32 0, ptr %253, align 4, !dbg !2063, !DIAssignID !2066
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2066, ptr %253, !DIExpression(), !2060)
  %254 = getelementptr inbounds nuw i8, ptr %11, i64 8, !dbg !2065
  store i32 268435456, ptr %254, align 8, !dbg !2063, !DIAssignID !2067
    #dbg_assign(i32 268435456, !1729, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2067, ptr %254, !DIExpression(), !2060)
  %255 = getelementptr inbounds nuw i8, ptr %11, i64 12, !dbg !2065
  store i32 1342177285, ptr %255, align 4, !dbg !2063, !DIAssignID !2068
    #dbg_assign(i32 1342177285, !1729, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2068, ptr %255, !DIExpression(), !2060)
  %256 = getelementptr inbounds nuw i8, ptr %11, i64 16, !dbg !2065
  store i32 32772, ptr %256, align 16, !dbg !2063, !DIAssignID !2069
    #dbg_assign(i32 32772, !1729, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2069, ptr %256, !DIExpression(), !2060)
  %257 = getelementptr inbounds nuw i8, ptr %11, i64 20, !dbg !2065
  store i32 268435456, ptr %257, align 4, !dbg !2063, !DIAssignID !2070
    #dbg_assign(i32 268435456, !1729, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2070, ptr %257, !DIExpression(), !2060)
  %258 = getelementptr inbounds nuw i8, ptr %11, i64 24, !dbg !2065
  store i32 14, ptr %258, align 8, !dbg !2063, !DIAssignID !2071
    #dbg_assign(i32 14, !1729, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2071, ptr %258, !DIExpression(), !2060)
  %259 = getelementptr inbounds nuw i8, ptr %11, i64 28, !dbg !2065
  store i32 0, ptr %259, align 4, !dbg !2063, !DIAssignID !2072
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2072, ptr %259, !DIExpression(), !2060)
  %260 = getelementptr inbounds nuw i8, ptr %11, i64 32, !dbg !2065
  %261 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !2073
  %262 = and i32 %261, 1, !dbg !2074
  %263 = icmp eq i32 %262, 0, !dbg !2075
  %264 = select i1 %263, i32 524400, i32 524288, !dbg !2076
  store i32 %264, ptr %260, align 16, !dbg !2063, !DIAssignID !2077
    #dbg_assign(i32 %264, !1729, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2077, ptr %260, !DIExpression(), !2060)
  %265 = getelementptr inbounds nuw i8, ptr %11, i64 36, !dbg !2065
  store i32 %28, ptr %265, align 4, !dbg !2063, !DIAssignID !2078
    #dbg_assign(i32 %28, !1729, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2078, ptr %265, !DIExpression(), !2060)
  %266 = getelementptr inbounds nuw i8, ptr %11, i64 40, !dbg !2065
  store i32 76, ptr %266, align 8, !dbg !2063, !DIAssignID !2079
    #dbg_assign(i32 76, !1729, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2079, ptr %266, !DIExpression(), !2060)
  %267 = getelementptr inbounds nuw i8, ptr %11, i64 44, !dbg !2065
  store i32 0, ptr %267, align 4, !dbg !2063, !DIAssignID !2080
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2080, ptr %267, !DIExpression(), !2060)
  %268 = getelementptr inbounds nuw i8, ptr %11, i64 48, !dbg !2065
  store i32 100, ptr %268, align 16, !dbg !2063, !DIAssignID !2081
    #dbg_assign(i32 100, !1729, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2081, ptr %268, !DIExpression(), !2060)
  %269 = getelementptr inbounds nuw i8, ptr %11, i64 52, !dbg !2065
  store i32 128, ptr %269, align 4, !dbg !2063, !DIAssignID !2082
    #dbg_assign(i32 128, !1729, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2082, ptr %269, !DIExpression(), !2060)
  %270 = getelementptr inbounds nuw i8, ptr %11, i64 56, !dbg !2065
  store i32 66, ptr %270, align 8, !dbg !2063, !DIAssignID !2083
    #dbg_assign(i32 66, !1729, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2083, ptr %270, !DIExpression(), !2060)
  %271 = getelementptr inbounds nuw i8, ptr %11, i64 60, !dbg !2065
  store i32 0, ptr %271, align 4, !dbg !2063, !DIAssignID !2084
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2084, ptr %271, !DIExpression(), !2060)
  %272 = getelementptr inbounds nuw i8, ptr %11, i64 64, !dbg !2065
  store i32 327680, ptr %272, align 16, !dbg !2063, !DIAssignID !2085
    #dbg_assign(i32 327680, !1729, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !2085, ptr %272, !DIExpression(), !2060)
  %273 = getelementptr inbounds nuw i8, ptr %11, i64 68, !dbg !2065
  store i32 0, ptr %273, align 4, !dbg !2063, !DIAssignID !2086
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !2086, ptr %273, !DIExpression(), !2060)
  %274 = getelementptr inbounds nuw i8, ptr %11, i64 72, !dbg !2065
  store i32 71, ptr %274, align 8, !dbg !2063, !DIAssignID !2087
    #dbg_assign(i32 71, !1729, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !2087, ptr %274, !DIExpression(), !2060)
  %275 = getelementptr inbounds nuw i8, ptr %11, i64 76, !dbg !2065
  store i32 0, ptr %275, align 4, !dbg !2063, !DIAssignID !2088
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !2088, ptr %275, !DIExpression(), !2060)
  %276 = getelementptr inbounds nuw i8, ptr %11, i64 80, !dbg !2065
  store i32 0, ptr %276, align 16, !dbg !2063, !DIAssignID !2089
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !2089, ptr %276, !DIExpression(), !2060)
  %277 = getelementptr inbounds nuw i8, ptr %11, i64 84, !dbg !2065
  store i32 0, ptr %277, align 4, !dbg !2063, !DIAssignID !2090
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !2090, ptr %277, !DIExpression(), !2060)
  %278 = getelementptr inbounds nuw i8, ptr %11, i64 88, !dbg !2065
  store i32 74, ptr %278, align 8, !dbg !2063, !DIAssignID !2091
    #dbg_assign(i32 74, !1729, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !2091, ptr %278, !DIExpression(), !2060)
  %279 = getelementptr inbounds nuw i8, ptr %11, i64 92, !dbg !2065
  store i32 0, ptr %279, align 4, !dbg !2063, !DIAssignID !2092
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !2092, ptr %279, !DIExpression(), !2060)
  call void @Dma_AddData(ptr noundef nonnull %11, i32 noundef 96) #7, !dbg !2093
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #6, !dbg !2094
  br label %280

280:                                              ; preds = %218, %179
    #dbg_assign(i1 poison, !1772, !DIExpression(), !1700, ptr %10, !DIExpression(), !2095)
    #dbg_value(i32 -16777216, !1777, !DIExpression(), !2095)
    #dbg_value(i64 549755813986, !1778, !DIExpression(), !2095)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #6, !dbg !2097
  store i32 268435459, ptr %10, align 16, !dbg !2098, !DIAssignID !2099
    #dbg_assign(i32 268435459, !1772, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2099, ptr %10, !DIExpression(), !2095)
  %281 = getelementptr inbounds nuw i8, ptr %10, i64 4, !dbg !2100
  store i32 0, ptr %281, align 4, !dbg !2098, !DIAssignID !2101
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2101, ptr %281, !DIExpression(), !2095)
  %282 = getelementptr inbounds nuw i8, ptr %10, i64 8, !dbg !2100
  store i32 268435456, ptr %282, align 8, !dbg !2098, !DIAssignID !2102
    #dbg_assign(i32 268435456, !1772, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2102, ptr %282, !DIExpression(), !2095)
  %283 = getelementptr inbounds nuw i8, ptr %10, i64 12, !dbg !2100
  store i32 1342177283, ptr %283, align 4, !dbg !2098, !DIAssignID !2103
    #dbg_assign(i32 1342177283, !1772, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2103, ptr %283, !DIExpression(), !2095)
  %284 = getelementptr inbounds nuw i8, ptr %10, i64 16, !dbg !2100
  store i32 32770, ptr %284, align 16, !dbg !2098, !DIAssignID !2104
    #dbg_assign(i32 32770, !1772, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2104, ptr %284, !DIExpression(), !2095)
  %285 = getelementptr inbounds nuw i8, ptr %10, i64 20, !dbg !2100
  store i32 268435456, ptr %285, align 4, !dbg !2098, !DIAssignID !2105
    #dbg_assign(i32 268435456, !1772, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2105, ptr %285, !DIExpression(), !2095)
  %286 = getelementptr inbounds nuw i8, ptr %10, i64 24, !dbg !2100
  store i32 14, ptr %286, align 8, !dbg !2098, !DIAssignID !2106
    #dbg_assign(i32 14, !1772, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2106, ptr %286, !DIExpression(), !2095)
  %287 = getelementptr inbounds nuw i8, ptr %10, i64 28, !dbg !2100
  store i32 0, ptr %287, align 4, !dbg !2098, !DIAssignID !2107
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2107, ptr %287, !DIExpression(), !2095)
  %288 = getelementptr inbounds nuw i8, ptr %10, i64 32, !dbg !2100
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2108, ptr %288, !DIExpression(), !2095)
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2109, ptr %10, !DIExpression(DW_OP_plus_uconst, 36), !2095)
  %289 = getelementptr inbounds nuw i8, ptr %10, i64 40, !dbg !2100
  store i32 67, ptr %289, align 8, !dbg !2098, !DIAssignID !2110
    #dbg_assign(i32 67, !1772, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2110, ptr %289, !DIExpression(), !2095)
  %290 = getelementptr inbounds nuw i8, ptr %10, i64 44, !dbg !2100
  store i32 0, ptr %290, align 4, !dbg !2098, !DIAssignID !2111
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2111, ptr %290, !DIExpression(), !2095)
  %291 = getelementptr inbounds nuw i8, ptr %10, i64 48, !dbg !2100
  %292 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !2112
  %293 = and i32 %292, 1, !dbg !2113
  %294 = icmp eq i32 %293, 0, !dbg !2114
  %295 = select i1 %294, i32 524400, i32 524288, !dbg !2115
  store i32 %295, ptr %291, align 16, !dbg !2098, !DIAssignID !2116
    #dbg_assign(i32 %295, !1772, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2116, ptr %291, !DIExpression(), !2095)
  %296 = getelementptr inbounds nuw i8, ptr %10, i64 52, !dbg !2100
  store i32 -16777216, ptr %296, align 4, !dbg !2098, !DIAssignID !2117
    #dbg_assign(i32 -16777216, !1772, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2117, ptr %296, !DIExpression(), !2095)
  %297 = getelementptr inbounds nuw i8, ptr %10, i64 56, !dbg !2100
  store i32 77, ptr %297, align 8, !dbg !2098, !DIAssignID !2118
    #dbg_assign(i32 77, !1772, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2118, ptr %297, !DIExpression(), !2095)
  %298 = getelementptr inbounds nuw i8, ptr %10, i64 60, !dbg !2100
  store i32 0, ptr %298, align 4, !dbg !2098, !DIAssignID !2119
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2119, ptr %298, !DIExpression(), !2095)
  store i64 549755813986, ptr %288, align 16, !dbg !2095, !DIAssignID !2120
    #dbg_assign(i64 549755813986, !1772, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 256, 32), !2120, ptr %288, !DIExpression(), !2095)
    #dbg_assign(i64 549755813986, !1772, !DIExpression(DW_OP_constu, 32, DW_OP_shr, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 288, 32), !2120, ptr %10, !DIExpression(DW_OP_plus_uconst, 36), !2095)
  call void @Dma_AddData(ptr noundef nonnull %10, i32 noundef 64) #7, !dbg !2121
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #6, !dbg !2122
    #dbg_assign(i1 poison, !1808, !DIExpression(), !1699, ptr %9, !DIExpression(), !2123)
    #dbg_value(i32 224, !1813, !DIExpression(), !2123)
    #dbg_value(i32 0, !1814, !DIExpression(), !2123)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #6, !dbg !2125
  store i32 268435459, ptr %9, align 16, !dbg !2126, !DIAssignID !2127
    #dbg_assign(i32 268435459, !1808, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2127, ptr %9, !DIExpression(), !2123)
  %299 = getelementptr inbounds nuw i8, ptr %9, i64 4, !dbg !2128
  store i32 0, ptr %299, align 4, !dbg !2126, !DIAssignID !2129
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2129, ptr %299, !DIExpression(), !2123)
  %300 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !2128
  store i32 268435456, ptr %300, align 8, !dbg !2126, !DIAssignID !2130
    #dbg_assign(i32 268435456, !1808, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2130, ptr %300, !DIExpression(), !2123)
  %301 = getelementptr inbounds nuw i8, ptr %9, i64 12, !dbg !2128
  store i32 1342177283, ptr %301, align 4, !dbg !2126, !DIAssignID !2131
    #dbg_assign(i32 1342177283, !1808, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2131, ptr %301, !DIExpression(), !2123)
  %302 = getelementptr inbounds nuw i8, ptr %9, i64 16, !dbg !2128
  store i32 32770, ptr %302, align 16, !dbg !2126, !DIAssignID !2132
    #dbg_assign(i32 32770, !1808, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2132, ptr %302, !DIExpression(), !2123)
  %303 = getelementptr inbounds nuw i8, ptr %9, i64 20, !dbg !2128
  store i32 268435456, ptr %303, align 4, !dbg !2126, !DIAssignID !2133
    #dbg_assign(i32 268435456, !1808, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2133, ptr %303, !DIExpression(), !2123)
  %304 = getelementptr inbounds nuw i8, ptr %9, i64 24, !dbg !2128
  store i32 14, ptr %304, align 8, !dbg !2126, !DIAssignID !2134
    #dbg_assign(i32 14, !1808, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2134, ptr %304, !DIExpression(), !2123)
  %305 = getelementptr inbounds nuw i8, ptr %9, i64 28, !dbg !2128
  store i32 0, ptr %305, align 4, !dbg !2126, !DIAssignID !2135
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2135, ptr %305, !DIExpression(), !2123)
  %306 = getelementptr inbounds nuw i8, ptr %9, i64 32, !dbg !2128
  store i32 822083808, ptr %306, align 16, !dbg !2126, !DIAssignID !2136
    #dbg_assign(i32 224, !1808, !DIExpression(DW_OP_constu, 822083584, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 256, 32), !2136, ptr %306, !DIExpression(), !2123)
  %307 = getelementptr inbounds nuw i8, ptr %9, i64 36, !dbg !2128
  store i32 0, ptr %307, align 4, !dbg !2126, !DIAssignID !2137
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2137, ptr %307, !DIExpression(), !2123)
  %308 = getelementptr inbounds nuw i8, ptr %9, i64 40, !dbg !2128
  store i32 78, ptr %308, align 8, !dbg !2126, !DIAssignID !2138
    #dbg_assign(i32 78, !1808, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2138, ptr %308, !DIExpression(), !2123)
  %309 = getelementptr inbounds nuw i8, ptr %9, i64 44, !dbg !2128
  store i32 0, ptr %309, align 4, !dbg !2126, !DIAssignID !2139
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2139, ptr %309, !DIExpression(), !2123)
  %310 = getelementptr inbounds nuw i8, ptr %9, i64 48, !dbg !2128
  store i32 822083808, ptr %310, align 16, !dbg !2126, !DIAssignID !2140
    #dbg_assign(i32 224, !1808, !DIExpression(DW_OP_constu, 822083584, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 384, 32), !2140, ptr %310, !DIExpression(), !2123)
  %311 = getelementptr inbounds nuw i8, ptr %9, i64 52, !dbg !2128
  store i32 0, ptr %311, align 4, !dbg !2126, !DIAssignID !2141
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2141, ptr %311, !DIExpression(), !2123)
  %312 = getelementptr inbounds nuw i8, ptr %9, i64 56, !dbg !2128
  store i32 79, ptr %312, align 8, !dbg !2126, !DIAssignID !2142
    #dbg_assign(i32 79, !1808, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2142, ptr %312, !DIExpression(), !2123)
  %313 = getelementptr inbounds nuw i8, ptr %9, i64 60, !dbg !2128
  store i32 0, ptr %313, align 4, !dbg !2126, !DIAssignID !2143
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2143, ptr %313, !DIExpression(), !2123)
  call void @Dma_AddData(ptr noundef nonnull %9, i32 noundef 64) #7, !dbg !2144
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #6, !dbg !2145
  br label %513, !dbg !2146

314:                                              ; preds = %169
  %315 = and i32 %29, 524288, !dbg !2147
  %316 = icmp eq i32 %315, 0, !dbg !2148
  br i1 %316, label %401, label %317, !dbg !2149

317:                                              ; preds = %314
  %318 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !2150
  %319 = getelementptr inbounds nuw i8, ptr addrspace(271) %318, i32 64, !dbg !2152
  %320 = load float, ptr addrspace(271) %319, align 16, !dbg !2150
  %321 = getelementptr inbounds nuw i8, ptr addrspace(271) %318, i32 72, !dbg !2153
  %322 = load float, ptr addrspace(271) %321, align 8, !dbg !2153
  %323 = fmul float %322, 0x3FE6666660000000, !dbg !2154
  %324 = fsub float %323, %320, !dbg !2155
  %325 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2156
  store float %324, ptr %325, align 4, !dbg !2157
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %318, i32 80, !dbg !2158
  %327 = load float, ptr addrspace(271) %326, align 16, !dbg !2158
  %328 = getelementptr inbounds nuw i8, ptr addrspace(271) %318, i32 88, !dbg !2159
  %329 = load float, ptr addrspace(271) %328, align 8, !dbg !2159
  %330 = fmul float %329, 0x3FE6666660000000, !dbg !2160
  %331 = fsub float %330, %327, !dbg !2161
  %332 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !2162
  store float %331, ptr %332, align 4, !dbg !2163
  %333 = getelementptr inbounds nuw i8, ptr addrspace(271) %318, i32 96, !dbg !2164
  %334 = load float, ptr addrspace(271) %333, align 16, !dbg !2164
  %335 = getelementptr inbounds nuw i8, ptr addrspace(271) %318, i32 104, !dbg !2165
  %336 = load float, ptr addrspace(271) %335, align 8, !dbg !2165
  %337 = fmul float %336, 0x3FE6666660000000, !dbg !2166
  %338 = fsub float %337, %334, !dbg !2167
  %339 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !2168
  store float %338, ptr %339, align 4, !dbg !2169
  %340 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !2170
  store float 1.000000e+00, ptr %340, align 4, !dbg !2171
  tail call void @Vec3_Normalize(ptr noundef nonnull %325, ptr noundef nonnull %325) #7, !dbg !2172
    #dbg_assign(i1 poison, !1729, !DIExpression(), !1698, ptr %8, !DIExpression(), !2173)
    #dbg_value(i32 %28, !1734, !DIExpression(), !2173)
    #dbg_value(i32 0, !1735, !DIExpression(), !2173)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #6, !dbg !2175
  store i32 268435461, ptr %8, align 16, !dbg !2176, !DIAssignID !2177
    #dbg_assign(i32 268435461, !1729, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2177, ptr %8, !DIExpression(), !2173)
  %341 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !2178
  store i32 0, ptr %341, align 4, !dbg !2176, !DIAssignID !2179
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2179, ptr %341, !DIExpression(), !2173)
  %342 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !2178
  store i32 268435456, ptr %342, align 8, !dbg !2176, !DIAssignID !2180
    #dbg_assign(i32 268435456, !1729, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2180, ptr %342, !DIExpression(), !2173)
  %343 = getelementptr inbounds nuw i8, ptr %8, i64 12, !dbg !2178
  store i32 1342177285, ptr %343, align 4, !dbg !2176, !DIAssignID !2181
    #dbg_assign(i32 1342177285, !1729, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2181, ptr %343, !DIExpression(), !2173)
  %344 = getelementptr inbounds nuw i8, ptr %8, i64 16, !dbg !2178
  store i32 32772, ptr %344, align 16, !dbg !2176, !DIAssignID !2182
    #dbg_assign(i32 32772, !1729, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2182, ptr %344, !DIExpression(), !2173)
  %345 = getelementptr inbounds nuw i8, ptr %8, i64 20, !dbg !2178
  store i32 268435456, ptr %345, align 4, !dbg !2176, !DIAssignID !2183
    #dbg_assign(i32 268435456, !1729, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2183, ptr %345, !DIExpression(), !2173)
  %346 = getelementptr inbounds nuw i8, ptr %8, i64 24, !dbg !2178
  store i32 14, ptr %346, align 8, !dbg !2176, !DIAssignID !2184
    #dbg_assign(i32 14, !1729, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2184, ptr %346, !DIExpression(), !2173)
  %347 = getelementptr inbounds nuw i8, ptr %8, i64 28, !dbg !2178
  store i32 0, ptr %347, align 4, !dbg !2176, !DIAssignID !2185
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2185, ptr %347, !DIExpression(), !2173)
  %348 = getelementptr inbounds nuw i8, ptr %8, i64 32, !dbg !2178
  %349 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !2186
  %350 = and i32 %349, 1, !dbg !2187
  %351 = icmp eq i32 %350, 0, !dbg !2188
  %352 = select i1 %351, i32 524400, i32 524288, !dbg !2189
  store i32 %352, ptr %348, align 16, !dbg !2176, !DIAssignID !2190
    #dbg_assign(i32 %352, !1729, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2190, ptr %348, !DIExpression(), !2173)
  %353 = getelementptr inbounds nuw i8, ptr %8, i64 36, !dbg !2178
  store i32 %28, ptr %353, align 4, !dbg !2176, !DIAssignID !2191
    #dbg_assign(i32 %28, !1729, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2191, ptr %353, !DIExpression(), !2173)
  %354 = getelementptr inbounds nuw i8, ptr %8, i64 40, !dbg !2178
  store i32 76, ptr %354, align 8, !dbg !2176, !DIAssignID !2192
    #dbg_assign(i32 76, !1729, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2192, ptr %354, !DIExpression(), !2173)
  %355 = getelementptr inbounds nuw i8, ptr %8, i64 44, !dbg !2178
  store i32 0, ptr %355, align 4, !dbg !2176, !DIAssignID !2193
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2193, ptr %355, !DIExpression(), !2173)
  %356 = getelementptr inbounds nuw i8, ptr %8, i64 48, !dbg !2178
  store i32 100, ptr %356, align 16, !dbg !2176, !DIAssignID !2194
    #dbg_assign(i32 100, !1729, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2194, ptr %356, !DIExpression(), !2173)
  %357 = getelementptr inbounds nuw i8, ptr %8, i64 52, !dbg !2178
  store i32 128, ptr %357, align 4, !dbg !2176, !DIAssignID !2195
    #dbg_assign(i32 128, !1729, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2195, ptr %357, !DIExpression(), !2173)
  %358 = getelementptr inbounds nuw i8, ptr %8, i64 56, !dbg !2178
  store i32 66, ptr %358, align 8, !dbg !2176, !DIAssignID !2196
    #dbg_assign(i32 66, !1729, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2196, ptr %358, !DIExpression(), !2173)
  %359 = getelementptr inbounds nuw i8, ptr %8, i64 60, !dbg !2178
  store i32 0, ptr %359, align 4, !dbg !2176, !DIAssignID !2197
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2197, ptr %359, !DIExpression(), !2173)
  %360 = getelementptr inbounds nuw i8, ptr %8, i64 64, !dbg !2178
  store i32 327680, ptr %360, align 16, !dbg !2176, !DIAssignID !2198
    #dbg_assign(i32 327680, !1729, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !2198, ptr %360, !DIExpression(), !2173)
  %361 = getelementptr inbounds nuw i8, ptr %8, i64 68, !dbg !2178
  store i32 0, ptr %361, align 4, !dbg !2176, !DIAssignID !2199
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !2199, ptr %361, !DIExpression(), !2173)
  %362 = getelementptr inbounds nuw i8, ptr %8, i64 72, !dbg !2178
  store i32 71, ptr %362, align 8, !dbg !2176, !DIAssignID !2200
    #dbg_assign(i32 71, !1729, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !2200, ptr %362, !DIExpression(), !2173)
  %363 = getelementptr inbounds nuw i8, ptr %8, i64 76, !dbg !2178
  store i32 0, ptr %363, align 4, !dbg !2176, !DIAssignID !2201
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !2201, ptr %363, !DIExpression(), !2173)
  %364 = getelementptr inbounds nuw i8, ptr %8, i64 80, !dbg !2178
  store i32 0, ptr %364, align 16, !dbg !2176, !DIAssignID !2202
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !2202, ptr %364, !DIExpression(), !2173)
  %365 = getelementptr inbounds nuw i8, ptr %8, i64 84, !dbg !2178
  store i32 0, ptr %365, align 4, !dbg !2176, !DIAssignID !2203
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !2203, ptr %365, !DIExpression(), !2173)
  %366 = getelementptr inbounds nuw i8, ptr %8, i64 88, !dbg !2178
  store i32 74, ptr %366, align 8, !dbg !2176, !DIAssignID !2204
    #dbg_assign(i32 74, !1729, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !2204, ptr %366, !DIExpression(), !2173)
  %367 = getelementptr inbounds nuw i8, ptr %8, i64 92, !dbg !2178
  store i32 0, ptr %367, align 4, !dbg !2176, !DIAssignID !2205
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !2205, ptr %367, !DIExpression(), !2173)
  call void @Dma_AddData(ptr noundef nonnull %8, i32 noundef 96) #7, !dbg !2206
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #6, !dbg !2207
    #dbg_assign(i1 poison, !1772, !DIExpression(), !1697, ptr %7, !DIExpression(), !2208)
    #dbg_value(i32 -16777216, !1777, !DIExpression(), !2208)
    #dbg_value(i64 549755813960, !1778, !DIExpression(), !2208)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #6, !dbg !2210
  store i32 268435459, ptr %7, align 16, !dbg !2211, !DIAssignID !2212
    #dbg_assign(i32 268435459, !1772, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2212, ptr %7, !DIExpression(), !2208)
  %368 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !2213
  store i32 0, ptr %368, align 4, !dbg !2211, !DIAssignID !2214
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2214, ptr %368, !DIExpression(), !2208)
  %369 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !2213
  store i32 268435456, ptr %369, align 8, !dbg !2211, !DIAssignID !2215
    #dbg_assign(i32 268435456, !1772, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2215, ptr %369, !DIExpression(), !2208)
  %370 = getelementptr inbounds nuw i8, ptr %7, i64 12, !dbg !2213
  store i32 1342177283, ptr %370, align 4, !dbg !2211, !DIAssignID !2216
    #dbg_assign(i32 1342177283, !1772, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2216, ptr %370, !DIExpression(), !2208)
  %371 = getelementptr inbounds nuw i8, ptr %7, i64 16, !dbg !2213
  store i32 32770, ptr %371, align 16, !dbg !2211, !DIAssignID !2217
    #dbg_assign(i32 32770, !1772, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2217, ptr %371, !DIExpression(), !2208)
  %372 = getelementptr inbounds nuw i8, ptr %7, i64 20, !dbg !2213
  store i32 268435456, ptr %372, align 4, !dbg !2211, !DIAssignID !2218
    #dbg_assign(i32 268435456, !1772, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2218, ptr %372, !DIExpression(), !2208)
  %373 = getelementptr inbounds nuw i8, ptr %7, i64 24, !dbg !2213
  store i32 14, ptr %373, align 8, !dbg !2211, !DIAssignID !2219
    #dbg_assign(i32 14, !1772, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2219, ptr %373, !DIExpression(), !2208)
  %374 = getelementptr inbounds nuw i8, ptr %7, i64 28, !dbg !2213
  store i32 0, ptr %374, align 4, !dbg !2211, !DIAssignID !2220
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2220, ptr %374, !DIExpression(), !2208)
  %375 = getelementptr inbounds nuw i8, ptr %7, i64 32, !dbg !2213
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2221, ptr %375, !DIExpression(), !2208)
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2222, ptr %7, !DIExpression(DW_OP_plus_uconst, 36), !2208)
  %376 = getelementptr inbounds nuw i8, ptr %7, i64 40, !dbg !2213
  store i32 67, ptr %376, align 8, !dbg !2211, !DIAssignID !2223
    #dbg_assign(i32 67, !1772, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2223, ptr %376, !DIExpression(), !2208)
  %377 = getelementptr inbounds nuw i8, ptr %7, i64 44, !dbg !2213
  store i32 0, ptr %377, align 4, !dbg !2211, !DIAssignID !2224
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2224, ptr %377, !DIExpression(), !2208)
  %378 = getelementptr inbounds nuw i8, ptr %7, i64 48, !dbg !2213
  %379 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !2225
  %380 = and i32 %379, 1, !dbg !2226
  %381 = icmp eq i32 %380, 0, !dbg !2227
  %382 = select i1 %381, i32 524400, i32 524288, !dbg !2228
  store i32 %382, ptr %378, align 16, !dbg !2211, !DIAssignID !2229
    #dbg_assign(i32 %382, !1772, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2229, ptr %378, !DIExpression(), !2208)
  %383 = getelementptr inbounds nuw i8, ptr %7, i64 52, !dbg !2213
  store i32 -16777216, ptr %383, align 4, !dbg !2211, !DIAssignID !2230
    #dbg_assign(i32 -16777216, !1772, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2230, ptr %383, !DIExpression(), !2208)
  %384 = getelementptr inbounds nuw i8, ptr %7, i64 56, !dbg !2213
  store i32 77, ptr %384, align 8, !dbg !2211, !DIAssignID !2231
    #dbg_assign(i32 77, !1772, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2231, ptr %384, !DIExpression(), !2208)
  %385 = getelementptr inbounds nuw i8, ptr %7, i64 60, !dbg !2213
  store i32 0, ptr %385, align 4, !dbg !2211, !DIAssignID !2232
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2232, ptr %385, !DIExpression(), !2208)
  store i64 549755813960, ptr %375, align 16, !dbg !2208, !DIAssignID !2233
    #dbg_assign(i64 549755813960, !1772, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 256, 32), !2233, ptr %375, !DIExpression(), !2208)
    #dbg_assign(i64 549755813960, !1772, !DIExpression(DW_OP_constu, 32, DW_OP_shr, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 288, 32), !2233, ptr %7, !DIExpression(DW_OP_plus_uconst, 36), !2208)
  call void @Dma_AddData(ptr noundef nonnull %7, i32 noundef 64) #7, !dbg !2234
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #6, !dbg !2235
    #dbg_assign(i1 poison, !1808, !DIExpression(), !1696, ptr %6, !DIExpression(), !2236)
    #dbg_value(i32 224, !1813, !DIExpression(), !2236)
    #dbg_value(i32 0, !1814, !DIExpression(), !2236)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #6, !dbg !2238
  store i32 268435459, ptr %6, align 16, !dbg !2239, !DIAssignID !2240
    #dbg_assign(i32 268435459, !1808, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2240, ptr %6, !DIExpression(), !2236)
  %386 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !2241
  store i32 0, ptr %386, align 4, !dbg !2239, !DIAssignID !2242
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2242, ptr %386, !DIExpression(), !2236)
  %387 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !2241
  store i32 268435456, ptr %387, align 8, !dbg !2239, !DIAssignID !2243
    #dbg_assign(i32 268435456, !1808, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2243, ptr %387, !DIExpression(), !2236)
  %388 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !2241
  store i32 1342177283, ptr %388, align 4, !dbg !2239, !DIAssignID !2244
    #dbg_assign(i32 1342177283, !1808, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2244, ptr %388, !DIExpression(), !2236)
  %389 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !2241
  store i32 32770, ptr %389, align 16, !dbg !2239, !DIAssignID !2245
    #dbg_assign(i32 32770, !1808, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2245, ptr %389, !DIExpression(), !2236)
  %390 = getelementptr inbounds nuw i8, ptr %6, i64 20, !dbg !2241
  store i32 268435456, ptr %390, align 4, !dbg !2239, !DIAssignID !2246
    #dbg_assign(i32 268435456, !1808, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2246, ptr %390, !DIExpression(), !2236)
  %391 = getelementptr inbounds nuw i8, ptr %6, i64 24, !dbg !2241
  store i32 14, ptr %391, align 8, !dbg !2239, !DIAssignID !2247
    #dbg_assign(i32 14, !1808, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2247, ptr %391, !DIExpression(), !2236)
  %392 = getelementptr inbounds nuw i8, ptr %6, i64 28, !dbg !2241
  store i32 0, ptr %392, align 4, !dbg !2239, !DIAssignID !2248
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2248, ptr %392, !DIExpression(), !2236)
  %393 = getelementptr inbounds nuw i8, ptr %6, i64 32, !dbg !2241
  store i32 822083808, ptr %393, align 16, !dbg !2239, !DIAssignID !2249
    #dbg_assign(i32 224, !1808, !DIExpression(DW_OP_constu, 822083584, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 256, 32), !2249, ptr %393, !DIExpression(), !2236)
  %394 = getelementptr inbounds nuw i8, ptr %6, i64 36, !dbg !2241
  store i32 0, ptr %394, align 4, !dbg !2239, !DIAssignID !2250
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2250, ptr %394, !DIExpression(), !2236)
  %395 = getelementptr inbounds nuw i8, ptr %6, i64 40, !dbg !2241
  store i32 78, ptr %395, align 8, !dbg !2239, !DIAssignID !2251
    #dbg_assign(i32 78, !1808, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2251, ptr %395, !DIExpression(), !2236)
  %396 = getelementptr inbounds nuw i8, ptr %6, i64 44, !dbg !2241
  store i32 0, ptr %396, align 4, !dbg !2239, !DIAssignID !2252
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2252, ptr %396, !DIExpression(), !2236)
  %397 = getelementptr inbounds nuw i8, ptr %6, i64 48, !dbg !2241
  store i32 822083808, ptr %397, align 16, !dbg !2239, !DIAssignID !2253
    #dbg_assign(i32 224, !1808, !DIExpression(DW_OP_constu, 822083584, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 384, 32), !2253, ptr %397, !DIExpression(), !2236)
  %398 = getelementptr inbounds nuw i8, ptr %6, i64 52, !dbg !2241
  store i32 0, ptr %398, align 4, !dbg !2239, !DIAssignID !2254
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2254, ptr %398, !DIExpression(), !2236)
  %399 = getelementptr inbounds nuw i8, ptr %6, i64 56, !dbg !2241
  store i32 79, ptr %399, align 8, !dbg !2239, !DIAssignID !2255
    #dbg_assign(i32 79, !1808, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2255, ptr %399, !DIExpression(), !2236)
  %400 = getelementptr inbounds nuw i8, ptr %6, i64 60, !dbg !2241
  store i32 0, ptr %400, align 4, !dbg !2239, !DIAssignID !2256
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2256, ptr %400, !DIExpression(), !2236)
  call void @Dma_AddData(ptr noundef nonnull %6, i32 noundef 64) #7, !dbg !2257
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #6, !dbg !2258
  br label %513, !dbg !2259

401:                                              ; preds = %314
  %402 = and i32 %29, 262144, !dbg !2260
  %403 = icmp eq i32 %402, 0, !dbg !2261
  br i1 %403, label %506, label %404, !dbg !2262

404:                                              ; preds = %401
  %405 = call i32 @BtlObjFade_Get(ptr noundef %0, ptr noundef nonnull %22) #7, !dbg !2263
  %406 = icmp eq i32 %405, 0, !dbg !2265
  br i1 %406, label %407, label %408, !dbg !2266

407:                                              ; preds = %404
  store float 0.000000e+00, ptr %22, align 4, !dbg !2267, !DIAssignID !2269
    #dbg_assign(float 0.000000e+00, !1675, !DIExpression(), !2269, ptr %22, !DIExpression(), !1710)
  br label %408, !dbg !2270

408:                                              ; preds = %407, %404
  %409 = call ptr @BtlObj_GetNode(ptr noundef %0, i32 noundef 3) #7, !dbg !2271
  %410 = addrspacecast ptr %409 to ptr addrspace(271), !dbg !2272
    #dbg_value(ptr addrspace(271) %410, !1687, !DIExpression(), !2273)
    #dbg_value(float 1.000000e+00, !1692, !DIExpression(), !2273)
  %411 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !2274
  %412 = getelementptr inbounds nuw i8, ptr addrspace(271) %411, i32 64, !dbg !2275
  %413 = addrspacecast ptr addrspace(271) %412 to ptr, !dbg !2276
  call void @Mtx_InverseRT(ptr noundef nonnull %21, ptr noundef %413) #7, !dbg !2277
  %414 = getelementptr inbounds nuw i8, ptr %21, i64 48, !dbg !2278
  %415 = getelementptr inbounds nuw i8, ptr addrspace(271) %410, i32 64, !dbg !2279
  %416 = addrspacecast ptr addrspace(271) %415 to ptr, !dbg !2280
  call void @Vec4_Sub(ptr noundef nonnull %19, ptr noundef nonnull %414, ptr noundef %416) #7, !dbg !2281
  %417 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2282
    #dbg_value(ptr addrspace(271) poison, !1691, !DIExpression(), !2273)
  call void @Vec3_Normalize(ptr noundef nonnull %19, ptr noundef nonnull %19) #7, !dbg !2283
  %418 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !2284
  %419 = getelementptr inbounds nuw i8, ptr addrspace(271) %418, i32 64, !dbg !2285
  %420 = load float, ptr addrspace(271) %419, align 16, !dbg !2284
  %421 = fmul float %420, 0x3FE6666660000000, !dbg !2286
  %422 = load float, ptr %19, align 4, !dbg !2287
  %423 = fadd float %422, %421, !dbg !2288
  store float %423, ptr %19, align 4, !dbg !2289, !DIAssignID !2290
    #dbg_assign(float %423, !1672, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2290, ptr %19, !DIExpression(), !1710)
  %424 = getelementptr inbounds nuw i8, ptr addrspace(271) %418, i32 80, !dbg !2291
  %425 = load float, ptr addrspace(271) %424, align 16, !dbg !2292
  %426 = getelementptr inbounds nuw i8, ptr %19, i64 4, !dbg !2293
  store float %425, ptr %426, align 4, !dbg !2294, !DIAssignID !2295
    #dbg_assign(float %425, !1672, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2295, ptr %426, !DIExpression(), !1710)
  %427 = getelementptr inbounds nuw i8, ptr addrspace(271) %418, i32 96, !dbg !2296
  %428 = load float, ptr addrspace(271) %427, align 16, !dbg !2296
  %429 = fmul float %428, 0x3FE6666660000000, !dbg !2297
  %430 = getelementptr inbounds nuw i8, ptr %19, i64 8, !dbg !2298
  %431 = load float, ptr %430, align 4, !dbg !2299
  %432 = fadd float %431, %429, !dbg !2300
  store float %432, ptr %430, align 4, !dbg !2301, !DIAssignID !2302
    #dbg_assign(float %432, !1672, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2302, ptr %430, !DIExpression(), !1710)
  %433 = getelementptr inbounds nuw i8, ptr %19, i64 12, !dbg !2303
  store float 1.000000e+00, ptr %433, align 4, !dbg !2304, !DIAssignID !2305
    #dbg_assign(float 1.000000e+00, !1672, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2305, ptr %433, !DIExpression(), !1710)
  call void @Vec3_Normalize(ptr noundef nonnull %19, ptr noundef nonnull %19) #7, !dbg !2306
  %434 = load float, ptr %22, align 4, !dbg !2307
  call void @Vec3_Scale(ptr noundef nonnull %19, ptr noundef nonnull %19, float noundef %434) #7, !dbg !2308
  call void @BtlObjLight_GetDir(ptr noundef nonnull %20) #7, !dbg !2309
  %435 = load float, ptr %22, align 4, !dbg !2310
  %436 = fsub float 1.000000e+00, %435, !dbg !2311
  %437 = load float, ptr %20, align 4, !dbg !2312
  %438 = fmul float %437, %436, !dbg !2313
  store float %438, ptr %20, align 4, !dbg !2314, !DIAssignID !2315
    #dbg_assign(float %438, !1673, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2315, ptr %20, !DIExpression(), !1710)
  %439 = getelementptr inbounds nuw i8, ptr %20, i64 4, !dbg !2316
  %440 = load float, ptr %439, align 4, !dbg !2317
  %441 = fmul float %436, %440, !dbg !2318
  store float %441, ptr %439, align 4, !dbg !2319, !DIAssignID !2320
    #dbg_assign(float %441, !1673, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2320, ptr %439, !DIExpression(), !1710)
  %442 = getelementptr inbounds nuw i8, ptr %20, i64 8, !dbg !2321
  %443 = load float, ptr %442, align 4, !dbg !2322
  %444 = fmul float %436, %443, !dbg !2323
  store float %444, ptr %442, align 4, !dbg !2324, !DIAssignID !2325
    #dbg_assign(float %444, !1673, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2325, ptr %442, !DIExpression(), !1710)
  %445 = getelementptr inbounds nuw i8, ptr %20, i64 12, !dbg !2326
  store float 1.000000e+00, ptr %445, align 4, !dbg !2327, !DIAssignID !2328
    #dbg_assign(float 1.000000e+00, !1673, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2328, ptr %445, !DIExpression(), !1710)
  call void @Vec4_Add(ptr noundef nonnull %417, ptr noundef nonnull %19, ptr noundef nonnull %20) #7, !dbg !2329
  call void @Vec3_Normalize(ptr noundef nonnull %417, ptr noundef nonnull %417) #7, !dbg !2330
    #dbg_assign(i1 poison, !1729, !DIExpression(), !1695, ptr %5, !DIExpression(), !2331)
    #dbg_value(i32 %28, !1734, !DIExpression(), !2331)
    #dbg_value(i32 0, !1735, !DIExpression(), !2331)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !2333
  store i32 268435461, ptr %5, align 16, !dbg !2334, !DIAssignID !2335
    #dbg_assign(i32 268435461, !1729, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2335, ptr %5, !DIExpression(), !2331)
  %446 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !2336
  store i32 0, ptr %446, align 4, !dbg !2334, !DIAssignID !2337
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2337, ptr %446, !DIExpression(), !2331)
  %447 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !2336
  store i32 268435456, ptr %447, align 8, !dbg !2334, !DIAssignID !2338
    #dbg_assign(i32 268435456, !1729, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2338, ptr %447, !DIExpression(), !2331)
  %448 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !2336
  store i32 1342177285, ptr %448, align 4, !dbg !2334, !DIAssignID !2339
    #dbg_assign(i32 1342177285, !1729, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2339, ptr %448, !DIExpression(), !2331)
  %449 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !2336
  store i32 32772, ptr %449, align 16, !dbg !2334, !DIAssignID !2340
    #dbg_assign(i32 32772, !1729, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2340, ptr %449, !DIExpression(), !2331)
  %450 = getelementptr inbounds nuw i8, ptr %5, i64 20, !dbg !2336
  store i32 268435456, ptr %450, align 4, !dbg !2334, !DIAssignID !2341
    #dbg_assign(i32 268435456, !1729, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2341, ptr %450, !DIExpression(), !2331)
  %451 = getelementptr inbounds nuw i8, ptr %5, i64 24, !dbg !2336
  store i32 14, ptr %451, align 8, !dbg !2334, !DIAssignID !2342
    #dbg_assign(i32 14, !1729, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2342, ptr %451, !DIExpression(), !2331)
  %452 = getelementptr inbounds nuw i8, ptr %5, i64 28, !dbg !2336
  store i32 0, ptr %452, align 4, !dbg !2334, !DIAssignID !2343
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2343, ptr %452, !DIExpression(), !2331)
  %453 = getelementptr inbounds nuw i8, ptr %5, i64 32, !dbg !2336
  %454 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !2344
  %455 = and i32 %454, 1, !dbg !2345
  %456 = icmp eq i32 %455, 0, !dbg !2346
  %457 = select i1 %456, i32 524400, i32 524288, !dbg !2347
  store i32 %457, ptr %453, align 16, !dbg !2334, !DIAssignID !2348
    #dbg_assign(i32 %457, !1729, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2348, ptr %453, !DIExpression(), !2331)
  %458 = getelementptr inbounds nuw i8, ptr %5, i64 36, !dbg !2336
  store i32 %28, ptr %458, align 4, !dbg !2334, !DIAssignID !2349
    #dbg_assign(i32 %28, !1729, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2349, ptr %458, !DIExpression(), !2331)
  %459 = getelementptr inbounds nuw i8, ptr %5, i64 40, !dbg !2336
  store i32 76, ptr %459, align 8, !dbg !2334, !DIAssignID !2350
    #dbg_assign(i32 76, !1729, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2350, ptr %459, !DIExpression(), !2331)
  %460 = getelementptr inbounds nuw i8, ptr %5, i64 44, !dbg !2336
  store i32 0, ptr %460, align 4, !dbg !2334, !DIAssignID !2351
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2351, ptr %460, !DIExpression(), !2331)
  %461 = getelementptr inbounds nuw i8, ptr %5, i64 48, !dbg !2336
  store i32 100, ptr %461, align 16, !dbg !2334, !DIAssignID !2352
    #dbg_assign(i32 100, !1729, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2352, ptr %461, !DIExpression(), !2331)
  %462 = getelementptr inbounds nuw i8, ptr %5, i64 52, !dbg !2336
  store i32 128, ptr %462, align 4, !dbg !2334, !DIAssignID !2353
    #dbg_assign(i32 128, !1729, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2353, ptr %462, !DIExpression(), !2331)
  %463 = getelementptr inbounds nuw i8, ptr %5, i64 56, !dbg !2336
  store i32 66, ptr %463, align 8, !dbg !2334, !DIAssignID !2354
    #dbg_assign(i32 66, !1729, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2354, ptr %463, !DIExpression(), !2331)
  %464 = getelementptr inbounds nuw i8, ptr %5, i64 60, !dbg !2336
  store i32 0, ptr %464, align 4, !dbg !2334, !DIAssignID !2355
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2355, ptr %464, !DIExpression(), !2331)
  %465 = getelementptr inbounds nuw i8, ptr %5, i64 64, !dbg !2336
  store i32 327680, ptr %465, align 16, !dbg !2334, !DIAssignID !2356
    #dbg_assign(i32 327680, !1729, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !2356, ptr %465, !DIExpression(), !2331)
  %466 = getelementptr inbounds nuw i8, ptr %5, i64 68, !dbg !2336
  store i32 0, ptr %466, align 4, !dbg !2334, !DIAssignID !2357
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !2357, ptr %466, !DIExpression(), !2331)
  %467 = getelementptr inbounds nuw i8, ptr %5, i64 72, !dbg !2336
  store i32 71, ptr %467, align 8, !dbg !2334, !DIAssignID !2358
    #dbg_assign(i32 71, !1729, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !2358, ptr %467, !DIExpression(), !2331)
  %468 = getelementptr inbounds nuw i8, ptr %5, i64 76, !dbg !2336
  store i32 0, ptr %468, align 4, !dbg !2334, !DIAssignID !2359
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !2359, ptr %468, !DIExpression(), !2331)
  %469 = getelementptr inbounds nuw i8, ptr %5, i64 80, !dbg !2336
  store i32 0, ptr %469, align 16, !dbg !2334, !DIAssignID !2360
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !2360, ptr %469, !DIExpression(), !2331)
  %470 = getelementptr inbounds nuw i8, ptr %5, i64 84, !dbg !2336
  store i32 0, ptr %470, align 4, !dbg !2334, !DIAssignID !2361
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !2361, ptr %470, !DIExpression(), !2331)
  %471 = getelementptr inbounds nuw i8, ptr %5, i64 88, !dbg !2336
  store i32 74, ptr %471, align 8, !dbg !2334, !DIAssignID !2362
    #dbg_assign(i32 74, !1729, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !2362, ptr %471, !DIExpression(), !2331)
  %472 = getelementptr inbounds nuw i8, ptr %5, i64 92, !dbg !2336
  store i32 0, ptr %472, align 4, !dbg !2334, !DIAssignID !2363
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !2363, ptr %472, !DIExpression(), !2331)
  call void @Dma_AddData(ptr noundef nonnull %5, i32 noundef 96) #7, !dbg !2364
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !2365
    #dbg_assign(i1 poison, !1772, !DIExpression(), !1694, ptr %4, !DIExpression(), !2366)
    #dbg_value(i32 -16777216, !1777, !DIExpression(), !2366)
    #dbg_value(i64 549755813986, !1778, !DIExpression(), !2366)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !2368
  store i32 268435459, ptr %4, align 16, !dbg !2369, !DIAssignID !2370
    #dbg_assign(i32 268435459, !1772, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2370, ptr %4, !DIExpression(), !2366)
  %473 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !2371
  store i32 0, ptr %473, align 4, !dbg !2369, !DIAssignID !2372
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2372, ptr %473, !DIExpression(), !2366)
  %474 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !2371
  store i32 268435456, ptr %474, align 8, !dbg !2369, !DIAssignID !2373
    #dbg_assign(i32 268435456, !1772, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2373, ptr %474, !DIExpression(), !2366)
  %475 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !2371
  store i32 1342177283, ptr %475, align 4, !dbg !2369, !DIAssignID !2374
    #dbg_assign(i32 1342177283, !1772, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2374, ptr %475, !DIExpression(), !2366)
  %476 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !2371
  store i32 32770, ptr %476, align 16, !dbg !2369, !DIAssignID !2375
    #dbg_assign(i32 32770, !1772, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2375, ptr %476, !DIExpression(), !2366)
  %477 = getelementptr inbounds nuw i8, ptr %4, i64 20, !dbg !2371
  store i32 268435456, ptr %477, align 4, !dbg !2369, !DIAssignID !2376
    #dbg_assign(i32 268435456, !1772, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2376, ptr %477, !DIExpression(), !2366)
  %478 = getelementptr inbounds nuw i8, ptr %4, i64 24, !dbg !2371
  store i32 14, ptr %478, align 8, !dbg !2369, !DIAssignID !2377
    #dbg_assign(i32 14, !1772, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2377, ptr %478, !DIExpression(), !2366)
  %479 = getelementptr inbounds nuw i8, ptr %4, i64 28, !dbg !2371
  store i32 0, ptr %479, align 4, !dbg !2369, !DIAssignID !2378
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2378, ptr %479, !DIExpression(), !2366)
  %480 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !2371
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2379, ptr %480, !DIExpression(), !2366)
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2380, ptr %4, !DIExpression(DW_OP_plus_uconst, 36), !2366)
  %481 = getelementptr inbounds nuw i8, ptr %4, i64 40, !dbg !2371
  store i32 67, ptr %481, align 8, !dbg !2369, !DIAssignID !2381
    #dbg_assign(i32 67, !1772, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2381, ptr %481, !DIExpression(), !2366)
  %482 = getelementptr inbounds nuw i8, ptr %4, i64 44, !dbg !2371
  store i32 0, ptr %482, align 4, !dbg !2369, !DIAssignID !2382
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2382, ptr %482, !DIExpression(), !2366)
  %483 = getelementptr inbounds nuw i8, ptr %4, i64 48, !dbg !2371
  %484 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !2383
  %485 = and i32 %484, 1, !dbg !2384
  %486 = icmp eq i32 %485, 0, !dbg !2385
  %487 = select i1 %486, i32 524400, i32 524288, !dbg !2386
  store i32 %487, ptr %483, align 16, !dbg !2369, !DIAssignID !2387
    #dbg_assign(i32 %487, !1772, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2387, ptr %483, !DIExpression(), !2366)
  %488 = getelementptr inbounds nuw i8, ptr %4, i64 52, !dbg !2371
  store i32 -16777216, ptr %488, align 4, !dbg !2369, !DIAssignID !2388
    #dbg_assign(i32 -16777216, !1772, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2388, ptr %488, !DIExpression(), !2366)
  %489 = getelementptr inbounds nuw i8, ptr %4, i64 56, !dbg !2371
  store i32 77, ptr %489, align 8, !dbg !2369, !DIAssignID !2389
    #dbg_assign(i32 77, !1772, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2389, ptr %489, !DIExpression(), !2366)
  %490 = getelementptr inbounds nuw i8, ptr %4, i64 60, !dbg !2371
  store i32 0, ptr %490, align 4, !dbg !2369, !DIAssignID !2390
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2390, ptr %490, !DIExpression(), !2366)
  store i64 549755813986, ptr %480, align 16, !dbg !2366, !DIAssignID !2391
    #dbg_assign(i64 549755813986, !1772, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 256, 32), !2391, ptr %480, !DIExpression(), !2366)
    #dbg_assign(i64 549755813986, !1772, !DIExpression(DW_OP_constu, 32, DW_OP_shr, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 288, 32), !2391, ptr %4, !DIExpression(DW_OP_plus_uconst, 36), !2366)
  call void @Dma_AddData(ptr noundef nonnull %4, i32 noundef 64) #7, !dbg !2392
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !2393
    #dbg_assign(i1 poison, !1808, !DIExpression(), !1693, ptr %3, !DIExpression(), !2394)
    #dbg_value(i32 224, !1813, !DIExpression(), !2394)
    #dbg_value(i32 0, !1814, !DIExpression(), !2394)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !2396
  store i32 268435459, ptr %3, align 16, !dbg !2397, !DIAssignID !2398
    #dbg_assign(i32 268435459, !1808, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2398, ptr %3, !DIExpression(), !2394)
  %491 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2399
  store i32 0, ptr %491, align 4, !dbg !2397, !DIAssignID !2400
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2400, ptr %491, !DIExpression(), !2394)
  %492 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !2399
  store i32 268435456, ptr %492, align 8, !dbg !2397, !DIAssignID !2401
    #dbg_assign(i32 268435456, !1808, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2401, ptr %492, !DIExpression(), !2394)
  %493 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !2399
  store i32 1342177283, ptr %493, align 4, !dbg !2397, !DIAssignID !2402
    #dbg_assign(i32 1342177283, !1808, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2402, ptr %493, !DIExpression(), !2394)
  %494 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !2399
  store i32 32770, ptr %494, align 16, !dbg !2397, !DIAssignID !2403
    #dbg_assign(i32 32770, !1808, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2403, ptr %494, !DIExpression(), !2394)
  %495 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !2399
  store i32 268435456, ptr %495, align 4, !dbg !2397, !DIAssignID !2404
    #dbg_assign(i32 268435456, !1808, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2404, ptr %495, !DIExpression(), !2394)
  %496 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !2399
  store i32 14, ptr %496, align 8, !dbg !2397, !DIAssignID !2405
    #dbg_assign(i32 14, !1808, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2405, ptr %496, !DIExpression(), !2394)
  %497 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !2399
  store i32 0, ptr %497, align 4, !dbg !2397, !DIAssignID !2406
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2406, ptr %497, !DIExpression(), !2394)
  %498 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !2399
  store i32 822083808, ptr %498, align 16, !dbg !2397, !DIAssignID !2407
    #dbg_assign(i32 224, !1808, !DIExpression(DW_OP_constu, 822083584, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 256, 32), !2407, ptr %498, !DIExpression(), !2394)
  %499 = getelementptr inbounds nuw i8, ptr %3, i64 36, !dbg !2399
  store i32 0, ptr %499, align 4, !dbg !2397, !DIAssignID !2408
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2408, ptr %499, !DIExpression(), !2394)
  %500 = getelementptr inbounds nuw i8, ptr %3, i64 40, !dbg !2399
  store i32 78, ptr %500, align 8, !dbg !2397, !DIAssignID !2409
    #dbg_assign(i32 78, !1808, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2409, ptr %500, !DIExpression(), !2394)
  %501 = getelementptr inbounds nuw i8, ptr %3, i64 44, !dbg !2399
  store i32 0, ptr %501, align 4, !dbg !2397, !DIAssignID !2410
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2410, ptr %501, !DIExpression(), !2394)
  %502 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !2399
  store i32 822083808, ptr %502, align 16, !dbg !2397, !DIAssignID !2411
    #dbg_assign(i32 224, !1808, !DIExpression(DW_OP_constu, 822083584, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 384, 32), !2411, ptr %502, !DIExpression(), !2394)
  %503 = getelementptr inbounds nuw i8, ptr %3, i64 52, !dbg !2399
  store i32 0, ptr %503, align 4, !dbg !2397, !DIAssignID !2412
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2412, ptr %503, !DIExpression(), !2394)
  %504 = getelementptr inbounds nuw i8, ptr %3, i64 56, !dbg !2399
  store i32 79, ptr %504, align 8, !dbg !2397, !DIAssignID !2413
    #dbg_assign(i32 79, !1808, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2413, ptr %504, !DIExpression(), !2394)
  %505 = getelementptr inbounds nuw i8, ptr %3, i64 60, !dbg !2399
  store i32 0, ptr %505, align 4, !dbg !2397, !DIAssignID !2414
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2414, ptr %505, !DIExpression(), !2394)
  call void @Dma_AddData(ptr noundef nonnull %3, i32 noundef 64) #7, !dbg !2415
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !2416
  br label %513, !dbg !2417

506:                                              ; preds = %401
  %507 = and i32 %29, 1048576, !dbg !2418
  %508 = icmp eq i32 %507, 0, !dbg !2420
  %509 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2421
  tail call void @BtlObjLight_GetDir(ptr noundef nonnull %509) #7, !dbg !2421
  br i1 %508, label %512, label %510, !dbg !2422

510:                                              ; preds = %506
  %511 = or disjoint i32 %28, 16777215, !dbg !2423
    #dbg_value(i32 %511, !1676, !DIExpression(), !1710)
  tail call void @ObjGs_AddFrame1(i32 noundef %511, i32 poison) #8, !dbg !2425
  tail call void @ObjGs_AddFrame2Alpha(i32 noundef -1, i64 noundef 549755813986) #8, !dbg !2426
  tail call void @ObjGs_AddZbufBoth(i32 noundef 224, i32 noundef 0) #8, !dbg !2427
  br label %513, !dbg !2428

512:                                              ; preds = %506
  tail call void @ObjGs_AddFrame1(i32 noundef 16777215, i32 poison) #8, !dbg !2429
  tail call void @ObjGs_AddFrame2Alpha(i32 noundef -1, i64 noundef 549755813986) #8, !dbg !2431
  tail call void @ObjGs_AddZbufBoth(i32 noundef 224, i32 noundef 1) #8, !dbg !2432
  br label %513

513:                                              ; preds = %97, %317, %510, %512, %408, %280, %32
  %514 = phi i32 [ %28, %32 ], [ %28, %97 ], [ %28, %280 ], [ %28, %317 ], [ %28, %408 ], [ %511, %510 ], [ %28, %512 ], !dbg !1710
    #dbg_value(i32 %514, !1676, !DIExpression(), !1710)
  call void @llvm.lifetime.end.p0(ptr nonnull %22) #6, !dbg !2433
  call void @llvm.lifetime.end.p0(ptr nonnull %21) #6, !dbg !2433
  call void @llvm.lifetime.end.p0(ptr nonnull %20) #6, !dbg !2433
  call void @llvm.lifetime.end.p0(ptr nonnull %19) #6, !dbg !2433
  ret i32 %514, !dbg !2434
}

; Function Attrs: noimplicitfloat
declare !dbg !2435 dso_local void @BtlObjLight_GetDir(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjGs_AddFrame1(i32 noundef %0, i32 %1) local_unnamed_addr #0 !dbg !1730 {
  %3 = alloca [24 x i32], align 16, !DIAssignID !2438
    #dbg_assign(i1 poison, !1729, !DIExpression(), !2438, ptr %3, !DIExpression(), !2439)
    #dbg_value(i32 %0, !1734, !DIExpression(), !2439)
    #dbg_value(i32 poison, !1735, !DIExpression(), !2439)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !2440
  store i32 268435461, ptr %3, align 16, !dbg !2441, !DIAssignID !2442
    #dbg_assign(i32 268435461, !1729, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2442, ptr %3, !DIExpression(), !2439)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2443
  store i32 0, ptr %4, align 4, !dbg !2441, !DIAssignID !2444
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2444, ptr %4, !DIExpression(), !2439)
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !2443
  store i32 268435456, ptr %5, align 8, !dbg !2441, !DIAssignID !2445
    #dbg_assign(i32 268435456, !1729, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2445, ptr %5, !DIExpression(), !2439)
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !2443
  store i32 1342177285, ptr %6, align 4, !dbg !2441, !DIAssignID !2446
    #dbg_assign(i32 1342177285, !1729, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2446, ptr %6, !DIExpression(), !2439)
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !2443
  store i32 32772, ptr %7, align 16, !dbg !2441, !DIAssignID !2447
    #dbg_assign(i32 32772, !1729, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2447, ptr %7, !DIExpression(), !2439)
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !2443
  store i32 268435456, ptr %8, align 4, !dbg !2441, !DIAssignID !2448
    #dbg_assign(i32 268435456, !1729, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2448, ptr %8, !DIExpression(), !2439)
  %9 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !2443
  store i32 14, ptr %9, align 8, !dbg !2441, !DIAssignID !2449
    #dbg_assign(i32 14, !1729, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2449, ptr %9, !DIExpression(), !2439)
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !2443
  store i32 0, ptr %10, align 4, !dbg !2441, !DIAssignID !2450
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2450, ptr %10, !DIExpression(), !2439)
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !2443
  %12 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !2451
  %13 = and i32 %12, 1, !dbg !2452
  %14 = icmp eq i32 %13, 0, !dbg !2453
  %15 = select i1 %14, i32 524400, i32 524288, !dbg !2454
  store i32 %15, ptr %11, align 16, !dbg !2441, !DIAssignID !2455
    #dbg_assign(i32 %15, !1729, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2455, ptr %11, !DIExpression(), !2439)
  %16 = getelementptr inbounds nuw i8, ptr %3, i64 36, !dbg !2443
  store i32 %0, ptr %16, align 4, !dbg !2441, !DIAssignID !2456
    #dbg_assign(i32 %0, !1729, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2456, ptr %16, !DIExpression(), !2439)
  %17 = getelementptr inbounds nuw i8, ptr %3, i64 40, !dbg !2443
  store i32 76, ptr %17, align 8, !dbg !2441, !DIAssignID !2457
    #dbg_assign(i32 76, !1729, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2457, ptr %17, !DIExpression(), !2439)
  %18 = getelementptr inbounds nuw i8, ptr %3, i64 44, !dbg !2443
  store i32 0, ptr %18, align 4, !dbg !2441, !DIAssignID !2458
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2458, ptr %18, !DIExpression(), !2439)
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !2443
  store i32 100, ptr %19, align 16, !dbg !2441, !DIAssignID !2459
    #dbg_assign(i32 100, !1729, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2459, ptr %19, !DIExpression(), !2439)
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 52, !dbg !2443
  store i32 128, ptr %20, align 4, !dbg !2441, !DIAssignID !2460
    #dbg_assign(i32 128, !1729, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2460, ptr %20, !DIExpression(), !2439)
  %21 = getelementptr inbounds nuw i8, ptr %3, i64 56, !dbg !2443
  store i32 66, ptr %21, align 8, !dbg !2441, !DIAssignID !2461
    #dbg_assign(i32 66, !1729, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2461, ptr %21, !DIExpression(), !2439)
  %22 = getelementptr inbounds nuw i8, ptr %3, i64 60, !dbg !2443
  store i32 0, ptr %22, align 4, !dbg !2441, !DIAssignID !2462
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2462, ptr %22, !DIExpression(), !2439)
  %23 = getelementptr inbounds nuw i8, ptr %3, i64 64, !dbg !2443
  store i32 327680, ptr %23, align 16, !dbg !2441, !DIAssignID !2463
    #dbg_assign(i32 327680, !1729, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !2463, ptr %23, !DIExpression(), !2439)
  %24 = getelementptr inbounds nuw i8, ptr %3, i64 68, !dbg !2443
  store i32 0, ptr %24, align 4, !dbg !2441, !DIAssignID !2464
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !2464, ptr %24, !DIExpression(), !2439)
  %25 = getelementptr inbounds nuw i8, ptr %3, i64 72, !dbg !2443
  store i32 71, ptr %25, align 8, !dbg !2441, !DIAssignID !2465
    #dbg_assign(i32 71, !1729, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !2465, ptr %25, !DIExpression(), !2439)
  %26 = getelementptr inbounds nuw i8, ptr %3, i64 76, !dbg !2443
  store i32 0, ptr %26, align 4, !dbg !2441, !DIAssignID !2466
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !2466, ptr %26, !DIExpression(), !2439)
  %27 = getelementptr inbounds nuw i8, ptr %3, i64 80, !dbg !2443
  store i32 0, ptr %27, align 16, !dbg !2441, !DIAssignID !2467
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !2467, ptr %27, !DIExpression(), !2439)
  %28 = getelementptr inbounds nuw i8, ptr %3, i64 84, !dbg !2443
  store i32 0, ptr %28, align 4, !dbg !2441, !DIAssignID !2468
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !2468, ptr %28, !DIExpression(), !2439)
  %29 = getelementptr inbounds nuw i8, ptr %3, i64 88, !dbg !2443
  store i32 74, ptr %29, align 8, !dbg !2441, !DIAssignID !2469
    #dbg_assign(i32 74, !1729, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !2469, ptr %29, !DIExpression(), !2439)
  %30 = getelementptr inbounds nuw i8, ptr %3, i64 92, !dbg !2443
  store i32 0, ptr %30, align 4, !dbg !2441, !DIAssignID !2470
    #dbg_assign(i32 0, !1729, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !2470, ptr %30, !DIExpression(), !2439)
  call void @Dma_AddData(ptr noundef nonnull %3, i32 noundef 96) #7, !dbg !2471
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !2472
  ret void, !dbg !2473
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjGs_AddFrame2Alpha(i32 noundef %0, i64 noundef %1) local_unnamed_addr #0 !dbg !1773 {
  %3 = alloca [16 x i32], align 16, !DIAssignID !2474
    #dbg_assign(i1 poison, !1772, !DIExpression(), !2474, ptr %3, !DIExpression(), !2475)
    #dbg_value(i32 %0, !1777, !DIExpression(), !2475)
    #dbg_value(i64 %1, !1778, !DIExpression(), !2475)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !2476
  store i32 268435459, ptr %3, align 16, !dbg !2477, !DIAssignID !2478
    #dbg_assign(i32 268435459, !1772, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2478, ptr %3, !DIExpression(), !2475)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2479
  store i32 0, ptr %4, align 4, !dbg !2477, !DIAssignID !2480
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2480, ptr %4, !DIExpression(), !2475)
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !2479
  store i32 268435456, ptr %5, align 8, !dbg !2477, !DIAssignID !2481
    #dbg_assign(i32 268435456, !1772, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2481, ptr %5, !DIExpression(), !2475)
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !2479
  store i32 1342177283, ptr %6, align 4, !dbg !2477, !DIAssignID !2482
    #dbg_assign(i32 1342177283, !1772, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2482, ptr %6, !DIExpression(), !2475)
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !2479
  store i32 32770, ptr %7, align 16, !dbg !2477, !DIAssignID !2483
    #dbg_assign(i32 32770, !1772, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2483, ptr %7, !DIExpression(), !2475)
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !2479
  store i32 268435456, ptr %8, align 4, !dbg !2477, !DIAssignID !2484
    #dbg_assign(i32 268435456, !1772, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2484, ptr %8, !DIExpression(), !2475)
  %9 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !2479
  store i32 14, ptr %9, align 8, !dbg !2477, !DIAssignID !2485
    #dbg_assign(i32 14, !1772, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2485, ptr %9, !DIExpression(), !2475)
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !2479
  store i32 0, ptr %10, align 4, !dbg !2477, !DIAssignID !2486
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2486, ptr %10, !DIExpression(), !2475)
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !2479
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2487, ptr %11, !DIExpression(), !2475)
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2488, ptr %3, !DIExpression(DW_OP_plus_uconst, 36), !2475)
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 40, !dbg !2479
  store i32 67, ptr %12, align 8, !dbg !2477, !DIAssignID !2489
    #dbg_assign(i32 67, !1772, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2489, ptr %12, !DIExpression(), !2475)
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 44, !dbg !2479
  store i32 0, ptr %13, align 4, !dbg !2477, !DIAssignID !2490
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2490, ptr %13, !DIExpression(), !2475)
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !2479
  %15 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !2491
  %16 = and i32 %15, 1, !dbg !2492
  %17 = icmp eq i32 %16, 0, !dbg !2493
  %18 = select i1 %17, i32 524400, i32 524288, !dbg !2494
  store i32 %18, ptr %14, align 16, !dbg !2477, !DIAssignID !2495
    #dbg_assign(i32 %18, !1772, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2495, ptr %14, !DIExpression(), !2475)
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 52, !dbg !2479
  store i32 %0, ptr %19, align 4, !dbg !2477, !DIAssignID !2496
    #dbg_assign(i32 %0, !1772, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2496, ptr %19, !DIExpression(), !2475)
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 56, !dbg !2479
  store i32 77, ptr %20, align 8, !dbg !2477, !DIAssignID !2497
    #dbg_assign(i32 77, !1772, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2497, ptr %20, !DIExpression(), !2475)
  %21 = getelementptr inbounds nuw i8, ptr %3, i64 60, !dbg !2479
  store i32 0, ptr %21, align 4, !dbg !2477, !DIAssignID !2498
    #dbg_assign(i32 0, !1772, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2498, ptr %21, !DIExpression(), !2475)
  store i64 %1, ptr %11, align 16, !dbg !2475, !DIAssignID !2499
    #dbg_assign(i64 %1, !1772, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 256, 32), !2499, ptr %11, !DIExpression(), !2475)
    #dbg_assign(i64 %1, !1772, !DIExpression(DW_OP_constu, 32, DW_OP_shr, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 288, 32), !2499, ptr %3, !DIExpression(DW_OP_plus_uconst, 36), !2475)
  call void @Dma_AddData(ptr noundef nonnull %3, i32 noundef 64) #7, !dbg !2500
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !2501
  ret void, !dbg !2502
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjGs_AddZbufBoth(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1809 {
  %3 = alloca [16 x i32], align 16, !DIAssignID !2503
    #dbg_assign(i1 poison, !1808, !DIExpression(), !2503, ptr %3, !DIExpression(), !2504)
    #dbg_value(i32 %0, !1813, !DIExpression(), !2504)
    #dbg_value(i32 %1, !1814, !DIExpression(), !2504)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !2505
  store i32 268435459, ptr %3, align 16, !dbg !2506, !DIAssignID !2507
    #dbg_assign(i32 268435459, !1808, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2507, ptr %3, !DIExpression(), !2504)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2508
  store i32 0, ptr %4, align 4, !dbg !2506, !DIAssignID !2509
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2509, ptr %4, !DIExpression(), !2504)
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !2508
  store i32 268435456, ptr %5, align 8, !dbg !2506, !DIAssignID !2510
    #dbg_assign(i32 268435456, !1808, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2510, ptr %5, !DIExpression(), !2504)
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !2508
  store i32 1342177283, ptr %6, align 4, !dbg !2506, !DIAssignID !2511
    #dbg_assign(i32 1342177283, !1808, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2511, ptr %6, !DIExpression(), !2504)
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !2508
  store i32 32770, ptr %7, align 16, !dbg !2506, !DIAssignID !2512
    #dbg_assign(i32 32770, !1808, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2512, ptr %7, !DIExpression(), !2504)
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !2508
  store i32 268435456, ptr %8, align 4, !dbg !2506, !DIAssignID !2513
    #dbg_assign(i32 268435456, !1808, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2513, ptr %8, !DIExpression(), !2504)
  %9 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !2508
  store i32 14, ptr %9, align 8, !dbg !2506, !DIAssignID !2514
    #dbg_assign(i32 14, !1808, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2514, ptr %9, !DIExpression(), !2504)
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !2508
  store i32 0, ptr %10, align 4, !dbg !2506, !DIAssignID !2515
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2515, ptr %10, !DIExpression(), !2504)
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !2508
  %12 = or i32 %0, 822083584, !dbg !2516
  %13 = sext i32 %0 to i64, !dbg !2516
  %14 = sext i32 %1 to i64, !dbg !2517
  %15 = shl nsw i64 %14, 32, !dbg !2518
  %16 = or i64 %15, %13, !dbg !2519
  store i32 %12, ptr %11, align 16, !dbg !2506, !DIAssignID !2520
    #dbg_assign(i32 %0, !1808, !DIExpression(DW_OP_constu, 822083584, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 256, 32), !2520, ptr %11, !DIExpression(), !2504)
  %17 = getelementptr inbounds nuw i8, ptr %3, i64 36, !dbg !2508
  %18 = lshr i64 %16, 32, !dbg !2521
  %19 = trunc nuw i64 %18 to i32, !dbg !2522
  store i32 %19, ptr %17, align 4, !dbg !2506, !DIAssignID !2523
    #dbg_assign(i32 %19, !1808, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2523, ptr %17, !DIExpression(), !2504)
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 40, !dbg !2508
  store i32 78, ptr %20, align 8, !dbg !2506, !DIAssignID !2524
    #dbg_assign(i32 78, !1808, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2524, ptr %20, !DIExpression(), !2504)
  %21 = getelementptr inbounds nuw i8, ptr %3, i64 44, !dbg !2508
  store i32 0, ptr %21, align 4, !dbg !2506, !DIAssignID !2525
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2525, ptr %21, !DIExpression(), !2504)
  %22 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !2508
  store i32 %12, ptr %22, align 16, !dbg !2506, !DIAssignID !2526
    #dbg_assign(i32 %0, !1808, !DIExpression(DW_OP_constu, 822083584, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 384, 32), !2526, ptr %22, !DIExpression(), !2504)
  %23 = getelementptr inbounds nuw i8, ptr %3, i64 52, !dbg !2508
  store i32 %19, ptr %23, align 4, !dbg !2506, !DIAssignID !2527
    #dbg_assign(i32 %19, !1808, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2527, ptr %23, !DIExpression(), !2504)
  %24 = getelementptr inbounds nuw i8, ptr %3, i64 56, !dbg !2508
  store i32 79, ptr %24, align 8, !dbg !2506, !DIAssignID !2528
    #dbg_assign(i32 79, !1808, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2528, ptr %24, !DIExpression(), !2504)
  %25 = getelementptr inbounds nuw i8, ptr %3, i64 60, !dbg !2508
  store i32 0, ptr %25, align 4, !dbg !2506, !DIAssignID !2529
    #dbg_assign(i32 0, !1808, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2529, ptr %25, !DIExpression(), !2504)
  call void @Dma_AddData(ptr noundef nonnull %3, i32 noundef 64) #7, !dbg !2530
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !2531
  ret void, !dbg !2532
}

; Function Attrs: noimplicitfloat
declare !dbg !2533 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2534 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2537 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObjDraw_DrawModel(ptr noundef %0) local_unnamed_addr #0 !dbg !2538 {
  %2 = alloca [48 x i32], align 16, !DIAssignID !2545
  %3 = alloca [48 x i32], align 16, !DIAssignID !2546
    #dbg_value(ptr %0, !2540, !DIExpression(), !2547)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 2624, !dbg !2548
    #dbg_value(ptr addrspace(271) poison, !2541, !DIExpression(), !2547)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 2800, !dbg !2549
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2550
    #dbg_value(ptr addrspace(271) %6, !2543, !DIExpression(), !2547)
  tail call void @ObjDraw_UploadTextures(ptr noundef %0) #8, !dbg !2551
  tail call void @BtlObjDraw_SetEnv() #8, !dbg !2552
    #dbg_assign(i1 poison, !2553, !DIExpression(), !2546, ptr %3, !DIExpression(), !2557)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !2559
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(192) %3, ptr noundef nonnull align 16 dereferenceable(192) @__const.ObjGs_AddTexEnv.pkt, i64 192, i1 false), !dbg !2560, !DIAssignID !2561
    #dbg_assign(i1 poison, !2553, !DIExpression(), !2561, ptr %3, !DIExpression(), !2557)
  call void @Dma_AddData(ptr noundef nonnull %3, i32 noundef 192) #7, !dbg !2562
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !2563
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !2564
  %8 = load i32, ptr addrspace(271) %6, align 4, !dbg !2565
  %9 = lshr i32 %8, 21, !dbg !2566
  %10 = and i32 %9, 1, !dbg !2567
  call void @ObjDraw_AddClutPass(ptr noundef %0, ptr noundef nonnull %4, ptr poison, i32 noundef %10) #8, !dbg !2568
  call void @BtlObjDraw_SetEnv() #8, !dbg !2569
    #dbg_assign(i1 poison, !2553, !DIExpression(), !2545, ptr %2, !DIExpression(), !2570)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !2572
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(192) %2, ptr noundef nonnull align 16 dereferenceable(192) @__const.ObjGs_AddTexEnv.pkt, i64 192, i1 false), !dbg !2573, !DIAssignID !2574
    #dbg_assign(i1 poison, !2553, !DIExpression(), !2574, ptr %2, !DIExpression(), !2570)
  call void @Dma_AddData(ptr noundef nonnull %2, i32 noundef 192) #7, !dbg !2575
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !2576
  %11 = call i32 @ObjDraw_SetLight(ptr noundef %0, ptr noundef %7) #8, !dbg !2577
    #dbg_value(i32 %11, !2544, !DIExpression(), !2547)
    #dbg_value(ptr %0, !2578, !DIExpression(), !2583)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2585
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !2586
    #dbg_value(ptr addrspace(271) %13, !2582, !DIExpression(), !2583)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 108, !dbg !2587
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !2587
  %16 = icmp eq i32 %15, 160, !dbg !2589
  br i1 %16, label %17, label %26, !dbg !2590

17:                                               ; preds = %1
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 144, !dbg !2591
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !2591
  %20 = icmp eq i32 %19, 1380076865, !dbg !2592
  br i1 %20, label %21, label %26, !dbg !2593

21:                                               ; preds = %17
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 148, !dbg !2594
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !2594
  %24 = icmp eq i32 %23, 1, !dbg !2595
  br i1 %24, label %25, label %26, !dbg !2596

25:                                               ; preds = %21
  call void @Dma_AddAlpha(i64 noundef 446676598884) #7, !dbg !2597
  br label %26, !dbg !2597

26:                                               ; preds = %1, %17, %21, %25
  %27 = call ptr @Vu1Pkt_LoadProg0() #7, !dbg !2598
  call void @ObjSeam_Transform(ptr noundef nonnull %0, ptr noundef %7) #8, !dbg !2599
  %28 = load i32, ptr addrspace(271) %6, align 4, !dbg !2600
  %29 = lshr i32 %28, 21, !dbg !2601
  %30 = and i32 %29, 1, !dbg !2602
  call void @ObjDraw_DrawParts(ptr noundef nonnull %0, ptr noundef %7, i32 noundef 0, i64 noundef 0, i32 noundef %11, i32 noundef %30) #8, !dbg !2603
  call void @ObjSeam_Draw(ptr noundef nonnull %0, ptr nonnull poison, ptr noundef %7) #8, !dbg !2604
  ret void, !dbg !2605
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObjDraw_SetEnv() local_unnamed_addr #0 !dbg !2606 {
  %1 = alloca [88 x i32], align 16, !DIAssignID !2612
    #dbg_assign(i1 poison, !2608, !DIExpression(), !2612, ptr %1, !DIExpression(), !2613)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #6, !dbg !2614
  store i32 268435477, ptr %1, align 16, !dbg !2615, !DIAssignID !2616
    #dbg_assign(i32 268435477, !2608, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2616, ptr %1, !DIExpression(), !2613)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !2617
  store i32 0, ptr %2, align 4, !dbg !2615, !DIAssignID !2618
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2618, ptr %2, !DIExpression(), !2613)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !2617
  store i32 268435456, ptr %3, align 8, !dbg !2615, !DIAssignID !2619
    #dbg_assign(i32 268435456, !2608, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2619, ptr %3, !DIExpression(), !2613)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !2617
  store i32 1342177301, ptr %4, align 4, !dbg !2615, !DIAssignID !2620
    #dbg_assign(i32 1342177301, !2608, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2620, ptr %4, !DIExpression(), !2613)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2617
  store i32 32788, ptr %5, align 16, !dbg !2615, !DIAssignID !2621
    #dbg_assign(i32 32788, !2608, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2621, ptr %5, !DIExpression(), !2613)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !2617
  store i32 268435456, ptr %6, align 4, !dbg !2615, !DIAssignID !2622
    #dbg_assign(i32 268435456, !2608, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2622, ptr %6, !DIExpression(), !2613)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !2617
  store i32 14, ptr %7, align 8, !dbg !2615, !DIAssignID !2623
    #dbg_assign(i32 14, !2608, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2623, ptr %7, !DIExpression(), !2613)
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !2617
  store i32 0, ptr %8, align 4, !dbg !2615, !DIAssignID !2624
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2624, ptr %8, !DIExpression(), !2613)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !2617
  %10 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !2625
  %11 = and i32 %10, 1, !dbg !2626
  %12 = icmp eq i32 %11, 0, !dbg !2627
  %13 = select i1 %12, i32 524400, i32 524288, !dbg !2628
  store i32 %13, ptr %9, align 16, !dbg !2615, !DIAssignID !2629
    #dbg_assign(i32 %13, !2608, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2629, ptr %9, !DIExpression(), !2613)
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !2617
  store i32 0, ptr %14, align 4, !dbg !2615, !DIAssignID !2630
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2630, ptr %14, !DIExpression(), !2613)
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !2617
  store i32 76, ptr %15, align 8, !dbg !2615, !DIAssignID !2631
    #dbg_assign(i32 76, !2608, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2631, ptr %15, !DIExpression(), !2613)
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !2617
  store i32 0, ptr %16, align 4, !dbg !2615, !DIAssignID !2632
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2632, ptr %16, !DIExpression(), !2613)
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !2617
  store i32 %13, ptr %17, align 16, !dbg !2615, !DIAssignID !2633
    #dbg_assign(i32 %13, !2608, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2633, ptr %17, !DIExpression(), !2613)
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !2617
  store i32 0, ptr %18, align 4, !dbg !2615, !DIAssignID !2634
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2634, ptr %18, !DIExpression(), !2613)
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !2617
  store i32 77, ptr %19, align 8, !dbg !2615, !DIAssignID !2635
    #dbg_assign(i32 77, !2608, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2635, ptr %19, !DIExpression(), !2613)
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !2617
  store i32 0, ptr %20, align 4, !dbg !2615, !DIAssignID !2636
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2636, ptr %20, !DIExpression(), !2613)
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !2617
  store i32 822083808, ptr %21, align 16, !dbg !2615, !DIAssignID !2637
    #dbg_assign(i32 822083808, !2608, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !2637, ptr %21, !DIExpression(), !2613)
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !2617
  store i32 0, ptr %22, align 4, !dbg !2615, !DIAssignID !2638
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !2638, ptr %22, !DIExpression(), !2613)
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !2617
  store i32 78, ptr %23, align 8, !dbg !2615, !DIAssignID !2639
    #dbg_assign(i32 78, !2608, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !2639, ptr %23, !DIExpression(), !2613)
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 76, !dbg !2617
  store i32 0, ptr %24, align 4, !dbg !2615, !DIAssignID !2640
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !2640, ptr %24, !DIExpression(), !2613)
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !2617
  store i32 822083808, ptr %25, align 16, !dbg !2615, !DIAssignID !2641
    #dbg_assign(i32 822083808, !2608, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !2641, ptr %25, !DIExpression(), !2613)
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !2617
  store i32 0, ptr %26, align 4, !dbg !2615, !DIAssignID !2642
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !2642, ptr %26, !DIExpression(), !2613)
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 88, !dbg !2617
  store i32 79, ptr %27, align 8, !dbg !2615, !DIAssignID !2643
    #dbg_assign(i32 79, !2608, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !2643, ptr %27, !DIExpression(), !2613)
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 92, !dbg !2617
  store i32 0, ptr %28, align 4, !dbg !2615, !DIAssignID !2644
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !2644, ptr %28, !DIExpression(), !2613)
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !2617
  store i32 28672, ptr %29, align 16, !dbg !2615, !DIAssignID !2645
    #dbg_assign(i32 28672, !2608, !DIExpression(DW_OP_LLVM_fragment, 768, 32), !2645, ptr %29, !DIExpression(), !2613)
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !2617
  store i32 29184, ptr %30, align 4, !dbg !2615, !DIAssignID !2646
    #dbg_assign(i32 29184, !2608, !DIExpression(DW_OP_LLVM_fragment, 800, 32), !2646, ptr %30, !DIExpression(), !2613)
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !2617
  store i32 24, ptr %31, align 8, !dbg !2615, !DIAssignID !2647
    #dbg_assign(i32 24, !2608, !DIExpression(DW_OP_LLVM_fragment, 832, 32), !2647, ptr %31, !DIExpression(), !2613)
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 108, !dbg !2617
  store i32 0, ptr %32, align 4, !dbg !2615, !DIAssignID !2648
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 864, 32), !2648, ptr %32, !DIExpression(), !2613)
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 112, !dbg !2617
  store i32 28672, ptr %33, align 16, !dbg !2615, !DIAssignID !2649
    #dbg_assign(i32 28672, !2608, !DIExpression(DW_OP_LLVM_fragment, 896, 32), !2649, ptr %33, !DIExpression(), !2613)
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 116, !dbg !2617
  store i32 29184, ptr %34, align 4, !dbg !2615, !DIAssignID !2650
    #dbg_assign(i32 29184, !2608, !DIExpression(DW_OP_LLVM_fragment, 928, 32), !2650, ptr %34, !DIExpression(), !2613)
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 120, !dbg !2617
  store i32 25, ptr %35, align 8, !dbg !2615, !DIAssignID !2651
    #dbg_assign(i32 25, !2608, !DIExpression(DW_OP_LLVM_fragment, 960, 32), !2651, ptr %35, !DIExpression(), !2613)
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 124, !dbg !2617
  store i32 0, ptr %36, align 4, !dbg !2615, !DIAssignID !2652
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 992, 32), !2652, ptr %36, !DIExpression(), !2613)
  %37 = getelementptr inbounds nuw i8, ptr %1, i64 128, !dbg !2617
  %38 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !2653
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 512, !dbg !2654
  %40 = load i32, ptr addrspace(271) %39, align 16, !dbg !2654
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 516, !dbg !2655
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !2655
  %43 = shl i32 %42, 16, !dbg !2656
  %44 = or i32 %43, %40, !dbg !2657
  store i32 %44, ptr %37, align 16, !dbg !2615, !DIAssignID !2658
    #dbg_assign(i32 %44, !2608, !DIExpression(DW_OP_LLVM_fragment, 1024, 32), !2658, ptr %37, !DIExpression(), !2613)
  %45 = getelementptr inbounds nuw i8, ptr %1, i64 132, !dbg !2617
  %46 = load i32, ptr addrspace(271) %39, align 16, !dbg !2659
  %47 = sext i32 %46 to i64, !dbg !2660
  %48 = load i32, ptr addrspace(271) %41, align 4, !dbg !2661
  %49 = sext i32 %48 to i64, !dbg !2662
  %50 = shl nsw i64 %49, 16, !dbg !2663
  %51 = or i64 %50, %47, !dbg !2664
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 520, !dbg !2665
  %53 = load i32, ptr addrspace(271) %52, align 8, !dbg !2665
  %54 = sext i32 %53 to i64, !dbg !2666
  %55 = shl nsw i64 %54, 32, !dbg !2667
  %56 = or i64 %51, %55, !dbg !2668
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 524, !dbg !2669
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !2669
  %59 = zext i32 %58 to i64, !dbg !2670
  %60 = shl i64 %59, 48, !dbg !2671
  %61 = or i64 %56, %60, !dbg !2672
  %62 = lshr i64 %61, 32, !dbg !2673
  %63 = trunc nuw i64 %62 to i32, !dbg !2674
  store i32 %63, ptr %45, align 4, !dbg !2615, !DIAssignID !2675
    #dbg_assign(i32 %63, !2608, !DIExpression(DW_OP_LLVM_fragment, 1056, 32), !2675, ptr %45, !DIExpression(), !2613)
  %64 = getelementptr inbounds nuw i8, ptr %1, i64 136, !dbg !2617
  store i32 64, ptr %64, align 8, !dbg !2615, !DIAssignID !2676
    #dbg_assign(i32 64, !2608, !DIExpression(DW_OP_LLVM_fragment, 1088, 32), !2676, ptr %64, !DIExpression(), !2613)
  %65 = getelementptr inbounds nuw i8, ptr %1, i64 140, !dbg !2617
  store i32 0, ptr %65, align 4, !dbg !2615, !DIAssignID !2677
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 1120, 32), !2677, ptr %65, !DIExpression(), !2613)
  %66 = getelementptr inbounds nuw i8, ptr %1, i64 144, !dbg !2617
  %67 = load i32, ptr addrspace(271) %39, align 16, !dbg !2678
  %68 = load i32, ptr addrspace(271) %41, align 4, !dbg !2679
  %69 = shl i32 %68, 16, !dbg !2680
  %70 = or i32 %69, %67, !dbg !2681
  store i32 %70, ptr %66, align 16, !dbg !2615, !DIAssignID !2682
    #dbg_assign(i32 %70, !2608, !DIExpression(DW_OP_LLVM_fragment, 1152, 32), !2682, ptr %66, !DIExpression(), !2613)
  %71 = getelementptr inbounds nuw i8, ptr %1, i64 148, !dbg !2617
  %72 = load i32, ptr addrspace(271) %39, align 16, !dbg !2683
  %73 = sext i32 %72 to i64, !dbg !2684
  %74 = load i32, ptr addrspace(271) %41, align 4, !dbg !2685
  %75 = sext i32 %74 to i64, !dbg !2686
  %76 = shl nsw i64 %75, 16, !dbg !2687
  %77 = or i64 %76, %73, !dbg !2688
  %78 = load i32, ptr addrspace(271) %52, align 8, !dbg !2689
  %79 = sext i32 %78 to i64, !dbg !2690
  %80 = shl nsw i64 %79, 32, !dbg !2691
  %81 = or i64 %77, %80, !dbg !2692
  %82 = load i32, ptr addrspace(271) %57, align 4, !dbg !2693
  %83 = zext i32 %82 to i64, !dbg !2694
  %84 = shl i64 %83, 48, !dbg !2695
  %85 = or i64 %81, %84, !dbg !2696
  %86 = lshr i64 %85, 32, !dbg !2697
  %87 = trunc nuw i64 %86 to i32, !dbg !2698
  store i32 %87, ptr %71, align 4, !dbg !2615, !DIAssignID !2699
    #dbg_assign(i32 %87, !2608, !DIExpression(DW_OP_LLVM_fragment, 1184, 32), !2699, ptr %71, !DIExpression(), !2613)
  %88 = getelementptr inbounds nuw i8, ptr %1, i64 152, !dbg !2617
  store i32 65, ptr %88, align 8, !dbg !2615, !DIAssignID !2700
    #dbg_assign(i32 65, !2608, !DIExpression(DW_OP_LLVM_fragment, 1216, 32), !2700, ptr %88, !DIExpression(), !2613)
  %89 = getelementptr inbounds nuw i8, ptr %1, i64 156, !dbg !2617
  store i32 0, ptr %89, align 4, !dbg !2615, !DIAssignID !2701
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 1248, 32), !2701, ptr %89, !DIExpression(), !2613)
  %90 = getelementptr inbounds nuw i8, ptr %1, i64 160, !dbg !2617
  store i32 68, ptr %90, align 16, !dbg !2615, !DIAssignID !2702
    #dbg_assign(i32 68, !2608, !DIExpression(DW_OP_LLVM_fragment, 1280, 32), !2702, ptr %90, !DIExpression(), !2613)
  %91 = getelementptr inbounds nuw i8, ptr %1, i64 164, !dbg !2617
  store i32 0, ptr %91, align 4, !dbg !2615, !DIAssignID !2703
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 1312, 32), !2703, ptr %91, !DIExpression(), !2613)
  %92 = getelementptr inbounds nuw i8, ptr %1, i64 168, !dbg !2617
  store i32 66, ptr %92, align 8, !dbg !2615, !DIAssignID !2704
    #dbg_assign(i32 66, !2608, !DIExpression(DW_OP_LLVM_fragment, 1344, 32), !2704, ptr %92, !DIExpression(), !2613)
  %93 = getelementptr inbounds nuw i8, ptr %1, i64 172, !dbg !2617
  store i32 0, ptr %93, align 4, !dbg !2615, !DIAssignID !2705
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 1376, 32), !2705, ptr %93, !DIExpression(), !2613)
  %94 = getelementptr inbounds nuw i8, ptr %1, i64 176, !dbg !2617
  store i32 68, ptr %94, align 16, !dbg !2615, !DIAssignID !2706
    #dbg_assign(i32 68, !2608, !DIExpression(DW_OP_LLVM_fragment, 1408, 32), !2706, ptr %94, !DIExpression(), !2613)
  %95 = getelementptr inbounds nuw i8, ptr %1, i64 180, !dbg !2617
  store i32 0, ptr %95, align 4, !dbg !2615, !DIAssignID !2707
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 1440, 32), !2707, ptr %95, !DIExpression(), !2613)
  %96 = getelementptr inbounds nuw i8, ptr %1, i64 184, !dbg !2617
  store i32 67, ptr %96, align 8, !dbg !2615, !DIAssignID !2708
    #dbg_assign(i32 67, !2608, !DIExpression(DW_OP_LLVM_fragment, 1472, 32), !2708, ptr %96, !DIExpression(), !2613)
  %97 = getelementptr inbounds nuw i8, ptr %1, i64 188, !dbg !2617
  store i32 0, ptr %97, align 4, !dbg !2615, !DIAssignID !2709
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 1504, 32), !2709, ptr %97, !DIExpression(), !2613)
  %98 = getelementptr inbounds nuw i8, ptr %1, i64 192, !dbg !2617
  store i32 327680, ptr %98, align 16, !dbg !2615, !DIAssignID !2710
    #dbg_assign(i32 327680, !2608, !DIExpression(DW_OP_LLVM_fragment, 1536, 32), !2710, ptr %98, !DIExpression(), !2613)
  %99 = getelementptr inbounds nuw i8, ptr %1, i64 196, !dbg !2617
  store i32 0, ptr %99, align 4, !dbg !2615, !DIAssignID !2711
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 1568, 32), !2711, ptr %99, !DIExpression(), !2613)
  %100 = getelementptr inbounds nuw i8, ptr %1, i64 200, !dbg !2617
  store i32 71, ptr %100, align 8, !dbg !2615, !DIAssignID !2712
    #dbg_assign(i32 71, !2608, !DIExpression(DW_OP_LLVM_fragment, 1600, 32), !2712, ptr %100, !DIExpression(), !2613)
  %101 = getelementptr inbounds nuw i8, ptr %1, i64 204, !dbg !2617
  store i32 0, ptr %101, align 4, !dbg !2615, !DIAssignID !2713
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 1632, 32), !2713, ptr %101, !DIExpression(), !2613)
  %102 = getelementptr inbounds nuw i8, ptr %1, i64 208, !dbg !2617
  store i32 327680, ptr %102, align 16, !dbg !2615, !DIAssignID !2714
    #dbg_assign(i32 327680, !2608, !DIExpression(DW_OP_LLVM_fragment, 1664, 32), !2714, ptr %102, !DIExpression(), !2613)
  %103 = getelementptr inbounds nuw i8, ptr %1, i64 212, !dbg !2617
  store i32 0, ptr %103, align 4, !dbg !2615, !DIAssignID !2715
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 1696, 32), !2715, ptr %103, !DIExpression(), !2613)
  %104 = getelementptr inbounds nuw i8, ptr %1, i64 216, !dbg !2617
  store i32 72, ptr %104, align 8, !dbg !2615, !DIAssignID !2716
    #dbg_assign(i32 72, !2608, !DIExpression(DW_OP_LLVM_fragment, 1728, 32), !2716, ptr %104, !DIExpression(), !2613)
  %105 = getelementptr inbounds nuw i8, ptr %1, i64 220, !dbg !2617
  store i32 0, ptr %105, align 4, !dbg !2615, !DIAssignID !2717
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 1760, 32), !2717, ptr %105, !DIExpression(), !2613)
  %106 = getelementptr inbounds nuw i8, ptr %1, i64 224, !dbg !2617
  store i32 96, ptr %106, align 16, !dbg !2615, !DIAssignID !2718
    #dbg_assign(i32 96, !2608, !DIExpression(DW_OP_LLVM_fragment, 1792, 32), !2718, ptr %106, !DIExpression(), !2613)
  %107 = getelementptr inbounds nuw i8, ptr %1, i64 228, !dbg !2617
  store i32 0, ptr %107, align 4, !dbg !2615, !DIAssignID !2719
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 1824, 32), !2719, ptr %107, !DIExpression(), !2613)
  %108 = getelementptr inbounds nuw i8, ptr %1, i64 232, !dbg !2617
  store i32 20, ptr %108, align 8, !dbg !2615, !DIAssignID !2720
    #dbg_assign(i32 20, !2608, !DIExpression(DW_OP_LLVM_fragment, 1856, 32), !2720, ptr %108, !DIExpression(), !2613)
  %109 = getelementptr inbounds nuw i8, ptr %1, i64 236, !dbg !2617
  store i32 0, ptr %109, align 4, !dbg !2615, !DIAssignID !2721
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 1888, 32), !2721, ptr %109, !DIExpression(), !2613)
  %110 = getelementptr inbounds nuw i8, ptr %1, i64 240, !dbg !2617
  store i32 96, ptr %110, align 16, !dbg !2615, !DIAssignID !2722
    #dbg_assign(i32 96, !2608, !DIExpression(DW_OP_LLVM_fragment, 1920, 32), !2722, ptr %110, !DIExpression(), !2613)
  %111 = getelementptr inbounds nuw i8, ptr %1, i64 244, !dbg !2617
  store i32 0, ptr %111, align 4, !dbg !2615, !DIAssignID !2723
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 1952, 32), !2723, ptr %111, !DIExpression(), !2613)
  %112 = getelementptr inbounds nuw i8, ptr %1, i64 248, !dbg !2617
  store i32 21, ptr %112, align 8, !dbg !2615, !DIAssignID !2724
    #dbg_assign(i32 21, !2608, !DIExpression(DW_OP_LLVM_fragment, 1984, 32), !2724, ptr %112, !DIExpression(), !2613)
  %113 = getelementptr inbounds nuw i8, ptr %1, i64 252, !dbg !2617
  store i32 0, ptr %113, align 4, !dbg !2615, !DIAssignID !2725
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 2016, 32), !2725, ptr %113, !DIExpression(), !2613)
  %114 = getelementptr inbounds nuw i8, ptr %1, i64 256, !dbg !2617
  store i32 0, ptr %114, align 16, !dbg !2615, !DIAssignID !2726
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 2048, 32), !2726, ptr %114, !DIExpression(), !2613)
  %115 = getelementptr inbounds nuw i8, ptr %1, i64 260, !dbg !2617
  store i32 0, ptr %115, align 4, !dbg !2615, !DIAssignID !2727
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 2080, 32), !2727, ptr %115, !DIExpression(), !2613)
  %116 = getelementptr inbounds nuw i8, ptr %1, i64 264, !dbg !2617
  store i32 74, ptr %116, align 8, !dbg !2615, !DIAssignID !2728
    #dbg_assign(i32 74, !2608, !DIExpression(DW_OP_LLVM_fragment, 2112, 32), !2728, ptr %116, !DIExpression(), !2613)
  %117 = getelementptr inbounds nuw i8, ptr %1, i64 268, !dbg !2617
  store i32 0, ptr %117, align 4, !dbg !2615, !DIAssignID !2729
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 2144, 32), !2729, ptr %117, !DIExpression(), !2613)
  %118 = getelementptr inbounds nuw i8, ptr %1, i64 272, !dbg !2617
  store i32 0, ptr %118, align 16, !dbg !2615, !DIAssignID !2730
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 2176, 32), !2730, ptr %118, !DIExpression(), !2613)
  %119 = getelementptr inbounds nuw i8, ptr %1, i64 276, !dbg !2617
  store i32 0, ptr %119, align 4, !dbg !2615, !DIAssignID !2731
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 2208, 32), !2731, ptr %119, !DIExpression(), !2613)
  %120 = getelementptr inbounds nuw i8, ptr %1, i64 280, !dbg !2617
  store i32 75, ptr %120, align 8, !dbg !2615, !DIAssignID !2732
    #dbg_assign(i32 75, !2608, !DIExpression(DW_OP_LLVM_fragment, 2240, 32), !2732, ptr %120, !DIExpression(), !2613)
  %121 = getelementptr inbounds nuw i8, ptr %1, i64 284, !dbg !2617
  store i32 0, ptr %121, align 4, !dbg !2615, !DIAssignID !2733
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 2272, 32), !2733, ptr %121, !DIExpression(), !2613)
  %122 = getelementptr inbounds nuw i8, ptr %1, i64 288, !dbg !2617
  store i32 0, ptr %122, align 16, !dbg !2615, !DIAssignID !2734
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 2304, 32), !2734, ptr %122, !DIExpression(), !2613)
  %123 = getelementptr inbounds nuw i8, ptr %1, i64 292, !dbg !2617
  store i32 0, ptr %123, align 4, !dbg !2615, !DIAssignID !2735
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 2336, 32), !2735, ptr %123, !DIExpression(), !2613)
  %124 = getelementptr inbounds nuw i8, ptr %1, i64 296, !dbg !2617
  store i32 8, ptr %124, align 8, !dbg !2615, !DIAssignID !2736
    #dbg_assign(i32 8, !2608, !DIExpression(DW_OP_LLVM_fragment, 2368, 32), !2736, ptr %124, !DIExpression(), !2613)
  %125 = getelementptr inbounds nuw i8, ptr %1, i64 300, !dbg !2617
  store i32 0, ptr %125, align 4, !dbg !2615, !DIAssignID !2737
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 2400, 32), !2737, ptr %125, !DIExpression(), !2613)
  %126 = getelementptr inbounds nuw i8, ptr %1, i64 304, !dbg !2617
  store i32 0, ptr %126, align 16, !dbg !2615, !DIAssignID !2738
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 2432, 32), !2738, ptr %126, !DIExpression(), !2613)
  %127 = getelementptr inbounds nuw i8, ptr %1, i64 308, !dbg !2617
  store i32 0, ptr %127, align 4, !dbg !2615, !DIAssignID !2739
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 2464, 32), !2739, ptr %127, !DIExpression(), !2613)
  %128 = getelementptr inbounds nuw i8, ptr %1, i64 312, !dbg !2617
  store i32 9, ptr %128, align 8, !dbg !2615, !DIAssignID !2740
    #dbg_assign(i32 9, !2608, !DIExpression(DW_OP_LLVM_fragment, 2496, 32), !2740, ptr %128, !DIExpression(), !2613)
  %129 = getelementptr inbounds nuw i8, ptr %1, i64 316, !dbg !2617
  store i32 0, ptr %129, align 4, !dbg !2615, !DIAssignID !2741
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 2528, 32), !2741, ptr %129, !DIExpression(), !2613)
  %130 = getelementptr inbounds nuw i8, ptr %1, i64 320, !dbg !2617
  store i32 1, ptr %130, align 16, !dbg !2615, !DIAssignID !2742
    #dbg_assign(i32 1, !2608, !DIExpression(DW_OP_LLVM_fragment, 2560, 32), !2742, ptr %130, !DIExpression(), !2613)
  %131 = getelementptr inbounds nuw i8, ptr %1, i64 324, !dbg !2617
  store i32 0, ptr %131, align 4, !dbg !2615, !DIAssignID !2743
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 2592, 32), !2743, ptr %131, !DIExpression(), !2613)
  %132 = getelementptr inbounds nuw i8, ptr %1, i64 328, !dbg !2617
  store i32 70, ptr %132, align 8, !dbg !2615, !DIAssignID !2744
    #dbg_assign(i32 70, !2608, !DIExpression(DW_OP_LLVM_fragment, 2624, 32), !2744, ptr %132, !DIExpression(), !2613)
  %133 = getelementptr inbounds nuw i8, ptr %1, i64 332, !dbg !2617
  store i32 0, ptr %133, align 4, !dbg !2615, !DIAssignID !2745
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 2656, 32), !2745, ptr %133, !DIExpression(), !2613)
  %134 = getelementptr inbounds nuw i8, ptr %1, i64 336, !dbg !2617
  store i32 1, ptr %134, align 16, !dbg !2615, !DIAssignID !2746
    #dbg_assign(i32 1, !2608, !DIExpression(DW_OP_LLVM_fragment, 2688, 32), !2746, ptr %134, !DIExpression(), !2613)
  %135 = getelementptr inbounds nuw i8, ptr %1, i64 340, !dbg !2617
  store i32 0, ptr %135, align 4, !dbg !2615, !DIAssignID !2747
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 2720, 32), !2747, ptr %135, !DIExpression(), !2613)
  %136 = getelementptr inbounds nuw i8, ptr %1, i64 344, !dbg !2617
  store i32 26, ptr %136, align 8, !dbg !2615, !DIAssignID !2748
    #dbg_assign(i32 26, !2608, !DIExpression(DW_OP_LLVM_fragment, 2752, 32), !2748, ptr %136, !DIExpression(), !2613)
  %137 = getelementptr inbounds nuw i8, ptr %1, i64 348, !dbg !2617
  store i32 0, ptr %137, align 4, !dbg !2615, !DIAssignID !2749
    #dbg_assign(i32 0, !2608, !DIExpression(DW_OP_LLVM_fragment, 2784, 32), !2749, ptr %137, !DIExpression(), !2613)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 352) #7, !dbg !2750
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #6, !dbg !2751
  ret void, !dbg !2752
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjGs_AddTexEnv() local_unnamed_addr #0 !dbg !2554 {
  %1 = alloca [48 x i32], align 16, !DIAssignID !2753
    #dbg_assign(i1 poison, !2553, !DIExpression(), !2753, ptr %1, !DIExpression(), !2754)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #6, !dbg !2755
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(192) %1, ptr noundef nonnull align 16 dereferenceable(192) @__const.ObjGs_AddTexEnv.pkt, i64 192, i1 false), !dbg !2756, !DIAssignID !2757
    #dbg_assign(i1 poison, !2553, !DIExpression(), !2757, ptr %1, !DIExpression(), !2754)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 192) #7, !dbg !2758
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #6, !dbg !2759
  ret void, !dbg !2760
}

; Function Attrs: noimplicitfloat
declare !dbg !2761 dso_local ptr @Vu1Pkt_LoadProg0() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObjDraw_DrawModelFade(ptr noundef %0) local_unnamed_addr #0 !dbg !2764 {
  %2 = alloca [20 x i32], align 16, !DIAssignID !2773
  %3 = alloca [48 x i32], align 16, !DIAssignID !2774
    #dbg_value(ptr %0, !2766, !DIExpression(), !2775)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !2776
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2777
    #dbg_value(ptr addrspace(271) %5, !2767, !DIExpression(), !2775)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 2800, !dbg !2778
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !2779
    #dbg_value(ptr addrspace(271) %7, !2768, !DIExpression(), !2775)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !2780
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2780
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !2781
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2782
  %12 = load ptr addrspace(271), ptr %11, align 4, !dbg !2782
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 77, !dbg !2783
  %14 = load i8, ptr addrspace(271) %13, align 1, !dbg !2783
  %15 = zext i8 %14 to i32, !dbg !2784
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 40, !dbg !2785
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !2785
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 100, !dbg !2786
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !2786
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 104, !dbg !2787
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !2787
  tail call void @TexFile_UploadOne(ptr noundef %10, i32 noundef %15, i32 noundef %19, i32 noundef %21) #7, !dbg !2788
  tail call void @Dma_AddTexFlush() #7, !dbg !2789
  %22 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2790
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !2791
  %24 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !2792
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 82, !dbg !2793
  %26 = load i8, ptr addrspace(271) %25, align 2, !dbg !2793
  %27 = zext i8 %26 to i32, !dbg !2794
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 83, !dbg !2795
  %29 = load i8, ptr addrspace(271) %28, align 1, !dbg !2795
  %30 = zext i8 %29 to i32, !dbg !2796
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 88, !dbg !2797
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !2797
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 92, !dbg !2798
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !2798
  tail call void @TexFile_UploadRange(ptr noundef %23, i32 noundef %27, i32 noundef %30, i32 noundef %32, i32 noundef %34) #7, !dbg !2799
  tail call void @Dma_AddTexFlush() #7, !dbg !2800
  %35 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2801
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 16, !dbg !2802
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !2802
  %38 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !2803
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 77, !dbg !2804
  %40 = load i8, ptr addrspace(271) %39, align 1, !dbg !2804
  %41 = zext i8 %40 to i32, !dbg !2805
  %42 = getelementptr inbounds nuw %struct.TexEntry, ptr addrspace(271) %37, i32 %41, !dbg !2805
    #dbg_value(ptr addrspace(271) %42, !2771, !DIExpression(), !2806)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 48, !dbg !2807
  %44 = load i64, ptr addrspace(271) %43, align 8, !dbg !2808
    #dbg_value(i64 %44, !2770, !DIExpression(), !2775)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 104, !dbg !2809
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !2809
  %47 = zext i32 %46 to i64, !dbg !2810
  %48 = shl i64 %47, 37, !dbg !2811
    #dbg_value(i64 poison, !2770, !DIExpression(), !2775)
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 100, !dbg !2812
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !2812
  %51 = zext i32 %50 to i64, !dbg !2813
    #dbg_value(i64 poison, !2770, !DIExpression(), !2775)
  %52 = or i64 %44, %48, !dbg !2814
  %53 = or i64 %52, %51, !dbg !2815
  %54 = or i64 %53, 51539607552, !dbg !2815
    #dbg_value(i64 %54, !2770, !DIExpression(), !2775)
    #dbg_assign(i1 poison, !2553, !DIExpression(), !2774, ptr %3, !DIExpression(), !2816)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !2818
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(192) %3, ptr noundef nonnull align 16 dereferenceable(192) @__const.ObjGs_AddTexEnv.pkt, i64 192, i1 false), !dbg !2819, !DIAssignID !2820
    #dbg_assign(i1 poison, !2553, !DIExpression(), !2820, ptr %3, !DIExpression(), !2816)
  call void @Dma_AddData(ptr noundef nonnull %3, i32 noundef 192) #7, !dbg !2821
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !2822
  call void @ObjGs_AddFadeEnv() #8, !dbg !2823
  call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 1) #7, !dbg !2824
  %55 = call ptr @Vu1Pkt_LoadProg1() #7, !dbg !2825
  %56 = addrspacecast ptr %55 to ptr addrspace(271), !dbg !2826
    #dbg_value(ptr addrspace(271) %56, !2769, !DIExpression(), !2775)
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 240, !dbg !2827
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !2828
  call void @Vu0Screen_StoreMtx(ptr noundef %58) #7, !dbg !2829
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 304, !dbg !2830
  %60 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !2831
  call void @Vu0Clip_StoreMtx(ptr noundef %60) #7, !dbg !2832
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 64, !dbg !2833
  %62 = load float, ptr addrspace(271) %61, align 4, !dbg !2833
  %63 = fptosi float %62 to i32, !dbg !2834
    #dbg_assign(i1 poison, !2835, !DIExpression(), !2773, ptr %2, !DIExpression(), !2845)
    #dbg_value(i64 %54, !2840, !DIExpression(), !2845)
    #dbg_value(i32 %63, !2841, !DIExpression(), !2845)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !2847
  store i32 268435460, ptr %2, align 16, !dbg !2848, !DIAssignID !2849
    #dbg_assign(i32 268435460, !2835, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2849, ptr %2, !DIExpression(), !2845)
  %64 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2850
  store i32 0, ptr %64, align 4, !dbg !2848, !DIAssignID !2851
    #dbg_assign(i32 0, !2835, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2851, ptr %64, !DIExpression(), !2845)
  %65 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !2850
  store i32 268435456, ptr %65, align 8, !dbg !2848, !DIAssignID !2852
    #dbg_assign(i32 268435456, !2835, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2852, ptr %65, !DIExpression(), !2845)
  %66 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !2850
  store i32 1342177284, ptr %66, align 4, !dbg !2848, !DIAssignID !2853
    #dbg_assign(i32 1342177284, !2835, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2853, ptr %66, !DIExpression(), !2845)
  %67 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !2850
  store i32 32771, ptr %67, align 16, !dbg !2848, !DIAssignID !2854
    #dbg_assign(i32 32771, !2835, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2854, ptr %67, !DIExpression(), !2845)
  %68 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !2850
  store i32 268435456, ptr %68, align 4, !dbg !2848, !DIAssignID !2855
    #dbg_assign(i32 268435456, !2835, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2855, ptr %68, !DIExpression(), !2845)
  %69 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !2850
  store i32 14, ptr %69, align 8, !dbg !2848, !DIAssignID !2856
    #dbg_assign(i32 14, !2835, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2856, ptr %69, !DIExpression(), !2845)
  %70 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !2850
  store i32 0, ptr %70, align 4, !dbg !2848, !DIAssignID !2857
    #dbg_assign(i32 0, !2835, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2857, ptr %70, !DIExpression(), !2845)
  %71 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !2850
  %72 = sext i32 %63 to i64, !dbg !2858
  %73 = shl nsw i64 %72, 4, !dbg !2859
  %74 = trunc i64 %73 to i32, !dbg !2860
  %75 = or i32 %74, 327684, !dbg !2860
  store i32 %75, ptr %71, align 16, !dbg !2848, !DIAssignID !2861
    #dbg_assign(i32 %75, !2835, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2861, ptr %71, !DIExpression(), !2845)
  %76 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !2850
  %77 = lshr i64 %73, 32, !dbg !2862
  %78 = trunc nuw i64 %77 to i32, !dbg !2863
  store i32 %78, ptr %76, align 4, !dbg !2848, !DIAssignID !2864
    #dbg_assign(i32 %78, !2835, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2864, ptr %76, !DIExpression(), !2845)
  %79 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !2850
  store i32 71, ptr %79, align 8, !dbg !2848, !DIAssignID !2865
    #dbg_assign(i32 71, !2835, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2865, ptr %79, !DIExpression(), !2845)
  %80 = getelementptr inbounds nuw i8, ptr %2, i64 44, !dbg !2850
  store i32 0, ptr %80, align 4, !dbg !2848, !DIAssignID !2866
    #dbg_assign(i32 0, !2835, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2866, ptr %80, !DIExpression(), !2845)
  %81 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !2850
  store i64 %54, ptr %81, align 16, !dbg !2848, !DIAssignID !2867
    #dbg_assign(i64 %54, !2835, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 384, 32), !2867, ptr %81, !DIExpression(), !2845)
    #dbg_assign(i64 %54, !2835, !DIExpression(DW_OP_constu, 32, DW_OP_shr, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 416, 32), !2867, ptr %2, !DIExpression(DW_OP_plus_uconst, 52), !2845)
  %82 = getelementptr inbounds nuw i8, ptr %2, i64 56, !dbg !2850
  store i32 7, ptr %82, align 8, !dbg !2848, !DIAssignID !2868
    #dbg_assign(i32 7, !2835, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2868, ptr %82, !DIExpression(), !2845)
  %83 = getelementptr inbounds nuw i8, ptr %2, i64 60, !dbg !2850
  store i32 0, ptr %83, align 4, !dbg !2848, !DIAssignID !2869
    #dbg_assign(i32 0, !2835, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2869, ptr %83, !DIExpression(), !2845)
  %84 = getelementptr inbounds nuw i8, ptr %2, i64 64, !dbg !2850
  store i32 0, ptr %84, align 16, !dbg !2848, !DIAssignID !2870
    #dbg_assign(i32 0, !2835, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !2870, ptr %84, !DIExpression(), !2845)
  %85 = getelementptr inbounds nuw i8, ptr %2, i64 68, !dbg !2850
  store i32 0, ptr %85, align 4, !dbg !2848, !DIAssignID !2871
    #dbg_assign(i32 0, !2835, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !2871, ptr %85, !DIExpression(), !2845)
  %86 = getelementptr inbounds nuw i8, ptr %2, i64 72, !dbg !2850
  store i32 63, ptr %86, align 8, !dbg !2848, !DIAssignID !2872
    #dbg_assign(i32 63, !2835, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !2872, ptr %86, !DIExpression(), !2845)
  %87 = getelementptr inbounds nuw i8, ptr %2, i64 76, !dbg !2850
  store i32 0, ptr %87, align 4, !dbg !2848, !DIAssignID !2873
    #dbg_assign(i32 0, !2835, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !2873, ptr %87, !DIExpression(), !2845)
  call void @Dma_AddData(ptr noundef nonnull %2, i32 noundef 80) #7, !dbg !2874
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !2875
  %88 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2876
  %89 = load i32, ptr addrspace(271) %7, align 4, !dbg !2877
  %90 = lshr i32 %89, 21, !dbg !2878
  %91 = and i32 %90, 1, !dbg !2879
  call void @ObjDraw_DrawParts(ptr noundef %0, ptr noundef %88, i32 noundef 1, i64 noundef %54, i32 noundef 0, i32 noundef %91) #8, !dbg !2880
  call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 0) #7, !dbg !2881
  ret void, !dbg !2882
}

; Function Attrs: noimplicitfloat
declare !dbg !2883 dso_local void @TexFile_UploadOne(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2886 dso_local void @Dma_AddTexFlush() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjGs_AddFadeEnv() local_unnamed_addr #0 !dbg !2887 {
  %1 = alloca [84 x i32], align 16, !DIAssignID !2893
    #dbg_assign(i1 poison, !2889, !DIExpression(), !2893, ptr %1, !DIExpression(), !2894)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #6, !dbg !2895
  store i32 268435476, ptr %1, align 16, !dbg !2896, !DIAssignID !2897
    #dbg_assign(i32 268435476, !2889, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2897, ptr %1, !DIExpression(), !2894)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !2898
  store i32 0, ptr %2, align 4, !dbg !2896, !DIAssignID !2899
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2899, ptr %2, !DIExpression(), !2894)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !2898
  store i32 268435456, ptr %3, align 8, !dbg !2896, !DIAssignID !2900
    #dbg_assign(i32 268435456, !2889, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2900, ptr %3, !DIExpression(), !2894)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !2898
  store i32 1342177300, ptr %4, align 4, !dbg !2896, !DIAssignID !2901
    #dbg_assign(i32 1342177300, !2889, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2901, ptr %4, !DIExpression(), !2894)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2898
  store i32 32787, ptr %5, align 16, !dbg !2896, !DIAssignID !2902
    #dbg_assign(i32 32787, !2889, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2902, ptr %5, !DIExpression(), !2894)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !2898
  store i32 268435456, ptr %6, align 4, !dbg !2896, !DIAssignID !2903
    #dbg_assign(i32 268435456, !2889, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2903, ptr %6, !DIExpression(), !2894)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !2898
  store i32 14, ptr %7, align 8, !dbg !2896, !DIAssignID !2904
    #dbg_assign(i32 14, !2889, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2904, ptr %7, !DIExpression(), !2894)
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !2898
  store i32 0, ptr %8, align 4, !dbg !2896, !DIAssignID !2905
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2905, ptr %8, !DIExpression(), !2894)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !2898
  %10 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !2906
  %11 = and i32 %10, 1, !dbg !2907
  %12 = icmp eq i32 %11, 0, !dbg !2908
  %13 = select i1 %12, i32 524400, i32 524288, !dbg !2909
  store i32 %13, ptr %9, align 16, !dbg !2896, !DIAssignID !2910
    #dbg_assign(i32 %13, !2889, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2910, ptr %9, !DIExpression(), !2894)
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !2898
  store i32 16777215, ptr %14, align 4, !dbg !2896, !DIAssignID !2911
    #dbg_assign(i32 16777215, !2889, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2911, ptr %14, !DIExpression(), !2894)
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !2898
  store i32 76, ptr %15, align 8, !dbg !2896, !DIAssignID !2912
    #dbg_assign(i32 76, !2889, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2912, ptr %15, !DIExpression(), !2894)
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !2898
  store i32 0, ptr %16, align 4, !dbg !2896, !DIAssignID !2913
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2913, ptr %16, !DIExpression(), !2894)
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !2898
  store i32 %13, ptr %17, align 16, !dbg !2896, !DIAssignID !2914
    #dbg_assign(i32 %13, !2889, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2914, ptr %17, !DIExpression(), !2894)
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !2898
  store i32 0, ptr %18, align 4, !dbg !2896, !DIAssignID !2915
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2915, ptr %18, !DIExpression(), !2894)
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !2898
  store i32 77, ptr %19, align 8, !dbg !2896, !DIAssignID !2916
    #dbg_assign(i32 77, !2889, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2916, ptr %19, !DIExpression(), !2894)
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !2898
  store i32 0, ptr %20, align 4, !dbg !2896, !DIAssignID !2917
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2917, ptr %20, !DIExpression(), !2894)
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !2898
  store i32 822083808, ptr %21, align 16, !dbg !2896, !DIAssignID !2918
    #dbg_assign(i32 822083808, !2889, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !2918, ptr %21, !DIExpression(), !2894)
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !2898
  store i32 0, ptr %22, align 4, !dbg !2896, !DIAssignID !2919
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !2919, ptr %22, !DIExpression(), !2894)
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !2898
  store i32 78, ptr %23, align 8, !dbg !2896, !DIAssignID !2920
    #dbg_assign(i32 78, !2889, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !2920, ptr %23, !DIExpression(), !2894)
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 76, !dbg !2898
  store i32 0, ptr %24, align 4, !dbg !2896, !DIAssignID !2921
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !2921, ptr %24, !DIExpression(), !2894)
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !2898
  store i32 822083808, ptr %25, align 16, !dbg !2896, !DIAssignID !2922
    #dbg_assign(i32 822083808, !2889, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !2922, ptr %25, !DIExpression(), !2894)
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !2898
  store i32 0, ptr %26, align 4, !dbg !2896, !DIAssignID !2923
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !2923, ptr %26, !DIExpression(), !2894)
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 88, !dbg !2898
  store i32 79, ptr %27, align 8, !dbg !2896, !DIAssignID !2924
    #dbg_assign(i32 79, !2889, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !2924, ptr %27, !DIExpression(), !2894)
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 92, !dbg !2898
  store i32 0, ptr %28, align 4, !dbg !2896, !DIAssignID !2925
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !2925, ptr %28, !DIExpression(), !2894)
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !2898
  store i32 28672, ptr %29, align 16, !dbg !2896, !DIAssignID !2926
    #dbg_assign(i32 28672, !2889, !DIExpression(DW_OP_LLVM_fragment, 768, 32), !2926, ptr %29, !DIExpression(), !2894)
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !2898
  store i32 29184, ptr %30, align 4, !dbg !2896, !DIAssignID !2927
    #dbg_assign(i32 29184, !2889, !DIExpression(DW_OP_LLVM_fragment, 800, 32), !2927, ptr %30, !DIExpression(), !2894)
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !2898
  store i32 24, ptr %31, align 8, !dbg !2896, !DIAssignID !2928
    #dbg_assign(i32 24, !2889, !DIExpression(DW_OP_LLVM_fragment, 832, 32), !2928, ptr %31, !DIExpression(), !2894)
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 108, !dbg !2898
  store i32 0, ptr %32, align 4, !dbg !2896, !DIAssignID !2929
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 864, 32), !2929, ptr %32, !DIExpression(), !2894)
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 112, !dbg !2898
  store i32 28672, ptr %33, align 16, !dbg !2896, !DIAssignID !2930
    #dbg_assign(i32 28672, !2889, !DIExpression(DW_OP_LLVM_fragment, 896, 32), !2930, ptr %33, !DIExpression(), !2894)
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 116, !dbg !2898
  store i32 29184, ptr %34, align 4, !dbg !2896, !DIAssignID !2931
    #dbg_assign(i32 29184, !2889, !DIExpression(DW_OP_LLVM_fragment, 928, 32), !2931, ptr %34, !DIExpression(), !2894)
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 120, !dbg !2898
  store i32 25, ptr %35, align 8, !dbg !2896, !DIAssignID !2932
    #dbg_assign(i32 25, !2889, !DIExpression(DW_OP_LLVM_fragment, 960, 32), !2932, ptr %35, !DIExpression(), !2894)
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 124, !dbg !2898
  store i32 0, ptr %36, align 4, !dbg !2896, !DIAssignID !2933
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 992, 32), !2933, ptr %36, !DIExpression(), !2894)
  %37 = getelementptr inbounds nuw i8, ptr %1, i64 128, !dbg !2898
  %38 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !2934
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 512, !dbg !2935
  %40 = load i32, ptr addrspace(271) %39, align 16, !dbg !2935
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 516, !dbg !2936
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !2936
  %43 = shl i32 %42, 16, !dbg !2937
  %44 = or i32 %43, %40, !dbg !2938
  store i32 %44, ptr %37, align 16, !dbg !2896, !DIAssignID !2939
    #dbg_assign(i32 %44, !2889, !DIExpression(DW_OP_LLVM_fragment, 1024, 32), !2939, ptr %37, !DIExpression(), !2894)
  %45 = getelementptr inbounds nuw i8, ptr %1, i64 132, !dbg !2898
  %46 = load i32, ptr addrspace(271) %39, align 16, !dbg !2940
  %47 = sext i32 %46 to i64, !dbg !2941
  %48 = load i32, ptr addrspace(271) %41, align 4, !dbg !2942
  %49 = sext i32 %48 to i64, !dbg !2943
  %50 = shl nsw i64 %49, 16, !dbg !2944
  %51 = or i64 %50, %47, !dbg !2945
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 520, !dbg !2946
  %53 = load i32, ptr addrspace(271) %52, align 8, !dbg !2946
  %54 = sext i32 %53 to i64, !dbg !2947
  %55 = shl nsw i64 %54, 32, !dbg !2948
  %56 = or i64 %51, %55, !dbg !2949
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 524, !dbg !2950
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !2950
  %59 = zext i32 %58 to i64, !dbg !2951
  %60 = shl i64 %59, 48, !dbg !2952
  %61 = or i64 %56, %60, !dbg !2953
  %62 = lshr i64 %61, 32, !dbg !2954
  %63 = trunc nuw i64 %62 to i32, !dbg !2955
  store i32 %63, ptr %45, align 4, !dbg !2896, !DIAssignID !2956
    #dbg_assign(i32 %63, !2889, !DIExpression(DW_OP_LLVM_fragment, 1056, 32), !2956, ptr %45, !DIExpression(), !2894)
  %64 = getelementptr inbounds nuw i8, ptr %1, i64 136, !dbg !2898
  store i32 64, ptr %64, align 8, !dbg !2896, !DIAssignID !2957
    #dbg_assign(i32 64, !2889, !DIExpression(DW_OP_LLVM_fragment, 1088, 32), !2957, ptr %64, !DIExpression(), !2894)
  %65 = getelementptr inbounds nuw i8, ptr %1, i64 140, !dbg !2898
  store i32 0, ptr %65, align 4, !dbg !2896, !DIAssignID !2958
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 1120, 32), !2958, ptr %65, !DIExpression(), !2894)
  %66 = getelementptr inbounds nuw i8, ptr %1, i64 144, !dbg !2898
  %67 = load i32, ptr addrspace(271) %39, align 16, !dbg !2959
  %68 = load i32, ptr addrspace(271) %41, align 4, !dbg !2960
  %69 = shl i32 %68, 16, !dbg !2961
  %70 = or i32 %69, %67, !dbg !2962
  store i32 %70, ptr %66, align 16, !dbg !2896, !DIAssignID !2963
    #dbg_assign(i32 %70, !2889, !DIExpression(DW_OP_LLVM_fragment, 1152, 32), !2963, ptr %66, !DIExpression(), !2894)
  %71 = getelementptr inbounds nuw i8, ptr %1, i64 148, !dbg !2898
  %72 = load i32, ptr addrspace(271) %39, align 16, !dbg !2964
  %73 = sext i32 %72 to i64, !dbg !2965
  %74 = load i32, ptr addrspace(271) %41, align 4, !dbg !2966
  %75 = sext i32 %74 to i64, !dbg !2967
  %76 = shl nsw i64 %75, 16, !dbg !2968
  %77 = or i64 %76, %73, !dbg !2969
  %78 = load i32, ptr addrspace(271) %52, align 8, !dbg !2970
  %79 = sext i32 %78 to i64, !dbg !2971
  %80 = shl nsw i64 %79, 32, !dbg !2972
  %81 = or i64 %77, %80, !dbg !2973
  %82 = load i32, ptr addrspace(271) %57, align 4, !dbg !2974
  %83 = zext i32 %82 to i64, !dbg !2975
  %84 = shl i64 %83, 48, !dbg !2976
  %85 = or i64 %81, %84, !dbg !2977
  %86 = lshr i64 %85, 32, !dbg !2978
  %87 = trunc nuw i64 %86 to i32, !dbg !2979
  store i32 %87, ptr %71, align 4, !dbg !2896, !DIAssignID !2980
    #dbg_assign(i32 %87, !2889, !DIExpression(DW_OP_LLVM_fragment, 1184, 32), !2980, ptr %71, !DIExpression(), !2894)
  %88 = getelementptr inbounds nuw i8, ptr %1, i64 152, !dbg !2898
  store i32 65, ptr %88, align 8, !dbg !2896, !DIAssignID !2981
    #dbg_assign(i32 65, !2889, !DIExpression(DW_OP_LLVM_fragment, 1216, 32), !2981, ptr %88, !DIExpression(), !2894)
  %89 = getelementptr inbounds nuw i8, ptr %1, i64 156, !dbg !2898
  store i32 0, ptr %89, align 4, !dbg !2896, !DIAssignID !2982
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 1248, 32), !2982, ptr %89, !DIExpression(), !2894)
  %90 = getelementptr inbounds nuw i8, ptr %1, i64 160, !dbg !2898
  store i32 68, ptr %90, align 16, !dbg !2896, !DIAssignID !2983
    #dbg_assign(i32 68, !2889, !DIExpression(DW_OP_LLVM_fragment, 1280, 32), !2983, ptr %90, !DIExpression(), !2894)
  %91 = getelementptr inbounds nuw i8, ptr %1, i64 164, !dbg !2898
  store i32 0, ptr %91, align 4, !dbg !2896, !DIAssignID !2984
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 1312, 32), !2984, ptr %91, !DIExpression(), !2894)
  %92 = getelementptr inbounds nuw i8, ptr %1, i64 168, !dbg !2898
  store i32 66, ptr %92, align 8, !dbg !2896, !DIAssignID !2985
    #dbg_assign(i32 66, !2889, !DIExpression(DW_OP_LLVM_fragment, 1344, 32), !2985, ptr %92, !DIExpression(), !2894)
  %93 = getelementptr inbounds nuw i8, ptr %1, i64 172, !dbg !2898
  store i32 0, ptr %93, align 4, !dbg !2896, !DIAssignID !2986
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 1376, 32), !2986, ptr %93, !DIExpression(), !2894)
  %94 = getelementptr inbounds nuw i8, ptr %1, i64 176, !dbg !2898
  store i32 88, ptr %94, align 16, !dbg !2896, !DIAssignID !2987
    #dbg_assign(i32 88, !2889, !DIExpression(DW_OP_LLVM_fragment, 1408, 32), !2987, ptr %94, !DIExpression(), !2894)
  %95 = getelementptr inbounds nuw i8, ptr %1, i64 180, !dbg !2898
  store i32 0, ptr %95, align 4, !dbg !2896, !DIAssignID !2988
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 1440, 32), !2988, ptr %95, !DIExpression(), !2894)
  %96 = getelementptr inbounds nuw i8, ptr %1, i64 184, !dbg !2898
  store i32 67, ptr %96, align 8, !dbg !2896, !DIAssignID !2989
    #dbg_assign(i32 67, !2889, !DIExpression(DW_OP_LLVM_fragment, 1472, 32), !2989, ptr %96, !DIExpression(), !2894)
  %97 = getelementptr inbounds nuw i8, ptr %1, i64 188, !dbg !2898
  store i32 0, ptr %97, align 4, !dbg !2896, !DIAssignID !2990
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 1504, 32), !2990, ptr %97, !DIExpression(), !2894)
  %98 = getelementptr inbounds nuw i8, ptr %1, i64 192, !dbg !2898
  store i32 327680, ptr %98, align 16, !dbg !2896, !DIAssignID !2991
    #dbg_assign(i32 327680, !2889, !DIExpression(DW_OP_LLVM_fragment, 1536, 32), !2991, ptr %98, !DIExpression(), !2894)
  %99 = getelementptr inbounds nuw i8, ptr %1, i64 196, !dbg !2898
  store i32 0, ptr %99, align 4, !dbg !2896, !DIAssignID !2992
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 1568, 32), !2992, ptr %99, !DIExpression(), !2894)
  %100 = getelementptr inbounds nuw i8, ptr %1, i64 200, !dbg !2898
  store i32 71, ptr %100, align 8, !dbg !2896, !DIAssignID !2993
    #dbg_assign(i32 71, !2889, !DIExpression(DW_OP_LLVM_fragment, 1600, 32), !2993, ptr %100, !DIExpression(), !2894)
  %101 = getelementptr inbounds nuw i8, ptr %1, i64 204, !dbg !2898
  store i32 0, ptr %101, align 4, !dbg !2896, !DIAssignID !2994
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 1632, 32), !2994, ptr %101, !DIExpression(), !2894)
  %102 = getelementptr inbounds nuw i8, ptr %1, i64 208, !dbg !2898
  store i32 327680, ptr %102, align 16, !dbg !2896, !DIAssignID !2995
    #dbg_assign(i32 327680, !2889, !DIExpression(DW_OP_LLVM_fragment, 1664, 32), !2995, ptr %102, !DIExpression(), !2894)
  %103 = getelementptr inbounds nuw i8, ptr %1, i64 212, !dbg !2898
  store i32 0, ptr %103, align 4, !dbg !2896, !DIAssignID !2996
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 1696, 32), !2996, ptr %103, !DIExpression(), !2894)
  %104 = getelementptr inbounds nuw i8, ptr %1, i64 216, !dbg !2898
  store i32 72, ptr %104, align 8, !dbg !2896, !DIAssignID !2997
    #dbg_assign(i32 72, !2889, !DIExpression(DW_OP_LLVM_fragment, 1728, 32), !2997, ptr %104, !DIExpression(), !2894)
  %105 = getelementptr inbounds nuw i8, ptr %1, i64 220, !dbg !2898
  store i32 0, ptr %105, align 4, !dbg !2896, !DIAssignID !2998
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 1760, 32), !2998, ptr %105, !DIExpression(), !2894)
  %106 = getelementptr inbounds nuw i8, ptr %1, i64 224, !dbg !2898
  store i32 96, ptr %106, align 16, !dbg !2896, !DIAssignID !2999
    #dbg_assign(i32 96, !2889, !DIExpression(DW_OP_LLVM_fragment, 1792, 32), !2999, ptr %106, !DIExpression(), !2894)
  %107 = getelementptr inbounds nuw i8, ptr %1, i64 228, !dbg !2898
  store i32 0, ptr %107, align 4, !dbg !2896, !DIAssignID !3000
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 1824, 32), !3000, ptr %107, !DIExpression(), !2894)
  %108 = getelementptr inbounds nuw i8, ptr %1, i64 232, !dbg !2898
  store i32 20, ptr %108, align 8, !dbg !2896, !DIAssignID !3001
    #dbg_assign(i32 20, !2889, !DIExpression(DW_OP_LLVM_fragment, 1856, 32), !3001, ptr %108, !DIExpression(), !2894)
  %109 = getelementptr inbounds nuw i8, ptr %1, i64 236, !dbg !2898
  store i32 0, ptr %109, align 4, !dbg !2896, !DIAssignID !3002
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 1888, 32), !3002, ptr %109, !DIExpression(), !2894)
  %110 = getelementptr inbounds nuw i8, ptr %1, i64 240, !dbg !2898
  store i32 96, ptr %110, align 16, !dbg !2896, !DIAssignID !3003
    #dbg_assign(i32 96, !2889, !DIExpression(DW_OP_LLVM_fragment, 1920, 32), !3003, ptr %110, !DIExpression(), !2894)
  %111 = getelementptr inbounds nuw i8, ptr %1, i64 244, !dbg !2898
  store i32 0, ptr %111, align 4, !dbg !2896, !DIAssignID !3004
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 1952, 32), !3004, ptr %111, !DIExpression(), !2894)
  %112 = getelementptr inbounds nuw i8, ptr %1, i64 248, !dbg !2898
  store i32 21, ptr %112, align 8, !dbg !2896, !DIAssignID !3005
    #dbg_assign(i32 21, !2889, !DIExpression(DW_OP_LLVM_fragment, 1984, 32), !3005, ptr %112, !DIExpression(), !2894)
  %113 = getelementptr inbounds nuw i8, ptr %1, i64 252, !dbg !2898
  store i32 0, ptr %113, align 4, !dbg !2896, !DIAssignID !3006
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 2016, 32), !3006, ptr %113, !DIExpression(), !2894)
  %114 = getelementptr inbounds nuw i8, ptr %1, i64 256, !dbg !2898
  store i32 0, ptr %114, align 16, !dbg !2896, !DIAssignID !3007
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 2048, 32), !3007, ptr %114, !DIExpression(), !2894)
  %115 = getelementptr inbounds nuw i8, ptr %1, i64 260, !dbg !2898
  store i32 0, ptr %115, align 4, !dbg !2896, !DIAssignID !3008
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 2080, 32), !3008, ptr %115, !DIExpression(), !2894)
  %116 = getelementptr inbounds nuw i8, ptr %1, i64 264, !dbg !2898
  store i32 74, ptr %116, align 8, !dbg !2896, !DIAssignID !3009
    #dbg_assign(i32 74, !2889, !DIExpression(DW_OP_LLVM_fragment, 2112, 32), !3009, ptr %116, !DIExpression(), !2894)
  %117 = getelementptr inbounds nuw i8, ptr %1, i64 268, !dbg !2898
  store i32 0, ptr %117, align 4, !dbg !2896, !DIAssignID !3010
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 2144, 32), !3010, ptr %117, !DIExpression(), !2894)
  %118 = getelementptr inbounds nuw i8, ptr %1, i64 272, !dbg !2898
  store i32 0, ptr %118, align 16, !dbg !2896, !DIAssignID !3011
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 2176, 32), !3011, ptr %118, !DIExpression(), !2894)
  %119 = getelementptr inbounds nuw i8, ptr %1, i64 276, !dbg !2898
  store i32 0, ptr %119, align 4, !dbg !2896, !DIAssignID !3012
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 2208, 32), !3012, ptr %119, !DIExpression(), !2894)
  %120 = getelementptr inbounds nuw i8, ptr %1, i64 280, !dbg !2898
  store i32 75, ptr %120, align 8, !dbg !2896, !DIAssignID !3013
    #dbg_assign(i32 75, !2889, !DIExpression(DW_OP_LLVM_fragment, 2240, 32), !3013, ptr %120, !DIExpression(), !2894)
  %121 = getelementptr inbounds nuw i8, ptr %1, i64 284, !dbg !2898
  store i32 0, ptr %121, align 4, !dbg !2896, !DIAssignID !3014
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 2272, 32), !3014, ptr %121, !DIExpression(), !2894)
  %122 = getelementptr inbounds nuw i8, ptr %1, i64 288, !dbg !2898
  store i32 0, ptr %122, align 16, !dbg !2896, !DIAssignID !3015
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 2304, 32), !3015, ptr %122, !DIExpression(), !2894)
  %123 = getelementptr inbounds nuw i8, ptr %1, i64 292, !dbg !2898
  store i32 0, ptr %123, align 4, !dbg !2896, !DIAssignID !3016
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 2336, 32), !3016, ptr %123, !DIExpression(), !2894)
  %124 = getelementptr inbounds nuw i8, ptr %1, i64 296, !dbg !2898
  store i32 8, ptr %124, align 8, !dbg !2896, !DIAssignID !3017
    #dbg_assign(i32 8, !2889, !DIExpression(DW_OP_LLVM_fragment, 2368, 32), !3017, ptr %124, !DIExpression(), !2894)
  %125 = getelementptr inbounds nuw i8, ptr %1, i64 300, !dbg !2898
  store i32 0, ptr %125, align 4, !dbg !2896, !DIAssignID !3018
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 2400, 32), !3018, ptr %125, !DIExpression(), !2894)
  %126 = getelementptr inbounds nuw i8, ptr %1, i64 304, !dbg !2898
  store i32 5, ptr %126, align 16, !dbg !2896, !DIAssignID !3019
    #dbg_assign(i32 5, !2889, !DIExpression(DW_OP_LLVM_fragment, 2432, 32), !3019, ptr %126, !DIExpression(), !2894)
  %127 = getelementptr inbounds nuw i8, ptr %1, i64 308, !dbg !2898
  store i32 0, ptr %127, align 4, !dbg !2896, !DIAssignID !3020
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 2464, 32), !3020, ptr %127, !DIExpression(), !2894)
  %128 = getelementptr inbounds nuw i8, ptr %1, i64 312, !dbg !2898
  store i32 9, ptr %128, align 8, !dbg !2896, !DIAssignID !3021
    #dbg_assign(i32 9, !2889, !DIExpression(DW_OP_LLVM_fragment, 2496, 32), !3021, ptr %128, !DIExpression(), !2894)
  %129 = getelementptr inbounds nuw i8, ptr %1, i64 316, !dbg !2898
  store i32 0, ptr %129, align 4, !dbg !2896, !DIAssignID !3022
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 2528, 32), !3022, ptr %129, !DIExpression(), !2894)
  %130 = getelementptr inbounds nuw i8, ptr %1, i64 320, !dbg !2898
  store i32 1, ptr %130, align 16, !dbg !2896, !DIAssignID !3023
    #dbg_assign(i32 1, !2889, !DIExpression(DW_OP_LLVM_fragment, 2560, 32), !3023, ptr %130, !DIExpression(), !2894)
  %131 = getelementptr inbounds nuw i8, ptr %1, i64 324, !dbg !2898
  store i32 0, ptr %131, align 4, !dbg !2896, !DIAssignID !3024
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 2592, 32), !3024, ptr %131, !DIExpression(), !2894)
  %132 = getelementptr inbounds nuw i8, ptr %1, i64 328, !dbg !2898
  store i32 70, ptr %132, align 8, !dbg !2896, !DIAssignID !3025
    #dbg_assign(i32 70, !2889, !DIExpression(DW_OP_LLVM_fragment, 2624, 32), !3025, ptr %132, !DIExpression(), !2894)
  %133 = getelementptr inbounds nuw i8, ptr %1, i64 332, !dbg !2898
  store i32 0, ptr %133, align 4, !dbg !2896, !DIAssignID !3026
    #dbg_assign(i32 0, !2889, !DIExpression(DW_OP_LLVM_fragment, 2656, 32), !3026, ptr %133, !DIExpression(), !2894)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 336) #7, !dbg !3027
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #6, !dbg !3028
  ret void, !dbg !3029
}

; Function Attrs: noimplicitfloat
declare !dbg !3030 dso_local void @Dma_AddZbuf(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3031 dso_local ptr @Vu1Pkt_LoadProg1() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjGs_AddFadeTex(i64 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2836 {
  %3 = alloca [20 x i32], align 16, !DIAssignID !3032
    #dbg_assign(i1 poison, !2835, !DIExpression(), !3032, ptr %3, !DIExpression(), !3033)
    #dbg_value(i64 %0, !2840, !DIExpression(), !3033)
    #dbg_value(i32 %1, !2841, !DIExpression(), !3033)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !3034
  store i32 268435460, ptr %3, align 16, !dbg !3035, !DIAssignID !3036
    #dbg_assign(i32 268435460, !2835, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3036, ptr %3, !DIExpression(), !3033)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3037
  store i32 0, ptr %4, align 4, !dbg !3035, !DIAssignID !3038
    #dbg_assign(i32 0, !2835, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3038, ptr %4, !DIExpression(), !3033)
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !3037
  store i32 268435456, ptr %5, align 8, !dbg !3035, !DIAssignID !3039
    #dbg_assign(i32 268435456, !2835, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3039, ptr %5, !DIExpression(), !3033)
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !3037
  store i32 1342177284, ptr %6, align 4, !dbg !3035, !DIAssignID !3040
    #dbg_assign(i32 1342177284, !2835, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3040, ptr %6, !DIExpression(), !3033)
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !3037
  store i32 32771, ptr %7, align 16, !dbg !3035, !DIAssignID !3041
    #dbg_assign(i32 32771, !2835, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !3041, ptr %7, !DIExpression(), !3033)
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !3037
  store i32 268435456, ptr %8, align 4, !dbg !3035, !DIAssignID !3042
    #dbg_assign(i32 268435456, !2835, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !3042, ptr %8, !DIExpression(), !3033)
  %9 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !3037
  store i32 14, ptr %9, align 8, !dbg !3035, !DIAssignID !3043
    #dbg_assign(i32 14, !2835, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !3043, ptr %9, !DIExpression(), !3033)
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !3037
  store i32 0, ptr %10, align 4, !dbg !3035, !DIAssignID !3044
    #dbg_assign(i32 0, !2835, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !3044, ptr %10, !DIExpression(), !3033)
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !3037
  %12 = sext i32 %1 to i64, !dbg !3045
  %13 = shl nsw i64 %12, 4, !dbg !3046
  %14 = trunc i64 %13 to i32, !dbg !3047
  %15 = or i32 %14, 327684, !dbg !3047
  store i32 %15, ptr %11, align 16, !dbg !3035, !DIAssignID !3048
    #dbg_assign(i32 %15, !2835, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !3048, ptr %11, !DIExpression(), !3033)
  %16 = getelementptr inbounds nuw i8, ptr %3, i64 36, !dbg !3037
  %17 = lshr i64 %13, 32, !dbg !3049
  %18 = trunc nuw i64 %17 to i32, !dbg !3050
  store i32 %18, ptr %16, align 4, !dbg !3035, !DIAssignID !3051
    #dbg_assign(i32 %18, !2835, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !3051, ptr %16, !DIExpression(), !3033)
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 40, !dbg !3037
  store i32 71, ptr %19, align 8, !dbg !3035, !DIAssignID !3052
    #dbg_assign(i32 71, !2835, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !3052, ptr %19, !DIExpression(), !3033)
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 44, !dbg !3037
  store i32 0, ptr %20, align 4, !dbg !3035, !DIAssignID !3053
    #dbg_assign(i32 0, !2835, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !3053, ptr %20, !DIExpression(), !3033)
  %21 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !3037
  store i64 %0, ptr %21, align 16, !dbg !3035, !DIAssignID !3054
    #dbg_assign(i64 %0, !2835, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 384, 32), !3054, ptr %21, !DIExpression(), !3033)
    #dbg_assign(i64 %0, !2835, !DIExpression(DW_OP_constu, 32, DW_OP_shr, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 416, 32), !3054, ptr %3, !DIExpression(DW_OP_plus_uconst, 52), !3033)
  %22 = getelementptr inbounds nuw i8, ptr %3, i64 56, !dbg !3037
  store i32 7, ptr %22, align 8, !dbg !3035, !DIAssignID !3055
    #dbg_assign(i32 7, !2835, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !3055, ptr %22, !DIExpression(), !3033)
  %23 = getelementptr inbounds nuw i8, ptr %3, i64 60, !dbg !3037
  store i32 0, ptr %23, align 4, !dbg !3035, !DIAssignID !3056
    #dbg_assign(i32 0, !2835, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !3056, ptr %23, !DIExpression(), !3033)
  %24 = getelementptr inbounds nuw i8, ptr %3, i64 64, !dbg !3037
  store i32 0, ptr %24, align 16, !dbg !3035, !DIAssignID !3057
    #dbg_assign(i32 0, !2835, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !3057, ptr %24, !DIExpression(), !3033)
  %25 = getelementptr inbounds nuw i8, ptr %3, i64 68, !dbg !3037
  store i32 0, ptr %25, align 4, !dbg !3035, !DIAssignID !3058
    #dbg_assign(i32 0, !2835, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !3058, ptr %25, !DIExpression(), !3033)
  %26 = getelementptr inbounds nuw i8, ptr %3, i64 72, !dbg !3037
  store i32 63, ptr %26, align 8, !dbg !3035, !DIAssignID !3059
    #dbg_assign(i32 63, !2835, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !3059, ptr %26, !DIExpression(), !3033)
  %27 = getelementptr inbounds nuw i8, ptr %3, i64 76, !dbg !3037
  store i32 0, ptr %27, align 4, !dbg !3035, !DIAssignID !3060
    #dbg_assign(i32 0, !2835, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !3060, ptr %27, !DIExpression(), !3033)
  call void @Dma_AddData(ptr noundef nonnull %3, i32 noundef 80) #7, !dbg !3061
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !3062
  ret void, !dbg !3063
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjDraw_DrawPartsFlat(ptr noundef %0) local_unnamed_addr #0 !dbg !3064 {
    #dbg_value(ptr %0, !3066, !DIExpression(), !3067)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2800, !dbg !3068
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3068
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !3069
  tail call void @ObjDraw_DrawParts(ptr noundef %0, ptr noundef %4, i32 noundef 2, i64 noundef 0, i32 noundef 0, i32 noundef 0) #8, !dbg !3070
  ret void, !dbg !3071
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObjDraw_End() local_unnamed_addr #0 !dbg !3072 {
  tail call void @BtlObjDraw_SetEnv() #8, !dbg !3073
  ret void, !dbg !3074
}

; Function Attrs: noimplicitfloat
declare !dbg !3075 dso_local i32 @Port_BloodSurfaceActor(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3078 dso_local void @Port_GsBloodPart(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3081 dso_local void @Dma_AddAlpha(i64 noundef) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #5

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #5 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { nounwind }
attributes #7 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #8 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!113, !114, !115, !116, !117, !118, !119}
!llvm.ident = !{!120}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/tmp/bt3-wish-pomulos/src/sys/gfxm_d_c.c", directory: "/tmp/bt3-wish-pomulos")
!2 = !{!3, !15, !18, !61, !9, !48, !70, !71, !72, !77, !16, !87, !110, !111}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjSeamSec", file: !5, line: 48, baseType: !6)
!5 = !DIFile(filename: "include/sys/gfxm_d_c.h", directory: "/tmp/bt3-wish-pomulos")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjSeamSec", file: !5, line: 43, size: 128, elements: !7)
!7 = !{!8, !12, !13, !14}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "vtxCount", scope: !6, file: !5, line: 44, baseType: !9, size: 32)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !10, line: 17, baseType: !11)
!10 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-wish-pomulos")
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "triCount", scope: !6, file: !5, line: 45, baseType: !9, size: 32, offset: 32)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "vtxOfs", scope: !6, file: !5, line: 46, baseType: !9, size: 32, offset: 64)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "triOfs", scope: !6, file: !5, line: 47, baseType: !9, size: 32, offset: 96)
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 32)
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !10, line: 14, baseType: !17)
!17 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 32)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjSeamVtx", file: !5, line: 32, baseType: !20)
!20 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjSeamVtx", file: !5, line: 20, size: 896, elements: !21)
!21 = !{!22, !32, !37, !38, !39, !55, !59, !60}
!22 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !20, file: !5, line: 21, baseType: !23, size: 128)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !24, line: 13, baseType: !25)
!24 = !DIFile(filename: "include/sys/math3d.h", directory: "/tmp/bt3-wish-pomulos")
!25 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !24, line: 8, size: 128, elements: !26)
!26 = !{!27, !29, !30, !31}
!27 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !25, file: !24, line: 9, baseType: !28, size: 32)
!28 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !25, file: !24, line: 10, baseType: !28, size: 32, offset: 32)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !25, file: !24, line: 11, baseType: !28, size: 32, offset: 64)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !25, file: !24, line: 12, baseType: !28, size: 32, offset: 96)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "normal", scope: !20, file: !5, line: 22, baseType: !33, size: 96, offset: 128)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 96, elements: !35)
!34 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !10, line: 21, baseType: !28)
!35 = !{!36}
!36 = !DISubrange(count: 3)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !20, file: !5, line: 23, baseType: !9, size: 32, offset: 224)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !20, file: !5, line: 24, baseType: !23, size: 128, offset: 256)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "xyz", scope: !20, file: !5, line: 28, baseType: !40, size: 128, offset: 384)
!40 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !20, file: !5, line: 25, size: 128, elements: !41)
!41 = !{!42, !51}
!42 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !40, file: !5, line: 26, baseType: !43, size: 128, align: 128)
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "u128", file: !44, line: 9, baseType: !45)
!44 = !DIFile(filename: "include/sys/dma.h", directory: "/tmp/bt3-wish-pomulos")
!45 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !44, line: 9, size: 128, align: 128, elements: !46)
!46 = !{!47, !50}
!47 = !DIDerivedType(tag: DW_TAG_member, name: "lo", scope: !45, file: !44, line: 9, baseType: !48, size: 64)
!48 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !10, line: 20, baseType: !49)
!49 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "hi", scope: !45, file: !44, line: 9, baseType: !48, size: 64, offset: 64)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !40, file: !5, line: 27, baseType: !52, size: 128)
!52 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 128, elements: !53)
!53 = !{!54}
!54 = !DISubrange(count: 4)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !20, file: !5, line: 29, baseType: !56, size: 128, offset: 512)
!56 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 128, elements: !57)
!57 = !{!58}
!58 = !DISubrange(count: 16)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "stBase", scope: !20, file: !5, line: 30, baseType: !43, size: 128, align: 128, offset: 640)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "stShade", scope: !20, file: !5, line: 31, baseType: !43, size: 128, align: 128, offset: 768)
!61 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 32)
!62 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjSeamTri", file: !5, line: 40, baseType: !63)
!63 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjSeamTri", file: !5, line: 35, size: 256, elements: !64)
!64 = !{!65, !67, !68, !69}
!65 = !DIDerivedType(tag: DW_TAG_member, name: "idx", scope: !63, file: !5, line: 36, baseType: !66, size: 96)
!66 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 96, elements: !35)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !63, file: !5, line: 37, baseType: !9, size: 32, offset: 96)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "tex0Base", scope: !63, file: !5, line: 38, baseType: !48, size: 64, offset: 128)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "tex0Shade", scope: !63, file: !5, line: 39, baseType: !48, size: 64, offset: 192)
!70 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 32)
!71 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 32)
!72 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !73, size: 32)
!73 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjDrawFlagBits", file: !5, line: 131, baseType: !74)
!74 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjDrawFlagBits", file: !5, line: 121, size: 64, align: 64, elements: !75)
!75 = !{!76, !79, !80, !81, !82, !83, !84, !85, !86}
!76 = !DIDerivedType(tag: DW_TAG_member, name: "bit0", scope: !74, file: !5, line: 122, baseType: !77, size: 1, flags: DIFlagBitField, extraData: i64 0)
!77 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !10, line: 18, baseType: !78)
!78 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "visible", scope: !74, file: !5, line: 123, baseType: !77, size: 1, offset: 1, flags: DIFlagBitField, extraData: i64 0)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "bit2", scope: !74, file: !5, line: 124, baseType: !77, size: 1, offset: 2, flags: DIFlagBitField, extraData: i64 0)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "bit3", scope: !74, file: !5, line: 125, baseType: !77, size: 1, offset: 3, flags: DIFlagBitField, extraData: i64 0)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "bit4", scope: !74, file: !5, line: 126, baseType: !77, size: 1, offset: 4, flags: DIFlagBitField, extraData: i64 0)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "bits5", scope: !74, file: !5, line: 127, baseType: !77, size: 11, offset: 5, flags: DIFlagBitField, extraData: i64 0)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "colorStage", scope: !74, file: !5, line: 128, baseType: !77, size: 1, offset: 16, flags: DIFlagBitField, extraData: i64 0)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "colorA", scope: !74, file: !5, line: 129, baseType: !77, size: 1, offset: 17, flags: DIFlagBitField, extraData: i64 0)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "rest", scope: !74, file: !5, line: 130, baseType: !77, size: 14, offset: 18, flags: DIFlagBitField, extraData: i64 0)
!87 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !88, size: 32)
!88 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjDrawPart", file: !5, line: 86, baseType: !89)
!89 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjDrawPart", file: !5, line: 74, size: 800, elements: !90)
!90 = !{!91, !92, !95, !96, !97, !98, !99, !100, !101, !102, !106}
!91 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !89, file: !5, line: 75, baseType: !9, size: 32)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "unk04", scope: !89, file: !5, line: 76, baseType: !93, size: 16, offset: 32)
!93 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !10, line: 16, baseType: !94)
!94 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "last", scope: !89, file: !5, line: 77, baseType: !93, size: 16, offset: 48)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "enabled", scope: !89, file: !5, line: 78, baseType: !93, size: 16, offset: 64)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !89, file: !5, line: 79, baseType: !93, size: 16, offset: 80)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !89, file: !5, line: 80, baseType: !93, size: 16, offset: 96)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "unk0E", scope: !89, file: !5, line: 81, baseType: !93, size: 16, offset: 112)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "ofsA", scope: !89, file: !5, line: 82, baseType: !23, size: 128, offset: 128)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "ofsB", scope: !89, file: !5, line: 83, baseType: !23, size: 128, offset: 256)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !89, file: !5, line: 84, baseType: !103, size: 384, offset: 384)
!103 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 384, elements: !104)
!104 = !{!105}
!105 = !DISubrange(count: 48)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "chain", scope: !89, file: !5, line: 85, baseType: !107, size: 8, offset: 768)
!107 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 8, elements: !108)
!108 = !{!109}
!109 = !DISubrange(count: 1)
!110 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 32)
!111 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !112, size: 32)
!112 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !77)
!113 = !{i32 7, !"Dwarf Version", i32 4}
!114 = !{i32 2, !"Debug Info Version", i32 3}
!115 = !{i32 1, !"wchar_size", i32 2}
!116 = !{i32 8, !"PIC Level", i32 2}
!117 = !{i32 7, !"uwtable", i32 2}
!118 = !{i32 1, !"MaxTLSAlign", i32 65536}
!119 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!120 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!121 = distinct !DISubprogram(name: "ObjSeam_Transform", scope: !122, file: !122, line: 81, type: !123, scopeLine: 81, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !240, keyInstructions: true)
!122 = !DIFile(filename: "src/sys/gfxm_d_c.c", directory: "/tmp/bt3-wish-pomulos")
!123 = !DISubroutineType(types: !124)
!124 = !{null, !125, !239}
!125 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !126, size: 64)
!126 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjDrawObj", file: !5, line: 147, baseType: !127)
!127 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjDrawObj", file: !5, line: 143, size: 22752, elements: !128)
!128 = !{!129, !133, !215}
!129 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !127, file: !5, line: 144, baseType: !130, size: 192)
!130 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 192, elements: !131)
!131 = !{!132}
!132 = !DISubrange(count: 24)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "mdl", scope: !127, file: !5, line: 145, baseType: !134, size: 20800, offset: 192)
!134 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjDrawMdl", file: !5, line: 107, baseType: !135)
!135 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjDrawMdl", file: !5, line: 98, size: 20800, elements: !136)
!136 = !{!137, !141, !172, !173, !205, !206, !210, !211}
!137 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !135, file: !5, line: 99, baseType: !138, size: 320)
!138 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 320, elements: !139)
!139 = !{!140}
!140 = !DISubrange(count: 40)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "model", scope: !135, file: !5, line: 100, baseType: !142, size: 32, offset: 320)
!142 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !143, size: 32)
!143 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjDrawModel", file: !5, line: 71, baseType: !144)
!144 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjDrawModel", file: !5, line: 51, size: 928, elements: !145)
!145 = !{!146, !150, !151, !155, !156, !157, !158, !159, !160, !161, !162, !163, !165, !166, !167, !168, !169, !170, !171}
!146 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !144, file: !5, line: 52, baseType: !147, size: 96)
!147 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 96, elements: !148)
!148 = !{!149}
!149 = !DISubrange(count: 12)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !144, file: !5, line: 53, baseType: !77, size: 32, offset: 96)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !144, file: !5, line: 54, baseType: !152, size: 480, offset: 128)
!152 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 480, elements: !153)
!153 = !{!154}
!154 = !DISubrange(count: 60)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "faceTex", scope: !144, file: !5, line: 55, baseType: !16, size: 8, offset: 608)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "fadeTex", scope: !144, file: !5, line: 56, baseType: !16, size: 8, offset: 616)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "texFirst", scope: !144, file: !5, line: 57, baseType: !16, size: 8, offset: 624)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "texCount", scope: !144, file: !5, line: 58, baseType: !16, size: 8, offset: 632)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "clutFirst", scope: !144, file: !5, line: 59, baseType: !16, size: 8, offset: 640)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "clutCount", scope: !144, file: !5, line: 60, baseType: !16, size: 8, offset: 648)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "fadeFirst", scope: !144, file: !5, line: 61, baseType: !16, size: 8, offset: 656)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "fadeCount", scope: !144, file: !5, line: 62, baseType: !16, size: 8, offset: 664)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !144, file: !5, line: 63, baseType: !164, size: 32, offset: 672)
!164 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 32, elements: !53)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "tbp", scope: !144, file: !5, line: 64, baseType: !9, size: 32, offset: 704)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "cbp", scope: !144, file: !5, line: 65, baseType: !9, size: 32, offset: 736)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "clutTbp", scope: !144, file: !5, line: 66, baseType: !9, size: 32, offset: 768)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "fadeTbp", scope: !144, file: !5, line: 67, baseType: !9, size: 32, offset: 800)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "fadeCbp", scope: !144, file: !5, line: 68, baseType: !9, size: 32, offset: 832)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "unk6C", scope: !144, file: !5, line: 69, baseType: !164, size: 32, offset: 864)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "seamOfs", scope: !144, file: !5, line: 70, baseType: !9, size: 32, offset: 896)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "parts", scope: !135, file: !5, line: 101, baseType: !87, size: 32, offset: 352)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !135, file: !5, line: 102, baseType: !174, size: 32, offset: 384)
!174 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !175, size: 32)
!175 = !DIDerivedType(tag: DW_TAG_typedef, name: "TexFile", file: !176, line: 52, baseType: !177)
!176 = !DIFile(filename: "include/sys/gfxm_b_b.h", directory: "/tmp/bt3-wish-pomulos")
!177 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TexFile", file: !176, line: 47, size: 160, elements: !178)
!178 = !{!179, !180, !181, !185}
!179 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !177, file: !176, line: 48, baseType: !77, size: 32)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "entOfs", scope: !177, file: !176, line: 49, baseType: !77, size: 32, offset: 32)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "unk08", scope: !177, file: !176, line: 50, baseType: !182, size: 64, offset: 64)
!182 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 64, elements: !183)
!183 = !{!184}
!184 = !DISubrange(count: 8)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "ent", scope: !177, file: !176, line: 51, baseType: !186, size: 32, offset: 128)
!186 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !187, size: 32)
!187 = !DIDerivedType(tag: DW_TAG_typedef, name: "TexEntry", file: !176, line: 44, baseType: !188)
!188 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TexEntry", file: !176, line: 29, size: 512, elements: !189)
!189 = !{!190, !191, !192, !193, !194, !195, !196, !197, !198, !199, !200, !201, !202, !204}
!190 = !DIDerivedType(tag: DW_TAG_member, name: "pixOfs", scope: !188, file: !176, line: 30, baseType: !77, size: 32)
!191 = !DIDerivedType(tag: DW_TAG_member, name: "clutOfs", scope: !188, file: !176, line: 31, baseType: !77, size: 32, offset: 32)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "pixSize", scope: !188, file: !176, line: 32, baseType: !9, size: 32, offset: 64)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "clutSize", scope: !188, file: !176, line: 33, baseType: !9, size: 32, offset: 96)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "tbpStep", scope: !188, file: !176, line: 34, baseType: !9, size: 32, offset: 128)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "cbpStep", scope: !188, file: !176, line: 35, baseType: !9, size: 32, offset: 160)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "pixBlt", scope: !188, file: !176, line: 36, baseType: !77, size: 32, offset: 192)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "clutBlt", scope: !188, file: !176, line: 37, baseType: !77, size: 32, offset: 224)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "tbpOfs", scope: !188, file: !176, line: 38, baseType: !9, size: 32, offset: 256)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "cbpOfs", scope: !188, file: !176, line: 39, baseType: !9, size: 32, offset: 288)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !188, file: !176, line: 40, baseType: !182, size: 64, offset: 320)
!201 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !188, file: !176, line: 41, baseType: !48, size: 64, offset: 384)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "pix", scope: !188, file: !176, line: 42, baseType: !203, size: 32, offset: 448)
!203 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "clut", scope: !188, file: !176, line: 43, baseType: !203, size: 32, offset: 480)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "unk34", scope: !135, file: !5, line: 103, baseType: !56, size: 128, offset: 416)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "chains", scope: !135, file: !5, line: 104, baseType: !207, size: 17920, offset: 544)
!207 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 17920, elements: !208)
!208 = !{!209}
!209 = !DISubrange(count: 560)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "param", scope: !135, file: !5, line: 105, baseType: !15, size: 32, offset: 18464)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "unk908", scope: !135, file: !5, line: 106, baseType: !212, size: 2304, offset: 18496)
!212 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 2304, elements: !213)
!213 = !{!214}
!214 = !DISubrange(count: 288)
!215 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !127, file: !5, line: 146, baseType: !216, size: 1760, offset: 20992)
!216 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjDrawState", file: !5, line: 141, baseType: !217)
!217 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjDrawState", file: !5, line: 134, size: 1760, elements: !218)
!218 = !{!219, !220, !221, !235, !237, !238}
!219 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !217, file: !5, line: 135, baseType: !77, size: 32)
!220 = !DIDerivedType(tag: DW_TAG_member, name: "unk04", scope: !217, file: !5, line: 136, baseType: !147, size: 96, offset: 32)
!221 = !DIDerivedType(tag: DW_TAG_member, name: "views", scope: !217, file: !5, line: 137, baseType: !222, size: 1280, offset: 128)
!222 = !DICompositeType(tag: DW_TAG_array_type, baseType: !223, size: 1280, elements: !233)
!223 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjDrawView", file: !5, line: 118, baseType: !224)
!224 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjDrawView", file: !5, line: 110, size: 640, elements: !225)
!225 = !{!226, !227, !228, !229, !230, !231, !232}
!226 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !224, file: !5, line: 111, baseType: !9, size: 32)
!227 = !DIDerivedType(tag: DW_TAG_member, name: "unk04", scope: !224, file: !5, line: 112, baseType: !147, size: 96, offset: 32)
!228 = !DIDerivedType(tag: DW_TAG_member, name: "lightDir", scope: !224, file: !5, line: 113, baseType: !23, size: 128, offset: 128)
!229 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !224, file: !5, line: 114, baseType: !23, size: 128, offset: 256)
!230 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !224, file: !5, line: 115, baseType: !23, size: 128, offset: 384)
!231 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !224, file: !5, line: 116, baseType: !34, size: 32, offset: 512)
!232 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !224, file: !5, line: 117, baseType: !147, size: 96, offset: 544)
!233 = !{!234}
!234 = !DISubrange(count: 2)
!235 = !DIDerivedType(tag: DW_TAG_member, name: "view", scope: !217, file: !5, line: 138, baseType: !236, size: 32, offset: 1408)
!236 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !223, size: 32)
!237 = !DIDerivedType(tag: DW_TAG_member, name: "unkB4", scope: !217, file: !5, line: 139, baseType: !130, size: 192, offset: 1440)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "tint", scope: !217, file: !5, line: 140, baseType: !23, size: 128, offset: 1632)
!239 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !223, size: 64)
!240 = !{!241, !242, !243, !257, !258, !259, !260, !265}
!241 = !DILocalVariable(name: "obj", arg: 1, scope: !121, file: !122, line: 81, type: !125)
!242 = !DILocalVariable(name: "view", arg: 2, scope: !121, file: !122, line: 81, type: !239)
!243 = !DILocalVariable(name: "work", scope: !121, file: !122, line: 82, type: !244)
!244 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjSeamWork", file: !5, line: 173, baseType: !245)
!245 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjSeamWork", file: !5, line: 168, size: 1664, elements: !246)
!246 = !{!247, !254, !255, !256}
!247 = !DIDerivedType(tag: DW_TAG_member, name: "lightA", scope: !245, file: !5, line: 169, baseType: !248, size: 512)
!248 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !24, line: 27, baseType: !249)
!249 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !24, line: 25, size: 512, elements: !250)
!250 = !{!251}
!251 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !249, file: !24, line: 26, baseType: !252, size: 512)
!252 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 512, elements: !253)
!253 = !{!54, !54}
!254 = !DIDerivedType(tag: DW_TAG_member, name: "lightB", scope: !245, file: !5, line: 170, baseType: !248, size: 512, offset: 512)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "light", scope: !245, file: !5, line: 171, baseType: !248, size: 512, offset: 1024)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "k", scope: !245, file: !5, line: 172, baseType: !23, size: 128, offset: 1536)
!257 = !DILocalVariable(name: "sec", scope: !121, file: !122, line: 83, type: !3)
!258 = !DILocalVariable(name: "vtx", scope: !121, file: !122, line: 84, type: !18)
!259 = !DILocalVariable(name: "i", scope: !121, file: !122, line: 85, type: !9)
!260 = !DILocalVariable(name: "part", scope: !261, file: !122, line: 93, type: !87)
!261 = distinct !DILexicalBlock(scope: !262, file: !122, line: 92, column: 45)
!262 = distinct !DILexicalBlock(scope: !263, file: !122, line: 92, column: 9)
!263 = distinct !DILexicalBlock(scope: !264, file: !122, line: 87, column: 39)
!264 = distinct !DILexicalBlock(scope: !121, file: !122, line: 87, column: 9)
!265 = !DILocalVariable(name: "node", scope: !261, file: !122, line: 94, type: !266)
!266 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !267, size: 32)
!267 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjDrawNode", file: !5, line: 95, baseType: !268)
!268 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjDrawNode", file: !5, line: 89, size: 1152, elements: !269)
!269 = !{!270, !271, !272, !274, !275}
!270 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !268, file: !5, line: 90, baseType: !147, size: 96)
!271 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !268, file: !5, line: 91, baseType: !16, size: 8, offset: 96)
!272 = !DIDerivedType(tag: DW_TAG_member, name: "unk0D", scope: !268, file: !5, line: 92, baseType: !273, size: 24, offset: 104)
!273 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 24, elements: !35)
!274 = !DIDerivedType(tag: DW_TAG_member, name: "mtxA", scope: !268, file: !5, line: 93, baseType: !248, size: 512, offset: 128)
!275 = !DIDerivedType(tag: DW_TAG_member, name: "mtxB", scope: !268, file: !5, line: 94, baseType: !248, size: 512, offset: 640)
!276 = distinct !DIAssignID()
!277 = !DILocation(line: 0, scope: !121)
!278 = !DILocation(line: 82, column: 5, scope: !121)
!279 = !DILocation(line: 87, column: 18, scope: !264)
!280 = !DILocation(line: 87, column: 25, scope: !264)
!281 = !DILocation(line: 87, column: 33, scope: !264, atomGroup: 1, atomRank: 2)
!282 = !DILocation(line: 87, column: 33, scope: !264, atomGroup: 1, atomRank: 1)
!283 = !DILocation(line: 88, column: 83, scope: !263, atomGroup: 2, atomRank: 2)
!284 = !DILocation(line: 89, column: 90, scope: !263)
!285 = !DILocation(line: 89, column: 83, scope: !263, atomGroup: 3, atomRank: 2)
!286 = !DILocation(line: 90, column: 35, scope: !263)
!287 = !DILocation(line: 90, column: 49, scope: !263)
!288 = !DILocation(line: 90, column: 9, scope: !263)
!289 = !DILocation(line: 91, column: 16, scope: !263)
!290 = !DILocation(line: 91, column: 18, scope: !263, atomGroup: 4, atomRank: 1)
!291 = distinct !DIAssignID()
!292 = !DILocation(line: 92, column: 30, scope: !262)
!293 = !DILocation(line: 92, column: 23, scope: !262, atomGroup: 134, atomRank: 1)
!294 = !DILocation(line: 92, column: 9, scope: !263, atomGroup: 135, atomRank: 1)
!295 = !DILocation(line: 93, column: 71, scope: !261)
!296 = !DILocation(line: 93, column: 78, scope: !261)
!297 = !DILocation(line: 93, column: 49, scope: !261, atomGroup: 8, atomRank: 3)
!298 = !DILocation(line: 93, column: 49, scope: !261, atomGroup: 8, atomRank: 2)
!299 = !DILocation(line: 0, scope: !261)
!300 = !DILocation(line: 94, column: 76, scope: !261)
!301 = !DILocation(line: 94, column: 49, scope: !261, atomGroup: 9, atomRank: 3)
!302 = !DILocation(line: 94, column: 49, scope: !261, atomGroup: 9, atomRank: 2)
!303 = !DILocation(line: 96, column: 34, scope: !261)
!304 = !DILocation(line: 96, column: 57, scope: !261)
!305 = !DILocation(line: 96, column: 50, scope: !261)
!306 = !DILocation(line: 96, column: 70, scope: !261)
!307 = !DILocation(line: 96, column: 63, scope: !261)
!308 = !DILocation(line: 96, column: 13, scope: !261)
!309 = !DILocation(line: 92, column: 41, scope: !262, atomGroup: 10, atomRank: 2)
!310 = !DILocation(line: 92, column: 23, scope: !262, atomGroup: 6, atomRank: 1)
!311 = !DILocation(line: 92, column: 9, scope: !263, atomGroup: 7, atomRank: 1)
!312 = distinct !{!312, !313, !314}
!313 = !DILocation(line: 92, column: 9, scope: !263)
!314 = !DILocation(line: 97, column: 9, scope: !263)
!315 = !DILocation(line: 98, column: 9, scope: !263)
!316 = !DILocation(line: 99, column: 5, scope: !263)
!317 = !DILocation(line: 100, column: 1, scope: !121)
!318 = !DILocation(line: 100, column: 1, scope: !121, atomGroup: 12, atomRank: 1)
!319 = !DISubprogram(name: "Mtx_MakeNormalLight", scope: !122, file: !122, line: 48, type: !320, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!320 = !DISubroutineType(types: !321)
!321 = !{null, !322, !323, !323, !323}
!322 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !248, size: 64)
!323 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!324 = !DISubprogram(name: "BtlObj_FindBound", scope: !122, file: !122, line: 58, type: !325, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!325 = !DISubroutineType(types: !326)
!326 = !{!327, !125, !9}
!327 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !88, size: 64)
!328 = !DISubprogram(name: "BtlObj_GetNode", scope: !122, file: !122, line: 57, type: !329, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!329 = !DISubroutineType(types: !330)
!330 = !{!331, !125, !9}
!331 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !267, size: 64)
!332 = !DISubprogram(name: "ObjSeam_TransformVtx", scope: !122, file: !122, line: 70, type: !333, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!333 = !DISubroutineType(types: !334)
!334 = !{null, !335, !336, !322, !323}
!335 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!336 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !244, size: 64)
!337 = !DISubprogram(name: "Vu0_InitAxisRegs", scope: !122, file: !122, line: 49, type: !338, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!338 = !DISubroutineType(types: !339)
!339 = !{null}
!340 = distinct !DISubprogram(name: "ObjSeam_Draw", scope: !122, file: !122, line: 103, type: !341, scopeLine: 103, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !344, keyInstructions: true)
!341 = !DISubroutineType(types: !342)
!342 = !{null, !125, !343, !239}
!343 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !216, size: 64)
!344 = !{!345, !346, !347, !348, !354, !356, !357, !358, !359, !360, !361, !362, !363, !364, !365, !366, !368, !369, !370, !371, !372, !373, !374, !375, !376, !377}
!345 = !DILocalVariable(name: "obj", arg: 1, scope: !340, file: !122, line: 103, type: !125)
!346 = !DILocalVariable(name: "state", arg: 2, scope: !340, file: !122, line: 103, type: !343)
!347 = !DILocalVariable(name: "view", arg: 3, scope: !340, file: !122, line: 103, type: !239)
!348 = !DILocalVariable(name: "color", scope: !340, file: !122, line: 104, type: !349)
!349 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjSeamColor", file: !5, line: 178, baseType: !350)
!350 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "ObjSeamColor", file: !5, line: 175, size: 128, elements: !351)
!351 = !{!352, !353}
!352 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !350, file: !5, line: 176, baseType: !52, size: 128)
!353 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !350, file: !5, line: 177, baseType: !43, size: 128, align: 128)
!354 = !DILocalVariable(name: "mdl", scope: !340, file: !122, line: 105, type: !355)
!355 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !134, size: 32)
!356 = !DILocalVariable(name: "model", scope: !340, file: !122, line: 106, type: !142)
!357 = !DILocalVariable(name: "sec", scope: !340, file: !122, line: 107, type: !3)
!358 = !DILocalVariable(name: "tri", scope: !340, file: !122, line: 108, type: !61)
!359 = !DILocalVariable(name: "vtx", scope: !340, file: !122, line: 109, type: !18)
!360 = !DILocalVariable(name: "rawBase", scope: !340, file: !122, line: 110, type: !48)
!361 = !DILocalVariable(name: "rawShade", scope: !340, file: !122, line: 111, type: !48)
!362 = !DILocalVariable(name: "tex0Base", scope: !340, file: !122, line: 112, type: !48)
!363 = !DILocalVariable(name: "tex0Shade", scope: !340, file: !122, line: 113, type: !48)
!364 = !DILocalVariable(name: "regBase", scope: !340, file: !122, line: 114, type: !48)
!365 = !DILocalVariable(name: "regShade", scope: !340, file: !122, line: 115, type: !48)
!366 = !DILocalVariable(name: "p", scope: !340, file: !122, line: 116, type: !367)
!367 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !48, size: 32)
!368 = !DILocalVariable(name: "tag", scope: !340, file: !122, line: 117, type: !367)
!369 = !DILocalVariable(name: "pass", scope: !340, file: !122, line: 118, type: !9)
!370 = !DILocalVariable(name: "i", scope: !340, file: !122, line: 119, type: !9)
!371 = !DILocalVariable(name: "n", scope: !340, file: !122, line: 120, type: !9)
!372 = !DILocalVariable(name: "tbpBase", scope: !340, file: !122, line: 121, type: !9)
!373 = !DILocalVariable(name: "cbpBase", scope: !340, file: !122, line: 122, type: !9)
!374 = !DILocalVariable(name: "tbpShade", scope: !340, file: !122, line: 123, type: !9)
!375 = !DILocalVariable(name: "cbpShade", scope: !340, file: !122, line: 124, type: !9)
!376 = !DILocalVariable(name: "tbp", scope: !340, file: !122, line: 125, type: !9)
!377 = !DILocalVariable(name: "clutTbp", scope: !340, file: !122, line: 126, type: !9)
!378 = !DILocation(line: 0, scope: !340)
!379 = !DILocation(line: 128, column: 18, scope: !380)
!380 = distinct !DILexicalBlock(scope: !340, file: !122, line: 128, column: 9)
!381 = !DILocation(line: 128, column: 25, scope: !380)
!382 = !DILocation(line: 128, column: 33, scope: !380, atomGroup: 2, atomRank: 2)
!383 = !DILocation(line: 128, column: 33, scope: !380, atomGroup: 2, atomRank: 1)
!384 = !DILocation(line: 128, column: 14, scope: !380)
!385 = !DILocation(line: 129, column: 83, scope: !386, atomGroup: 3, atomRank: 2)
!386 = distinct !DILexicalBlock(scope: !380, file: !122, line: 128, column: 39)
!387 = !DILocation(line: 130, column: 15, scope: !386, atomGroup: 4, atomRank: 2)
!388 = !DILocation(line: 131, column: 22, scope: !386)
!389 = !DILocation(line: 131, column: 22, scope: !386, atomGroup: 5, atomRank: 2)
!390 = !DILocation(line: 132, column: 81, scope: !386)
!391 = !DILocation(line: 132, column: 74, scope: !386, atomGroup: 6, atomRank: 2)
!392 = !DILocation(line: 133, column: 22, scope: !386)
!393 = !DILocation(line: 133, column: 22, scope: !386, atomGroup: 7, atomRank: 2)
!394 = !DILocation(line: 134, column: 26, scope: !386)
!395 = !DILocation(line: 134, column: 26, scope: !386, atomGroup: 8, atomRank: 2)
!396 = !DILocation(line: 135, column: 24, scope: !386)
!397 = !DILocation(line: 135, column: 24, scope: !386, atomGroup: 9, atomRank: 2)
!398 = !DILocation(line: 136, column: 25, scope: !386)
!399 = !DILocation(line: 136, column: 25, scope: !386, atomGroup: 10, atomRank: 2)
!400 = !DILocation(line: 137, column: 19, scope: !386)
!401 = !DILocation(line: 137, column: 43, scope: !386, atomGroup: 11, atomRank: 2)
!402 = !DILocation(line: 138, column: 34, scope: !386)
!403 = !DILocation(line: 138, column: 19, scope: !386)
!404 = !DILocation(line: 138, column: 60, scope: !386)
!405 = !DILocation(line: 138, column: 51, scope: !386, atomGroup: 12, atomRank: 2)
!406 = !DILocation(line: 139, column: 20, scope: !386)
!407 = !DILocation(line: 139, column: 45, scope: !386, atomGroup: 13, atomRank: 2)
!408 = !DILocation(line: 140, column: 36, scope: !386)
!409 = !DILocation(line: 140, column: 20, scope: !386)
!410 = !DILocation(line: 140, column: 53, scope: !386, atomGroup: 14, atomRank: 2)
!411 = !DILocation(line: 141, column: 29, scope: !386)
!412 = !DILocation(line: 141, column: 42, scope: !386)
!413 = !DILocation(line: 142, column: 31, scope: !386)
!414 = !DILocation(line: 143, column: 30, scope: !386)
!415 = !DILocation(line: 143, column: 55, scope: !386)
!416 = !DILocation(line: 143, column: 68, scope: !386)
!417 = !DILocation(line: 144, column: 57, scope: !386)
!418 = !DILocation(line: 144, column: 71, scope: !386)
!419 = !DILocation(line: 145, column: 81, scope: !386)
!420 = !DILocation(line: 145, column: 74, scope: !386, atomGroup: 19, atomRank: 2)
!421 = !DILocation(line: 146, column: 13, scope: !386, atomGroup: 20, atomRank: 3)
!422 = !DILocation(line: 146, column: 13, scope: !386, atomGroup: 20, atomRank: 2)
!423 = !DILocation(line: 143, column: 52, scope: !386, atomGroup: 17, atomRank: 2)
!424 = !DILocation(line: 147, column: 28, scope: !386, atomGroup: 21, atomRank: 2)
!425 = !DILocation(line: 144, column: 54, scope: !386, atomGroup: 18, atomRank: 2)
!426 = !DILocation(line: 148, column: 30, scope: !386, atomGroup: 22, atomRank: 2)
!427 = !DILocation(line: 149, column: 9, scope: !386, atomGroup: 141, atomRank: 1)
!428 = !DILocation(line: 150, column: 22, scope: !429, atomGroup: 26, atomRank: 1)
!429 = distinct !DILexicalBlock(scope: !430, file: !122, line: 150, column: 17)
!430 = distinct !DILexicalBlock(scope: !431, file: !122, line: 149, column: 42)
!431 = distinct !DILexicalBlock(scope: !386, file: !122, line: 149, column: 9)
!432 = !DILocation(line: 151, column: 42, scope: !433, atomGroup: 27, atomRank: 3)
!433 = distinct !DILexicalBlock(scope: !429, file: !122, line: 150, column: 28)
!434 = !DILocation(line: 151, column: 30, scope: !433, atomGroup: 27, atomRank: 2)
!435 = !DILocation(line: 152, column: 42, scope: !433, atomGroup: 28, atomRank: 3)
!436 = !DILocation(line: 152, column: 30, scope: !433, atomGroup: 28, atomRank: 2)
!437 = !DILocation(line: 153, column: 42, scope: !433, atomGroup: 29, atomRank: 3)
!438 = !DILocation(line: 153, column: 30, scope: !433, atomGroup: 29, atomRank: 2)
!439 = !DILocation(line: 154, column: 22, scope: !433, atomGroup: 30, atomRank: 1)
!440 = !DILocation(line: 155, column: 17, scope: !433)
!441 = !DILocation(line: 155, column: 22, scope: !433, atomGroup: 31, atomRank: 1)
!442 = !DILocation(line: 156, column: 19, scope: !433, atomGroup: 32, atomRank: 2)
!443 = !DILocation(line: 157, column: 22, scope: !433, atomGroup: 33, atomRank: 1)
!444 = !DILocation(line: 158, column: 17, scope: !433)
!445 = !DILocation(line: 158, column: 22, scope: !433, atomGroup: 34, atomRank: 1)
!446 = !DILocation(line: 159, column: 19, scope: !433, atomGroup: 35, atomRank: 2)
!447 = !DILocation(line: 160, column: 22, scope: !433, atomGroup: 36, atomRank: 1)
!448 = !DILocation(line: 161, column: 17, scope: !433)
!449 = !DILocation(line: 161, column: 22, scope: !433, atomGroup: 37, atomRank: 1)
!450 = !DILocation(line: 162, column: 19, scope: !433, atomGroup: 38, atomRank: 2)
!451 = !DILocation(line: 164, column: 19, scope: !433, atomGroup: 40, atomRank: 2)
!452 = !DILocation(line: 165, column: 45, scope: !453)
!453 = distinct !DILexicalBlock(scope: !433, file: !122, line: 165, column: 17)
!454 = !DILocation(line: 165, column: 38, scope: !453, atomGroup: 138, atomRank: 1)
!455 = !DILocation(line: 165, column: 17, scope: !433, atomGroup: 139, atomRank: 1)
!456 = !DILocation(line: 166, column: 29, scope: !457)
!457 = distinct !DILexicalBlock(scope: !458, file: !122, line: 166, column: 25)
!458 = distinct !DILexicalBlock(scope: !453, file: !122, line: 165, column: 60)
!459 = !DILocation(line: 166, column: 25, scope: !457)
!460 = !DILocation(line: 166, column: 53, scope: !457)
!461 = !DILocation(line: 166, column: 53, scope: !457, atomGroup: 45, atomRank: 2)
!462 = !DILocation(line: 166, column: 53, scope: !457, atomGroup: 45, atomRank: 1)
!463 = !DILocation(line: 169, column: 29, scope: !464)
!464 = distinct !DILexicalBlock(scope: !458, file: !122, line: 169, column: 25)
!465 = !DILocation(line: 169, column: 25, scope: !464)
!466 = !DILocation(line: 169, column: 53, scope: !464)
!467 = !DILocation(line: 169, column: 53, scope: !464, atomGroup: 47, atomRank: 2)
!468 = !DILocation(line: 169, column: 53, scope: !464, atomGroup: 47, atomRank: 1)
!469 = !DILocation(line: 172, column: 29, scope: !470)
!470 = distinct !DILexicalBlock(scope: !458, file: !122, line: 172, column: 25)
!471 = !DILocation(line: 172, column: 25, scope: !470)
!472 = !DILocation(line: 172, column: 53, scope: !470)
!473 = !DILocation(line: 172, column: 53, scope: !470, atomGroup: 49, atomRank: 2)
!474 = !DILocation(line: 172, column: 53, scope: !470, atomGroup: 49, atomRank: 1)
!475 = !DILocation(line: 175, column: 69, scope: !458)
!476 = !DILocation(line: 175, column: 69, scope: !458, atomGroup: 51, atomRank: 1)
!477 = !DILocation(line: 176, column: 23, scope: !458, atomGroup: 52, atomRank: 2)
!478 = !DILocation(line: 177, column: 56, scope: !458, atomGroup: 53, atomRank: 1)
!479 = !DILocation(line: 178, column: 23, scope: !458, atomGroup: 54, atomRank: 2)
!480 = !DILocation(line: 179, column: 54, scope: !458)
!481 = !DILocation(line: 179, column: 50, scope: !458)
!482 = !DILocation(line: 179, column: 69, scope: !458)
!483 = !DILocation(line: 179, column: 73, scope: !458, atomGroup: 55, atomRank: 1)
!484 = !DILocation(line: 180, column: 23, scope: !458, atomGroup: 56, atomRank: 2)
!485 = !DILocation(line: 181, column: 54, scope: !458)
!486 = !DILocation(line: 181, column: 50, scope: !458)
!487 = !DILocation(line: 181, column: 69, scope: !458)
!488 = !DILocation(line: 181, column: 69, scope: !458, atomGroup: 57, atomRank: 1)
!489 = !DILocation(line: 182, column: 23, scope: !458, atomGroup: 58, atomRank: 2)
!490 = !DILocation(line: 183, column: 56, scope: !458, atomGroup: 59, atomRank: 1)
!491 = !DILocation(line: 184, column: 23, scope: !458, atomGroup: 60, atomRank: 2)
!492 = !DILocation(line: 185, column: 54, scope: !458)
!493 = !DILocation(line: 185, column: 50, scope: !458)
!494 = !DILocation(line: 185, column: 69, scope: !458)
!495 = !DILocation(line: 185, column: 73, scope: !458, atomGroup: 61, atomRank: 1)
!496 = !DILocation(line: 186, column: 23, scope: !458, atomGroup: 62, atomRank: 2)
!497 = !DILocation(line: 187, column: 54, scope: !458)
!498 = !DILocation(line: 187, column: 50, scope: !458)
!499 = !DILocation(line: 187, column: 69, scope: !458)
!500 = !DILocation(line: 187, column: 69, scope: !458, atomGroup: 63, atomRank: 1)
!501 = !DILocation(line: 188, column: 23, scope: !458, atomGroup: 64, atomRank: 2)
!502 = !DILocation(line: 189, column: 56, scope: !458, atomGroup: 65, atomRank: 1)
!503 = !DILocation(line: 190, column: 23, scope: !458, atomGroup: 66, atomRank: 2)
!504 = !DILocation(line: 191, column: 54, scope: !458)
!505 = !DILocation(line: 191, column: 50, scope: !458)
!506 = !DILocation(line: 191, column: 69, scope: !458)
!507 = !DILocation(line: 191, column: 73, scope: !458, atomGroup: 67, atomRank: 1)
!508 = !DILocation(line: 192, column: 23, scope: !458, atomGroup: 68, atomRank: 2)
!509 = !DILocation(line: 193, column: 22, scope: !458, atomGroup: 69, atomRank: 2)
!510 = !DILocation(line: 194, column: 17, scope: !458, atomGroup: 71, atomRank: 1)
!511 = !DILocation(line: 0, scope: !433)
!512 = !DILocation(line: 165, column: 56, scope: !453, atomGroup: 70, atomRank: 2)
!513 = !DILocation(line: 165, column: 38, scope: !453, atomGroup: 43, atomRank: 1)
!514 = !DILocation(line: 165, column: 17, scope: !433, atomGroup: 44, atomRank: 1)
!515 = distinct !{!515, !516, !517}
!516 = !DILocation(line: 165, column: 17, scope: !433)
!517 = !DILocation(line: 194, column: 17, scope: !433)
!518 = !DILocation(line: 195, column: 29, scope: !433)
!519 = !DILocation(line: 195, column: 34, scope: !433)
!520 = !DILocation(line: 195, column: 26, scope: !433)
!521 = !DILocation(line: 195, column: 43, scope: !433, atomGroup: 72, atomRank: 2)
!522 = !DILocation(line: 165, column: 31, scope: !433, atomGroup: 42, atomRank: 1)
!523 = !DILocation(line: 164, column: 19, scope: !433, atomGroup: 40, atomRank: 1)
!524 = !DILocation(line: 195, column: 24, scope: !433, atomGroup: 72, atomRank: 1)
!525 = !DILocation(line: 197, column: 13, scope: !433)
!526 = !DILocation(line: 198, column: 22, scope: !527, atomGroup: 75, atomRank: 1)
!527 = distinct !DILexicalBlock(scope: !528, file: !122, line: 197, column: 35)
!528 = distinct !DILexicalBlock(scope: !429, file: !122, line: 197, column: 24)
!529 = !DILocation(line: 199, column: 17, scope: !527)
!530 = !DILocation(line: 199, column: 22, scope: !527, atomGroup: 76, atomRank: 1)
!531 = !DILocation(line: 200, column: 19, scope: !527, atomGroup: 77, atomRank: 2)
!532 = !DILocation(line: 201, column: 22, scope: !527, atomGroup: 78, atomRank: 1)
!533 = !DILocation(line: 202, column: 17, scope: !527)
!534 = !DILocation(line: 202, column: 22, scope: !527, atomGroup: 79, atomRank: 1)
!535 = !DILocation(line: 203, column: 19, scope: !527, atomGroup: 80, atomRank: 2)
!536 = !DILocation(line: 204, column: 22, scope: !527, atomGroup: 81, atomRank: 1)
!537 = !DILocation(line: 205, column: 17, scope: !527)
!538 = !DILocation(line: 205, column: 22, scope: !527, atomGroup: 82, atomRank: 1)
!539 = !DILocation(line: 206, column: 19, scope: !527, atomGroup: 83, atomRank: 2)
!540 = !DILocation(line: 208, column: 19, scope: !527, atomGroup: 85, atomRank: 2)
!541 = !DILocation(line: 209, column: 45, scope: !542)
!542 = distinct !DILexicalBlock(scope: !527, file: !122, line: 209, column: 17)
!543 = !DILocation(line: 209, column: 38, scope: !542, atomGroup: 136, atomRank: 1)
!544 = !DILocation(line: 209, column: 17, scope: !527, atomGroup: 137, atomRank: 1)
!545 = !DILocation(line: 210, column: 29, scope: !546)
!546 = distinct !DILexicalBlock(scope: !547, file: !122, line: 210, column: 25)
!547 = distinct !DILexicalBlock(scope: !542, file: !122, line: 209, column: 60)
!548 = !DILocation(line: 210, column: 25, scope: !546)
!549 = !DILocation(line: 210, column: 53, scope: !546)
!550 = !DILocation(line: 210, column: 53, scope: !546, atomGroup: 90, atomRank: 2)
!551 = !DILocation(line: 210, column: 53, scope: !546, atomGroup: 90, atomRank: 1)
!552 = !DILocation(line: 213, column: 29, scope: !553)
!553 = distinct !DILexicalBlock(scope: !547, file: !122, line: 213, column: 25)
!554 = !DILocation(line: 213, column: 25, scope: !553)
!555 = !DILocation(line: 213, column: 53, scope: !553)
!556 = !DILocation(line: 213, column: 53, scope: !553, atomGroup: 92, atomRank: 2)
!557 = !DILocation(line: 213, column: 53, scope: !553, atomGroup: 92, atomRank: 1)
!558 = !DILocation(line: 216, column: 29, scope: !559)
!559 = distinct !DILexicalBlock(scope: !547, file: !122, line: 216, column: 25)
!560 = !DILocation(line: 216, column: 25, scope: !559)
!561 = !DILocation(line: 216, column: 53, scope: !559)
!562 = !DILocation(line: 216, column: 53, scope: !559, atomGroup: 94, atomRank: 2)
!563 = !DILocation(line: 216, column: 53, scope: !559, atomGroup: 94, atomRank: 1)
!564 = !DILocation(line: 219, column: 69, scope: !547)
!565 = !DILocation(line: 219, column: 69, scope: !547, atomGroup: 96, atomRank: 1)
!566 = !DILocation(line: 220, column: 23, scope: !547, atomGroup: 97, atomRank: 2)
!567 = !DILocation(line: 221, column: 56, scope: !547, atomGroup: 98, atomRank: 1)
!568 = !DILocation(line: 222, column: 23, scope: !547, atomGroup: 99, atomRank: 2)
!569 = !DILocation(line: 223, column: 54, scope: !547)
!570 = !DILocation(line: 223, column: 50, scope: !547)
!571 = !DILocation(line: 223, column: 69, scope: !547)
!572 = !DILocation(line: 223, column: 73, scope: !547, atomGroup: 100, atomRank: 1)
!573 = !DILocation(line: 224, column: 23, scope: !547, atomGroup: 101, atomRank: 2)
!574 = !DILocation(line: 225, column: 54, scope: !547)
!575 = !DILocation(line: 225, column: 50, scope: !547)
!576 = !DILocation(line: 225, column: 69, scope: !547)
!577 = !DILocation(line: 225, column: 69, scope: !547, atomGroup: 102, atomRank: 1)
!578 = !DILocation(line: 226, column: 23, scope: !547, atomGroup: 103, atomRank: 2)
!579 = !DILocation(line: 227, column: 56, scope: !547, atomGroup: 104, atomRank: 1)
!580 = !DILocation(line: 228, column: 23, scope: !547, atomGroup: 105, atomRank: 2)
!581 = !DILocation(line: 229, column: 54, scope: !547)
!582 = !DILocation(line: 229, column: 50, scope: !547)
!583 = !DILocation(line: 229, column: 69, scope: !547)
!584 = !DILocation(line: 229, column: 73, scope: !547, atomGroup: 106, atomRank: 1)
!585 = !DILocation(line: 230, column: 23, scope: !547, atomGroup: 107, atomRank: 2)
!586 = !DILocation(line: 231, column: 54, scope: !547)
!587 = !DILocation(line: 231, column: 50, scope: !547)
!588 = !DILocation(line: 231, column: 69, scope: !547)
!589 = !DILocation(line: 231, column: 69, scope: !547, atomGroup: 108, atomRank: 1)
!590 = !DILocation(line: 232, column: 23, scope: !547, atomGroup: 109, atomRank: 2)
!591 = !DILocation(line: 233, column: 56, scope: !547, atomGroup: 110, atomRank: 1)
!592 = !DILocation(line: 234, column: 23, scope: !547, atomGroup: 111, atomRank: 2)
!593 = !DILocation(line: 235, column: 54, scope: !547)
!594 = !DILocation(line: 235, column: 50, scope: !547)
!595 = !DILocation(line: 235, column: 69, scope: !547)
!596 = !DILocation(line: 235, column: 73, scope: !547, atomGroup: 112, atomRank: 1)
!597 = !DILocation(line: 236, column: 23, scope: !547, atomGroup: 113, atomRank: 2)
!598 = !DILocation(line: 237, column: 22, scope: !547, atomGroup: 114, atomRank: 2)
!599 = !DILocation(line: 238, column: 17, scope: !547, atomGroup: 116, atomRank: 1)
!600 = !DILocation(line: 0, scope: !527)
!601 = !DILocation(line: 209, column: 56, scope: !542, atomGroup: 115, atomRank: 2)
!602 = !DILocation(line: 209, column: 38, scope: !542, atomGroup: 88, atomRank: 1)
!603 = !DILocation(line: 209, column: 17, scope: !527, atomGroup: 89, atomRank: 1)
!604 = distinct !{!604, !605, !606}
!605 = !DILocation(line: 209, column: 17, scope: !527)
!606 = !DILocation(line: 238, column: 17, scope: !527)
!607 = !DILocation(line: 239, column: 29, scope: !527)
!608 = !DILocation(line: 239, column: 34, scope: !527)
!609 = !DILocation(line: 239, column: 26, scope: !527)
!610 = !DILocation(line: 239, column: 43, scope: !527, atomGroup: 117, atomRank: 2)
!611 = !DILocation(line: 209, column: 31, scope: !527, atomGroup: 87, atomRank: 1)
!612 = !DILocation(line: 208, column: 19, scope: !527, atomGroup: 85, atomRank: 1)
!613 = !DILocation(line: 239, column: 24, scope: !527, atomGroup: 117, atomRank: 1)
!614 = !DILocation(line: 241, column: 13, scope: !527)
!615 = !DILocation(line: 0, scope: !386)
!616 = !DILocation(line: 0, scope: !429)
!617 = !DILocation(line: 149, column: 9, scope: !386, atomGroup: 25, atomRank: 1)
!618 = distinct !{!618, !619, !620}
!619 = !DILocation(line: 149, column: 9, scope: !386)
!620 = !DILocation(line: 242, column: 9, scope: !386)
!621 = !DILocation(line: 243, column: 23, scope: !386)
!622 = !DILocation(line: 243, column: 9, scope: !386)
!623 = !DILocation(line: 244, column: 5, scope: !386)
!624 = !DILocation(line: 245, column: 1, scope: !340, atomGroup: 121, atomRank: 1)
!625 = !DISubprogram(name: "Dma_BeginDirect", scope: !44, file: !44, line: 125, type: !626, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!626 = !DISubroutineType(types: !627)
!627 = !{!628}
!628 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !48, size: 64)
!629 = !DISubprogram(name: "Dma_EndDirect", scope: !44, file: !44, line: 126, type: !630, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!630 = !DISubroutineType(types: !631)
!631 = !{null, !628}
!632 = distinct !DISubprogram(name: "ObjDraw_MakeFacingMtx", scope: !122, file: !122, line: 248, type: !633, scopeLine: 248, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !635, keyInstructions: true)
!633 = !DISubroutineType(types: !634)
!634 = !{null, !322, !323}
!635 = !{!636, !637, !638, !646}
!636 = !DILocalVariable(name: "m", arg: 1, scope: !632, file: !122, line: 248, type: !322)
!637 = !DILocalVariable(name: "dir", arg: 2, scope: !632, file: !122, line: 248, type: !323)
!638 = !DILocalVariable(name: "up", scope: !632, file: !122, line: 249, type: !639)
!639 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjDrawVec", file: !5, line: 17, baseType: !640)
!640 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjDrawVec", file: !5, line: 15, size: 128, align: 64, elements: !641)
!641 = !{!642, !643, !644, !645}
!642 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !640, file: !5, line: 16, baseType: !34, size: 32)
!643 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !640, file: !5, line: 16, baseType: !34, size: 32, offset: 32)
!644 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !640, file: !5, line: 16, baseType: !34, size: 32, offset: 64)
!645 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !640, file: !5, line: 16, baseType: !34, size: 32, offset: 96)
!646 = !DILocalVariable(name: "side", scope: !632, file: !122, line: 250, type: !23)
!647 = distinct !DIAssignID()
!648 = !DILocation(line: 0, scope: !632)
!649 = distinct !DIAssignID()
!650 = !DILocation(line: 249, column: 5, scope: !632)
!651 = !DILocation(line: 249, column: 16, scope: !632, atomGroup: 1, atomRank: 1)
!652 = distinct !DIAssignID()
!653 = !DILocation(line: 250, column: 5, scope: !632)
!654 = !DILocation(line: 252, column: 5, scope: !632)
!655 = !DILocation(line: 253, column: 5, scope: !632)
!656 = !DILocation(line: 254, column: 5, scope: !632)
!657 = !DILocation(line: 255, column: 5, scope: !632)
!658 = !DILocation(line: 256, column: 5, scope: !632)
!659 = !DILocation(line: 257, column: 23, scope: !632, atomGroup: 2, atomRank: 2)
!660 = !DILocation(line: 257, column: 16, scope: !632, atomGroup: 2, atomRank: 1)
!661 = !DILocation(line: 258, column: 21, scope: !632, atomGroup: 3, atomRank: 2)
!662 = !DILocation(line: 258, column: 5, scope: !632)
!663 = !DILocation(line: 258, column: 16, scope: !632, atomGroup: 3, atomRank: 1)
!664 = !DILocation(line: 259, column: 23, scope: !632, atomGroup: 4, atomRank: 2)
!665 = !DILocation(line: 259, column: 5, scope: !632)
!666 = !DILocation(line: 259, column: 16, scope: !632, atomGroup: 4, atomRank: 1)
!667 = !DILocation(line: 260, column: 23, scope: !632)
!668 = !DILocation(line: 260, column: 23, scope: !632, atomGroup: 5, atomRank: 2)
!669 = !DILocation(line: 260, column: 5, scope: !632)
!670 = !DILocation(line: 260, column: 16, scope: !632, atomGroup: 5, atomRank: 1)
!671 = !DILocation(line: 261, column: 21, scope: !632)
!672 = !DILocation(line: 261, column: 21, scope: !632, atomGroup: 6, atomRank: 2)
!673 = !DILocation(line: 261, column: 5, scope: !632)
!674 = !DILocation(line: 261, column: 16, scope: !632, atomGroup: 6, atomRank: 1)
!675 = !DILocation(line: 262, column: 23, scope: !632)
!676 = !DILocation(line: 262, column: 23, scope: !632, atomGroup: 7, atomRank: 2)
!677 = !DILocation(line: 262, column: 5, scope: !632)
!678 = !DILocation(line: 262, column: 16, scope: !632, atomGroup: 7, atomRank: 1)
!679 = !DILocation(line: 263, column: 23, scope: !632)
!680 = !DILocation(line: 263, column: 23, scope: !632, atomGroup: 8, atomRank: 2)
!681 = !DILocation(line: 263, column: 5, scope: !632)
!682 = !DILocation(line: 263, column: 16, scope: !632, atomGroup: 8, atomRank: 1)
!683 = !DILocation(line: 264, column: 21, scope: !632)
!684 = !DILocation(line: 264, column: 21, scope: !632, atomGroup: 9, atomRank: 2)
!685 = !DILocation(line: 264, column: 5, scope: !632)
!686 = !DILocation(line: 264, column: 16, scope: !632, atomGroup: 9, atomRank: 1)
!687 = !DILocation(line: 265, column: 23, scope: !632)
!688 = !DILocation(line: 265, column: 23, scope: !632, atomGroup: 10, atomRank: 2)
!689 = !DILocation(line: 265, column: 5, scope: !632)
!690 = !DILocation(line: 265, column: 16, scope: !632, atomGroup: 10, atomRank: 1)
!691 = !DILocation(line: 266, column: 1, scope: !632)
!692 = !DILocation(line: 266, column: 1, scope: !632, atomGroup: 11, atomRank: 1)
!693 = !DISubprogram(name: "Vec3_Cross", scope: !122, file: !122, line: 41, type: !694, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!694 = !DISubroutineType(types: !695)
!695 = !{null, !323, !323, !323}
!696 = !DISubprogram(name: "Vec3_Normalize", scope: !122, file: !122, line: 42, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!697 = !DISubroutineType(types: !698)
!698 = !{null, !323, !323}
!699 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !122, file: !122, line: 44, type: !700, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!700 = !DISubroutineType(types: !701)
!701 = !{null, !322}
!702 = distinct !DISubprogram(name: "ObjDraw_UploadTextures", scope: !122, file: !122, line: 270, type: !703, scopeLine: 270, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !705, keyInstructions: true)
!703 = !DISubroutineType(types: !704)
!704 = !{null, !125}
!705 = !{!706, !707, !709, !710, !711, !712, !713, !714, !715, !716, !717, !718}
!706 = !DILocalVariable(name: "obj", arg: 1, scope: !702, file: !122, line: 270, type: !125)
!707 = !DILocalVariable(name: "pkt", scope: !702, file: !122, line: 271, type: !708)
!708 = !DICompositeType(tag: DW_TAG_array_type, baseType: !77, size: 384, elements: !148)
!709 = !DILocalVariable(name: "mdl", scope: !702, file: !122, line: 276, type: !355)
!710 = !DILocalVariable(name: "file", scope: !702, file: !122, line: 277, type: !174)
!711 = !DILocalVariable(name: "e", scope: !702, file: !122, line: 278, type: !186)
!712 = !DILocalVariable(name: "face", scope: !702, file: !122, line: 279, type: !186)
!713 = !DILocalVariable(name: "i", scope: !702, file: !122, line: 280, type: !9)
!714 = !DILocalVariable(name: "j", scope: !702, file: !122, line: 281, type: !9)
!715 = !DILocalVariable(name: "tbp", scope: !702, file: !122, line: 282, type: !9)
!716 = !DILocalVariable(name: "cbp", scope: !702, file: !122, line: 283, type: !9)
!717 = !DILocalVariable(name: "count", scope: !702, file: !122, line: 284, type: !16)
!718 = !DILocalVariable(name: "first", scope: !702, file: !122, line: 285, type: !16)
!719 = distinct !DIAssignID()
!720 = !DILocation(line: 0, scope: !702)
!721 = !DILocation(line: 271, column: 5, scope: !702)
!722 = !DILocation(line: 271, column: 9, scope: !702, atomGroup: 1, atomRank: 1)
!723 = distinct !DIAssignID()
!724 = distinct !DIAssignID()
!725 = !DILocation(line: 271, column: 9, scope: !702)
!726 = distinct !DIAssignID()
!727 = distinct !DIAssignID()
!728 = distinct !DIAssignID()
!729 = distinct !DIAssignID()
!730 = distinct !DIAssignID()
!731 = !DILocation(line: 276, column: 45, scope: !702, atomGroup: 2, atomRank: 3)
!732 = !DILocation(line: 276, column: 39, scope: !702, atomGroup: 2, atomRank: 2)
!733 = !DILocation(line: 288, column: 21, scope: !702)
!734 = !DILocation(line: 288, column: 21, scope: !702, atomGroup: 4, atomRank: 2)
!735 = !DILocation(line: 289, column: 22, scope: !702)
!736 = !DILocation(line: 291, column: 22, scope: !737)
!737 = distinct !DILexicalBlock(scope: !702, file: !122, line: 291, column: 5)
!738 = !DILocation(line: 291, column: 14, scope: !737, atomGroup: 142, atomRank: 1)
!739 = !DILocation(line: 291, column: 5, scope: !702, atomGroup: 143, atomRank: 1)
!740 = !DILocation(line: 290, column: 29, scope: !702)
!741 = !DILocation(line: 290, column: 29, scope: !702, atomGroup: 6, atomRank: 2)
!742 = !DILocation(line: 289, column: 29, scope: !702)
!743 = !DILocation(line: 289, column: 29, scope: !702, atomGroup: 5, atomRank: 2)
!744 = !DILocation(line: 292, column: 20, scope: !745)
!745 = distinct !DILexicalBlock(scope: !737, file: !122, line: 291, column: 34)
!746 = !DILocation(line: 292, column: 14, scope: !745, atomGroup: 9, atomRank: 2)
!747 = !DILocation(line: 293, column: 15, scope: !748, atomGroup: 10, atomRank: 2)
!748 = distinct !DILexicalBlock(scope: !745, file: !122, line: 293, column: 13)
!749 = !DILocation(line: 293, column: 24, scope: !748, atomGroup: 10, atomRank: 1)
!750 = !DILocation(line: 293, column: 62, scope: !748)
!751 = !DILocation(line: 293, column: 69, scope: !748)
!752 = !DILocation(line: 293, column: 53, scope: !748)
!753 = !DILocation(line: 293, column: 50, scope: !748, atomGroup: 12, atomRank: 2)
!754 = !DILocation(line: 293, column: 45, scope: !748, atomGroup: 12, atomRank: 1)
!755 = !DILocation(line: 294, column: 22, scope: !756)
!756 = distinct !DILexicalBlock(scope: !748, file: !122, line: 293, column: 78)
!757 = !DILocation(line: 294, column: 36, scope: !756)
!758 = !DILocation(line: 294, column: 43, scope: !756)
!759 = !DILocation(line: 294, column: 29, scope: !756, atomGroup: 13, atomRank: 2)
!760 = !DILocation(line: 295, column: 22, scope: !756)
!761 = !DILocation(line: 295, column: 43, scope: !756)
!762 = !DILocation(line: 295, column: 29, scope: !756, atomGroup: 14, atomRank: 2)
!763 = !DILocation(line: 296, column: 20, scope: !756, atomGroup: 15, atomRank: 1)
!764 = distinct !DIAssignID()
!765 = distinct !DIAssignID()
!766 = distinct !DIAssignID()
!767 = distinct !DIAssignID()
!768 = !DILocation(line: 304, column: 9, scope: !756)
!769 = !DILocation(line: 305, column: 20, scope: !770, atomGroup: 22, atomRank: 3)
!770 = distinct !DILexicalBlock(scope: !771, file: !122, line: 304, column: 85)
!771 = distinct !DILexicalBlock(scope: !748, file: !122, line: 304, column: 20)
!772 = !DILocation(line: 305, column: 20, scope: !770, atomGroup: 22, atomRank: 2)
!773 = !DILocation(line: 306, column: 22, scope: !770)
!774 = !DILocation(line: 306, column: 36, scope: !770)
!775 = !DILocation(line: 306, column: 43, scope: !770)
!776 = !DILocation(line: 306, column: 29, scope: !770, atomGroup: 23, atomRank: 2)
!777 = !DILocation(line: 307, column: 22, scope: !770)
!778 = !DILocation(line: 307, column: 43, scope: !770)
!779 = !DILocation(line: 307, column: 29, scope: !770, atomGroup: 24, atomRank: 2)
!780 = !DILocation(line: 308, column: 22, scope: !781, atomGroup: 25, atomRank: 2)
!781 = distinct !DILexicalBlock(scope: !770, file: !122, line: 308, column: 17)
!782 = !DILocation(line: 0, scope: !781)
!783 = distinct !DIAssignID()
!784 = !DILocation(line: 0, scope: !748)
!785 = !DILocation(line: 291, column: 30, scope: !737, atomGroup: 35, atomRank: 2)
!786 = !DILocation(line: 291, column: 14, scope: !737, atomGroup: 7, atomRank: 1)
!787 = !DILocation(line: 291, column: 5, scope: !702, atomGroup: 8, atomRank: 1)
!788 = distinct !{!788, !789, !790}
!789 = !DILocation(line: 291, column: 5, scope: !702)
!790 = !DILocation(line: 329, column: 5, scope: !702)
!791 = !DILocation(line: 330, column: 53, scope: !792)
!792 = distinct !DILexicalBlock(scope: !702, file: !122, line: 330, column: 9)
!793 = !DILocation(line: 330, column: 69, scope: !792)
!794 = !DILocation(line: 330, column: 80, scope: !792, atomGroup: 37, atomRank: 1)
!795 = !DILocation(line: 331, column: 34, scope: !796)
!796 = distinct !DILexicalBlock(scope: !797, file: !122, line: 331, column: 9)
!797 = distinct !DILexicalBlock(scope: !792, file: !122, line: 330, column: 151)
!798 = !DILocation(line: 331, column: 41, scope: !796)
!799 = !DILocation(line: 331, column: 23, scope: !796, atomGroup: 144, atomRank: 1)
!800 = !DILocation(line: 331, column: 9, scope: !797, atomGroup: 145, atomRank: 1)
!801 = !DILocation(line: 332, column: 42, scope: !802)
!802 = distinct !DILexicalBlock(scope: !796, file: !122, line: 331, column: 57)
!803 = !DILocation(line: 332, column: 33, scope: !802)
!804 = !DILocation(line: 332, column: 52, scope: !802)
!805 = !DILocation(line: 332, column: 59, scope: !802)
!806 = !DILocation(line: 332, column: 47, scope: !802)
!807 = !DILocation(line: 332, column: 82, scope: !802)
!808 = !DILocation(line: 332, column: 70, scope: !802)
!809 = !DILocation(line: 332, column: 105, scope: !802)
!810 = !DILocation(line: 332, column: 13, scope: !802)
!811 = !DILocation(line: 331, column: 53, scope: !796, atomGroup: 42, atomRank: 2)
!812 = !DILocation(line: 331, column: 25, scope: !796)
!813 = !DILocation(line: 331, column: 23, scope: !796, atomGroup: 40, atomRank: 1)
!814 = !DILocation(line: 331, column: 9, scope: !797, atomGroup: 41, atomRank: 1)
!815 = distinct !{!815, !816, !817}
!816 = !DILocation(line: 331, column: 9, scope: !797)
!817 = !DILocation(line: 333, column: 9, scope: !797)
!818 = !DILocation(line: 334, column: 33, scope: !819)
!819 = distinct !DILexicalBlock(scope: !792, file: !122, line: 334, column: 16)
!820 = !DILocation(line: 334, column: 33, scope: !819, atomGroup: 44, atomRank: 2)
!821 = !DILocation(line: 334, column: 33, scope: !819, atomGroup: 44, atomRank: 1)
!822 = !DILocation(line: 335, column: 34, scope: !823)
!823 = distinct !DILexicalBlock(scope: !824, file: !122, line: 335, column: 9)
!824 = distinct !DILexicalBlock(scope: !819, file: !122, line: 334, column: 44)
!825 = !DILocation(line: 335, column: 41, scope: !823)
!826 = !DILocation(line: 335, column: 23, scope: !823, atomGroup: 146, atomRank: 1)
!827 = !DILocation(line: 335, column: 9, scope: !824, atomGroup: 147, atomRank: 1)
!828 = !DILocation(line: 336, column: 39, scope: !829)
!829 = distinct !DILexicalBlock(scope: !823, file: !122, line: 335, column: 57)
!830 = !DILocation(line: 336, column: 46, scope: !829)
!831 = !DILocation(line: 336, column: 58, scope: !829)
!832 = !DILocation(line: 336, column: 54, scope: !829)
!833 = !DILocation(line: 336, column: 13, scope: !829)
!834 = !DILocation(line: 335, column: 53, scope: !823, atomGroup: 48, atomRank: 2)
!835 = !DILocation(line: 335, column: 25, scope: !823)
!836 = !DILocation(line: 335, column: 23, scope: !823, atomGroup: 46, atomRank: 1)
!837 = !DILocation(line: 335, column: 9, scope: !824, atomGroup: 47, atomRank: 1)
!838 = distinct !{!838, !839, !840}
!839 = !DILocation(line: 335, column: 9, scope: !824)
!840 = !DILocation(line: 337, column: 9, scope: !824)
!841 = !DILocation(line: 338, column: 33, scope: !842)
!842 = distinct !DILexicalBlock(scope: !819, file: !122, line: 338, column: 16)
!843 = !DILocation(line: 338, column: 33, scope: !842, atomGroup: 50, atomRank: 2)
!844 = !DILocation(line: 338, column: 33, scope: !842, atomGroup: 50, atomRank: 1)
!845 = !DILocation(line: 339, column: 34, scope: !846)
!846 = distinct !DILexicalBlock(scope: !847, file: !122, line: 339, column: 9)
!847 = distinct !DILexicalBlock(scope: !842, file: !122, line: 338, column: 44)
!848 = !DILocation(line: 339, column: 41, scope: !846)
!849 = !DILocation(line: 339, column: 23, scope: !846, atomGroup: 148, atomRank: 1)
!850 = !DILocation(line: 339, column: 9, scope: !847, atomGroup: 149, atomRank: 1)
!851 = !DILocation(line: 340, column: 42, scope: !852)
!852 = distinct !DILexicalBlock(scope: !846, file: !122, line: 339, column: 57)
!853 = !DILocation(line: 340, column: 33, scope: !852)
!854 = !DILocation(line: 340, column: 52, scope: !852)
!855 = !DILocation(line: 340, column: 59, scope: !852)
!856 = !DILocation(line: 340, column: 47, scope: !852)
!857 = !DILocation(line: 340, column: 82, scope: !852)
!858 = !DILocation(line: 340, column: 70, scope: !852)
!859 = !DILocation(line: 340, column: 105, scope: !852)
!860 = !DILocation(line: 340, column: 13, scope: !852)
!861 = !DILocation(line: 339, column: 53, scope: !846, atomGroup: 54, atomRank: 2)
!862 = !DILocation(line: 339, column: 25, scope: !846)
!863 = !DILocation(line: 339, column: 23, scope: !846, atomGroup: 52, atomRank: 1)
!864 = !DILocation(line: 339, column: 9, scope: !847, atomGroup: 53, atomRank: 1)
!865 = distinct !{!865, !866, !867}
!866 = !DILocation(line: 339, column: 9, scope: !847)
!867 = !DILocation(line: 341, column: 9, scope: !847)
!868 = !DILocation(line: 342, column: 33, scope: !869)
!869 = distinct !DILexicalBlock(scope: !842, file: !122, line: 342, column: 16)
!870 = !DILocation(line: 342, column: 33, scope: !869, atomGroup: 56, atomRank: 2)
!871 = !DILocation(line: 342, column: 33, scope: !869, atomGroup: 56, atomRank: 1)
!872 = !DILocation(line: 343, column: 34, scope: !873)
!873 = distinct !DILexicalBlock(scope: !874, file: !122, line: 343, column: 9)
!874 = distinct !DILexicalBlock(scope: !869, file: !122, line: 342, column: 45)
!875 = !DILocation(line: 343, column: 41, scope: !873)
!876 = !DILocation(line: 343, column: 23, scope: !873, atomGroup: 150, atomRank: 1)
!877 = !DILocation(line: 343, column: 9, scope: !874, atomGroup: 151, atomRank: 1)
!878 = !DILocation(line: 344, column: 42, scope: !879)
!879 = distinct !DILexicalBlock(scope: !873, file: !122, line: 343, column: 57)
!880 = !DILocation(line: 344, column: 33, scope: !879)
!881 = !DILocation(line: 344, column: 52, scope: !879)
!882 = !DILocation(line: 344, column: 59, scope: !879)
!883 = !DILocation(line: 344, column: 47, scope: !879)
!884 = !DILocation(line: 344, column: 82, scope: !879)
!885 = !DILocation(line: 344, column: 70, scope: !879)
!886 = !DILocation(line: 344, column: 105, scope: !879)
!887 = !DILocation(line: 344, column: 13, scope: !879)
!888 = !DILocation(line: 343, column: 53, scope: !873, atomGroup: 60, atomRank: 2)
!889 = !DILocation(line: 343, column: 25, scope: !873)
!890 = !DILocation(line: 343, column: 23, scope: !873, atomGroup: 58, atomRank: 1)
!891 = !DILocation(line: 343, column: 9, scope: !874, atomGroup: 59, atomRank: 1)
!892 = distinct !{!892, !893, !894}
!893 = !DILocation(line: 343, column: 9, scope: !874)
!894 = !DILocation(line: 345, column: 9, scope: !874)
!895 = !DILocation(line: 347, column: 1, scope: !702)
!896 = !DILocation(line: 347, column: 1, scope: !702, atomGroup: 62, atomRank: 1)
!897 = !DISubprogram(name: "Dma_AddData", scope: !44, file: !44, line: 120, type: !898, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!898 = !DISubroutineType(types: !899)
!899 = !{null, !900, !9}
!900 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!901 = !DISubprogram(name: "Dma_AddRef", scope: !44, file: !44, line: 121, type: !898, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!902 = !DISubprogram(name: "BtlObj_GetFaceTexture", scope: !122, file: !122, line: 60, type: !903, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!903 = !DISubroutineType(types: !904)
!904 = !{!905, !125}
!905 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !187, size: 64)
!906 = !DISubprogram(name: "TexFile_UploadRange", scope: !176, file: !176, line: 72, type: !907, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!907 = !DISubroutineType(types: !908)
!908 = !{null, !909, !9, !9, !9, !9}
!909 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !175, size: 64)
!910 = !DISubprogram(name: "BtlObjLight_FindRes1", scope: !122, file: !122, line: 62, type: !911, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!911 = !DISubroutineType(types: !912)
!912 = !{null, !9}
!913 = distinct !DISubprogram(name: "ObjDraw_AddClutPass", scope: !122, file: !122, line: 359, type: !914, scopeLine: 359, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !916, keyInstructions: true)
!914 = !DISubroutineType(types: !915)
!915 = !{null, !125, !343, !239, !9}
!916 = !{!917, !918, !919, !920, !921, !922, !923, !924, !925, !926, !929, !932}
!917 = !DILocalVariable(name: "obj", arg: 1, scope: !913, file: !122, line: 359, type: !125)
!918 = !DILocalVariable(name: "state", arg: 2, scope: !913, file: !122, line: 359, type: !343)
!919 = !DILocalVariable(name: "view", arg: 3, scope: !913, file: !122, line: 359, type: !239)
!920 = !DILocalVariable(name: "dim", arg: 4, scope: !913, file: !122, line: 359, type: !9)
!921 = !DILocalVariable(name: "color", scope: !913, file: !122, line: 360, type: !23)
!922 = !DILocalVariable(name: "c", scope: !913, file: !122, line: 361, type: !164)
!923 = !DILocalVariable(name: "f", scope: !913, file: !122, line: 362, type: !34)
!924 = !DILocalVariable(name: "p", scope: !913, file: !122, line: 363, type: !367)
!925 = !DILocalVariable(name: "mdl", scope: !913, file: !122, line: 364, type: !355)
!926 = !DILocalVariable(name: "a", scope: !927, file: !122, line: 405, type: !9)
!927 = distinct !DILexicalBlock(scope: !928, file: !122, line: 404, column: 14)
!928 = distinct !DILexicalBlock(scope: !913, file: !122, line: 404, column: 9)
!929 = !DILocalVariable(name: "a", scope: !930, file: !122, line: 427, type: !9)
!930 = distinct !DILexicalBlock(scope: !931, file: !122, line: 426, column: 34)
!931 = distinct !DILexicalBlock(scope: !913, file: !122, line: 426, column: 9)
!932 = !DILocalVariable(name: "a", scope: !933, file: !122, line: 479, type: !9)
!933 = distinct !DILexicalBlock(scope: !934, file: !122, line: 478, column: 48)
!934 = distinct !DILexicalBlock(scope: !913, file: !122, line: 478, column: 9)
!935 = distinct !DIAssignID()
!936 = !DILocation(line: 0, scope: !913)
!937 = distinct !DIAssignID()
!938 = !DILocation(line: 360, column: 5, scope: !913)
!939 = !DILocation(line: 362, column: 5, scope: !913)
!940 = !DILocation(line: 366, column: 9, scope: !913, atomGroup: 1, atomRank: 3)
!941 = !DILocation(line: 366, column: 9, scope: !913, atomGroup: 1, atomRank: 2)
!942 = !DILocation(line: 367, column: 10, scope: !913, atomGroup: 2, atomRank: 1)
!943 = !DILocation(line: 368, column: 5, scope: !913)
!944 = !DILocation(line: 368, column: 10, scope: !913, atomGroup: 3, atomRank: 1)
!945 = !DILocation(line: 369, column: 7, scope: !913, atomGroup: 4, atomRank: 2)
!946 = !DILocation(line: 370, column: 17, scope: !913, atomGroup: 5, atomRank: 3)
!947 = !DILocation(line: 370, column: 11, scope: !913, atomGroup: 5, atomRank: 2)
!948 = !DILocation(line: 371, column: 23, scope: !913)
!949 = !DILocation(line: 371, column: 30, scope: !913)
!950 = !DILocation(line: 371, column: 34, scope: !913)
!951 = !DILocation(line: 371, column: 40, scope: !913, atomGroup: 6, atomRank: 3)
!952 = !DILocation(line: 371, column: 12, scope: !913, atomGroup: 6, atomRank: 2)
!953 = !DILocation(line: 371, column: 10, scope: !913, atomGroup: 6, atomRank: 1)
!954 = !DILocation(line: 372, column: 5, scope: !913)
!955 = !DILocation(line: 372, column: 10, scope: !913, atomGroup: 7, atomRank: 1)
!956 = !DILocation(line: 373, column: 7, scope: !913, atomGroup: 8, atomRank: 2)
!957 = !DILocation(line: 374, column: 10, scope: !913, atomGroup: 9, atomRank: 1)
!958 = !DILocation(line: 375, column: 5, scope: !913)
!959 = !DILocation(line: 375, column: 10, scope: !913, atomGroup: 10, atomRank: 1)
!960 = !DILocation(line: 376, column: 7, scope: !913, atomGroup: 11, atomRank: 2)
!961 = !DILocation(line: 377, column: 10, scope: !913, atomGroup: 12, atomRank: 1)
!962 = !DILocation(line: 378, column: 5, scope: !913)
!963 = !DILocation(line: 378, column: 10, scope: !913, atomGroup: 13, atomRank: 1)
!964 = !DILocation(line: 379, column: 7, scope: !913, atomGroup: 14, atomRank: 2)
!965 = !DILocation(line: 380, column: 10, scope: !913, atomGroup: 15, atomRank: 1)
!966 = !DILocation(line: 381, column: 5, scope: !913)
!967 = !DILocation(line: 381, column: 10, scope: !913, atomGroup: 16, atomRank: 1)
!968 = !DILocation(line: 382, column: 7, scope: !913, atomGroup: 17, atomRank: 2)
!969 = !DILocation(line: 383, column: 10, scope: !913, atomGroup: 18, atomRank: 1)
!970 = !DILocation(line: 384, column: 5, scope: !913)
!971 = !DILocation(line: 384, column: 10, scope: !913, atomGroup: 19, atomRank: 1)
!972 = !DILocation(line: 385, column: 7, scope: !913, atomGroup: 20, atomRank: 2)
!973 = !DILocation(line: 386, column: 10, scope: !913, atomGroup: 21, atomRank: 1)
!974 = !DILocation(line: 387, column: 5, scope: !913)
!975 = !DILocation(line: 387, column: 10, scope: !913, atomGroup: 22, atomRank: 1)
!976 = !DILocation(line: 388, column: 7, scope: !913, atomGroup: 23, atomRank: 2)
!977 = !DILocation(line: 389, column: 10, scope: !913, atomGroup: 24, atomRank: 1)
!978 = !DILocation(line: 390, column: 5, scope: !913)
!979 = !DILocation(line: 390, column: 10, scope: !913, atomGroup: 25, atomRank: 1)
!980 = !DILocation(line: 391, column: 7, scope: !913, atomGroup: 26, atomRank: 2)
!981 = !DILocation(line: 392, column: 10, scope: !913, atomGroup: 27, atomRank: 1)
!982 = !DILocation(line: 393, column: 5, scope: !913)
!983 = !DILocation(line: 393, column: 10, scope: !913, atomGroup: 28, atomRank: 1)
!984 = !DILocation(line: 394, column: 7, scope: !913, atomGroup: 29, atomRank: 2)
!985 = !DILocation(line: 395, column: 10, scope: !913, atomGroup: 30, atomRank: 1)
!986 = !DILocation(line: 396, column: 5, scope: !913)
!987 = !DILocation(line: 396, column: 10, scope: !913, atomGroup: 31, atomRank: 1)
!988 = !DILocation(line: 397, column: 7, scope: !913, atomGroup: 32, atomRank: 2)
!989 = !DILocation(line: 398, column: 10, scope: !913, atomGroup: 33, atomRank: 1)
!990 = !DILocation(line: 399, column: 5, scope: !913)
!991 = !DILocation(line: 399, column: 10, scope: !913, atomGroup: 34, atomRank: 1)
!992 = !DILocation(line: 400, column: 7, scope: !913, atomGroup: 35, atomRank: 2)
!993 = !DILocation(line: 401, column: 10, scope: !913, atomGroup: 36, atomRank: 1)
!994 = !DILocation(line: 402, column: 5, scope: !913)
!995 = !DILocation(line: 402, column: 10, scope: !913, atomGroup: 37, atomRank: 1)
!996 = !DILocation(line: 403, column: 7, scope: !913, atomGroup: 38, atomRank: 2)
!997 = !DILocation(line: 404, column: 9, scope: !928, atomGroup: 39, atomRank: 2)
!998 = !DILocation(line: 404, column: 9, scope: !928, atomGroup: 39, atomRank: 1)
!999 = !DILocalVariable(name: "mdl", arg: 1, scope: !1000, file: !122, line: 350, type: !1003)
!1000 = distinct !DISubprogram(name: "ObjDraw_GetDimAlpha", scope: !122, file: !122, line: 350, type: !1001, scopeLine: 350, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1004, keyInstructions: true)
!1001 = !DISubroutineType(types: !1002)
!1002 = !{!9, !1003}
!1003 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !134, size: 64)
!1004 = !{!999}
!1005 = !DILocation(line: 0, scope: !1000, inlinedAt: !1006)
!1006 = distinct !DILocation(line: 405, column: 17, scope: !927)
!1007 = !DILocation(line: 351, column: 14, scope: !1008, inlinedAt: !1006)
!1008 = distinct !DILexicalBlock(scope: !1000, file: !122, line: 351, column: 9)
!1009 = !DILocation(line: 351, column: 20, scope: !1008, inlinedAt: !1006, atomGroup: 1, atomRank: 2)
!1010 = !DILocation(line: 351, column: 20, scope: !1008, inlinedAt: !1006, atomGroup: 1, atomRank: 1)
!1011 = !DILocation(line: 354, column: 17, scope: !1000, inlinedAt: !1006)
!1012 = !DILocation(line: 354, column: 31, scope: !1000, inlinedAt: !1006, atomGroup: 3, atomRank: 4)
!1013 = !DILocation(line: 354, column: 12, scope: !1000, inlinedAt: !1006, atomGroup: 3, atomRank: 2)
!1014 = !DILocation(line: 413, column: 24, scope: !927)
!1015 = !DILocation(line: 413, column: 31, scope: !927, atomGroup: 47, atomRank: 2)
!1016 = !DILocation(line: 354, column: 5, scope: !1000, inlinedAt: !1006, atomGroup: 3, atomRank: 1)
!1017 = !DILocation(line: 0, scope: !927)
!1018 = !DILocation(line: 407, column: 14, scope: !927, atomGroup: 41, atomRank: 1)
!1019 = !DILocation(line: 408, column: 9, scope: !927)
!1020 = !DILocation(line: 408, column: 14, scope: !927, atomGroup: 42, atomRank: 1)
!1021 = !DILocation(line: 409, column: 11, scope: !927, atomGroup: 43, atomRank: 2)
!1022 = !DILocation(line: 410, column: 14, scope: !927, atomGroup: 44, atomRank: 1)
!1023 = !DILocation(line: 411, column: 9, scope: !927)
!1024 = !DILocation(line: 411, column: 14, scope: !927, atomGroup: 45, atomRank: 1)
!1025 = !DILocation(line: 412, column: 11, scope: !927, atomGroup: 46, atomRank: 2)
!1026 = !DILocation(line: 413, column: 14, scope: !927, atomGroup: 47, atomRank: 1)
!1027 = !DILocation(line: 414, column: 9, scope: !927)
!1028 = !DILocation(line: 414, column: 14, scope: !927, atomGroup: 48, atomRank: 1)
!1029 = !DILocation(line: 415, column: 11, scope: !927, atomGroup: 49, atomRank: 2)
!1030 = !DILocation(line: 416, column: 14, scope: !927, atomGroup: 50, atomRank: 1)
!1031 = !DILocation(line: 417, column: 9, scope: !927)
!1032 = !DILocation(line: 417, column: 14, scope: !927, atomGroup: 51, atomRank: 1)
!1033 = !DILocation(line: 418, column: 11, scope: !927, atomGroup: 52, atomRank: 2)
!1034 = !DILocation(line: 419, column: 14, scope: !927, atomGroup: 53, atomRank: 1)
!1035 = !DILocation(line: 420, column: 9, scope: !927)
!1036 = !DILocation(line: 420, column: 14, scope: !927, atomGroup: 54, atomRank: 1)
!1037 = !DILocation(line: 421, column: 11, scope: !927, atomGroup: 55, atomRank: 2)
!1038 = !DILocation(line: 422, column: 14, scope: !927, atomGroup: 56, atomRank: 1)
!1039 = !DILocation(line: 423, column: 9, scope: !927)
!1040 = !DILocation(line: 423, column: 14, scope: !927, atomGroup: 57, atomRank: 1)
!1041 = !DILocation(line: 424, column: 11, scope: !927, atomGroup: 58, atomRank: 2)
!1042 = !DILocation(line: 425, column: 5, scope: !927)
!1043 = !DILocation(line: 426, column: 9, scope: !931)
!1044 = !DILocation(line: 426, column: 9, scope: !931, atomGroup: 59, atomRank: 2)
!1045 = !DILocation(line: 426, column: 9, scope: !931, atomGroup: 59, atomRank: 1)
!1046 = !DILocation(line: 427, column: 17, scope: !930)
!1047 = !DILocation(line: 427, column: 19, scope: !930, atomGroup: 60, atomRank: 3)
!1048 = !DILocation(line: 427, column: 17, scope: !930, atomGroup: 60, atomRank: 2)
!1049 = !DILocation(line: 0, scope: !930)
!1050 = !DILocation(line: 429, column: 14, scope: !930, atomGroup: 61, atomRank: 1)
!1051 = !DILocation(line: 430, column: 9, scope: !930)
!1052 = !DILocation(line: 430, column: 14, scope: !930, atomGroup: 62, atomRank: 1)
!1053 = !DILocation(line: 431, column: 11, scope: !930, atomGroup: 63, atomRank: 2)
!1054 = !DILocation(line: 432, column: 28, scope: !930)
!1055 = !DILocation(line: 432, column: 35, scope: !930)
!1056 = !DILocation(line: 432, column: 39, scope: !930)
!1057 = !DILocation(line: 432, column: 16, scope: !930)
!1058 = !DILocation(line: 432, column: 56, scope: !930, atomGroup: 64, atomRank: 2)
!1059 = !DILocation(line: 432, column: 14, scope: !930, atomGroup: 64, atomRank: 1)
!1060 = !DILocation(line: 433, column: 9, scope: !930)
!1061 = !DILocation(line: 433, column: 14, scope: !930, atomGroup: 65, atomRank: 1)
!1062 = !DILocation(line: 434, column: 11, scope: !930, atomGroup: 66, atomRank: 2)
!1063 = !DILocation(line: 435, column: 14, scope: !930, atomGroup: 67, atomRank: 1)
!1064 = !DILocation(line: 436, column: 9, scope: !930)
!1065 = !DILocation(line: 436, column: 14, scope: !930, atomGroup: 68, atomRank: 1)
!1066 = !DILocation(line: 437, column: 11, scope: !930, atomGroup: 69, atomRank: 2)
!1067 = !DILocation(line: 438, column: 14, scope: !930, atomGroup: 70, atomRank: 1)
!1068 = !DILocation(line: 439, column: 9, scope: !930)
!1069 = !DILocation(line: 439, column: 14, scope: !930, atomGroup: 71, atomRank: 1)
!1070 = !DILocation(line: 440, column: 11, scope: !930, atomGroup: 72, atomRank: 2)
!1071 = !DILocation(line: 441, column: 17, scope: !930)
!1072 = !DILocation(line: 441, column: 24, scope: !930)
!1073 = !DILocation(line: 441, column: 31, scope: !930, atomGroup: 73, atomRank: 2)
!1074 = !DILocation(line: 441, column: 14, scope: !930, atomGroup: 73, atomRank: 1)
!1075 = !DILocation(line: 442, column: 9, scope: !930)
!1076 = !DILocation(line: 442, column: 14, scope: !930, atomGroup: 74, atomRank: 1)
!1077 = !DILocation(line: 443, column: 11, scope: !930, atomGroup: 75, atomRank: 2)
!1078 = !DILocation(line: 444, column: 14, scope: !930, atomGroup: 76, atomRank: 1)
!1079 = !DILocation(line: 445, column: 9, scope: !930)
!1080 = !DILocation(line: 445, column: 14, scope: !930, atomGroup: 77, atomRank: 1)
!1081 = !DILocation(line: 446, column: 11, scope: !930, atomGroup: 78, atomRank: 2)
!1082 = !DILocation(line: 447, column: 14, scope: !930, atomGroup: 79, atomRank: 1)
!1083 = !DILocation(line: 448, column: 9, scope: !930)
!1084 = !DILocation(line: 448, column: 14, scope: !930, atomGroup: 80, atomRank: 1)
!1085 = !DILocation(line: 449, column: 11, scope: !930, atomGroup: 81, atomRank: 2)
!1086 = !DILocation(line: 450, column: 5, scope: !930)
!1087 = !DILocation(line: 451, column: 14, scope: !1088)
!1088 = distinct !DILexicalBlock(scope: !913, file: !122, line: 451, column: 9)
!1089 = !DILocation(line: 451, column: 20, scope: !1088)
!1090 = !DILocation(line: 451, column: 26, scope: !1088)
!1091 = !DILocation(line: 451, column: 26, scope: !1088, atomGroup: 82, atomRank: 2)
!1092 = !DILocation(line: 451, column: 26, scope: !1088, atomGroup: 82, atomRank: 1)
!1093 = !DILocation(line: 452, column: 28, scope: !1094)
!1094 = distinct !DILexicalBlock(scope: !1088, file: !122, line: 451, column: 38)
!1095 = !DILocation(line: 452, column: 33, scope: !1094, atomGroup: 83, atomRank: 4)
!1096 = !DILocation(line: 452, column: 16, scope: !1094, atomGroup: 83, atomRank: 3)
!1097 = !DILocation(line: 453, column: 33, scope: !1094)
!1098 = !DILocation(line: 453, column: 33, scope: !1094, atomGroup: 84, atomRank: 4)
!1099 = !DILocation(line: 453, column: 16, scope: !1094, atomGroup: 84, atomRank: 3)
!1100 = !DILocation(line: 454, column: 33, scope: !1094)
!1101 = !DILocation(line: 454, column: 33, scope: !1094, atomGroup: 85, atomRank: 4)
!1102 = !DILocation(line: 454, column: 16, scope: !1094, atomGroup: 85, atomRank: 3)
!1103 = !DILocation(line: 455, column: 33, scope: !1094)
!1104 = !DILocation(line: 455, column: 33, scope: !1094, atomGroup: 86, atomRank: 4)
!1105 = !DILocation(line: 455, column: 16, scope: !1094, atomGroup: 86, atomRank: 3)
!1106 = !DILocation(line: 456, column: 14, scope: !1094, atomGroup: 87, atomRank: 1)
!1107 = !DILocation(line: 457, column: 9, scope: !1094)
!1108 = !DILocation(line: 457, column: 14, scope: !1094, atomGroup: 88, atomRank: 1)
!1109 = !DILocation(line: 458, column: 11, scope: !1094, atomGroup: 89, atomRank: 2)
!1110 = !DILocation(line: 459, column: 28, scope: !1094)
!1111 = !DILocation(line: 459, column: 35, scope: !1094)
!1112 = !DILocation(line: 459, column: 39, scope: !1094)
!1113 = !DILocation(line: 459, column: 16, scope: !1094)
!1114 = !DILocation(line: 459, column: 56, scope: !1094, atomGroup: 90, atomRank: 2)
!1115 = !DILocation(line: 459, column: 14, scope: !1094, atomGroup: 90, atomRank: 1)
!1116 = !DILocation(line: 460, column: 9, scope: !1094)
!1117 = !DILocation(line: 460, column: 14, scope: !1094, atomGroup: 91, atomRank: 1)
!1118 = !DILocation(line: 461, column: 11, scope: !1094, atomGroup: 92, atomRank: 2)
!1119 = !DILocation(line: 462, column: 14, scope: !1094, atomGroup: 93, atomRank: 1)
!1120 = !DILocation(line: 463, column: 9, scope: !1094)
!1121 = !DILocation(line: 463, column: 14, scope: !1094, atomGroup: 94, atomRank: 1)
!1122 = !DILocation(line: 464, column: 11, scope: !1094, atomGroup: 95, atomRank: 2)
!1123 = !DILocation(line: 465, column: 16, scope: !1094)
!1124 = !DILocation(line: 465, column: 34, scope: !1094)
!1125 = !DILocation(line: 465, column: 21, scope: !1094)
!1126 = !DILocation(line: 465, column: 53, scope: !1094)
!1127 = !DILocation(line: 465, column: 40, scope: !1094)
!1128 = !DILocation(line: 465, column: 60, scope: !1094, atomGroup: 96, atomRank: 2)
!1129 = !DILocation(line: 465, column: 14, scope: !1094, atomGroup: 96, atomRank: 1)
!1130 = !DILocation(line: 466, column: 9, scope: !1094)
!1131 = !DILocation(line: 466, column: 14, scope: !1094, atomGroup: 97, atomRank: 1)
!1132 = !DILocation(line: 467, column: 11, scope: !1094, atomGroup: 98, atomRank: 2)
!1133 = !DILocation(line: 468, column: 17, scope: !1094)
!1134 = !DILocation(line: 468, column: 27, scope: !1094)
!1135 = !DILocation(line: 468, column: 34, scope: !1094, atomGroup: 99, atomRank: 2)
!1136 = !DILocation(line: 468, column: 14, scope: !1094, atomGroup: 99, atomRank: 1)
!1137 = !DILocation(line: 469, column: 9, scope: !1094)
!1138 = !DILocation(line: 469, column: 14, scope: !1094, atomGroup: 100, atomRank: 1)
!1139 = !DILocation(line: 470, column: 11, scope: !1094, atomGroup: 101, atomRank: 2)
!1140 = !DILocation(line: 471, column: 14, scope: !1094, atomGroup: 102, atomRank: 1)
!1141 = !DILocation(line: 472, column: 9, scope: !1094)
!1142 = !DILocation(line: 472, column: 14, scope: !1094, atomGroup: 103, atomRank: 1)
!1143 = !DILocation(line: 473, column: 11, scope: !1094, atomGroup: 104, atomRank: 2)
!1144 = !DILocation(line: 474, column: 14, scope: !1094, atomGroup: 105, atomRank: 1)
!1145 = !DILocation(line: 475, column: 9, scope: !1094)
!1146 = !DILocation(line: 475, column: 14, scope: !1094, atomGroup: 106, atomRank: 1)
!1147 = !DILocation(line: 476, column: 11, scope: !1094, atomGroup: 107, atomRank: 2)
!1148 = !DILocation(line: 477, column: 5, scope: !1094)
!1149 = !DILocation(line: 478, column: 9, scope: !934)
!1150 = !DILocation(line: 478, column: 9, scope: !934, atomGroup: 108, atomRank: 2)
!1151 = !DILocation(line: 478, column: 9, scope: !934, atomGroup: 108, atomRank: 1)
!1152 = !DILocation(line: 479, column: 17, scope: !933)
!1153 = !DILocation(line: 479, column: 19, scope: !933, atomGroup: 109, atomRank: 3)
!1154 = !DILocation(line: 479, column: 17, scope: !933, atomGroup: 109, atomRank: 2)
!1155 = !DILocation(line: 0, scope: !933)
!1156 = !DILocation(line: 481, column: 15, scope: !1157, atomGroup: 110, atomRank: 1)
!1157 = distinct !DILexicalBlock(scope: !933, file: !122, line: 481, column: 13)
!1158 = !DILocation(line: 484, column: 14, scope: !933, atomGroup: 112, atomRank: 1)
!1159 = !DILocation(line: 485, column: 9, scope: !933)
!1160 = !DILocation(line: 485, column: 14, scope: !933, atomGroup: 113, atomRank: 1)
!1161 = !DILocation(line: 486, column: 11, scope: !933, atomGroup: 114, atomRank: 2)
!1162 = !DILocation(line: 487, column: 28, scope: !933)
!1163 = !DILocation(line: 487, column: 35, scope: !933)
!1164 = !DILocation(line: 487, column: 39, scope: !933)
!1165 = !DILocation(line: 487, column: 16, scope: !933)
!1166 = !DILocation(line: 487, column: 56, scope: !933, atomGroup: 115, atomRank: 2)
!1167 = !DILocation(line: 487, column: 14, scope: !933, atomGroup: 115, atomRank: 1)
!1168 = !DILocation(line: 488, column: 9, scope: !933)
!1169 = !DILocation(line: 488, column: 14, scope: !933, atomGroup: 116, atomRank: 1)
!1170 = !DILocation(line: 489, column: 11, scope: !933, atomGroup: 117, atomRank: 2)
!1171 = !DILocation(line: 490, column: 14, scope: !933, atomGroup: 118, atomRank: 1)
!1172 = !DILocation(line: 491, column: 9, scope: !933)
!1173 = !DILocation(line: 491, column: 14, scope: !933, atomGroup: 119, atomRank: 1)
!1174 = !DILocation(line: 492, column: 11, scope: !933, atomGroup: 120, atomRank: 2)
!1175 = !DILocation(line: 493, column: 31, scope: !933)
!1176 = !DILocation(line: 493, column: 20, scope: !933)
!1177 = !DILocation(line: 493, column: 16, scope: !933)
!1178 = !DILocation(line: 493, column: 57, scope: !933)
!1179 = !DILocation(line: 493, column: 46, scope: !933)
!1180 = !DILocation(line: 493, column: 59, scope: !933)
!1181 = !DILocation(line: 493, column: 89, scope: !933)
!1182 = !DILocation(line: 493, column: 78, scope: !933)
!1183 = !DILocation(line: 493, column: 91, scope: !933)
!1184 = !DILocation(line: 493, column: 66, scope: !933)
!1185 = !DILocation(line: 493, column: 33, scope: !933)
!1186 = !DILocation(line: 493, column: 98, scope: !933, atomGroup: 121, atomRank: 2)
!1187 = !DILocation(line: 493, column: 14, scope: !933, atomGroup: 121, atomRank: 1)
!1188 = !DILocation(line: 494, column: 9, scope: !933)
!1189 = !DILocation(line: 494, column: 14, scope: !933, atomGroup: 122, atomRank: 1)
!1190 = !DILocation(line: 495, column: 11, scope: !933, atomGroup: 123, atomRank: 2)
!1191 = !DILocation(line: 496, column: 17, scope: !933)
!1192 = !DILocation(line: 496, column: 24, scope: !933)
!1193 = !DILocation(line: 496, column: 31, scope: !933, atomGroup: 124, atomRank: 2)
!1194 = !DILocation(line: 496, column: 14, scope: !933, atomGroup: 124, atomRank: 1)
!1195 = !DILocation(line: 497, column: 9, scope: !933)
!1196 = !DILocation(line: 497, column: 14, scope: !933, atomGroup: 125, atomRank: 1)
!1197 = !DILocation(line: 498, column: 11, scope: !933, atomGroup: 126, atomRank: 2)
!1198 = !DILocation(line: 499, column: 14, scope: !933, atomGroup: 127, atomRank: 1)
!1199 = !DILocation(line: 500, column: 9, scope: !933)
!1200 = !DILocation(line: 500, column: 14, scope: !933, atomGroup: 128, atomRank: 1)
!1201 = !DILocation(line: 501, column: 11, scope: !933, atomGroup: 129, atomRank: 2)
!1202 = !DILocation(line: 502, column: 14, scope: !933, atomGroup: 130, atomRank: 1)
!1203 = !DILocation(line: 503, column: 9, scope: !933)
!1204 = !DILocation(line: 503, column: 14, scope: !933, atomGroup: 131, atomRank: 1)
!1205 = !DILocation(line: 504, column: 11, scope: !933, atomGroup: 132, atomRank: 2)
!1206 = !DILocation(line: 505, column: 5, scope: !933)
!1207 = !DILocation(line: 506, column: 19, scope: !913)
!1208 = !DILocation(line: 506, column: 5, scope: !913)
!1209 = !DILocation(line: 507, column: 1, scope: !913)
!1210 = !DILocation(line: 507, column: 1, scope: !913, atomGroup: 133, atomRank: 1)
!1211 = !DISubprogram(name: "BtlObjFade_Get", scope: !122, file: !122, line: 63, type: !1212, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1212 = !DISubroutineType(types: !1213)
!1213 = !{!9, !125, !1214}
!1214 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !34, size: 64)
!1215 = !DISubprogram(name: "BtlObjFlash_GetColor", scope: !122, file: !122, line: 64, type: !1216, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1216 = !DISubroutineType(types: !1217)
!1217 = !{!9, !125, !323, !1214}
!1218 = distinct !DISubprogram(name: "ObjDraw_DrawParts", scope: !122, file: !122, line: 512, type: !1219, scopeLine: 512, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1221, keyInstructions: true)
!1219 = !DISubroutineType(types: !1220)
!1220 = !{null, !125, !239, !9, !48, !77, !9}
!1221 = !{!1222, !1223, !1224, !1225, !1226, !1227, !1228, !1229, !1230, !1231, !1232, !1233, !1234, !1235, !1236, !1237, !1238, !1239, !1271, !1276, !1279}
!1222 = !DILocalVariable(name: "obj", arg: 1, scope: !1218, file: !122, line: 512, type: !125)
!1223 = !DILocalVariable(name: "view", arg: 2, scope: !1218, file: !122, line: 512, type: !239)
!1224 = !DILocalVariable(name: "mode", arg: 3, scope: !1218, file: !122, line: 512, type: !9)
!1225 = !DILocalVariable(name: "tex0", arg: 4, scope: !1218, file: !122, line: 512, type: !48)
!1226 = !DILocalVariable(name: "fbmsk", arg: 5, scope: !1218, file: !122, line: 512, type: !77)
!1227 = !DILocalVariable(name: "noMask", arg: 6, scope: !1218, file: !122, line: 512, type: !9)
!1228 = !DILocalVariable(name: "facing", scope: !1218, file: !122, line: 513, type: !248)
!1229 = !DILocalVariable(name: "rot", scope: !1218, file: !122, line: 514, type: !248)
!1230 = !DILocalVariable(name: "light", scope: !1218, file: !122, line: 515, type: !248)
!1231 = !DILocalVariable(name: "dir", scope: !1218, file: !122, line: 516, type: !23)
!1232 = !DILocalVariable(name: "flat", scope: !1218, file: !122, line: 517, type: !23)
!1233 = !DILocalVariable(name: "mdl", scope: !1218, file: !122, line: 518, type: !355)
!1234 = !DILocalVariable(name: "headNode", scope: !1218, file: !122, line: 519, type: !266)
!1235 = !DILocalVariable(name: "headPart", scope: !1218, file: !122, line: 520, type: !87)
!1236 = !DILocalVariable(name: "part", scope: !1218, file: !122, line: 521, type: !87)
!1237 = !DILocalVariable(name: "node", scope: !1218, file: !122, line: 522, type: !266)
!1238 = !DILocalVariable(name: "k", scope: !1218, file: !122, line: 523, type: !34)
!1239 = !DILocalVariable(name: "pkt", scope: !1240, file: !122, line: 553, type: !1249)
!1240 = distinct !DILexicalBlock(scope: !1241, file: !122, line: 549, column: 28)
!1241 = distinct !DILexicalBlock(scope: !1242, file: !122, line: 546, column: 25)
!1242 = distinct !DILexicalBlock(scope: !1243, file: !122, line: 545, column: 32)
!1243 = distinct !DILexicalBlock(scope: !1244, file: !122, line: 545, column: 21)
!1244 = distinct !DILexicalBlock(scope: !1245, file: !122, line: 544, column: 31)
!1245 = distinct !DILexicalBlock(scope: !1246, file: !122, line: 544, column: 17)
!1246 = distinct !DILexicalBlock(scope: !1247, file: !122, line: 542, column: 28)
!1247 = distinct !DILexicalBlock(scope: !1248, file: !122, line: 542, column: 13)
!1248 = distinct !DILexicalBlock(scope: !1218, file: !122, line: 541, column: 15)
!1249 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1250, size: 32)
!1250 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjDrawPkt", file: !5, line: 165, baseType: !1251)
!1251 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjDrawPkt", file: !5, line: 150, size: 3584, elements: !1252)
!1252 = !{!1253, !1254, !1255, !1256, !1257, !1258, !1259, !1260, !1261, !1262, !1263, !1267, !1269, !1270}
!1253 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !1251, file: !5, line: 151, baseType: !56, size: 128)
!1254 = !DIDerivedType(tag: DW_TAG_member, name: "mtxA", scope: !1251, file: !5, line: 152, baseType: !248, size: 512, offset: 128)
!1255 = !DIDerivedType(tag: DW_TAG_member, name: "mtxB", scope: !1251, file: !5, line: 153, baseType: !248, size: 512, offset: 640)
!1256 = !DIDerivedType(tag: DW_TAG_member, name: "ofsA", scope: !1251, file: !5, line: 154, baseType: !23, size: 128, offset: 1152)
!1257 = !DIDerivedType(tag: DW_TAG_member, name: "ofsB", scope: !1251, file: !5, line: 155, baseType: !23, size: 128, offset: 1280)
!1258 = !DIDerivedType(tag: DW_TAG_member, name: "light", scope: !1251, file: !5, line: 156, baseType: !248, size: 512, offset: 1408)
!1259 = !DIDerivedType(tag: DW_TAG_member, name: "screen", scope: !1251, file: !5, line: 157, baseType: !248, size: 512, offset: 1920)
!1260 = !DIDerivedType(tag: DW_TAG_member, name: "clip", scope: !1251, file: !5, line: 158, baseType: !248, size: 512, offset: 2432)
!1261 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !1251, file: !5, line: 159, baseType: !23, size: 128, offset: 2944)
!1262 = !DIDerivedType(tag: DW_TAG_member, name: "k", scope: !1251, file: !5, line: 160, baseType: !23, size: 128, offset: 3072)
!1263 = !DIDerivedType(tag: DW_TAG_member, name: "unk190", scope: !1251, file: !5, line: 161, baseType: !1264, size: 256, offset: 3200)
!1264 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 256, elements: !1265)
!1265 = !{!1266}
!1266 = !DISubrange(count: 32)
!1267 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !1251, file: !5, line: 162, baseType: !1268, size: 64, offset: 3456)
!1268 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 64, elements: !233)
!1269 = !DIDerivedType(tag: DW_TAG_member, name: "texReg", scope: !1251, file: !5, line: 163, baseType: !9, size: 32, offset: 3520)
!1270 = !DIDerivedType(tag: DW_TAG_member, name: "unk1BC", scope: !1251, file: !5, line: 164, baseType: !9, size: 32, offset: 3552)
!1271 = !DILocalVariable(name: "pkt", scope: !1272, file: !122, line: 569, type: !1249)
!1272 = distinct !DILexicalBlock(scope: !1273, file: !122, line: 568, column: 42)
!1273 = distinct !DILexicalBlock(scope: !1274, file: !122, line: 568, column: 25)
!1274 = distinct !DILexicalBlock(scope: !1275, file: !122, line: 567, column: 39)
!1275 = distinct !DILexicalBlock(scope: !1243, file: !122, line: 567, column: 28)
!1276 = !DILocalVariable(name: "pkt", scope: !1277, file: !122, line: 600, type: !1249)
!1277 = distinct !DILexicalBlock(scope: !1278, file: !122, line: 599, column: 39)
!1278 = distinct !DILexicalBlock(scope: !1275, file: !122, line: 599, column: 28)
!1279 = !DILocalVariable(name: "pkt", scope: !1280, file: !122, line: 617, type: !1249)
!1280 = distinct !DILexicalBlock(scope: !1281, file: !122, line: 616, column: 24)
!1281 = distinct !DILexicalBlock(scope: !1218, file: !122, line: 616, column: 9)
!1282 = distinct !DIAssignID()
!1283 = !DILocation(line: 0, scope: !632, inlinedAt: !1284)
!1284 = distinct !DILocation(line: 532, column: 9, scope: !1285)
!1285 = distinct !DILexicalBlock(scope: !1286, file: !122, line: 527, column: 20)
!1286 = distinct !DILexicalBlock(scope: !1218, file: !122, line: 527, column: 9)
!1287 = distinct !DIAssignID()
!1288 = distinct !DIAssignID()
!1289 = !DILocation(line: 0, scope: !1218)
!1290 = distinct !DIAssignID()
!1291 = distinct !DIAssignID()
!1292 = distinct !DIAssignID()
!1293 = distinct !DIAssignID()
!1294 = !DILocation(line: 513, column: 5, scope: !1218)
!1295 = !DILocation(line: 514, column: 5, scope: !1218)
!1296 = !DILocation(line: 515, column: 5, scope: !1218)
!1297 = !DILocation(line: 516, column: 5, scope: !1218)
!1298 = !DILocation(line: 517, column: 5, scope: !1218)
!1299 = !DILocation(line: 527, column: 14, scope: !1286, atomGroup: 3, atomRank: 2)
!1300 = !DILocation(line: 527, column: 14, scope: !1286, atomGroup: 3, atomRank: 1)
!1301 = !DILocation(line: 528, column: 17, scope: !1285)
!1302 = !DILocation(line: 528, column: 17, scope: !1285, atomGroup: 4, atomRank: 2)
!1303 = !DILocation(line: 528, column: 15, scope: !1285, atomGroup: 4, atomRank: 1)
!1304 = distinct !DIAssignID()
!1305 = !DILocation(line: 529, column: 17, scope: !1285)
!1306 = !DILocation(line: 529, column: 17, scope: !1285, atomGroup: 5, atomRank: 2)
!1307 = !DILocation(line: 529, column: 13, scope: !1285)
!1308 = !DILocation(line: 529, column: 15, scope: !1285, atomGroup: 5, atomRank: 1)
!1309 = distinct !DIAssignID()
!1310 = !DILocation(line: 530, column: 17, scope: !1285)
!1311 = !DILocation(line: 530, column: 17, scope: !1285, atomGroup: 6, atomRank: 2)
!1312 = !DILocation(line: 530, column: 13, scope: !1285)
!1313 = !DILocation(line: 530, column: 15, scope: !1285, atomGroup: 6, atomRank: 1)
!1314 = distinct !DIAssignID()
!1315 = !DILocation(line: 531, column: 13, scope: !1285)
!1316 = !DILocation(line: 531, column: 15, scope: !1285, atomGroup: 7, atomRank: 1)
!1317 = distinct !DIAssignID()
!1318 = !DILocation(line: 249, column: 5, scope: !632, inlinedAt: !1284)
!1319 = !DILocation(line: 249, column: 16, scope: !632, inlinedAt: !1284, atomGroup: 1, atomRank: 1)
!1320 = distinct !DIAssignID()
!1321 = !DILocation(line: 250, column: 5, scope: !632, inlinedAt: !1284)
!1322 = !DILocation(line: 252, column: 5, scope: !632, inlinedAt: !1284)
!1323 = !DILocation(line: 253, column: 5, scope: !632, inlinedAt: !1284)
!1324 = !DILocation(line: 254, column: 5, scope: !632, inlinedAt: !1284)
!1325 = !DILocation(line: 255, column: 5, scope: !632, inlinedAt: !1284)
!1326 = !DILocation(line: 256, column: 5, scope: !632, inlinedAt: !1284)
!1327 = !DILocation(line: 257, column: 23, scope: !632, inlinedAt: !1284, atomGroup: 2, atomRank: 2)
!1328 = !DILocation(line: 257, column: 16, scope: !632, inlinedAt: !1284, atomGroup: 2, atomRank: 1)
!1329 = distinct !DIAssignID()
!1330 = !DILocation(line: 258, column: 21, scope: !632, inlinedAt: !1284, atomGroup: 3, atomRank: 2)
!1331 = !DILocation(line: 258, column: 5, scope: !632, inlinedAt: !1284)
!1332 = !DILocation(line: 258, column: 16, scope: !632, inlinedAt: !1284, atomGroup: 3, atomRank: 1)
!1333 = distinct !DIAssignID()
!1334 = !DILocation(line: 259, column: 23, scope: !632, inlinedAt: !1284, atomGroup: 4, atomRank: 2)
!1335 = !DILocation(line: 259, column: 5, scope: !632, inlinedAt: !1284)
!1336 = !DILocation(line: 259, column: 16, scope: !632, inlinedAt: !1284, atomGroup: 4, atomRank: 1)
!1337 = distinct !DIAssignID()
!1338 = !DILocation(line: 260, column: 23, scope: !632, inlinedAt: !1284)
!1339 = !DILocation(line: 260, column: 23, scope: !632, inlinedAt: !1284, atomGroup: 5, atomRank: 2)
!1340 = !DILocation(line: 260, column: 5, scope: !632, inlinedAt: !1284)
!1341 = !DILocation(line: 260, column: 16, scope: !632, inlinedAt: !1284, atomGroup: 5, atomRank: 1)
!1342 = distinct !DIAssignID()
!1343 = !DILocation(line: 261, column: 21, scope: !632, inlinedAt: !1284)
!1344 = !DILocation(line: 261, column: 21, scope: !632, inlinedAt: !1284, atomGroup: 6, atomRank: 2)
!1345 = !DILocation(line: 261, column: 5, scope: !632, inlinedAt: !1284)
!1346 = !DILocation(line: 261, column: 16, scope: !632, inlinedAt: !1284, atomGroup: 6, atomRank: 1)
!1347 = distinct !DIAssignID()
!1348 = !DILocation(line: 262, column: 23, scope: !632, inlinedAt: !1284, atomGroup: 7, atomRank: 2)
!1349 = !DILocation(line: 262, column: 5, scope: !632, inlinedAt: !1284)
!1350 = !DILocation(line: 262, column: 16, scope: !632, inlinedAt: !1284, atomGroup: 7, atomRank: 1)
!1351 = distinct !DIAssignID()
!1352 = !DILocation(line: 263, column: 23, scope: !632, inlinedAt: !1284)
!1353 = !DILocation(line: 263, column: 23, scope: !632, inlinedAt: !1284, atomGroup: 8, atomRank: 2)
!1354 = !DILocation(line: 263, column: 5, scope: !632, inlinedAt: !1284)
!1355 = !DILocation(line: 263, column: 16, scope: !632, inlinedAt: !1284, atomGroup: 8, atomRank: 1)
!1356 = distinct !DIAssignID()
!1357 = !DILocation(line: 264, column: 21, scope: !632, inlinedAt: !1284)
!1358 = !DILocation(line: 264, column: 21, scope: !632, inlinedAt: !1284, atomGroup: 9, atomRank: 2)
!1359 = !DILocation(line: 264, column: 5, scope: !632, inlinedAt: !1284)
!1360 = !DILocation(line: 264, column: 16, scope: !632, inlinedAt: !1284, atomGroup: 9, atomRank: 1)
!1361 = distinct !DIAssignID()
!1362 = !DILocation(line: 265, column: 23, scope: !632, inlinedAt: !1284, atomGroup: 10, atomRank: 2)
!1363 = !DILocation(line: 265, column: 5, scope: !632, inlinedAt: !1284)
!1364 = !DILocation(line: 265, column: 16, scope: !632, inlinedAt: !1284, atomGroup: 10, atomRank: 1)
!1365 = distinct !DIAssignID()
!1366 = !DILocation(line: 266, column: 1, scope: !632, inlinedAt: !1284)
!1367 = !DILocation(line: 533, column: 9, scope: !1285)
!1368 = !DILocation(line: 535, column: 14, scope: !1369, atomGroup: 152, atomRank: 1)
!1369 = distinct !DILexicalBlock(scope: !1218, file: !122, line: 535, column: 9)
!1370 = !DILocation(line: 535, column: 14, scope: !1369, atomGroup: 8, atomRank: 2)
!1371 = !DILocation(line: 535, column: 14, scope: !1369, atomGroup: 8, atomRank: 1)
!1372 = !DILocation(line: 536, column: 33, scope: !1373)
!1373 = distinct !DILexicalBlock(scope: !1369, file: !122, line: 535, column: 20)
!1374 = !DILocation(line: 536, column: 9, scope: !1373)
!1375 = !DILocation(line: 537, column: 5, scope: !1373)
!1376 = !DILocation(line: 538, column: 17, scope: !1218)
!1377 = !DILocation(line: 538, column: 21, scope: !1218)
!1378 = !DILocation(line: 538, column: 21, scope: !1218, atomGroup: 9, atomRank: 2)
!1379 = !DILocation(line: 539, column: 11, scope: !1218, atomGroup: 10, atomRank: 2)
!1380 = !DILocation(line: 541, column: 5, scope: !1218)
!1381 = !DILocation(line: 542, column: 19, scope: !1247)
!1382 = !DILocation(line: 542, column: 13, scope: !1247, atomGroup: 12, atomRank: 2)
!1383 = !DILocation(line: 542, column: 13, scope: !1247, atomGroup: 12, atomRank: 1)
!1384 = !DILocation(line: 543, column: 46, scope: !1246)
!1385 = !DILocation(line: 543, column: 40, scope: !1246)
!1386 = !DILocation(line: 543, column: 20, scope: !1246, atomGroup: 13, atomRank: 3)
!1387 = !DILocation(line: 543, column: 20, scope: !1246, atomGroup: 13, atomRank: 2)
!1388 = !DILocation(line: 544, column: 23, scope: !1245)
!1389 = !DILocation(line: 544, column: 17, scope: !1245, atomGroup: 14, atomRank: 2)
!1390 = !DILocation(line: 544, column: 17, scope: !1245, atomGroup: 14, atomRank: 1)
!1391 = !DILocation(line: 545, column: 26, scope: !1243, atomGroup: 15, atomRank: 1)
!1392 = !DILocation(line: 546, column: 31, scope: !1241)
!1393 = !DILocation(line: 546, column: 36, scope: !1241, atomGroup: 16, atomRank: 2)
!1394 = !DILocation(line: 546, column: 36, scope: !1241, atomGroup: 16, atomRank: 1)
!1395 = !DILocation(line: 546, column: 25, scope: !1241)
!1396 = !DILocalVariable(name: "obj", arg: 1, scope: !1397, file: !122, line: 30, type: !125)
!1397 = distinct !DISubprogram(name: "blood_part_marker", scope: !122, file: !122, line: 30, type: !1398, scopeLine: 30, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1400, keyInstructions: true)
!1398 = !DISubroutineType(types: !1399)
!1399 = !{null, !125, !11}
!1400 = !{!1396, !1401, !1402}
!1401 = !DILocalVariable(name: "node", arg: 2, scope: !1397, file: !122, line: 30, type: !11)
!1402 = !DILocalVariable(name: "actor", scope: !1397, file: !122, line: 33, type: !11)
!1403 = !DILocation(line: 0, scope: !1397, inlinedAt: !1404)
!1404 = distinct !DILocation(line: 551, column: 25, scope: !1240)
!1405 = !DILocation(line: 33, column: 38, scope: !1397, inlinedAt: !1404)
!1406 = !DILocation(line: 33, column: 69, scope: !1397, inlinedAt: !1404)
!1407 = !DILocation(line: 33, column: 15, scope: !1397, inlinedAt: !1404, atomGroup: 1, atomRank: 2)
!1408 = !DILocation(line: 34, column: 5, scope: !1397, inlinedAt: !1404)
!1409 = !DILocation(line: 553, column: 83, scope: !1240)
!1410 = !DILocation(line: 553, column: 88, scope: !1240, atomGroup: 20, atomRank: 2)
!1411 = !DILocation(line: 553, column: 96, scope: !1240, atomGroup: 20, atomRank: 1)
!1412 = !DILocation(line: 553, column: 99, scope: !1240)
!1413 = !DILocation(line: 553, column: 123, scope: !1240, atomGroup: 21, atomRank: 2)
!1414 = !DILocation(line: 553, column: 76, scope: !1240, atomGroup: 21, atomRank: 1)
!1415 = !DILocation(line: 554, column: 78, scope: !1240)
!1416 = !DILocation(line: 554, column: 66, scope: !1240)
!1417 = !DILocation(line: 553, column: 76, scope: !1240)
!1418 = !DILocation(line: 555, column: 72, scope: !1240)
!1419 = !DILocation(line: 553, column: 59, scope: !1240, atomGroup: 19, atomRank: 3)
!1420 = !DILocation(line: 553, column: 59, scope: !1240, atomGroup: 19, atomRank: 2)
!1421 = !DILocation(line: 0, scope: !1240)
!1422 = !DILocation(line: 557, column: 40, scope: !1240)
!1423 = !DILocation(line: 557, column: 34, scope: !1240)
!1424 = !DILocation(line: 557, column: 53, scope: !1240)
!1425 = !DILocation(line: 557, column: 46, scope: !1240)
!1426 = !DILocation(line: 557, column: 25, scope: !1240)
!1427 = !DILocation(line: 558, column: 40, scope: !1240)
!1428 = !DILocation(line: 558, column: 34, scope: !1240)
!1429 = !DILocation(line: 558, column: 53, scope: !1240)
!1430 = !DILocation(line: 558, column: 46, scope: !1240)
!1431 = !DILocation(line: 558, column: 25, scope: !1240)
!1432 = !DILocation(line: 559, column: 41, scope: !1240)
!1433 = !DILocation(line: 559, column: 35, scope: !1240)
!1434 = !DILocation(line: 559, column: 54, scope: !1240)
!1435 = !DILocation(line: 559, column: 47, scope: !1240)
!1436 = !DILocation(line: 559, column: 25, scope: !1240)
!1437 = !DILocation(line: 560, column: 41, scope: !1240)
!1438 = !DILocation(line: 560, column: 35, scope: !1240)
!1439 = !DILocation(line: 560, column: 54, scope: !1240)
!1440 = !DILocation(line: 560, column: 47, scope: !1240)
!1441 = !DILocation(line: 560, column: 25, scope: !1240)
!1442 = !DILocation(line: 561, column: 51, scope: !1240)
!1443 = !DILocation(line: 561, column: 45, scope: !1240)
!1444 = !DILocation(line: 561, column: 25, scope: !1240)
!1445 = !DILocation(line: 562, column: 41, scope: !1240)
!1446 = !DILocation(line: 562, column: 35, scope: !1240)
!1447 = !DILocation(line: 562, column: 25, scope: !1240)
!1448 = !DILocation(line: 563, column: 41, scope: !1240)
!1449 = !DILocation(line: 563, column: 35, scope: !1240)
!1450 = !DILocation(line: 563, column: 25, scope: !1240)
!1451 = !DILocation(line: 564, column: 50, scope: !1240)
!1452 = !DILocation(line: 564, column: 44, scope: !1240)
!1453 = !DILocation(line: 564, column: 25, scope: !1240)
!1454 = !DILocation(line: 565, column: 48, scope: !1240)
!1455 = !DILocation(line: 565, column: 42, scope: !1240)
!1456 = !DILocation(line: 565, column: 25, scope: !1240)
!1457 = !DILocation(line: 567, column: 33, scope: !1275, atomGroup: 22, atomRank: 1)
!1458 = !DILocation(line: 568, column: 31, scope: !1273)
!1459 = !DILocation(line: 568, column: 37, scope: !1273)
!1460 = !DILocation(line: 568, column: 37, scope: !1273, atomGroup: 23, atomRank: 2)
!1461 = !DILocation(line: 568, column: 37, scope: !1273, atomGroup: 23, atomRank: 1)
!1462 = !DILocation(line: 569, column: 76, scope: !1272)
!1463 = !DILocation(line: 569, column: 59, scope: !1272, atomGroup: 24, atomRank: 3)
!1464 = !DILocation(line: 569, column: 59, scope: !1272, atomGroup: 24, atomRank: 2)
!1465 = !DILocation(line: 0, scope: !1272)
!1466 = !DILocation(line: 571, column: 30, scope: !1272)
!1467 = !DILocation(line: 573, column: 30, scope: !1272)
!1468 = !DILocation(line: 573, column: 37, scope: !1272, atomGroup: 27, atomRank: 1)
!1469 = !DILocation(line: 574, column: 30, scope: !1272)
!1470 = !DILocation(line: 574, column: 37, scope: !1272, atomGroup: 28, atomRank: 1)
!1471 = !DILocation(line: 575, column: 40, scope: !1272)
!1472 = !DILocation(line: 575, column: 34, scope: !1272)
!1473 = !DILocation(line: 575, column: 53, scope: !1272)
!1474 = !DILocation(line: 575, column: 46, scope: !1272)
!1475 = !DILocation(line: 575, column: 25, scope: !1272)
!1476 = !DILocation(line: 576, column: 40, scope: !1272)
!1477 = !DILocation(line: 576, column: 34, scope: !1272)
!1478 = !DILocation(line: 576, column: 53, scope: !1272)
!1479 = !DILocation(line: 576, column: 46, scope: !1272)
!1480 = !DILocation(line: 576, column: 25, scope: !1272)
!1481 = !DILocation(line: 577, column: 41, scope: !1272)
!1482 = !DILocation(line: 577, column: 35, scope: !1272)
!1483 = !DILocation(line: 577, column: 54, scope: !1272)
!1484 = !DILocation(line: 577, column: 47, scope: !1272)
!1485 = !DILocation(line: 577, column: 25, scope: !1272)
!1486 = !DILocation(line: 578, column: 41, scope: !1272)
!1487 = !DILocation(line: 578, column: 35, scope: !1272)
!1488 = !DILocation(line: 578, column: 54, scope: !1272)
!1489 = !DILocation(line: 578, column: 47, scope: !1272)
!1490 = !DILocation(line: 578, column: 25, scope: !1272)
!1491 = !DILocation(line: 579, column: 30, scope: !1272)
!1492 = !DILocation(line: 579, column: 38, scope: !1272, atomGroup: 29, atomRank: 1)
!1493 = !DILocation(line: 580, column: 36, scope: !1272)
!1494 = !DILocation(line: 580, column: 38, scope: !1272, atomGroup: 30, atomRank: 1)
!1495 = !DILocation(line: 581, column: 36, scope: !1272)
!1496 = !DILocation(line: 581, column: 38, scope: !1272, atomGroup: 31, atomRank: 1)
!1497 = !DILocation(line: 582, column: 46, scope: !1272, atomGroup: 32, atomRank: 2)
!1498 = !DILocation(line: 582, column: 36, scope: !1272)
!1499 = !DILocation(line: 582, column: 38, scope: !1272, atomGroup: 32, atomRank: 1)
!1500 = !DILocation(line: 583, column: 30, scope: !1272)
!1501 = !DILocation(line: 583, column: 34, scope: !1272, atomGroup: 33, atomRank: 1)
!1502 = !DILocation(line: 584, column: 32, scope: !1272)
!1503 = !DILocation(line: 584, column: 34, scope: !1272, atomGroup: 34, atomRank: 1)
!1504 = !DILocation(line: 585, column: 32, scope: !1272)
!1505 = !DILocation(line: 585, column: 34, scope: !1272, atomGroup: 35, atomRank: 1)
!1506 = !DILocation(line: 586, column: 32, scope: !1272)
!1507 = !DILocation(line: 586, column: 34, scope: !1272, atomGroup: 36, atomRank: 1)
!1508 = !DILocation(line: 587, column: 25, scope: !1272)
!1509 = !DILocation(line: 588, column: 37, scope: !1272, atomGroup: 37, atomRank: 1)
!1510 = distinct !DIAssignID()
!1511 = !DILocation(line: 589, column: 37, scope: !1272, atomGroup: 38, atomRank: 1)
!1512 = distinct !DIAssignID()
!1513 = !DILocation(line: 590, column: 37, scope: !1272, atomGroup: 39, atomRank: 1)
!1514 = distinct !DIAssignID()
!1515 = !DILocation(line: 591, column: 25, scope: !1272)
!1516 = !DILocation(line: 592, column: 40, scope: !1272)
!1517 = !DILocation(line: 592, column: 34, scope: !1272)
!1518 = !DILocation(line: 592, column: 25, scope: !1272)
!1519 = !DILocation(line: 593, column: 25, scope: !1272)
!1520 = !DILocation(line: 593, column: 44, scope: !1272, atomGroup: 40, atomRank: 1)
!1521 = !DILocation(line: 594, column: 25, scope: !1272)
!1522 = !DILocation(line: 594, column: 44, scope: !1272, atomGroup: 41, atomRank: 1)
!1523 = !DILocation(line: 595, column: 25, scope: !1272)
!1524 = !DILocation(line: 595, column: 44, scope: !1272, atomGroup: 42, atomRank: 1)
!1525 = !DILocation(line: 596, column: 50, scope: !1272)
!1526 = !DILocation(line: 596, column: 44, scope: !1272)
!1527 = !DILocation(line: 596, column: 25, scope: !1272)
!1528 = !DILocation(line: 597, column: 48, scope: !1272)
!1529 = !DILocation(line: 597, column: 42, scope: !1272)
!1530 = !DILocation(line: 597, column: 25, scope: !1272)
!1531 = !DILocation(line: 598, column: 21, scope: !1272)
!1532 = !DILocation(line: 599, column: 33, scope: !1278, atomGroup: 43, atomRank: 1)
!1533 = !DILocation(line: 600, column: 72, scope: !1277)
!1534 = !DILocation(line: 600, column: 55, scope: !1277, atomGroup: 44, atomRank: 3)
!1535 = !DILocation(line: 600, column: 55, scope: !1277, atomGroup: 44, atomRank: 2)
!1536 = !DILocation(line: 0, scope: !1277)
!1537 = !DILocation(line: 602, column: 36, scope: !1277)
!1538 = !DILocation(line: 602, column: 30, scope: !1277)
!1539 = !DILocation(line: 602, column: 49, scope: !1277)
!1540 = !DILocation(line: 602, column: 42, scope: !1277)
!1541 = !DILocation(line: 602, column: 21, scope: !1277)
!1542 = !DILocation(line: 603, column: 36, scope: !1277)
!1543 = !DILocation(line: 603, column: 30, scope: !1277)
!1544 = !DILocation(line: 603, column: 49, scope: !1277)
!1545 = !DILocation(line: 603, column: 42, scope: !1277)
!1546 = !DILocation(line: 603, column: 21, scope: !1277)
!1547 = !DILocation(line: 604, column: 37, scope: !1277)
!1548 = !DILocation(line: 604, column: 31, scope: !1277)
!1549 = !DILocation(line: 604, column: 50, scope: !1277)
!1550 = !DILocation(line: 604, column: 43, scope: !1277)
!1551 = !DILocation(line: 604, column: 21, scope: !1277)
!1552 = !DILocation(line: 605, column: 37, scope: !1277)
!1553 = !DILocation(line: 605, column: 31, scope: !1277)
!1554 = !DILocation(line: 605, column: 50, scope: !1277)
!1555 = !DILocation(line: 605, column: 43, scope: !1277)
!1556 = !DILocation(line: 605, column: 21, scope: !1277)
!1557 = !DILocation(line: 606, column: 61, scope: !1277)
!1558 = !DILocation(line: 606, column: 31, scope: !1277)
!1559 = !DILocation(line: 606, column: 21, scope: !1277)
!1560 = !DILocation(line: 607, column: 21, scope: !1277)
!1561 = !DILocation(line: 607, column: 40, scope: !1277, atomGroup: 45, atomRank: 1)
!1562 = !DILocation(line: 608, column: 17, scope: !1277)
!1563 = !DILocation(line: 611, column: 19, scope: !1564)
!1564 = distinct !DILexicalBlock(scope: !1248, file: !122, line: 611, column: 13)
!1565 = !DILocation(line: 611, column: 13, scope: !1564, atomGroup: 46, atomRank: 2)
!1566 = !DILocation(line: 611, column: 13, scope: !1564, atomGroup: 46, atomRank: 1)
!1567 = !DILocation(line: 614, column: 83, scope: !1248)
!1568 = !DILocation(line: 614, column: 75, scope: !1248, atomGroup: 48, atomRank: 2)
!1569 = distinct !{!1569, !1380, !1570}
!1570 = !DILocation(line: 615, column: 5, scope: !1218)
!1571 = !DILocation(line: 616, column: 18, scope: !1281, atomGroup: 49, atomRank: 2)
!1572 = !DILocation(line: 616, column: 18, scope: !1281, atomGroup: 49, atomRank: 1)
!1573 = !DILocation(line: 619, column: 14, scope: !1574, atomGroup: 50, atomRank: 2)
!1574 = distinct !DILexicalBlock(scope: !1280, file: !122, line: 619, column: 13)
!1575 = !DILocation(line: 619, column: 13, scope: !1574, atomGroup: 50, atomRank: 1)
!1576 = !DILocation(line: 620, column: 13, scope: !1577)
!1577 = distinct !DILexicalBlock(scope: !1574, file: !122, line: 619, column: 22)
!1578 = !DILocation(line: 621, column: 9, scope: !1577)
!1579 = !DILocation(line: 623, column: 41, scope: !1280)
!1580 = !DILocation(line: 623, column: 31, scope: !1280)
!1581 = !DILocation(line: 0, scope: !1397, inlinedAt: !1582)
!1582 = distinct !DILocation(line: 623, column: 9, scope: !1280)
!1583 = !DILocation(line: 33, column: 38, scope: !1397, inlinedAt: !1582)
!1584 = !DILocation(line: 33, column: 69, scope: !1397, inlinedAt: !1582)
!1585 = !DILocation(line: 33, column: 15, scope: !1397, inlinedAt: !1582, atomGroup: 1, atomRank: 2)
!1586 = !DILocation(line: 34, column: 5, scope: !1397, inlinedAt: !1582)
!1587 = !DILocation(line: 625, column: 42, scope: !1280)
!1588 = !DILocation(line: 625, column: 32, scope: !1280)
!1589 = !DILocation(line: 625, column: 15, scope: !1280, atomGroup: 51, atomRank: 3)
!1590 = !DILocation(line: 625, column: 15, scope: !1280, atomGroup: 51, atomRank: 2)
!1591 = !DILocation(line: 0, scope: !1280)
!1592 = !DILocation(line: 626, column: 24, scope: !1280)
!1593 = !DILocation(line: 626, column: 18, scope: !1280)
!1594 = !DILocation(line: 626, column: 41, scope: !1280)
!1595 = !DILocation(line: 626, column: 30, scope: !1280)
!1596 = !DILocation(line: 626, column: 9, scope: !1280)
!1597 = !DILocation(line: 627, column: 24, scope: !1280)
!1598 = !DILocation(line: 627, column: 18, scope: !1280)
!1599 = !DILocation(line: 627, column: 41, scope: !1280)
!1600 = !DILocation(line: 627, column: 30, scope: !1280)
!1601 = !DILocation(line: 627, column: 9, scope: !1280)
!1602 = !DILocation(line: 628, column: 25, scope: !1280)
!1603 = !DILocation(line: 628, column: 19, scope: !1280)
!1604 = !DILocation(line: 628, column: 42, scope: !1280)
!1605 = !DILocation(line: 628, column: 31, scope: !1280)
!1606 = !DILocation(line: 628, column: 9, scope: !1280)
!1607 = !DILocation(line: 629, column: 25, scope: !1280)
!1608 = !DILocation(line: 629, column: 19, scope: !1280)
!1609 = !DILocation(line: 629, column: 42, scope: !1280)
!1610 = !DILocation(line: 629, column: 31, scope: !1280)
!1611 = !DILocation(line: 629, column: 9, scope: !1280)
!1612 = !DILocation(line: 630, column: 35, scope: !1280)
!1613 = !DILocation(line: 630, column: 29, scope: !1280)
!1614 = !DILocation(line: 630, column: 9, scope: !1280)
!1615 = !DILocation(line: 631, column: 25, scope: !1280)
!1616 = !DILocation(line: 631, column: 19, scope: !1280)
!1617 = !DILocation(line: 631, column: 9, scope: !1280)
!1618 = !DILocation(line: 632, column: 25, scope: !1280)
!1619 = !DILocation(line: 632, column: 19, scope: !1280)
!1620 = !DILocation(line: 632, column: 9, scope: !1280)
!1621 = !DILocation(line: 633, column: 34, scope: !1280)
!1622 = !DILocation(line: 633, column: 28, scope: !1280)
!1623 = !DILocation(line: 633, column: 9, scope: !1280)
!1624 = !DILocation(line: 634, column: 32, scope: !1280)
!1625 = !DILocation(line: 634, column: 26, scope: !1280)
!1626 = !DILocation(line: 634, column: 9, scope: !1280)
!1627 = !DILocation(line: 635, column: 13, scope: !1628, atomGroup: 52, atomRank: 1)
!1628 = distinct !DILexicalBlock(scope: !1280, file: !122, line: 635, column: 13)
!1629 = !DILocation(line: 636, column: 13, scope: !1630)
!1630 = distinct !DILexicalBlock(scope: !1628, file: !122, line: 635, column: 22)
!1631 = !DILocation(line: 637, column: 9, scope: !1630)
!1632 = !DILocation(line: 0, scope: !1397, inlinedAt: !1633)
!1633 = distinct !DILocation(line: 640, column: 5, scope: !1218)
!1634 = !DILocation(line: 33, column: 38, scope: !1397, inlinedAt: !1633)
!1635 = !DILocation(line: 33, column: 69, scope: !1397, inlinedAt: !1633)
!1636 = !DILocation(line: 33, column: 15, scope: !1397, inlinedAt: !1633, atomGroup: 1, atomRank: 2)
!1637 = !DILocation(line: 34, column: 5, scope: !1397, inlinedAt: !1633)
!1638 = !DILocation(line: 642, column: 1, scope: !1218)
!1639 = !DILocation(line: 642, column: 1, scope: !1218, atomGroup: 53, atomRank: 1)
!1640 = !DISubprogram(name: "Mtx_InverseRT", scope: !122, file: !122, line: 47, type: !1641, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1641 = !DISubroutineType(types: !1642)
!1642 = !{null, !322, !322}
!1643 = !DISubprogram(name: "Vec4_Copy", scope: !122, file: !122, line: 38, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1644 = !DISubprogram(name: "Vu1Pkt_CallProg0", scope: !122, file: !122, line: 52, type: !1645, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1645 = !DISubroutineType(types: !1646)
!1646 = !{!1647, !1648}
!1647 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1250, size: 64)
!1648 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!1649 = !DISubprogram(name: "BtlObj_GetSubState", scope: !122, file: !122, line: 59, type: !1650, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1650 = !DISubroutineType(types: !1651)
!1651 = !{!9, !125}
!1652 = !DISubprogram(name: "Mtx_Copy", scope: !122, file: !122, line: 45, type: !1641, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1653 = !DISubprogram(name: "Vu0Screen_StoreMtx", scope: !122, file: !122, line: 50, type: !700, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1654 = !DISubprogram(name: "Vu0Clip_StoreMtx", scope: !122, file: !122, line: 51, type: !700, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1655 = !DISubprogram(name: "Vu1Pkt_CallProg1", scope: !122, file: !122, line: 54, type: !1656, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1656 = !DISubroutineType(types: !1657)
!1657 = !{!1647, !327}
!1658 = !DISubprogram(name: "Mtx_Mul", scope: !122, file: !122, line: 46, type: !1659, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1659 = !DISubroutineType(types: !1660)
!1660 = !{null, !322, !322, !322}
!1661 = !DISubprogram(name: "Vu1Pkt_CallProg2", scope: !122, file: !122, line: 56, type: !1656, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1662 = !DISubprogram(name: "ObjGs_AddFrameMaskOpaque", scope: !122, file: !122, line: 65, type: !1663, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1663 = !DISubroutineType(types: !1664)
!1664 = !{null, !77}
!1665 = !DISubprogram(name: "ObjGs_AddFrameMaskBlend", scope: !122, file: !122, line: 66, type: !1663, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1666 = distinct !DISubprogram(name: "ObjDraw_SetLight", scope: !122, file: !122, line: 646, type: !1667, scopeLine: 646, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1669, keyInstructions: true)
!1667 = !DISubroutineType(types: !1668)
!1668 = !{!77, !125, !239}
!1669 = !{!1670, !1671, !1672, !1673, !1674, !1675, !1676, !1677, !1678, !1685, !1686, !1687, !1691, !1692}
!1670 = !DILocalVariable(name: "obj", arg: 1, scope: !1666, file: !122, line: 646, type: !125)
!1671 = !DILocalVariable(name: "view", arg: 2, scope: !1666, file: !122, line: 646, type: !239)
!1672 = !DILocalVariable(name: "d", scope: !1666, file: !122, line: 647, type: !23)
!1673 = !DILocalVariable(name: "l", scope: !1666, file: !122, line: 648, type: !23)
!1674 = !DILocalVariable(name: "inv", scope: !1666, file: !122, line: 649, type: !248)
!1675 = !DILocalVariable(name: "f", scope: !1666, file: !122, line: 650, type: !34)
!1676 = !DILocalVariable(name: "mask", scope: !1666, file: !122, line: 651, type: !77)
!1677 = !DILocalVariable(name: "flags", scope: !1666, file: !122, line: 652, type: !9)
!1678 = !DILocalVariable(name: "k", scope: !1679, file: !122, line: 680, type: !34)
!1679 = distinct !DILexicalBlock(scope: !1680, file: !122, line: 679, column: 16)
!1680 = distinct !DILexicalBlock(scope: !1681, file: !122, line: 673, column: 13)
!1681 = distinct !DILexicalBlock(scope: !1682, file: !122, line: 672, column: 34)
!1682 = distinct !DILexicalBlock(scope: !1683, file: !122, line: 672, column: 16)
!1683 = distinct !DILexicalBlock(scope: !1684, file: !122, line: 664, column: 16)
!1684 = distinct !DILexicalBlock(scope: !1666, file: !122, line: 659, column: 9)
!1685 = !DILocalVariable(name: "node", scope: !1679, file: !122, line: 681, type: !266)
!1686 = !DILocalVariable(name: "dst", scope: !1679, file: !122, line: 682, type: !71)
!1687 = !DILocalVariable(name: "node", scope: !1688, file: !122, line: 715, type: !266)
!1688 = distinct !DILexicalBlock(scope: !1689, file: !122, line: 714, column: 33)
!1689 = distinct !DILexicalBlock(scope: !1690, file: !122, line: 714, column: 16)
!1690 = distinct !DILexicalBlock(scope: !1682, file: !122, line: 705, column: 16)
!1691 = !DILocalVariable(name: "dst", scope: !1688, file: !122, line: 716, type: !71)
!1692 = !DILocalVariable(name: "k", scope: !1688, file: !122, line: 717, type: !34)
!1693 = distinct !DIAssignID()
!1694 = distinct !DIAssignID()
!1695 = distinct !DIAssignID()
!1696 = distinct !DIAssignID()
!1697 = distinct !DIAssignID()
!1698 = distinct !DIAssignID()
!1699 = distinct !DIAssignID()
!1700 = distinct !DIAssignID()
!1701 = distinct !DIAssignID()
!1702 = distinct !DIAssignID()
!1703 = distinct !DIAssignID()
!1704 = distinct !DIAssignID()
!1705 = distinct !DIAssignID()
!1706 = distinct !DIAssignID()
!1707 = distinct !DIAssignID()
!1708 = distinct !DIAssignID()
!1709 = distinct !DIAssignID()
!1710 = !DILocation(line: 0, scope: !1666)
!1711 = distinct !DIAssignID()
!1712 = distinct !DIAssignID()
!1713 = distinct !DIAssignID()
!1714 = !DILocation(line: 647, column: 5, scope: !1666)
!1715 = !DILocation(line: 648, column: 5, scope: !1666)
!1716 = !DILocation(line: 649, column: 5, scope: !1666)
!1717 = !DILocation(line: 650, column: 5, scope: !1666)
!1718 = !DILocation(line: 655, column: 53, scope: !1719)
!1719 = distinct !DILexicalBlock(scope: !1666, file: !122, line: 655, column: 9)
!1720 = !DILocation(line: 655, column: 69, scope: !1719)
!1721 = !DILocation(line: 655, column: 77, scope: !1719, atomGroup: 2, atomRank: 1)
!1722 = !DILocation(line: 658, column: 19, scope: !1666, atomGroup: 5, atomRank: 2)
!1723 = !DILocation(line: 659, column: 15, scope: !1684)
!1724 = !DILocation(line: 659, column: 15, scope: !1684, atomGroup: 6, atomRank: 2)
!1725 = !DILocation(line: 659, column: 15, scope: !1684, atomGroup: 6, atomRank: 1)
!1726 = !DILocation(line: 660, column: 35, scope: !1727)
!1727 = distinct !DILexicalBlock(scope: !1684, file: !122, line: 659, column: 26)
!1728 = !DILocation(line: 660, column: 9, scope: !1727)
!1729 = !DILocalVariable(name: "pkt", scope: !1730, file: !122, line: 879, type: !1736)
!1730 = distinct !DISubprogram(name: "ObjGs_AddFrame1", scope: !122, file: !122, line: 878, type: !1731, scopeLine: 878, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1733, keyInstructions: true)
!1731 = !DISubroutineType(types: !1732)
!1732 = !{null, !77, !9}
!1733 = !{!1734, !1735, !1729}
!1734 = !DILocalVariable(name: "fbmsk", arg: 1, scope: !1730, file: !122, line: 878, type: !77)
!1735 = !DILocalVariable(name: "unused", arg: 2, scope: !1730, file: !122, line: 878, type: !9)
!1736 = !DICompositeType(tag: DW_TAG_array_type, baseType: !77, size: 768, elements: !131)
!1737 = !DILocation(line: 0, scope: !1730, inlinedAt: !1738)
!1738 = distinct !DILocation(line: 661, column: 9, scope: !1727)
!1739 = !DILocation(line: 879, column: 5, scope: !1730, inlinedAt: !1738)
!1740 = !DILocation(line: 879, column: 19, scope: !1730, inlinedAt: !1738, atomGroup: 1, atomRank: 1)
!1741 = distinct !DIAssignID()
!1742 = !DILocation(line: 879, column: 19, scope: !1730, inlinedAt: !1738)
!1743 = distinct !DIAssignID()
!1744 = distinct !DIAssignID()
!1745 = distinct !DIAssignID()
!1746 = distinct !DIAssignID()
!1747 = distinct !DIAssignID()
!1748 = distinct !DIAssignID()
!1749 = distinct !DIAssignID()
!1750 = !DILocation(line: 882, column: 22, scope: !1730, inlinedAt: !1738)
!1751 = !DILocation(line: 882, column: 28, scope: !1730, inlinedAt: !1738)
!1752 = !DILocation(line: 882, column: 16, scope: !1730, inlinedAt: !1738)
!1753 = !DILocation(line: 882, column: 48, scope: !1730, inlinedAt: !1738)
!1754 = distinct !DIAssignID()
!1755 = distinct !DIAssignID()
!1756 = distinct !DIAssignID()
!1757 = distinct !DIAssignID()
!1758 = distinct !DIAssignID()
!1759 = distinct !DIAssignID()
!1760 = distinct !DIAssignID()
!1761 = distinct !DIAssignID()
!1762 = distinct !DIAssignID()
!1763 = distinct !DIAssignID()
!1764 = distinct !DIAssignID()
!1765 = distinct !DIAssignID()
!1766 = distinct !DIAssignID()
!1767 = distinct !DIAssignID()
!1768 = distinct !DIAssignID()
!1769 = distinct !DIAssignID()
!1770 = !DILocation(line: 888, column: 5, scope: !1730, inlinedAt: !1738)
!1771 = !DILocation(line: 889, column: 1, scope: !1730, inlinedAt: !1738)
!1772 = !DILocalVariable(name: "pkt", scope: !1773, file: !122, line: 893, type: !1779)
!1773 = distinct !DISubprogram(name: "ObjGs_AddFrame2Alpha", scope: !122, file: !122, line: 892, type: !1774, scopeLine: 892, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1776, keyInstructions: true)
!1774 = !DISubroutineType(types: !1775)
!1775 = !{null, !77, !48}
!1776 = !{!1777, !1778, !1772}
!1777 = !DILocalVariable(name: "fbmsk", arg: 1, scope: !1773, file: !122, line: 892, type: !77)
!1778 = !DILocalVariable(name: "alpha", arg: 2, scope: !1773, file: !122, line: 892, type: !48)
!1779 = !DICompositeType(tag: DW_TAG_array_type, baseType: !77, size: 512, elements: !57)
!1780 = !DILocation(line: 0, scope: !1773, inlinedAt: !1781)
!1781 = distinct !DILocation(line: 662, column: 9, scope: !1727)
!1782 = !DILocation(line: 893, column: 5, scope: !1773, inlinedAt: !1781)
!1783 = !DILocation(line: 893, column: 19, scope: !1773, inlinedAt: !1781, atomGroup: 1, atomRank: 1)
!1784 = distinct !DIAssignID()
!1785 = !DILocation(line: 893, column: 19, scope: !1773, inlinedAt: !1781)
!1786 = distinct !DIAssignID()
!1787 = distinct !DIAssignID()
!1788 = distinct !DIAssignID()
!1789 = distinct !DIAssignID()
!1790 = distinct !DIAssignID()
!1791 = distinct !DIAssignID()
!1792 = distinct !DIAssignID()
!1793 = distinct !DIAssignID()
!1794 = distinct !DIAssignID()
!1795 = distinct !DIAssignID()
!1796 = distinct !DIAssignID()
!1797 = !DILocation(line: 897, column: 22, scope: !1773, inlinedAt: !1781)
!1798 = !DILocation(line: 897, column: 28, scope: !1773, inlinedAt: !1781)
!1799 = !DILocation(line: 897, column: 16, scope: !1773, inlinedAt: !1781)
!1800 = !DILocation(line: 897, column: 48, scope: !1773, inlinedAt: !1781)
!1801 = distinct !DIAssignID()
!1802 = distinct !DIAssignID()
!1803 = distinct !DIAssignID()
!1804 = distinct !DIAssignID()
!1805 = distinct !DIAssignID()
!1806 = !DILocation(line: 902, column: 5, scope: !1773, inlinedAt: !1781)
!1807 = !DILocation(line: 903, column: 1, scope: !1773, inlinedAt: !1781)
!1808 = !DILocalVariable(name: "pkt", scope: !1809, file: !122, line: 954, type: !1779)
!1809 = distinct !DISubprogram(name: "ObjGs_AddZbufBoth", scope: !122, file: !122, line: 953, type: !1810, scopeLine: 953, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1812, keyInstructions: true)
!1810 = !DISubroutineType(types: !1811)
!1811 = !{null, !9, !9}
!1812 = !{!1813, !1814, !1808}
!1813 = !DILocalVariable(name: "zbp", arg: 1, scope: !1809, file: !122, line: 953, type: !9)
!1814 = !DILocalVariable(name: "zmsk", arg: 2, scope: !1809, file: !122, line: 953, type: !9)
!1815 = !DILocation(line: 0, scope: !1809, inlinedAt: !1816)
!1816 = distinct !DILocation(line: 663, column: 9, scope: !1727)
!1817 = !DILocation(line: 954, column: 5, scope: !1809, inlinedAt: !1816)
!1818 = !DILocation(line: 954, column: 19, scope: !1809, inlinedAt: !1816, atomGroup: 1, atomRank: 1)
!1819 = distinct !DIAssignID()
!1820 = !DILocation(line: 954, column: 19, scope: !1809, inlinedAt: !1816)
!1821 = distinct !DIAssignID()
!1822 = distinct !DIAssignID()
!1823 = distinct !DIAssignID()
!1824 = distinct !DIAssignID()
!1825 = distinct !DIAssignID()
!1826 = distinct !DIAssignID()
!1827 = distinct !DIAssignID()
!1828 = distinct !DIAssignID()
!1829 = distinct !DIAssignID()
!1830 = distinct !DIAssignID()
!1831 = distinct !DIAssignID()
!1832 = distinct !DIAssignID()
!1833 = distinct !DIAssignID()
!1834 = distinct !DIAssignID()
!1835 = distinct !DIAssignID()
!1836 = !DILocation(line: 961, column: 5, scope: !1809, inlinedAt: !1816)
!1837 = !DILocation(line: 962, column: 1, scope: !1809, inlinedAt: !1816)
!1838 = !DILocation(line: 664, column: 5, scope: !1727)
!1839 = !DILocation(line: 664, column: 22, scope: !1683)
!1840 = !DILocation(line: 664, column: 22, scope: !1683, atomGroup: 7, atomRank: 2)
!1841 = !DILocation(line: 664, column: 22, scope: !1683, atomGroup: 7, atomRank: 1)
!1842 = !DILocation(line: 665, column: 28, scope: !1843)
!1843 = distinct !DILexicalBlock(scope: !1683, file: !122, line: 664, column: 33)
!1844 = !DILocation(line: 665, column: 28, scope: !1843, atomGroup: 8, atomRank: 2)
!1845 = !DILocation(line: 665, column: 15, scope: !1843)
!1846 = !DILocation(line: 665, column: 26, scope: !1843, atomGroup: 8, atomRank: 1)
!1847 = !DILocation(line: 666, column: 28, scope: !1843)
!1848 = !DILocation(line: 666, column: 28, scope: !1843, atomGroup: 9, atomRank: 2)
!1849 = !DILocation(line: 666, column: 24, scope: !1843)
!1850 = !DILocation(line: 666, column: 26, scope: !1843, atomGroup: 9, atomRank: 1)
!1851 = !DILocation(line: 667, column: 28, scope: !1843)
!1852 = !DILocation(line: 667, column: 28, scope: !1843, atomGroup: 10, atomRank: 2)
!1853 = !DILocation(line: 667, column: 24, scope: !1843)
!1854 = !DILocation(line: 667, column: 26, scope: !1843, atomGroup: 10, atomRank: 1)
!1855 = !DILocation(line: 668, column: 24, scope: !1843)
!1856 = !DILocation(line: 668, column: 26, scope: !1843, atomGroup: 11, atomRank: 1)
!1857 = !DILocation(line: 0, scope: !1730, inlinedAt: !1858)
!1858 = distinct !DILocation(line: 669, column: 9, scope: !1843)
!1859 = !DILocation(line: 879, column: 5, scope: !1730, inlinedAt: !1858)
!1860 = !DILocation(line: 879, column: 19, scope: !1730, inlinedAt: !1858, atomGroup: 1, atomRank: 1)
!1861 = distinct !DIAssignID()
!1862 = !DILocation(line: 879, column: 19, scope: !1730, inlinedAt: !1858)
!1863 = distinct !DIAssignID()
!1864 = distinct !DIAssignID()
!1865 = distinct !DIAssignID()
!1866 = distinct !DIAssignID()
!1867 = distinct !DIAssignID()
!1868 = distinct !DIAssignID()
!1869 = distinct !DIAssignID()
!1870 = !DILocation(line: 882, column: 22, scope: !1730, inlinedAt: !1858)
!1871 = !DILocation(line: 882, column: 28, scope: !1730, inlinedAt: !1858)
!1872 = !DILocation(line: 882, column: 16, scope: !1730, inlinedAt: !1858)
!1873 = !DILocation(line: 882, column: 48, scope: !1730, inlinedAt: !1858)
!1874 = distinct !DIAssignID()
!1875 = distinct !DIAssignID()
!1876 = distinct !DIAssignID()
!1877 = distinct !DIAssignID()
!1878 = distinct !DIAssignID()
!1879 = distinct !DIAssignID()
!1880 = distinct !DIAssignID()
!1881 = distinct !DIAssignID()
!1882 = distinct !DIAssignID()
!1883 = distinct !DIAssignID()
!1884 = distinct !DIAssignID()
!1885 = distinct !DIAssignID()
!1886 = distinct !DIAssignID()
!1887 = distinct !DIAssignID()
!1888 = distinct !DIAssignID()
!1889 = distinct !DIAssignID()
!1890 = !DILocation(line: 888, column: 5, scope: !1730, inlinedAt: !1858)
!1891 = !DILocation(line: 889, column: 1, scope: !1730, inlinedAt: !1858)
!1892 = !DILocation(line: 0, scope: !1773, inlinedAt: !1893)
!1893 = distinct !DILocation(line: 670, column: 9, scope: !1843)
!1894 = !DILocation(line: 893, column: 5, scope: !1773, inlinedAt: !1893)
!1895 = !DILocation(line: 893, column: 19, scope: !1773, inlinedAt: !1893, atomGroup: 1, atomRank: 1)
!1896 = distinct !DIAssignID()
!1897 = !DILocation(line: 893, column: 19, scope: !1773, inlinedAt: !1893)
!1898 = distinct !DIAssignID()
!1899 = distinct !DIAssignID()
!1900 = distinct !DIAssignID()
!1901 = distinct !DIAssignID()
!1902 = distinct !DIAssignID()
!1903 = distinct !DIAssignID()
!1904 = distinct !DIAssignID()
!1905 = distinct !DIAssignID()
!1906 = distinct !DIAssignID()
!1907 = distinct !DIAssignID()
!1908 = distinct !DIAssignID()
!1909 = !DILocation(line: 897, column: 22, scope: !1773, inlinedAt: !1893)
!1910 = !DILocation(line: 897, column: 28, scope: !1773, inlinedAt: !1893)
!1911 = !DILocation(line: 897, column: 16, scope: !1773, inlinedAt: !1893)
!1912 = !DILocation(line: 897, column: 48, scope: !1773, inlinedAt: !1893)
!1913 = distinct !DIAssignID()
!1914 = distinct !DIAssignID()
!1915 = distinct !DIAssignID()
!1916 = distinct !DIAssignID()
!1917 = distinct !DIAssignID()
!1918 = !DILocation(line: 902, column: 5, scope: !1773, inlinedAt: !1893)
!1919 = !DILocation(line: 903, column: 1, scope: !1773, inlinedAt: !1893)
!1920 = !DILocation(line: 0, scope: !1809, inlinedAt: !1921)
!1921 = distinct !DILocation(line: 671, column: 9, scope: !1843)
!1922 = !DILocation(line: 954, column: 5, scope: !1809, inlinedAt: !1921)
!1923 = !DILocation(line: 954, column: 19, scope: !1809, inlinedAt: !1921, atomGroup: 1, atomRank: 1)
!1924 = distinct !DIAssignID()
!1925 = !DILocation(line: 954, column: 19, scope: !1809, inlinedAt: !1921)
!1926 = distinct !DIAssignID()
!1927 = distinct !DIAssignID()
!1928 = distinct !DIAssignID()
!1929 = distinct !DIAssignID()
!1930 = distinct !DIAssignID()
!1931 = distinct !DIAssignID()
!1932 = distinct !DIAssignID()
!1933 = distinct !DIAssignID()
!1934 = distinct !DIAssignID()
!1935 = distinct !DIAssignID()
!1936 = distinct !DIAssignID()
!1937 = distinct !DIAssignID()
!1938 = distinct !DIAssignID()
!1939 = distinct !DIAssignID()
!1940 = distinct !DIAssignID()
!1941 = !DILocation(line: 961, column: 5, scope: !1809, inlinedAt: !1921)
!1942 = !DILocation(line: 962, column: 1, scope: !1809, inlinedAt: !1921)
!1943 = !DILocation(line: 672, column: 5, scope: !1843)
!1944 = !DILocation(line: 672, column: 22, scope: !1682)
!1945 = !DILocation(line: 672, column: 22, scope: !1682, atomGroup: 12, atomRank: 2)
!1946 = !DILocation(line: 672, column: 22, scope: !1682, atomGroup: 12, atomRank: 1)
!1947 = !DILocation(line: 673, column: 22, scope: !1680)
!1948 = !DILocation(line: 673, column: 29, scope: !1680)
!1949 = !DILocation(line: 673, column: 35, scope: !1680)
!1950 = !DILocation(line: 673, column: 35, scope: !1680, atomGroup: 13, atomRank: 2)
!1951 = !DILocation(line: 673, column: 35, scope: !1680, atomGroup: 13, atomRank: 1)
!1952 = !DILocation(line: 674, column: 32, scope: !1953)
!1953 = distinct !DILexicalBlock(scope: !1680, file: !122, line: 673, column: 48)
!1954 = !DILocation(line: 674, column: 32, scope: !1953, atomGroup: 14, atomRank: 2)
!1955 = !DILocation(line: 674, column: 19, scope: !1953)
!1956 = !DILocation(line: 674, column: 30, scope: !1953, atomGroup: 14, atomRank: 1)
!1957 = !DILocation(line: 675, column: 32, scope: !1953)
!1958 = !DILocation(line: 675, column: 32, scope: !1953, atomGroup: 15, atomRank: 2)
!1959 = !DILocation(line: 675, column: 28, scope: !1953)
!1960 = !DILocation(line: 675, column: 30, scope: !1953, atomGroup: 15, atomRank: 1)
!1961 = !DILocation(line: 676, column: 32, scope: !1953)
!1962 = !DILocation(line: 676, column: 32, scope: !1953, atomGroup: 16, atomRank: 2)
!1963 = !DILocation(line: 676, column: 28, scope: !1953)
!1964 = !DILocation(line: 676, column: 30, scope: !1953, atomGroup: 16, atomRank: 1)
!1965 = !DILocation(line: 677, column: 28, scope: !1953)
!1966 = !DILocation(line: 677, column: 30, scope: !1953, atomGroup: 17, atomRank: 1)
!1967 = !DILocation(line: 0, scope: !1730, inlinedAt: !1968)
!1968 = distinct !DILocation(line: 678, column: 13, scope: !1953)
!1969 = !DILocation(line: 879, column: 5, scope: !1730, inlinedAt: !1968)
!1970 = !DILocation(line: 879, column: 19, scope: !1730, inlinedAt: !1968, atomGroup: 1, atomRank: 1)
!1971 = distinct !DIAssignID()
!1972 = !DILocation(line: 879, column: 19, scope: !1730, inlinedAt: !1968)
!1973 = distinct !DIAssignID()
!1974 = distinct !DIAssignID()
!1975 = distinct !DIAssignID()
!1976 = distinct !DIAssignID()
!1977 = distinct !DIAssignID()
!1978 = distinct !DIAssignID()
!1979 = distinct !DIAssignID()
!1980 = !DILocation(line: 882, column: 22, scope: !1730, inlinedAt: !1968)
!1981 = !DILocation(line: 882, column: 28, scope: !1730, inlinedAt: !1968)
!1982 = !DILocation(line: 882, column: 16, scope: !1730, inlinedAt: !1968)
!1983 = !DILocation(line: 882, column: 48, scope: !1730, inlinedAt: !1968)
!1984 = distinct !DIAssignID()
!1985 = distinct !DIAssignID()
!1986 = distinct !DIAssignID()
!1987 = distinct !DIAssignID()
!1988 = distinct !DIAssignID()
!1989 = distinct !DIAssignID()
!1990 = distinct !DIAssignID()
!1991 = distinct !DIAssignID()
!1992 = distinct !DIAssignID()
!1993 = distinct !DIAssignID()
!1994 = distinct !DIAssignID()
!1995 = distinct !DIAssignID()
!1996 = distinct !DIAssignID()
!1997 = distinct !DIAssignID()
!1998 = distinct !DIAssignID()
!1999 = distinct !DIAssignID()
!2000 = !DILocation(line: 888, column: 5, scope: !1730, inlinedAt: !1968)
!2001 = !DILocation(line: 889, column: 1, scope: !1730, inlinedAt: !1968)
!2002 = !DILocation(line: 679, column: 9, scope: !1953)
!2003 = !DILocation(line: 0, scope: !1679)
!2004 = !DILocation(line: 681, column: 49, scope: !1679, atomGroup: 19, atomRank: 3)
!2005 = !DILocation(line: 681, column: 49, scope: !1679, atomGroup: 19, atomRank: 2)
!2006 = !DILocation(line: 684, column: 34, scope: !1679)
!2007 = !DILocation(line: 684, column: 47, scope: !1679)
!2008 = !DILocation(line: 684, column: 33, scope: !1679)
!2009 = !DILocation(line: 684, column: 13, scope: !1679)
!2010 = !DILocation(line: 685, column: 26, scope: !1679, atomGroup: 20, atomRank: 3)
!2011 = !DILocation(line: 686, column: 50, scope: !1679)
!2012 = !DILocation(line: 686, column: 84, scope: !1679)
!2013 = !DILocation(line: 686, column: 60, scope: !1679)
!2014 = !DILocation(line: 686, column: 13, scope: !1679)
!2015 = !DILocation(line: 687, column: 13, scope: !1679)
!2016 = !DILocation(line: 688, column: 20, scope: !1679)
!2017 = !DILocation(line: 688, column: 33, scope: !1679)
!2018 = !DILocation(line: 688, column: 53, scope: !1679)
!2019 = !DILocation(line: 688, column: 17, scope: !1679)
!2020 = !DILocation(line: 688, column: 17, scope: !1679, atomGroup: 21, atomRank: 2)
!2021 = !DILocation(line: 688, column: 17, scope: !1679, atomGroup: 21, atomRank: 1)
!2022 = distinct !DIAssignID()
!2023 = !DILocation(line: 689, column: 19, scope: !1679)
!2024 = !DILocation(line: 689, column: 19, scope: !1679, atomGroup: 22, atomRank: 2)
!2025 = !DILocation(line: 689, column: 15, scope: !1679)
!2026 = !DILocation(line: 689, column: 17, scope: !1679, atomGroup: 22, atomRank: 1)
!2027 = distinct !DIAssignID()
!2028 = !DILocation(line: 690, column: 20, scope: !1679)
!2029 = !DILocation(line: 690, column: 53, scope: !1679)
!2030 = !DILocation(line: 690, column: 15, scope: !1679)
!2031 = !DILocation(line: 690, column: 17, scope: !1679)
!2032 = !DILocation(line: 690, column: 17, scope: !1679, atomGroup: 23, atomRank: 2)
!2033 = !DILocation(line: 690, column: 17, scope: !1679, atomGroup: 23, atomRank: 1)
!2034 = distinct !DIAssignID()
!2035 = !DILocation(line: 691, column: 15, scope: !1679)
!2036 = !DILocation(line: 691, column: 17, scope: !1679, atomGroup: 24, atomRank: 1)
!2037 = distinct !DIAssignID()
!2038 = !DILocation(line: 692, column: 13, scope: !1679)
!2039 = !DILocation(line: 693, column: 13, scope: !1679)
!2040 = !DILocation(line: 694, column: 13, scope: !1679)
!2041 = !DILocation(line: 695, column: 17, scope: !1679)
!2042 = !DILocation(line: 695, column: 17, scope: !1679, atomGroup: 25, atomRank: 2)
!2043 = !DILocation(line: 695, column: 17, scope: !1679, atomGroup: 25, atomRank: 1)
!2044 = distinct !DIAssignID()
!2045 = !DILocation(line: 696, column: 15, scope: !1679)
!2046 = !DILocation(line: 696, column: 17, scope: !1679)
!2047 = !DILocation(line: 696, column: 17, scope: !1679, atomGroup: 26, atomRank: 2)
!2048 = !DILocation(line: 696, column: 17, scope: !1679, atomGroup: 26, atomRank: 1)
!2049 = distinct !DIAssignID()
!2050 = !DILocation(line: 697, column: 15, scope: !1679)
!2051 = !DILocation(line: 697, column: 17, scope: !1679)
!2052 = !DILocation(line: 697, column: 17, scope: !1679, atomGroup: 27, atomRank: 2)
!2053 = !DILocation(line: 697, column: 17, scope: !1679, atomGroup: 27, atomRank: 1)
!2054 = distinct !DIAssignID()
!2055 = !DILocation(line: 698, column: 15, scope: !1679)
!2056 = !DILocation(line: 698, column: 17, scope: !1679, atomGroup: 28, atomRank: 1)
!2057 = distinct !DIAssignID()
!2058 = !DILocation(line: 699, column: 13, scope: !1679)
!2059 = !DILocation(line: 700, column: 13, scope: !1679)
!2060 = !DILocation(line: 0, scope: !1730, inlinedAt: !2061)
!2061 = distinct !DILocation(line: 701, column: 13, scope: !1679)
!2062 = !DILocation(line: 879, column: 5, scope: !1730, inlinedAt: !2061)
!2063 = !DILocation(line: 879, column: 19, scope: !1730, inlinedAt: !2061, atomGroup: 1, atomRank: 1)
!2064 = distinct !DIAssignID()
!2065 = !DILocation(line: 879, column: 19, scope: !1730, inlinedAt: !2061)
!2066 = distinct !DIAssignID()
!2067 = distinct !DIAssignID()
!2068 = distinct !DIAssignID()
!2069 = distinct !DIAssignID()
!2070 = distinct !DIAssignID()
!2071 = distinct !DIAssignID()
!2072 = distinct !DIAssignID()
!2073 = !DILocation(line: 882, column: 22, scope: !1730, inlinedAt: !2061)
!2074 = !DILocation(line: 882, column: 28, scope: !1730, inlinedAt: !2061)
!2075 = !DILocation(line: 882, column: 16, scope: !1730, inlinedAt: !2061)
!2076 = !DILocation(line: 882, column: 48, scope: !1730, inlinedAt: !2061)
!2077 = distinct !DIAssignID()
!2078 = distinct !DIAssignID()
!2079 = distinct !DIAssignID()
!2080 = distinct !DIAssignID()
!2081 = distinct !DIAssignID()
!2082 = distinct !DIAssignID()
!2083 = distinct !DIAssignID()
!2084 = distinct !DIAssignID()
!2085 = distinct !DIAssignID()
!2086 = distinct !DIAssignID()
!2087 = distinct !DIAssignID()
!2088 = distinct !DIAssignID()
!2089 = distinct !DIAssignID()
!2090 = distinct !DIAssignID()
!2091 = distinct !DIAssignID()
!2092 = distinct !DIAssignID()
!2093 = !DILocation(line: 888, column: 5, scope: !1730, inlinedAt: !2061)
!2094 = !DILocation(line: 889, column: 1, scope: !1730, inlinedAt: !2061)
!2095 = !DILocation(line: 0, scope: !1773, inlinedAt: !2096)
!2096 = distinct !DILocation(line: 703, column: 9, scope: !1681)
!2097 = !DILocation(line: 893, column: 5, scope: !1773, inlinedAt: !2096)
!2098 = !DILocation(line: 893, column: 19, scope: !1773, inlinedAt: !2096, atomGroup: 1, atomRank: 1)
!2099 = distinct !DIAssignID()
!2100 = !DILocation(line: 893, column: 19, scope: !1773, inlinedAt: !2096)
!2101 = distinct !DIAssignID()
!2102 = distinct !DIAssignID()
!2103 = distinct !DIAssignID()
!2104 = distinct !DIAssignID()
!2105 = distinct !DIAssignID()
!2106 = distinct !DIAssignID()
!2107 = distinct !DIAssignID()
!2108 = distinct !DIAssignID()
!2109 = distinct !DIAssignID()
!2110 = distinct !DIAssignID()
!2111 = distinct !DIAssignID()
!2112 = !DILocation(line: 897, column: 22, scope: !1773, inlinedAt: !2096)
!2113 = !DILocation(line: 897, column: 28, scope: !1773, inlinedAt: !2096)
!2114 = !DILocation(line: 897, column: 16, scope: !1773, inlinedAt: !2096)
!2115 = !DILocation(line: 897, column: 48, scope: !1773, inlinedAt: !2096)
!2116 = distinct !DIAssignID()
!2117 = distinct !DIAssignID()
!2118 = distinct !DIAssignID()
!2119 = distinct !DIAssignID()
!2120 = distinct !DIAssignID()
!2121 = !DILocation(line: 902, column: 5, scope: !1773, inlinedAt: !2096)
!2122 = !DILocation(line: 903, column: 1, scope: !1773, inlinedAt: !2096)
!2123 = !DILocation(line: 0, scope: !1809, inlinedAt: !2124)
!2124 = distinct !DILocation(line: 704, column: 9, scope: !1681)
!2125 = !DILocation(line: 954, column: 5, scope: !1809, inlinedAt: !2124)
!2126 = !DILocation(line: 954, column: 19, scope: !1809, inlinedAt: !2124, atomGroup: 1, atomRank: 1)
!2127 = distinct !DIAssignID()
!2128 = !DILocation(line: 954, column: 19, scope: !1809, inlinedAt: !2124)
!2129 = distinct !DIAssignID()
!2130 = distinct !DIAssignID()
!2131 = distinct !DIAssignID()
!2132 = distinct !DIAssignID()
!2133 = distinct !DIAssignID()
!2134 = distinct !DIAssignID()
!2135 = distinct !DIAssignID()
!2136 = distinct !DIAssignID()
!2137 = distinct !DIAssignID()
!2138 = distinct !DIAssignID()
!2139 = distinct !DIAssignID()
!2140 = distinct !DIAssignID()
!2141 = distinct !DIAssignID()
!2142 = distinct !DIAssignID()
!2143 = distinct !DIAssignID()
!2144 = !DILocation(line: 961, column: 5, scope: !1809, inlinedAt: !2124)
!2145 = !DILocation(line: 962, column: 1, scope: !1809, inlinedAt: !2124)
!2146 = !DILocation(line: 705, column: 5, scope: !1681)
!2147 = !DILocation(line: 705, column: 22, scope: !1690)
!2148 = !DILocation(line: 705, column: 22, scope: !1690, atomGroup: 29, atomRank: 2)
!2149 = !DILocation(line: 705, column: 22, scope: !1690, atomGroup: 29, atomRank: 1)
!2150 = !DILocation(line: 706, column: 29, scope: !2151)
!2151 = distinct !DILexicalBlock(scope: !1690, file: !122, line: 705, column: 33)
!2152 = !DILocation(line: 706, column: 42, scope: !2151)
!2153 = !DILocation(line: 706, column: 64, scope: !2151)
!2154 = !DILocation(line: 706, column: 97, scope: !2151)
!2155 = !DILocation(line: 706, column: 62, scope: !2151, atomGroup: 30, atomRank: 2)
!2156 = !DILocation(line: 706, column: 15, scope: !2151)
!2157 = !DILocation(line: 706, column: 26, scope: !2151, atomGroup: 30, atomRank: 1)
!2158 = !DILocation(line: 707, column: 29, scope: !2151)
!2159 = !DILocation(line: 707, column: 64, scope: !2151)
!2160 = !DILocation(line: 707, column: 97, scope: !2151)
!2161 = !DILocation(line: 707, column: 62, scope: !2151, atomGroup: 31, atomRank: 2)
!2162 = !DILocation(line: 707, column: 24, scope: !2151)
!2163 = !DILocation(line: 707, column: 26, scope: !2151, atomGroup: 31, atomRank: 1)
!2164 = !DILocation(line: 708, column: 29, scope: !2151)
!2165 = !DILocation(line: 708, column: 64, scope: !2151)
!2166 = !DILocation(line: 708, column: 97, scope: !2151)
!2167 = !DILocation(line: 708, column: 62, scope: !2151, atomGroup: 32, atomRank: 2)
!2168 = !DILocation(line: 708, column: 24, scope: !2151)
!2169 = !DILocation(line: 708, column: 26, scope: !2151, atomGroup: 32, atomRank: 1)
!2170 = !DILocation(line: 709, column: 24, scope: !2151)
!2171 = !DILocation(line: 709, column: 26, scope: !2151, atomGroup: 33, atomRank: 1)
!2172 = !DILocation(line: 710, column: 9, scope: !2151)
!2173 = !DILocation(line: 0, scope: !1730, inlinedAt: !2174)
!2174 = distinct !DILocation(line: 711, column: 9, scope: !2151)
!2175 = !DILocation(line: 879, column: 5, scope: !1730, inlinedAt: !2174)
!2176 = !DILocation(line: 879, column: 19, scope: !1730, inlinedAt: !2174, atomGroup: 1, atomRank: 1)
!2177 = distinct !DIAssignID()
!2178 = !DILocation(line: 879, column: 19, scope: !1730, inlinedAt: !2174)
!2179 = distinct !DIAssignID()
!2180 = distinct !DIAssignID()
!2181 = distinct !DIAssignID()
!2182 = distinct !DIAssignID()
!2183 = distinct !DIAssignID()
!2184 = distinct !DIAssignID()
!2185 = distinct !DIAssignID()
!2186 = !DILocation(line: 882, column: 22, scope: !1730, inlinedAt: !2174)
!2187 = !DILocation(line: 882, column: 28, scope: !1730, inlinedAt: !2174)
!2188 = !DILocation(line: 882, column: 16, scope: !1730, inlinedAt: !2174)
!2189 = !DILocation(line: 882, column: 48, scope: !1730, inlinedAt: !2174)
!2190 = distinct !DIAssignID()
!2191 = distinct !DIAssignID()
!2192 = distinct !DIAssignID()
!2193 = distinct !DIAssignID()
!2194 = distinct !DIAssignID()
!2195 = distinct !DIAssignID()
!2196 = distinct !DIAssignID()
!2197 = distinct !DIAssignID()
!2198 = distinct !DIAssignID()
!2199 = distinct !DIAssignID()
!2200 = distinct !DIAssignID()
!2201 = distinct !DIAssignID()
!2202 = distinct !DIAssignID()
!2203 = distinct !DIAssignID()
!2204 = distinct !DIAssignID()
!2205 = distinct !DIAssignID()
!2206 = !DILocation(line: 888, column: 5, scope: !1730, inlinedAt: !2174)
!2207 = !DILocation(line: 889, column: 1, scope: !1730, inlinedAt: !2174)
!2208 = !DILocation(line: 0, scope: !1773, inlinedAt: !2209)
!2209 = distinct !DILocation(line: 712, column: 9, scope: !2151)
!2210 = !DILocation(line: 893, column: 5, scope: !1773, inlinedAt: !2209)
!2211 = !DILocation(line: 893, column: 19, scope: !1773, inlinedAt: !2209, atomGroup: 1, atomRank: 1)
!2212 = distinct !DIAssignID()
!2213 = !DILocation(line: 893, column: 19, scope: !1773, inlinedAt: !2209)
!2214 = distinct !DIAssignID()
!2215 = distinct !DIAssignID()
!2216 = distinct !DIAssignID()
!2217 = distinct !DIAssignID()
!2218 = distinct !DIAssignID()
!2219 = distinct !DIAssignID()
!2220 = distinct !DIAssignID()
!2221 = distinct !DIAssignID()
!2222 = distinct !DIAssignID()
!2223 = distinct !DIAssignID()
!2224 = distinct !DIAssignID()
!2225 = !DILocation(line: 897, column: 22, scope: !1773, inlinedAt: !2209)
!2226 = !DILocation(line: 897, column: 28, scope: !1773, inlinedAt: !2209)
!2227 = !DILocation(line: 897, column: 16, scope: !1773, inlinedAt: !2209)
!2228 = !DILocation(line: 897, column: 48, scope: !1773, inlinedAt: !2209)
!2229 = distinct !DIAssignID()
!2230 = distinct !DIAssignID()
!2231 = distinct !DIAssignID()
!2232 = distinct !DIAssignID()
!2233 = distinct !DIAssignID()
!2234 = !DILocation(line: 902, column: 5, scope: !1773, inlinedAt: !2209)
!2235 = !DILocation(line: 903, column: 1, scope: !1773, inlinedAt: !2209)
!2236 = !DILocation(line: 0, scope: !1809, inlinedAt: !2237)
!2237 = distinct !DILocation(line: 713, column: 9, scope: !2151)
!2238 = !DILocation(line: 954, column: 5, scope: !1809, inlinedAt: !2237)
!2239 = !DILocation(line: 954, column: 19, scope: !1809, inlinedAt: !2237, atomGroup: 1, atomRank: 1)
!2240 = distinct !DIAssignID()
!2241 = !DILocation(line: 954, column: 19, scope: !1809, inlinedAt: !2237)
!2242 = distinct !DIAssignID()
!2243 = distinct !DIAssignID()
!2244 = distinct !DIAssignID()
!2245 = distinct !DIAssignID()
!2246 = distinct !DIAssignID()
!2247 = distinct !DIAssignID()
!2248 = distinct !DIAssignID()
!2249 = distinct !DIAssignID()
!2250 = distinct !DIAssignID()
!2251 = distinct !DIAssignID()
!2252 = distinct !DIAssignID()
!2253 = distinct !DIAssignID()
!2254 = distinct !DIAssignID()
!2255 = distinct !DIAssignID()
!2256 = distinct !DIAssignID()
!2257 = !DILocation(line: 961, column: 5, scope: !1809, inlinedAt: !2237)
!2258 = !DILocation(line: 962, column: 1, scope: !1809, inlinedAt: !2237)
!2259 = !DILocation(line: 714, column: 5, scope: !2151)
!2260 = !DILocation(line: 714, column: 22, scope: !1689)
!2261 = !DILocation(line: 714, column: 22, scope: !1689, atomGroup: 34, atomRank: 2)
!2262 = !DILocation(line: 714, column: 22, scope: !1689, atomGroup: 34, atomRank: 1)
!2263 = !DILocation(line: 719, column: 14, scope: !2264)
!2264 = distinct !DILexicalBlock(scope: !1688, file: !122, line: 719, column: 13)
!2265 = !DILocation(line: 719, column: 14, scope: !2264, atomGroup: 35, atomRank: 2)
!2266 = !DILocation(line: 719, column: 13, scope: !2264, atomGroup: 35, atomRank: 1)
!2267 = !DILocation(line: 720, column: 15, scope: !2268, atomGroup: 36, atomRank: 1)
!2268 = distinct !DILexicalBlock(scope: !2264, file: !122, line: 719, column: 39)
!2269 = distinct !DIAssignID()
!2270 = !DILocation(line: 721, column: 9, scope: !2268)
!2271 = !DILocation(line: 722, column: 16, scope: !1688, atomGroup: 37, atomRank: 3)
!2272 = !DILocation(line: 722, column: 16, scope: !1688, atomGroup: 37, atomRank: 2)
!2273 = !DILocation(line: 0, scope: !1688)
!2274 = !DILocation(line: 724, column: 30, scope: !1688)
!2275 = !DILocation(line: 724, column: 43, scope: !1688)
!2276 = !DILocation(line: 724, column: 29, scope: !1688)
!2277 = !DILocation(line: 724, column: 9, scope: !1688)
!2278 = !DILocation(line: 725, column: 46, scope: !1688)
!2279 = !DILocation(line: 725, column: 80, scope: !1688)
!2280 = !DILocation(line: 725, column: 56, scope: !1688)
!2281 = !DILocation(line: 725, column: 9, scope: !1688)
!2282 = !DILocation(line: 726, column: 22, scope: !1688, atomGroup: 39, atomRank: 3)
!2283 = !DILocation(line: 727, column: 9, scope: !1688)
!2284 = !DILocation(line: 728, column: 16, scope: !1688)
!2285 = !DILocation(line: 728, column: 29, scope: !1688)
!2286 = !DILocation(line: 728, column: 49, scope: !1688)
!2287 = !DILocation(line: 728, column: 13, scope: !1688)
!2288 = !DILocation(line: 728, column: 13, scope: !1688, atomGroup: 40, atomRank: 2)
!2289 = !DILocation(line: 728, column: 13, scope: !1688, atomGroup: 40, atomRank: 1)
!2290 = distinct !DIAssignID()
!2291 = !DILocation(line: 729, column: 15, scope: !1688)
!2292 = !DILocation(line: 729, column: 15, scope: !1688, atomGroup: 41, atomRank: 2)
!2293 = !DILocation(line: 729, column: 11, scope: !1688)
!2294 = !DILocation(line: 729, column: 13, scope: !1688, atomGroup: 41, atomRank: 1)
!2295 = distinct !DIAssignID()
!2296 = !DILocation(line: 730, column: 16, scope: !1688)
!2297 = !DILocation(line: 730, column: 49, scope: !1688)
!2298 = !DILocation(line: 730, column: 11, scope: !1688)
!2299 = !DILocation(line: 730, column: 13, scope: !1688)
!2300 = !DILocation(line: 730, column: 13, scope: !1688, atomGroup: 42, atomRank: 2)
!2301 = !DILocation(line: 730, column: 13, scope: !1688, atomGroup: 42, atomRank: 1)
!2302 = distinct !DIAssignID()
!2303 = !DILocation(line: 731, column: 11, scope: !1688)
!2304 = !DILocation(line: 731, column: 13, scope: !1688, atomGroup: 43, atomRank: 1)
!2305 = distinct !DIAssignID()
!2306 = !DILocation(line: 732, column: 9, scope: !1688)
!2307 = !DILocation(line: 733, column: 28, scope: !1688)
!2308 = !DILocation(line: 733, column: 9, scope: !1688)
!2309 = !DILocation(line: 734, column: 9, scope: !1688)
!2310 = !DILocation(line: 735, column: 20, scope: !1688)
!2311 = !DILocation(line: 735, column: 18, scope: !1688)
!2312 = !DILocation(line: 735, column: 13, scope: !1688)
!2313 = !DILocation(line: 735, column: 13, scope: !1688, atomGroup: 44, atomRank: 2)
!2314 = !DILocation(line: 735, column: 13, scope: !1688, atomGroup: 44, atomRank: 1)
!2315 = distinct !DIAssignID()
!2316 = !DILocation(line: 736, column: 11, scope: !1688)
!2317 = !DILocation(line: 736, column: 13, scope: !1688)
!2318 = !DILocation(line: 736, column: 13, scope: !1688, atomGroup: 45, atomRank: 2)
!2319 = !DILocation(line: 736, column: 13, scope: !1688, atomGroup: 45, atomRank: 1)
!2320 = distinct !DIAssignID()
!2321 = !DILocation(line: 737, column: 11, scope: !1688)
!2322 = !DILocation(line: 737, column: 13, scope: !1688)
!2323 = !DILocation(line: 737, column: 13, scope: !1688, atomGroup: 46, atomRank: 2)
!2324 = !DILocation(line: 737, column: 13, scope: !1688, atomGroup: 46, atomRank: 1)
!2325 = distinct !DIAssignID()
!2326 = !DILocation(line: 738, column: 11, scope: !1688)
!2327 = !DILocation(line: 738, column: 13, scope: !1688, atomGroup: 47, atomRank: 1)
!2328 = distinct !DIAssignID()
!2329 = !DILocation(line: 739, column: 9, scope: !1688)
!2330 = !DILocation(line: 740, column: 9, scope: !1688)
!2331 = !DILocation(line: 0, scope: !1730, inlinedAt: !2332)
!2332 = distinct !DILocation(line: 741, column: 9, scope: !1688)
!2333 = !DILocation(line: 879, column: 5, scope: !1730, inlinedAt: !2332)
!2334 = !DILocation(line: 879, column: 19, scope: !1730, inlinedAt: !2332, atomGroup: 1, atomRank: 1)
!2335 = distinct !DIAssignID()
!2336 = !DILocation(line: 879, column: 19, scope: !1730, inlinedAt: !2332)
!2337 = distinct !DIAssignID()
!2338 = distinct !DIAssignID()
!2339 = distinct !DIAssignID()
!2340 = distinct !DIAssignID()
!2341 = distinct !DIAssignID()
!2342 = distinct !DIAssignID()
!2343 = distinct !DIAssignID()
!2344 = !DILocation(line: 882, column: 22, scope: !1730, inlinedAt: !2332)
!2345 = !DILocation(line: 882, column: 28, scope: !1730, inlinedAt: !2332)
!2346 = !DILocation(line: 882, column: 16, scope: !1730, inlinedAt: !2332)
!2347 = !DILocation(line: 882, column: 48, scope: !1730, inlinedAt: !2332)
!2348 = distinct !DIAssignID()
!2349 = distinct !DIAssignID()
!2350 = distinct !DIAssignID()
!2351 = distinct !DIAssignID()
!2352 = distinct !DIAssignID()
!2353 = distinct !DIAssignID()
!2354 = distinct !DIAssignID()
!2355 = distinct !DIAssignID()
!2356 = distinct !DIAssignID()
!2357 = distinct !DIAssignID()
!2358 = distinct !DIAssignID()
!2359 = distinct !DIAssignID()
!2360 = distinct !DIAssignID()
!2361 = distinct !DIAssignID()
!2362 = distinct !DIAssignID()
!2363 = distinct !DIAssignID()
!2364 = !DILocation(line: 888, column: 5, scope: !1730, inlinedAt: !2332)
!2365 = !DILocation(line: 889, column: 1, scope: !1730, inlinedAt: !2332)
!2366 = !DILocation(line: 0, scope: !1773, inlinedAt: !2367)
!2367 = distinct !DILocation(line: 742, column: 9, scope: !1688)
!2368 = !DILocation(line: 893, column: 5, scope: !1773, inlinedAt: !2367)
!2369 = !DILocation(line: 893, column: 19, scope: !1773, inlinedAt: !2367, atomGroup: 1, atomRank: 1)
!2370 = distinct !DIAssignID()
!2371 = !DILocation(line: 893, column: 19, scope: !1773, inlinedAt: !2367)
!2372 = distinct !DIAssignID()
!2373 = distinct !DIAssignID()
!2374 = distinct !DIAssignID()
!2375 = distinct !DIAssignID()
!2376 = distinct !DIAssignID()
!2377 = distinct !DIAssignID()
!2378 = distinct !DIAssignID()
!2379 = distinct !DIAssignID()
!2380 = distinct !DIAssignID()
!2381 = distinct !DIAssignID()
!2382 = distinct !DIAssignID()
!2383 = !DILocation(line: 897, column: 22, scope: !1773, inlinedAt: !2367)
!2384 = !DILocation(line: 897, column: 28, scope: !1773, inlinedAt: !2367)
!2385 = !DILocation(line: 897, column: 16, scope: !1773, inlinedAt: !2367)
!2386 = !DILocation(line: 897, column: 48, scope: !1773, inlinedAt: !2367)
!2387 = distinct !DIAssignID()
!2388 = distinct !DIAssignID()
!2389 = distinct !DIAssignID()
!2390 = distinct !DIAssignID()
!2391 = distinct !DIAssignID()
!2392 = !DILocation(line: 902, column: 5, scope: !1773, inlinedAt: !2367)
!2393 = !DILocation(line: 903, column: 1, scope: !1773, inlinedAt: !2367)
!2394 = !DILocation(line: 0, scope: !1809, inlinedAt: !2395)
!2395 = distinct !DILocation(line: 743, column: 9, scope: !1688)
!2396 = !DILocation(line: 954, column: 5, scope: !1809, inlinedAt: !2395)
!2397 = !DILocation(line: 954, column: 19, scope: !1809, inlinedAt: !2395, atomGroup: 1, atomRank: 1)
!2398 = distinct !DIAssignID()
!2399 = !DILocation(line: 954, column: 19, scope: !1809, inlinedAt: !2395)
!2400 = distinct !DIAssignID()
!2401 = distinct !DIAssignID()
!2402 = distinct !DIAssignID()
!2403 = distinct !DIAssignID()
!2404 = distinct !DIAssignID()
!2405 = distinct !DIAssignID()
!2406 = distinct !DIAssignID()
!2407 = distinct !DIAssignID()
!2408 = distinct !DIAssignID()
!2409 = distinct !DIAssignID()
!2410 = distinct !DIAssignID()
!2411 = distinct !DIAssignID()
!2412 = distinct !DIAssignID()
!2413 = distinct !DIAssignID()
!2414 = distinct !DIAssignID()
!2415 = !DILocation(line: 961, column: 5, scope: !1809, inlinedAt: !2395)
!2416 = !DILocation(line: 962, column: 1, scope: !1809, inlinedAt: !2395)
!2417 = !DILocation(line: 744, column: 5, scope: !1688)
!2418 = !DILocation(line: 744, column: 22, scope: !2419)
!2419 = distinct !DILexicalBlock(scope: !1689, file: !122, line: 744, column: 16)
!2420 = !DILocation(line: 744, column: 22, scope: !2419, atomGroup: 48, atomRank: 2)
!2421 = !DILocation(line: 0, scope: !2419)
!2422 = !DILocation(line: 744, column: 22, scope: !2419, atomGroup: 48, atomRank: 1)
!2423 = !DILocation(line: 746, column: 14, scope: !2424, atomGroup: 49, atomRank: 2)
!2424 = distinct !DILexicalBlock(scope: !2419, file: !122, line: 744, column: 34)
!2425 = !DILocation(line: 747, column: 9, scope: !2424)
!2426 = !DILocation(line: 748, column: 9, scope: !2424)
!2427 = !DILocation(line: 749, column: 9, scope: !2424)
!2428 = !DILocation(line: 750, column: 5, scope: !2424)
!2429 = !DILocation(line: 752, column: 9, scope: !2430)
!2430 = distinct !DILexicalBlock(scope: !2419, file: !122, line: 750, column: 12)
!2431 = !DILocation(line: 753, column: 9, scope: !2430)
!2432 = !DILocation(line: 754, column: 9, scope: !2430)
!2433 = !DILocation(line: 757, column: 1, scope: !1666)
!2434 = !DILocation(line: 756, column: 5, scope: !1666, atomGroup: 51, atomRank: 1)
!2435 = !DISubprogram(name: "BtlObjLight_GetDir", scope: !122, file: !122, line: 61, type: !2436, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2436 = !DISubroutineType(types: !2437)
!2437 = !{null, !323}
!2438 = distinct !DIAssignID()
!2439 = !DILocation(line: 0, scope: !1730)
!2440 = !DILocation(line: 879, column: 5, scope: !1730)
!2441 = !DILocation(line: 879, column: 19, scope: !1730, atomGroup: 1, atomRank: 1)
!2442 = distinct !DIAssignID()
!2443 = !DILocation(line: 879, column: 19, scope: !1730)
!2444 = distinct !DIAssignID()
!2445 = distinct !DIAssignID()
!2446 = distinct !DIAssignID()
!2447 = distinct !DIAssignID()
!2448 = distinct !DIAssignID()
!2449 = distinct !DIAssignID()
!2450 = distinct !DIAssignID()
!2451 = !DILocation(line: 882, column: 22, scope: !1730)
!2452 = !DILocation(line: 882, column: 28, scope: !1730)
!2453 = !DILocation(line: 882, column: 16, scope: !1730)
!2454 = !DILocation(line: 882, column: 48, scope: !1730)
!2455 = distinct !DIAssignID()
!2456 = distinct !DIAssignID()
!2457 = distinct !DIAssignID()
!2458 = distinct !DIAssignID()
!2459 = distinct !DIAssignID()
!2460 = distinct !DIAssignID()
!2461 = distinct !DIAssignID()
!2462 = distinct !DIAssignID()
!2463 = distinct !DIAssignID()
!2464 = distinct !DIAssignID()
!2465 = distinct !DIAssignID()
!2466 = distinct !DIAssignID()
!2467 = distinct !DIAssignID()
!2468 = distinct !DIAssignID()
!2469 = distinct !DIAssignID()
!2470 = distinct !DIAssignID()
!2471 = !DILocation(line: 888, column: 5, scope: !1730)
!2472 = !DILocation(line: 889, column: 1, scope: !1730)
!2473 = !DILocation(line: 889, column: 1, scope: !1730, atomGroup: 2, atomRank: 1)
!2474 = distinct !DIAssignID()
!2475 = !DILocation(line: 0, scope: !1773)
!2476 = !DILocation(line: 893, column: 5, scope: !1773)
!2477 = !DILocation(line: 893, column: 19, scope: !1773, atomGroup: 1, atomRank: 1)
!2478 = distinct !DIAssignID()
!2479 = !DILocation(line: 893, column: 19, scope: !1773)
!2480 = distinct !DIAssignID()
!2481 = distinct !DIAssignID()
!2482 = distinct !DIAssignID()
!2483 = distinct !DIAssignID()
!2484 = distinct !DIAssignID()
!2485 = distinct !DIAssignID()
!2486 = distinct !DIAssignID()
!2487 = distinct !DIAssignID()
!2488 = distinct !DIAssignID()
!2489 = distinct !DIAssignID()
!2490 = distinct !DIAssignID()
!2491 = !DILocation(line: 897, column: 22, scope: !1773)
!2492 = !DILocation(line: 897, column: 28, scope: !1773)
!2493 = !DILocation(line: 897, column: 16, scope: !1773)
!2494 = !DILocation(line: 897, column: 48, scope: !1773)
!2495 = distinct !DIAssignID()
!2496 = distinct !DIAssignID()
!2497 = distinct !DIAssignID()
!2498 = distinct !DIAssignID()
!2499 = distinct !DIAssignID()
!2500 = !DILocation(line: 902, column: 5, scope: !1773)
!2501 = !DILocation(line: 903, column: 1, scope: !1773)
!2502 = !DILocation(line: 903, column: 1, scope: !1773, atomGroup: 4, atomRank: 1)
!2503 = distinct !DIAssignID()
!2504 = !DILocation(line: 0, scope: !1809)
!2505 = !DILocation(line: 954, column: 5, scope: !1809)
!2506 = !DILocation(line: 954, column: 19, scope: !1809, atomGroup: 1, atomRank: 1)
!2507 = distinct !DIAssignID()
!2508 = !DILocation(line: 954, column: 19, scope: !1809)
!2509 = distinct !DIAssignID()
!2510 = distinct !DIAssignID()
!2511 = distinct !DIAssignID()
!2512 = distinct !DIAssignID()
!2513 = distinct !DIAssignID()
!2514 = distinct !DIAssignID()
!2515 = distinct !DIAssignID()
!2516 = !DILocation(line: 957, column: 21, scope: !1809)
!2517 = !DILocation(line: 957, column: 46, scope: !1809)
!2518 = !DILocation(line: 957, column: 58, scope: !1809)
!2519 = !DILocation(line: 957, column: 43, scope: !1809, atomGroup: 1, atomRank: 3)
!2520 = distinct !DIAssignID()
!2521 = !DILocation(line: 957, column: 124, scope: !1809, atomGroup: 1, atomRank: 3)
!2522 = !DILocation(line: 957, column: 67, scope: !1809, atomGroup: 1, atomRank: 2)
!2523 = distinct !DIAssignID()
!2524 = distinct !DIAssignID()
!2525 = distinct !DIAssignID()
!2526 = distinct !DIAssignID()
!2527 = distinct !DIAssignID()
!2528 = distinct !DIAssignID()
!2529 = distinct !DIAssignID()
!2530 = !DILocation(line: 961, column: 5, scope: !1809)
!2531 = !DILocation(line: 962, column: 1, scope: !1809)
!2532 = !DILocation(line: 962, column: 1, scope: !1809, atomGroup: 2, atomRank: 1)
!2533 = !DISubprogram(name: "Vec4_Sub", scope: !122, file: !122, line: 40, type: !694, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2534 = !DISubprogram(name: "Vec3_Scale", scope: !122, file: !122, line: 43, type: !2535, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2535 = !DISubroutineType(types: !2536)
!2536 = !{null, !323, !323, !34}
!2537 = !DISubprogram(name: "Vec4_Add", scope: !122, file: !122, line: 39, type: !694, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2538 = distinct !DISubprogram(name: "BtlObjDraw_DrawModel", scope: !122, file: !122, line: 761, type: !703, scopeLine: 761, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2539, keyInstructions: true)
!2539 = !{!2540, !2541, !2543, !2544}
!2540 = !DILocalVariable(name: "obj", arg: 1, scope: !2538, file: !122, line: 761, type: !125)
!2541 = !DILocalVariable(name: "state", scope: !2538, file: !122, line: 762, type: !2542)
!2542 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !216, size: 32)
!2543 = !DILocalVariable(name: "view", scope: !2538, file: !122, line: 763, type: !236)
!2544 = !DILocalVariable(name: "mask", scope: !2538, file: !122, line: 764, type: !77)
!2545 = distinct !DIAssignID()
!2546 = distinct !DIAssignID()
!2547 = !DILocation(line: 0, scope: !2538)
!2548 = !DILocation(line: 762, column: 49, scope: !2538, atomGroup: 1, atomRank: 3)
!2549 = !DILocation(line: 763, column: 52, scope: !2538)
!2550 = !DILocation(line: 763, column: 52, scope: !2538, atomGroup: 2, atomRank: 2)
!2551 = !DILocation(line: 766, column: 5, scope: !2538)
!2552 = !DILocation(line: 767, column: 5, scope: !2538)
!2553 = !DILocalVariable(name: "pkt", scope: !2554, file: !122, line: 859, type: !2556)
!2554 = distinct !DISubprogram(name: "ObjGs_AddTexEnv", scope: !122, file: !122, line: 858, type: !338, scopeLine: 858, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2555, keyInstructions: true)
!2555 = !{!2553}
!2556 = !DICompositeType(tag: DW_TAG_array_type, baseType: !77, size: 1536, elements: !104)
!2557 = !DILocation(line: 0, scope: !2554, inlinedAt: !2558)
!2558 = distinct !DILocation(line: 768, column: 5, scope: !2538)
!2559 = !DILocation(line: 859, column: 5, scope: !2554, inlinedAt: !2558)
!2560 = !DILocation(line: 859, column: 9, scope: !2554, inlinedAt: !2558, atomGroup: 1, atomRank: 1)
!2561 = distinct !DIAssignID()
!2562 = !DILocation(line: 874, column: 5, scope: !2554, inlinedAt: !2558)
!2563 = !DILocation(line: 875, column: 1, scope: !2554, inlinedAt: !2558)
!2564 = !DILocation(line: 769, column: 37, scope: !2538)
!2565 = !DILocation(line: 769, column: 50, scope: !2538)
!2566 = !DILocation(line: 769, column: 56, scope: !2538)
!2567 = !DILocation(line: 769, column: 63, scope: !2538)
!2568 = !DILocation(line: 769, column: 5, scope: !2538)
!2569 = !DILocation(line: 770, column: 5, scope: !2538)
!2570 = !DILocation(line: 0, scope: !2554, inlinedAt: !2571)
!2571 = distinct !DILocation(line: 771, column: 5, scope: !2538)
!2572 = !DILocation(line: 859, column: 5, scope: !2554, inlinedAt: !2571)
!2573 = !DILocation(line: 859, column: 9, scope: !2554, inlinedAt: !2571, atomGroup: 1, atomRank: 1)
!2574 = distinct !DIAssignID()
!2575 = !DILocation(line: 874, column: 5, scope: !2554, inlinedAt: !2571)
!2576 = !DILocation(line: 875, column: 1, scope: !2554, inlinedAt: !2571)
!2577 = !DILocation(line: 772, column: 12, scope: !2538, atomGroup: 3, atomRank: 2)
!2578 = !DILocalVariable(name: "obj", arg: 1, scope: !2579, file: !2580, line: 4, type: !125)
!2579 = distinct !DISubprogram(name: "SpaceWish_AmberBlend", scope: !2580, file: !2580, line: 4, type: !703, scopeLine: 4, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2581, keyInstructions: true)
!2580 = !DIFile(filename: "src/sys/vidrio.inc", directory: "/tmp/bt3-wish-pomulos")
!2581 = !{!2578, !2582}
!2582 = !DILocalVariable(name: "header", scope: !2579, file: !2580, line: 5, type: !111)
!2583 = !DILocation(line: 0, scope: !2579, inlinedAt: !2584)
!2584 = distinct !DILocation(line: 774, column: 5, scope: !2538)
!2585 = !DILocation(line: 5, column: 77, scope: !2579, inlinedAt: !2584)
!2586 = !DILocation(line: 5, column: 77, scope: !2579, inlinedAt: !2584, atomGroup: 1, atomRank: 2)
!2587 = !DILocation(line: 6, column: 8, scope: !2588, inlinedAt: !2584)
!2588 = distinct !DILexicalBlock(scope: !2579, file: !2580, line: 6, column: 8)
!2589 = !DILocation(line: 6, column: 18, scope: !2588, inlinedAt: !2584, atomGroup: 2, atomRank: 2)
!2590 = !DILocation(line: 6, column: 24, scope: !2588, inlinedAt: !2584, atomGroup: 2, atomRank: 1)
!2591 = !DILocation(line: 6, column: 27, scope: !2588, inlinedAt: !2584)
!2592 = !DILocation(line: 6, column: 37, scope: !2588, inlinedAt: !2584, atomGroup: 3, atomRank: 2)
!2593 = !DILocation(line: 6, column: 50, scope: !2588, inlinedAt: !2584, atomGroup: 3, atomRank: 1)
!2594 = !DILocation(line: 6, column: 53, scope: !2588, inlinedAt: !2584)
!2595 = !DILocation(line: 6, column: 63, scope: !2588, inlinedAt: !2584, atomGroup: 4, atomRank: 2)
!2596 = !DILocation(line: 6, column: 50, scope: !2588, inlinedAt: !2584, atomGroup: 4, atomRank: 1)
!2597 = !DILocation(line: 7, column: 9, scope: !2588, inlinedAt: !2584)
!2598 = !DILocation(line: 776, column: 5, scope: !2538)
!2599 = !DILocation(line: 777, column: 5, scope: !2538)
!2600 = !DILocation(line: 778, column: 53, scope: !2538)
!2601 = !DILocation(line: 778, column: 59, scope: !2538)
!2602 = !DILocation(line: 778, column: 66, scope: !2538)
!2603 = !DILocation(line: 778, column: 5, scope: !2538)
!2604 = !DILocation(line: 779, column: 5, scope: !2538)
!2605 = !DILocation(line: 780, column: 1, scope: !2538, atomGroup: 4, atomRank: 1)
!2606 = distinct !DISubprogram(name: "BtlObjDraw_SetEnv", scope: !122, file: !122, line: 824, type: !338, scopeLine: 824, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2607, keyInstructions: true)
!2607 = !{!2608}
!2608 = !DILocalVariable(name: "pkt", scope: !2606, file: !122, line: 825, type: !2609)
!2609 = !DICompositeType(tag: DW_TAG_array_type, baseType: !77, size: 2816, elements: !2610)
!2610 = !{!2611}
!2611 = !DISubrange(count: 88)
!2612 = distinct !DIAssignID()
!2613 = !DILocation(line: 0, scope: !2606)
!2614 = !DILocation(line: 825, column: 5, scope: !2606)
!2615 = !DILocation(line: 825, column: 19, scope: !2606, atomGroup: 1, atomRank: 1)
!2616 = distinct !DIAssignID()
!2617 = !DILocation(line: 825, column: 19, scope: !2606)
!2618 = distinct !DIAssignID()
!2619 = distinct !DIAssignID()
!2620 = distinct !DIAssignID()
!2621 = distinct !DIAssignID()
!2622 = distinct !DIAssignID()
!2623 = distinct !DIAssignID()
!2624 = distinct !DIAssignID()
!2625 = !DILocation(line: 828, column: 17, scope: !2606)
!2626 = !DILocation(line: 828, column: 23, scope: !2606)
!2627 = !DILocation(line: 828, column: 10, scope: !2606)
!2628 = !DILocation(line: 828, column: 10, scope: !2606, atomGroup: 1, atomRank: 3)
!2629 = distinct !DIAssignID()
!2630 = distinct !DIAssignID()
!2631 = distinct !DIAssignID()
!2632 = distinct !DIAssignID()
!2633 = distinct !DIAssignID()
!2634 = distinct !DIAssignID()
!2635 = distinct !DIAssignID()
!2636 = distinct !DIAssignID()
!2637 = distinct !DIAssignID()
!2638 = distinct !DIAssignID()
!2639 = distinct !DIAssignID()
!2640 = distinct !DIAssignID()
!2641 = distinct !DIAssignID()
!2642 = distinct !DIAssignID()
!2643 = distinct !DIAssignID()
!2644 = distinct !DIAssignID()
!2645 = distinct !DIAssignID()
!2646 = distinct !DIAssignID()
!2647 = distinct !DIAssignID()
!2648 = distinct !DIAssignID()
!2649 = distinct !DIAssignID()
!2650 = distinct !DIAssignID()
!2651 = distinct !DIAssignID()
!2652 = distinct !DIAssignID()
!2653 = !DILocation(line: 834, column: 16, scope: !2606)
!2654 = !DILocation(line: 834, column: 29, scope: !2606)
!2655 = !DILocation(line: 834, column: 62, scope: !2606)
!2656 = !DILocation(line: 834, column: 73, scope: !2606)
!2657 = !DILocation(line: 834, column: 40, scope: !2606)
!2658 = distinct !DIAssignID()
!2659 = !DILocation(line: 835, column: 29, scope: !2606)
!2660 = !DILocation(line: 835, column: 10, scope: !2606)
!2661 = !DILocation(line: 835, column: 62, scope: !2606)
!2662 = !DILocation(line: 835, column: 43, scope: !2606)
!2663 = !DILocation(line: 835, column: 73, scope: !2606)
!2664 = !DILocation(line: 835, column: 40, scope: !2606)
!2665 = !DILocation(line: 835, column: 102, scope: !2606)
!2666 = !DILocation(line: 835, column: 83, scope: !2606)
!2667 = !DILocation(line: 835, column: 113, scope: !2606)
!2668 = !DILocation(line: 835, column: 80, scope: !2606)
!2669 = !DILocation(line: 835, column: 142, scope: !2606)
!2670 = !DILocation(line: 835, column: 123, scope: !2606)
!2671 = !DILocation(line: 835, column: 153, scope: !2606)
!2672 = !DILocation(line: 835, column: 120, scope: !2606)
!2673 = !DILocation(line: 835, column: 161, scope: !2606, atomGroup: 1, atomRank: 3)
!2674 = !DILocation(line: 835, column: 9, scope: !2606, atomGroup: 1, atomRank: 2)
!2675 = distinct !DIAssignID()
!2676 = distinct !DIAssignID()
!2677 = distinct !DIAssignID()
!2678 = !DILocation(line: 837, column: 29, scope: !2606)
!2679 = !DILocation(line: 837, column: 62, scope: !2606)
!2680 = !DILocation(line: 837, column: 73, scope: !2606)
!2681 = !DILocation(line: 837, column: 40, scope: !2606)
!2682 = distinct !DIAssignID()
!2683 = !DILocation(line: 838, column: 29, scope: !2606)
!2684 = !DILocation(line: 838, column: 10, scope: !2606)
!2685 = !DILocation(line: 838, column: 62, scope: !2606)
!2686 = !DILocation(line: 838, column: 43, scope: !2606)
!2687 = !DILocation(line: 838, column: 73, scope: !2606)
!2688 = !DILocation(line: 838, column: 40, scope: !2606)
!2689 = !DILocation(line: 838, column: 102, scope: !2606)
!2690 = !DILocation(line: 838, column: 83, scope: !2606)
!2691 = !DILocation(line: 838, column: 113, scope: !2606)
!2692 = !DILocation(line: 838, column: 80, scope: !2606)
!2693 = !DILocation(line: 838, column: 142, scope: !2606)
!2694 = !DILocation(line: 838, column: 123, scope: !2606)
!2695 = !DILocation(line: 838, column: 153, scope: !2606)
!2696 = !DILocation(line: 838, column: 120, scope: !2606)
!2697 = !DILocation(line: 838, column: 161, scope: !2606, atomGroup: 1, atomRank: 3)
!2698 = !DILocation(line: 838, column: 9, scope: !2606, atomGroup: 1, atomRank: 2)
!2699 = distinct !DIAssignID()
!2700 = distinct !DIAssignID()
!2701 = distinct !DIAssignID()
!2702 = distinct !DIAssignID()
!2703 = distinct !DIAssignID()
!2704 = distinct !DIAssignID()
!2705 = distinct !DIAssignID()
!2706 = distinct !DIAssignID()
!2707 = distinct !DIAssignID()
!2708 = distinct !DIAssignID()
!2709 = distinct !DIAssignID()
!2710 = distinct !DIAssignID()
!2711 = distinct !DIAssignID()
!2712 = distinct !DIAssignID()
!2713 = distinct !DIAssignID()
!2714 = distinct !DIAssignID()
!2715 = distinct !DIAssignID()
!2716 = distinct !DIAssignID()
!2717 = distinct !DIAssignID()
!2718 = distinct !DIAssignID()
!2719 = distinct !DIAssignID()
!2720 = distinct !DIAssignID()
!2721 = distinct !DIAssignID()
!2722 = distinct !DIAssignID()
!2723 = distinct !DIAssignID()
!2724 = distinct !DIAssignID()
!2725 = distinct !DIAssignID()
!2726 = distinct !DIAssignID()
!2727 = distinct !DIAssignID()
!2728 = distinct !DIAssignID()
!2729 = distinct !DIAssignID()
!2730 = distinct !DIAssignID()
!2731 = distinct !DIAssignID()
!2732 = distinct !DIAssignID()
!2733 = distinct !DIAssignID()
!2734 = distinct !DIAssignID()
!2735 = distinct !DIAssignID()
!2736 = distinct !DIAssignID()
!2737 = distinct !DIAssignID()
!2738 = distinct !DIAssignID()
!2739 = distinct !DIAssignID()
!2740 = distinct !DIAssignID()
!2741 = distinct !DIAssignID()
!2742 = distinct !DIAssignID()
!2743 = distinct !DIAssignID()
!2744 = distinct !DIAssignID()
!2745 = distinct !DIAssignID()
!2746 = distinct !DIAssignID()
!2747 = distinct !DIAssignID()
!2748 = distinct !DIAssignID()
!2749 = distinct !DIAssignID()
!2750 = !DILocation(line: 854, column: 5, scope: !2606)
!2751 = !DILocation(line: 855, column: 1, scope: !2606)
!2752 = !DILocation(line: 855, column: 1, scope: !2606, atomGroup: 2, atomRank: 1)
!2753 = distinct !DIAssignID()
!2754 = !DILocation(line: 0, scope: !2554)
!2755 = !DILocation(line: 859, column: 5, scope: !2554)
!2756 = !DILocation(line: 859, column: 9, scope: !2554, atomGroup: 1, atomRank: 1)
!2757 = distinct !DIAssignID()
!2758 = !DILocation(line: 874, column: 5, scope: !2554)
!2759 = !DILocation(line: 875, column: 1, scope: !2554)
!2760 = !DILocation(line: 875, column: 1, scope: !2554, atomGroup: 2, atomRank: 1)
!2761 = !DISubprogram(name: "Vu1Pkt_LoadProg0", scope: !122, file: !122, line: 53, type: !2762, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2762 = !DISubroutineType(types: !2763)
!2763 = !{!1647}
!2764 = distinct !DISubprogram(name: "BtlObjDraw_DrawModelFade", scope: !122, file: !122, line: 783, type: !703, scopeLine: 783, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2765, keyInstructions: true)
!2765 = !{!2766, !2767, !2768, !2769, !2770, !2771}
!2766 = !DILocalVariable(name: "obj", arg: 1, scope: !2764, file: !122, line: 783, type: !125)
!2767 = !DILocalVariable(name: "mdl", scope: !2764, file: !122, line: 784, type: !355)
!2768 = !DILocalVariable(name: "view", scope: !2764, file: !122, line: 785, type: !236)
!2769 = !DILocalVariable(name: "pkt", scope: !2764, file: !122, line: 786, type: !1249)
!2770 = !DILocalVariable(name: "tex0", scope: !2764, file: !122, line: 787, type: !48)
!2771 = !DILocalVariable(name: "e", scope: !2772, file: !122, line: 794, type: !186)
!2772 = distinct !DILexicalBlock(scope: !2764, file: !122, line: 793, column: 5)
!2773 = distinct !DIAssignID()
!2774 = distinct !DIAssignID()
!2775 = !DILocation(line: 0, scope: !2764)
!2776 = !DILocation(line: 784, column: 45, scope: !2764, atomGroup: 1, atomRank: 3)
!2777 = !DILocation(line: 784, column: 39, scope: !2764, atomGroup: 1, atomRank: 2)
!2778 = !DILocation(line: 785, column: 52, scope: !2764)
!2779 = !DILocation(line: 785, column: 52, scope: !2764, atomGroup: 2, atomRank: 2)
!2780 = !DILocation(line: 789, column: 28, scope: !2764)
!2781 = !DILocation(line: 789, column: 23, scope: !2764)
!2782 = !DILocation(line: 789, column: 42, scope: !2764)
!2783 = !DILocation(line: 789, column: 49, scope: !2764)
!2784 = !DILocation(line: 789, column: 33, scope: !2764)
!2785 = !DILocation(line: 789, column: 63, scope: !2764)
!2786 = !DILocation(line: 789, column: 70, scope: !2764)
!2787 = !DILocation(line: 789, column: 91, scope: !2764)
!2788 = !DILocation(line: 789, column: 5, scope: !2764)
!2789 = !DILocation(line: 790, column: 5, scope: !2764)
!2790 = !DILocation(line: 791, column: 30, scope: !2764)
!2791 = !DILocation(line: 791, column: 25, scope: !2764)
!2792 = !DILocation(line: 791, column: 40, scope: !2764)
!2793 = !DILocation(line: 791, column: 47, scope: !2764)
!2794 = !DILocation(line: 791, column: 35, scope: !2764)
!2795 = !DILocation(line: 791, column: 70, scope: !2764)
!2796 = !DILocation(line: 791, column: 58, scope: !2764)
!2797 = !DILocation(line: 791, column: 93, scope: !2764)
!2798 = !DILocation(line: 791, column: 110, scope: !2764)
!2799 = !DILocation(line: 791, column: 5, scope: !2764)
!2800 = !DILocation(line: 792, column: 5, scope: !2764)
!2801 = !DILocation(line: 794, column: 45, scope: !2772)
!2802 = !DILocation(line: 794, column: 50, scope: !2772)
!2803 = !DILocation(line: 794, column: 59, scope: !2772)
!2804 = !DILocation(line: 794, column: 66, scope: !2772)
!2805 = !DILocation(line: 794, column: 40, scope: !2772, atomGroup: 3, atomRank: 2)
!2806 = !DILocation(line: 0, scope: !2772)
!2807 = !DILocation(line: 796, column: 19, scope: !2772)
!2808 = !DILocation(line: 796, column: 19, scope: !2772, atomGroup: 4, atomRank: 2)
!2809 = !DILocation(line: 797, column: 39, scope: !2772)
!2810 = !DILocation(line: 797, column: 17, scope: !2772)
!2811 = !DILocation(line: 797, column: 47, scope: !2772)
!2812 = !DILocation(line: 798, column: 34, scope: !2772)
!2813 = !DILocation(line: 798, column: 17, scope: !2772)
!2814 = !DILocation(line: 798, column: 14, scope: !2772, atomGroup: 6, atomRank: 2)
!2815 = !DILocation(line: 799, column: 14, scope: !2772, atomGroup: 7, atomRank: 2)
!2816 = !DILocation(line: 0, scope: !2554, inlinedAt: !2817)
!2817 = distinct !DILocation(line: 801, column: 5, scope: !2764)
!2818 = !DILocation(line: 859, column: 5, scope: !2554, inlinedAt: !2817)
!2819 = !DILocation(line: 859, column: 9, scope: !2554, inlinedAt: !2817, atomGroup: 1, atomRank: 1)
!2820 = distinct !DIAssignID()
!2821 = !DILocation(line: 874, column: 5, scope: !2554, inlinedAt: !2817)
!2822 = !DILocation(line: 875, column: 1, scope: !2554, inlinedAt: !2817)
!2823 = !DILocation(line: 802, column: 5, scope: !2764)
!2824 = !DILocation(line: 803, column: 5, scope: !2764)
!2825 = !DILocation(line: 804, column: 11, scope: !2764, atomGroup: 8, atomRank: 3)
!2826 = !DILocation(line: 804, column: 11, scope: !2764, atomGroup: 8, atomRank: 2)
!2827 = !DILocation(line: 805, column: 30, scope: !2764)
!2828 = !DILocation(line: 805, column: 24, scope: !2764)
!2829 = !DILocation(line: 805, column: 5, scope: !2764)
!2830 = !DILocation(line: 806, column: 28, scope: !2764)
!2831 = !DILocation(line: 806, column: 22, scope: !2764)
!2832 = !DILocation(line: 806, column: 5, scope: !2764)
!2833 = !DILocation(line: 807, column: 34, scope: !2764)
!2834 = !DILocation(line: 807, column: 28, scope: !2764)
!2835 = !DILocalVariable(name: "pkt", scope: !2836, file: !122, line: 941, type: !2842)
!2836 = distinct !DISubprogram(name: "ObjGs_AddFadeTex", scope: !122, file: !122, line: 940, type: !2837, scopeLine: 940, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2839, keyInstructions: true)
!2837 = !DISubroutineType(types: !2838)
!2838 = !{null, !48, !9}
!2839 = !{!2840, !2841, !2835}
!2840 = !DILocalVariable(name: "tex0", arg: 1, scope: !2836, file: !122, line: 940, type: !48)
!2841 = !DILocalVariable(name: "aref", arg: 2, scope: !2836, file: !122, line: 940, type: !9)
!2842 = !DICompositeType(tag: DW_TAG_array_type, baseType: !77, size: 640, elements: !2843)
!2843 = !{!2844}
!2844 = !DISubrange(count: 20)
!2845 = !DILocation(line: 0, scope: !2836, inlinedAt: !2846)
!2846 = distinct !DILocation(line: 807, column: 5, scope: !2764)
!2847 = !DILocation(line: 941, column: 5, scope: !2836, inlinedAt: !2846)
!2848 = !DILocation(line: 941, column: 19, scope: !2836, inlinedAt: !2846, atomGroup: 1, atomRank: 1)
!2849 = distinct !DIAssignID()
!2850 = !DILocation(line: 941, column: 19, scope: !2836, inlinedAt: !2846)
!2851 = distinct !DIAssignID()
!2852 = distinct !DIAssignID()
!2853 = distinct !DIAssignID()
!2854 = distinct !DIAssignID()
!2855 = distinct !DIAssignID()
!2856 = distinct !DIAssignID()
!2857 = distinct !DIAssignID()
!2858 = !DILocation(line: 944, column: 10, scope: !2836, inlinedAt: !2846)
!2859 = !DILocation(line: 944, column: 20, scope: !2836, inlinedAt: !2846)
!2860 = !DILocation(line: 944, column: 9, scope: !2836, inlinedAt: !2846, atomGroup: 1, atomRank: 2)
!2861 = distinct !DIAssignID()
!2862 = !DILocation(line: 944, column: 66, scope: !2836, inlinedAt: !2846, atomGroup: 1, atomRank: 3)
!2863 = !DILocation(line: 944, column: 37, scope: !2836, inlinedAt: !2846, atomGroup: 1, atomRank: 2)
!2864 = distinct !DIAssignID()
!2865 = distinct !DIAssignID()
!2866 = distinct !DIAssignID()
!2867 = distinct !DIAssignID()
!2868 = distinct !DIAssignID()
!2869 = distinct !DIAssignID()
!2870 = distinct !DIAssignID()
!2871 = distinct !DIAssignID()
!2872 = distinct !DIAssignID()
!2873 = distinct !DIAssignID()
!2874 = !DILocation(line: 949, column: 5, scope: !2836, inlinedAt: !2846)
!2875 = !DILocation(line: 950, column: 1, scope: !2836, inlinedAt: !2846)
!2876 = !DILocation(line: 808, column: 28, scope: !2764)
!2877 = !DILocation(line: 808, column: 53, scope: !2764)
!2878 = !DILocation(line: 808, column: 59, scope: !2764)
!2879 = !DILocation(line: 808, column: 66, scope: !2764)
!2880 = !DILocation(line: 808, column: 5, scope: !2764)
!2881 = !DILocation(line: 809, column: 5, scope: !2764)
!2882 = !DILocation(line: 810, column: 1, scope: !2764, atomGroup: 9, atomRank: 1)
!2883 = !DISubprogram(name: "TexFile_UploadOne", scope: !176, file: !176, line: 69, type: !2884, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2884 = !DISubroutineType(types: !2885)
!2885 = !{null, !909, !9, !9, !9}
!2886 = !DISubprogram(name: "Dma_AddTexFlush", scope: !122, file: !122, line: 67, type: !338, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2887 = distinct !DISubprogram(name: "ObjGs_AddFadeEnv", scope: !122, file: !122, line: 907, type: !338, scopeLine: 907, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2888, keyInstructions: true)
!2888 = !{!2889}
!2889 = !DILocalVariable(name: "pkt", scope: !2887, file: !122, line: 908, type: !2890)
!2890 = !DICompositeType(tag: DW_TAG_array_type, baseType: !77, size: 2688, elements: !2891)
!2891 = !{!2892}
!2892 = !DISubrange(count: 84)
!2893 = distinct !DIAssignID()
!2894 = !DILocation(line: 0, scope: !2887)
!2895 = !DILocation(line: 908, column: 5, scope: !2887)
!2896 = !DILocation(line: 908, column: 19, scope: !2887, atomGroup: 1, atomRank: 1)
!2897 = distinct !DIAssignID()
!2898 = !DILocation(line: 908, column: 19, scope: !2887)
!2899 = distinct !DIAssignID()
!2900 = distinct !DIAssignID()
!2901 = distinct !DIAssignID()
!2902 = distinct !DIAssignID()
!2903 = distinct !DIAssignID()
!2904 = distinct !DIAssignID()
!2905 = distinct !DIAssignID()
!2906 = !DILocation(line: 911, column: 17, scope: !2887)
!2907 = !DILocation(line: 911, column: 23, scope: !2887)
!2908 = !DILocation(line: 911, column: 10, scope: !2887)
!2909 = !DILocation(line: 911, column: 10, scope: !2887, atomGroup: 1, atomRank: 3)
!2910 = distinct !DIAssignID()
!2911 = distinct !DIAssignID()
!2912 = distinct !DIAssignID()
!2913 = distinct !DIAssignID()
!2914 = distinct !DIAssignID()
!2915 = distinct !DIAssignID()
!2916 = distinct !DIAssignID()
!2917 = distinct !DIAssignID()
!2918 = distinct !DIAssignID()
!2919 = distinct !DIAssignID()
!2920 = distinct !DIAssignID()
!2921 = distinct !DIAssignID()
!2922 = distinct !DIAssignID()
!2923 = distinct !DIAssignID()
!2924 = distinct !DIAssignID()
!2925 = distinct !DIAssignID()
!2926 = distinct !DIAssignID()
!2927 = distinct !DIAssignID()
!2928 = distinct !DIAssignID()
!2929 = distinct !DIAssignID()
!2930 = distinct !DIAssignID()
!2931 = distinct !DIAssignID()
!2932 = distinct !DIAssignID()
!2933 = distinct !DIAssignID()
!2934 = !DILocation(line: 917, column: 16, scope: !2887)
!2935 = !DILocation(line: 917, column: 29, scope: !2887)
!2936 = !DILocation(line: 917, column: 62, scope: !2887)
!2937 = !DILocation(line: 917, column: 73, scope: !2887)
!2938 = !DILocation(line: 917, column: 40, scope: !2887)
!2939 = distinct !DIAssignID()
!2940 = !DILocation(line: 918, column: 29, scope: !2887)
!2941 = !DILocation(line: 918, column: 10, scope: !2887)
!2942 = !DILocation(line: 918, column: 62, scope: !2887)
!2943 = !DILocation(line: 918, column: 43, scope: !2887)
!2944 = !DILocation(line: 918, column: 73, scope: !2887)
!2945 = !DILocation(line: 918, column: 40, scope: !2887)
!2946 = !DILocation(line: 918, column: 102, scope: !2887)
!2947 = !DILocation(line: 918, column: 83, scope: !2887)
!2948 = !DILocation(line: 918, column: 113, scope: !2887)
!2949 = !DILocation(line: 918, column: 80, scope: !2887)
!2950 = !DILocation(line: 918, column: 142, scope: !2887)
!2951 = !DILocation(line: 918, column: 123, scope: !2887)
!2952 = !DILocation(line: 918, column: 153, scope: !2887)
!2953 = !DILocation(line: 918, column: 120, scope: !2887)
!2954 = !DILocation(line: 918, column: 161, scope: !2887, atomGroup: 1, atomRank: 3)
!2955 = !DILocation(line: 918, column: 9, scope: !2887, atomGroup: 1, atomRank: 2)
!2956 = distinct !DIAssignID()
!2957 = distinct !DIAssignID()
!2958 = distinct !DIAssignID()
!2959 = !DILocation(line: 920, column: 29, scope: !2887)
!2960 = !DILocation(line: 920, column: 62, scope: !2887)
!2961 = !DILocation(line: 920, column: 73, scope: !2887)
!2962 = !DILocation(line: 920, column: 40, scope: !2887)
!2963 = distinct !DIAssignID()
!2964 = !DILocation(line: 921, column: 29, scope: !2887)
!2965 = !DILocation(line: 921, column: 10, scope: !2887)
!2966 = !DILocation(line: 921, column: 62, scope: !2887)
!2967 = !DILocation(line: 921, column: 43, scope: !2887)
!2968 = !DILocation(line: 921, column: 73, scope: !2887)
!2969 = !DILocation(line: 921, column: 40, scope: !2887)
!2970 = !DILocation(line: 921, column: 102, scope: !2887)
!2971 = !DILocation(line: 921, column: 83, scope: !2887)
!2972 = !DILocation(line: 921, column: 113, scope: !2887)
!2973 = !DILocation(line: 921, column: 80, scope: !2887)
!2974 = !DILocation(line: 921, column: 142, scope: !2887)
!2975 = !DILocation(line: 921, column: 123, scope: !2887)
!2976 = !DILocation(line: 921, column: 153, scope: !2887)
!2977 = !DILocation(line: 921, column: 120, scope: !2887)
!2978 = !DILocation(line: 921, column: 161, scope: !2887, atomGroup: 1, atomRank: 3)
!2979 = !DILocation(line: 921, column: 9, scope: !2887, atomGroup: 1, atomRank: 2)
!2980 = distinct !DIAssignID()
!2981 = distinct !DIAssignID()
!2982 = distinct !DIAssignID()
!2983 = distinct !DIAssignID()
!2984 = distinct !DIAssignID()
!2985 = distinct !DIAssignID()
!2986 = distinct !DIAssignID()
!2987 = distinct !DIAssignID()
!2988 = distinct !DIAssignID()
!2989 = distinct !DIAssignID()
!2990 = distinct !DIAssignID()
!2991 = distinct !DIAssignID()
!2992 = distinct !DIAssignID()
!2993 = distinct !DIAssignID()
!2994 = distinct !DIAssignID()
!2995 = distinct !DIAssignID()
!2996 = distinct !DIAssignID()
!2997 = distinct !DIAssignID()
!2998 = distinct !DIAssignID()
!2999 = distinct !DIAssignID()
!3000 = distinct !DIAssignID()
!3001 = distinct !DIAssignID()
!3002 = distinct !DIAssignID()
!3003 = distinct !DIAssignID()
!3004 = distinct !DIAssignID()
!3005 = distinct !DIAssignID()
!3006 = distinct !DIAssignID()
!3007 = distinct !DIAssignID()
!3008 = distinct !DIAssignID()
!3009 = distinct !DIAssignID()
!3010 = distinct !DIAssignID()
!3011 = distinct !DIAssignID()
!3012 = distinct !DIAssignID()
!3013 = distinct !DIAssignID()
!3014 = distinct !DIAssignID()
!3015 = distinct !DIAssignID()
!3016 = distinct !DIAssignID()
!3017 = distinct !DIAssignID()
!3018 = distinct !DIAssignID()
!3019 = distinct !DIAssignID()
!3020 = distinct !DIAssignID()
!3021 = distinct !DIAssignID()
!3022 = distinct !DIAssignID()
!3023 = distinct !DIAssignID()
!3024 = distinct !DIAssignID()
!3025 = distinct !DIAssignID()
!3026 = distinct !DIAssignID()
!3027 = !DILocation(line: 936, column: 5, scope: !2887)
!3028 = !DILocation(line: 937, column: 1, scope: !2887)
!3029 = !DILocation(line: 937, column: 1, scope: !2887, atomGroup: 2, atomRank: 1)
!3030 = !DISubprogram(name: "Dma_AddZbuf", scope: !122, file: !122, line: 68, type: !1810, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3031 = !DISubprogram(name: "Vu1Pkt_LoadProg1", scope: !122, file: !122, line: 55, type: !2762, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3032 = distinct !DIAssignID()
!3033 = !DILocation(line: 0, scope: !2836)
!3034 = !DILocation(line: 941, column: 5, scope: !2836)
!3035 = !DILocation(line: 941, column: 19, scope: !2836, atomGroup: 1, atomRank: 1)
!3036 = distinct !DIAssignID()
!3037 = !DILocation(line: 941, column: 19, scope: !2836)
!3038 = distinct !DIAssignID()
!3039 = distinct !DIAssignID()
!3040 = distinct !DIAssignID()
!3041 = distinct !DIAssignID()
!3042 = distinct !DIAssignID()
!3043 = distinct !DIAssignID()
!3044 = distinct !DIAssignID()
!3045 = !DILocation(line: 944, column: 10, scope: !2836)
!3046 = !DILocation(line: 944, column: 20, scope: !2836)
!3047 = !DILocation(line: 944, column: 9, scope: !2836, atomGroup: 1, atomRank: 2)
!3048 = distinct !DIAssignID()
!3049 = !DILocation(line: 944, column: 66, scope: !2836, atomGroup: 1, atomRank: 3)
!3050 = !DILocation(line: 944, column: 37, scope: !2836, atomGroup: 1, atomRank: 2)
!3051 = distinct !DIAssignID()
!3052 = distinct !DIAssignID()
!3053 = distinct !DIAssignID()
!3054 = distinct !DIAssignID()
!3055 = distinct !DIAssignID()
!3056 = distinct !DIAssignID()
!3057 = distinct !DIAssignID()
!3058 = distinct !DIAssignID()
!3059 = distinct !DIAssignID()
!3060 = distinct !DIAssignID()
!3061 = !DILocation(line: 949, column: 5, scope: !2836)
!3062 = !DILocation(line: 950, column: 1, scope: !2836)
!3063 = !DILocation(line: 950, column: 1, scope: !2836, atomGroup: 2, atomRank: 1)
!3064 = distinct !DISubprogram(name: "ObjDraw_DrawPartsFlat", scope: !122, file: !122, line: 813, type: !703, scopeLine: 813, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3065, keyInstructions: true)
!3065 = !{!3066}
!3066 = !DILocalVariable(name: "obj", arg: 1, scope: !3064, file: !122, line: 813, type: !125)
!3067 = !DILocation(line: 0, scope: !3064)
!3068 = !DILocation(line: 814, column: 39, scope: !3064)
!3069 = !DILocation(line: 814, column: 28, scope: !3064)
!3070 = !DILocation(line: 814, column: 5, scope: !3064)
!3071 = !DILocation(line: 815, column: 1, scope: !3064, atomGroup: 1, atomRank: 1)
!3072 = distinct !DISubprogram(name: "BtlObjDraw_End", scope: !122, file: !122, line: 818, type: !338, scopeLine: 818, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!3073 = !DILocation(line: 819, column: 5, scope: !3072)
!3074 = !DILocation(line: 820, column: 1, scope: !3072, atomGroup: 1, atomRank: 1)
!3075 = !DISubprogram(name: "Port_BloodSurfaceActor", scope: !122, file: !122, line: 32, type: !3076, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3076 = !DISubroutineType(types: !3077)
!3077 = !{!11, !11, !11}
!3078 = !DISubprogram(name: "Port_GsBloodPart", scope: !122, file: !122, line: 31, type: !3079, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3079 = !DISubroutineType(types: !3080)
!3080 = !{null, !11, !11, !11}
!3081 = !DISubprogram(name: "Dma_AddAlpha", scope: !44, file: !44, line: 153, type: !3082, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3082 = !DISubroutineType(types: !3083)
!3083 = !{null, !48}
