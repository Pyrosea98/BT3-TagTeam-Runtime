; ModuleID = '/src/port/build/gen/src/src/battle/eft_d_b.c'
source_filename = "/src/port/build/gen/src/src/battle/eft_d_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Gfx = type { %struct.sceGsDBuff, i32, i32, [24 x i8] }
%struct.sceGsDBuff = type { [2 x %struct.sceGsDispEnv], [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear, [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear }
%struct.sceGsDispEnv = type { i64, i64, i64, i64, i64 }
%struct.sceGsDrawEnv1 = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.sceGsClear = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.EftBurstRes = type { i32, i32, i32, i32, i32, i32 }
%struct.BtlTaskClass = type { i32, i32, i32, i32, i32, i32 }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.EftBurstTex = type { i32, i32, [8 x i8], i32, i32, [8 x i8], i32, i32, [8 x i8], i64, i32, i32 }
%struct.EftVec16 = type { [4 x float] }
%struct.Vec4 = type { float, float, float, float }

@gBtlCamView = external local_unnamed_addr global i32, align 4
@__const.EftBurst_DrawQuadRot.corner = private unnamed_addr constant [4 x [4 x float]] [[4 x float] [float -1.000000e+00, float -1.000000e+00, float 0.000000e+00, float 0.000000e+00], [4 x float] [float 1.000000e+00, float -1.000000e+00, float 0.000000e+00, float 0.000000e+00], [4 x float] [float -1.000000e+00, float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [4 x float] [float 1.000000e+00, float 1.000000e+00, float 0.000000e+00, float 0.000000e+00]], align 16
@__const.EftBurst_DrawSprite.corner = private unnamed_addr constant [2 x [4 x float]] [[4 x float] [float -1.000000e+00, float -1.000000e+00, float 0.000000e+00, float 0.000000e+00], [4 x float] [float 1.000000e+00, float 1.000000e+00, float 0.000000e+00, float 0.000000e+00]], align 16
@gGfx = external local_unnamed_addr global %struct.Gfx, align 8
@gEftBurstRes = external global %struct.EftBurstRes, align 4
@gEftBurst = external local_unnamed_addr global i32, align 4
@__const.EftBurst_DrawModel.light = private unnamed_addr constant [4 x float] [float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], align 16
@__const.EftBurst_DrawModel.lightDir = private unnamed_addr constant [4 x float] [float 1.000000e+00, float 0xBFC9999980000000, float 0xBFE9999980000000, float 0.000000e+00], align 16
@__const.EftBurst_DrawModel.ambient = private unnamed_addr constant [4 x float] [float 1.270000e+02, float 1.270000e+02, float 1.270000e+02, float 0.000000e+00], align 16
@gEftBurstStreakAngle = external local_unnamed_addr global float, align 4
@gEftBurstClass = external global %struct.BtlTaskClass, align 4
@gCommonRes = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBurst_DrawQuad(ptr noundef %0) #0 !dbg !175 {
  %2 = alloca [4 x float], align 16, !DIAssignID !232
    #dbg_assign(i1 poison, !209, !DIExpression(), !232, ptr %2, !DIExpression(), !233)
  %3 = alloca [4 x [4 x float]], align 16, !DIAssignID !234
    #dbg_assign(i1 poison, !214, !DIExpression(), !234, ptr %3, !DIExpression(), !233)
  %4 = alloca [4 x [4 x float]], align 16, !DIAssignID !235
    #dbg_assign(i1 poison, !216, !DIExpression(), !235, ptr %4, !DIExpression(), !233)
  %5 = alloca [4 x [4 x i32]], align 16, !DIAssignID !236
    #dbg_assign(i1 poison, !217, !DIExpression(), !236, ptr %5, !DIExpression(), !233)
    #dbg_value(ptr %0, !208, !DIExpression(), !233)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !237
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !238
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %3, ptr noundef nonnull align 16 dereferenceable(64) @__const.EftBurst_DrawQuadRot.corner, i64 64, i1 false), !dbg !239, !DIAssignID !240
    #dbg_assign(i1 poison, !214, !DIExpression(), !240, ptr %3, !DIExpression(), !233)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !241
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !242
    #dbg_value(i32 0, !223, !DIExpression(), !233)
  %6 = call ptr @memset(ptr noundef nonnull %4, i32 noundef 0, i32 noundef 64) #12, !dbg !243
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !244
  store float 1.000000e+00, ptr %7, align 16, !dbg !245, !DIAssignID !246
    #dbg_assign(float 1.000000e+00, !216, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !246, ptr %7, !DIExpression(), !233)
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 36, !dbg !247
  store float 1.000000e+00, ptr %8, align 4, !dbg !248, !DIAssignID !249
    #dbg_assign(float 1.000000e+00, !216, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !249, ptr %8, !DIExpression(), !233)
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 48, !dbg !250
  store float 1.000000e+00, ptr %9, align 16, !dbg !251, !DIAssignID !252
    #dbg_assign(float 1.000000e+00, !216, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !252, ptr %9, !DIExpression(), !233)
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 52, !dbg !253
  store float 1.000000e+00, ptr %10, align 4, !dbg !254, !DIAssignID !255
    #dbg_assign(float 1.000000e+00, !216, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !255, ptr %10, !DIExpression(), !233)
  %11 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !256
    #dbg_value(ptr addrspace(271) %11, !228, !DIExpression(), !233)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !257
  %13 = load float, ptr %12, align 4, !dbg !258
    #dbg_value(float %13, !225, !DIExpression(), !233)
  %14 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !259
    #dbg_value(ptr addrspace(271) %14, !230, !DIExpression(), !233)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !260
  %16 = load i32, ptr %15, align 4, !dbg !261
    #dbg_value(i32 %16, !226, !DIExpression(), !233)
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !262
  %18 = load i32, ptr %17, align 4, !dbg !263
    #dbg_value(i32 %18, !227, !DIExpression(), !233)
    #dbg_value(i32 0, !224, !DIExpression(), !233)
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 12
    #dbg_value(i64 0, !224, !DIExpression(), !233)
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %3, float noundef %13) #12, !dbg !264
  call void @Vec4_Add(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef %0) #12, !dbg !267
  store float 1.000000e+00, ptr %19, align 4, !dbg !268, !DIAssignID !269
    #dbg_assign(float 1.000000e+00, !209, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !269, ptr %19, !DIExpression(), !233)
  %20 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !270
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 320, !dbg !271
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !272
  %23 = call i32 @Mtx_ProjectPoint(ptr noundef nonnull %5, ptr noundef %22, ptr noundef nonnull %2) #12, !dbg !273
  %24 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !274
  %25 = load i32, ptr %24, align 8, !dbg !274
  %26 = icmp sgt i32 %25, 0, !dbg !275
  %27 = zext i1 %26 to i32, !dbg !275
    #dbg_value(i32 %27, !223, !DIExpression(), !233)
    #dbg_value(i64 1, !224, !DIExpression(), !233)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !276
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !277
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef %29, float noundef %13) #12, !dbg !264
  call void @Vec4_Add(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef %0) #12, !dbg !267
  store float 1.000000e+00, ptr %19, align 4, !dbg !278, !DIAssignID !269
    #dbg_assign(float 1.000000e+00, !209, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !269, ptr %19, !DIExpression(), !233)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16, !dbg !279
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !280
  %32 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !270
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 320, !dbg !271
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !272
  %35 = call i32 @Mtx_ProjectPoint(ptr noundef %31, ptr noundef %34, ptr noundef nonnull %2) #12, !dbg !273
  %36 = getelementptr inbounds nuw i8, ptr %5, i64 24, !dbg !274
  %37 = load i32, ptr %36, align 8, !dbg !274
  %38 = icmp sgt i32 %37, 0, !dbg !275
  %39 = zext i1 %38 to i32, !dbg !275
  %40 = add nuw nsw i32 %27, %39, !dbg !281
    #dbg_value(i32 %40, !223, !DIExpression(), !233)
    #dbg_value(i64 2, !224, !DIExpression(), !233)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 32, !dbg !276
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !277
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef %42, float noundef %13) #12, !dbg !264
  call void @Vec4_Add(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef %0) #12, !dbg !267
  store float 1.000000e+00, ptr %19, align 4, !dbg !282, !DIAssignID !269
    #dbg_assign(float 1.000000e+00, !209, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !269, ptr %19, !DIExpression(), !233)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 32, !dbg !279
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !280
  %45 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !270
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 320, !dbg !271
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !272
  %48 = call i32 @Mtx_ProjectPoint(ptr noundef %44, ptr noundef %47, ptr noundef nonnull %2) #12, !dbg !273
  %49 = getelementptr inbounds nuw i8, ptr %5, i64 40, !dbg !274
  %50 = load i32, ptr %49, align 8, !dbg !274
  %51 = icmp sgt i32 %50, 0, !dbg !275
  %52 = zext i1 %51 to i32, !dbg !275
  %53 = add nuw nsw i32 %40, %52, !dbg !283
    #dbg_value(i32 %53, !223, !DIExpression(), !233)
    #dbg_value(i64 3, !224, !DIExpression(), !233)
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 48, !dbg !276
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !277
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef %55, float noundef %13) #12, !dbg !264
  call void @Vec4_Add(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef %0) #12, !dbg !267
  store float 1.000000e+00, ptr %19, align 4, !dbg !284, !DIAssignID !269
    #dbg_assign(float 1.000000e+00, !209, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !269, ptr %19, !DIExpression(), !233)
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 48, !dbg !279
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !280
  %58 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !270
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 320, !dbg !271
  %60 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !272
  %61 = call i32 @Mtx_ProjectPoint(ptr noundef %57, ptr noundef %60, ptr noundef nonnull %2) #12, !dbg !273
  %62 = getelementptr inbounds nuw i8, ptr %5, i64 56, !dbg !274
  %63 = load i32, ptr %62, align 8, !dbg !274
  %64 = icmp sgt i32 %63, 0, !dbg !275
  %65 = zext i1 %64 to i32, !dbg !275
    #dbg_value(!DIArgList(i32 %53, i32 %65), !223, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !233)
    #dbg_value(i64 4, !224, !DIExpression(), !233)
  %66 = or i32 %53, %65, !dbg !285
  %67 = icmp eq i32 %66, 0, !dbg !285
  br i1 %67, label %177, label %68, !dbg !287

68:                                               ; preds = %1
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !288
  %70 = load ptr addrspace(271), ptr %69, align 4, !dbg !288
  %71 = addrspacecast ptr addrspace(271) %70 to ptr, !dbg !290
    #dbg_value(ptr %71, !291, !DIExpression(), !314)
    #dbg_value(i32 11520, !297, !DIExpression(), !314)
    #dbg_value(i32 10752, !298, !DIExpression(), !314)
  %72 = load ptr addrspace(271), ptr @gEftBurst, align 4, !dbg !316
    #dbg_value(ptr addrspace(271) %72, !299, !DIExpression(), !314)
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 560, !dbg !317
  %74 = load ptr addrspace(271), ptr addrspace(271) %73, align 4, !dbg !317
  %75 = icmp eq ptr addrspace(271) %74, %70, !dbg !319
  br i1 %75, label %79, label %76, !dbg !320

76:                                               ; preds = %68
  store ptr addrspace(271) %70, ptr addrspace(271) %73, align 4, !dbg !321
  %77 = icmp eq ptr %71, null, !dbg !323
  br i1 %77, label %79, label %78, !dbg !325

78:                                               ; preds = %76
  call void @Tex_Upload(ptr noundef nonnull %71, i32 noundef 11520, i32 noundef 10752) #12, !dbg !326
  br label %79, !dbg !328

79:                                               ; preds = %68, %76, %78
  %80 = call ptr @Dma_BeginDirect() #12, !dbg !329
  %81 = addrspacecast ptr %80 to ptr addrspace(271), !dbg !330
    #dbg_value(ptr addrspace(271) %81, !221, !DIExpression(), !233)
  store i64 1152921504606879748, ptr addrspace(271) %81, align 8, !dbg !331
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 8, !dbg !332
  store i64 14, ptr addrspace(271) %82, align 8, !dbg !333
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 16, !dbg !334
    #dbg_value(ptr addrspace(271) %83, !221, !DIExpression(), !233)
  store i64 5117051104, ptr addrspace(271) %83, align 8, !dbg !335
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 24, !dbg !336
  store i64 78, ptr addrspace(271) %84, align 8, !dbg !337
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 32, !dbg !338
    #dbg_value(ptr addrspace(271) %85, !221, !DIExpression(), !233)
  store i64 72, ptr addrspace(271) %85, align 8, !dbg !339
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 40, !dbg !340
  store i64 66, ptr addrspace(271) %86, align 8, !dbg !341
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 48, !dbg !342
    #dbg_value(ptr addrspace(271) %87, !221, !DIExpression(), !233)
  %88 = load ptr addrspace(271), ptr %69, align 4, !dbg !343
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 48, !dbg !344
  %90 = load i64, ptr addrspace(271) %89, align 8, !dbg !344
  %91 = or i64 %90, 1477760807611648, !dbg !345
  store i64 %91, ptr addrspace(271) %87, align 8, !dbg !346
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 56, !dbg !347
  store i64 6, ptr addrspace(271) %92, align 8, !dbg !348
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 64, !dbg !349
    #dbg_value(ptr addrspace(271) %93, !221, !DIExpression(), !233)
  store i64 471043, ptr addrspace(271) %93, align 8, !dbg !350
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 72, !dbg !351
  store i64 71, ptr addrspace(271) %94, align 8, !dbg !352
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 80, !dbg !353
    #dbg_value(ptr addrspace(271) %95, !221, !DIExpression(), !233)
  store i64 2594073385365438465, ptr addrspace(271) %95, align 8, !dbg !354
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 88, !dbg !355
  store i64 16, ptr addrspace(271) %96, align 8, !dbg !356
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 96, !dbg !357
    #dbg_value(ptr addrspace(271) %97, !221, !DIExpression(), !233)
  store i64 84, ptr addrspace(271) %97, align 8, !dbg !358
  %98 = shl nsw i32 %16, 1, !dbg !359
  %99 = icmp slt i32 %18, %98, !dbg !361
  %100 = sub nsw i32 %18, %16
  %101 = select i1 %99, i32 %100, i32 %16, !dbg !362
  %102 = shl nsw i32 %101, 4, !dbg !363
  %103 = sdiv i32 %102, %18, !dbg !363
  %104 = sext i32 %103 to i64, !dbg !363
  %105 = shl nsw i64 %104, 24, !dbg !363
  %106 = or i64 %105, 4575657221416845440, !dbg !363
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 104, !dbg !363
  store i64 %106, ptr addrspace(271) %107, align 8, !dbg !363
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 112, !dbg !364
    #dbg_value(ptr addrspace(271) %108, !221, !DIExpression(), !233)
  store i64 -8935141660703031295, ptr addrspace(271) %108, align 8, !dbg !365
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 120, !dbg !366
  store i64 1381126738, ptr addrspace(271) %109, align 8, !dbg !367
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 128, !dbg !368
    #dbg_value(ptr addrspace(271) %110, !221, !DIExpression(), !233)
    #dbg_value(i64 0, !224, !DIExpression(), !233)
  %111 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !369
  %112 = load i64, ptr addrspace(271) %111, align 16, !dbg !369
  store i64 %112, ptr addrspace(271) %110, align 8, !dbg !372
  %113 = load i32, ptr addrspace(271) %14, align 16, !dbg !373
  %114 = sext i32 %113 to i64, !dbg !374
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 4, !dbg !375
  %116 = load i32, ptr addrspace(271) %115, align 4, !dbg !375
  %117 = sext i32 %116 to i64, !dbg !376
  %118 = shl nsw i64 %117, 16, !dbg !377
  %119 = or i64 %118, %114, !dbg !378
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 8, !dbg !379
  %121 = load i32, ptr addrspace(271) %120, align 8, !dbg !379
  %122 = sext i32 %121 to i64, !dbg !380
  %123 = shl nsw i64 %122, 32, !dbg !381
  %124 = or i64 %119, %123, !dbg !382
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 136, !dbg !383
  store i64 %124, ptr addrspace(271) %125, align 8, !dbg !384
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 144, !dbg !385
    #dbg_value(ptr addrspace(271) %126, !221, !DIExpression(), !233)
    #dbg_value(i64 1, !224, !DIExpression(), !233)
  %127 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !369
  %128 = load i64, ptr addrspace(271) %127, align 16, !dbg !369
  store i64 %128, ptr addrspace(271) %126, align 8, !dbg !386
  %129 = load i32, ptr addrspace(271) %30, align 16, !dbg !373
  %130 = sext i32 %129 to i64, !dbg !374
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 20, !dbg !375
  %132 = load i32, ptr addrspace(271) %131, align 4, !dbg !375
  %133 = sext i32 %132 to i64, !dbg !376
  %134 = shl nsw i64 %133, 16, !dbg !377
  %135 = or i64 %134, %130, !dbg !378
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 24, !dbg !379
  %137 = load i32, ptr addrspace(271) %136, align 8, !dbg !379
  %138 = sext i32 %137 to i64, !dbg !380
  %139 = shl nsw i64 %138, 32, !dbg !381
  %140 = or i64 %135, %139, !dbg !387
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 152, !dbg !383
  store i64 %140, ptr addrspace(271) %141, align 8, !dbg !388
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 160, !dbg !389
    #dbg_value(ptr addrspace(271) %142, !221, !DIExpression(), !233)
    #dbg_value(i64 2, !224, !DIExpression(), !233)
  %143 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !390
  %144 = addrspacecast ptr %143 to ptr addrspace(271), !dbg !369
  %145 = load i64, ptr addrspace(271) %144, align 16, !dbg !369
  store i64 %145, ptr addrspace(271) %142, align 8, !dbg !391
  %146 = load i32, ptr addrspace(271) %43, align 16, !dbg !373
  %147 = sext i32 %146 to i64, !dbg !374
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 36, !dbg !375
  %149 = load i32, ptr addrspace(271) %148, align 4, !dbg !375
  %150 = sext i32 %149 to i64, !dbg !376
  %151 = shl nsw i64 %150, 16, !dbg !377
  %152 = or i64 %151, %147, !dbg !378
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 40, !dbg !379
  %154 = load i32, ptr addrspace(271) %153, align 8, !dbg !379
  %155 = sext i32 %154 to i64, !dbg !380
  %156 = shl nsw i64 %155, 32, !dbg !381
  %157 = or i64 %152, %156, !dbg !392
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 168, !dbg !383
  store i64 %157, ptr addrspace(271) %158, align 8, !dbg !393
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 176, !dbg !394
    #dbg_value(ptr addrspace(271) %159, !221, !DIExpression(), !233)
    #dbg_value(i64 3, !224, !DIExpression(), !233)
  %160 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !369
  %161 = load i64, ptr addrspace(271) %160, align 16, !dbg !369
  store i64 %161, ptr addrspace(271) %159, align 8, !dbg !395
  %162 = load i32, ptr addrspace(271) %56, align 16, !dbg !373
  %163 = sext i32 %162 to i64, !dbg !374
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 52, !dbg !375
  %165 = load i32, ptr addrspace(271) %164, align 4, !dbg !375
  %166 = sext i32 %165 to i64, !dbg !376
  %167 = shl nsw i64 %166, 16, !dbg !377
  %168 = or i64 %167, %163, !dbg !378
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 56, !dbg !379
  %170 = load i32, ptr addrspace(271) %169, align 8, !dbg !379
  %171 = sext i32 %170 to i64, !dbg !380
  %172 = shl nsw i64 %171, 32, !dbg !381
  %173 = or i64 %168, %172, !dbg !396
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 184, !dbg !383
  store i64 %173, ptr addrspace(271) %174, align 8, !dbg !397
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 192, !dbg !398
    #dbg_value(ptr addrspace(271) %175, !221, !DIExpression(), !233)
    #dbg_value(i64 4, !224, !DIExpression(), !233)
  %176 = addrspacecast ptr addrspace(271) %175 to ptr, !dbg !399
  call void @Dma_EndDirect(ptr noundef %176) #12, !dbg !400
  br label %177, !dbg !401

177:                                              ; preds = %79, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !402
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !402
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !402
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !402
  ret void, !dbg !403
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #2

; Function Attrs: noimplicitfloat
declare !dbg !404 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !407 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !411 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !414 dso_local i32 @Mtx_ProjectPoint(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBurst_SetTexture(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !292 {
    #dbg_value(ptr %0, !291, !DIExpression(), !425)
    #dbg_value(i32 %1, !297, !DIExpression(), !425)
    #dbg_value(i32 %2, !298, !DIExpression(), !425)
  %4 = load ptr addrspace(271), ptr @gEftBurst, align 4, !dbg !426
    #dbg_value(ptr addrspace(271) %4, !299, !DIExpression(), !425)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 560, !dbg !427
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !427
  %7 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !428
  %8 = icmp eq ptr addrspace(271) %6, %7, !dbg !429
  br i1 %8, label %12, label %9, !dbg !430

9:                                                ; preds = %3
  store ptr addrspace(271) %7, ptr addrspace(271) %5, align 4, !dbg !431
  %10 = icmp eq ptr %0, null, !dbg !432
  br i1 %10, label %12, label %11, !dbg !433

11:                                               ; preds = %9
  tail call void @Tex_Upload(ptr noundef nonnull %0, i32 noundef %1, i32 noundef %2) #12, !dbg !434
  br label %12, !dbg !435

12:                                               ; preds = %9, %11, %3
  ret void, !dbg !436
}

; Function Attrs: noimplicitfloat
declare !dbg !437 dso_local ptr @Dma_BeginDirect() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !442 dso_local void @Dma_EndDirect(ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBurst_DrawQuadRot(ptr noundef %0) #0 !dbg !445 {
  %2 = alloca [4 x float], align 16, !DIAssignID !466
    #dbg_assign(i1 poison, !448, !DIExpression(), !466, ptr %2, !DIExpression(), !467)
  %3 = alloca [4 x [4 x float]], align 16, !DIAssignID !468
    #dbg_assign(i1 poison, !449, !DIExpression(), !468, ptr %3, !DIExpression(), !467)
  %4 = alloca [4 x [4 x i32]], align 16, !DIAssignID !469
    #dbg_assign(i1 poison, !451, !DIExpression(), !469, ptr %4, !DIExpression(), !467)
  %5 = alloca %struct.Mtx44, align 4, !DIAssignID !470
    #dbg_assign(i1 poison, !452, !DIExpression(), !470, ptr %5, !DIExpression(), !467)
  %6 = alloca %struct.Mtx44, align 4, !DIAssignID !471
    #dbg_assign(i1 poison, !453, !DIExpression(), !471, ptr %6, !DIExpression(), !467)
    #dbg_value(ptr %0, !447, !DIExpression(), !467)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !472
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !473
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %3, ptr noundef nonnull align 16 dereferenceable(64) @__const.EftBurst_DrawQuadRot.corner, i64 64, i1 false), !dbg !474, !DIAssignID !475
    #dbg_assign(i1 poison, !449, !DIExpression(), !475, ptr %3, !DIExpression(), !467)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !476
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !477
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !478
    #dbg_value(i32 0, !459, !DIExpression(), !467)
  %7 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !479
    #dbg_value(ptr addrspace(271) %7, !465, !DIExpression(), !467)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !480
  %9 = load i32, ptr %8, align 4, !dbg !481
    #dbg_value(i32 %9, !456, !DIExpression(), !467)
  %10 = and i32 %9, 16, !dbg !482
    #dbg_value(i32 %10, !464, !DIExpression(), !467)
  %11 = and i32 %9, 32, !dbg !483
    #dbg_value(i32 %11, !462, !DIExpression(), !467)
  %12 = and i32 %9, 128, !dbg !484
    #dbg_value(i32 %12, !463, !DIExpression(), !467)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !485
  %14 = load float, ptr %13, align 4, !dbg !486
    #dbg_value(float %14, !457, !DIExpression(), !467)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !487
  %16 = load i32, ptr %15, align 4, !dbg !488
    #dbg_value(i32 %16, !458, !DIExpression(), !467)
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !489
  %18 = load i32, ptr %17, align 4, !dbg !490
    #dbg_value(i32 %18, !460, !DIExpression(), !467)
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !491
  %20 = load i32, ptr %19, align 4, !dbg !492
    #dbg_value(i32 %20, !461, !DIExpression(), !467)
    #dbg_value(i32 0, !455, !DIExpression(), !467)
  %21 = icmp eq i32 %10, 0
  %22 = icmp eq i32 %11, 0
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %24 = icmp eq i32 %12, 0
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 36
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %28 = getelementptr inbounds nuw i8, ptr %2, i64 12
  br label %29, !dbg !493

29:                                               ; preds = %1, %45
  %30 = phi i64 [ 0, %1 ], [ %59, %45 ]
  %31 = phi i32 [ 0, %1 ], [ %58, %45 ]
    #dbg_value(i64 %30, !455, !DIExpression(), !467)
    #dbg_value(i32 %31, !459, !DIExpression(), !467)
  %32 = getelementptr inbounds nuw [4 x float], ptr %3, i64 %30, !dbg !494
  call void @Vec4_Copy(ptr noundef nonnull %2, ptr noundef nonnull %32) #12, !dbg !497
  br i1 %21, label %36, label %33, !dbg !498

33:                                               ; preds = %29
  %34 = load float, ptr %2, align 16, !dbg !500
  %35 = fmul float %14, %34, !dbg !502
  store float %35, ptr %2, align 16, !dbg !503, !DIAssignID !504
    #dbg_assign(float %35, !448, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !504, ptr %2, !DIExpression(), !467)
  br label %36, !dbg !505

36:                                               ; preds = %33, %29
  br i1 %22, label %40, label %37, !dbg !506

37:                                               ; preds = %36
  %38 = load float, ptr %23, align 4, !dbg !508
  %39 = fmul float %14, %38, !dbg !510
  store float %39, ptr %23, align 4, !dbg !511, !DIAssignID !512
    #dbg_assign(float %39, !448, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !512, ptr %23, !DIExpression(), !467)
  br label %40, !dbg !513

40:                                               ; preds = %37, %36
  br i1 %24, label %45, label %41, !dbg !514

41:                                               ; preds = %40
  call void @Mtx_StoreIdentity(ptr noundef nonnull %5) #12, !dbg !516
  %42 = load float, ptr %26, align 4, !dbg !518
  call void @Mtx_RotateY(ptr noundef nonnull %5, ptr noundef nonnull %5, float noundef %42) #12, !dbg !519
  call void @Mtx_StoreIdentity(ptr noundef nonnull %6) #12, !dbg !520
  %43 = load float, ptr %27, align 4, !dbg !521
  call void @Mtx_RotateZ(ptr noundef nonnull %6, ptr noundef nonnull %6, float noundef %43) #12, !dbg !522
  call void @Mtx_Mul(ptr noundef nonnull %5, ptr noundef nonnull %6, ptr noundef nonnull %5) #12, !dbg !523
  call void @Mtx_StoreIdentity(ptr noundef nonnull %6) #12, !dbg !524
  %44 = load float, ptr %25, align 4, !dbg !525
  call void @Mtx_RotateY(ptr noundef nonnull %6, ptr noundef nonnull %6, float noundef %44) #12, !dbg !526
  call void @Mtx_Mul(ptr noundef nonnull %5, ptr noundef nonnull %5, ptr noundef nonnull %6) #12, !dbg !527
  call void @Mtx_MulVec4(ptr noundef nonnull %2, ptr noundef nonnull %5, ptr noundef nonnull %2) #12, !dbg !528
  br label %45, !dbg !529

45:                                               ; preds = %41, %40
  call void @Vec4_Add(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef %0) #12, !dbg !530
  store float 1.000000e+00, ptr %28, align 4, !dbg !531, !DIAssignID !532
    #dbg_assign(float 1.000000e+00, !448, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !532, ptr %28, !DIExpression(), !467)
  %46 = trunc nuw nsw i64 %30 to i32, !dbg !533
  %47 = getelementptr inbounds nuw [4 x i32], ptr addrspace(271) %7, i32 %46, !dbg !533
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !534
  %49 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !535
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 320, !dbg !536
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !537
  %52 = call i32 @Mtx_ProjectPoint(ptr noundef %48, ptr noundef %51, ptr noundef nonnull %2) #12, !dbg !538
  %53 = getelementptr inbounds nuw [4 x i32], ptr %4, i64 %30, !dbg !539
  %54 = getelementptr inbounds nuw i8, ptr %53, i64 8, !dbg !539
  %55 = load i32, ptr %54, align 8, !dbg !539
  %56 = icmp sgt i32 %55, 0, !dbg !540
  %57 = zext i1 %56 to i32, !dbg !540
  %58 = add nuw nsw i32 %31, %57, !dbg !541
    #dbg_value(i32 %58, !459, !DIExpression(), !467)
  %59 = add nuw nsw i64 %30, 1, !dbg !542
    #dbg_value(i64 %59, !455, !DIExpression(), !467)
  %60 = icmp eq i64 %59, 4, !dbg !543
  br i1 %60, label %61, label %29, !dbg !544, !llvm.loop !545

61:                                               ; preds = %45
  %62 = icmp eq i32 %58, 0, !dbg !548
  br i1 %62, label %181, label %63, !dbg !550

63:                                               ; preds = %61
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !551
  %65 = load ptr addrspace(271), ptr %64, align 4, !dbg !551
  %66 = addrspacecast ptr addrspace(271) %65 to ptr, !dbg !553
    #dbg_value(ptr %66, !291, !DIExpression(), !554)
    #dbg_value(i32 11520, !297, !DIExpression(), !554)
    #dbg_value(i32 10752, !298, !DIExpression(), !554)
  %67 = load ptr addrspace(271), ptr @gEftBurst, align 4, !dbg !556
    #dbg_value(ptr addrspace(271) %67, !299, !DIExpression(), !554)
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 560, !dbg !557
  %69 = load ptr addrspace(271), ptr addrspace(271) %68, align 4, !dbg !557
  %70 = icmp eq ptr addrspace(271) %69, %65, !dbg !558
  br i1 %70, label %74, label %71, !dbg !559

71:                                               ; preds = %63
  store ptr addrspace(271) %65, ptr addrspace(271) %68, align 4, !dbg !560
  %72 = icmp eq ptr %66, null, !dbg !561
  br i1 %72, label %74, label %73, !dbg !562

73:                                               ; preds = %71
  call void @Tex_Upload(ptr noundef nonnull %66, i32 noundef 11520, i32 noundef 10752) #12, !dbg !563
  br label %74, !dbg !564

74:                                               ; preds = %63, %71, %73
  %75 = call ptr @Dma_BeginDirect() #12, !dbg !565
  %76 = addrspacecast ptr %75 to ptr addrspace(271), !dbg !566
    #dbg_value(ptr addrspace(271) %76, !454, !DIExpression(), !467)
  store i64 1152921504606879748, ptr addrspace(271) %76, align 8, !dbg !567
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 8, !dbg !568
  store i64 14, ptr addrspace(271) %77, align 8, !dbg !569
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 16, !dbg !570
    #dbg_value(ptr addrspace(271) %78, !454, !DIExpression(), !467)
  store i64 5117051104, ptr addrspace(271) %78, align 8, !dbg !571
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 24, !dbg !572
  store i64 78, ptr addrspace(271) %79, align 8, !dbg !573
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 32, !dbg !574
    #dbg_value(ptr addrspace(271) %80, !454, !DIExpression(), !467)
  %81 = load i32, ptr %8, align 4, !dbg !575
  %82 = and i32 %81, 8, !dbg !577
  %83 = icmp eq i32 %82, 0, !dbg !578
  %84 = select i1 %83, i64 72, i64 68, !dbg !579
  store i64 %84, ptr addrspace(271) %80, align 8, !dbg !580
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 40, !dbg !580
  store i64 66, ptr addrspace(271) %85, align 8, !dbg !580
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 48, !dbg !580
    #dbg_value(ptr addrspace(271) %86, !454, !DIExpression(), !467)
  %87 = load ptr addrspace(271), ptr %64, align 4, !dbg !581
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 48, !dbg !582
  %89 = load i64, ptr addrspace(271) %88, align 8, !dbg !582
  %90 = or i64 %89, 1477760807611648, !dbg !583
  store i64 %90, ptr addrspace(271) %86, align 8, !dbg !584
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 56, !dbg !585
  store i64 6, ptr addrspace(271) %91, align 8, !dbg !586
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 64, !dbg !587
    #dbg_value(ptr addrspace(271) %92, !454, !DIExpression(), !467)
  store i64 471043, ptr addrspace(271) %92, align 8, !dbg !588
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 72, !dbg !589
  store i64 71, ptr addrspace(271) %93, align 8, !dbg !590
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 80, !dbg !591
    #dbg_value(ptr addrspace(271) %94, !454, !DIExpression(), !467)
  store i64 2594073385365438465, ptr addrspace(271) %94, align 8, !dbg !592
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 88, !dbg !593
  store i64 16, ptr addrspace(271) %95, align 8, !dbg !594
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 96, !dbg !595
    #dbg_value(ptr addrspace(271) %96, !454, !DIExpression(), !467)
  store i64 84, ptr addrspace(271) %96, align 8, !dbg !596
  %97 = and i32 %9, 64, !dbg !597
  %98 = icmp eq i32 %97, 0, !dbg !599
  br i1 %98, label %109, label %99, !dbg !600

99:                                               ; preds = %74
  %100 = getelementptr inbounds nuw i8, ptr %0, i64 92, !dbg !601
  %101 = load i32, ptr %100, align 4, !dbg !601
  %102 = zext i32 %101 to i64, !dbg !603
  %103 = mul nsw i32 %20, %16, !dbg !604
  %104 = sdiv i32 %103, %18, !dbg !605
  %105 = sext i32 %104 to i64, !dbg !606
  %106 = shl nsw i64 %105, 24, !dbg !607
  %107 = or i64 %106, %102, !dbg !608
  %108 = or i64 %107, 4575657221408423936, !dbg !608
  br label %115, !dbg !609

109:                                              ; preds = %74
  %110 = mul nsw i32 %20, %16, !dbg !610
  %111 = sdiv i32 %110, %18, !dbg !612
  %112 = sext i32 %111 to i64, !dbg !613
  %113 = shl nsw i64 %112, 24, !dbg !614
  %114 = or i64 %113, 4575657221416833104, !dbg !615
  br label %115

115:                                              ; preds = %109, %99
  %116 = phi i64 [ %114, %109 ], [ %108, %99 ], !dbg !616
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 104, !dbg !616
  store i64 %116, ptr addrspace(271) %117, align 8, !dbg !616
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 112, !dbg !617
    #dbg_value(ptr addrspace(271) %118, !454, !DIExpression(), !467)
  store i64 2594073385365438468, ptr addrspace(271) %118, align 8, !dbg !618
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 120, !dbg !619
  store i64 82, ptr addrspace(271) %119, align 8, !dbg !620
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 128, !dbg !621
    #dbg_value(ptr addrspace(271) %120, !454, !DIExpression(), !467)
    #dbg_value(i64 0, !455, !DIExpression(), !467)
  store i64 0, ptr addrspace(271) %120, align 8, !dbg !622
  %121 = load i32, ptr %4, align 16, !dbg !625
  %122 = sext i32 %121 to i64, !dbg !626
  %123 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !627
  %124 = load i32, ptr %123, align 4, !dbg !627
  %125 = sext i32 %124 to i64, !dbg !628
  %126 = shl nsw i64 %125, 16, !dbg !629
  %127 = or i64 %126, %122, !dbg !630
  %128 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !631
  %129 = load i32, ptr %128, align 8, !dbg !631
  %130 = sext i32 %129 to i64, !dbg !632
  %131 = shl nsw i64 %130, 32, !dbg !633
  %132 = or i64 %127, %131, !dbg !634
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 136, !dbg !635
  store i64 %132, ptr addrspace(271) %133, align 8, !dbg !636
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 144, !dbg !637
    #dbg_value(ptr addrspace(271) %134, !454, !DIExpression(), !467)
    #dbg_value(i64 1, !455, !DIExpression(), !467)
  store i64 1065353216, ptr addrspace(271) %134, align 8, !dbg !638
  %135 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !625
  %136 = load i32, ptr %135, align 16, !dbg !625
  %137 = sext i32 %136 to i64, !dbg !626
  %138 = getelementptr inbounds nuw i8, ptr %4, i64 20, !dbg !627
  %139 = load i32, ptr %138, align 4, !dbg !627
  %140 = sext i32 %139 to i64, !dbg !628
  %141 = shl nsw i64 %140, 16, !dbg !629
  %142 = or i64 %141, %137, !dbg !630
  %143 = getelementptr inbounds nuw i8, ptr %4, i64 24, !dbg !631
  %144 = load i32, ptr %143, align 8, !dbg !631
  %145 = sext i32 %144 to i64, !dbg !632
  %146 = shl nsw i64 %145, 32, !dbg !633
  %147 = or i64 %142, %146, !dbg !639
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 152, !dbg !635
  store i64 %147, ptr addrspace(271) %148, align 8, !dbg !640
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 160, !dbg !641
    #dbg_value(ptr addrspace(271) %149, !454, !DIExpression(), !467)
    #dbg_value(i64 2, !455, !DIExpression(), !467)
  store i64 4575657221408423936, ptr addrspace(271) %149, align 8, !dbg !642
  %150 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !625
  %151 = load i32, ptr %150, align 16, !dbg !625
  %152 = sext i32 %151 to i64, !dbg !626
  %153 = getelementptr inbounds nuw i8, ptr %4, i64 36, !dbg !627
  %154 = load i32, ptr %153, align 4, !dbg !627
  %155 = sext i32 %154 to i64, !dbg !628
  %156 = shl nsw i64 %155, 16, !dbg !629
  %157 = or i64 %156, %152, !dbg !630
  %158 = getelementptr inbounds nuw i8, ptr %4, i64 40, !dbg !631
  %159 = load i32, ptr %158, align 8, !dbg !631
  %160 = sext i32 %159 to i64, !dbg !632
  %161 = shl nsw i64 %160, 32, !dbg !633
  %162 = or i64 %157, %161, !dbg !643
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 168, !dbg !635
  store i64 %162, ptr addrspace(271) %163, align 8, !dbg !644
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 176, !dbg !645
    #dbg_value(ptr addrspace(271) %164, !454, !DIExpression(), !467)
    #dbg_value(i64 3, !455, !DIExpression(), !467)
  store i64 4575657222473777152, ptr addrspace(271) %164, align 8, !dbg !646
  %165 = getelementptr inbounds nuw i8, ptr %4, i64 48, !dbg !625
  %166 = load i32, ptr %165, align 16, !dbg !625
  %167 = sext i32 %166 to i64, !dbg !626
  %168 = getelementptr inbounds nuw i8, ptr %4, i64 52, !dbg !627
  %169 = load i32, ptr %168, align 4, !dbg !627
  %170 = sext i32 %169 to i64, !dbg !628
  %171 = shl nsw i64 %170, 16, !dbg !629
  %172 = or i64 %171, %167, !dbg !630
  %173 = getelementptr inbounds nuw i8, ptr %4, i64 56, !dbg !631
  %174 = load i32, ptr %173, align 8, !dbg !631
  %175 = sext i32 %174 to i64, !dbg !632
  %176 = shl nsw i64 %175, 32, !dbg !633
  %177 = or i64 %172, %176, !dbg !647
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 184, !dbg !635
  store i64 %177, ptr addrspace(271) %178, align 8, !dbg !648
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 192, !dbg !649
    #dbg_value(ptr addrspace(271) %179, !454, !DIExpression(), !467)
    #dbg_value(i64 4, !455, !DIExpression(), !467)
  %180 = addrspacecast ptr addrspace(271) %179 to ptr, !dbg !650
  call void @Dma_EndDirect(ptr noundef %180) #12, !dbg !651
  br label %181, !dbg !652

181:                                              ; preds = %115, %61
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !653
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !653
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !653
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !653
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !653
  ret void, !dbg !654
}

; Function Attrs: noimplicitfloat
declare !dbg !655 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !658 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !661 dso_local void @Mtx_RotateY(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !664 dso_local void @Mtx_RotateZ(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !665 dso_local void @Mtx_Mul(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !668 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBurst_DrawSprite(ptr noundef %0) #0 !dbg !671 {
  %2 = alloca [4 x float], align 16, !DIAssignID !690
    #dbg_assign(i1 poison, !674, !DIExpression(), !690, ptr %2, !DIExpression(), !691)
  %3 = alloca [2 x [4 x float]], align 16, !DIAssignID !692
    #dbg_assign(i1 poison, !675, !DIExpression(), !692, ptr %3, !DIExpression(), !691)
    #dbg_assign(i1 poison, !678, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !693, ptr poison, !DIExpression(), !691)
    #dbg_assign(i1 poison, !678, !DIExpression(DW_OP_LLVM_fragment, 192, 64), !694, ptr poison, !DIExpression(), !691)
  %4 = alloca [2 x [4 x i32]], align 16, !DIAssignID !695
    #dbg_assign(i1 poison, !679, !DIExpression(), !695, ptr %4, !DIExpression(), !691)
  %5 = alloca %struct.Mtx44, align 4, !DIAssignID !696
    #dbg_assign(i1 poison, !681, !DIExpression(), !696, ptr %5, !DIExpression(), !691)
    #dbg_value(ptr %0, !673, !DIExpression(), !691)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !697
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !698
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %3, ptr noundef nonnull align 16 dereferenceable(32) @__const.EftBurst_DrawSprite.corner, i64 32, i1 false), !dbg !699, !DIAssignID !700
    #dbg_assign(i1 poison, !675, !DIExpression(), !700, ptr %3, !DIExpression(), !691)
    #dbg_value(i32 0, !678, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !691)
    #dbg_value(i32 0, !678, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !691)
    #dbg_assign(i1 poison, !678, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !701, ptr poison, !DIExpression(), !691)
    #dbg_value(i32 1065353216, !678, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !691)
    #dbg_value(i32 1065353216, !678, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !691)
    #dbg_assign(i1 poison, !678, !DIExpression(DW_OP_LLVM_fragment, 192, 64), !702, ptr poison, !DIExpression(), !691)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !703
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !704
    #dbg_value(i32 0, !684, !DIExpression(), !691)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !705
  %7 = load float, ptr %6, align 4, !dbg !706
    #dbg_value(float %7, !685, !DIExpression(), !691)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !707
  %9 = load i32, ptr %8, align 4, !dbg !708
    #dbg_value(i32 %9, !686, !DIExpression(), !691)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !709
  %11 = load i32, ptr %10, align 4, !dbg !710
    #dbg_value(i32 %11, !688, !DIExpression(), !691)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !711
  %13 = load i32, ptr %12, align 4, !dbg !712
    #dbg_value(i32 %13, !687, !DIExpression(), !691)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !713
  %15 = load i32, ptr %14, align 4, !dbg !714
    #dbg_value(i32 %15, !689, !DIExpression(), !691)
  %16 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !715
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 64, !dbg !716
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !717
  call void @Mtx_Transpose(ptr noundef nonnull %5, ptr noundef %18) #12, !dbg !718
    #dbg_value(i32 0, !683, !DIExpression(), !691)
    #dbg_value(i32 0, !684, !DIExpression(), !691)
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 12
    #dbg_value(i64 0, !683, !DIExpression(), !691)
    #dbg_value(i32 0, !684, !DIExpression(), !691)
  call void @Mtx_MulVec4(ptr noundef nonnull %2, ptr noundef nonnull %5, ptr noundef nonnull %3) #12, !dbg !719
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %7) #12, !dbg !722
  call void @Vec4_Add(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef %0) #12, !dbg !723
  store float 1.000000e+00, ptr %19, align 4, !dbg !724, !DIAssignID !725
    #dbg_assign(float 1.000000e+00, !674, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !725, ptr %19, !DIExpression(), !691)
  %20 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !726
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 320, !dbg !727
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !728
  %23 = call i32 @Mtx_ProjectPoint(ptr noundef nonnull %4, ptr noundef %22, ptr noundef nonnull %2) #12, !dbg !729
  %24 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !730
  %25 = load i32, ptr %24, align 8, !dbg !730
  %26 = icmp slt i32 %25, 1, !dbg !731
    #dbg_value(i1 %26, !684, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !691)
    #dbg_value(i64 1, !683, !DIExpression(), !691)
  %27 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !732
  call void @Mtx_MulVec4(ptr noundef nonnull %2, ptr noundef nonnull %5, ptr noundef nonnull %27) #12, !dbg !719
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %7) #12, !dbg !722
  call void @Vec4_Add(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef %0) #12, !dbg !723
  store float 1.000000e+00, ptr %19, align 4, !dbg !733, !DIAssignID !725
    #dbg_assign(float 1.000000e+00, !674, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !725, ptr %19, !DIExpression(), !691)
  %28 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !734
  %29 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !726
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 320, !dbg !727
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !728
  %32 = call i32 @Mtx_ProjectPoint(ptr noundef nonnull %28, ptr noundef %31, ptr noundef nonnull %2) #12, !dbg !729
  %33 = getelementptr inbounds nuw i8, ptr %4, i64 24, !dbg !730
  %34 = load i32, ptr %33, align 8, !dbg !730
  %35 = icmp slt i32 %34, 1, !dbg !731
    #dbg_value(!DIArgList(i1 %26, i1 %35), !684, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_arg, 1, DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_plus, DW_OP_stack_value), !691)
    #dbg_value(i64 2, !683, !DIExpression(), !691)
  %36 = and i1 %26, %35, !dbg !735
  br i1 %36, label %125, label %37, !dbg !737

37:                                               ; preds = %1
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !738
  %39 = load ptr addrspace(271), ptr %38, align 4, !dbg !738
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !740
    #dbg_value(ptr %40, !291, !DIExpression(), !741)
    #dbg_value(i32 11520, !297, !DIExpression(), !741)
    #dbg_value(i32 10752, !298, !DIExpression(), !741)
  %41 = load ptr addrspace(271), ptr @gEftBurst, align 4, !dbg !743
    #dbg_value(ptr addrspace(271) %41, !299, !DIExpression(), !741)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 560, !dbg !744
  %43 = load ptr addrspace(271), ptr addrspace(271) %42, align 4, !dbg !744
  %44 = icmp eq ptr addrspace(271) %43, %39, !dbg !745
  br i1 %44, label %48, label %45, !dbg !746

45:                                               ; preds = %37
  store ptr addrspace(271) %39, ptr addrspace(271) %42, align 4, !dbg !747
  %46 = icmp eq ptr %40, null, !dbg !748
  br i1 %46, label %48, label %47, !dbg !749

47:                                               ; preds = %45
  call void @Tex_Upload(ptr noundef nonnull %40, i32 noundef 11520, i32 noundef 10752) #12, !dbg !750
  br label %48, !dbg !751

48:                                               ; preds = %37, %45, %47
  %49 = call ptr @Dma_BeginDirect() #12, !dbg !752
  %50 = addrspacecast ptr %49 to ptr addrspace(271), !dbg !753
    #dbg_value(ptr addrspace(271) %50, !682, !DIExpression(), !691)
  store i64 1152921504606879748, ptr addrspace(271) %50, align 8, !dbg !754
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 8, !dbg !755
  store i64 14, ptr addrspace(271) %51, align 8, !dbg !756
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 16, !dbg !757
    #dbg_value(ptr addrspace(271) %52, !682, !DIExpression(), !691)
  store i64 5117051104, ptr addrspace(271) %52, align 8, !dbg !758
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 24, !dbg !759
  store i64 78, ptr addrspace(271) %53, align 8, !dbg !760
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 32, !dbg !761
    #dbg_value(ptr addrspace(271) %54, !682, !DIExpression(), !691)
  %55 = and i32 %15, 8, !dbg !762
  %56 = icmp eq i32 %55, 0, !dbg !764
    #dbg_value(ptr addrspace(271) %50, !682, !DIExpression(DW_OP_plus_uconst, 48, DW_OP_stack_value), !691)
    #dbg_value(ptr addrspace(271) %50, !682, !DIExpression(DW_OP_plus_uconst, 48, DW_OP_stack_value), !691)
  br i1 %56, label %59, label %57, !dbg !765

57:                                               ; preds = %48
  store i64 68, ptr addrspace(271) %54, align 8, !dbg !766
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 40, !dbg !768
  store i64 66, ptr addrspace(271) %58, align 8, !dbg !769
  br label %65, !dbg !770

59:                                               ; preds = %48
  %60 = and i32 %15, 256, !dbg !771
  %61 = icmp eq i32 %60, 0, !dbg !773
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 40, !dbg !774
    #dbg_value(ptr addrspace(271) %50, !682, !DIExpression(DW_OP_plus_uconst, 48, DW_OP_stack_value), !691)
  br i1 %61, label %64, label %63, !dbg !775

63:                                               ; preds = %59
  store i64 66, ptr addrspace(271) %54, align 8, !dbg !776
  store i64 66, ptr addrspace(271) %62, align 8, !dbg !778
  br label %65, !dbg !779

64:                                               ; preds = %59
  store i64 72, ptr addrspace(271) %54, align 8, !dbg !780
  store i64 66, ptr addrspace(271) %62, align 8, !dbg !782
  br label %65

65:                                               ; preds = %63, %64, %57
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 48, !dbg !783
    #dbg_value(ptr addrspace(271) %66, !682, !DIExpression(), !691)
  %67 = load ptr addrspace(271), ptr %38, align 4, !dbg !784
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 48, !dbg !785
  %69 = load i64, ptr addrspace(271) %68, align 8, !dbg !785
  %70 = or i64 %69, 1477760807611648, !dbg !786
  store i64 %70, ptr addrspace(271) %66, align 8, !dbg !787
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 56, !dbg !788
  store i64 6, ptr addrspace(271) %71, align 8, !dbg !789
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 64, !dbg !790
    #dbg_value(ptr addrspace(271) %72, !682, !DIExpression(), !691)
  store i64 208899, ptr addrspace(271) %72, align 8, !dbg !791
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 72, !dbg !792
  store i64 71, ptr addrspace(271) %73, align 8, !dbg !793
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 80, !dbg !794
    #dbg_value(ptr addrspace(271) %74, !682, !DIExpression(), !691)
  store i64 7205759403792826369, ptr addrspace(271) %74, align 8, !dbg !795
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 88, !dbg !796
  store i64 1381126672, ptr addrspace(271) %75, align 8, !dbg !797
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 96, !dbg !798
    #dbg_value(ptr addrspace(271) %76, !682, !DIExpression(), !691)
  store i64 86, ptr addrspace(271) %76, align 8, !dbg !799
  %77 = and i32 %15, 64, !dbg !800
  %78 = icmp eq i32 %77, 0, !dbg !802
  br i1 %78, label %87, label %79, !dbg !803

79:                                               ; preds = %65
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 92, !dbg !804
  %81 = load i32, ptr %80, align 4, !dbg !804
  %82 = zext i32 %81 to i64, !dbg !806
  %83 = sext i32 %13 to i64, !dbg !807
  %84 = shl nsw i64 %83, 24, !dbg !808
  %85 = or i64 %84, %82, !dbg !809
  %86 = or i64 %85, 4575657221408423936, !dbg !809
  br label %93, !dbg !810

87:                                               ; preds = %65
  %88 = mul nsw i32 %9, 80, !dbg !811
  %89 = sdiv i32 %88, %11, !dbg !813
  %90 = sext i32 %89 to i64, !dbg !814
  %91 = shl nsw i64 %90, 24, !dbg !815
  %92 = or i64 %91, 4575657221413687376, !dbg !816
  br label %93

93:                                               ; preds = %87, %79
  %94 = phi i64 [ %92, %87 ], [ %86, %79 ], !dbg !817
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 104, !dbg !817
  store i64 %94, ptr addrspace(271) %95, align 8, !dbg !817
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 112, !dbg !818
    #dbg_value(ptr addrspace(271) %96, !682, !DIExpression(), !691)
  store i64 0, ptr addrspace(271) %96, align 8, !dbg !819
  %97 = load i32, ptr %4, align 16, !dbg !820
  %98 = sext i32 %97 to i64, !dbg !821
  %99 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !822
  %100 = load i32, ptr %99, align 4, !dbg !822
  %101 = sext i32 %100 to i64, !dbg !823
  %102 = shl nsw i64 %101, 16, !dbg !824
  %103 = or i64 %102, %98, !dbg !825
  %104 = load i32, ptr %24, align 8, !dbg !826
  %105 = sext i32 %104 to i64, !dbg !827
  %106 = shl nsw i64 %105, 32, !dbg !828
  %107 = or i64 %103, %106, !dbg !829
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 120, !dbg !830
  store i64 %107, ptr addrspace(271) %108, align 8, !dbg !831
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 128, !dbg !832
    #dbg_value(ptr addrspace(271) %109, !682, !DIExpression(), !691)
  store i64 4575657222473777152, ptr addrspace(271) %109, align 8, !dbg !833
  %110 = load i32, ptr %28, align 16, !dbg !834
  %111 = sext i32 %110 to i64, !dbg !835
  %112 = getelementptr inbounds nuw i8, ptr %4, i64 20, !dbg !836
  %113 = load i32, ptr %112, align 4, !dbg !836
  %114 = sext i32 %113 to i64, !dbg !837
  %115 = shl nsw i64 %114, 16, !dbg !838
  %116 = or i64 %115, %111, !dbg !839
  %117 = getelementptr inbounds nuw i8, ptr %4, i64 24, !dbg !840
  %118 = load i32, ptr %117, align 8, !dbg !840
  %119 = sext i32 %118 to i64, !dbg !841
  %120 = shl nsw i64 %119, 32, !dbg !842
  %121 = or i64 %116, %120, !dbg !843
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 136, !dbg !844
  store i64 %121, ptr addrspace(271) %122, align 8, !dbg !845
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 144, !dbg !846
    #dbg_value(ptr addrspace(271) %123, !682, !DIExpression(), !691)
  %124 = addrspacecast ptr addrspace(271) %123 to ptr, !dbg !847
  call void @Dma_EndDirect(ptr noundef %124) #12, !dbg !848
  br label %125, !dbg !849

125:                                              ; preds = %93, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !850
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !850
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !850
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !850
  ret void, !dbg !851
}

; Function Attrs: noimplicitfloat
declare !dbg !852 dso_local void @Mtx_Transpose(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftBurst_RelocateModel(ptr noundef %0) local_unnamed_addr #4 !dbg !855 {
    #dbg_value(ptr %0, !869, !DIExpression(), !874)
    #dbg_value(i32 poison, !873, !DIExpression(), !874)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !875
  %3 = load i32, ptr %2, align 4, !dbg !875
  %4 = icmp eq i32 %3, 1, !dbg !877
  br i1 %4, label %86, label %5, !dbg !878

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !879
  %7 = load i32, ptr %6, align 4, !dbg !880
    #dbg_value(i32 %7, !873, !DIExpression(), !874)
  store i32 1, ptr %2, align 4, !dbg !881
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !883
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !883
  %10 = ptrtoint ptr %0 to i64, !dbg !884
  %11 = trunc i64 %10 to i32, !dbg !884
  %12 = getelementptr inbounds i8, ptr addrspace(271) %9, i32 %11, !dbg !885
  store ptr addrspace(271) %12, ptr %8, align 4, !dbg !886
    #dbg_value(ptr addrspace(271) %12, !870, !DIExpression(), !874)
  %13 = icmp sgt i32 %7, 0, !dbg !887
  br i1 %13, label %14, label %65, !dbg !889

14:                                               ; preds = %5
  %15 = and i32 %7, 3, !dbg !890
  %16 = icmp eq i32 %15, 0, !dbg !890
  br i1 %16, label %31, label %17, !dbg !890

17:                                               ; preds = %14, %17
  %18 = phi i32 [ %28, %17 ], [ %7, %14 ], !dbg !892
  %19 = phi ptr addrspace(271) [ %27, %17 ], [ %12, %14 ], !dbg !893
  %20 = phi i32 [ %29, %17 ], [ 0, %14 ]
    #dbg_value(ptr addrspace(271) %19, !870, !DIExpression(), !874)
    #dbg_value(i32 %18, !872, !DIExpression(), !874)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8, !dbg !894
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !894
  %23 = getelementptr inbounds i8, ptr addrspace(271) %22, i32 %11, !dbg !896
  store ptr addrspace(271) %23, ptr addrspace(271) %21, align 4, !dbg !897
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 12, !dbg !898
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !898
  %26 = getelementptr inbounds i8, ptr addrspace(271) %25, i32 %11, !dbg !899
  store ptr addrspace(271) %26, ptr addrspace(271) %24, align 4, !dbg !900
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 24, !dbg !901
    #dbg_value(ptr addrspace(271) %27, !870, !DIExpression(), !874)
  %28 = add nsw i32 %18, -1, !dbg !902
    #dbg_value(i32 %28, !872, !DIExpression(), !874)
  %29 = add i32 %20, 1, !dbg !903
  %30 = icmp eq i32 %29, %15, !dbg !903
  br i1 %30, label %31, label %17, !dbg !903, !llvm.loop !904

31:                                               ; preds = %17, %14
  %32 = phi i32 [ %7, %14 ], [ %28, %17 ]
  %33 = phi ptr addrspace(271) [ %12, %14 ], [ %27, %17 ]
  %34 = icmp ult i32 %7, 4, !dbg !890
  br i1 %34, label %65, label %35, !dbg !890

35:                                               ; preds = %31, %35
  %36 = phi i32 [ %63, %35 ], [ %32, %31 ], !dbg !892
  %37 = phi ptr addrspace(271) [ %62, %35 ], [ %33, %31 ], !dbg !893
    #dbg_value(ptr addrspace(271) %37, !870, !DIExpression(), !874)
    #dbg_value(i32 %36, !872, !DIExpression(), !874)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 8, !dbg !894
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !894
  %40 = getelementptr inbounds i8, ptr addrspace(271) %39, i32 %11, !dbg !906
  store ptr addrspace(271) %40, ptr addrspace(271) %38, align 4, !dbg !907
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 12, !dbg !898
  %42 = load ptr addrspace(271), ptr addrspace(271) %41, align 4, !dbg !898
  %43 = getelementptr inbounds i8, ptr addrspace(271) %42, i32 %11, !dbg !908
  store ptr addrspace(271) %43, ptr addrspace(271) %41, align 4, !dbg !909
    #dbg_value(ptr addrspace(271) %37, !870, !DIExpression(DW_OP_plus_uconst, 24, DW_OP_stack_value), !874)
    #dbg_value(i32 %36, !872, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !874)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 32, !dbg !894
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !894
  %46 = getelementptr inbounds i8, ptr addrspace(271) %45, i32 %11, !dbg !910
  store ptr addrspace(271) %46, ptr addrspace(271) %44, align 4, !dbg !911
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 36, !dbg !898
  %48 = load ptr addrspace(271), ptr addrspace(271) %47, align 4, !dbg !898
  %49 = getelementptr inbounds i8, ptr addrspace(271) %48, i32 %11, !dbg !912
  store ptr addrspace(271) %49, ptr addrspace(271) %47, align 4, !dbg !913
    #dbg_value(ptr addrspace(271) %37, !870, !DIExpression(DW_OP_plus_uconst, 48, DW_OP_stack_value), !874)
    #dbg_value(i32 %36, !872, !DIExpression(DW_OP_constu, 2, DW_OP_minus, DW_OP_stack_value), !874)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 56, !dbg !894
  %51 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !894
  %52 = getelementptr inbounds i8, ptr addrspace(271) %51, i32 %11, !dbg !914
  store ptr addrspace(271) %52, ptr addrspace(271) %50, align 4, !dbg !915
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 60, !dbg !898
  %54 = load ptr addrspace(271), ptr addrspace(271) %53, align 4, !dbg !898
  %55 = getelementptr inbounds i8, ptr addrspace(271) %54, i32 %11, !dbg !916
  store ptr addrspace(271) %55, ptr addrspace(271) %53, align 4, !dbg !917
    #dbg_value(ptr addrspace(271) %37, !870, !DIExpression(DW_OP_plus_uconst, 72, DW_OP_stack_value), !874)
    #dbg_value(i32 %36, !872, !DIExpression(DW_OP_constu, 3, DW_OP_minus, DW_OP_stack_value), !874)
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 80, !dbg !894
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !894
  %58 = getelementptr inbounds i8, ptr addrspace(271) %57, i32 %11, !dbg !918
  store ptr addrspace(271) %58, ptr addrspace(271) %56, align 4, !dbg !919
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 84, !dbg !898
  %60 = load ptr addrspace(271), ptr addrspace(271) %59, align 4, !dbg !898
  %61 = getelementptr inbounds i8, ptr addrspace(271) %60, i32 %11, !dbg !920
  store ptr addrspace(271) %61, ptr addrspace(271) %59, align 4, !dbg !921
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 96, !dbg !922
    #dbg_value(ptr addrspace(271) %62, !870, !DIExpression(), !874)
  %63 = add nsw i32 %36, -4, !dbg !923
    #dbg_value(i32 %63, !872, !DIExpression(), !874)
  %64 = icmp eq i32 %63, 0, !dbg !924
  br i1 %64, label %65, label %35, !dbg !925, !llvm.loop !926

65:                                               ; preds = %31, %35, %5
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !928
  %67 = load ptr addrspace(271), ptr %66, align 4, !dbg !928
  %68 = getelementptr inbounds i8, ptr addrspace(271) %67, i32 %11, !dbg !929
  store ptr addrspace(271) %68, ptr %66, align 4, !dbg !930
    #dbg_value(ptr addrspace(271) %68, !871, !DIExpression(), !874)
    #dbg_value(i32 0, !872, !DIExpression(), !874)
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %70 = load i32, ptr %69, align 4, !dbg !931
  %71 = icmp sgt i32 %70, 0, !dbg !933
  br i1 %71, label %72, label %86, !dbg !934

72:                                               ; preds = %65, %72
  %73 = phi i32 [ %83, %72 ], [ 0, %65 ]
  %74 = phi ptr addrspace(271) [ %82, %72 ], [ %68, %65 ]
    #dbg_value(i32 %73, !872, !DIExpression(), !874)
    #dbg_value(ptr addrspace(271) %74, !871, !DIExpression(), !874)
  %75 = load i32, ptr addrspace(271) %74, align 8, !dbg !935
  %76 = add nsw i32 %75, %11, !dbg !937
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 56, !dbg !938
  store i32 %76, ptr addrspace(271) %77, align 8, !dbg !939
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 4, !dbg !940
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !940
  %80 = add nsw i32 %79, %11, !dbg !941
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 60, !dbg !942
  store i32 %80, ptr addrspace(271) %81, align 4, !dbg !943
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 64, !dbg !944
    #dbg_value(ptr addrspace(271) %82, !871, !DIExpression(), !874)
  %83 = add nuw nsw i32 %73, 1, !dbg !945
    #dbg_value(i32 %83, !872, !DIExpression(), !874)
  %84 = load i32, ptr %69, align 4, !dbg !931
  %85 = icmp slt i32 %83, %84, !dbg !946
  br i1 %85, label %72, label %86, !dbg !947, !llvm.loop !948

86:                                               ; preds = %72, %65, %1
  ret void, !dbg !951
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local nonnull ptr @EftBurst_PutModelEnv(ptr noundef writeonly captures(ret: address, provenance) initializes((0, 224)) %0) local_unnamed_addr #5 !dbg !952 {
    #dbg_value(ptr %0, !956, !DIExpression(), !957)
  store i64 1152921504606879750, ptr %0, align 8, !dbg !958
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !959
  store i64 14, ptr %2, align 8, !dbg !960
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !961
    #dbg_value(ptr %3, !956, !DIExpression(), !957)
  store i64 96, ptr %3, align 8, !dbg !962
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !963
  store i64 20, ptr %4, align 8, !dbg !964
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !965
    #dbg_value(ptr %5, !956, !DIExpression(), !957)
  store i64 327693, ptr %5, align 8, !dbg !966
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !967
  store i64 71, ptr %6, align 8, !dbg !968
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !969
    #dbg_value(ptr %7, !956, !DIExpression(), !957)
  store i64 822083808, ptr %7, align 8, !dbg !970
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !971
  store i64 78, ptr %8, align 8, !dbg !972
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !973
    #dbg_value(ptr %9, !956, !DIExpression(), !957)
  store i64 68, ptr %9, align 8, !dbg !974
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !975
  store i64 66, ptr %10, align 8, !dbg !976
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !977
    #dbg_value(ptr %11, !956, !DIExpression(), !957)
  store i64 1, ptr %11, align 8, !dbg !978
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !979
  store i64 70, ptr %12, align 8, !dbg !980
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !981
    #dbg_value(ptr %13, !956, !DIExpression(), !957)
  %14 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !982
  %15 = and i32 %14, 1, !dbg !983
  %16 = icmp eq i32 %15, 0, !dbg !984
  %17 = select i1 %16, i64 -72057594037403536, i64 -72057594037403648, !dbg !985
  store i64 %17, ptr %13, align 8, !dbg !986
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 104, !dbg !987
  store i64 76, ptr %18, align 8, !dbg !988
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !989
    #dbg_value(ptr %19, !956, !DIExpression(), !957)
  store i64 1152921504606879750, ptr %19, align 8, !dbg !990
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 120, !dbg !991
  store i64 14, ptr %20, align 8, !dbg !992
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !993
    #dbg_value(ptr %21, !956, !DIExpression(), !957)
  store i64 96, ptr %21, align 8, !dbg !994
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 136, !dbg !995
  store i64 21, ptr %22, align 8, !dbg !996
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !997
    #dbg_value(ptr %23, !956, !DIExpression(), !957)
  store i64 327693, ptr %23, align 8, !dbg !998
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 152, !dbg !999
  store i64 72, ptr %24, align 8, !dbg !1000
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !1001
    #dbg_value(ptr %25, !956, !DIExpression(), !957)
  store i64 822083808, ptr %25, align 8, !dbg !1002
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 168, !dbg !1003
  store i64 79, ptr %26, align 8, !dbg !1004
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !1005
    #dbg_value(ptr %27, !956, !DIExpression(), !957)
  store i64 68, ptr %27, align 8, !dbg !1006
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !1007
  store i64 67, ptr %28, align 8, !dbg !1008
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !1009
    #dbg_value(ptr %29, !956, !DIExpression(), !957)
  store i64 1, ptr %29, align 8, !dbg !1010
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !1011
  store i64 70, ptr %30, align 8, !dbg !1012
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !1013
    #dbg_value(ptr %31, !956, !DIExpression(), !957)
  %32 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !1014
  %33 = and i32 %32, 1, !dbg !1015
  %34 = icmp eq i32 %33, 0, !dbg !1016
  %35 = select i1 %34, i64 524400, i64 524288, !dbg !1017
  store i64 %35, ptr %31, align 8, !dbg !1018
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 216, !dbg !1019
  store i64 77, ptr %36, align 8, !dbg !1020
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 224, !dbg !1021
    #dbg_value(ptr %37, !956, !DIExpression(), !957)
  ret ptr %37, !dbg !1022
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local nonnull ptr @EftBurst_PutModelEnvEnd(ptr noundef writeonly captures(ret: address, provenance) initializes((0, 96)) %0) local_unnamed_addr #5 !dbg !1023 {
    #dbg_value(ptr %0, !1025, !DIExpression(), !1026)
  store i64 1152921504606879749, ptr %0, align 8, !dbg !1027
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1028
  store i64 14, ptr %2, align 8, !dbg !1029
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1030
    #dbg_value(ptr %3, !1025, !DIExpression(), !1026)
  store i64 0, ptr %3, align 8, !dbg !1031
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1032
  store i64 20, ptr %4, align 8, !dbg !1033
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1034
    #dbg_value(ptr %5, !1025, !DIExpression(), !1026)
  store i64 196608, ptr %5, align 8, !dbg !1035
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1036
  store i64 71, ptr %6, align 8, !dbg !1037
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1038
    #dbg_value(ptr %7, !1025, !DIExpression(), !1026)
  store i64 822083808, ptr %7, align 8, !dbg !1039
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1040
  store i64 78, ptr %8, align 8, !dbg !1041
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1042
    #dbg_value(ptr %9, !1025, !DIExpression(), !1026)
  store i64 1, ptr %9, align 8, !dbg !1043
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !1044
  store i64 70, ptr %10, align 8, !dbg !1045
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !1046
    #dbg_value(ptr %11, !1025, !DIExpression(), !1026)
  %12 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !1047
  %13 = and i32 %12, 1, !dbg !1048
  %14 = icmp eq i32 %13, 0, !dbg !1049
  %15 = select i1 %14, i64 524400, i64 524288, !dbg !1050
  store i64 %15, ptr %11, align 8, !dbg !1051
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !1052
  store i64 76, ptr %16, align 8, !dbg !1053
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !1054
    #dbg_value(ptr %17, !1025, !DIExpression(), !1026)
  ret ptr %17, !dbg !1055
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBurst_ClearAlphaPlane() local_unnamed_addr #0 !dbg !1056 {
  %1 = tail call ptr @Dma_BeginDirect() #12, !dbg !1061
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1062
    #dbg_value(ptr addrspace(271) %2, !1060, !DIExpression(), !1063)
  store i64 1152921504606879753, ptr addrspace(271) %2, align 8, !dbg !1064
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8, !dbg !1065
  store i64 14, ptr addrspace(271) %3, align 8, !dbg !1066
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 16, !dbg !1067
    #dbg_value(ptr addrspace(271) %4, !1060, !DIExpression(), !1063)
  store i64 68, ptr addrspace(271) %4, align 8, !dbg !1068
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 24, !dbg !1069
  store i64 67, ptr addrspace(271) %5, align 8, !dbg !1070
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 32, !dbg !1071
    #dbg_value(ptr addrspace(271) %6, !1060, !DIExpression(), !1063)
  store i64 96, ptr addrspace(271) %6, align 8, !dbg !1072
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 40, !dbg !1073
  store i64 21, ptr addrspace(271) %7, align 8, !dbg !1074
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 48, !dbg !1075
    #dbg_value(ptr addrspace(271) %8, !1060, !DIExpression(), !1063)
  store i64 0, ptr addrspace(271) %8, align 8, !dbg !1076
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 56, !dbg !1077
  store i64 75, ptr addrspace(271) %9, align 8, !dbg !1078
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 64, !dbg !1079
    #dbg_value(ptr addrspace(271) %10, !1060, !DIExpression(), !1063)
  store i64 196608, ptr addrspace(271) %10, align 8, !dbg !1080
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 72, !dbg !1081
  store i64 72, ptr addrspace(271) %11, align 8, !dbg !1082
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 80, !dbg !1083
    #dbg_value(ptr addrspace(271) %12, !1060, !DIExpression(), !1063)
  store i64 5, ptr addrspace(271) %12, align 8, !dbg !1084
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 88, !dbg !1085
  store i64 9, ptr addrspace(271) %13, align 8, !dbg !1086
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 96, !dbg !1087
    #dbg_value(ptr addrspace(271) %14, !1060, !DIExpression(), !1063)
  store i64 5117051104, ptr addrspace(271) %14, align 8, !dbg !1088
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 104, !dbg !1089
  store i64 79, ptr addrspace(271) %15, align 8, !dbg !1090
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 112, !dbg !1091
    #dbg_value(ptr addrspace(271) %16, !1060, !DIExpression(), !1063)
  %17 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !1092
  %18 = and i32 %17, 1, !dbg !1093
  %19 = icmp eq i32 %18, 0, !dbg !1094
  %20 = select i1 %19, i64 72057589743485040, i64 72057589743484928, !dbg !1095
  store i64 %20, ptr addrspace(271) %16, align 8, !dbg !1096
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 120, !dbg !1097
  store i64 77, ptr addrspace(271) %21, align 8, !dbg !1098
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 128, !dbg !1099
    #dbg_value(ptr addrspace(271) %22, !1060, !DIExpression(), !1063)
  store i64 125344325595136, ptr addrspace(271) %22, align 8, !dbg !1100
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 136, !dbg !1101
  store i64 25, ptr addrspace(271) %23, align 8, !dbg !1102
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 144, !dbg !1103
    #dbg_value(ptr addrspace(271) %24, !1060, !DIExpression(), !1063)
  store i64 125819314623152128, ptr addrspace(271) %24, align 8, !dbg !1104
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 152, !dbg !1105
  store i64 65, ptr addrspace(271) %25, align 8, !dbg !1106
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 160, !dbg !1107
    #dbg_value(ptr addrspace(271) %26, !1060, !DIExpression(), !1063)
  store i64 4899916394579132417, ptr addrspace(271) %26, align 8, !dbg !1108
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 168, !dbg !1109
  store i64 21776, ptr addrspace(271) %27, align 8, !dbg !1110
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 176, !dbg !1111
    #dbg_value(ptr addrspace(271) %28, !1060, !DIExpression(), !1063)
  store i64 518, ptr addrspace(271) %28, align 8, !dbg !1112
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 184, !dbg !1113
  store i64 4575657221408423936, ptr addrspace(271) %29, align 8, !dbg !1114
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 192, !dbg !1115
    #dbg_value(ptr addrspace(271) %30, !1060, !DIExpression(), !1063)
  store i64 1912631296, ptr addrspace(271) %30, align 8, !dbg !1116
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 200, !dbg !1117
  store i64 2382401536, ptr addrspace(271) %31, align 8, !dbg !1118
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 208, !dbg !1119
    #dbg_value(ptr addrspace(271) %32, !1060, !DIExpression(), !1063)
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !1120
  tail call void @Dma_EndDirect(ptr noundef %33) #12, !dbg !1121
  ret void, !dbg !1122
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBurst_DrawModel(ptr noundef readonly captures(none) %0, i32 %1) local_unnamed_addr #0 !dbg !1123 {
  %3 = alloca [4 x float], align 16, !DIAssignID !1178
    #dbg_assign(i1 poison, !1129, !DIExpression(), !1178, ptr %3, !DIExpression(), !1179)
  %4 = alloca [4 x float], align 16, !DIAssignID !1180
    #dbg_assign(i1 poison, !1130, !DIExpression(), !1180, ptr %4, !DIExpression(), !1179)
  %5 = alloca [4 x float], align 16, !DIAssignID !1181
    #dbg_assign(i1 poison, !1131, !DIExpression(), !1181, ptr %5, !DIExpression(), !1179)
  %6 = alloca [4 x float], align 16, !DIAssignID !1182
    #dbg_assign(i1 poison, !1132, !DIExpression(), !1182, ptr %6, !DIExpression(), !1179)
  %7 = alloca [3 x [4 x i32]], align 16, !DIAssignID !1183
    #dbg_assign(i1 poison, !1133, !DIExpression(), !1183, ptr %7, !DIExpression(), !1179)
  %8 = alloca [3 x [4 x float]], align 16, !DIAssignID !1184
    #dbg_assign(i1 poison, !1135, !DIExpression(), !1184, ptr %8, !DIExpression(), !1179)
  %9 = alloca [3 x [4 x float]], align 16, !DIAssignID !1185
    #dbg_assign(i1 poison, !1137, !DIExpression(), !1185, ptr %9, !DIExpression(), !1179)
  %10 = alloca [3 x [4 x float]], align 16, !DIAssignID !1186
    #dbg_assign(i1 poison, !1138, !DIExpression(), !1186, ptr %10, !DIExpression(), !1179)
  %11 = alloca [3 x [2 x i64]], align 16, !DIAssignID !1187
    #dbg_assign(i1 poison, !1139, !DIExpression(), !1187, ptr %11, !DIExpression(), !1179)
  %12 = alloca [4 x i32], align 16, !DIAssignID !1188
    #dbg_assign(i1 poison, !1141, !DIExpression(), !1188, ptr %12, !DIExpression(), !1179)
  %13 = alloca [4 x float], align 16, !DIAssignID !1189
    #dbg_assign(i1 poison, !1168, !DIExpression(), !1189, ptr %13, !DIExpression(), !1190)
  %14 = alloca [4 x float], align 16, !DIAssignID !1191
    #dbg_assign(i1 poison, !1173, !DIExpression(), !1191, ptr %14, !DIExpression(), !1190)
  %15 = alloca [4 x float], align 16, !DIAssignID !1192
    #dbg_assign(i1 poison, !1174, !DIExpression(), !1192, ptr %15, !DIExpression(), !1190)
  %16 = alloca [4 x float], align 16, !DIAssignID !1193
    #dbg_assign(i1 poison, !1175, !DIExpression(), !1193, ptr %16, !DIExpression(), !1190)
    #dbg_value(ptr %0, !1127, !DIExpression(), !1179)
    #dbg_value(i32 poison, !1128, !DIExpression(), !1179)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !1194
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !1195
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !1196
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !1197
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !1198
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !1199
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #11, !dbg !1200
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #11, !dbg !1201
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #11, !dbg !1202
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #11, !dbg !1203
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1204
  %18 = load ptr addrspace(271), ptr %17, align 4, !dbg !1205
    #dbg_value(ptr addrspace(271) %18, !1142, !DIExpression(), !1179)
  %19 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gEftBurstRes, i64 4), align 4, !dbg !1206
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 16, !dbg !1207
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !1207
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 384, !dbg !1208
    #dbg_value(ptr addrspace(271) %22, !1144, !DIExpression(), !1179)
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1209
  %24 = load ptr addrspace(271), ptr %23, align 4, !dbg !1210
    #dbg_value(ptr addrspace(271) %24, !1143, !DIExpression(), !1179)
  %25 = call ptr @memset(ptr noundef nonnull %3, i32 noundef 0, i32 noundef 16) #12, !dbg !1211
  %26 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1212
  store float -5.000000e+01, ptr %26, align 8, !dbg !1213, !DIAssignID !1214
    #dbg_assign(float -5.000000e+01, !1129, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1214, ptr %26, !DIExpression(), !1179)
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1215
  %28 = load i32, ptr %27, align 4, !dbg !1216
    #dbg_value(i32 %28, !1155, !DIExpression(), !1179)
  %29 = load ptr addrspace(271), ptr @gEftBurst, align 4, !dbg !1217
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 4, !dbg !1218
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !1218
  %32 = sitofp i32 %31 to float, !dbg !1219
  %33 = fmul float %32, 0x3F91111100000000, !dbg !1220
    #dbg_value(float %33, !1158, !DIExpression(), !1179)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 8, !dbg !1221
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !1222
    #dbg_value(float %35, !1159, !DIExpression(), !1179)
  %36 = fcmp ogt float %33, 1.000000e+00, !dbg !1223
  %37 = select i1 %36, float 1.000000e+00, float %33, !dbg !1225
    #dbg_value(float %37, !1158, !DIExpression(), !1179)
    #dbg_value(ptr null, !291, !DIExpression(), !1226)
    #dbg_value(i32 0, !297, !DIExpression(), !1226)
    #dbg_value(i32 0, !298, !DIExpression(), !1226)
    #dbg_value(ptr addrspace(271) %29, !299, !DIExpression(), !1226)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 560, !dbg !1228
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !1228
  %40 = icmp eq ptr addrspace(271) %39, addrspacecast (ptr null to ptr addrspace(271)), !dbg !1229
  br i1 %40, label %42, label %41, !dbg !1230

41:                                               ; preds = %2
  store ptr addrspace(271) addrspacecast (ptr null to ptr addrspace(271)), ptr addrspace(271) %38, align 4, !dbg !1231
  br label %42, !dbg !1232

42:                                               ; preds = %2, %41
  %43 = call ptr @Dma_BeginDirect() #12, !dbg !1233
  %44 = addrspacecast ptr %43 to ptr addrspace(271), !dbg !1235
    #dbg_value(ptr addrspace(271) %44, !1060, !DIExpression(), !1236)
  store i64 1152921504606879753, ptr addrspace(271) %44, align 8, !dbg !1237
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 8, !dbg !1238
  store i64 14, ptr addrspace(271) %45, align 8, !dbg !1239
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 16, !dbg !1240
    #dbg_value(ptr addrspace(271) %46, !1060, !DIExpression(), !1236)
  store i64 68, ptr addrspace(271) %46, align 8, !dbg !1241
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 24, !dbg !1242
  store i64 67, ptr addrspace(271) %47, align 8, !dbg !1243
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 32, !dbg !1244
    #dbg_value(ptr addrspace(271) %48, !1060, !DIExpression(), !1236)
  store i64 96, ptr addrspace(271) %48, align 8, !dbg !1245
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 40, !dbg !1246
  store i64 21, ptr addrspace(271) %49, align 8, !dbg !1247
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 48, !dbg !1248
    #dbg_value(ptr addrspace(271) %50, !1060, !DIExpression(), !1236)
  store i64 0, ptr addrspace(271) %50, align 8, !dbg !1249
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 56, !dbg !1250
  store i64 75, ptr addrspace(271) %51, align 8, !dbg !1251
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 64, !dbg !1252
    #dbg_value(ptr addrspace(271) %52, !1060, !DIExpression(), !1236)
  store i64 196608, ptr addrspace(271) %52, align 8, !dbg !1253
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 72, !dbg !1254
  store i64 72, ptr addrspace(271) %53, align 8, !dbg !1255
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 80, !dbg !1256
    #dbg_value(ptr addrspace(271) %54, !1060, !DIExpression(), !1236)
  store i64 5, ptr addrspace(271) %54, align 8, !dbg !1257
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 88, !dbg !1258
  store i64 9, ptr addrspace(271) %55, align 8, !dbg !1259
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 96, !dbg !1260
    #dbg_value(ptr addrspace(271) %56, !1060, !DIExpression(), !1236)
  store i64 5117051104, ptr addrspace(271) %56, align 8, !dbg !1261
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 104, !dbg !1262
  store i64 79, ptr addrspace(271) %57, align 8, !dbg !1263
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 112, !dbg !1264
    #dbg_value(ptr addrspace(271) %58, !1060, !DIExpression(), !1236)
  %59 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !1265
  %60 = and i32 %59, 1, !dbg !1266
  %61 = icmp eq i32 %60, 0, !dbg !1267
  %62 = select i1 %61, i64 72057589743485040, i64 72057589743484928, !dbg !1268
  store i64 %62, ptr addrspace(271) %58, align 8, !dbg !1269
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 120, !dbg !1270
  store i64 77, ptr addrspace(271) %63, align 8, !dbg !1271
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 128, !dbg !1272
    #dbg_value(ptr addrspace(271) %64, !1060, !DIExpression(), !1236)
  store i64 125344325595136, ptr addrspace(271) %64, align 8, !dbg !1273
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 136, !dbg !1274
  store i64 25, ptr addrspace(271) %65, align 8, !dbg !1275
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 144, !dbg !1276
    #dbg_value(ptr addrspace(271) %66, !1060, !DIExpression(), !1236)
  store i64 125819314623152128, ptr addrspace(271) %66, align 8, !dbg !1277
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 152, !dbg !1278
  store i64 65, ptr addrspace(271) %67, align 8, !dbg !1279
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 160, !dbg !1280
    #dbg_value(ptr addrspace(271) %68, !1060, !DIExpression(), !1236)
  store i64 4899916394579132417, ptr addrspace(271) %68, align 8, !dbg !1281
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 168, !dbg !1282
  store i64 21776, ptr addrspace(271) %69, align 8, !dbg !1283
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 176, !dbg !1284
    #dbg_value(ptr addrspace(271) %70, !1060, !DIExpression(), !1236)
  store i64 518, ptr addrspace(271) %70, align 8, !dbg !1285
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 184, !dbg !1286
  store i64 4575657221408423936, ptr addrspace(271) %71, align 8, !dbg !1287
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 192, !dbg !1288
    #dbg_value(ptr addrspace(271) %72, !1060, !DIExpression(), !1236)
  store i64 1912631296, ptr addrspace(271) %72, align 8, !dbg !1289
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 200, !dbg !1290
  store i64 2382401536, ptr addrspace(271) %73, align 8, !dbg !1291
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 208, !dbg !1292
    #dbg_value(ptr addrspace(271) %74, !1060, !DIExpression(), !1236)
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !1293
  call void @Dma_EndDirect(ptr noundef %75) #12, !dbg !1294
  %76 = call ptr @Dma_BeginDirect() #12, !dbg !1295
    #dbg_value(ptr %76, !956, !DIExpression(), !1296)
  store i64 1152921504606879750, ptr %76, align 8, !dbg !1298
  %77 = getelementptr inbounds nuw i8, ptr %76, i64 8, !dbg !1299
  store i64 14, ptr %77, align 8, !dbg !1300
  %78 = getelementptr inbounds nuw i8, ptr %76, i64 16, !dbg !1301
    #dbg_value(ptr %78, !956, !DIExpression(), !1296)
  store i64 96, ptr %78, align 8, !dbg !1302
  %79 = getelementptr inbounds nuw i8, ptr %76, i64 24, !dbg !1303
  store i64 20, ptr %79, align 8, !dbg !1304
  %80 = getelementptr inbounds nuw i8, ptr %76, i64 32, !dbg !1305
    #dbg_value(ptr %80, !956, !DIExpression(), !1296)
  store i64 327693, ptr %80, align 8, !dbg !1306
  %81 = getelementptr inbounds nuw i8, ptr %76, i64 40, !dbg !1307
  store i64 71, ptr %81, align 8, !dbg !1308
  %82 = getelementptr inbounds nuw i8, ptr %76, i64 48, !dbg !1309
    #dbg_value(ptr %82, !956, !DIExpression(), !1296)
  store i64 822083808, ptr %82, align 8, !dbg !1310
  %83 = getelementptr inbounds nuw i8, ptr %76, i64 56, !dbg !1311
  store i64 78, ptr %83, align 8, !dbg !1312
  %84 = getelementptr inbounds nuw i8, ptr %76, i64 64, !dbg !1313
    #dbg_value(ptr %84, !956, !DIExpression(), !1296)
  store i64 68, ptr %84, align 8, !dbg !1314
  %85 = getelementptr inbounds nuw i8, ptr %76, i64 72, !dbg !1315
  store i64 66, ptr %85, align 8, !dbg !1316
  %86 = getelementptr inbounds nuw i8, ptr %76, i64 80, !dbg !1317
    #dbg_value(ptr %86, !956, !DIExpression(), !1296)
  store i64 1, ptr %86, align 8, !dbg !1318
  %87 = getelementptr inbounds nuw i8, ptr %76, i64 88, !dbg !1319
  store i64 70, ptr %87, align 8, !dbg !1320
  %88 = getelementptr inbounds nuw i8, ptr %76, i64 96, !dbg !1321
    #dbg_value(ptr %88, !956, !DIExpression(), !1296)
  %89 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !1322
  %90 = and i32 %89, 1, !dbg !1323
  %91 = icmp eq i32 %90, 0, !dbg !1324
  %92 = select i1 %91, i64 -72057594037403536, i64 -72057594037403648, !dbg !1325
  store i64 %92, ptr %88, align 8, !dbg !1326
  %93 = getelementptr inbounds nuw i8, ptr %76, i64 104, !dbg !1327
  store i64 76, ptr %93, align 8, !dbg !1328
  %94 = getelementptr inbounds nuw i8, ptr %76, i64 112, !dbg !1329
    #dbg_value(ptr %94, !956, !DIExpression(), !1296)
  store i64 1152921504606879750, ptr %94, align 8, !dbg !1330
  %95 = getelementptr inbounds nuw i8, ptr %76, i64 120, !dbg !1331
  store i64 14, ptr %95, align 8, !dbg !1332
  %96 = getelementptr inbounds nuw i8, ptr %76, i64 128, !dbg !1333
    #dbg_value(ptr %96, !956, !DIExpression(), !1296)
  store i64 96, ptr %96, align 8, !dbg !1334
  %97 = getelementptr inbounds nuw i8, ptr %76, i64 136, !dbg !1335
  store i64 21, ptr %97, align 8, !dbg !1336
  %98 = getelementptr inbounds nuw i8, ptr %76, i64 144, !dbg !1337
    #dbg_value(ptr %98, !956, !DIExpression(), !1296)
  store i64 327693, ptr %98, align 8, !dbg !1338
  %99 = getelementptr inbounds nuw i8, ptr %76, i64 152, !dbg !1339
  store i64 72, ptr %99, align 8, !dbg !1340
  %100 = getelementptr inbounds nuw i8, ptr %76, i64 160, !dbg !1341
    #dbg_value(ptr %100, !956, !DIExpression(), !1296)
  store i64 822083808, ptr %100, align 8, !dbg !1342
  %101 = getelementptr inbounds nuw i8, ptr %76, i64 168, !dbg !1343
  store i64 79, ptr %101, align 8, !dbg !1344
  %102 = getelementptr inbounds nuw i8, ptr %76, i64 176, !dbg !1345
    #dbg_value(ptr %102, !956, !DIExpression(), !1296)
  store i64 68, ptr %102, align 8, !dbg !1346
  %103 = getelementptr inbounds nuw i8, ptr %76, i64 184, !dbg !1347
  store i64 67, ptr %103, align 8, !dbg !1348
  %104 = getelementptr inbounds nuw i8, ptr %76, i64 192, !dbg !1349
    #dbg_value(ptr %104, !956, !DIExpression(), !1296)
  store i64 1, ptr %104, align 8, !dbg !1350
  %105 = getelementptr inbounds nuw i8, ptr %76, i64 200, !dbg !1351
  store i64 70, ptr %105, align 8, !dbg !1352
  %106 = getelementptr inbounds nuw i8, ptr %76, i64 208, !dbg !1353
    #dbg_value(ptr %106, !956, !DIExpression(), !1296)
  %107 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !1354
  %108 = and i32 %107, 1, !dbg !1355
  %109 = icmp eq i32 %108, 0, !dbg !1356
  %110 = select i1 %109, i64 524400, i64 524288, !dbg !1357
  store i64 %110, ptr %106, align 8, !dbg !1358
  %111 = getelementptr inbounds nuw i8, ptr %76, i64 216, !dbg !1359
  store i64 77, ptr %111, align 8, !dbg !1360
  %112 = getelementptr inbounds nuw i8, ptr %76, i64 224, !dbg !1361
    #dbg_value(ptr %112, !956, !DIExpression(), !1296)
  call void @Dma_EndDirect(ptr noundef nonnull %112) #12, !dbg !1362
    #dbg_value(i32 0, !1145, !DIExpression(), !1179)
    #dbg_value(ptr addrspace(271) %18, !1142, !DIExpression(), !1179)
  %113 = icmp sgt i32 %28, 0, !dbg !1363
  br i1 %113, label %114, label %491, !dbg !1364

114:                                              ; preds = %42
  %115 = addrspacecast ptr addrspace(271) %22 to ptr
  %116 = icmp eq ptr %115, null
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 416
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 420
  %119 = getelementptr inbounds nuw i8, ptr %6, i64 12
  %120 = getelementptr inbounds nuw i8, ptr %12, i64 4
  %121 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %122 = getelementptr inbounds nuw i8, ptr %12, i64 12
  %123 = fmul float %37, 0x3FE3333320000000
  %124 = addrspacecast ptr %9 to ptr addrspace(271)
  %125 = getelementptr inbounds nuw i8, ptr %7, i64 4
  %126 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %127 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %128 = getelementptr inbounds nuw i8, ptr %9, i64 16
  %129 = addrspacecast ptr %128 to ptr addrspace(271)
  %130 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %131 = getelementptr inbounds nuw i8, ptr %7, i64 20
  %132 = getelementptr inbounds nuw i8, ptr %7, i64 24
  %133 = getelementptr inbounds nuw i8, ptr %11, i64 32
  %134 = getelementptr inbounds nuw i8, ptr %9, i64 32
  %135 = addrspacecast ptr %134 to ptr addrspace(271)
  %136 = getelementptr inbounds nuw i8, ptr %7, i64 32
  %137 = getelementptr inbounds nuw i8, ptr %7, i64 36
  %138 = getelementptr inbounds nuw i8, ptr %7, i64 40
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 432
  %140 = getelementptr inbounds nuw i8, ptr %11, i64 8
  %141 = addrspacecast ptr %10 to ptr addrspace(271)
  %142 = getelementptr inbounds nuw i8, ptr %11, i64 24
  %143 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %144 = addrspacecast ptr %143 to ptr addrspace(271)
  %145 = getelementptr inbounds nuw i8, ptr %11, i64 40
  %146 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %147 = addrspacecast ptr %146 to ptr addrspace(271)
  br label %148, !dbg !1364

148:                                              ; preds = %114, %485
  %149 = phi ptr addrspace(271) [ %18, %114 ], [ %489, %485 ]
  %150 = phi i32 [ 0, %114 ], [ %488, %485 ]
    #dbg_value(ptr addrspace(271) %149, !1142, !DIExpression(), !1179)
    #dbg_value(i32 %150, !1145, !DIExpression(), !1179)
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 8, !dbg !1365
  %152 = load ptr addrspace(271), ptr addrspace(271) %151, align 4, !dbg !1366
    #dbg_value(ptr addrspace(271) %152, !1146, !DIExpression(), !1179)
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 12, !dbg !1367
  %154 = load ptr addrspace(271), ptr addrspace(271) %153, align 4, !dbg !1368
    #dbg_value(ptr addrspace(271) %154, !1147, !DIExpression(), !1179)
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 4, !dbg !1369
  %156 = load i32, ptr addrspace(271) %155, align 4, !dbg !1369
  %157 = getelementptr inbounds %struct.EftBurstTex, ptr addrspace(271) %24, i32 %156, !dbg !1370
    #dbg_value(ptr addrspace(271) %157, !1148, !DIExpression(), !1179)
  %158 = load i32, ptr addrspace(271) %149, align 4, !dbg !1371
    #dbg_value(i32 %158, !1153, !DIExpression(), !1179)
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 16, !dbg !1372
  %160 = load float, ptr addrspace(271) %159, align 4, !dbg !1373
    #dbg_value(float %160, !1160, !DIExpression(), !1179)
    #dbg_value(i32 11520, !1156, !DIExpression(), !1179)
    #dbg_value(i32 10752, !1157, !DIExpression(), !1179)
  %161 = addrspacecast ptr addrspace(271) %157 to ptr, !dbg !1374
    #dbg_value(ptr %161, !291, !DIExpression(), !1375)
    #dbg_value(i32 11520, !297, !DIExpression(), !1375)
    #dbg_value(i32 10752, !298, !DIExpression(), !1375)
  %162 = load ptr addrspace(271), ptr @gEftBurst, align 4, !dbg !1377
    #dbg_value(ptr addrspace(271) %162, !299, !DIExpression(), !1375)
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 560, !dbg !1378
  %164 = load ptr addrspace(271), ptr addrspace(271) %163, align 4, !dbg !1378
  %165 = icmp eq ptr addrspace(271) %164, %157, !dbg !1379
  br i1 %165, label %169, label %166, !dbg !1380

166:                                              ; preds = %148
  store ptr addrspace(271) %157, ptr addrspace(271) %163, align 4, !dbg !1381
  %167 = icmp eq ptr %161, null, !dbg !1382
  br i1 %167, label %169, label %168, !dbg !1383

168:                                              ; preds = %166
  call void @Tex_Upload(ptr noundef nonnull %161, i32 noundef 11520, i32 noundef 10752) #12, !dbg !1384
  br label %169, !dbg !1385

169:                                              ; preds = %148, %166, %168
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 32, !dbg !1386
  store i32 11520, ptr addrspace(271) %170, align 8, !dbg !1387
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 36, !dbg !1388
  store i32 10752, ptr addrspace(271) %171, align 4, !dbg !1389
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 16, !dbg !1390
  %173 = load i32, ptr addrspace(271) %172, align 8, !dbg !1390
  %174 = add nsw i32 %173, 11520, !dbg !1391
    #dbg_value(i32 %174, !1156, !DIExpression(), !1179)
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 20, !dbg !1392
  %176 = load i32, ptr addrspace(271) %175, align 4, !dbg !1392
  %177 = add nsw i32 %176, 10752, !dbg !1393
    #dbg_value(i32 %177, !1157, !DIExpression(), !1179)
    #dbg_value(ptr %115, !291, !DIExpression(), !1394)
    #dbg_value(i32 %174, !297, !DIExpression(), !1394)
    #dbg_value(i32 %177, !298, !DIExpression(), !1394)
  %178 = load ptr addrspace(271), ptr @gEftBurst, align 4, !dbg !1396
    #dbg_value(ptr addrspace(271) %178, !299, !DIExpression(), !1394)
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %178, i32 560, !dbg !1397
  %180 = load ptr addrspace(271), ptr addrspace(271) %179, align 4, !dbg !1397
  %181 = icmp eq ptr addrspace(271) %180, %22, !dbg !1398
  br i1 %181, label %184, label %182, !dbg !1399

182:                                              ; preds = %169
  store ptr addrspace(271) %22, ptr addrspace(271) %179, align 4, !dbg !1400
  br i1 %116, label %184, label %183, !dbg !1401

183:                                              ; preds = %182
  call void @Tex_Upload(ptr noundef nonnull %115, i32 noundef %174, i32 noundef %177) #12, !dbg !1402
  br label %184, !dbg !1403

184:                                              ; preds = %169, %182, %183
  store i32 %174, ptr addrspace(271) %117, align 8, !dbg !1404
  store i32 %177, ptr addrspace(271) %118, align 4, !dbg !1405
  %185 = call ptr @Dma_BeginDirect() #12, !dbg !1406
  %186 = addrspacecast ptr %185 to ptr addrspace(271), !dbg !1407
    #dbg_value(ptr addrspace(271) %186, !1152, !DIExpression(), !1179)
  store i64 1152921504606879748, ptr addrspace(271) %186, align 8, !dbg !1408
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 8, !dbg !1409
  store i64 14, ptr addrspace(271) %187, align 8, !dbg !1410
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 16, !dbg !1411
    #dbg_value(ptr addrspace(271) %188, !1152, !DIExpression(), !1179)
  store i64 0, ptr addrspace(271) %188, align 8, !dbg !1412
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 24, !dbg !1413
  store i64 8, ptr addrspace(271) %189, align 8, !dbg !1414
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 32, !dbg !1415
    #dbg_value(ptr addrspace(271) %190, !1152, !DIExpression(), !1179)
  store i64 0, ptr addrspace(271) %190, align 8, !dbg !1416
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 40, !dbg !1417
  store i64 9, ptr addrspace(271) %191, align 8, !dbg !1418
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 48, !dbg !1419
    #dbg_value(ptr addrspace(271) %192, !1152, !DIExpression(), !1179)
  store i64 68, ptr addrspace(271) %192, align 8, !dbg !1420
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 56, !dbg !1421
  store i64 66, ptr addrspace(271) %193, align 8, !dbg !1422
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 64, !dbg !1423
    #dbg_value(ptr addrspace(271) %194, !1152, !DIExpression(), !1179)
  store i64 68, ptr addrspace(271) %194, align 8, !dbg !1424
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 72, !dbg !1425
  store i64 67, ptr addrspace(271) %195, align 8, !dbg !1426
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 80, !dbg !1427
    #dbg_value(ptr addrspace(271) %196, !1152, !DIExpression(), !1179)
    #dbg_value(i32 0, !1149, !DIExpression(), !1179)
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 20
    #dbg_value(ptr addrspace(271) %154, !1147, !DIExpression(), !1179)
  %198 = load i16, ptr addrspace(271) %197, align 4, !dbg !1428
  %199 = icmp sgt i16 %198, 0, !dbg !1429
  br i1 %199, label %200, label %485, !dbg !1430

200:                                              ; preds = %184
  %201 = and i32 %158, 2048
  %202 = icmp eq i32 %201, 0
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 48
  br label %204, !dbg !1430

204:                                              ; preds = %200, %478
  %205 = phi ptr addrspace(271) [ %154, %200 ], [ %481, %478 ]
  %206 = phi i32 [ 0, %200 ], [ %480, %478 ]
  %207 = phi ptr addrspace(271) [ %196, %200 ], [ %479, %478 ]
    #dbg_value(ptr addrspace(271) %205, !1147, !DIExpression(), !1179)
    #dbg_value(i32 %206, !1149, !DIExpression(), !1179)
    #dbg_value(ptr addrspace(271) %207, !1152, !DIExpression(), !1179)
    #dbg_value(i32 %201, !1151, !DIExpression(), !1179)
    #dbg_value(i32 0, !1154, !DIExpression(), !1179)
    #dbg_value(i32 0, !1150, !DIExpression(), !1179)
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %205, i32 6
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %205, i32 18
  br label %210, !dbg !1431

210:                                              ; preds = %204, %350
  %211 = phi i64 [ 0, %204 ], [ %353, %350 ]
  %212 = phi i32 [ 0, %204 ], [ %352, %350 ]
    #dbg_value(i32 %212, !1150, !DIExpression(), !1179)
    #dbg_value(i64 %211, !1154, !DIExpression(), !1179)
  %213 = trunc nuw nsw i64 %211 to i32, !dbg !1432
  %214 = getelementptr inbounds nuw i16, ptr addrspace(271) %205, i32 %213, !dbg !1432
  %215 = load i16, ptr addrspace(271) %214, align 2, !dbg !1432
  %216 = sext i16 %215 to i32, !dbg !1432
  %217 = mul nsw i32 %216, 6, !dbg !1433
  %218 = getelementptr inbounds i8, ptr addrspace(271) %152, i32 %217, !dbg !1433
    #dbg_value(ptr addrspace(271) %218, !1161, !DIExpression(), !1434)
  %219 = load i16, ptr addrspace(271) %218, align 2, !dbg !1435
  %220 = sext i16 %219 to i32, !dbg !1435
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 2, !dbg !1436
  %222 = load i16, ptr addrspace(271) %221, align 2, !dbg !1436
  %223 = sext i16 %222 to i32, !dbg !1436
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 4, !dbg !1437
  %225 = load i16, ptr addrspace(271) %224, align 2, !dbg !1437
  %226 = sext i16 %225 to i32, !dbg !1437
  call void @IVec4_Set(ptr noundef nonnull %5, i32 noundef %220, i32 noundef %223, i32 noundef %226, i32 noundef 0) #12, !dbg !1438
  call void @IVec4_ToFloat12(ptr noundef nonnull %6, ptr noundef nonnull %5) #12, !dbg !1439
  %227 = getelementptr inbounds nuw [2 x i16], ptr addrspace(271) %208, i32 %213, !dbg !1440
  %228 = load i16, ptr addrspace(271) %227, align 2, !dbg !1440
  %229 = sext i16 %228 to i32, !dbg !1440
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 2, !dbg !1441
  %231 = load i16, ptr addrspace(271) %230, align 2, !dbg !1441
  %232 = sext i16 %231 to i32, !dbg !1441
  call void @IVec4_Set(ptr noundef nonnull %5, i32 noundef %229, i32 noundef %232, i32 noundef 0, i32 noundef 0) #12, !dbg !1442
  %233 = getelementptr inbounds nuw [4 x float], ptr %8, i64 %211, !dbg !1443
  call void @IVec4_ToFloat12(ptr noundef nonnull %233, ptr noundef nonnull %5) #12, !dbg !1444
  call void @Vec4_Scale(ptr noundef nonnull %6, ptr noundef nonnull %6, float noundef %160) #12, !dbg !1445
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef nonnull %3, ptr noundef nonnull %6) #12, !dbg !1446
  store float 1.000000e+00, ptr %119, align 4, !dbg !1447, !DIAssignID !1448
    #dbg_assign(float 1.000000e+00, !1132, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1448, ptr %119, !DIExpression(), !1179)
  %234 = getelementptr inbounds nuw [4 x i32], ptr %7, i64 %211, !dbg !1449
  %235 = getelementptr inbounds nuw [4 x float], ptr %9, i64 %211, !dbg !1450
  %236 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1451
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %236, i32 320, !dbg !1452
  %238 = addrspacecast ptr addrspace(271) %237 to ptr, !dbg !1453
  call void @Mtx_ProjectPointStq(ptr noundef nonnull %234, ptr noundef nonnull %235, ptr noundef %238, ptr noundef nonnull %6, ptr noundef nonnull %233) #12, !dbg !1454
  %239 = getelementptr inbounds nuw [2 x i16], ptr addrspace(271) %209, i32 %213, !dbg !1455
  %240 = load i16, ptr addrspace(271) %239, align 2, !dbg !1455
  %241 = and i16 %240, 255, !dbg !1456
  %242 = zext nneg i16 %241 to i32, !dbg !1456
  store i32 %242, ptr %12, align 16, !dbg !1457, !DIAssignID !1458
    #dbg_assign(i32 %242, !1141, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1458, ptr %12, !DIExpression(), !1179)
  %243 = load i16, ptr addrspace(271) %239, align 2, !dbg !1459
  %244 = lshr i16 %243, 8, !dbg !1460
  %245 = zext nneg i16 %244 to i32, !dbg !1460
  store i32 %245, ptr %120, align 4, !dbg !1461, !DIAssignID !1462
    #dbg_assign(i32 %245, !1141, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1462, ptr %120, !DIExpression(), !1179)
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %239, i32 2, !dbg !1463
  %247 = load i16, ptr addrspace(271) %246, align 2, !dbg !1463
  %248 = and i16 %247, 255, !dbg !1464
  %249 = zext nneg i16 %248 to i32, !dbg !1464
  store i32 %249, ptr %121, align 8, !dbg !1465, !DIAssignID !1466
    #dbg_assign(i32 %249, !1141, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1466, ptr %121, !DIExpression(), !1179)
  %250 = load i16, ptr addrspace(271) %246, align 2, !dbg !1467
  %251 = lshr i16 %250, 8, !dbg !1468
  %252 = zext nneg i16 %251 to i32, !dbg !1468
  store i32 %252, ptr %122, align 4, !dbg !1469, !DIAssignID !1470
    #dbg_assign(i32 %252, !1141, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1470, ptr %122, !DIExpression(), !1179)
  %253 = and i16 %243, -256, !dbg !1471
  %254 = or disjoint i16 %253, %241, !dbg !1472
  %255 = zext i16 %254 to i64, !dbg !1472
  %256 = zext nneg i16 %248 to i64, !dbg !1473
  %257 = shl nuw nsw i64 %256, 16, !dbg !1474
  %258 = or disjoint i64 %257, %255, !dbg !1475
  %259 = zext nneg i16 %251 to i64, !dbg !1476
  %260 = shl nuw nsw i64 %259, 24, !dbg !1477
  %261 = or disjoint i64 %260, %258, !dbg !1478
  %262 = addrspacecast ptr %235 to ptr addrspace(271), !dbg !1479
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %262, i32 8, !dbg !1479
  %264 = load i32, ptr addrspace(271) %263, align 8, !dbg !1479
  %265 = zext i32 %264 to i64, !dbg !1480
  %266 = shl nuw i64 %265, 32, !dbg !1481
  %267 = or disjoint i64 %261, %266, !dbg !1482
  %268 = getelementptr inbounds nuw [2 x i64], ptr %11, i64 %211, !dbg !1483
  store i64 %267, ptr %268, align 16, !dbg !1484
  br i1 %202, label %334, label %269, !dbg !1485

269:                                              ; preds = %210
  %270 = getelementptr inbounds nuw [4 x float], ptr %10, i64 %211, !dbg !1486
  call void @Vec4_Copy(ptr noundef nonnull %270, ptr noundef nonnull %235) #12, !dbg !1487
  %271 = load float, ptr %270, align 16, !dbg !1488
  %272 = fmul float %271, 8.000000e+00, !dbg !1489
  store float %272, ptr %270, align 16, !dbg !1490
  %273 = getelementptr inbounds nuw i8, ptr %270, i64 4, !dbg !1491
  %274 = load float, ptr %273, align 4, !dbg !1492
  %275 = fmul float %274, 8.000000e+00, !dbg !1493
  store float %275, ptr %273, align 4, !dbg !1494
  %276 = load ptr addrspace(271), ptr @gEftBurst, align 4, !dbg !1495
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 4, !dbg !1496
  %278 = load i32, ptr addrspace(271) %277, align 4, !dbg !1496
  %279 = icmp sgt i32 %278, 10, !dbg !1497
  br i1 %279, label %280, label %329, !dbg !1498

280:                                              ; preds = %269
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #11, !dbg !1499
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %13, ptr noundef nonnull align 16 dereferenceable(16) @__const.EftBurst_DrawModel.light, i64 16, i1 false), !dbg !1500, !DIAssignID !1501
    #dbg_assign(i1 poison, !1168, !DIExpression(), !1501, ptr %13, !DIExpression(), !1190)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #11, !dbg !1502
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %14, ptr noundef nonnull align 16 dereferenceable(16) @__const.EftBurst_DrawModel.lightDir, i64 16, i1 false), !dbg !1503, !DIAssignID !1504
    #dbg_assign(i1 poison, !1173, !DIExpression(), !1504, ptr %14, !DIExpression(), !1190)
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #11, !dbg !1505
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %15, ptr noundef nonnull align 16 dereferenceable(16) @__const.EftBurst_DrawModel.ambient, i64 16, i1 false), !dbg !1506, !DIAssignID !1507
    #dbg_assign(i1 poison, !1174, !DIExpression(), !1507, ptr %15, !DIExpression(), !1190)
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #11, !dbg !1508
  %281 = call float @Vec3_Dot(ptr noundef nonnull %4, ptr noundef nonnull %4) #12, !dbg !1509
  %282 = call float @Port_sqrtf(float noundef %281) #12, !dbg !1510
    #dbg_value(float %282, !1176, !DIExpression(), !1190)
  %283 = fdiv float %282, %35, !dbg !1511
  %284 = fmul float %283, 2.550000e+02, !dbg !1512
  %285 = fsub float 2.550000e+02, %284, !dbg !1513
    #dbg_value(float %285, !1177, !DIExpression(), !1190)
  %286 = fcmp ogt float %285, 2.550000e+02, !dbg !1514
  %287 = select i1 %286, float 2.550000e+02, float %285, !dbg !1516
    #dbg_value(float %287, !1177, !DIExpression(), !1190)
  call void @IVec4_ToFloat(ptr noundef nonnull %16, ptr noundef nonnull %12) #12, !dbg !1517
  %288 = fmul float %123, %287, !dbg !1518
  call void @Vec4_Scale(ptr noundef nonnull %13, ptr noundef nonnull %13, float noundef %288) #12, !dbg !1519
  call void @Vec4_Add(ptr noundef nonnull %15, ptr noundef nonnull %13, ptr noundef nonnull %15) #12, !dbg !1520
  call void @Vec4_Clamp(ptr noundef nonnull %15, ptr noundef nonnull %15, float noundef 0.000000e+00, float noundef 2.550000e+02) #12, !dbg !1521
  call void @Vec4_ToInt(ptr noundef nonnull %12, ptr noundef nonnull %15) #12, !dbg !1522
  %289 = load i32, ptr %12, align 16, !dbg !1523
  %290 = sext i32 %289 to i64, !dbg !1524
  %291 = load i32, ptr %120, align 4, !dbg !1525
  %292 = sext i32 %291 to i64, !dbg !1526
  %293 = shl nsw i64 %292, 8, !dbg !1527
  %294 = or i64 %293, %290, !dbg !1528
  %295 = load i32, ptr %121, align 8, !dbg !1529
  %296 = sext i32 %295 to i64, !dbg !1530
  %297 = shl nsw i64 %296, 16, !dbg !1531
  %298 = or i64 %294, %297, !dbg !1532
  %299 = load i32, ptr %122, align 4, !dbg !1533
  %300 = sext i32 %299 to i64, !dbg !1534
  %301 = shl nsw i64 %300, 24, !dbg !1535
  %302 = or i64 %298, %301, !dbg !1536
  %303 = load i32, ptr addrspace(271) %263, align 8, !dbg !1537
  %304 = zext i32 %303 to i64, !dbg !1538
  %305 = shl nuw i64 %304, 32, !dbg !1539
  %306 = or i64 %302, %305, !dbg !1540
  %307 = getelementptr inbounds nuw i8, ptr %268, i64 8, !dbg !1541
  store i64 %306, ptr %307, align 8, !dbg !1542
  %308 = fcmp olt float %282, %35, !dbg !1543
  br i1 %308, label %309, label %328, !dbg !1545

309:                                              ; preds = %280
  call void @Vec4_Scale(ptr noundef nonnull %14, ptr noundef nonnull %14, float noundef %287) #12, !dbg !1546
  call void @Vec4_Add(ptr noundef nonnull %15, ptr noundef nonnull %14, ptr noundef nonnull %16) #12, !dbg !1548
  call void @Vec4_Clamp(ptr noundef nonnull %15, ptr noundef nonnull %15, float noundef 0.000000e+00, float noundef 2.550000e+02) #12, !dbg !1549
  call void @Vec4_ToInt(ptr noundef nonnull %12, ptr noundef nonnull %15) #12, !dbg !1550
  %310 = load i32, ptr %12, align 16, !dbg !1551
  %311 = sext i32 %310 to i64, !dbg !1552
  %312 = load i32, ptr %120, align 4, !dbg !1553
  %313 = sext i32 %312 to i64, !dbg !1554
  %314 = shl nsw i64 %313, 8, !dbg !1555
  %315 = or i64 %314, %311, !dbg !1556
  %316 = load i32, ptr %121, align 8, !dbg !1557
  %317 = sext i32 %316 to i64, !dbg !1558
  %318 = shl nsw i64 %317, 16, !dbg !1559
  %319 = or i64 %315, %318, !dbg !1560
  %320 = load i32, ptr %122, align 4, !dbg !1561
  %321 = sext i32 %320 to i64, !dbg !1562
  %322 = shl nsw i64 %321, 24, !dbg !1563
  %323 = or i64 %319, %322, !dbg !1564
  %324 = load i32, ptr addrspace(271) %263, align 8, !dbg !1565
  %325 = zext i32 %324 to i64, !dbg !1566
  %326 = shl nuw i64 %325, 32, !dbg !1567
  %327 = or i64 %323, %326, !dbg !1568
  store i64 %327, ptr %268, align 16, !dbg !1569
  br label %328, !dbg !1570

328:                                              ; preds = %309, %280
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #11, !dbg !1571
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #11, !dbg !1571
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #11, !dbg !1571
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #11, !dbg !1571
  br label %334, !dbg !1572

329:                                              ; preds = %269
  %330 = load i32, ptr addrspace(271) %263, align 8, !dbg !1573
  %331 = zext i32 %330 to i64, !dbg !1575
  %332 = shl nuw i64 %331, 32, !dbg !1576
  %333 = getelementptr inbounds nuw i8, ptr %268, i64 8, !dbg !1577
  store i64 %332, ptr %333, align 8, !dbg !1578
  br label %334

334:                                              ; preds = %328, %329, %210
    #dbg_value(ptr %234, !1579, !DIExpression(), !1587)
  %335 = addrspacecast ptr %234 to ptr addrspace(271), !dbg !1589
    #dbg_value(ptr addrspace(271) %335, !1585, !DIExpression(), !1587)
  %336 = getelementptr inbounds nuw i8, ptr addrspace(271) %335, i32 8, !dbg !1590
  %337 = load i32, ptr addrspace(271) %336, align 4, !dbg !1590
  %338 = icmp slt i32 %337, 1, !dbg !1592
  br i1 %338, label %350, label %339, !dbg !1593

339:                                              ; preds = %334
  %340 = load i32, ptr addrspace(271) %335, align 4, !dbg !1594
  %341 = add i32 %340, -38912, !dbg !1596
  %342 = icmp ult i32 %341, -12287, !dbg !1596
  br i1 %342, label %350, label %343, !dbg !1596

343:                                              ; preds = %339
  %344 = getelementptr inbounds nuw i8, ptr addrspace(271) %335, i32 4, !dbg !1597
  %345 = load i32, ptr addrspace(271) %344, align 4, !dbg !1597
  %346 = icmp sgt i32 %345, 38143, !dbg !1599
  br i1 %346, label %350, label %347, !dbg !1600

347:                                              ; preds = %343
  %348 = icmp sgt i32 %345, 27392, !dbg !1601
  %349 = zext i1 %348 to i32, !dbg !1587
  br label %350, !dbg !1587

350:                                              ; preds = %334, %339, %343, %347
  %351 = phi i32 [ 0, %343 ], [ 0, %334 ], [ 0, %339 ], [ %349, %347 ], !dbg !1587
  %352 = add nuw nsw i32 %351, %212, !dbg !1603
    #dbg_value(i32 %352, !1150, !DIExpression(), !1179)
  %353 = add nuw nsw i64 %211, 1, !dbg !1604
    #dbg_value(i64 %353, !1154, !DIExpression(), !1179)
  %354 = icmp eq i64 %353, 3, !dbg !1605
  br i1 %354, label %355, label %210, !dbg !1606, !llvm.loop !1607

355:                                              ; preds = %350
  %356 = icmp eq i32 %352, 0, !dbg !1610
  br i1 %356, label %478, label %357, !dbg !1612

357:                                              ; preds = %355
  store i64 1152921504606879746, ptr addrspace(271) %207, align 8, !dbg !1613
  %358 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 8, !dbg !1615
  store i64 14, ptr addrspace(271) %358, align 8, !dbg !1616
  %359 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 16, !dbg !1617
    #dbg_value(ptr addrspace(271) %359, !1152, !DIExpression(), !1179)
  %360 = load i64, ptr addrspace(271) %203, align 8, !dbg !1618
  %361 = or i64 %360, 1477760807611648, !dbg !1619
  store i64 %361, ptr addrspace(271) %359, align 8, !dbg !1620
  %362 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 24, !dbg !1621
  store i64 6, ptr addrspace(271) %362, align 8, !dbg !1622
  %363 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 32, !dbg !1623
    #dbg_value(ptr addrspace(271) %363, !1152, !DIExpression(), !1179)
  store i64 91, ptr addrspace(271) %363, align 8, !dbg !1624
  %364 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 40, !dbg !1625
  store i64 0, ptr addrspace(271) %364, align 8, !dbg !1626
  %365 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 48, !dbg !1627
    #dbg_value(ptr addrspace(271) %365, !1152, !DIExpression(), !1179)
  store i64 3746994889972285443, ptr addrspace(271) %365, align 8, !dbg !1628
  %366 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 56, !dbg !1629
  store i64 1313, ptr addrspace(271) %366, align 8, !dbg !1630
  %367 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 64, !dbg !1631
    #dbg_value(ptr addrspace(271) %367, !1152, !DIExpression(), !1179)
  %368 = load i64, ptr %11, align 16, !dbg !1632
  store i64 %368, ptr addrspace(271) %367, align 8, !dbg !1633
  %369 = load i64, ptr addrspace(271) %124, align 16, !dbg !1634
  %370 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 72, !dbg !1635
  store i64 %369, ptr addrspace(271) %370, align 8, !dbg !1636
  %371 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 80, !dbg !1637
    #dbg_value(ptr addrspace(271) %371, !1152, !DIExpression(), !1179)
  %372 = load i32, ptr %7, align 16, !dbg !1638
  %373 = sext i32 %372 to i64, !dbg !1639
  %374 = load i32, ptr %125, align 4, !dbg !1640
  %375 = sext i32 %374 to i64, !dbg !1641
  %376 = shl nsw i64 %375, 16, !dbg !1642
  %377 = or i64 %376, %373, !dbg !1643
  %378 = load i32, ptr %126, align 8, !dbg !1644
  %379 = sext i32 %378 to i64, !dbg !1645
  %380 = shl nsw i64 %379, 32, !dbg !1646
  %381 = or i64 %377, %380, !dbg !1647
  store i64 %381, ptr addrspace(271) %371, align 8, !dbg !1648
  %382 = load i64, ptr %127, align 16, !dbg !1649
  %383 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 88, !dbg !1650
  store i64 %382, ptr addrspace(271) %383, align 8, !dbg !1651
  %384 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 96, !dbg !1652
    #dbg_value(ptr addrspace(271) %384, !1152, !DIExpression(), !1179)
  %385 = load i64, ptr addrspace(271) %129, align 16, !dbg !1653
  store i64 %385, ptr addrspace(271) %384, align 8, !dbg !1654
  %386 = load i32, ptr %130, align 16, !dbg !1655
  %387 = sext i32 %386 to i64, !dbg !1656
  %388 = load i32, ptr %131, align 4, !dbg !1657
  %389 = sext i32 %388 to i64, !dbg !1658
  %390 = shl nsw i64 %389, 16, !dbg !1659
  %391 = or i64 %390, %387, !dbg !1660
  %392 = load i32, ptr %132, align 8, !dbg !1661
  %393 = sext i32 %392 to i64, !dbg !1662
  %394 = shl nsw i64 %393, 32, !dbg !1663
  %395 = or i64 %391, %394, !dbg !1664
  %396 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 104, !dbg !1665
  store i64 %395, ptr addrspace(271) %396, align 8, !dbg !1666
  %397 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 112, !dbg !1667
    #dbg_value(ptr addrspace(271) %397, !1152, !DIExpression(), !1179)
  %398 = load i64, ptr %133, align 16, !dbg !1668
  store i64 %398, ptr addrspace(271) %397, align 8, !dbg !1669
  %399 = load i64, ptr addrspace(271) %135, align 16, !dbg !1670
  %400 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 120, !dbg !1671
  store i64 %399, ptr addrspace(271) %400, align 8, !dbg !1672
  %401 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 128, !dbg !1673
    #dbg_value(ptr addrspace(271) %401, !1152, !DIExpression(), !1179)
  %402 = load i32, ptr %136, align 16, !dbg !1674
  %403 = sext i32 %402 to i64, !dbg !1675
  %404 = load i32, ptr %137, align 4, !dbg !1676
  %405 = sext i32 %404 to i64, !dbg !1677
  %406 = shl nsw i64 %405, 16, !dbg !1678
  %407 = or i64 %406, %403, !dbg !1679
  %408 = load i32, ptr %138, align 8, !dbg !1680
  %409 = sext i32 %408 to i64, !dbg !1681
  %410 = shl nsw i64 %409, 32, !dbg !1682
  %411 = or i64 %407, %410, !dbg !1683
  store i64 %411, ptr addrspace(271) %401, align 8, !dbg !1684
  %412 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 136, !dbg !1685
  store i64 0, ptr addrspace(271) %412, align 8, !dbg !1686
  %413 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 144, !dbg !1687
    #dbg_value(ptr addrspace(271) %413, !1152, !DIExpression(), !1179)
  br i1 %202, label %478, label %414, !dbg !1688

414:                                              ; preds = %357
  store i64 1152921504606879746, ptr addrspace(271) %413, align 8, !dbg !1690
  %415 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 152, !dbg !1692
  store i64 14, ptr addrspace(271) %415, align 8, !dbg !1693
  %416 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 160, !dbg !1694
    #dbg_value(ptr addrspace(271) %416, !1152, !DIExpression(), !1179)
  %417 = load i64, ptr addrspace(271) %139, align 8, !dbg !1695
  %418 = load i32, ptr addrspace(271) %118, align 4, !dbg !1696
  %419 = zext i32 %418 to i64, !dbg !1697
  %420 = shl i64 %419, 37, !dbg !1698
  %421 = load i32, ptr addrspace(271) %117, align 8, !dbg !1699
  %422 = zext i32 %421 to i64, !dbg !1700
  %423 = or i64 %417, %422, !dbg !1701
  %424 = or i64 %423, %420, !dbg !1702
  %425 = or i64 %424, 17179869184, !dbg !1702
  store i64 %425, ptr addrspace(271) %416, align 8, !dbg !1703
  %426 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 168, !dbg !1704
  store i64 7, ptr addrspace(271) %426, align 8, !dbg !1705
  %427 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 176, !dbg !1706
    #dbg_value(ptr addrspace(271) %427, !1152, !DIExpression(), !1179)
  store i64 603, ptr addrspace(271) %427, align 8, !dbg !1707
  %428 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 184, !dbg !1708
  store i64 0, ptr addrspace(271) %428, align 8, !dbg !1709
  %429 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 192, !dbg !1710
    #dbg_value(ptr addrspace(271) %429, !1152, !DIExpression(), !1179)
  store i64 3746994889972285443, ptr addrspace(271) %429, align 8, !dbg !1711
  %430 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 200, !dbg !1712
  store i64 1313, ptr addrspace(271) %430, align 8, !dbg !1713
  %431 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 208, !dbg !1714
    #dbg_value(ptr addrspace(271) %431, !1152, !DIExpression(), !1179)
  %432 = load i64, ptr %140, align 8, !dbg !1715
  store i64 %432, ptr addrspace(271) %431, align 8, !dbg !1716
  %433 = load i64, ptr addrspace(271) %141, align 16, !dbg !1717
  %434 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 216, !dbg !1718
  store i64 %433, ptr addrspace(271) %434, align 8, !dbg !1719
  %435 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 224, !dbg !1720
    #dbg_value(ptr addrspace(271) %435, !1152, !DIExpression(), !1179)
  %436 = load i32, ptr %7, align 16, !dbg !1721
  %437 = sext i32 %436 to i64, !dbg !1722
  %438 = load i32, ptr %125, align 4, !dbg !1723
  %439 = sext i32 %438 to i64, !dbg !1724
  %440 = shl nsw i64 %439, 16, !dbg !1725
  %441 = or i64 %440, %437, !dbg !1726
  %442 = load i32, ptr %126, align 8, !dbg !1727
  %443 = sext i32 %442 to i64, !dbg !1728
  %444 = shl nsw i64 %443, 32, !dbg !1729
  %445 = or i64 %441, %444, !dbg !1730
  store i64 %445, ptr addrspace(271) %435, align 8, !dbg !1731
  %446 = load i64, ptr %142, align 8, !dbg !1732
  %447 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 232, !dbg !1733
  store i64 %446, ptr addrspace(271) %447, align 8, !dbg !1734
  %448 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 240, !dbg !1735
    #dbg_value(ptr addrspace(271) %448, !1152, !DIExpression(), !1179)
  %449 = load i64, ptr addrspace(271) %144, align 16, !dbg !1736
  store i64 %449, ptr addrspace(271) %448, align 8, !dbg !1737
  %450 = load i32, ptr %130, align 16, !dbg !1738
  %451 = sext i32 %450 to i64, !dbg !1739
  %452 = load i32, ptr %131, align 4, !dbg !1740
  %453 = sext i32 %452 to i64, !dbg !1741
  %454 = shl nsw i64 %453, 16, !dbg !1742
  %455 = or i64 %454, %451, !dbg !1743
  %456 = load i32, ptr %132, align 8, !dbg !1744
  %457 = sext i32 %456 to i64, !dbg !1745
  %458 = shl nsw i64 %457, 32, !dbg !1746
  %459 = or i64 %455, %458, !dbg !1747
  %460 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 248, !dbg !1748
  store i64 %459, ptr addrspace(271) %460, align 8, !dbg !1749
  %461 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 256, !dbg !1750
    #dbg_value(ptr addrspace(271) %461, !1152, !DIExpression(), !1179)
  %462 = load i64, ptr %145, align 8, !dbg !1751
  store i64 %462, ptr addrspace(271) %461, align 8, !dbg !1752
  %463 = load i64, ptr addrspace(271) %147, align 16, !dbg !1753
  %464 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 264, !dbg !1754
  store i64 %463, ptr addrspace(271) %464, align 8, !dbg !1755
  %465 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 272, !dbg !1756
    #dbg_value(ptr addrspace(271) %465, !1152, !DIExpression(), !1179)
  %466 = load i32, ptr %136, align 16, !dbg !1757
  %467 = sext i32 %466 to i64, !dbg !1758
  %468 = load i32, ptr %137, align 4, !dbg !1759
  %469 = sext i32 %468 to i64, !dbg !1760
  %470 = shl nsw i64 %469, 16, !dbg !1761
  %471 = or i64 %470, %467, !dbg !1762
  %472 = load i32, ptr %138, align 8, !dbg !1763
  %473 = sext i32 %472 to i64, !dbg !1764
  %474 = shl nsw i64 %473, 32, !dbg !1765
  %475 = or i64 %471, %474, !dbg !1766
  store i64 %475, ptr addrspace(271) %465, align 8, !dbg !1767
  %476 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 280, !dbg !1768
  store i64 0, ptr addrspace(271) %476, align 8, !dbg !1769
  %477 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 288, !dbg !1770
    #dbg_value(ptr addrspace(271) %477, !1152, !DIExpression(), !1179)
  br label %478, !dbg !1771

478:                                              ; preds = %355, %414, %357
  %479 = phi ptr addrspace(271) [ %477, %414 ], [ %413, %357 ], [ %207, %355 ], !dbg !1772
    #dbg_value(ptr addrspace(271) %479, !1152, !DIExpression(), !1179)
  %480 = add nuw nsw i32 %206, 1, !dbg !1773
    #dbg_value(i32 %480, !1149, !DIExpression(), !1179)
  %481 = getelementptr inbounds nuw i8, ptr addrspace(271) %205, i32 30, !dbg !1774
    #dbg_value(ptr addrspace(271) %481, !1147, !DIExpression(), !1179)
  %482 = load i16, ptr addrspace(271) %197, align 4, !dbg !1428
  %483 = sext i16 %482 to i32, !dbg !1775
  %484 = icmp slt i32 %480, %483, !dbg !1776
  br i1 %484, label %204, label %485, !dbg !1777, !llvm.loop !1778

485:                                              ; preds = %478, %184
  %486 = phi ptr addrspace(271) [ %196, %184 ], [ %479, %478 ], !dbg !1772
  %487 = addrspacecast ptr addrspace(271) %486 to ptr, !dbg !1781
  call void @Dma_EndDirect(ptr noundef %487) #12, !dbg !1782
  %488 = add nuw nsw i32 %150, 1, !dbg !1783
    #dbg_value(i32 %488, !1145, !DIExpression(), !1179)
  %489 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 24, !dbg !1784
    #dbg_value(ptr addrspace(271) %489, !1142, !DIExpression(), !1179)
  %490 = icmp eq i32 %488, %28, !dbg !1785
  br i1 %490, label %491, label %148, !dbg !1786, !llvm.loop !1787

491:                                              ; preds = %485, %42
  %492 = call ptr @Dma_BeginDirect() #12, !dbg !1790
    #dbg_value(ptr %492, !1025, !DIExpression(), !1791)
  store i64 1152921504606879749, ptr %492, align 8, !dbg !1793
  %493 = getelementptr inbounds nuw i8, ptr %492, i64 8, !dbg !1794
  store i64 14, ptr %493, align 8, !dbg !1795
  %494 = getelementptr inbounds nuw i8, ptr %492, i64 16, !dbg !1796
    #dbg_value(ptr %494, !1025, !DIExpression(), !1791)
  store i64 0, ptr %494, align 8, !dbg !1797
  %495 = getelementptr inbounds nuw i8, ptr %492, i64 24, !dbg !1798
  store i64 20, ptr %495, align 8, !dbg !1799
  %496 = getelementptr inbounds nuw i8, ptr %492, i64 32, !dbg !1800
    #dbg_value(ptr %496, !1025, !DIExpression(), !1791)
  store i64 196608, ptr %496, align 8, !dbg !1801
  %497 = getelementptr inbounds nuw i8, ptr %492, i64 40, !dbg !1802
  store i64 71, ptr %497, align 8, !dbg !1803
  %498 = getelementptr inbounds nuw i8, ptr %492, i64 48, !dbg !1804
    #dbg_value(ptr %498, !1025, !DIExpression(), !1791)
  store i64 822083808, ptr %498, align 8, !dbg !1805
  %499 = getelementptr inbounds nuw i8, ptr %492, i64 56, !dbg !1806
  store i64 78, ptr %499, align 8, !dbg !1807
  %500 = getelementptr inbounds nuw i8, ptr %492, i64 64, !dbg !1808
    #dbg_value(ptr %500, !1025, !DIExpression(), !1791)
  store i64 1, ptr %500, align 8, !dbg !1809
  %501 = getelementptr inbounds nuw i8, ptr %492, i64 72, !dbg !1810
  store i64 70, ptr %501, align 8, !dbg !1811
  %502 = getelementptr inbounds nuw i8, ptr %492, i64 80, !dbg !1812
    #dbg_value(ptr %502, !1025, !DIExpression(), !1791)
  %503 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !1813
  %504 = and i32 %503, 1, !dbg !1814
  %505 = icmp eq i32 %504, 0, !dbg !1815
  %506 = select i1 %505, i64 524400, i64 524288, !dbg !1816
  store i64 %506, ptr %502, align 8, !dbg !1817
  %507 = getelementptr inbounds nuw i8, ptr %492, i64 88, !dbg !1818
  store i64 76, ptr %507, align 8, !dbg !1819
  %508 = getelementptr inbounds nuw i8, ptr %492, i64 96, !dbg !1820
    #dbg_value(ptr %508, !1025, !DIExpression(), !1791)
  call void @Dma_EndDirect(ptr noundef nonnull %508) #12, !dbg !1821
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #11, !dbg !1822
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #11, !dbg !1822
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #11, !dbg !1822
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #11, !dbg !1822
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !1822
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !1822
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !1822
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !1822
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !1822
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !1822
  ret void, !dbg !1823
}

; Function Attrs: noimplicitfloat
declare !dbg !1824 dso_local void @IVec4_Set(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1828 dso_local void @IVec4_ToFloat12(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1831 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1832 dso_local void @Mtx_ProjectPointStq(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1835 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1838 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1841 dso_local void @IVec4_ToFloat(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1844 dso_local void @Vec4_Clamp(ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1847 dso_local void @Vec4_ToInt(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1850 dso_local void @Tex_Upload(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @EftBurst_AllocPtcl() local_unnamed_addr #6 !dbg !1851 {
  %1 = load ptr addrspace(271), ptr @gEftBurst, align 4, !dbg !1858
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 576, !dbg !1859
    #dbg_value(ptr addrspace(271) %2, !1855, !DIExpression(), !1860)
    #dbg_value(i32 350, !1857, !DIExpression(), !1860)
  br label %3, !dbg !1861

3:                                                ; preds = %36, %0
  %4 = phi ptr addrspace(271) [ %2, %0 ], [ %37, %36 ], !dbg !1860
  %5 = phi i32 [ 350, %0 ], [ %38, %36 ], !dbg !1860
    #dbg_value(i32 %5, !1857, !DIExpression(), !1860)
    #dbg_value(ptr addrspace(271) %4, !1855, !DIExpression(), !1860)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !1862
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1862
  %8 = icmp eq i32 %7, 0, !dbg !1865
  br i1 %8, label %17, label %20, !dbg !1866

9:                                                ; preds = %32
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 448
  br label %17, !dbg !1867

11:                                               ; preds = %28
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 336
  br label %17, !dbg !1867

13:                                               ; preds = %24
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 224
  br label %17, !dbg !1867

15:                                               ; preds = %20
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112
  br label %17, !dbg !1867

17:                                               ; preds = %3, %15, %13, %11, %9
  %18 = phi ptr addrspace(271) [ %16, %15 ], [ %14, %13 ], [ %12, %11 ], [ %10, %9 ], [ %4, %3 ], !dbg !1860
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1867
  br label %40, !dbg !1869

20:                                               ; preds = %3
    #dbg_value(ptr addrspace(271) %4, !1855, !DIExpression(DW_OP_plus_uconst, 112, DW_OP_stack_value), !1860)
    #dbg_value(i32 %5, !1857, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !1860)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 176, !dbg !1862
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !1862
  %23 = icmp eq i32 %22, 0, !dbg !1870
  br i1 %23, label %15, label %24, !dbg !1871

24:                                               ; preds = %20
    #dbg_value(ptr addrspace(271) %4, !1855, !DIExpression(DW_OP_plus_uconst, 224, DW_OP_stack_value), !1860)
    #dbg_value(i32 %5, !1857, !DIExpression(DW_OP_constu, 2, DW_OP_minus, DW_OP_stack_value), !1860)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 288, !dbg !1862
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !1862
  %27 = icmp eq i32 %26, 0, !dbg !1872
  br i1 %27, label %13, label %28, !dbg !1873

28:                                               ; preds = %24
    #dbg_value(ptr addrspace(271) %4, !1855, !DIExpression(DW_OP_plus_uconst, 336, DW_OP_stack_value), !1860)
    #dbg_value(i32 %5, !1857, !DIExpression(DW_OP_constu, 3, DW_OP_minus, DW_OP_stack_value), !1860)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 400, !dbg !1862
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !1862
  %31 = icmp eq i32 %30, 0, !dbg !1874
  br i1 %31, label %11, label %32, !dbg !1875

32:                                               ; preds = %28
    #dbg_value(ptr addrspace(271) %4, !1855, !DIExpression(DW_OP_plus_uconst, 448, DW_OP_stack_value), !1860)
    #dbg_value(i32 %5, !1857, !DIExpression(DW_OP_constu, 4, DW_OP_minus, DW_OP_stack_value), !1860)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 512, !dbg !1862
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !1862
  %35 = icmp eq i32 %34, 0, !dbg !1876
  br i1 %35, label %9, label %36, !dbg !1877

36:                                               ; preds = %32
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 560, !dbg !1878
    #dbg_value(ptr addrspace(271) %37, !1855, !DIExpression(), !1860)
  %38 = add nsw i32 %5, -5, !dbg !1879
    #dbg_value(i32 %38, !1857, !DIExpression(), !1860)
  %39 = icmp eq i32 %38, 0, !dbg !1880
  br i1 %39, label %40, label %3, !dbg !1881, !llvm.loop !1882

40:                                               ; preds = %36, %17
  %41 = phi ptr [ %19, %17 ], [ null, %36 ], !dbg !1860
  ret ptr %41, !dbg !1884
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBurst_InitSpark(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1885 {
    #dbg_value(ptr %0, !1889, !DIExpression(), !1892)
    #dbg_value(i32 %1, !1890, !DIExpression(), !1892)
  %3 = sitofp i32 %1 to float, !dbg !1893
    #dbg_value(float %3, !1891, !DIExpression(), !1892)
  %4 = fsub float -4.000000e+01, %3, !dbg !1894
  tail call void @Vec4_Set(ptr noundef %0, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef %4, float noundef 0.000000e+00) #12, !dbg !1895
  %5 = tail call i32 @Port_Rand() #12, !dbg !1896
  %6 = and i32 %5, 255, !dbg !1897
  %7 = add nsw i32 %6, -127, !dbg !1898
  %8 = sitofp i32 %7 to float, !dbg !1899
  %9 = fmul float %8, 0x3FB9999980000000, !dbg !1900
  %10 = fmul float %9, 7.812500e-03, !dbg !1901
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1902
  store float %10, ptr %11, align 4, !dbg !1903
  %12 = tail call i32 @Port_Rand() #12, !dbg !1904
  %13 = and i32 %12, 255, !dbg !1905
  %14 = add nsw i32 %13, -127, !dbg !1906
  %15 = sitofp i32 %14 to float, !dbg !1907
  %16 = fmul float %15, 0x3FB9999980000000, !dbg !1908
  %17 = fmul float %16, 7.812500e-03, !dbg !1909
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1910
  store float %17, ptr %18, align 4, !dbg !1911
  %19 = tail call i32 @Port_Rand() #12, !dbg !1912
  %20 = and i32 %19, 127, !dbg !1913
  %21 = uitofp nneg i32 %20 to float, !dbg !1914
  %22 = fmul float %21, 7.812500e-03, !dbg !1915
  %23 = fsub float -1.000000e+00, %22, !dbg !1916
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1917
  store float %23, ptr %24, align 4, !dbg !1918
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !1919
  store float 0.000000e+00, ptr %25, align 4, !dbg !1920
  tail call void @Vec3_Normalize(ptr noundef nonnull %11, ptr noundef nonnull %11) #12, !dbg !1921
  tail call void @Vec4_Scale(ptr noundef nonnull %11, ptr noundef nonnull %11, float noundef 1.000000e+00) #12, !dbg !1922
  %26 = load float, ptr %24, align 4, !dbg !1923
  %27 = fadd float %26, -1.000000e+00, !dbg !1924
  store float %27, ptr %24, align 4, !dbg !1925
  %28 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gEftBurstRes, i64 4), align 4, !dbg !1926
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 16, !dbg !1927
  %30 = load ptr addrspace(271), ptr addrspace(271) %29, align 4, !dbg !1927
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 320, !dbg !1928
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !1929
  store ptr addrspace(271) %31, ptr %32, align 4, !dbg !1930
  %33 = fmul float %3, 0x3FD9999980000000, !dbg !1931
  %34 = fsub float 1.700000e+01, %33, !dbg !1932
  %35 = load ptr addrspace(271), ptr @gEftBurst, align 4, !dbg !1933
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 16, !dbg !1934
  %37 = load float, ptr addrspace(271) %36, align 4, !dbg !1934
  %38 = fadd float %34, %37, !dbg !1935
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !1936
  store float %38, ptr %39, align 4, !dbg !1937
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !1938
  store i32 66, ptr %40, align 4, !dbg !1939
  %41 = sub nsw i32 25, %1, !dbg !1940
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !1941
  store i32 %41, ptr %42, align 4, !dbg !1942
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1943
  store i32 %41, ptr %43, align 4, !dbg !1944
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 92, !dbg !1945
  store i32 8421504, ptr %44, align 4, !dbg !1946
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !1947
  store i32 16, ptr %45, align 4, !dbg !1948
  %46 = icmp sgt i32 %1, 24, !dbg !1949
  br i1 %46, label %47, label %48, !dbg !1951

47:                                               ; preds = %2
  store i32 1, ptr %43, align 4, !dbg !1952
  br label %48, !dbg !1954

48:                                               ; preds = %47, %2
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !1955
  store ptr addrspace(271) addrspacecast (ptr @EftBurst_UpdateSpark to ptr addrspace(271)), ptr %49, align 4, !dbg !1956
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !1957
  store ptr addrspace(271) addrspacecast (ptr @EftBurst_DrawSprite to ptr addrspace(271)), ptr %50, align 4, !dbg !1958
  ret void, !dbg !1959
}

; Function Attrs: noimplicitfloat
declare !dbg !1960 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1963 dso_local i32 @Port_Rand() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1966 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftBurst_UpdateSpark(ptr noundef %0) #0 !dbg !1967 {
    #dbg_value(ptr %0, !1971, !DIExpression(), !1972)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1973
  tail call void @Vec4_Add(ptr noundef %0, ptr noundef %0, ptr noundef nonnull %2) #12, !dbg !1974
  tail call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef 0x3FEF5C28E0000000) #12, !dbg !1975
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !1976
  %4 = load float, ptr %3, align 4, !dbg !1977
  %5 = fadd float %4, 0xBFD3333320000000, !dbg !1978
  store float %5, ptr %3, align 4, !dbg !1979
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1980
  %7 = load i32, ptr %6, align 4, !dbg !1980
  %8 = icmp slt i32 %7, 10, !dbg !1982
  br i1 %8, label %9, label %11, !dbg !1983

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !1984
  store i32 %7, ptr %10, align 4, !dbg !1986
  br label %11, !dbg !1987

11:                                               ; preds = %9, %1
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !1988
  %13 = load i32, ptr %12, align 4, !dbg !1988
  %14 = and i32 %13, 2, !dbg !1990
  %15 = icmp eq i32 %14, 0, !dbg !1991
  br i1 %15, label %20, label %16, !dbg !1992

16:                                               ; preds = %11
  %17 = icmp eq i32 %7, 0, !dbg !1993
  br i1 %17, label %20, label %18, !dbg !1996

18:                                               ; preds = %16
  %19 = add nsw i32 %7, -1, !dbg !1997
  store i32 %19, ptr %6, align 4, !dbg !1999
  br label %20, !dbg !2000

20:                                               ; preds = %11, %18, %16
  %21 = phi i32 [ 0, %16 ], [ 1, %18 ], [ 1, %11 ], !dbg !1972
  ret i32 %21, !dbg !2001
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBurst_InitStreak(ptr noundef initializes((0, 32), (76, 84)) %0) local_unnamed_addr #0 !dbg !2002 {
  %2 = alloca %struct.EftVec16, align 16, !DIAssignID !2014
    #dbg_assign(i1 poison, !2008, !DIExpression(), !2014, ptr %2, !DIExpression(), !2015)
    #dbg_value(ptr %0, !2004, !DIExpression(), !2016)
  tail call void @EftBurst_InitDebris(ptr noundef %0) #13, !dbg !2017
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !2018
  store i32 242, ptr %3, align 4, !dbg !2019
  %4 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gEftBurstRes, i64 4), align 4, !dbg !2020
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !2021
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2021
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 192, !dbg !2022
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !2023
  store ptr addrspace(271) %7, ptr %8, align 4, !dbg !2024
  %9 = tail call i32 @Port_Rand() #12, !dbg !2025
  %10 = and i32 %9, 15, !dbg !2026
  %11 = add nuw nsw i32 %10, 7, !dbg !2027
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2028
  store i32 %11, ptr %12, align 4, !dbg !2029
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !2030
  store i32 %11, ptr %13, align 4, !dbg !2031
  %14 = tail call i32 @Port_Rand() #12, !dbg !2032
  %15 = and i32 %14, 31, !dbg !2033
  %16 = uitofp nneg i32 %15 to float, !dbg !2034
  %17 = fmul float %16, 3.125000e-02, !dbg !2035
  %18 = fmul float %17, 1.500000e+00, !dbg !2036
  %19 = fadd float %18, 2.500000e+00, !dbg !2037
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !2038
  store float %19, ptr %20, align 4, !dbg !2039
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !2040
  tail call void @Vec4_Set(ptr noundef nonnull %21, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00) #12, !dbg !2041
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !2042
  tail call void @Vec4_Set(ptr noundef nonnull %22, float noundef 0.000000e+00, float noundef 0x3FF91EB840000000, float noundef 0.000000e+00, float noundef 0.000000e+00) #12, !dbg !2043
  %23 = load ptr addrspace(271), ptr @gEftBurst, align 4, !dbg !2044
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 4, !dbg !2045
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !2045
  %26 = sitofp i32 %25 to float, !dbg !2046
  %27 = fmul float %26, 0x3F5B4E81A0000000, !dbg !2047
    #dbg_value(float %27, !2005, !DIExpression(), !2016)
  %28 = load float, ptr @gEftBurstStreakAngle, align 4, !dbg !2048
  %29 = fmul float %28, 0x40091EB840000000, !dbg !2049
  %30 = fdiv float %29, 1.800000e+02, !dbg !2050
    #dbg_value(float %30, !2006, !DIExpression(), !2016)
  %31 = fcmp ogt float %27, 1.000000e+00, !dbg !2051
  %32 = select i1 %31, float 1.000000e+00, float %27, !dbg !2053
    #dbg_value(float %32, !2005, !DIExpression(), !2016)
  %33 = tail call i32 @Port_Rand() #12, !dbg !2054
  %34 = and i32 %33, 31, !dbg !2055
  %35 = uitofp nneg i32 %34 to float, !dbg !2056
  %36 = fmul float %35, 3.125000e-02, !dbg !2057
  %37 = fadd float %32, 2.000000e+00, !dbg !2058
  %38 = fmul float %36, %37, !dbg !2059
  %39 = fadd float %38, 1.000000e+01, !dbg !2060
    #dbg_value(float %39, !2007, !DIExpression(), !2016)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !2061
  %40 = tail call float @Port_cosf(float noundef %30) #12, !dbg !2062
  %41 = fmul float %40, %39, !dbg !2063
  store float %41, ptr %2, align 16, !dbg !2064, !DIAssignID !2065
    #dbg_assign(float %41, !2008, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2065, ptr %2, !DIExpression(), !2015)
  %42 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2066
  %43 = tail call float @Port_sinf(float noundef %30) #12, !dbg !2067
  %44 = fmul float %43, %39, !dbg !2068
  store float %44, ptr %42, align 4, !dbg !2064, !DIAssignID !2069
    #dbg_assign(float %44, !2008, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2069, ptr %42, !DIExpression(), !2015)
  %45 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !2066
  store float -5.000000e+01, ptr %45, align 8, !dbg !2064, !DIAssignID !2070
    #dbg_assign(float -5.000000e+01, !2008, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2070, ptr %45, !DIExpression(), !2015)
  %46 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !2066
  store float 0.000000e+00, ptr %46, align 4, !dbg !2064, !DIAssignID !2071
    #dbg_assign(float 0.000000e+00, !2008, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2071, ptr %46, !DIExpression(), !2015)
  call void @Vec4_Copy(ptr noundef %0, ptr noundef nonnull %2) #12, !dbg !2072
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef 0x3FA47AE140000000) #12, !dbg !2073
  %47 = call i32 @Port_Rand() #12, !dbg !2074
  %48 = and i32 %47, 31, !dbg !2075
  %49 = uitofp nneg i32 %48 to float, !dbg !2076
  %50 = fdiv float %49, 1.500000e+01, !dbg !2077
  %51 = fmul float %50, 0x3FE3333320000000, !dbg !2078
  %52 = fmul float %32, 0x3FC9999980000000, !dbg !2079
  %53 = fsub float %52, %51, !dbg !2080
  store float %53, ptr %45, align 8, !dbg !2081, !DIAssignID !2082
    #dbg_assign(float %53, !2008, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2082, ptr %45, !DIExpression(), !2015)
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2083
  call void @Vec4_Copy(ptr noundef nonnull %54, ptr noundef nonnull %2) #12, !dbg !2084
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !2085
  %55 = load float, ptr @gEftBurstStreakAngle, align 4, !dbg !2086
  %56 = fmul float %55, 0x40091EB840000000, !dbg !2087
  %57 = fdiv float %56, 1.800000e+02, !dbg !2088
  call void @Vec4_Set(ptr noundef nonnull %22, float noundef 0xBFB65431E0000000, float noundef 0x3FF91EB840000000, float noundef %57, float noundef 0.000000e+00) #12, !dbg !2089
  %58 = call i32 @Port_Rand() #12, !dbg !2090
  %59 = and i32 %58, 1, !dbg !2092
  %60 = icmp eq i32 %59, 0, !dbg !2093
  br i1 %60, label %64, label %61, !dbg !2094

61:                                               ; preds = %1
  %62 = load i32, ptr %3, align 4, !dbg !2095
  %63 = or i32 %62, 8, !dbg !2097
  store i32 %63, ptr %3, align 4, !dbg !2098
  br label %64, !dbg !2099

64:                                               ; preds = %1, %61
  %65 = phi i32 [ 48, %61 ], [ 64, %1 ], !dbg !2100
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 92, !dbg !2100
  store i32 %65, ptr %66, align 4, !dbg !2100
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !2100
  store i32 80, ptr %67, align 4, !dbg !2100
  %68 = call i32 @Port_Rand() #12, !dbg !2101
  %69 = and i32 %68, 63, !dbg !2102
  %70 = uitofp nneg i32 %69 to float, !dbg !2103
  %71 = load float, ptr @gEftBurstStreakAngle, align 4, !dbg !2104
  %72 = fadd float %71, %70, !dbg !2105
  %73 = fcmp ogt float %72, 1.800000e+02, !dbg !2106
  %74 = fadd float %72, -3.600000e+02, !dbg !2108
  %75 = select i1 %73, float %74, float %72, !dbg !2108
  store float %75, ptr @gEftBurstStreakAngle, align 4, !dbg !2016
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !2109
  store ptr addrspace(271) addrspacecast (ptr @EftBurst_UpdateStreak to ptr addrspace(271)), ptr %76, align 4, !dbg !2110
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !2111
  store ptr addrspace(271) addrspacecast (ptr @EftBurst_DrawQuadRot to ptr addrspace(271)), ptr %77, align 4, !dbg !2112
  ret void, !dbg !2113
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBurst_InitDebris(ptr noundef initializes((0, 32), (76, 84)) %0) local_unnamed_addr #0 !dbg !2114 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !2118
    #dbg_assign(i1 poison, !2117, !DIExpression(), !2118, ptr %2, !DIExpression(), !2119)
    #dbg_value(ptr %0, !2116, !DIExpression(), !2119)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !2120
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !2121
  store i32 75, ptr %3, align 4, !dbg !2122
  %4 = tail call i32 @Port_Rand() #12, !dbg !2123
  %5 = shl i32 %4, 1, !dbg !2124
  %6 = and i32 %5, 254, !dbg !2124
  %7 = uitofp nneg i32 %6 to float, !dbg !2124
  %8 = fmul float %7, 7.812500e-03, !dbg !2125
  %9 = fadd float %8, 4.000000e+00, !dbg !2126
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !2127
  store float %9, ptr %10, align 4, !dbg !2128
  %11 = tail call i32 @Port_Rand() #12, !dbg !2129
  %12 = and i32 %11, 255, !dbg !2130
  %13 = add nsw i32 %12, -127, !dbg !2131
  %14 = sitofp i32 %13 to float, !dbg !2132
  %15 = fmul float %14, 8.000000e+00, !dbg !2133
  %16 = fmul float %15, 7.812500e-03, !dbg !2134
  store float %16, ptr %0, align 4, !dbg !2135
  %17 = tail call i32 @Port_Rand() #12, !dbg !2136
  %18 = and i32 %17, 255, !dbg !2137
  %19 = add nsw i32 %18, -127, !dbg !2138
  %20 = sitofp i32 %19 to float, !dbg !2139
  %21 = fmul float %20, 8.000000e+00, !dbg !2140
  %22 = fmul float %21, 7.812500e-03, !dbg !2141
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2142
  store float %22, ptr %23, align 4, !dbg !2143
  %24 = tail call i32 @Port_Rand() #12, !dbg !2144
  %25 = shl i32 %24, 1, !dbg !2145
  %26 = and i32 %25, 254, !dbg !2145
  %27 = uitofp nneg i32 %26 to float, !dbg !2145
  %28 = fmul float %27, 7.812500e-03, !dbg !2146
  %29 = fsub float -5.100000e+01, %28, !dbg !2147
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2148
  store float %29, ptr %30, align 4, !dbg !2149
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2150
  store float 0.000000e+00, ptr %31, align 4, !dbg !2151
  %32 = tail call i32 @Port_Rand() #12, !dbg !2152
  %33 = and i32 %32, 255, !dbg !2153
  %34 = add nsw i32 %33, -127, !dbg !2154
  %35 = sitofp i32 %34 to float, !dbg !2155
  %36 = fmul float %35, 0x3FB9999980000000, !dbg !2156
  %37 = fmul float %36, 7.812500e-03, !dbg !2157
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2158
  store float %37, ptr %38, align 4, !dbg !2159
  %39 = tail call i32 @Port_Rand() #12, !dbg !2160
  %40 = and i32 %39, 255, !dbg !2161
  %41 = add nsw i32 %40, -127, !dbg !2162
  %42 = sitofp i32 %41 to float, !dbg !2163
  %43 = fmul float %42, 0x3FB9999980000000, !dbg !2164
  %44 = fmul float %43, 7.812500e-03, !dbg !2165
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !2166
  store float %44, ptr %45, align 4, !dbg !2167
  %46 = tail call i32 @Port_Rand() #12, !dbg !2168
  %47 = and i32 %46, 127, !dbg !2169
  %48 = uitofp nneg i32 %47 to float, !dbg !2170
  %49 = fmul float %48, 0xBFC9999980000000, !dbg !2171
  %50 = fmul float %49, 7.812500e-03, !dbg !2172
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !2173
  store float %50, ptr %51, align 4, !dbg !2174
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !2175
  store float 0.000000e+00, ptr %52, align 4, !dbg !2176
  %53 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 16) #12, !dbg !2177
  %54 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !2178
  store float 4.500000e+01, ptr %54, align 4, !dbg !2179, !DIAssignID !2180
    #dbg_assign(float 4.500000e+01, !2117, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2180, ptr %54, !DIExpression(), !2119)
  call void @Vec4_Sub(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef nonnull %0) #12, !dbg !2181
  store float 0.000000e+00, ptr %54, align 4, !dbg !2182, !DIAssignID !2183
    #dbg_assign(float 0.000000e+00, !2117, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2183, ptr %54, !DIExpression(), !2119)
  call void @Vec3_Normalize(ptr noundef nonnull %2, ptr noundef nonnull %2) #12, !dbg !2184
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef 0xBFB9999980000000) #12, !dbg !2185
  call void @Vec4_Add(ptr noundef nonnull %38, ptr noundef nonnull %38, ptr noundef nonnull %2) #12, !dbg !2186
  %55 = call i32 @Port_Rand() #12, !dbg !2187
  %56 = and i32 %55, 3, !dbg !2188
  %57 = add nuw nsw i32 %56, 31, !dbg !2189
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !2190
  store i32 %57, ptr %58, align 4, !dbg !2191
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2192
  store i32 %57, ptr %59, align 4, !dbg !2193
  %60 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gEftBurstRes, i64 4), align 4, !dbg !2194
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 16, !dbg !2195
  %62 = load ptr addrspace(271), ptr addrspace(271) %61, align 4, !dbg !2195
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 192, !dbg !2196
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !2197
  store ptr addrspace(271) %63, ptr %64, align 4, !dbg !2198
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !2199
  store ptr addrspace(271) addrspacecast (ptr @EftBurst_UpdateDebris to ptr addrspace(271)), ptr %65, align 4, !dbg !2200
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !2201
  store ptr addrspace(271) addrspacecast (ptr @EftBurst_DrawSprite to ptr addrspace(271)), ptr %66, align 4, !dbg !2202
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 92, !dbg !2203
  store i32 6316128, ptr %67, align 4, !dbg !2204
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !2205
  store i32 0, ptr %68, align 4, !dbg !2206
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !2207
  ret void, !dbg !2208
}

; Function Attrs: noimplicitfloat
declare !dbg !2209 dso_local float @Port_cosf(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2210 dso_local float @Port_sinf(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftBurst_UpdateStreak(ptr noundef %0) #0 !dbg !2211 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !2221
    #dbg_assign(i1 poison, !2214, !DIExpression(), !2221, ptr %2, !DIExpression(), !2222)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !2223
    #dbg_assign(i1 poison, !2215, !DIExpression(), !2223, ptr %3, !DIExpression(), !2222)
    #dbg_value(ptr %0, !2213, !DIExpression(), !2222)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !2224
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !2225
    #dbg_value(ptr addrspace(271) poison, !2217, !DIExpression(), !2222)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2226
    #dbg_value(ptr addrspace(271) poison, !2218, !DIExpression(), !2222)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !2227
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !2228
    #dbg_value(ptr addrspace(271) %6, !2219, !DIExpression(), !2222)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !2229
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !2230
    #dbg_value(ptr addrspace(271) %8, !2220, !DIExpression(), !2222)
  %9 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 16) #12, !dbg !2231
  call void @Vec4_Add(ptr noundef %0, ptr noundef %0, ptr noundef nonnull %4) #12, !dbg !2232
  call void @Vec4_Scale(ptr noundef nonnull %4, ptr noundef nonnull %4, float noundef 0x3FEEF7BDE0000000) #12, !dbg !2233
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef nonnull %2, ptr noundef %0) #12, !dbg !2234
  call void @Vec3_Normalize(ptr noundef nonnull %3, ptr noundef nonnull %3) #12, !dbg !2235
  call void @Vec4_Scale(ptr noundef nonnull %3, ptr noundef nonnull %3, float noundef 0x3FB0B9AF60000000) #12, !dbg !2236
  call void @Vec4_Add(ptr noundef nonnull %4, ptr noundef nonnull %4, ptr noundef nonnull %3) #12, !dbg !2237
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !2238
  store float 0.000000e+00, ptr %10, align 4, !dbg !2239
  call void @Vec4_Add(ptr noundef nonnull %5, ptr noundef nonnull %5, ptr noundef nonnull %7) #12, !dbg !2240
  %11 = load float, ptr addrspace(271) %8, align 4, !dbg !2241
  %12 = fadd float %11, 0xBF81DCF4C0000000, !dbg !2242
  store float %12, ptr addrspace(271) %8, align 4, !dbg !2243
    #dbg_value(i32 0, !2216, !DIExpression(), !2222)
    #dbg_value(i32 0, !2216, !DIExpression(), !2222)
  %13 = load float, ptr addrspace(271) %6, align 4, !dbg !2244
  %14 = fcmp ogt float %13, 0x40091EB840000000, !dbg !2248
  br i1 %14, label %17, label %15, !dbg !2249

15:                                               ; preds = %1
  %16 = fcmp olt float %13, 0xC0091EB840000000, !dbg !2250
  br i1 %16, label %17, label %19, !dbg !2252

17:                                               ; preds = %15, %1
  %18 = phi float [ 0xC0091EB840000000, %1 ], [ 0x40091EB840000000, %15 ]
  store float %18, ptr addrspace(271) %6, align 4, !dbg !2253
  br label %19, !dbg !2244

19:                                               ; preds = %17, %15
    #dbg_value(i32 1, !2216, !DIExpression(), !2222)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !2244
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !2244
  %22 = fcmp ogt float %21, 0x40091EB840000000, !dbg !2254
  br i1 %22, label %25, label %23, !dbg !2255

23:                                               ; preds = %19
  %24 = fcmp olt float %21, 0xC0091EB840000000, !dbg !2256
  br i1 %24, label %25, label %27, !dbg !2257

25:                                               ; preds = %19, %23
  %26 = phi float [ 0x40091EB840000000, %23 ], [ 0xC0091EB840000000, %19 ]
  store float %26, ptr addrspace(271) %20, align 4, !dbg !2253
  br label %27, !dbg !2244

27:                                               ; preds = %25, %23
    #dbg_value(i32 2, !2216, !DIExpression(), !2222)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !2244
  %29 = load float, ptr addrspace(271) %28, align 4, !dbg !2244
  %30 = fcmp ogt float %29, 0x40091EB840000000, !dbg !2258
  br i1 %30, label %33, label %31, !dbg !2259

31:                                               ; preds = %27
  %32 = fcmp olt float %29, 0xC0091EB840000000, !dbg !2260
  br i1 %32, label %33, label %35, !dbg !2261

33:                                               ; preds = %27, %31
  %34 = phi float [ 0x40091EB840000000, %31 ], [ 0xC0091EB840000000, %27 ]
  store float %34, ptr addrspace(271) %28, align 4, !dbg !2253
  br label %35, !dbg !2262

35:                                               ; preds = %33, %31
    #dbg_value(i32 3, !2216, !DIExpression(), !2222)
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !2262
  %37 = load i32, ptr %36, align 4, !dbg !2262
  %38 = and i32 %37, 2, !dbg !2264
  %39 = icmp eq i32 %38, 0, !dbg !2265
  br i1 %39, label %48, label %40, !dbg !2266

40:                                               ; preds = %35
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2267
  %42 = load i32, ptr %41, align 4, !dbg !2267
  %43 = icmp eq i32 %42, 0, !dbg !2270
  br i1 %43, label %48, label %44, !dbg !2271

44:                                               ; preds = %40
  %45 = add nsw i32 %42, -1, !dbg !2272
  store i32 %45, ptr %41, align 4, !dbg !2275
  %46 = icmp eq i32 %45, 0, !dbg !2276
  br i1 %46, label %47, label %48, !dbg !2277

47:                                               ; preds = %44
  call void @EftBurst_InitStreak(ptr noundef nonnull %0) #13, !dbg !2278
  br label %48, !dbg !2280

48:                                               ; preds = %35, %44, %47, %40
  %49 = phi i32 [ 0, %40 ], [ 1, %47 ], [ 1, %44 ], [ 1, %35 ], !dbg !2222
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !2281
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !2281
  ret i32 %49, !dbg !2282
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBurst_InitFlash(ptr noundef initializes((64, 84)) %0) local_unnamed_addr #0 !dbg !2283 {
    #dbg_value(ptr %0, !2285, !DIExpression(), !2286)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !2287
  store i32 122, ptr %2, align 4, !dbg !2288
  %3 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gEftBurstRes, i64 4), align 4, !dbg !2289
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !2290
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !2290
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !2291
  store ptr addrspace(271) %5, ptr %6, align 4, !dbg !2292
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2293
  store i32 10, ptr %7, align 4, !dbg !2294
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !2295
  store i32 10, ptr %8, align 4, !dbg !2296
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !2297
  store float 1.000000e+01, ptr %9, align 4, !dbg !2298
  tail call void @Vec4_Set(ptr noundef %0, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef -5.500000e+01, float noundef 0.000000e+00) #12, !dbg !2299
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2300
  tail call void @Vec4_Set(ptr noundef nonnull %10, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00) #12, !dbg !2301
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !2302
  store i32 128, ptr %11, align 4, !dbg !2303
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 92, !dbg !2304
  store i32 8421504, ptr %12, align 4, !dbg !2305
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !2306
  store ptr addrspace(271) addrspacecast (ptr @EftBurst_UpdateFlash to ptr addrspace(271)), ptr %13, align 4, !dbg !2307
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !2308
  store ptr addrspace(271) addrspacecast (ptr @EftBurst_DrawQuadRot to ptr addrspace(271)), ptr %14, align 4, !dbg !2309
  ret void, !dbg !2310
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftBurst_UpdateFlash(ptr noundef %0) #0 !dbg !2311 {
    #dbg_value(ptr %0, !2313, !DIExpression(), !2314)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2315
  tail call void @Vec4_Add(ptr noundef %0, ptr noundef %0, ptr noundef nonnull %2) #12, !dbg !2316
  tail call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef 0x3FEEF7BDE0000000) #12, !dbg !2317
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !2318
  %4 = load float, ptr %3, align 4, !dbg !2318
  %5 = fadd float %4, 0x3FB9999980000000, !dbg !2319
  %6 = fmul float %5, 0x3FF3333320000000, !dbg !2320
  store float %6, ptr %3, align 4, !dbg !2321
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !2322
  %8 = load i32, ptr %7, align 4, !dbg !2322
  %9 = and i32 %8, 2, !dbg !2324
  %10 = icmp eq i32 %9, 0, !dbg !2325
  br i1 %10, label %17, label %11, !dbg !2326

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2327
  %13 = load i32, ptr %12, align 4, !dbg !2327
  %14 = icmp eq i32 %13, 0, !dbg !2330
  br i1 %14, label %17, label %15, !dbg !2331

15:                                               ; preds = %11
  %16 = add nsw i32 %13, -1, !dbg !2332
  store i32 %16, ptr %12, align 4, !dbg !2334
  br label %17, !dbg !2335

17:                                               ; preds = %1, %15, %11
  %18 = phi i32 [ 0, %11 ], [ 1, %15 ], [ 1, %1 ], !dbg !2314
  ret i32 %18, !dbg !2336
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBurst_InitRing(ptr noundef initializes((64, 84), (92, 100), (104, 108)) %0) local_unnamed_addr #0 !dbg !2337 {
    #dbg_value(ptr %0, !2339, !DIExpression(), !2340)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !2341
  store i32 74, ptr %2, align 4, !dbg !2342
  %3 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gEftBurstRes, i64 4), align 4, !dbg !2343
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !2344
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !2344
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 64, !dbg !2345
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !2346
  store ptr addrspace(271) %6, ptr %7, align 4, !dbg !2347
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2348
  store i32 8, ptr %8, align 4, !dbg !2349
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !2350
  store i32 8, ptr %9, align 4, !dbg !2351
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !2352
  store float 0x3FB9999980000000, ptr %10, align 4, !dbg !2353
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 92, !dbg !2354
  store i32 7372928, ptr %11, align 4, !dbg !2355
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !2356
  store i32 64, ptr %12, align 4, !dbg !2357
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 104, !dbg !2358
  store float 7.000000e+01, ptr %13, align 4, !dbg !2359
  tail call void @Vec4_Set(ptr noundef %0, float noundef -5.000000e+00, float noundef 0.000000e+00, float noundef -5.100000e+01, float noundef 0.000000e+00) #12, !dbg !2360
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2361
  tail call void @Vec4_Set(ptr noundef nonnull %14, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00) #12, !dbg !2362
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !2363
  store ptr addrspace(271) addrspacecast (ptr @EftBurst_UpdateRing to ptr addrspace(271)), ptr %15, align 4, !dbg !2364
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !2365
  store ptr addrspace(271) addrspacecast (ptr @EftBurst_DrawQuadRot to ptr addrspace(271)), ptr %16, align 4, !dbg !2366
  ret void, !dbg !2367
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftBurst_UpdateRing(ptr noundef %0) #0 !dbg !2368 {
    #dbg_value(ptr %0, !2370, !DIExpression(), !2371)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2372
  tail call void @Vec4_Add(ptr noundef %0, ptr noundef %0, ptr noundef nonnull %2) #12, !dbg !2373
  tail call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef 0x3FEEF7BDE0000000) #12, !dbg !2374
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !2375
  %4 = load i32, ptr %3, align 4, !dbg !2375
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2376
  %6 = load i32, ptr %5, align 4, !dbg !2376
  %7 = sub nsw i32 %4, %6, !dbg !2377
  %8 = sitofp i32 %7 to float, !dbg !2378
  %9 = sitofp i32 %4 to float, !dbg !2379
  %10 = fdiv float %8, %9, !dbg !2380
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !2381
  %12 = fcmp ogt float %10, 5.000000e-01, !dbg !2382
  %13 = fsub float 1.000000e+00, %10, !dbg !2384
  %14 = select i1 %12, float %13, float %10, !dbg !2384
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 104, !dbg !2385
  %16 = load float, ptr %15, align 4, !dbg !2385
  %17 = fmul float %16, %14, !dbg !2386
  %18 = fadd float %17, 1.000000e+01, !dbg !2387
  store float %18, ptr %11, align 4, !dbg !2388
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !2389
  %20 = load i32, ptr %19, align 4, !dbg !2389
  %21 = and i32 %20, 2, !dbg !2391
  %22 = icmp eq i32 %21, 0, !dbg !2392
  br i1 %22, label %27, label %23, !dbg !2393

23:                                               ; preds = %1
  %24 = icmp eq i32 %6, 0, !dbg !2394
  br i1 %24, label %27, label %25, !dbg !2397

25:                                               ; preds = %23
  %26 = add nsw i32 %6, -1, !dbg !2398
  store i32 %26, ptr %5, align 4, !dbg !2400
  br label %27, !dbg !2401

27:                                               ; preds = %1, %25, %23
  %28 = phi i32 [ 0, %23 ], [ 1, %25 ], [ 1, %1 ], !dbg !2371
  ret i32 %28, !dbg !2402
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBurst_InitGlow(ptr noundef %0) local_unnamed_addr #0 !dbg !2403 {
    #dbg_value(ptr %0, !2405, !DIExpression(), !2406)
  tail call void @Vec4_Set(ptr noundef %0, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef -5.100000e+01, float noundef 0.000000e+00) #12, !dbg !2407
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2408
  tail call void @Vec4_Set(ptr noundef nonnull %2, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00) #12, !dbg !2409
  %3 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gEftBurstRes, i64 4), align 4, !dbg !2410
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !2411
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !2411
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 256, !dbg !2412
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !2413
  store ptr addrspace(271) %6, ptr %7, align 4, !dbg !2414
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !2415
  store float 4.000000e+01, ptr %8, align 4, !dbg !2416
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !2417
  store i32 3, ptr %9, align 4, !dbg !2418
  %10 = tail call i32 @Port_Rand() #12, !dbg !2419
  %11 = and i32 %10, 15, !dbg !2420
  %12 = add nuw nsw i32 %11, 47, !dbg !2421
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2422
  store i32 %12, ptr %13, align 4, !dbg !2423
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !2424
  store i32 %12, ptr %14, align 4, !dbg !2425
  store float 1.000000e+01, ptr %8, align 4, !dbg !2426
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !2427
  store ptr addrspace(271) addrspacecast (ptr @EftBurst_DrawQuad to ptr addrspace(271)), ptr %15, align 4, !dbg !2428
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !2429
  store ptr addrspace(271) addrspacecast (ptr @EftBurst_UpdateGlow to ptr addrspace(271)), ptr %16, align 4, !dbg !2430
  ret void, !dbg !2431
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftBurst_UpdateGlow(ptr noundef %0) #0 !dbg !2432 {
    #dbg_value(ptr %0, !2434, !DIExpression(), !2435)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2436
  tail call void @Vec4_Add(ptr noundef %0, ptr noundef %0, ptr noundef nonnull %2) #12, !dbg !2437
  tail call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef 0x3FEEF7BDE0000000) #12, !dbg !2438
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !2439
  %4 = load float, ptr %3, align 4, !dbg !2440
  %5 = fadd float %4, 0x3FD6666660000000, !dbg !2441
  store float %5, ptr %3, align 4, !dbg !2442
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !2443
  %7 = load i32, ptr %6, align 4, !dbg !2443
  %8 = and i32 %7, 2, !dbg !2445
  %9 = icmp eq i32 %8, 0, !dbg !2446
  br i1 %9, label %16, label %10, !dbg !2447

10:                                               ; preds = %1
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2448
  %12 = load i32, ptr %11, align 4, !dbg !2448
  %13 = icmp eq i32 %12, 0, !dbg !2451
  br i1 %13, label %16, label %14, !dbg !2452

14:                                               ; preds = %10
  %15 = add nsw i32 %12, -1, !dbg !2453
  store i32 %15, ptr %11, align 4, !dbg !2455
  br label %16, !dbg !2456

16:                                               ; preds = %1, %14, %10
  %17 = phi i32 [ 0, %10 ], [ 1, %14 ], [ 1, %1 ], !dbg !2435
  ret i32 %17, !dbg !2457
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftBurst_UpdateDebris(ptr noundef %0) #0 !dbg !2458 {
    #dbg_value(ptr %0, !2460, !DIExpression(), !2461)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2462
  tail call void @Vec4_Add(ptr noundef %0, ptr noundef %0, ptr noundef nonnull %2) #12, !dbg !2463
  tail call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef 0x3FEF5C28E0000000) #12, !dbg !2464
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2465
  %4 = load i32, ptr %3, align 4, !dbg !2465
  %5 = mul nsw i32 %4, 48, !dbg !2466
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !2467
  %7 = load i32, ptr %6, align 4, !dbg !2467
  %8 = sdiv i32 %5, %7, !dbg !2468
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !2469
  %10 = icmp sgt i32 %8, 24, !dbg !2470
  %11 = sub nsw i32 48, %8
  %12 = select i1 %10, i32 %11, i32 %8, !dbg !2472
  store i32 %12, ptr %9, align 4, !dbg !2461
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !2473
  %14 = load i32, ptr %13, align 4, !dbg !2473
  %15 = and i32 %14, 2, !dbg !2475
  %16 = icmp eq i32 %15, 0, !dbg !2476
  br i1 %16, label %21, label %17, !dbg !2477

17:                                               ; preds = %1
  %18 = icmp eq i32 %4, 0, !dbg !2478
  br i1 %18, label %21, label %19, !dbg !2481

19:                                               ; preds = %17
  %20 = add nsw i32 %4, -1, !dbg !2482
  store i32 %20, ptr %3, align 4, !dbg !2484
  br label %21, !dbg !2485

21:                                               ; preds = %1, %19, %17
  %22 = phi i32 [ 0, %17 ], [ 1, %19 ], [ 1, %1 ], !dbg !2461
  ret i32 %22, !dbg !2486
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftBurst_UpdateMove(ptr noundef %0) local_unnamed_addr #0 !dbg !2487 {
    #dbg_value(ptr %0, !2489, !DIExpression(), !2490)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2491
  tail call void @Vec4_Add(ptr noundef %0, ptr noundef %0, ptr noundef nonnull %2) #12, !dbg !2492
  tail call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef 0x3FEEF7BDE0000000) #12, !dbg !2493
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !2494
  %4 = load i32, ptr %3, align 4, !dbg !2494
  %5 = and i32 %4, 2, !dbg !2496
  %6 = icmp eq i32 %5, 0, !dbg !2497
  br i1 %6, label %13, label %7, !dbg !2498

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2499
  %9 = load i32, ptr %8, align 4, !dbg !2499
  %10 = icmp eq i32 %9, 0, !dbg !2502
  br i1 %10, label %13, label %11, !dbg !2503

11:                                               ; preds = %7
  %12 = add nsw i32 %9, -1, !dbg !2504
  store i32 %12, ptr %8, align 4, !dbg !2506
  br label %13, !dbg !2507

13:                                               ; preds = %1, %11, %7
  %14 = phi i32 [ 0, %7 ], [ 1, %11 ], [ 1, %1 ], !dbg !2490
  ret i32 %14, !dbg !2508
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBurstLayer_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !2509 {
    #dbg_value(ptr %0, !2511, !DIExpression(), !2512)
  %2 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 1, i32 noundef 4) #12, !dbg !2513
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2514
  store ptr addrspace(271) %3, ptr addrspace(271) addrspacecast (ptr @gEftBurstRes to ptr addrspace(271)), align 4, !dbg !2515
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBurstRes to ptr addrspace(271)), i32 16), align 4, !dbg !2516
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBurstRes to ptr addrspace(271)), i32 20), align 4, !dbg !2517
  ret void, !dbg !2518
}

; Function Attrs: noimplicitfloat
declare !dbg !2519 dso_local ptr @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftBurstLayer_Term() local_unnamed_addr #7 !dbg !2522 {
  ret void, !dbg !2523
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBurstLayer_Update() local_unnamed_addr #0 !dbg !2524 {
  %1 = alloca i32, align 4, !DIAssignID !2527
    #dbg_assign(i1 poison, !2526, !DIExpression(), !2527, ptr %1, !DIExpression(), !2528)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #11, !dbg !2529
  %2 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBurstRes to ptr addrspace(271)), i32 16), align 4, !dbg !2530
  %3 = icmp eq i32 %2, 0, !dbg !2532
  br i1 %3, label %8, label %4, !dbg !2533

4:                                                ; preds = %0
  store i32 0, ptr %1, align 4, !dbg !2534, !DIAssignID !2536
    #dbg_assign(i32 0, !2526, !DIExpression(), !2536, ptr %1, !DIExpression(), !2528)
  %5 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurstRes to ptr addrspace(271)), align 4, !dbg !2537
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2538
  %7 = call ptr @BtlTaskList_AddTail(ptr noundef %6, ptr noundef nonnull @gEftBurstClass, ptr noundef nonnull %1) #12, !dbg !2539
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBurstRes to ptr addrspace(271)), i32 16), align 4, !dbg !2540
  br label %8, !dbg !2541

8:                                                ; preds = %4, %0
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #11, !dbg !2542
  ret void, !dbg !2543
}

; Function Attrs: noimplicitfloat
declare !dbg !2544 dso_local ptr @BtlTaskList_AddTail(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBurst_Init() local_unnamed_addr #0 !dbg !2561 {
  %1 = tail call ptr @Heap_Alloc(i32 noundef 39792, i32 noundef 32, i32 noundef 0, i32 noundef 2) #12, !dbg !2565
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !2566
  store ptr addrspace(271) %2, ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !2567
  %3 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 39792) #12, !dbg !2568
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBurstRes to ptr addrspace(271)), i32 20), align 4, !dbg !2569
    #dbg_value(i32 0, !2563, !DIExpression(), !2570)
    #dbg_value(i32 0, !2564, !DIExpression(), !2570)
  br label %4, !dbg !2571

4:                                                ; preds = %0, %4
  %5 = phi i32 [ 0, %0 ], [ %13, %4 ]
  %6 = phi i32 [ 0, %0 ], [ %12, %4 ]
    #dbg_value(i32 %5, !2564, !DIExpression(), !2570)
    #dbg_value(i32 %6, !2563, !DIExpression(), !2570)
  %7 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !2572
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 %5, !dbg !2575
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 576, !dbg !2576
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !2577
  %11 = tail call ptr @memset(ptr noundef %10, i32 noundef 0, i32 noundef 112) #12, !dbg !2578
  %12 = add nuw nsw i32 %6, 1, !dbg !2579
    #dbg_value(i32 %12, !2563, !DIExpression(), !2570)
  %13 = add nuw nsw i32 %5, 112, !dbg !2580
    #dbg_value(i32 %13, !2564, !DIExpression(), !2570)
  %14 = icmp eq i32 %12, 350, !dbg !2581
  br i1 %14, label %15, label %4, !dbg !2582, !llvm.loop !2583

15:                                               ; preds = %4
  %16 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !2586
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 8, !dbg !2587
  store float 8.000000e+00, ptr addrspace(271) %17, align 4, !dbg !2588
  %18 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !2589
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 12, !dbg !2590
  store float 2.000000e+01, ptr addrspace(271) %19, align 4, !dbg !2591
  %20 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !2592
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !2593
  store i32 0, ptr addrspace(271) %21, align 4, !dbg !2594
  %22 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !2595
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 39776, !dbg !2596
  store i32 60, ptr addrspace(271) %23, align 4, !dbg !2597
  %24 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBurstRes to ptr addrspace(271)), i32 8), align 4, !dbg !2598
  %25 = ptrtoint ptr addrspace(271) %24 to i32, !dbg !2599
  %26 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !2600
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 24, !dbg !2601
  store i32 %25, ptr addrspace(271) %27, align 4, !dbg !2602
  %28 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !2603
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 28, !dbg !2604
  store i32 -1, ptr addrspace(271) %29, align 4, !dbg !2605
  %30 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !2606
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 32, !dbg !2607
  store i32 -1, ptr addrspace(271) %31, align 4, !dbg !2608
  %32 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !2609
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 24, !dbg !2610
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !2611
  tail call void @EftCam_Start(ptr noundef %34) #12, !dbg !2612
  tail call void @EftCam_SetHold(i32 noundef 1) #12, !dbg !2613
  ret void, !dbg !2614
}

; Function Attrs: noimplicitfloat
declare !dbg !2615 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2618 dso_local void @EftCam_Start(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2621 dso_local void @EftCam_SetHold(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBurst_Term() local_unnamed_addr #0 !dbg !2624 {
  %1 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !2625
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !2627
  br i1 %2, label %5, label %3, !dbg !2628

3:                                                ; preds = %0
  %4 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !2629
  tail call void @Heap_Free(ptr noundef %4) #12, !dbg !2631
  store ptr addrspace(271) null, ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !2632
  br label %5, !dbg !2633

5:                                                ; preds = %3, %0
  ret void, !dbg !2634
}

; Function Attrs: noimplicitfloat
declare !dbg !2635 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBurst_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !2636 {
    #dbg_value(ptr %0, !2638, !DIExpression(), !2685)
  %2 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBurstRes to ptr addrspace(271)), i32 20), align 4, !dbg !2686
  %3 = icmp eq i32 %2, 0, !dbg !2688
  br i1 %3, label %5, label %4, !dbg !2689

4:                                                ; preds = %1
  tail call void @BtlTask_SetDead(ptr noundef %0) #12, !dbg !2690
  tail call void @EftCam_Stop() #12, !dbg !2692
  br label %434, !dbg !2693

5:                                                ; preds = %1
  %6 = tail call ptr @Battle_GetWork() #12, !dbg !2694
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 6640, !dbg !2696
  %8 = load i64, ptr %7, align 8, !dbg !2696
  %9 = and i64 %8, 256, !dbg !2697
  %10 = icmp eq i64 %9, 0, !dbg !2698
  br i1 %10, label %11, label %434, !dbg !2699

11:                                               ; preds = %5
  %12 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !2700
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !2701
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !2701
  %15 = icmp eq i32 %14, 0, !dbg !2702
  br i1 %15, label %16, label %66, !dbg !2703

16:                                               ; preds = %11
  %17 = tail call ptr addrspace(271) @EftBurst_AllocPtcl() #12, !dbg !2704
    #dbg_value(ptr addrspace(271) %17, !2641, !DIExpression(), !2705)
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !2706
  br i1 %18, label %41, label %19, !dbg !2708

19:                                               ; preds = %16
  %20 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !2709
    #dbg_value(ptr %20, !2339, !DIExpression(), !2711)
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 80, !dbg !2713
  store i32 74, ptr %21, align 4, !dbg !2714
  %22 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gEftBurstRes, i64 4), align 4, !dbg !2715
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 16, !dbg !2716
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !2716
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 64, !dbg !2717
  %26 = getelementptr inbounds nuw i8, ptr %20, i64 72, !dbg !2718
  store ptr addrspace(271) %25, ptr %26, align 4, !dbg !2719
  %27 = getelementptr inbounds nuw i8, ptr %20, i64 64, !dbg !2720
  store i32 8, ptr %27, align 4, !dbg !2721
  %28 = getelementptr inbounds nuw i8, ptr %20, i64 68, !dbg !2722
  store i32 8, ptr %28, align 4, !dbg !2723
  %29 = getelementptr inbounds nuw i8, ptr %20, i64 76, !dbg !2724
  store float 0x3FB9999980000000, ptr %29, align 4, !dbg !2725
  %30 = getelementptr inbounds nuw i8, ptr %20, i64 92, !dbg !2726
  store i32 7372928, ptr %30, align 4, !dbg !2727
  %31 = getelementptr inbounds nuw i8, ptr %20, i64 96, !dbg !2728
  store i32 64, ptr %31, align 4, !dbg !2729
  %32 = getelementptr inbounds nuw i8, ptr %20, i64 104, !dbg !2730
  store float 7.000000e+01, ptr %32, align 4, !dbg !2731
  tail call void @Vec4_Set(ptr noundef %20, float noundef -5.000000e+00, float noundef 0.000000e+00, float noundef -5.100000e+01, float noundef 0.000000e+00) #12, !dbg !2732
  %33 = getelementptr inbounds nuw i8, ptr %20, i64 16, !dbg !2733
  tail call void @Vec4_Set(ptr noundef nonnull %33, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00) #12, !dbg !2734
  %34 = getelementptr inbounds nuw i8, ptr %20, i64 84, !dbg !2735
  store ptr addrspace(271) addrspacecast (ptr @EftBurst_UpdateRing to ptr addrspace(271)), ptr %34, align 4, !dbg !2736
  %35 = getelementptr inbounds nuw i8, ptr %20, i64 88, !dbg !2737
  store ptr addrspace(271) addrspacecast (ptr @EftBurst_DrawQuadRot to ptr addrspace(271)), ptr %35, align 4, !dbg !2738
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 80, !dbg !2739
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !2740
  %38 = or i32 %37, 16, !dbg !2741
  store i32 %38, ptr addrspace(271) %36, align 4, !dbg !2742
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 104, !dbg !2743
  store float 7.000000e+01, ptr addrspace(271) %39, align 4, !dbg !2744
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 96, !dbg !2745
  store i32 32, ptr addrspace(271) %40, align 4, !dbg !2746
  br label %41, !dbg !2747

41:                                               ; preds = %19, %16
  %42 = tail call ptr addrspace(271) @EftBurst_AllocPtcl() #12, !dbg !2748
    #dbg_value(ptr addrspace(271) %42, !2645, !DIExpression(), !2749)
  %43 = icmp eq ptr addrspace(271) %42, null, !dbg !2750
  br i1 %43, label %66, label %44, !dbg !2752

44:                                               ; preds = %41
  %45 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !2753
    #dbg_value(ptr %45, !2339, !DIExpression(), !2755)
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 80, !dbg !2757
  store i32 74, ptr %46, align 4, !dbg !2758
  %47 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gEftBurstRes, i64 4), align 4, !dbg !2759
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 16, !dbg !2760
  %49 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !2760
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 64, !dbg !2761
  %51 = getelementptr inbounds nuw i8, ptr %45, i64 72, !dbg !2762
  store ptr addrspace(271) %50, ptr %51, align 4, !dbg !2763
  %52 = getelementptr inbounds nuw i8, ptr %45, i64 64, !dbg !2764
  store i32 8, ptr %52, align 4, !dbg !2765
  %53 = getelementptr inbounds nuw i8, ptr %45, i64 68, !dbg !2766
  store i32 8, ptr %53, align 4, !dbg !2767
  %54 = getelementptr inbounds nuw i8, ptr %45, i64 76, !dbg !2768
  store float 0x3FB9999980000000, ptr %54, align 4, !dbg !2769
  %55 = getelementptr inbounds nuw i8, ptr %45, i64 92, !dbg !2770
  store i32 7372928, ptr %55, align 4, !dbg !2771
  %56 = getelementptr inbounds nuw i8, ptr %45, i64 96, !dbg !2772
  store i32 64, ptr %56, align 4, !dbg !2773
  %57 = getelementptr inbounds nuw i8, ptr %45, i64 104, !dbg !2774
  store float 7.000000e+01, ptr %57, align 4, !dbg !2775
  tail call void @Vec4_Set(ptr noundef %45, float noundef -5.000000e+00, float noundef 0.000000e+00, float noundef -5.100000e+01, float noundef 0.000000e+00) #12, !dbg !2776
  %58 = getelementptr inbounds nuw i8, ptr %45, i64 16, !dbg !2777
  tail call void @Vec4_Set(ptr noundef nonnull %58, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00) #12, !dbg !2778
  %59 = getelementptr inbounds nuw i8, ptr %45, i64 84, !dbg !2779
  store ptr addrspace(271) addrspacecast (ptr @EftBurst_UpdateRing to ptr addrspace(271)), ptr %59, align 4, !dbg !2780
  %60 = getelementptr inbounds nuw i8, ptr %45, i64 88, !dbg !2781
  store ptr addrspace(271) addrspacecast (ptr @EftBurst_DrawQuadRot to ptr addrspace(271)), ptr %60, align 4, !dbg !2782
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 80, !dbg !2783
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !2784
  %63 = or i32 %62, 16, !dbg !2785
  store i32 %63, ptr addrspace(271) %61, align 4, !dbg !2786
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 104, !dbg !2787
  store float 5.000000e+01, ptr addrspace(271) %64, align 4, !dbg !2788
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 96, !dbg !2789
  store i32 64, ptr addrspace(271) %65, align 4, !dbg !2790
  br label %66, !dbg !2791

66:                                               ; preds = %41, %44, %11
  %67 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !2792
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 4, !dbg !2793
  %69 = load i32, ptr addrspace(271) %68, align 4, !dbg !2793
  %70 = icmp eq i32 %69, 7, !dbg !2794
  br i1 %70, label %71, label %89, !dbg !2795

71:                                               ; preds = %66
  %72 = tail call ptr addrspace(271) @EftBurst_AllocPtcl() #12, !dbg !2796
    #dbg_value(ptr addrspace(271) %72, !2647, !DIExpression(), !2797)
  %73 = icmp eq ptr addrspace(271) %72, null, !dbg !2798
  br i1 %73, label %89, label %74, !dbg !2800

74:                                               ; preds = %71
  %75 = addrspacecast ptr addrspace(271) %72 to ptr, !dbg !2801
    #dbg_value(ptr %75, !2285, !DIExpression(), !2803)
  %76 = getelementptr inbounds nuw i8, ptr %75, i64 80, !dbg !2805
  store i32 122, ptr %76, align 4, !dbg !2806
  %77 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gEftBurstRes, i64 4), align 4, !dbg !2807
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 16, !dbg !2808
  %79 = load ptr addrspace(271), ptr addrspace(271) %78, align 4, !dbg !2808
  %80 = getelementptr inbounds nuw i8, ptr %75, i64 72, !dbg !2809
  store ptr addrspace(271) %79, ptr %80, align 4, !dbg !2810
  %81 = getelementptr inbounds nuw i8, ptr %75, i64 64, !dbg !2811
  store i32 10, ptr %81, align 4, !dbg !2812
  %82 = getelementptr inbounds nuw i8, ptr %75, i64 68, !dbg !2813
  store i32 10, ptr %82, align 4, !dbg !2814
  %83 = getelementptr inbounds nuw i8, ptr %75, i64 76, !dbg !2815
  store float 1.000000e+01, ptr %83, align 4, !dbg !2816
  tail call void @Vec4_Set(ptr noundef %75, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef -5.500000e+01, float noundef 0.000000e+00) #12, !dbg !2817
  %84 = getelementptr inbounds nuw i8, ptr %75, i64 16, !dbg !2818
  tail call void @Vec4_Set(ptr noundef nonnull %84, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00) #12, !dbg !2819
  %85 = getelementptr inbounds nuw i8, ptr %75, i64 92, !dbg !2820
  store i32 8421504, ptr %85, align 4, !dbg !2821
  %86 = getelementptr inbounds nuw i8, ptr %75, i64 84, !dbg !2822
  store ptr addrspace(271) addrspacecast (ptr @EftBurst_UpdateFlash to ptr addrspace(271)), ptr %86, align 4, !dbg !2823
  %87 = getelementptr inbounds nuw i8, ptr %75, i64 88, !dbg !2824
  store ptr addrspace(271) addrspacecast (ptr @EftBurst_DrawQuadRot to ptr addrspace(271)), ptr %87, align 4, !dbg !2825
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 96, !dbg !2826
  store i32 69, ptr addrspace(271) %88, align 4, !dbg !2827
  br label %89, !dbg !2828

89:                                               ; preds = %71, %74, %66
  %90 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !2829
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 4, !dbg !2830
  %92 = load i32, ptr addrspace(271) %91, align 4, !dbg !2830
  %93 = icmp eq i32 %92, 10, !dbg !2831
  br i1 %93, label %94, label %107, !dbg !2832

94:                                               ; preds = %89, %100
  %95 = phi i32 [ %101, %100 ], [ 0, %89 ]
    #dbg_value(i32 %95, !2639, !DIExpression(), !2685)
  %96 = tail call ptr addrspace(271) @EftBurst_AllocPtcl() #12, !dbg !2833
    #dbg_value(ptr addrspace(271) %96, !2651, !DIExpression(), !2834)
  %97 = icmp eq ptr addrspace(271) %96, null, !dbg !2835
  br i1 %97, label %100, label %98, !dbg !2837

98:                                               ; preds = %94
  %99 = addrspacecast ptr addrspace(271) %96 to ptr, !dbg !2838
  tail call void @EftBurst_InitStreak(ptr noundef %99) #12, !dbg !2840
  br label %100, !dbg !2841

100:                                              ; preds = %98, %94
  %101 = add nuw nsw i32 %95, 1, !dbg !2842
    #dbg_value(i32 %101, !2639, !DIExpression(), !2685)
  %102 = icmp eq i32 %101, 240, !dbg !2843
  br i1 %102, label %103, label %94, !dbg !2844, !llvm.loop !2845

103:                                              ; preds = %100
  %104 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !2848
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 4
  %106 = load i32, ptr addrspace(271) %105, align 4, !dbg !2849
  br label %107, !dbg !2848

107:                                              ; preds = %103, %89
  %108 = phi i32 [ %106, %103 ], [ %92, %89 ], !dbg !2849
  %109 = icmp eq i32 %108, 30, !dbg !2850
  br i1 %109, label %110, label %128, !dbg !2851

110:                                              ; preds = %107
  %111 = tail call ptr addrspace(271) @EftBurst_AllocPtcl() #12, !dbg !2852
    #dbg_value(ptr addrspace(271) %111, !2657, !DIExpression(), !2853)
  %112 = icmp eq ptr addrspace(271) %111, null, !dbg !2854
  br i1 %112, label %128, label %113, !dbg !2856

113:                                              ; preds = %110
  %114 = addrspacecast ptr addrspace(271) %111 to ptr, !dbg !2857
    #dbg_value(ptr %114, !2285, !DIExpression(), !2859)
  %115 = getelementptr inbounds nuw i8, ptr %114, i64 80, !dbg !2861
  store i32 122, ptr %115, align 4, !dbg !2862
  %116 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gEftBurstRes, i64 4), align 4, !dbg !2863
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 16, !dbg !2864
  %118 = load ptr addrspace(271), ptr addrspace(271) %117, align 4, !dbg !2864
  %119 = getelementptr inbounds nuw i8, ptr %114, i64 72, !dbg !2865
  store ptr addrspace(271) %118, ptr %119, align 4, !dbg !2866
  %120 = getelementptr inbounds nuw i8, ptr %114, i64 64, !dbg !2867
  store i32 10, ptr %120, align 4, !dbg !2868
  %121 = getelementptr inbounds nuw i8, ptr %114, i64 68, !dbg !2869
  store i32 10, ptr %121, align 4, !dbg !2870
  %122 = getelementptr inbounds nuw i8, ptr %114, i64 76, !dbg !2871
  store float 1.000000e+01, ptr %122, align 4, !dbg !2872
  tail call void @Vec4_Set(ptr noundef %114, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef -5.500000e+01, float noundef 0.000000e+00) #12, !dbg !2873
  %123 = getelementptr inbounds nuw i8, ptr %114, i64 16, !dbg !2874
  tail call void @Vec4_Set(ptr noundef nonnull %123, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00) #12, !dbg !2875
  %124 = getelementptr inbounds nuw i8, ptr %114, i64 92, !dbg !2876
  store i32 8421504, ptr %124, align 4, !dbg !2877
  %125 = getelementptr inbounds nuw i8, ptr %114, i64 84, !dbg !2878
  store ptr addrspace(271) addrspacecast (ptr @EftBurst_UpdateFlash to ptr addrspace(271)), ptr %125, align 4, !dbg !2879
  %126 = getelementptr inbounds nuw i8, ptr %114, i64 88, !dbg !2880
  store ptr addrspace(271) addrspacecast (ptr @EftBurst_DrawQuadRot to ptr addrspace(271)), ptr %126, align 4, !dbg !2881
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 96, !dbg !2882
  store i32 32, ptr addrspace(271) %127, align 4, !dbg !2883
  br label %128, !dbg !2884

128:                                              ; preds = %110, %113, %107
  %129 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !2885
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %129, i32 4, !dbg !2886
  %131 = load i32, ptr addrspace(271) %130, align 4, !dbg !2886
  %132 = icmp sgt i32 %131, 8, !dbg !2887
  br i1 %132, label %133, label %163, !dbg !2888

133:                                              ; preds = %128
  %134 = load i32, ptr addrspace(271) %129, align 4, !dbg !2889
  %135 = icmp eq i32 %134, 0, !dbg !2890
  br i1 %135, label %138, label %136, !dbg !2891

136:                                              ; preds = %133
  %137 = add nsw i32 %134, -1, !dbg !2892
  store i32 %137, ptr addrspace(271) %129, align 4, !dbg !2894
  br label %163, !dbg !2895

138:                                              ; preds = %133
  %139 = tail call ptr addrspace(271) @EftBurst_AllocPtcl() #12, !dbg !2896
    #dbg_value(ptr addrspace(271) %139, !2661, !DIExpression(), !2897)
  %140 = icmp eq ptr addrspace(271) %139, null, !dbg !2898
  br i1 %140, label %158, label %141, !dbg !2900

141:                                              ; preds = %138
  %142 = addrspacecast ptr addrspace(271) %139 to ptr, !dbg !2901
    #dbg_value(ptr %142, !2405, !DIExpression(), !2903)
  tail call void @Vec4_Set(ptr noundef %142, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef -5.100000e+01, float noundef 0.000000e+00) #12, !dbg !2905
  %143 = getelementptr inbounds nuw i8, ptr %142, i64 16, !dbg !2906
  tail call void @Vec4_Set(ptr noundef nonnull %143, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00) #12, !dbg !2907
  %144 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gEftBurstRes, i64 4), align 4, !dbg !2908
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 16, !dbg !2909
  %146 = load ptr addrspace(271), ptr addrspace(271) %145, align 4, !dbg !2909
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 256, !dbg !2910
  %148 = getelementptr inbounds nuw i8, ptr %142, i64 72, !dbg !2911
  store ptr addrspace(271) %147, ptr %148, align 4, !dbg !2912
  %149 = getelementptr inbounds nuw i8, ptr %142, i64 76, !dbg !2913
  store float 4.000000e+01, ptr %149, align 4, !dbg !2914
  %150 = getelementptr inbounds nuw i8, ptr %142, i64 80, !dbg !2915
  store i32 3, ptr %150, align 4, !dbg !2916
  %151 = tail call i32 @Port_Rand() #12, !dbg !2917
  %152 = and i32 %151, 15, !dbg !2918
  %153 = add nuw nsw i32 %152, 47, !dbg !2919
  %154 = getelementptr inbounds nuw i8, ptr %142, i64 64, !dbg !2920
  store i32 %153, ptr %154, align 4, !dbg !2921
  %155 = getelementptr inbounds nuw i8, ptr %142, i64 68, !dbg !2922
  store i32 %153, ptr %155, align 4, !dbg !2923
  store float 1.000000e+01, ptr %149, align 4, !dbg !2924
  %156 = getelementptr inbounds nuw i8, ptr %142, i64 88, !dbg !2925
  store ptr addrspace(271) addrspacecast (ptr @EftBurst_DrawQuad to ptr addrspace(271)), ptr %156, align 4, !dbg !2926
  %157 = getelementptr inbounds nuw i8, ptr %142, i64 84, !dbg !2927
  store ptr addrspace(271) addrspacecast (ptr @EftBurst_UpdateGlow to ptr addrspace(271)), ptr %157, align 4, !dbg !2928
  br label %158, !dbg !2929

158:                                              ; preds = %141, %138
  %159 = tail call i32 @Port_Rand() #12, !dbg !2930
  %160 = and i32 %159, 3, !dbg !2931
  %161 = add nuw nsw i32 %160, 5, !dbg !2932
  %162 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !2933
  store i32 %161, ptr addrspace(271) %162, align 4, !dbg !2934
  br label %163

163:                                              ; preds = %136, %158, %128
  %164 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !2935
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 4, !dbg !2936
  %166 = load i32, ptr addrspace(271) %165, align 4, !dbg !2936
  %167 = icmp eq i32 %166, 10, !dbg !2937
  br i1 %167, label %168, label %261, !dbg !2938

168:                                              ; preds = %163, %174
  %169 = phi i32 [ %175, %174 ], [ 0, %163 ]
    #dbg_value(i32 %169, !2639, !DIExpression(), !2685)
  %170 = tail call ptr addrspace(271) @EftBurst_AllocPtcl() #12, !dbg !2939
    #dbg_value(ptr addrspace(271) %170, !2667, !DIExpression(), !2940)
  %171 = icmp eq ptr addrspace(271) %170, null, !dbg !2941
  br i1 %171, label %174, label %172, !dbg !2943

172:                                              ; preds = %168
  %173 = addrspacecast ptr addrspace(271) %170 to ptr, !dbg !2944
  tail call void @EftBurst_InitSpark(ptr noundef %173, i32 noundef %169) #12, !dbg !2946
  br label %174, !dbg !2947

174:                                              ; preds = %172, %168
  %175 = add nuw nsw i32 %169, 1, !dbg !2948
    #dbg_value(i32 %175, !2639, !DIExpression(), !2685)
  %176 = icmp eq i32 %175, 32, !dbg !2949
  br i1 %176, label %177, label %168, !dbg !2950, !llvm.loop !2951

177:                                              ; preds = %174
    #dbg_value(i32 0, !2639, !DIExpression(), !2685)
  %178 = tail call ptr addrspace(271) @EftBurst_AllocPtcl() #12, !dbg !2954
    #dbg_value(ptr addrspace(271) %178, !2673, !DIExpression(), !2955)
  %179 = icmp eq ptr addrspace(271) %178, null, !dbg !2956
  br i1 %179, label %182, label %180, !dbg !2958

180:                                              ; preds = %177
  %181 = addrspacecast ptr addrspace(271) %178 to ptr, !dbg !2959
  tail call void @EftBurst_InitDebris(ptr noundef %181) #12, !dbg !2961
  br label %182, !dbg !2962

182:                                              ; preds = %180, %177
    #dbg_value(i32 1, !2639, !DIExpression(), !2685)
  %183 = tail call ptr addrspace(271) @EftBurst_AllocPtcl() #12, !dbg !2963
    #dbg_value(ptr addrspace(271) %183, !2673, !DIExpression(), !2955)
  %184 = icmp eq ptr addrspace(271) %183, null, !dbg !2964
  br i1 %184, label %187, label %185, !dbg !2965

185:                                              ; preds = %182
  %186 = addrspacecast ptr addrspace(271) %183 to ptr, !dbg !2959
  tail call void @EftBurst_InitDebris(ptr noundef %186) #12, !dbg !2961
  br label %187, !dbg !2962

187:                                              ; preds = %185, %182
    #dbg_value(i32 2, !2639, !DIExpression(), !2685)
  %188 = tail call ptr addrspace(271) @EftBurst_AllocPtcl() #12, !dbg !2966
    #dbg_value(ptr addrspace(271) %188, !2673, !DIExpression(), !2955)
  %189 = icmp eq ptr addrspace(271) %188, null, !dbg !2967
  br i1 %189, label %192, label %190, !dbg !2968

190:                                              ; preds = %187
  %191 = addrspacecast ptr addrspace(271) %188 to ptr, !dbg !2959
  tail call void @EftBurst_InitDebris(ptr noundef %191) #12, !dbg !2961
  br label %192, !dbg !2962

192:                                              ; preds = %190, %187
    #dbg_value(i32 3, !2639, !DIExpression(), !2685)
  %193 = tail call ptr addrspace(271) @EftBurst_AllocPtcl() #12, !dbg !2969
    #dbg_value(ptr addrspace(271) %193, !2673, !DIExpression(), !2955)
  %194 = icmp eq ptr addrspace(271) %193, null, !dbg !2970
  br i1 %194, label %197, label %195, !dbg !2971

195:                                              ; preds = %192
  %196 = addrspacecast ptr addrspace(271) %193 to ptr, !dbg !2959
  tail call void @EftBurst_InitDebris(ptr noundef %196) #12, !dbg !2961
  br label %197, !dbg !2962

197:                                              ; preds = %195, %192
    #dbg_value(i32 4, !2639, !DIExpression(), !2685)
  %198 = tail call ptr addrspace(271) @EftBurst_AllocPtcl() #12, !dbg !2972
    #dbg_value(ptr addrspace(271) %198, !2673, !DIExpression(), !2955)
  %199 = icmp eq ptr addrspace(271) %198, null, !dbg !2973
  br i1 %199, label %202, label %200, !dbg !2974

200:                                              ; preds = %197
  %201 = addrspacecast ptr addrspace(271) %198 to ptr, !dbg !2959
  tail call void @EftBurst_InitDebris(ptr noundef %201) #12, !dbg !2961
  br label %202, !dbg !2962

202:                                              ; preds = %200, %197
    #dbg_value(i32 5, !2639, !DIExpression(), !2685)
  %203 = tail call ptr addrspace(271) @EftBurst_AllocPtcl() #12, !dbg !2975
    #dbg_value(ptr addrspace(271) %203, !2673, !DIExpression(), !2955)
  %204 = icmp eq ptr addrspace(271) %203, null, !dbg !2976
  br i1 %204, label %207, label %205, !dbg !2977

205:                                              ; preds = %202
  %206 = addrspacecast ptr addrspace(271) %203 to ptr, !dbg !2959
  tail call void @EftBurst_InitDebris(ptr noundef %206) #12, !dbg !2961
  br label %207, !dbg !2962

207:                                              ; preds = %205, %202
    #dbg_value(i32 6, !2639, !DIExpression(), !2685)
  %208 = tail call ptr addrspace(271) @EftBurst_AllocPtcl() #12, !dbg !2978
    #dbg_value(ptr addrspace(271) %208, !2673, !DIExpression(), !2955)
  %209 = icmp eq ptr addrspace(271) %208, null, !dbg !2979
  br i1 %209, label %212, label %210, !dbg !2980

210:                                              ; preds = %207
  %211 = addrspacecast ptr addrspace(271) %208 to ptr, !dbg !2959
  tail call void @EftBurst_InitDebris(ptr noundef %211) #12, !dbg !2961
  br label %212, !dbg !2962

212:                                              ; preds = %210, %207
    #dbg_value(i32 7, !2639, !DIExpression(), !2685)
  %213 = tail call ptr addrspace(271) @EftBurst_AllocPtcl() #12, !dbg !2981
    #dbg_value(ptr addrspace(271) %213, !2673, !DIExpression(), !2955)
  %214 = icmp eq ptr addrspace(271) %213, null, !dbg !2982
  br i1 %214, label %217, label %215, !dbg !2983

215:                                              ; preds = %212
  %216 = addrspacecast ptr addrspace(271) %213 to ptr, !dbg !2959
  tail call void @EftBurst_InitDebris(ptr noundef %216) #12, !dbg !2961
  br label %217, !dbg !2962

217:                                              ; preds = %215, %212
    #dbg_value(i32 8, !2639, !DIExpression(), !2685)
  %218 = tail call ptr addrspace(271) @EftBurst_AllocPtcl() #12, !dbg !2984
    #dbg_value(ptr addrspace(271) %218, !2673, !DIExpression(), !2955)
  %219 = icmp eq ptr addrspace(271) %218, null, !dbg !2985
  br i1 %219, label %222, label %220, !dbg !2986

220:                                              ; preds = %217
  %221 = addrspacecast ptr addrspace(271) %218 to ptr, !dbg !2959
  tail call void @EftBurst_InitDebris(ptr noundef %221) #12, !dbg !2961
  br label %222, !dbg !2962

222:                                              ; preds = %220, %217
    #dbg_value(i32 9, !2639, !DIExpression(), !2685)
  %223 = tail call ptr addrspace(271) @EftBurst_AllocPtcl() #12, !dbg !2987
    #dbg_value(ptr addrspace(271) %223, !2673, !DIExpression(), !2955)
  %224 = icmp eq ptr addrspace(271) %223, null, !dbg !2988
  br i1 %224, label %227, label %225, !dbg !2989

225:                                              ; preds = %222
  %226 = addrspacecast ptr addrspace(271) %223 to ptr, !dbg !2959
  tail call void @EftBurst_InitDebris(ptr noundef %226) #12, !dbg !2961
  br label %227, !dbg !2962

227:                                              ; preds = %225, %222
    #dbg_value(i32 10, !2639, !DIExpression(), !2685)
  %228 = tail call ptr addrspace(271) @EftBurst_AllocPtcl() #12, !dbg !2990
    #dbg_value(ptr addrspace(271) %228, !2673, !DIExpression(), !2955)
  %229 = icmp eq ptr addrspace(271) %228, null, !dbg !2991
  br i1 %229, label %232, label %230, !dbg !2992

230:                                              ; preds = %227
  %231 = addrspacecast ptr addrspace(271) %228 to ptr, !dbg !2959
  tail call void @EftBurst_InitDebris(ptr noundef %231) #12, !dbg !2961
  br label %232, !dbg !2962

232:                                              ; preds = %230, %227
    #dbg_value(i32 11, !2639, !DIExpression(), !2685)
  %233 = tail call ptr addrspace(271) @EftBurst_AllocPtcl() #12, !dbg !2993
    #dbg_value(ptr addrspace(271) %233, !2673, !DIExpression(), !2955)
  %234 = icmp eq ptr addrspace(271) %233, null, !dbg !2994
  br i1 %234, label %237, label %235, !dbg !2995

235:                                              ; preds = %232
  %236 = addrspacecast ptr addrspace(271) %233 to ptr, !dbg !2959
  tail call void @EftBurst_InitDebris(ptr noundef %236) #12, !dbg !2961
  br label %237, !dbg !2962

237:                                              ; preds = %235, %232
    #dbg_value(i32 12, !2639, !DIExpression(), !2685)
  %238 = tail call ptr addrspace(271) @EftBurst_AllocPtcl() #12, !dbg !2996
    #dbg_value(ptr addrspace(271) %238, !2673, !DIExpression(), !2955)
  %239 = icmp eq ptr addrspace(271) %238, null, !dbg !2997
  br i1 %239, label %242, label %240, !dbg !2998

240:                                              ; preds = %237
  %241 = addrspacecast ptr addrspace(271) %238 to ptr, !dbg !2959
  tail call void @EftBurst_InitDebris(ptr noundef %241) #12, !dbg !2961
  br label %242, !dbg !2962

242:                                              ; preds = %240, %237
    #dbg_value(i32 13, !2639, !DIExpression(), !2685)
  %243 = tail call ptr addrspace(271) @EftBurst_AllocPtcl() #12, !dbg !2999
    #dbg_value(ptr addrspace(271) %243, !2673, !DIExpression(), !2955)
  %244 = icmp eq ptr addrspace(271) %243, null, !dbg !3000
  br i1 %244, label %247, label %245, !dbg !3001

245:                                              ; preds = %242
  %246 = addrspacecast ptr addrspace(271) %243 to ptr, !dbg !2959
  tail call void @EftBurst_InitDebris(ptr noundef %246) #12, !dbg !2961
  br label %247, !dbg !2962

247:                                              ; preds = %245, %242
    #dbg_value(i32 14, !2639, !DIExpression(), !2685)
  %248 = tail call ptr addrspace(271) @EftBurst_AllocPtcl() #12, !dbg !3002
    #dbg_value(ptr addrspace(271) %248, !2673, !DIExpression(), !2955)
  %249 = icmp eq ptr addrspace(271) %248, null, !dbg !3003
  br i1 %249, label %252, label %250, !dbg !3004

250:                                              ; preds = %247
  %251 = addrspacecast ptr addrspace(271) %248 to ptr, !dbg !2959
  tail call void @EftBurst_InitDebris(ptr noundef %251) #12, !dbg !2961
  br label %252, !dbg !2962

252:                                              ; preds = %250, %247
    #dbg_value(i32 15, !2639, !DIExpression(), !2685)
  %253 = tail call ptr addrspace(271) @EftBurst_AllocPtcl() #12, !dbg !3005
    #dbg_value(ptr addrspace(271) %253, !2673, !DIExpression(), !2955)
  %254 = icmp eq ptr addrspace(271) %253, null, !dbg !3006
  br i1 %254, label %257, label %255, !dbg !3007

255:                                              ; preds = %252
  %256 = addrspacecast ptr addrspace(271) %253 to ptr, !dbg !2959
  tail call void @EftBurst_InitDebris(ptr noundef %256) #12, !dbg !2961
  br label %257, !dbg !2962

257:                                              ; preds = %255, %252
    #dbg_value(i32 16, !2639, !DIExpression(), !2685)
  %258 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !3008
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %258, i32 4
  %260 = load i32, ptr addrspace(271) %259, align 4, !dbg !3009
  br label %261, !dbg !3008

261:                                              ; preds = %257, %163
  %262 = phi i32 [ %260, %257 ], [ %166, %163 ], !dbg !3009
  %263 = icmp sgt i32 %262, 10, !dbg !3010
  br i1 %263, label %264, label %274, !dbg !3011

264:                                              ; preds = %261
  %265 = tail call ptr addrspace(271) @EftBurst_AllocPtcl() #12, !dbg !3012
    #dbg_value(ptr addrspace(271) %265, !2677, !DIExpression(), !3013)
  %266 = icmp eq ptr addrspace(271) %265, null, !dbg !3014
  br i1 %266, label %269, label %267, !dbg !3016

267:                                              ; preds = %264
  %268 = addrspacecast ptr addrspace(271) %265 to ptr, !dbg !3017
  tail call void @EftBurst_InitSpark(ptr noundef %268, i32 noundef 0) #12, !dbg !3019
  br label %269, !dbg !3020

269:                                              ; preds = %267, %264
  %270 = tail call ptr addrspace(271) @EftBurst_AllocPtcl() #12, !dbg !3021
    #dbg_value(ptr addrspace(271) %270, !2681, !DIExpression(), !3022)
  %271 = icmp eq ptr addrspace(271) %270, null, !dbg !3023
  br i1 %271, label %274, label %272, !dbg !3025

272:                                              ; preds = %269
  %273 = addrspacecast ptr addrspace(271) %270 to ptr, !dbg !3026
  tail call void @EftBurst_InitDebris(ptr noundef %273) #12, !dbg !3028
  br label %274, !dbg !3029

274:                                              ; preds = %269, %272, %261
  %275 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !3030
  %276 = getelementptr inbounds nuw i8, ptr addrspace(271) %275, i32 4, !dbg !3032
  %277 = load i32, ptr addrspace(271) %276, align 4, !dbg !3032
  %278 = icmp slt i32 %277, 151, !dbg !3033
  br i1 %278, label %279, label %282, !dbg !3034

279:                                              ; preds = %274
  %280 = add nsw i32 %277, 1, !dbg !3035
  store i32 %280, ptr addrspace(271) %276, align 4, !dbg !3037
  %281 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !3038
  br label %282, !dbg !3040

282:                                              ; preds = %279, %274
  %283 = phi ptr addrspace(271) [ %281, %279 ], [ %275, %274 ], !dbg !3038
  %284 = getelementptr inbounds nuw i8, ptr addrspace(271) %283, i32 8, !dbg !3041
  %285 = load float, ptr addrspace(271) %284, align 4, !dbg !3041
  %286 = fcmp olt float %285, 5.000000e+01, !dbg !3042
  br i1 %286, label %287, label %290, !dbg !3043

287:                                              ; preds = %282
  %288 = fadd float %285, 0x3FD9999980000000, !dbg !3044
  store float %288, ptr addrspace(271) %284, align 4, !dbg !3046
  %289 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !3047
  br label %290, !dbg !3048

290:                                              ; preds = %287, %282
  %291 = phi ptr addrspace(271) [ %289, %287 ], [ %283, %282 ], !dbg !3047
  %292 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 12, !dbg !3049
  %293 = load float, ptr addrspace(271) %292, align 4, !dbg !3050
  %294 = fmul float %293, 0x3FEFD70A20000000, !dbg !3051
  store float %294, ptr addrspace(271) %292, align 4, !dbg !3052
  %295 = tail call i32 @Port_Rand() #12, !dbg !3053
  %296 = and i32 %295, 7, !dbg !3054
  %297 = add nuw nsw i32 %296, 3, !dbg !3055
  %298 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !3056
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %298, i32 20, !dbg !3057
  %300 = load i32, ptr addrspace(271) %299, align 4, !dbg !3058
  %301 = add nsw i32 %297, %300, !dbg !3059
  store i32 %301, ptr addrspace(271) %299, align 4, !dbg !3060
  %302 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !3061
  %303 = getelementptr inbounds nuw i8, ptr addrspace(271) %302, i32 20, !dbg !3063
  %304 = load i32, ptr addrspace(271) %303, align 4, !dbg !3063
  %305 = icmp sgt i32 %304, 360, !dbg !3064
  br i1 %305, label %306, label %311, !dbg !3065

306:                                              ; preds = %290
  %307 = add nsw i32 %304, -360, !dbg !3066
  store i32 %307, ptr addrspace(271) %303, align 4, !dbg !3068
  %308 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !3069
  %309 = getelementptr inbounds nuw i8, ptr addrspace(271) %308, i32 20
  %310 = load i32, ptr addrspace(271) %309, align 4, !dbg !3070
  br label %311, !dbg !3071

311:                                              ; preds = %306, %290
  %312 = phi i32 [ %310, %306 ], [ %304, %290 ], !dbg !3070
  %313 = sitofp i32 %312 to float, !dbg !3072
  %314 = fmul float %313, 0x400921FB40000000, !dbg !3073
  %315 = fdiv float %314, 1.800000e+02, !dbg !3074
  %316 = tail call float @Port_sinf(float noundef %315) #12, !dbg !3075
  %317 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !3076
  %318 = getelementptr inbounds nuw i8, ptr addrspace(271) %317, i32 20, !dbg !3077
  %319 = load i32, ptr addrspace(271) %318, align 4, !dbg !3077
  %320 = shl nsw i32 %319, 1, !dbg !3078
  %321 = srem i32 %320, 360, !dbg !3079
  %322 = sitofp i32 %321 to float, !dbg !3080
  %323 = fmul float %322, 0x400921FB40000000, !dbg !3081
  %324 = fdiv float %323, 1.800000e+02, !dbg !3082
  %325 = tail call float @Port_sinf(float noundef %324) #12, !dbg !3083
  %326 = fadd float %316, %325, !dbg !3084
  %327 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !3085
  %328 = getelementptr inbounds nuw i8, ptr addrspace(271) %327, i32 20, !dbg !3086
  %329 = load i32, ptr addrspace(271) %328, align 4, !dbg !3086
  %330 = mul nsw i32 %329, 3, !dbg !3087
  %331 = srem i32 %330, 360, !dbg !3088
  %332 = sitofp i32 %331 to float, !dbg !3089
  %333 = fmul float %332, 0x400921FB40000000, !dbg !3090
  %334 = fdiv float %333, 1.800000e+02, !dbg !3091
  %335 = tail call float @Port_sinf(float noundef %334) #12, !dbg !3092
  %336 = fadd float %326, %335, !dbg !3093
  %337 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !3094
  %338 = getelementptr inbounds nuw i8, ptr addrspace(271) %337, i32 20, !dbg !3095
  %339 = load i32, ptr addrspace(271) %338, align 4, !dbg !3095
  %340 = shl nsw i32 %339, 2, !dbg !3096
  %341 = srem i32 %340, 360, !dbg !3097
  %342 = sitofp i32 %341 to float, !dbg !3098
  %343 = fmul float %342, 0x400921FB40000000, !dbg !3099
  %344 = fdiv float %343, 1.800000e+02, !dbg !3100
  %345 = tail call float @Port_sinf(float noundef %344) #12, !dbg !3101
  %346 = fadd float %336, %345, !dbg !3102
  %347 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !3103
  %348 = getelementptr inbounds nuw i8, ptr addrspace(271) %347, i32 20, !dbg !3104
  %349 = load i32, ptr addrspace(271) %348, align 4, !dbg !3104
  %350 = mul nsw i32 %349, 5, !dbg !3105
  %351 = srem i32 %350, 360, !dbg !3106
  %352 = sitofp i32 %351 to float, !dbg !3107
  %353 = fmul float %352, 0x400921FB40000000, !dbg !3108
  %354 = fdiv float %353, 1.800000e+02, !dbg !3109
  %355 = tail call float @Port_sinf(float noundef %354) #12, !dbg !3110
  %356 = fadd float %346, %355, !dbg !3111
  %357 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !3112
  %358 = getelementptr inbounds nuw i8, ptr addrspace(271) %357, i32 20, !dbg !3113
  %359 = load i32, ptr addrspace(271) %358, align 4, !dbg !3113
  %360 = mul nsw i32 %359, 6, !dbg !3114
  %361 = srem i32 %360, 360, !dbg !3115
  %362 = sitofp i32 %361 to float, !dbg !3116
  %363 = fmul float %362, 0x400921FB40000000, !dbg !3117
  %364 = fdiv float %363, 1.800000e+02, !dbg !3118
  %365 = tail call float @Port_sinf(float noundef %364) #12, !dbg !3119
  %366 = fadd float %356, %365, !dbg !3120
  %367 = fdiv float %366, 6.000000e+00, !dbg !3121
  %368 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !3122
  %369 = getelementptr inbounds nuw i8, ptr addrspace(271) %368, i32 16, !dbg !3123
  store float %367, ptr addrspace(271) %369, align 4, !dbg !3124
  %370 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !3125
  %371 = getelementptr inbounds nuw i8, ptr addrspace(271) %370, i32 576, !dbg !3126
    #dbg_value(ptr addrspace(271) %371, !2683, !DIExpression(), !3127)
    #dbg_value(i32 0, !2640, !DIExpression(), !2685)
  br label %372, !dbg !3128

372:                                              ; preds = %311, %384
  %373 = phi ptr addrspace(271) [ %371, %311 ], [ %386, %384 ]
  %374 = phi i32 [ 0, %311 ], [ %385, %384 ]
    #dbg_value(ptr addrspace(271) %373, !2683, !DIExpression(), !3127)
    #dbg_value(i32 %374, !2640, !DIExpression(), !2685)
  %375 = getelementptr inbounds nuw i8, ptr addrspace(271) %373, i32 100, !dbg !3129
  store i32 0, ptr addrspace(271) %375, align 4, !dbg !3132
  %376 = getelementptr inbounds nuw i8, ptr addrspace(271) %373, i32 84, !dbg !3133
  %377 = load ptr addrspace(271), ptr addrspace(271) %376, align 4, !dbg !3133
  %378 = icmp eq ptr addrspace(271) %377, null, !dbg !3135
  br i1 %378, label %384, label %379, !dbg !3136

379:                                              ; preds = %372
  %380 = addrspacecast ptr addrspace(271) %373 to ptr, !dbg !3137
  %p32fix.26 = addrspacecast ptr addrspace(271) %377 to ptr
  %381 = tail call i32 %p32fix.26(ptr noundef %380) #12, !dbg !3140
  %382 = icmp eq i32 %381, 0, !dbg !3141
  br i1 %382, label %384, label %383, !dbg !3142

383:                                              ; preds = %379
  store i32 1, ptr addrspace(271) %375, align 4, !dbg !3143
  br label %384, !dbg !3145

384:                                              ; preds = %372, %383, %379
  %385 = add nuw nsw i32 %374, 1, !dbg !3146
    #dbg_value(i32 %385, !2640, !DIExpression(), !2685)
  %386 = getelementptr inbounds nuw i8, ptr addrspace(271) %373, i32 112, !dbg !3147
    #dbg_value(ptr addrspace(271) %386, !2683, !DIExpression(), !3127)
  %387 = icmp eq i32 %385, 350, !dbg !3148
  br i1 %387, label %388, label %372, !dbg !3149, !llvm.loop !3150

388:                                              ; preds = %384
  %389 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !3153
  %390 = getelementptr inbounds nuw i8, ptr addrspace(271) %389, i32 4, !dbg !3155
  %391 = load i32, ptr addrspace(271) %390, align 4, !dbg !3155
  %392 = icmp eq i32 %391, 7, !dbg !3156
  br i1 %392, label %393, label %398, !dbg !3157

393:                                              ; preds = %388
  %394 = tail call i32 @Snd_PlaySeEx(i32 noundef 4, i32 noundef 74, i32 noundef 127, i32 noundef 64, i32 noundef -850) #12, !dbg !3158
  %395 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !3160
  %396 = getelementptr inbounds nuw i8, ptr addrspace(271) %395, i32 4
  %397 = load i32, ptr addrspace(271) %396, align 4, !dbg !3162
  br label %398, !dbg !3163

398:                                              ; preds = %393, %388
  %399 = phi i32 [ %397, %393 ], [ %391, %388 ], !dbg !3162
  %400 = icmp eq i32 %399, 30, !dbg !3164
  br i1 %400, label %401, label %406, !dbg !3165

401:                                              ; preds = %398
  %402 = tail call i32 @Snd_PlaySeEx(i32 noundef 4, i32 noundef 74, i32 noundef 127, i32 noundef 64, i32 noundef -850) #12, !dbg !3166
  %403 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !3168
  %404 = getelementptr inbounds nuw i8, ptr addrspace(271) %403, i32 4
  %405 = load i32, ptr addrspace(271) %404, align 4, !dbg !3170
  br label %406, !dbg !3171

406:                                              ; preds = %401, %398
  %407 = phi i32 [ %405, %401 ], [ %399, %398 ], !dbg !3170
  %408 = icmp sgt i32 %407, 30, !dbg !3172
  br i1 %408, label %409, label %434, !dbg !3173

409:                                              ; preds = %406
  %410 = urem i32 %407, 60, !dbg !3174
  %411 = icmp eq i32 %410, 0, !dbg !3177
  br i1 %411, label %412, label %418, !dbg !3178

412:                                              ; preds = %409
  %413 = tail call i32 @Port_Rand() #12, !dbg !3179
  %414 = srem i32 %413, 100, !dbg !3182
  %415 = icmp slt i32 %414, 20, !dbg !3183
  br i1 %415, label %416, label %418, !dbg !3184

416:                                              ; preds = %412
  %417 = tail call i32 @Snd_PlaySeEx(i32 noundef 4, i32 noundef 71, i32 noundef 127, i32 noundef 64, i32 noundef -500) #12, !dbg !3185
  br label %418, !dbg !3187

418:                                              ; preds = %412, %416, %409
  %419 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !3188
  %420 = getelementptr inbounds nuw i8, ptr addrspace(271) %419, i32 39776, !dbg !3189
  %421 = load i32, ptr addrspace(271) %420, align 4, !dbg !3190
  %422 = add nsw i32 %421, -1, !dbg !3191
  store i32 %422, ptr addrspace(271) %420, align 4, !dbg !3192
  %423 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !3193
  %424 = getelementptr inbounds nuw i8, ptr addrspace(271) %423, i32 39776, !dbg !3195
  %425 = load i32, ptr addrspace(271) %424, align 4, !dbg !3195
  %426 = icmp slt i32 %425, 1, !dbg !3196
  br i1 %426, label %427, label %434, !dbg !3197

427:                                              ; preds = %418
  %428 = tail call i32 @Snd_PlaySeEx(i32 noundef 4, i32 noundef 74, i32 noundef 127, i32 noundef 64, i32 noundef -850) #12, !dbg !3198
  %429 = tail call i32 @Port_Rand() #12, !dbg !3200
  %430 = srem i32 %429, 80, !dbg !3201
  %431 = add nsw i32 %430, 60, !dbg !3202
  %432 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !3203
  %433 = getelementptr inbounds nuw i8, ptr addrspace(271) %432, i32 39776, !dbg !3204
  store i32 %431, ptr addrspace(271) %433, align 4, !dbg !3205
  br label %434, !dbg !3206

434:                                              ; preds = %406, %427, %418, %5, %4
  ret void, !dbg !3207
}

; Function Attrs: noimplicitfloat
declare !dbg !3208 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3209 dso_local void @EftCam_Stop() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3210 dso_local ptr @Battle_GetWork() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3222 dso_local i32 @Snd_PlaySeEx(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBurst_Draw() local_unnamed_addr #0 !dbg !3225 {
  %1 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBurstRes to ptr addrspace(271)), i32 20), align 4, !dbg !3229
  %2 = icmp eq i32 %1, 0, !dbg !3231
  br i1 %2, label %3, label %29, !dbg !3232

3:                                                ; preds = %0
  tail call void @Gfx_AddDefaultEnv() #12, !dbg !3233
  %4 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBurstRes to ptr addrspace(271)), i32 12), align 4, !dbg !3235
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3236
  tail call void @EftBurst_DrawModel(ptr noundef %5, i32 poison) #12, !dbg !3237
    #dbg_value(ptr null, !291, !DIExpression(), !3238)
    #dbg_value(i32 0, !297, !DIExpression(), !3238)
    #dbg_value(i32 0, !298, !DIExpression(), !3238)
  %6 = load ptr addrspace(271), ptr @gEftBurst, align 4, !dbg !3240
    #dbg_value(ptr addrspace(271) %6, !299, !DIExpression(), !3238)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 560, !dbg !3241
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !3241
  %9 = icmp eq ptr addrspace(271) %8, addrspacecast (ptr null to ptr addrspace(271)), !dbg !3242
  br i1 %9, label %12, label %10, !dbg !3243

10:                                               ; preds = %3
  store ptr addrspace(271) addrspacecast (ptr null to ptr addrspace(271)), ptr addrspace(271) %7, align 4, !dbg !3244
  %11 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !3245
  br label %12, !dbg !3246

12:                                               ; preds = %3, %10
  %13 = phi ptr addrspace(271) [ %6, %3 ], [ %11, %10 ], !dbg !3245
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 576, !dbg !3247
    #dbg_value(ptr addrspace(271) %14, !3228, !DIExpression(), !3248)
    #dbg_value(i32 0, !3227, !DIExpression(), !3248)
  br label %15, !dbg !3249

15:                                               ; preds = %12, %25
  %16 = phi ptr addrspace(271) [ %14, %12 ], [ %27, %25 ]
  %17 = phi i32 [ 0, %12 ], [ %26, %25 ]
    #dbg_value(ptr addrspace(271) %16, !3228, !DIExpression(), !3248)
    #dbg_value(i32 %17, !3227, !DIExpression(), !3248)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 100, !dbg !3250
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !3250
  %20 = icmp eq i32 %19, 0, !dbg !3254
  br i1 %20, label %25, label %21, !dbg !3255

21:                                               ; preds = %15
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 88, !dbg !3256
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !3256
  %24 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !3258
  %p32fix.27 = addrspacecast ptr addrspace(271) %23 to ptr
  tail call void %p32fix.27(ptr noundef %24) #12, !dbg !3259
  br label %25, !dbg !3260

25:                                               ; preds = %15, %21
  %26 = add nuw nsw i32 %17, 1, !dbg !3261
    #dbg_value(i32 %26, !3227, !DIExpression(), !3248)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 112, !dbg !3262
    #dbg_value(ptr addrspace(271) %27, !3228, !DIExpression(), !3248)
  %28 = icmp eq i32 %26, 350, !dbg !3263
  br i1 %28, label %29, label %15, !dbg !3264, !llvm.loop !3265

29:                                               ; preds = %25, %0
  ret void, !dbg !3268
}

; Function Attrs: noimplicitfloat
declare !dbg !3269 dso_local void @Gfx_AddDefaultEnv() local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftBurst_PostUpdate() local_unnamed_addr #7 !dbg !3270 {
  ret void, !dbg !3271
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBurst_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !3272 {
    #dbg_value(ptr %0, !3274, !DIExpression(), !3275)
  tail call void @EftCam_Stop() #12, !dbg !3276
  tail call void @BtlTask_SetDead(ptr noundef %0) #12, !dbg !3277
  ret void, !dbg !3278
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBurst_Start() local_unnamed_addr #0 !dbg !3279 {
  %1 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !3282
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 52, !dbg !3283
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !3284
    #dbg_value(ptr addrspace(271) %3, !3281, !DIExpression(), !3285)
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !3286
  %5 = tail call ptr @BtlScene_GetPackEntry(ptr noundef %4, i32 noundef 2) #12, !dbg !3287
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !3288
  store ptr addrspace(271) %6, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBurstRes to ptr addrspace(271)), i32 12), align 4, !dbg !3289
    #dbg_value(ptr %5, !869, !DIExpression(), !3290)
    #dbg_value(i32 poison, !873, !DIExpression(), !3290)
  %7 = getelementptr inbounds nuw i8, ptr %5, i64 20, !dbg !3292
  %8 = load i32, ptr %7, align 4, !dbg !3292
  %9 = icmp eq i32 %8, 1, !dbg !3293
  br i1 %9, label %91, label %10, !dbg !3294

10:                                               ; preds = %0
  %11 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !3295
  %12 = load i32, ptr %11, align 4, !dbg !3296
    #dbg_value(i32 %12, !873, !DIExpression(), !3290)
  store i32 1, ptr %7, align 4, !dbg !3297
  %13 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !3298
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !3298
  %15 = ptrtoint ptr %5 to i64, !dbg !3299
  %16 = trunc i64 %15 to i32, !dbg !3299
  %17 = getelementptr inbounds i8, ptr addrspace(271) %14, i32 %16, !dbg !3300
  store ptr addrspace(271) %17, ptr %13, align 4, !dbg !3301
    #dbg_value(ptr addrspace(271) %17, !870, !DIExpression(), !3290)
  %18 = icmp sgt i32 %12, 0, !dbg !3302
  br i1 %18, label %19, label %70, !dbg !3303

19:                                               ; preds = %10
  %20 = and i32 %12, 3, !dbg !3304
  %21 = icmp eq i32 %20, 0, !dbg !3304
  br i1 %21, label %36, label %22, !dbg !3304

22:                                               ; preds = %19, %22
  %23 = phi i32 [ %33, %22 ], [ %12, %19 ], !dbg !3305
  %24 = phi ptr addrspace(271) [ %32, %22 ], [ %17, %19 ], !dbg !3306
  %25 = phi i32 [ %34, %22 ], [ 0, %19 ]
    #dbg_value(ptr addrspace(271) %24, !870, !DIExpression(), !3290)
    #dbg_value(i32 %23, !872, !DIExpression(), !3290)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 8, !dbg !3307
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !3307
  %28 = getelementptr inbounds i8, ptr addrspace(271) %27, i32 %16, !dbg !3308
  store ptr addrspace(271) %28, ptr addrspace(271) %26, align 4, !dbg !3309
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 12, !dbg !3310
  %30 = load ptr addrspace(271), ptr addrspace(271) %29, align 4, !dbg !3310
  %31 = getelementptr inbounds i8, ptr addrspace(271) %30, i32 %16, !dbg !3311
  store ptr addrspace(271) %31, ptr addrspace(271) %29, align 4, !dbg !3312
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 24, !dbg !3313
    #dbg_value(ptr addrspace(271) %32, !870, !DIExpression(), !3290)
  %33 = add nsw i32 %23, -1, !dbg !3314
    #dbg_value(i32 %33, !872, !DIExpression(), !3290)
  %34 = add i32 %25, 1, !dbg !3315
  %35 = icmp eq i32 %34, %20, !dbg !3315
  br i1 %35, label %36, label %22, !dbg !3315, !llvm.loop !3316

36:                                               ; preds = %22, %19
  %37 = phi i32 [ %12, %19 ], [ %33, %22 ]
  %38 = phi ptr addrspace(271) [ %17, %19 ], [ %32, %22 ]
  %39 = icmp ult i32 %12, 4, !dbg !3304
  br i1 %39, label %70, label %40, !dbg !3304

40:                                               ; preds = %36, %40
  %41 = phi i32 [ %68, %40 ], [ %37, %36 ], !dbg !3305
  %42 = phi ptr addrspace(271) [ %67, %40 ], [ %38, %36 ], !dbg !3306
    #dbg_value(ptr addrspace(271) %42, !870, !DIExpression(), !3290)
    #dbg_value(i32 %41, !872, !DIExpression(), !3290)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 8, !dbg !3307
  %44 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !3307
  %45 = getelementptr inbounds i8, ptr addrspace(271) %44, i32 %16, !dbg !3317
  store ptr addrspace(271) %45, ptr addrspace(271) %43, align 4, !dbg !3318
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 12, !dbg !3310
  %47 = load ptr addrspace(271), ptr addrspace(271) %46, align 4, !dbg !3310
  %48 = getelementptr inbounds i8, ptr addrspace(271) %47, i32 %16, !dbg !3319
  store ptr addrspace(271) %48, ptr addrspace(271) %46, align 4, !dbg !3320
    #dbg_value(ptr addrspace(271) %42, !870, !DIExpression(DW_OP_plus_uconst, 24, DW_OP_stack_value), !3290)
    #dbg_value(i32 %41, !872, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3290)
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 32, !dbg !3307
  %50 = load ptr addrspace(271), ptr addrspace(271) %49, align 4, !dbg !3307
  %51 = getelementptr inbounds i8, ptr addrspace(271) %50, i32 %16, !dbg !3321
  store ptr addrspace(271) %51, ptr addrspace(271) %49, align 4, !dbg !3322
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 36, !dbg !3310
  %53 = load ptr addrspace(271), ptr addrspace(271) %52, align 4, !dbg !3310
  %54 = getelementptr inbounds i8, ptr addrspace(271) %53, i32 %16, !dbg !3323
  store ptr addrspace(271) %54, ptr addrspace(271) %52, align 4, !dbg !3324
    #dbg_value(ptr addrspace(271) %42, !870, !DIExpression(DW_OP_plus_uconst, 48, DW_OP_stack_value), !3290)
    #dbg_value(i32 %41, !872, !DIExpression(DW_OP_constu, 2, DW_OP_minus, DW_OP_stack_value), !3290)
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 56, !dbg !3307
  %56 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !3307
  %57 = getelementptr inbounds i8, ptr addrspace(271) %56, i32 %16, !dbg !3325
  store ptr addrspace(271) %57, ptr addrspace(271) %55, align 4, !dbg !3326
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 60, !dbg !3310
  %59 = load ptr addrspace(271), ptr addrspace(271) %58, align 4, !dbg !3310
  %60 = getelementptr inbounds i8, ptr addrspace(271) %59, i32 %16, !dbg !3327
  store ptr addrspace(271) %60, ptr addrspace(271) %58, align 4, !dbg !3328
    #dbg_value(ptr addrspace(271) %42, !870, !DIExpression(DW_OP_plus_uconst, 72, DW_OP_stack_value), !3290)
    #dbg_value(i32 %41, !872, !DIExpression(DW_OP_constu, 3, DW_OP_minus, DW_OP_stack_value), !3290)
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 80, !dbg !3307
  %62 = load ptr addrspace(271), ptr addrspace(271) %61, align 4, !dbg !3307
  %63 = getelementptr inbounds i8, ptr addrspace(271) %62, i32 %16, !dbg !3329
  store ptr addrspace(271) %63, ptr addrspace(271) %61, align 4, !dbg !3330
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 84, !dbg !3310
  %65 = load ptr addrspace(271), ptr addrspace(271) %64, align 4, !dbg !3310
  %66 = getelementptr inbounds i8, ptr addrspace(271) %65, i32 %16, !dbg !3331
  store ptr addrspace(271) %66, ptr addrspace(271) %64, align 4, !dbg !3332
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 96, !dbg !3333
    #dbg_value(ptr addrspace(271) %67, !870, !DIExpression(), !3290)
  %68 = add nsw i32 %41, -4, !dbg !3334
    #dbg_value(i32 %68, !872, !DIExpression(), !3290)
  %69 = icmp eq i32 %68, 0, !dbg !3335
  br i1 %69, label %70, label %40, !dbg !3336, !llvm.loop !3337

70:                                               ; preds = %36, %40, %10
  %71 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !3339
  %72 = load ptr addrspace(271), ptr %71, align 4, !dbg !3339
  %73 = getelementptr inbounds i8, ptr addrspace(271) %72, i32 %16, !dbg !3340
  store ptr addrspace(271) %73, ptr %71, align 4, !dbg !3341
    #dbg_value(ptr addrspace(271) %73, !871, !DIExpression(), !3290)
    #dbg_value(i32 0, !872, !DIExpression(), !3290)
  %74 = getelementptr inbounds nuw i8, ptr %5, i64 12
  %75 = load i32, ptr %74, align 4, !dbg !3342
  %76 = icmp sgt i32 %75, 0, !dbg !3343
  br i1 %76, label %77, label %91, !dbg !3344

77:                                               ; preds = %70, %77
  %78 = phi i32 [ %88, %77 ], [ 0, %70 ]
  %79 = phi ptr addrspace(271) [ %87, %77 ], [ %73, %70 ]
    #dbg_value(i32 %78, !872, !DIExpression(), !3290)
    #dbg_value(ptr addrspace(271) %79, !871, !DIExpression(), !3290)
  %80 = load i32, ptr addrspace(271) %79, align 8, !dbg !3345
  %81 = add nsw i32 %80, %16, !dbg !3346
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 56, !dbg !3347
  store i32 %81, ptr addrspace(271) %82, align 8, !dbg !3348
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 4, !dbg !3349
  %84 = load i32, ptr addrspace(271) %83, align 4, !dbg !3349
  %85 = add nsw i32 %84, %16, !dbg !3350
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 60, !dbg !3351
  store i32 %85, ptr addrspace(271) %86, align 4, !dbg !3352
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 64, !dbg !3353
    #dbg_value(ptr addrspace(271) %87, !871, !DIExpression(), !3290)
  %88 = add nuw nsw i32 %78, 1, !dbg !3354
    #dbg_value(i32 %88, !872, !DIExpression(), !3290)
  %89 = load i32, ptr %74, align 4, !dbg !3342
  %90 = icmp slt i32 %88, %89, !dbg !3355
  br i1 %90, label %77, label %91, !dbg !3356, !llvm.loop !3357

91:                                               ; preds = %77, %0, %70
  %92 = tail call ptr @BtlScene_GetPackEntry(ptr noundef %4, i32 noundef 3) #12, !dbg !3360
  %93 = addrspacecast ptr %92 to ptr addrspace(271), !dbg !3361
  store ptr addrspace(271) %93, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBurstRes to ptr addrspace(271)), i32 4), align 4, !dbg !3362
  tail call void @Res_RelocateOffsets(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBurstRes to ptr addrspace(271)), i32 4) to ptr), ptr noundef %92, ptr noundef %92) #12, !dbg !3363
  %94 = tail call ptr @BtlScene_GetPackEntry(ptr noundef %4, i32 noundef 1) #12, !dbg !3364
  %95 = addrspacecast ptr %94 to ptr addrspace(271), !dbg !3365
  store ptr addrspace(271) %95, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBurstRes to ptr addrspace(271)), i32 8), align 4, !dbg !3366
  store i32 1, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBurstRes to ptr addrspace(271)), i32 16), align 4, !dbg !3367
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBurstRes to ptr addrspace(271)), i32 20), align 4, !dbg !3368
  ret void, !dbg !3369
}

; Function Attrs: noimplicitfloat
declare !dbg !3370 dso_local ptr @BtlScene_GetPackEntry(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3373 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftBurst_IsBusy() local_unnamed_addr #8 !dbg !3376 {
  %1 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftBurst to ptr addrspace(271)), align 4, !dbg !3377
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !3379
  br i1 %2, label %7, label %3, !dbg !3380

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !3381
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !3381
  %6 = icmp slt i32 %5, 150, !dbg !3382
  br i1 %6, label %8, label %7, !dbg !3383

7:                                                ; preds = %3, %0
  br label %8, !dbg !3384

8:                                                ; preds = %3, %7
  %9 = phi i32 [ 0, %7 ], [ 1, %3 ], !dbg !3385
  ret i32 %9, !dbg !3386
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftBurst_End() local_unnamed_addr #9 !dbg !3387 {
  store i32 1, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBurstRes to ptr addrspace(271)), i32 20), align 4, !dbg !3388
  ret void, !dbg !3389
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @Eft_IsScreenPosVisible(ptr noundef readonly captures(none) %0) local_unnamed_addr #10 !dbg !3390 {
    #dbg_value(ptr %0, !3392, !DIExpression(), !3394)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !3395
    #dbg_value(ptr addrspace(271) %2, !3393, !DIExpression(), !3394)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8, !dbg !3396
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !3396
  %5 = icmp slt i32 %4, 1, !dbg !3398
  br i1 %5, label %17, label %6, !dbg !3399

6:                                                ; preds = %1
  %7 = load i32, ptr addrspace(271) %2, align 4, !dbg !3400
  %8 = add i32 %7, -38912, !dbg !3402
  %9 = icmp ult i32 %8, -12287, !dbg !3402
  br i1 %9, label %17, label %10, !dbg !3402

10:                                               ; preds = %6
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !3403
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !3403
  %13 = icmp sgt i32 %12, 38143, !dbg !3405
  br i1 %13, label %17, label %14, !dbg !3406

14:                                               ; preds = %10
  %15 = icmp sgt i32 %12, 27392, !dbg !3407
  %16 = zext i1 %15 to i32, !dbg !3394
  br label %17, !dbg !3394

17:                                               ; preds = %14, %10, %6, %1
  %18 = phi i32 [ 0, %10 ], [ 0, %1 ], [ 0, %6 ], [ %16, %14 ], !dbg !3394
  ret i32 %18, !dbg !3409
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @Eft_IsScreenPosInFront(ptr noundef readonly captures(none) %0) local_unnamed_addr #10 !dbg !3410 {
    #dbg_value(ptr %0, !3412, !DIExpression(), !3413)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3414
  %3 = load i32, ptr %2, align 4, !dbg !3414
  %4 = icmp sgt i32 %3, 0, !dbg !3415
  %5 = zext i1 %4 to i32, !dbg !3416
  ret i32 %5, !dbg !3417
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #11 = { nounwind }
attributes #12 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #13 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!167, !168, !169, !170, !171, !172, !173}
!llvm.ident = !{!174}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/port/build/gen/src/src/battle/eft_d_b.c", directory: "/src")
!2 = !{!3, !13, !25, !27, !29, !32, !47, !19, !39, !50, !44, !69, !30, !86, !98, !146, !150, !154, !126, !157, !161, !131, !164}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !5, line: 13, baseType: !6)
!5 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !5, line: 8, size: 128, elements: !7)
!7 = !{!8, !10, !11, !12}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !6, file: !5, line: 9, baseType: !9, size: 32)
!9 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!10 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !6, file: !5, line: 10, baseType: !9, size: 32, offset: 32)
!11 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !6, file: !5, line: 11, baseType: !9, size: 32, offset: 64)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !6, file: !5, line: 12, baseType: !9, size: 32, offset: 96)
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 32)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftScrPos", file: !15, line: 33, baseType: !16)
!15 = !DIFile(filename: "include/battle/eft_d.h", directory: "/src")
!16 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftScrPos", file: !15, line: 28, size: 128, elements: !17)
!17 = !{!18, !22, !23, !24}
!18 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !16, file: !15, line: 29, baseType: !19, size: 32)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !20, line: 17, baseType: !21)
!20 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!21 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !16, file: !15, line: 30, baseType: !19, size: 32, offset: 32)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !16, file: !15, line: 31, baseType: !19, size: 32, offset: 64)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !16, file: !15, line: 32, baseType: !19, size: 32, offset: 96)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "s64", file: !20, line: 19, baseType: !26)
!26 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !20, line: 20, baseType: !28)
!28 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!29 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !30, size: 32)
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !20, line: 18, baseType: !31)
!31 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!32 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 32)
!33 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBurstGroup", file: !15, line: 135, baseType: !34)
!34 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBurstGroup", file: !15, line: 127, size: 192, elements: !35)
!35 = !{!36, !37, !38, !42, !43, !45, !46}
!36 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !34, file: !15, line: 128, baseType: !19, size: 32)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "texIdx", scope: !34, file: !15, line: 129, baseType: !19, size: 32, offset: 32)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "verts", scope: !34, file: !15, line: 130, baseType: !39, size: 32, offset: 64)
!39 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 32)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !20, line: 15, baseType: !41)
!41 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "tris", scope: !34, file: !15, line: 131, baseType: !39, size: 32, offset: 96)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !34, file: !15, line: 132, baseType: !44, size: 32, offset: 128)
!44 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !20, line: 21, baseType: !9)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "triCount", scope: !34, file: !15, line: 133, baseType: !40, size: 16, offset: 160)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "unk16", scope: !34, file: !15, line: 134, baseType: !40, size: 16, offset: 176)
!47 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !48, size: 32)
!48 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !20, line: 14, baseType: !49)
!49 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!50 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !51, size: 32)
!51 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBurstTex", file: !15, line: 72, baseType: !52)
!52 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBurstTex", file: !15, line: 59, size: 512, elements: !53)
!53 = !{!54, !55, !56, !60, !61, !62, !63, !64, !65, !66, !67, !68}
!54 = !DIDerivedType(tag: DW_TAG_member, name: "ofs0", scope: !52, file: !15, line: 60, baseType: !19, size: 32)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "ofs4", scope: !52, file: !15, line: 61, baseType: !19, size: 32, offset: 32)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !52, file: !15, line: 62, baseType: !57, size: 64, offset: 64)
!57 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 64, elements: !58)
!58 = !{!59}
!59 = !DISubrange(count: 8)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !52, file: !15, line: 63, baseType: !19, size: 32, offset: 128)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "h", scope: !52, file: !15, line: 64, baseType: !19, size: 32, offset: 160)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !52, file: !15, line: 65, baseType: !57, size: 64, offset: 192)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "vramX", scope: !52, file: !15, line: 66, baseType: !19, size: 32, offset: 256)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "vramY", scope: !52, file: !15, line: 67, baseType: !19, size: 32, offset: 288)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !52, file: !15, line: 68, baseType: !57, size: 64, offset: 320)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !52, file: !15, line: 69, baseType: !27, size: 64, offset: 384)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "ptr0", scope: !52, file: !15, line: 70, baseType: !19, size: 32, offset: 448)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "ptr4", scope: !52, file: !15, line: 71, baseType: !19, size: 32, offset: 480)
!69 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !70, size: 32)
!70 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBurstTri", file: !71, line: 534, baseType: !72)
!71 = !DIFile(filename: "port/build/gen/src/src/battle/eft_d_b.c", directory: "/src")
!72 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBurstTri", file: !71, line: 530, size: 240, elements: !73)
!73 = !{!74, !78, !82}
!74 = !DIDerivedType(tag: DW_TAG_member, name: "vtx", scope: !72, file: !71, line: 531, baseType: !75, size: 48)
!75 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 48, elements: !76)
!76 = !{!77}
!77 = !DISubrange(count: 3)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "nrm", scope: !72, file: !71, line: 532, baseType: !79, size: 96, offset: 48)
!79 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 96, elements: !80)
!80 = !{!77, !81}
!81 = !DISubrange(count: 2)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !72, file: !71, line: 533, baseType: !83, size: 96, offset: 144)
!83 = !DICompositeType(tag: DW_TAG_array_type, baseType: !84, size: 96, elements: !80)
!84 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !20, line: 16, baseType: !85)
!85 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!86 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !87, size: 32)
!87 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTransRes", file: !88, line: 90, baseType: !89)
!88 = !DIFile(filename: "include/battle/eft_e.h", directory: "/src")
!89 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTransRes", file: !88, line: 83, size: 192, elements: !90)
!90 = !{!91, !93, !94, !95, !96, !97}
!91 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !89, file: !88, line: 84, baseType: !92, size: 32)
!92 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "file3", scope: !89, file: !88, line: 85, baseType: !92, size: 32, offset: 32)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "file1", scope: !89, file: !88, line: 86, baseType: !92, size: 32, offset: 64)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "file2", scope: !89, file: !88, line: 87, baseType: !92, size: 32, offset: 96)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "startReq", scope: !89, file: !88, line: 88, baseType: !19, size: 32, offset: 128)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "endReq", scope: !89, file: !88, line: 89, baseType: !19, size: 32, offset: 160)
!98 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !99, size: 32)
!99 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !100, size: 32)
!100 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTransWork", file: !88, line: 80, baseType: !101)
!101 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTransWork", file: !88, line: 68, size: 318336, elements: !102)
!102 = !{!103, !104, !105, !106, !107, !108, !109, !111, !115, !141, !142}
!103 = !DIDerivedType(tag: DW_TAG_member, name: "spawnWait", scope: !101, file: !88, line: 69, baseType: !19, size: 32)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !101, file: !88, line: 70, baseType: !19, size: 32, offset: 32)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "fadeDist", scope: !101, file: !88, line: 71, baseType: !44, size: 32, offset: 64)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !101, file: !88, line: 72, baseType: !44, size: 32, offset: 96)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "sway", scope: !101, file: !88, line: 73, baseType: !44, size: 32, offset: 128)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !101, file: !88, line: 74, baseType: !19, size: 32, offset: 160)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "camArg", scope: !101, file: !88, line: 75, baseType: !110, size: 96, offset: 192)
!110 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 96, elements: !76)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !101, file: !88, line: 76, baseType: !112, size: 4320, offset: 288)
!112 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 4320, elements: !113)
!113 = !{!114}
!114 = !DISubrange(count: 540)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "part", scope: !101, file: !88, line: 77, baseType: !116, size: 313600, offset: 4608)
!116 = !DICompositeType(tag: DW_TAG_array_type, baseType: !117, size: 313600, elements: !139)
!117 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTransPart", file: !88, line: 63, baseType: !118)
!118 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTransPart", file: !88, line: 53, size: 896, elements: !119)
!119 = !{!120, !124, !125, !130, !134, !135, !136, !137, !138}
!120 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !118, file: !88, line: 54, baseType: !121, size: 640)
!121 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 640, elements: !122)
!122 = !{!123}
!123 = !DISubrange(count: 80)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !118, file: !88, line: 55, baseType: !19, size: 32, offset: 640)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "update", scope: !118, file: !88, line: 56, baseType: !126, size: 32, offset: 672)
!126 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !127, size: 32)
!127 = !DISubroutineType(types: !128)
!128 = !{!19, !129}
!129 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !118, size: 64)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "draw", scope: !118, file: !88, line: 57, baseType: !131, size: 32, offset: 704)
!131 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !132, size: 32)
!132 = !DISubroutineType(types: !133)
!133 = !{null, !129}
!134 = !DIDerivedType(tag: DW_TAG_member, name: "unk5C", scope: !118, file: !88, line: 58, baseType: !19, size: 32, offset: 736)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !118, file: !88, line: 59, baseType: !19, size: 32, offset: 768)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "visible", scope: !118, file: !88, line: 60, baseType: !19, size: 32, offset: 800)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !118, file: !88, line: 61, baseType: !44, size: 32, offset: 832)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "unk6C", scope: !118, file: !88, line: 62, baseType: !19, size: 32, offset: 864)
!139 = !{!140}
!140 = !DISubrange(count: 350)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "seWait", scope: !101, file: !88, line: 78, baseType: !19, size: 32, offset: 318208)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "unk9B64", scope: !101, file: !88, line: 79, baseType: !143, size: 96, offset: 318240)
!143 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 96, elements: !144)
!144 = !{!145}
!145 = !DISubrange(count: 12)
!146 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !147, size: 32)
!147 = !DISubroutineType(types: !148)
!148 = !{!149}
!149 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !117, size: 32)
!150 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !151, size: 32)
!151 = !DISubroutineType(types: !152)
!152 = !{null, !153}
!153 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !117, size: 64)
!154 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !155, size: 32)
!155 = !DISubroutineType(types: !156)
!156 = !{null, !153, !19}
!157 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !158, size: 32)
!158 = !DISubroutineType(types: !159)
!159 = !{null, !160, !19}
!160 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!161 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !162, size: 32)
!162 = !DISubroutineType(types: !163)
!163 = !{null, !160, !19, !19}
!164 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !165, size: 32)
!165 = !DISubroutineType(types: !166)
!166 = !{null, !160}
!167 = !{i32 7, !"Dwarf Version", i32 4}
!168 = !{i32 2, !"Debug Info Version", i32 3}
!169 = !{i32 1, !"wchar_size", i32 2}
!170 = !{i32 8, !"PIC Level", i32 2}
!171 = !{i32 7, !"uwtable", i32 2}
!172 = !{i32 1, !"MaxTLSAlign", i32 65536}
!173 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!174 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!175 = distinct !DISubprogram(name: "EftBurst_DrawQuad", scope: !71, file: !71, line: 74, type: !176, scopeLine: 74, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !207, keyInstructions: true)
!176 = !DISubroutineType(types: !177)
!177 = !{null, !178}
!178 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !179, size: 64)
!179 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBurstPtcl", file: !15, line: 105, baseType: !180)
!180 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBurstPtcl", file: !15, line: 88, size: 896, elements: !181)
!181 = !{!182, !183, !184, !185, !186, !187, !188, !189, !190, !191, !197, !202, !203, !204, !205, !206}
!182 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !180, file: !15, line: 89, baseType: !4, size: 128)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !180, file: !15, line: 90, baseType: !4, size: 128, offset: 128)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !180, file: !15, line: 91, baseType: !4, size: 128, offset: 256)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "rotVel", scope: !180, file: !15, line: 92, baseType: !4, size: 128, offset: 384)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !180, file: !15, line: 93, baseType: !19, size: 32, offset: 512)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "lifeMax", scope: !180, file: !15, line: 94, baseType: !19, size: 32, offset: 544)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !180, file: !15, line: 95, baseType: !50, size: 32, offset: 576)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !180, file: !15, line: 96, baseType: !44, size: 32, offset: 608)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !180, file: !15, line: 97, baseType: !19, size: 32, offset: 640)
!191 = !DIDerivedType(tag: DW_TAG_member, name: "update", scope: !180, file: !15, line: 98, baseType: !192, size: 32, offset: 672)
!192 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBurstUpdateFn", file: !15, line: 75, baseType: !193)
!193 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !194, size: 32)
!194 = !DISubroutineType(types: !195)
!195 = !{!19, !196}
!196 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !180, size: 64)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "draw", scope: !180, file: !15, line: 99, baseType: !198, size: 32, offset: 704)
!198 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBurstDrawFn", file: !15, line: 76, baseType: !199)
!199 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !200, size: 32)
!200 = !DISubroutineType(types: !201)
!201 = !{null, !196}
!202 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !180, file: !15, line: 100, baseType: !30, size: 32, offset: 736)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !180, file: !15, line: 101, baseType: !19, size: 32, offset: 768)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "visible", scope: !180, file: !15, line: 102, baseType: !19, size: 32, offset: 800)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !180, file: !15, line: 103, baseType: !44, size: 32, offset: 832)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "unk6C", scope: !180, file: !15, line: 104, baseType: !19, size: 32, offset: 864)
!207 = !{!208, !209, !214, !216, !217, !221, !223, !224, !225, !226, !227, !228, !230}
!208 = !DILocalVariable(name: "p", arg: 1, scope: !175, file: !71, line: 74, type: !178)
!209 = !DILocalVariable(name: "v", scope: !175, file: !71, line: 75, type: !210)
!210 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftFVec", file: !71, line: 55, baseType: !211, align: 128)
!211 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 128, elements: !212)
!212 = !{!213}
!213 = !DISubrange(count: 4)
!214 = !DILocalVariable(name: "corner", scope: !175, file: !71, line: 76, type: !215)
!215 = !DICompositeType(tag: DW_TAG_array_type, baseType: !210, size: 512, align: 128, elements: !212)
!216 = !DILocalVariable(name: "st", scope: !175, file: !71, line: 82, type: !215)
!217 = !DILocalVariable(name: "scr", scope: !175, file: !71, line: 83, type: !218)
!218 = !DICompositeType(tag: DW_TAG_array_type, baseType: !219, size: 512, align: 128, elements: !212)
!219 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftIVec", file: !71, line: 56, baseType: !220, align: 128)
!220 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 128, elements: !212)
!221 = !DILocalVariable(name: "pkt", scope: !175, file: !71, line: 84, type: !222)
!222 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 32)
!223 = !DILocalVariable(name: "vis", scope: !175, file: !71, line: 85, type: !19)
!224 = !DILocalVariable(name: "i", scope: !175, file: !71, line: 86, type: !19)
!225 = !DILocalVariable(name: "scale", scope: !175, file: !71, line: 87, type: !44)
!226 = !DILocalVariable(name: "life", scope: !175, file: !71, line: 88, type: !19)
!227 = !DILocalVariable(name: "lifeMax", scope: !175, file: !71, line: 89, type: !19)
!228 = !DILocalVariable(name: "pc", scope: !175, file: !71, line: 90, type: !229)
!229 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !210, size: 32)
!230 = !DILocalVariable(name: "ps", scope: !175, file: !71, line: 91, type: !231)
!231 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !219, size: 32)
!232 = distinct !DIAssignID()
!233 = !DILocation(line: 0, scope: !175)
!234 = distinct !DIAssignID()
!235 = distinct !DIAssignID()
!236 = distinct !DIAssignID()
!237 = !DILocation(line: 75, column: 5, scope: !175)
!238 = !DILocation(line: 76, column: 5, scope: !175)
!239 = !DILocation(line: 76, column: 13, scope: !175, atomGroup: 1, atomRank: 1)
!240 = distinct !DIAssignID()
!241 = !DILocation(line: 82, column: 5, scope: !175)
!242 = !DILocation(line: 83, column: 5, scope: !175)
!243 = !DILocation(line: 94, column: 5, scope: !175)
!244 = !DILocation(line: 95, column: 5, scope: !175)
!245 = !DILocation(line: 95, column: 14, scope: !175, atomGroup: 3, atomRank: 1)
!246 = distinct !DIAssignID()
!247 = !DILocation(line: 96, column: 5, scope: !175)
!248 = !DILocation(line: 96, column: 14, scope: !175, atomGroup: 4, atomRank: 1)
!249 = distinct !DIAssignID()
!250 = !DILocation(line: 97, column: 5, scope: !175)
!251 = !DILocation(line: 97, column: 14, scope: !175, atomGroup: 5, atomRank: 1)
!252 = distinct !DIAssignID()
!253 = !DILocation(line: 98, column: 5, scope: !175)
!254 = !DILocation(line: 98, column: 14, scope: !175, atomGroup: 6, atomRank: 1)
!255 = distinct !DIAssignID()
!256 = !DILocation(line: 99, column: 10, scope: !175, atomGroup: 7, atomRank: 2)
!257 = !DILocation(line: 100, column: 16, scope: !175)
!258 = !DILocation(line: 100, column: 16, scope: !175, atomGroup: 8, atomRank: 2)
!259 = !DILocation(line: 101, column: 10, scope: !175, atomGroup: 9, atomRank: 2)
!260 = !DILocation(line: 102, column: 15, scope: !175)
!261 = !DILocation(line: 102, column: 15, scope: !175, atomGroup: 10, atomRank: 2)
!262 = !DILocation(line: 103, column: 18, scope: !175)
!263 = !DILocation(line: 103, column: 18, scope: !175, atomGroup: 11, atomRank: 2)
!264 = !DILocation(line: 105, column: 9, scope: !265)
!265 = distinct !DILexicalBlock(scope: !266, file: !71, line: 104, column: 29)
!266 = distinct !DILexicalBlock(scope: !175, file: !71, line: 104, column: 5)
!267 = !DILocation(line: 106, column: 9, scope: !265)
!268 = !DILocation(line: 107, column: 14, scope: !265, atomGroup: 15, atomRank: 1)
!269 = distinct !DIAssignID()
!270 = !DILocation(line: 108, column: 63, scope: !265)
!271 = !DILocation(line: 108, column: 76, scope: !265)
!272 = !DILocation(line: 108, column: 62, scope: !265)
!273 = !DILocation(line: 108, column: 9, scope: !265)
!274 = !DILocation(line: 109, column: 16, scope: !265)
!275 = !DILocation(line: 109, column: 26, scope: !265)
!276 = !DILocation(line: 105, column: 71, scope: !265)
!277 = !DILocation(line: 105, column: 47, scope: !265)
!278 = !DILocation(line: 107, column: 14, scope: !265, atomGroup: 142, atomRank: 1)
!279 = !DILocation(line: 108, column: 55, scope: !265)
!280 = !DILocation(line: 108, column: 26, scope: !265)
!281 = !DILocation(line: 109, column: 13, scope: !265, atomGroup: 143, atomRank: 2)
!282 = !DILocation(line: 107, column: 14, scope: !265, atomGroup: 147, atomRank: 1)
!283 = !DILocation(line: 109, column: 13, scope: !265, atomGroup: 148, atomRank: 2)
!284 = !DILocation(line: 107, column: 14, scope: !265, atomGroup: 152, atomRank: 1)
!285 = !DILocation(line: 111, column: 13, scope: !286, atomGroup: 19, atomRank: 2)
!286 = distinct !DILexicalBlock(scope: !175, file: !71, line: 111, column: 9)
!287 = !DILocation(line: 111, column: 13, scope: !286, atomGroup: 19, atomRank: 1)
!288 = !DILocation(line: 112, column: 32, scope: !289)
!289 = distinct !DILexicalBlock(scope: !286, file: !71, line: 111, column: 19)
!290 = !DILocation(line: 112, column: 29, scope: !289)
!291 = !DILocalVariable(name: "tex", arg: 1, scope: !292, file: !71, line: 768, type: !295)
!292 = distinct !DISubprogram(name: "EftBurst_SetTexture", scope: !71, file: !71, line: 768, type: !293, scopeLine: 768, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !296, keyInstructions: true)
!293 = !DISubroutineType(types: !294)
!294 = !{null, !295, !19, !19}
!295 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !51, size: 64)
!296 = !{!291, !297, !298, !299}
!297 = !DILocalVariable(name: "x", arg: 2, scope: !292, file: !71, line: 768, type: !19)
!298 = !DILocalVariable(name: "y", arg: 3, scope: !292, file: !71, line: 768, type: !19)
!299 = !DILocalVariable(name: "w", scope: !292, file: !71, line: 769, type: !300)
!300 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !301, size: 32)
!301 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBurstWork", file: !15, line: 119, baseType: !302)
!302 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBurstWork", file: !15, line: 109, size: 318208, elements: !303)
!303 = !{!304, !305, !306, !307, !308, !309, !310, !311, !312}
!304 = !DIDerivedType(tag: DW_TAG_member, name: "spawnWait", scope: !302, file: !15, line: 110, baseType: !19, size: 32)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !302, file: !15, line: 111, baseType: !19, size: 32, offset: 32)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "fadeDist", scope: !302, file: !15, line: 112, baseType: !44, size: 32, offset: 64)
!307 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !302, file: !15, line: 113, baseType: !44, size: 32, offset: 96)
!308 = !DIDerivedType(tag: DW_TAG_member, name: "sway", scope: !302, file: !15, line: 114, baseType: !44, size: 32, offset: 128)
!309 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !302, file: !15, line: 115, baseType: !112, size: 4320, offset: 160)
!310 = !DIDerivedType(tag: DW_TAG_member, name: "curTex", scope: !302, file: !15, line: 116, baseType: !50, size: 32, offset: 4480)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "unk234", scope: !302, file: !15, line: 117, baseType: !143, size: 96, offset: 4512)
!312 = !DIDerivedType(tag: DW_TAG_member, name: "ptcl", scope: !302, file: !15, line: 118, baseType: !313, size: 313600, offset: 4608)
!313 = !DICompositeType(tag: DW_TAG_array_type, baseType: !179, size: 313600, elements: !139)
!314 = !DILocation(line: 0, scope: !292, inlinedAt: !315)
!315 = distinct !DILocation(line: 112, column: 9, scope: !289)
!316 = !DILocation(line: 769, column: 39, scope: !292, inlinedAt: !315, atomGroup: 1, atomRank: 2)
!317 = !DILocation(line: 771, column: 12, scope: !318, inlinedAt: !315)
!318 = distinct !DILexicalBlock(scope: !292, file: !71, line: 771, column: 9)
!319 = !DILocation(line: 771, column: 19, scope: !318, inlinedAt: !315, atomGroup: 2, atomRank: 2)
!320 = !DILocation(line: 771, column: 19, scope: !318, inlinedAt: !315, atomGroup: 2, atomRank: 1)
!321 = !DILocation(line: 772, column: 19, scope: !322, inlinedAt: !315, atomGroup: 3, atomRank: 1)
!322 = distinct !DILexicalBlock(scope: !318, file: !71, line: 771, column: 27)
!323 = !DILocation(line: 773, column: 17, scope: !324, inlinedAt: !315, atomGroup: 4, atomRank: 2)
!324 = distinct !DILexicalBlock(scope: !322, file: !71, line: 773, column: 13)
!325 = !DILocation(line: 773, column: 17, scope: !324, inlinedAt: !315, atomGroup: 4, atomRank: 1)
!326 = !DILocation(line: 774, column: 13, scope: !327, inlinedAt: !315)
!327 = distinct !DILexicalBlock(scope: !324, file: !71, line: 773, column: 23)
!328 = !DILocation(line: 775, column: 9, scope: !327, inlinedAt: !315)
!329 = !DILocation(line: 113, column: 15, scope: !289, atomGroup: 20, atomRank: 3)
!330 = !DILocation(line: 113, column: 15, scope: !289, atomGroup: 20, atomRank: 2)
!331 = !DILocation(line: 114, column: 16, scope: !289, atomGroup: 21, atomRank: 1)
!332 = !DILocation(line: 115, column: 9, scope: !289)
!333 = !DILocation(line: 115, column: 16, scope: !289, atomGroup: 22, atomRank: 1)
!334 = !DILocation(line: 116, column: 13, scope: !289, atomGroup: 23, atomRank: 2)
!335 = !DILocation(line: 117, column: 16, scope: !289, atomGroup: 24, atomRank: 1)
!336 = !DILocation(line: 118, column: 9, scope: !289)
!337 = !DILocation(line: 118, column: 16, scope: !289, atomGroup: 25, atomRank: 1)
!338 = !DILocation(line: 119, column: 13, scope: !289, atomGroup: 26, atomRank: 2)
!339 = !DILocation(line: 120, column: 16, scope: !289, atomGroup: 27, atomRank: 1)
!340 = !DILocation(line: 121, column: 9, scope: !289)
!341 = !DILocation(line: 121, column: 16, scope: !289, atomGroup: 28, atomRank: 1)
!342 = !DILocation(line: 122, column: 13, scope: !289, atomGroup: 29, atomRank: 2)
!343 = !DILocation(line: 123, column: 21, scope: !289)
!344 = !DILocation(line: 123, column: 26, scope: !289)
!345 = !DILocation(line: 123, column: 31, scope: !289, atomGroup: 30, atomRank: 2)
!346 = !DILocation(line: 123, column: 16, scope: !289, atomGroup: 30, atomRank: 1)
!347 = !DILocation(line: 124, column: 9, scope: !289)
!348 = !DILocation(line: 124, column: 16, scope: !289, atomGroup: 31, atomRank: 1)
!349 = !DILocation(line: 125, column: 13, scope: !289, atomGroup: 32, atomRank: 2)
!350 = !DILocation(line: 126, column: 16, scope: !289, atomGroup: 33, atomRank: 1)
!351 = !DILocation(line: 127, column: 9, scope: !289)
!352 = !DILocation(line: 127, column: 16, scope: !289, atomGroup: 34, atomRank: 1)
!353 = !DILocation(line: 128, column: 13, scope: !289, atomGroup: 35, atomRank: 2)
!354 = !DILocation(line: 129, column: 16, scope: !289, atomGroup: 36, atomRank: 1)
!355 = !DILocation(line: 130, column: 9, scope: !289)
!356 = !DILocation(line: 130, column: 16, scope: !289, atomGroup: 37, atomRank: 1)
!357 = !DILocation(line: 131, column: 13, scope: !289, atomGroup: 38, atomRank: 2)
!358 = !DILocation(line: 132, column: 16, scope: !289, atomGroup: 39, atomRank: 1)
!359 = !DILocation(line: 133, column: 28, scope: !360)
!360 = distinct !DILexicalBlock(scope: !289, file: !71, line: 133, column: 13)
!361 = !DILocation(line: 133, column: 21, scope: !360, atomGroup: 40, atomRank: 2)
!362 = !DILocation(line: 133, column: 21, scope: !360, atomGroup: 40, atomRank: 1)
!363 = !DILocation(line: 0, scope: !360)
!364 = !DILocation(line: 138, column: 13, scope: !289, atomGroup: 43, atomRank: 2)
!365 = !DILocation(line: 139, column: 16, scope: !289, atomGroup: 44, atomRank: 1)
!366 = !DILocation(line: 140, column: 9, scope: !289)
!367 = !DILocation(line: 140, column: 16, scope: !289, atomGroup: 45, atomRank: 1)
!368 = !DILocation(line: 141, column: 13, scope: !289, atomGroup: 46, atomRank: 2)
!369 = !DILocation(line: 143, column: 27, scope: !370)
!370 = distinct !DILexicalBlock(scope: !371, file: !71, line: 142, column: 33)
!371 = distinct !DILexicalBlock(scope: !289, file: !71, line: 142, column: 9)
!372 = !DILocation(line: 143, column: 20, scope: !370, atomGroup: 50, atomRank: 1)
!373 = !DILocation(line: 144, column: 27, scope: !370)
!374 = !DILocation(line: 144, column: 22, scope: !370)
!375 = !DILocation(line: 144, column: 44, scope: !370)
!376 = !DILocation(line: 144, column: 39, scope: !370)
!377 = !DILocation(line: 144, column: 53, scope: !370)
!378 = !DILocation(line: 144, column: 36, scope: !370)
!379 = !DILocation(line: 144, column: 68, scope: !370)
!380 = !DILocation(line: 144, column: 63, scope: !370)
!381 = !DILocation(line: 144, column: 77, scope: !370)
!382 = !DILocation(line: 144, column: 60, scope: !370, atomGroup: 51, atomRank: 2)
!383 = !DILocation(line: 144, column: 13, scope: !370)
!384 = !DILocation(line: 144, column: 20, scope: !370, atomGroup: 51, atomRank: 1)
!385 = !DILocation(line: 145, column: 17, scope: !370, atomGroup: 52, atomRank: 2)
!386 = !DILocation(line: 143, column: 20, scope: !370, atomGroup: 157, atomRank: 1)
!387 = !DILocation(line: 144, column: 60, scope: !370, atomGroup: 158, atomRank: 2)
!388 = !DILocation(line: 144, column: 20, scope: !370, atomGroup: 158, atomRank: 1)
!389 = !DILocation(line: 145, column: 17, scope: !370, atomGroup: 159, atomRank: 2)
!390 = !DILocation(line: 143, column: 51, scope: !370)
!391 = !DILocation(line: 143, column: 20, scope: !370, atomGroup: 163, atomRank: 1)
!392 = !DILocation(line: 144, column: 60, scope: !370, atomGroup: 164, atomRank: 2)
!393 = !DILocation(line: 144, column: 20, scope: !370, atomGroup: 164, atomRank: 1)
!394 = !DILocation(line: 145, column: 17, scope: !370, atomGroup: 165, atomRank: 2)
!395 = !DILocation(line: 143, column: 20, scope: !370, atomGroup: 169, atomRank: 1)
!396 = !DILocation(line: 144, column: 60, scope: !370, atomGroup: 170, atomRank: 2)
!397 = !DILocation(line: 144, column: 20, scope: !370, atomGroup: 170, atomRank: 1)
!398 = !DILocation(line: 145, column: 17, scope: !370, atomGroup: 171, atomRank: 2)
!399 = !DILocation(line: 147, column: 23, scope: !289)
!400 = !DILocation(line: 147, column: 9, scope: !289)
!401 = !DILocation(line: 148, column: 5, scope: !289)
!402 = !DILocation(line: 149, column: 1, scope: !175)
!403 = !DILocation(line: 149, column: 1, scope: !175, atomGroup: 55, atomRank: 1)
!404 = !DISubprogram(name: "memset", scope: !71, file: !71, line: 26, type: !405, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!405 = !DISubroutineType(types: !406)
!406 = !{!160, !160, !19, !30}
!407 = !DISubprogram(name: "Vec4_Scale", scope: !71, file: !71, line: 35, type: !408, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!408 = !DISubroutineType(types: !409)
!409 = !{null, !410, !410, !44}
!410 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!411 = !DISubprogram(name: "Vec4_Add", scope: !71, file: !71, line: 33, type: !412, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!412 = !DISubroutineType(types: !413)
!413 = !{null, !410, !410, !410}
!414 = !DISubprogram(name: "Mtx_ProjectPoint", scope: !71, file: !71, line: 50, type: !415, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!415 = !DISubroutineType(types: !416)
!416 = !{!19, !417, !418, !410}
!417 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!418 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !419, size: 64)
!419 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !5, line: 27, baseType: !420)
!420 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !5, line: 25, size: 512, elements: !421)
!421 = !{!422}
!422 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !420, file: !5, line: 26, baseType: !423, size: 512)
!423 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 512, elements: !424)
!424 = !{!213, !213}
!425 = !DILocation(line: 0, scope: !292)
!426 = !DILocation(line: 769, column: 39, scope: !292, atomGroup: 1, atomRank: 2)
!427 = !DILocation(line: 771, column: 12, scope: !318)
!428 = !DILocation(line: 771, column: 22, scope: !318)
!429 = !DILocation(line: 771, column: 19, scope: !318, atomGroup: 2, atomRank: 2)
!430 = !DILocation(line: 771, column: 19, scope: !318, atomGroup: 2, atomRank: 1)
!431 = !DILocation(line: 772, column: 19, scope: !322, atomGroup: 3, atomRank: 1)
!432 = !DILocation(line: 773, column: 17, scope: !324, atomGroup: 4, atomRank: 2)
!433 = !DILocation(line: 773, column: 17, scope: !324, atomGroup: 4, atomRank: 1)
!434 = !DILocation(line: 774, column: 13, scope: !327)
!435 = !DILocation(line: 775, column: 9, scope: !327)
!436 = !DILocation(line: 777, column: 1, scope: !292, atomGroup: 5, atomRank: 1)
!437 = !DISubprogram(name: "Dma_BeginDirect", scope: !438, file: !438, line: 125, type: !439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!438 = !DIFile(filename: "include/sys/dma.h", directory: "/src")
!439 = !DISubroutineType(types: !440)
!440 = !{!441}
!441 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 64)
!442 = !DISubprogram(name: "Dma_EndDirect", scope: !438, file: !438, line: 126, type: !443, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!443 = !DISubroutineType(types: !444)
!444 = !{null, !441}
!445 = distinct !DISubprogram(name: "EftBurst_DrawQuadRot", scope: !71, file: !71, line: 154, type: !176, scopeLine: 154, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !446, keyInstructions: true)
!446 = !{!447, !448, !449, !450, !451, !452, !453, !454, !455, !456, !457, !458, !459, !460, !461, !462, !463, !464, !465}
!447 = !DILocalVariable(name: "p", arg: 1, scope: !445, file: !71, line: 154, type: !178)
!448 = !DILocalVariable(name: "v", scope: !445, file: !71, line: 155, type: !210)
!449 = !DILocalVariable(name: "corner", scope: !445, file: !71, line: 156, type: !215)
!450 = !DILocalVariable(name: "st", scope: !445, file: !71, line: 162, type: !215)
!451 = !DILocalVariable(name: "scr", scope: !445, file: !71, line: 168, type: !218)
!452 = !DILocalVariable(name: "m", scope: !445, file: !71, line: 169, type: !419)
!453 = !DILocalVariable(name: "m2", scope: !445, file: !71, line: 170, type: !419)
!454 = !DILocalVariable(name: "pkt", scope: !445, file: !71, line: 171, type: !222)
!455 = !DILocalVariable(name: "i", scope: !445, file: !71, line: 172, type: !19)
!456 = !DILocalVariable(name: "flags", scope: !445, file: !71, line: 173, type: !19)
!457 = !DILocalVariable(name: "scale", scope: !445, file: !71, line: 174, type: !44)
!458 = !DILocalVariable(name: "life", scope: !445, file: !71, line: 175, type: !19)
!459 = !DILocalVariable(name: "vis", scope: !445, file: !71, line: 176, type: !19)
!460 = !DILocalVariable(name: "lifeMax", scope: !445, file: !71, line: 177, type: !19)
!461 = !DILocalVariable(name: "alpha", scope: !445, file: !71, line: 178, type: !19)
!462 = !DILocalVariable(name: "scaleY", scope: !445, file: !71, line: 179, type: !19)
!463 = !DILocalVariable(name: "rotate", scope: !445, file: !71, line: 180, type: !19)
!464 = !DILocalVariable(name: "scaleX", scope: !445, file: !71, line: 181, type: !19)
!465 = !DILocalVariable(name: "ps", scope: !445, file: !71, line: 182, type: !231)
!466 = distinct !DIAssignID()
!467 = !DILocation(line: 0, scope: !445)
!468 = distinct !DIAssignID()
!469 = distinct !DIAssignID()
!470 = distinct !DIAssignID()
!471 = distinct !DIAssignID()
!472 = !DILocation(line: 155, column: 5, scope: !445)
!473 = !DILocation(line: 156, column: 5, scope: !445)
!474 = !DILocation(line: 156, column: 13, scope: !445, atomGroup: 1, atomRank: 1)
!475 = distinct !DIAssignID()
!476 = !DILocation(line: 168, column: 5, scope: !445)
!477 = !DILocation(line: 169, column: 5, scope: !445)
!478 = !DILocation(line: 170, column: 5, scope: !445)
!479 = !DILocation(line: 185, column: 10, scope: !445, atomGroup: 4, atomRank: 2)
!480 = !DILocation(line: 186, column: 16, scope: !445)
!481 = !DILocation(line: 186, column: 16, scope: !445, atomGroup: 5, atomRank: 2)
!482 = !DILocation(line: 187, column: 20, scope: !445, atomGroup: 6, atomRank: 2)
!483 = !DILocation(line: 188, column: 20, scope: !445, atomGroup: 7, atomRank: 2)
!484 = !DILocation(line: 189, column: 20, scope: !445, atomGroup: 8, atomRank: 2)
!485 = !DILocation(line: 190, column: 16, scope: !445)
!486 = !DILocation(line: 190, column: 16, scope: !445, atomGroup: 9, atomRank: 2)
!487 = !DILocation(line: 191, column: 15, scope: !445)
!488 = !DILocation(line: 191, column: 15, scope: !445, atomGroup: 10, atomRank: 2)
!489 = !DILocation(line: 192, column: 18, scope: !445)
!490 = !DILocation(line: 192, column: 18, scope: !445, atomGroup: 11, atomRank: 2)
!491 = !DILocation(line: 193, column: 16, scope: !445)
!492 = !DILocation(line: 193, column: 16, scope: !445, atomGroup: 12, atomRank: 2)
!493 = !DILocation(line: 194, column: 5, scope: !445, atomGroup: 176, atomRank: 1)
!494 = !DILocation(line: 195, column: 70, scope: !495)
!495 = distinct !DILexicalBlock(scope: !496, file: !71, line: 194, column: 29)
!496 = distinct !DILexicalBlock(scope: !445, file: !71, line: 194, column: 5)
!497 = !DILocation(line: 195, column: 9, scope: !495)
!498 = !DILocation(line: 196, column: 13, scope: !499, atomGroup: 16, atomRank: 1)
!499 = distinct !DILexicalBlock(scope: !495, file: !71, line: 196, column: 13)
!500 = !DILocation(line: 197, column: 18, scope: !501)
!501 = distinct !DILexicalBlock(scope: !499, file: !71, line: 196, column: 21)
!502 = !DILocation(line: 197, column: 18, scope: !501, atomGroup: 17, atomRank: 2)
!503 = !DILocation(line: 197, column: 18, scope: !501, atomGroup: 17, atomRank: 1)
!504 = distinct !DIAssignID()
!505 = !DILocation(line: 198, column: 9, scope: !501)
!506 = !DILocation(line: 199, column: 13, scope: !507, atomGroup: 18, atomRank: 1)
!507 = distinct !DILexicalBlock(scope: !495, file: !71, line: 199, column: 13)
!508 = !DILocation(line: 200, column: 18, scope: !509)
!509 = distinct !DILexicalBlock(scope: !507, file: !71, line: 199, column: 21)
!510 = !DILocation(line: 200, column: 18, scope: !509, atomGroup: 19, atomRank: 2)
!511 = !DILocation(line: 200, column: 18, scope: !509, atomGroup: 19, atomRank: 1)
!512 = distinct !DIAssignID()
!513 = !DILocation(line: 201, column: 9, scope: !509)
!514 = !DILocation(line: 202, column: 13, scope: !515, atomGroup: 20, atomRank: 1)
!515 = distinct !DILexicalBlock(scope: !495, file: !71, line: 202, column: 13)
!516 = !DILocation(line: 203, column: 13, scope: !517)
!517 = distinct !DILexicalBlock(scope: !515, file: !71, line: 202, column: 21)
!518 = !DILocation(line: 204, column: 40, scope: !517)
!519 = !DILocation(line: 204, column: 13, scope: !517)
!520 = !DILocation(line: 205, column: 13, scope: !517)
!521 = !DILocation(line: 206, column: 42, scope: !517)
!522 = !DILocation(line: 206, column: 13, scope: !517)
!523 = !DILocation(line: 207, column: 13, scope: !517)
!524 = !DILocation(line: 208, column: 13, scope: !517)
!525 = !DILocation(line: 209, column: 42, scope: !517)
!526 = !DILocation(line: 209, column: 13, scope: !517)
!527 = !DILocation(line: 210, column: 13, scope: !517)
!528 = !DILocation(line: 211, column: 13, scope: !517)
!529 = !DILocation(line: 212, column: 9, scope: !517)
!530 = !DILocation(line: 213, column: 9, scope: !495)
!531 = !DILocation(line: 214, column: 14, scope: !495, atomGroup: 21, atomRank: 1)
!532 = distinct !DIAssignID()
!533 = !DILocation(line: 215, column: 55, scope: !495)
!534 = !DILocation(line: 215, column: 26, scope: !495)
!535 = !DILocation(line: 215, column: 63, scope: !495)
!536 = !DILocation(line: 215, column: 76, scope: !495)
!537 = !DILocation(line: 215, column: 62, scope: !495)
!538 = !DILocation(line: 215, column: 9, scope: !495)
!539 = !DILocation(line: 216, column: 16, scope: !495)
!540 = !DILocation(line: 216, column: 26, scope: !495)
!541 = !DILocation(line: 216, column: 13, scope: !495, atomGroup: 22, atomRank: 2)
!542 = !DILocation(line: 194, column: 25, scope: !496, atomGroup: 23, atomRank: 2)
!543 = !DILocation(line: 194, column: 19, scope: !496, atomGroup: 14, atomRank: 1)
!544 = !DILocation(line: 194, column: 5, scope: !445, atomGroup: 15, atomRank: 1)
!545 = distinct !{!545, !546, !547}
!546 = !DILocation(line: 194, column: 5, scope: !445)
!547 = !DILocation(line: 217, column: 5, scope: !445)
!548 = !DILocation(line: 218, column: 13, scope: !549, atomGroup: 25, atomRank: 2)
!549 = distinct !DILexicalBlock(scope: !445, file: !71, line: 218, column: 9)
!550 = !DILocation(line: 218, column: 13, scope: !549, atomGroup: 25, atomRank: 1)
!551 = !DILocation(line: 219, column: 32, scope: !552)
!552 = distinct !DILexicalBlock(scope: !549, file: !71, line: 218, column: 19)
!553 = !DILocation(line: 219, column: 29, scope: !552)
!554 = !DILocation(line: 0, scope: !292, inlinedAt: !555)
!555 = distinct !DILocation(line: 219, column: 9, scope: !552)
!556 = !DILocation(line: 769, column: 39, scope: !292, inlinedAt: !555, atomGroup: 1, atomRank: 2)
!557 = !DILocation(line: 771, column: 12, scope: !318, inlinedAt: !555)
!558 = !DILocation(line: 771, column: 19, scope: !318, inlinedAt: !555, atomGroup: 2, atomRank: 2)
!559 = !DILocation(line: 771, column: 19, scope: !318, inlinedAt: !555, atomGroup: 2, atomRank: 1)
!560 = !DILocation(line: 772, column: 19, scope: !322, inlinedAt: !555, atomGroup: 3, atomRank: 1)
!561 = !DILocation(line: 773, column: 17, scope: !324, inlinedAt: !555, atomGroup: 4, atomRank: 2)
!562 = !DILocation(line: 773, column: 17, scope: !324, inlinedAt: !555, atomGroup: 4, atomRank: 1)
!563 = !DILocation(line: 774, column: 13, scope: !327, inlinedAt: !555)
!564 = !DILocation(line: 775, column: 9, scope: !327, inlinedAt: !555)
!565 = !DILocation(line: 220, column: 15, scope: !552, atomGroup: 26, atomRank: 3)
!566 = !DILocation(line: 220, column: 15, scope: !552, atomGroup: 26, atomRank: 2)
!567 = !DILocation(line: 221, column: 16, scope: !552, atomGroup: 27, atomRank: 1)
!568 = !DILocation(line: 222, column: 9, scope: !552)
!569 = !DILocation(line: 222, column: 16, scope: !552, atomGroup: 28, atomRank: 1)
!570 = !DILocation(line: 223, column: 13, scope: !552, atomGroup: 29, atomRank: 2)
!571 = !DILocation(line: 224, column: 16, scope: !552, atomGroup: 30, atomRank: 1)
!572 = !DILocation(line: 225, column: 9, scope: !552)
!573 = !DILocation(line: 225, column: 16, scope: !552, atomGroup: 31, atomRank: 1)
!574 = !DILocation(line: 226, column: 13, scope: !552, atomGroup: 32, atomRank: 2)
!575 = !DILocation(line: 227, column: 16, scope: !576)
!576 = distinct !DILexicalBlock(scope: !552, file: !71, line: 227, column: 13)
!577 = !DILocation(line: 227, column: 22, scope: !576)
!578 = !DILocation(line: 227, column: 22, scope: !576, atomGroup: 33, atomRank: 2)
!579 = !DILocation(line: 227, column: 22, scope: !576, atomGroup: 33, atomRank: 1)
!580 = !DILocation(line: 0, scope: !576)
!581 = !DILocation(line: 236, column: 21, scope: !552)
!582 = !DILocation(line: 236, column: 26, scope: !552)
!583 = !DILocation(line: 236, column: 31, scope: !552, atomGroup: 40, atomRank: 2)
!584 = !DILocation(line: 236, column: 16, scope: !552, atomGroup: 40, atomRank: 1)
!585 = !DILocation(line: 237, column: 9, scope: !552)
!586 = !DILocation(line: 237, column: 16, scope: !552, atomGroup: 41, atomRank: 1)
!587 = !DILocation(line: 238, column: 13, scope: !552, atomGroup: 42, atomRank: 2)
!588 = !DILocation(line: 239, column: 16, scope: !552, atomGroup: 43, atomRank: 1)
!589 = !DILocation(line: 240, column: 9, scope: !552)
!590 = !DILocation(line: 240, column: 16, scope: !552, atomGroup: 44, atomRank: 1)
!591 = !DILocation(line: 241, column: 13, scope: !552, atomGroup: 45, atomRank: 2)
!592 = !DILocation(line: 242, column: 16, scope: !552, atomGroup: 46, atomRank: 1)
!593 = !DILocation(line: 243, column: 9, scope: !552)
!594 = !DILocation(line: 243, column: 16, scope: !552, atomGroup: 47, atomRank: 1)
!595 = !DILocation(line: 244, column: 13, scope: !552, atomGroup: 48, atomRank: 2)
!596 = !DILocation(line: 245, column: 16, scope: !552, atomGroup: 49, atomRank: 1)
!597 = !DILocation(line: 246, column: 19, scope: !598)
!598 = distinct !DILexicalBlock(scope: !552, file: !71, line: 246, column: 13)
!599 = !DILocation(line: 246, column: 19, scope: !598, atomGroup: 50, atomRank: 2)
!600 = !DILocation(line: 246, column: 19, scope: !598, atomGroup: 50, atomRank: 1)
!601 = !DILocation(line: 247, column: 30, scope: !602)
!602 = distinct !DILexicalBlock(scope: !598, file: !71, line: 246, column: 27)
!603 = !DILocation(line: 247, column: 22, scope: !602)
!604 = !DILocation(line: 247, column: 51, scope: !602)
!605 = !DILocation(line: 247, column: 58, scope: !602)
!606 = !DILocation(line: 247, column: 39, scope: !602)
!607 = !DILocation(line: 247, column: 69, scope: !602)
!608 = !DILocation(line: 247, column: 76, scope: !602, atomGroup: 51, atomRank: 2)
!609 = !DILocation(line: 248, column: 9, scope: !602)
!610 = !DILocation(line: 249, column: 35, scope: !611)
!611 = distinct !DILexicalBlock(scope: !598, file: !71, line: 248, column: 16)
!612 = !DILocation(line: 249, column: 42, scope: !611)
!613 = !DILocation(line: 249, column: 23, scope: !611)
!614 = !DILocation(line: 249, column: 53, scope: !611)
!615 = !DILocation(line: 249, column: 60, scope: !611, atomGroup: 52, atomRank: 2)
!616 = !DILocation(line: 0, scope: !598)
!617 = !DILocation(line: 251, column: 13, scope: !552, atomGroup: 53, atomRank: 2)
!618 = !DILocation(line: 252, column: 16, scope: !552, atomGroup: 54, atomRank: 1)
!619 = !DILocation(line: 253, column: 9, scope: !552)
!620 = !DILocation(line: 253, column: 16, scope: !552, atomGroup: 55, atomRank: 1)
!621 = !DILocation(line: 254, column: 13, scope: !552, atomGroup: 56, atomRank: 2)
!622 = !DILocation(line: 256, column: 20, scope: !623, atomGroup: 60, atomRank: 1)
!623 = distinct !DILexicalBlock(scope: !624, file: !71, line: 255, column: 33)
!624 = distinct !DILexicalBlock(scope: !552, file: !71, line: 255, column: 9)
!625 = !DILocation(line: 257, column: 27, scope: !623)
!626 = !DILocation(line: 257, column: 22, scope: !623)
!627 = !DILocation(line: 257, column: 45, scope: !623)
!628 = !DILocation(line: 257, column: 40, scope: !623)
!629 = !DILocation(line: 257, column: 55, scope: !623)
!630 = !DILocation(line: 257, column: 37, scope: !623)
!631 = !DILocation(line: 257, column: 70, scope: !623)
!632 = !DILocation(line: 257, column: 65, scope: !623)
!633 = !DILocation(line: 257, column: 80, scope: !623)
!634 = !DILocation(line: 257, column: 62, scope: !623, atomGroup: 61, atomRank: 2)
!635 = !DILocation(line: 257, column: 13, scope: !623)
!636 = !DILocation(line: 257, column: 20, scope: !623, atomGroup: 61, atomRank: 1)
!637 = !DILocation(line: 258, column: 17, scope: !623, atomGroup: 62, atomRank: 2)
!638 = !DILocation(line: 256, column: 20, scope: !623, atomGroup: 179, atomRank: 1)
!639 = !DILocation(line: 257, column: 62, scope: !623, atomGroup: 180, atomRank: 2)
!640 = !DILocation(line: 257, column: 20, scope: !623, atomGroup: 180, atomRank: 1)
!641 = !DILocation(line: 258, column: 17, scope: !623, atomGroup: 181, atomRank: 2)
!642 = !DILocation(line: 256, column: 20, scope: !623, atomGroup: 185, atomRank: 1)
!643 = !DILocation(line: 257, column: 62, scope: !623, atomGroup: 186, atomRank: 2)
!644 = !DILocation(line: 257, column: 20, scope: !623, atomGroup: 186, atomRank: 1)
!645 = !DILocation(line: 258, column: 17, scope: !623, atomGroup: 187, atomRank: 2)
!646 = !DILocation(line: 256, column: 20, scope: !623, atomGroup: 191, atomRank: 1)
!647 = !DILocation(line: 257, column: 62, scope: !623, atomGroup: 192, atomRank: 2)
!648 = !DILocation(line: 257, column: 20, scope: !623, atomGroup: 192, atomRank: 1)
!649 = !DILocation(line: 258, column: 17, scope: !623, atomGroup: 193, atomRank: 2)
!650 = !DILocation(line: 260, column: 23, scope: !552)
!651 = !DILocation(line: 260, column: 9, scope: !552)
!652 = !DILocation(line: 261, column: 5, scope: !552)
!653 = !DILocation(line: 262, column: 1, scope: !445)
!654 = !DILocation(line: 262, column: 1, scope: !445, atomGroup: 65, atomRank: 1)
!655 = !DISubprogram(name: "Vec4_Copy", scope: !71, file: !71, line: 32, type: !656, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!656 = !DISubroutineType(types: !657)
!657 = !{null, !410, !410}
!658 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !71, file: !71, line: 38, type: !659, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!659 = !DISubroutineType(types: !660)
!660 = !{null, !418}
!661 = !DISubprogram(name: "Mtx_RotateY", scope: !71, file: !71, line: 44, type: !662, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!662 = !DISubroutineType(types: !663)
!663 = !{null, !418, !418, !44}
!664 = !DISubprogram(name: "Mtx_RotateZ", scope: !71, file: !71, line: 43, type: !662, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!665 = !DISubprogram(name: "Mtx_Mul", scope: !71, file: !71, line: 41, type: !666, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!666 = !DISubroutineType(types: !667)
!667 = !{null, !418, !418, !418}
!668 = !DISubprogram(name: "Mtx_MulVec4", scope: !71, file: !71, line: 39, type: !669, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!669 = !DISubroutineType(types: !670)
!670 = !{null, !410, !418, !410}
!671 = distinct !DISubprogram(name: "EftBurst_DrawSprite", scope: !71, file: !71, line: 265, type: !176, scopeLine: 265, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !672, keyInstructions: true)
!672 = !{!673, !674, !675, !678, !679, !681, !682, !683, !684, !685, !686, !687, !688, !689}
!673 = !DILocalVariable(name: "p", arg: 1, scope: !671, file: !71, line: 265, type: !178)
!674 = !DILocalVariable(name: "v", scope: !671, file: !71, line: 266, type: !210)
!675 = !DILocalVariable(name: "corner", scope: !671, file: !71, line: 267, type: !676)
!676 = !DICompositeType(tag: DW_TAG_array_type, baseType: !210, size: 256, align: 128, elements: !677)
!677 = !{!81}
!678 = !DILocalVariable(name: "st", scope: !671, file: !71, line: 271, type: !676)
!679 = !DILocalVariable(name: "scr", scope: !671, file: !71, line: 275, type: !680)
!680 = !DICompositeType(tag: DW_TAG_array_type, baseType: !219, size: 256, align: 128, elements: !677)
!681 = !DILocalVariable(name: "m", scope: !671, file: !71, line: 276, type: !419)
!682 = !DILocalVariable(name: "pkt", scope: !671, file: !71, line: 277, type: !222)
!683 = !DILocalVariable(name: "i", scope: !671, file: !71, line: 278, type: !19)
!684 = !DILocalVariable(name: "vis", scope: !671, file: !71, line: 279, type: !19)
!685 = !DILocalVariable(name: "scale", scope: !671, file: !71, line: 280, type: !44)
!686 = !DILocalVariable(name: "life", scope: !671, file: !71, line: 281, type: !19)
!687 = !DILocalVariable(name: "alpha", scope: !671, file: !71, line: 282, type: !19)
!688 = !DILocalVariable(name: "lifeMax", scope: !671, file: !71, line: 283, type: !19)
!689 = !DILocalVariable(name: "flags", scope: !671, file: !71, line: 284, type: !19)
!690 = distinct !DIAssignID()
!691 = !DILocation(line: 0, scope: !671)
!692 = distinct !DIAssignID()
!693 = distinct !DIAssignID()
!694 = distinct !DIAssignID()
!695 = distinct !DIAssignID()
!696 = distinct !DIAssignID()
!697 = !DILocation(line: 266, column: 5, scope: !671)
!698 = !DILocation(line: 267, column: 5, scope: !671)
!699 = !DILocation(line: 267, column: 13, scope: !671, atomGroup: 1, atomRank: 1)
!700 = distinct !DIAssignID()
!701 = distinct !DIAssignID()
!702 = distinct !DIAssignID()
!703 = !DILocation(line: 275, column: 5, scope: !671)
!704 = !DILocation(line: 276, column: 5, scope: !671)
!705 = !DILocation(line: 287, column: 16, scope: !671)
!706 = !DILocation(line: 287, column: 16, scope: !671, atomGroup: 4, atomRank: 2)
!707 = !DILocation(line: 288, column: 15, scope: !671)
!708 = !DILocation(line: 288, column: 15, scope: !671, atomGroup: 5, atomRank: 2)
!709 = !DILocation(line: 289, column: 18, scope: !671)
!710 = !DILocation(line: 289, column: 18, scope: !671, atomGroup: 6, atomRank: 2)
!711 = !DILocation(line: 290, column: 16, scope: !671)
!712 = !DILocation(line: 290, column: 16, scope: !671, atomGroup: 7, atomRank: 2)
!713 = !DILocation(line: 291, column: 16, scope: !671)
!714 = !DILocation(line: 291, column: 16, scope: !671, atomGroup: 8, atomRank: 2)
!715 = !DILocation(line: 292, column: 24, scope: !671)
!716 = !DILocation(line: 292, column: 37, scope: !671)
!717 = !DILocation(line: 292, column: 23, scope: !671)
!718 = !DILocation(line: 292, column: 5, scope: !671)
!719 = !DILocation(line: 294, column: 9, scope: !720)
!720 = distinct !DILexicalBlock(scope: !721, file: !71, line: 293, column: 29)
!721 = distinct !DILexicalBlock(scope: !671, file: !71, line: 293, column: 5)
!722 = !DILocation(line: 295, column: 9, scope: !720)
!723 = !DILocation(line: 296, column: 9, scope: !720)
!724 = !DILocation(line: 297, column: 14, scope: !720, atomGroup: 12, atomRank: 1)
!725 = distinct !DIAssignID()
!726 = !DILocation(line: 298, column: 64, scope: !720)
!727 = !DILocation(line: 298, column: 77, scope: !720)
!728 = !DILocation(line: 298, column: 63, scope: !720)
!729 = !DILocation(line: 298, column: 9, scope: !720)
!730 = !DILocation(line: 299, column: 16, scope: !720)
!731 = !DILocation(line: 299, column: 26, scope: !720)
!732 = !DILocation(line: 294, column: 76, scope: !720)
!733 = !DILocation(line: 297, column: 14, scope: !720, atomGroup: 199, atomRank: 1)
!734 = !DILocation(line: 298, column: 55, scope: !720)
!735 = !DILocation(line: 301, column: 13, scope: !736, atomGroup: 16, atomRank: 2)
!736 = distinct !DILexicalBlock(scope: !671, file: !71, line: 301, column: 9)
!737 = !DILocation(line: 301, column: 13, scope: !736, atomGroup: 16, atomRank: 1)
!738 = !DILocation(line: 302, column: 32, scope: !739)
!739 = distinct !DILexicalBlock(scope: !736, file: !71, line: 301, column: 19)
!740 = !DILocation(line: 302, column: 29, scope: !739)
!741 = !DILocation(line: 0, scope: !292, inlinedAt: !742)
!742 = distinct !DILocation(line: 302, column: 9, scope: !739)
!743 = !DILocation(line: 769, column: 39, scope: !292, inlinedAt: !742, atomGroup: 1, atomRank: 2)
!744 = !DILocation(line: 771, column: 12, scope: !318, inlinedAt: !742)
!745 = !DILocation(line: 771, column: 19, scope: !318, inlinedAt: !742, atomGroup: 2, atomRank: 2)
!746 = !DILocation(line: 771, column: 19, scope: !318, inlinedAt: !742, atomGroup: 2, atomRank: 1)
!747 = !DILocation(line: 772, column: 19, scope: !322, inlinedAt: !742, atomGroup: 3, atomRank: 1)
!748 = !DILocation(line: 773, column: 17, scope: !324, inlinedAt: !742, atomGroup: 4, atomRank: 2)
!749 = !DILocation(line: 773, column: 17, scope: !324, inlinedAt: !742, atomGroup: 4, atomRank: 1)
!750 = !DILocation(line: 774, column: 13, scope: !327, inlinedAt: !742)
!751 = !DILocation(line: 775, column: 9, scope: !327, inlinedAt: !742)
!752 = !DILocation(line: 303, column: 15, scope: !739, atomGroup: 17, atomRank: 3)
!753 = !DILocation(line: 303, column: 15, scope: !739, atomGroup: 17, atomRank: 2)
!754 = !DILocation(line: 304, column: 16, scope: !739, atomGroup: 18, atomRank: 1)
!755 = !DILocation(line: 305, column: 9, scope: !739)
!756 = !DILocation(line: 305, column: 16, scope: !739, atomGroup: 19, atomRank: 1)
!757 = !DILocation(line: 306, column: 13, scope: !739, atomGroup: 20, atomRank: 2)
!758 = !DILocation(line: 307, column: 16, scope: !739, atomGroup: 21, atomRank: 1)
!759 = !DILocation(line: 308, column: 9, scope: !739)
!760 = !DILocation(line: 308, column: 16, scope: !739, atomGroup: 22, atomRank: 1)
!761 = !DILocation(line: 309, column: 13, scope: !739, atomGroup: 23, atomRank: 2)
!762 = !DILocation(line: 310, column: 19, scope: !763)
!763 = distinct !DILexicalBlock(scope: !739, file: !71, line: 310, column: 13)
!764 = !DILocation(line: 310, column: 19, scope: !763, atomGroup: 24, atomRank: 2)
!765 = !DILocation(line: 310, column: 19, scope: !763, atomGroup: 24, atomRank: 1)
!766 = !DILocation(line: 311, column: 20, scope: !767, atomGroup: 25, atomRank: 1)
!767 = distinct !DILexicalBlock(scope: !763, file: !71, line: 310, column: 27)
!768 = !DILocation(line: 312, column: 13, scope: !767)
!769 = !DILocation(line: 312, column: 20, scope: !767, atomGroup: 26, atomRank: 1)
!770 = !DILocation(line: 314, column: 9, scope: !767)
!771 = !DILocation(line: 314, column: 26, scope: !772)
!772 = distinct !DILexicalBlock(scope: !763, file: !71, line: 314, column: 20)
!773 = !DILocation(line: 314, column: 26, scope: !772, atomGroup: 28, atomRank: 2)
!774 = !DILocation(line: 0, scope: !772)
!775 = !DILocation(line: 314, column: 26, scope: !772, atomGroup: 28, atomRank: 1)
!776 = !DILocation(line: 315, column: 20, scope: !777, atomGroup: 29, atomRank: 1)
!777 = distinct !DILexicalBlock(scope: !772, file: !71, line: 314, column: 35)
!778 = !DILocation(line: 316, column: 20, scope: !777, atomGroup: 30, atomRank: 1)
!779 = !DILocation(line: 318, column: 9, scope: !777)
!780 = !DILocation(line: 319, column: 20, scope: !781, atomGroup: 32, atomRank: 1)
!781 = distinct !DILexicalBlock(scope: !772, file: !71, line: 318, column: 16)
!782 = !DILocation(line: 320, column: 20, scope: !781, atomGroup: 33, atomRank: 1)
!783 = !DILocation(line: 0, scope: !763)
!784 = !DILocation(line: 323, column: 21, scope: !739)
!785 = !DILocation(line: 323, column: 26, scope: !739)
!786 = !DILocation(line: 323, column: 31, scope: !739, atomGroup: 35, atomRank: 2)
!787 = !DILocation(line: 323, column: 16, scope: !739, atomGroup: 35, atomRank: 1)
!788 = !DILocation(line: 324, column: 9, scope: !739)
!789 = !DILocation(line: 324, column: 16, scope: !739, atomGroup: 36, atomRank: 1)
!790 = !DILocation(line: 325, column: 13, scope: !739, atomGroup: 37, atomRank: 2)
!791 = !DILocation(line: 326, column: 16, scope: !739, atomGroup: 38, atomRank: 1)
!792 = !DILocation(line: 327, column: 9, scope: !739)
!793 = !DILocation(line: 327, column: 16, scope: !739, atomGroup: 39, atomRank: 1)
!794 = !DILocation(line: 328, column: 13, scope: !739, atomGroup: 40, atomRank: 2)
!795 = !DILocation(line: 329, column: 16, scope: !739, atomGroup: 41, atomRank: 1)
!796 = !DILocation(line: 330, column: 9, scope: !739)
!797 = !DILocation(line: 330, column: 16, scope: !739, atomGroup: 42, atomRank: 1)
!798 = !DILocation(line: 331, column: 13, scope: !739, atomGroup: 43, atomRank: 2)
!799 = !DILocation(line: 332, column: 16, scope: !739, atomGroup: 44, atomRank: 1)
!800 = !DILocation(line: 333, column: 19, scope: !801)
!801 = distinct !DILexicalBlock(scope: !739, file: !71, line: 333, column: 13)
!802 = !DILocation(line: 333, column: 19, scope: !801, atomGroup: 45, atomRank: 2)
!803 = !DILocation(line: 333, column: 19, scope: !801, atomGroup: 45, atomRank: 1)
!804 = !DILocation(line: 334, column: 30, scope: !805)
!805 = distinct !DILexicalBlock(scope: !801, file: !71, line: 333, column: 27)
!806 = !DILocation(line: 334, column: 22, scope: !805)
!807 = !DILocation(line: 334, column: 39, scope: !805)
!808 = !DILocation(line: 334, column: 50, scope: !805)
!809 = !DILocation(line: 334, column: 57, scope: !805, atomGroup: 46, atomRank: 2)
!810 = !DILocation(line: 335, column: 9, scope: !805)
!811 = !DILocation(line: 336, column: 34, scope: !812)
!812 = distinct !DILexicalBlock(scope: !801, file: !71, line: 335, column: 16)
!813 = !DILocation(line: 336, column: 39, scope: !812)
!814 = !DILocation(line: 336, column: 23, scope: !812)
!815 = !DILocation(line: 336, column: 50, scope: !812)
!816 = !DILocation(line: 336, column: 57, scope: !812, atomGroup: 47, atomRank: 2)
!817 = !DILocation(line: 0, scope: !801)
!818 = !DILocation(line: 338, column: 13, scope: !739, atomGroup: 48, atomRank: 2)
!819 = !DILocation(line: 339, column: 16, scope: !739, atomGroup: 49, atomRank: 1)
!820 = !DILocation(line: 340, column: 23, scope: !739)
!821 = !DILocation(line: 340, column: 18, scope: !739)
!822 = !DILocation(line: 340, column: 41, scope: !739)
!823 = !DILocation(line: 340, column: 36, scope: !739)
!824 = !DILocation(line: 340, column: 51, scope: !739)
!825 = !DILocation(line: 340, column: 33, scope: !739)
!826 = !DILocation(line: 340, column: 66, scope: !739)
!827 = !DILocation(line: 340, column: 61, scope: !739)
!828 = !DILocation(line: 340, column: 76, scope: !739)
!829 = !DILocation(line: 340, column: 58, scope: !739, atomGroup: 50, atomRank: 2)
!830 = !DILocation(line: 340, column: 9, scope: !739)
!831 = !DILocation(line: 340, column: 16, scope: !739, atomGroup: 50, atomRank: 1)
!832 = !DILocation(line: 341, column: 13, scope: !739, atomGroup: 51, atomRank: 2)
!833 = !DILocation(line: 342, column: 16, scope: !739, atomGroup: 52, atomRank: 1)
!834 = !DILocation(line: 343, column: 23, scope: !739)
!835 = !DILocation(line: 343, column: 18, scope: !739)
!836 = !DILocation(line: 343, column: 41, scope: !739)
!837 = !DILocation(line: 343, column: 36, scope: !739)
!838 = !DILocation(line: 343, column: 51, scope: !739)
!839 = !DILocation(line: 343, column: 33, scope: !739)
!840 = !DILocation(line: 343, column: 66, scope: !739)
!841 = !DILocation(line: 343, column: 61, scope: !739)
!842 = !DILocation(line: 343, column: 76, scope: !739)
!843 = !DILocation(line: 343, column: 58, scope: !739, atomGroup: 53, atomRank: 2)
!844 = !DILocation(line: 343, column: 9, scope: !739)
!845 = !DILocation(line: 343, column: 16, scope: !739, atomGroup: 53, atomRank: 1)
!846 = !DILocation(line: 344, column: 13, scope: !739, atomGroup: 54, atomRank: 2)
!847 = !DILocation(line: 345, column: 23, scope: !739)
!848 = !DILocation(line: 345, column: 9, scope: !739)
!849 = !DILocation(line: 346, column: 5, scope: !739)
!850 = !DILocation(line: 347, column: 1, scope: !671)
!851 = !DILocation(line: 347, column: 1, scope: !671, atomGroup: 55, atomRank: 1)
!852 = !DISubprogram(name: "Mtx_Transpose", scope: !71, file: !71, line: 42, type: !853, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!853 = !DISubroutineType(types: !854)
!854 = !{null, !418, !418}
!855 = distinct !DISubprogram(name: "EftBurst_RelocateModel", scope: !71, file: !71, line: 350, type: !856, scopeLine: 350, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !868, keyInstructions: true)
!856 = !DISubroutineType(types: !857)
!857 = !{null, !858}
!858 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !859, size: 64)
!859 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBurstModel", file: !15, line: 144, baseType: !860)
!860 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBurstModel", file: !15, line: 137, size: 192, elements: !861)
!861 = !{!862, !863, !864, !865, !866, !867}
!862 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !860, file: !15, line: 138, baseType: !19, size: 32)
!863 = !DIDerivedType(tag: DW_TAG_member, name: "groupCount", scope: !860, file: !15, line: 139, baseType: !19, size: 32, offset: 32)
!864 = !DIDerivedType(tag: DW_TAG_member, name: "groups", scope: !860, file: !15, line: 140, baseType: !32, size: 32, offset: 64)
!865 = !DIDerivedType(tag: DW_TAG_member, name: "texCount", scope: !860, file: !15, line: 141, baseType: !19, size: 32, offset: 96)
!866 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !860, file: !15, line: 142, baseType: !50, size: 32, offset: 128)
!867 = !DIDerivedType(tag: DW_TAG_member, name: "relocated", scope: !860, file: !15, line: 143, baseType: !19, size: 32, offset: 160)
!868 = !{!869, !870, !871, !872, !873}
!869 = !DILocalVariable(name: "model", arg: 1, scope: !855, file: !71, line: 350, type: !858)
!870 = !DILocalVariable(name: "grp", scope: !855, file: !71, line: 351, type: !32)
!871 = !DILocalVariable(name: "tex", scope: !855, file: !71, line: 352, type: !50)
!872 = !DILocalVariable(name: "i", scope: !855, file: !71, line: 353, type: !19)
!873 = !DILocalVariable(name: "n", scope: !855, file: !71, line: 354, type: !19)
!874 = !DILocation(line: 0, scope: !855)
!875 = !DILocation(line: 356, column: 16, scope: !876)
!876 = distinct !DILexicalBlock(scope: !855, file: !71, line: 356, column: 9)
!877 = !DILocation(line: 356, column: 26, scope: !876, atomGroup: 2, atomRank: 2)
!878 = !DILocation(line: 356, column: 26, scope: !876, atomGroup: 2, atomRank: 1)
!879 = !DILocation(line: 354, column: 20, scope: !855)
!880 = !DILocation(line: 354, column: 20, scope: !855, atomGroup: 1, atomRank: 2)
!881 = !DILocation(line: 357, column: 26, scope: !882, atomGroup: 3, atomRank: 1)
!882 = distinct !DILexicalBlock(scope: !876, file: !71, line: 356, column: 32)
!883 = !DILocation(line: 358, column: 88, scope: !882)
!884 = !DILocation(line: 358, column: 97, scope: !882)
!885 = !DILocation(line: 358, column: 95, scope: !882, atomGroup: 4, atomRank: 2)
!886 = !DILocation(line: 358, column: 23, scope: !882, atomGroup: 4, atomRank: 1)
!887 = !DILocation(line: 360, column: 15, scope: !888, atomGroup: 6, atomRank: 2)
!888 = distinct !DILexicalBlock(scope: !882, file: !71, line: 360, column: 13)
!889 = !DILocation(line: 360, column: 15, scope: !888, atomGroup: 6, atomRank: 1)
!890 = !DILocation(line: 362, column: 13, scope: !891)
!891 = distinct !DILexicalBlock(scope: !888, file: !71, line: 360, column: 20)
!892 = !DILocation(line: 0, scope: !891)
!893 = !DILocation(line: 0, scope: !882)
!894 = !DILocation(line: 363, column: 81, scope: !895)
!895 = distinct !DILexicalBlock(scope: !891, file: !71, line: 362, column: 16)
!896 = !DILocation(line: 363, column: 87, scope: !895, atomGroup: 318, atomRank: 2)
!897 = !DILocation(line: 363, column: 28, scope: !895, atomGroup: 318, atomRank: 1)
!898 = !DILocation(line: 364, column: 80, scope: !895)
!899 = !DILocation(line: 364, column: 85, scope: !895, atomGroup: 319, atomRank: 2)
!900 = !DILocation(line: 364, column: 27, scope: !895, atomGroup: 319, atomRank: 1)
!901 = !DILocation(line: 365, column: 20, scope: !895, atomGroup: 320, atomRank: 2)
!902 = !DILocation(line: 366, column: 22, scope: !891, atomGroup: 321, atomRank: 2)
!903 = !DILocation(line: 366, column: 13, scope: !895, atomGroup: 323, atomRank: 1)
!904 = distinct !{!904, !905}
!905 = !{!"llvm.loop.unroll.disable"}
!906 = !DILocation(line: 363, column: 87, scope: !895, atomGroup: 8, atomRank: 2)
!907 = !DILocation(line: 363, column: 28, scope: !895, atomGroup: 8, atomRank: 1)
!908 = !DILocation(line: 364, column: 85, scope: !895, atomGroup: 9, atomRank: 2)
!909 = !DILocation(line: 364, column: 27, scope: !895, atomGroup: 9, atomRank: 1)
!910 = !DILocation(line: 363, column: 87, scope: !895, atomGroup: 324, atomRank: 2)
!911 = !DILocation(line: 363, column: 28, scope: !895, atomGroup: 324, atomRank: 1)
!912 = !DILocation(line: 364, column: 85, scope: !895, atomGroup: 325, atomRank: 2)
!913 = !DILocation(line: 364, column: 27, scope: !895, atomGroup: 325, atomRank: 1)
!914 = !DILocation(line: 363, column: 87, scope: !895, atomGroup: 330, atomRank: 2)
!915 = !DILocation(line: 363, column: 28, scope: !895, atomGroup: 330, atomRank: 1)
!916 = !DILocation(line: 364, column: 85, scope: !895, atomGroup: 331, atomRank: 2)
!917 = !DILocation(line: 364, column: 27, scope: !895, atomGroup: 331, atomRank: 1)
!918 = !DILocation(line: 363, column: 87, scope: !895, atomGroup: 336, atomRank: 2)
!919 = !DILocation(line: 363, column: 28, scope: !895, atomGroup: 336, atomRank: 1)
!920 = !DILocation(line: 364, column: 85, scope: !895, atomGroup: 337, atomRank: 2)
!921 = !DILocation(line: 364, column: 27, scope: !895, atomGroup: 337, atomRank: 1)
!922 = !DILocation(line: 365, column: 20, scope: !895, atomGroup: 338, atomRank: 2)
!923 = !DILocation(line: 366, column: 22, scope: !891, atomGroup: 339, atomRank: 2)
!924 = !DILocation(line: 366, column: 26, scope: !891, atomGroup: 340, atomRank: 1)
!925 = !DILocation(line: 366, column: 13, scope: !895, atomGroup: 341, atomRank: 1)
!926 = distinct !{!926, !890, !927}
!927 = !DILocation(line: 366, column: 30, scope: !891)
!928 = !DILocation(line: 368, column: 83, scope: !882)
!929 = !DILocation(line: 368, column: 87, scope: !882, atomGroup: 14, atomRank: 2)
!930 = !DILocation(line: 368, column: 20, scope: !882, atomGroup: 14, atomRank: 1)
!931 = !DILocation(line: 370, column: 32, scope: !932)
!932 = distinct !DILexicalBlock(scope: !882, file: !71, line: 370, column: 9)
!933 = !DILocation(line: 370, column: 23, scope: !932, atomGroup: 204, atomRank: 1)
!934 = !DILocation(line: 370, column: 9, scope: !882, atomGroup: 205, atomRank: 1)
!935 = !DILocation(line: 371, column: 30, scope: !936)
!936 = distinct !DILexicalBlock(scope: !932, file: !71, line: 370, column: 47)
!937 = !DILocation(line: 371, column: 35, scope: !936, atomGroup: 19, atomRank: 2)
!938 = !DILocation(line: 371, column: 18, scope: !936)
!939 = !DILocation(line: 371, column: 23, scope: !936, atomGroup: 19, atomRank: 1)
!940 = !DILocation(line: 372, column: 30, scope: !936)
!941 = !DILocation(line: 372, column: 35, scope: !936, atomGroup: 20, atomRank: 2)
!942 = !DILocation(line: 372, column: 18, scope: !936)
!943 = !DILocation(line: 372, column: 23, scope: !936, atomGroup: 20, atomRank: 1)
!944 = !DILocation(line: 373, column: 16, scope: !936, atomGroup: 21, atomRank: 2)
!945 = !DILocation(line: 370, column: 43, scope: !932, atomGroup: 22, atomRank: 2)
!946 = !DILocation(line: 370, column: 23, scope: !932, atomGroup: 17, atomRank: 1)
!947 = !DILocation(line: 370, column: 9, scope: !882, atomGroup: 18, atomRank: 1)
!948 = distinct !{!948, !949, !950}
!949 = !DILocation(line: 370, column: 9, scope: !882)
!950 = !DILocation(line: 374, column: 9, scope: !882)
!951 = !DILocation(line: 376, column: 1, scope: !855, atomGroup: 24, atomRank: 1)
!952 = distinct !DISubprogram(name: "EftBurst_PutModelEnv", scope: !71, file: !71, line: 379, type: !953, scopeLine: 379, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !955, keyInstructions: true)
!953 = !DISubroutineType(types: !954)
!954 = !{!441, !441}
!955 = !{!956}
!956 = !DILocalVariable(name: "p", arg: 1, scope: !952, file: !71, line: 379, type: !441)
!957 = !DILocation(line: 0, scope: !952)
!958 = !DILocation(line: 380, column: 10, scope: !952, atomGroup: 1, atomRank: 1)
!959 = !DILocation(line: 381, column: 5, scope: !952)
!960 = !DILocation(line: 381, column: 10, scope: !952, atomGroup: 2, atomRank: 1)
!961 = !DILocation(line: 382, column: 7, scope: !952, atomGroup: 3, atomRank: 2)
!962 = !DILocation(line: 383, column: 10, scope: !952, atomGroup: 4, atomRank: 1)
!963 = !DILocation(line: 384, column: 5, scope: !952)
!964 = !DILocation(line: 384, column: 10, scope: !952, atomGroup: 5, atomRank: 1)
!965 = !DILocation(line: 385, column: 7, scope: !952, atomGroup: 6, atomRank: 2)
!966 = !DILocation(line: 386, column: 10, scope: !952, atomGroup: 7, atomRank: 1)
!967 = !DILocation(line: 387, column: 5, scope: !952)
!968 = !DILocation(line: 387, column: 10, scope: !952, atomGroup: 8, atomRank: 1)
!969 = !DILocation(line: 388, column: 7, scope: !952, atomGroup: 9, atomRank: 2)
!970 = !DILocation(line: 389, column: 10, scope: !952, atomGroup: 10, atomRank: 1)
!971 = !DILocation(line: 390, column: 5, scope: !952)
!972 = !DILocation(line: 390, column: 10, scope: !952, atomGroup: 11, atomRank: 1)
!973 = !DILocation(line: 391, column: 7, scope: !952, atomGroup: 12, atomRank: 2)
!974 = !DILocation(line: 392, column: 10, scope: !952, atomGroup: 13, atomRank: 1)
!975 = !DILocation(line: 393, column: 5, scope: !952)
!976 = !DILocation(line: 393, column: 10, scope: !952, atomGroup: 14, atomRank: 1)
!977 = !DILocation(line: 394, column: 7, scope: !952, atomGroup: 15, atomRank: 2)
!978 = !DILocation(line: 395, column: 10, scope: !952, atomGroup: 16, atomRank: 1)
!979 = !DILocation(line: 396, column: 5, scope: !952)
!980 = !DILocation(line: 396, column: 10, scope: !952, atomGroup: 17, atomRank: 1)
!981 = !DILocation(line: 397, column: 7, scope: !952, atomGroup: 18, atomRank: 2)
!982 = !DILocation(line: 398, column: 19, scope: !952)
!983 = !DILocation(line: 398, column: 25, scope: !952)
!984 = !DILocation(line: 398, column: 12, scope: !952)
!985 = !DILocation(line: 398, column: 12, scope: !952, atomGroup: 19, atomRank: 2)
!986 = !DILocation(line: 398, column: 10, scope: !952, atomGroup: 19, atomRank: 1)
!987 = !DILocation(line: 399, column: 5, scope: !952)
!988 = !DILocation(line: 399, column: 10, scope: !952, atomGroup: 20, atomRank: 1)
!989 = !DILocation(line: 400, column: 7, scope: !952, atomGroup: 21, atomRank: 2)
!990 = !DILocation(line: 401, column: 10, scope: !952, atomGroup: 22, atomRank: 1)
!991 = !DILocation(line: 402, column: 5, scope: !952)
!992 = !DILocation(line: 402, column: 10, scope: !952, atomGroup: 23, atomRank: 1)
!993 = !DILocation(line: 403, column: 7, scope: !952, atomGroup: 24, atomRank: 2)
!994 = !DILocation(line: 404, column: 10, scope: !952, atomGroup: 25, atomRank: 1)
!995 = !DILocation(line: 405, column: 5, scope: !952)
!996 = !DILocation(line: 405, column: 10, scope: !952, atomGroup: 26, atomRank: 1)
!997 = !DILocation(line: 406, column: 7, scope: !952, atomGroup: 27, atomRank: 2)
!998 = !DILocation(line: 407, column: 10, scope: !952, atomGroup: 28, atomRank: 1)
!999 = !DILocation(line: 408, column: 5, scope: !952)
!1000 = !DILocation(line: 408, column: 10, scope: !952, atomGroup: 29, atomRank: 1)
!1001 = !DILocation(line: 409, column: 7, scope: !952, atomGroup: 30, atomRank: 2)
!1002 = !DILocation(line: 410, column: 10, scope: !952, atomGroup: 31, atomRank: 1)
!1003 = !DILocation(line: 411, column: 5, scope: !952)
!1004 = !DILocation(line: 411, column: 10, scope: !952, atomGroup: 32, atomRank: 1)
!1005 = !DILocation(line: 412, column: 7, scope: !952, atomGroup: 33, atomRank: 2)
!1006 = !DILocation(line: 413, column: 10, scope: !952, atomGroup: 34, atomRank: 1)
!1007 = !DILocation(line: 414, column: 5, scope: !952)
!1008 = !DILocation(line: 414, column: 10, scope: !952, atomGroup: 35, atomRank: 1)
!1009 = !DILocation(line: 415, column: 7, scope: !952, atomGroup: 36, atomRank: 2)
!1010 = !DILocation(line: 416, column: 10, scope: !952, atomGroup: 37, atomRank: 1)
!1011 = !DILocation(line: 417, column: 5, scope: !952)
!1012 = !DILocation(line: 417, column: 10, scope: !952, atomGroup: 38, atomRank: 1)
!1013 = !DILocation(line: 418, column: 7, scope: !952, atomGroup: 39, atomRank: 2)
!1014 = !DILocation(line: 419, column: 19, scope: !952)
!1015 = !DILocation(line: 419, column: 25, scope: !952)
!1016 = !DILocation(line: 419, column: 12, scope: !952)
!1017 = !DILocation(line: 419, column: 12, scope: !952, atomGroup: 40, atomRank: 3)
!1018 = !DILocation(line: 419, column: 10, scope: !952, atomGroup: 40, atomRank: 1)
!1019 = !DILocation(line: 420, column: 5, scope: !952)
!1020 = !DILocation(line: 420, column: 10, scope: !952, atomGroup: 41, atomRank: 1)
!1021 = !DILocation(line: 421, column: 7, scope: !952, atomGroup: 42, atomRank: 2)
!1022 = !DILocation(line: 422, column: 5, scope: !952, atomGroup: 43, atomRank: 1)
!1023 = distinct !DISubprogram(name: "EftBurst_PutModelEnvEnd", scope: !71, file: !71, line: 426, type: !953, scopeLine: 426, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1024, keyInstructions: true)
!1024 = !{!1025}
!1025 = !DILocalVariable(name: "p", arg: 1, scope: !1023, file: !71, line: 426, type: !441)
!1026 = !DILocation(line: 0, scope: !1023)
!1027 = !DILocation(line: 427, column: 10, scope: !1023, atomGroup: 1, atomRank: 1)
!1028 = !DILocation(line: 428, column: 5, scope: !1023)
!1029 = !DILocation(line: 428, column: 10, scope: !1023, atomGroup: 2, atomRank: 1)
!1030 = !DILocation(line: 429, column: 7, scope: !1023, atomGroup: 3, atomRank: 2)
!1031 = !DILocation(line: 430, column: 10, scope: !1023, atomGroup: 4, atomRank: 1)
!1032 = !DILocation(line: 431, column: 5, scope: !1023)
!1033 = !DILocation(line: 431, column: 10, scope: !1023, atomGroup: 5, atomRank: 1)
!1034 = !DILocation(line: 432, column: 7, scope: !1023, atomGroup: 6, atomRank: 2)
!1035 = !DILocation(line: 433, column: 10, scope: !1023, atomGroup: 7, atomRank: 1)
!1036 = !DILocation(line: 434, column: 5, scope: !1023)
!1037 = !DILocation(line: 434, column: 10, scope: !1023, atomGroup: 8, atomRank: 1)
!1038 = !DILocation(line: 435, column: 7, scope: !1023, atomGroup: 9, atomRank: 2)
!1039 = !DILocation(line: 436, column: 10, scope: !1023, atomGroup: 10, atomRank: 1)
!1040 = !DILocation(line: 437, column: 5, scope: !1023)
!1041 = !DILocation(line: 437, column: 10, scope: !1023, atomGroup: 11, atomRank: 1)
!1042 = !DILocation(line: 438, column: 7, scope: !1023, atomGroup: 12, atomRank: 2)
!1043 = !DILocation(line: 439, column: 10, scope: !1023, atomGroup: 13, atomRank: 1)
!1044 = !DILocation(line: 440, column: 5, scope: !1023)
!1045 = !DILocation(line: 440, column: 10, scope: !1023, atomGroup: 14, atomRank: 1)
!1046 = !DILocation(line: 441, column: 7, scope: !1023, atomGroup: 15, atomRank: 2)
!1047 = !DILocation(line: 442, column: 19, scope: !1023)
!1048 = !DILocation(line: 442, column: 25, scope: !1023)
!1049 = !DILocation(line: 442, column: 12, scope: !1023)
!1050 = !DILocation(line: 442, column: 12, scope: !1023, atomGroup: 16, atomRank: 3)
!1051 = !DILocation(line: 442, column: 10, scope: !1023, atomGroup: 16, atomRank: 1)
!1052 = !DILocation(line: 443, column: 5, scope: !1023)
!1053 = !DILocation(line: 443, column: 10, scope: !1023, atomGroup: 17, atomRank: 1)
!1054 = !DILocation(line: 444, column: 7, scope: !1023, atomGroup: 18, atomRank: 2)
!1055 = !DILocation(line: 445, column: 5, scope: !1023, atomGroup: 19, atomRank: 1)
!1056 = distinct !DISubprogram(name: "EftBurst_ClearAlphaPlane", scope: !71, file: !71, line: 449, type: !1057, scopeLine: 449, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1059, keyInstructions: true)
!1057 = !DISubroutineType(types: !1058)
!1058 = !{null}
!1059 = !{!1060}
!1060 = !DILocalVariable(name: "p", scope: !1056, file: !71, line: 450, type: !222)
!1061 = !DILocation(line: 450, column: 30, scope: !1056, atomGroup: 1, atomRank: 3)
!1062 = !DILocation(line: 450, column: 30, scope: !1056, atomGroup: 1, atomRank: 2)
!1063 = !DILocation(line: 0, scope: !1056)
!1064 = !DILocation(line: 452, column: 10, scope: !1056, atomGroup: 2, atomRank: 1)
!1065 = !DILocation(line: 453, column: 5, scope: !1056)
!1066 = !DILocation(line: 453, column: 10, scope: !1056, atomGroup: 3, atomRank: 1)
!1067 = !DILocation(line: 454, column: 7, scope: !1056, atomGroup: 4, atomRank: 2)
!1068 = !DILocation(line: 455, column: 10, scope: !1056, atomGroup: 5, atomRank: 1)
!1069 = !DILocation(line: 456, column: 5, scope: !1056)
!1070 = !DILocation(line: 456, column: 10, scope: !1056, atomGroup: 6, atomRank: 1)
!1071 = !DILocation(line: 457, column: 7, scope: !1056, atomGroup: 7, atomRank: 2)
!1072 = !DILocation(line: 458, column: 10, scope: !1056, atomGroup: 8, atomRank: 1)
!1073 = !DILocation(line: 459, column: 5, scope: !1056)
!1074 = !DILocation(line: 459, column: 10, scope: !1056, atomGroup: 9, atomRank: 1)
!1075 = !DILocation(line: 460, column: 7, scope: !1056, atomGroup: 10, atomRank: 2)
!1076 = !DILocation(line: 461, column: 10, scope: !1056, atomGroup: 11, atomRank: 1)
!1077 = !DILocation(line: 462, column: 5, scope: !1056)
!1078 = !DILocation(line: 462, column: 10, scope: !1056, atomGroup: 12, atomRank: 1)
!1079 = !DILocation(line: 463, column: 7, scope: !1056, atomGroup: 13, atomRank: 2)
!1080 = !DILocation(line: 464, column: 10, scope: !1056, atomGroup: 14, atomRank: 1)
!1081 = !DILocation(line: 465, column: 5, scope: !1056)
!1082 = !DILocation(line: 465, column: 10, scope: !1056, atomGroup: 15, atomRank: 1)
!1083 = !DILocation(line: 466, column: 7, scope: !1056, atomGroup: 16, atomRank: 2)
!1084 = !DILocation(line: 467, column: 10, scope: !1056, atomGroup: 17, atomRank: 1)
!1085 = !DILocation(line: 468, column: 5, scope: !1056)
!1086 = !DILocation(line: 468, column: 10, scope: !1056, atomGroup: 18, atomRank: 1)
!1087 = !DILocation(line: 469, column: 7, scope: !1056, atomGroup: 19, atomRank: 2)
!1088 = !DILocation(line: 470, column: 10, scope: !1056, atomGroup: 20, atomRank: 1)
!1089 = !DILocation(line: 471, column: 5, scope: !1056)
!1090 = !DILocation(line: 471, column: 10, scope: !1056, atomGroup: 21, atomRank: 1)
!1091 = !DILocation(line: 472, column: 7, scope: !1056, atomGroup: 22, atomRank: 2)
!1092 = !DILocation(line: 473, column: 19, scope: !1056)
!1093 = !DILocation(line: 473, column: 25, scope: !1056)
!1094 = !DILocation(line: 473, column: 12, scope: !1056)
!1095 = !DILocation(line: 473, column: 12, scope: !1056, atomGroup: 23, atomRank: 2)
!1096 = !DILocation(line: 473, column: 10, scope: !1056, atomGroup: 23, atomRank: 1)
!1097 = !DILocation(line: 474, column: 5, scope: !1056)
!1098 = !DILocation(line: 474, column: 10, scope: !1056, atomGroup: 24, atomRank: 1)
!1099 = !DILocation(line: 475, column: 7, scope: !1056, atomGroup: 25, atomRank: 2)
!1100 = !DILocation(line: 476, column: 10, scope: !1056, atomGroup: 26, atomRank: 1)
!1101 = !DILocation(line: 477, column: 5, scope: !1056)
!1102 = !DILocation(line: 477, column: 10, scope: !1056, atomGroup: 27, atomRank: 1)
!1103 = !DILocation(line: 478, column: 7, scope: !1056, atomGroup: 28, atomRank: 2)
!1104 = !DILocation(line: 479, column: 10, scope: !1056, atomGroup: 29, atomRank: 1)
!1105 = !DILocation(line: 480, column: 5, scope: !1056)
!1106 = !DILocation(line: 480, column: 10, scope: !1056, atomGroup: 30, atomRank: 1)
!1107 = !DILocation(line: 481, column: 7, scope: !1056, atomGroup: 31, atomRank: 2)
!1108 = !DILocation(line: 482, column: 10, scope: !1056, atomGroup: 32, atomRank: 1)
!1109 = !DILocation(line: 483, column: 5, scope: !1056)
!1110 = !DILocation(line: 483, column: 10, scope: !1056, atomGroup: 33, atomRank: 1)
!1111 = !DILocation(line: 484, column: 7, scope: !1056, atomGroup: 34, atomRank: 2)
!1112 = !DILocation(line: 485, column: 10, scope: !1056, atomGroup: 35, atomRank: 1)
!1113 = !DILocation(line: 486, column: 5, scope: !1056)
!1114 = !DILocation(line: 486, column: 10, scope: !1056, atomGroup: 36, atomRank: 1)
!1115 = !DILocation(line: 487, column: 7, scope: !1056, atomGroup: 37, atomRank: 2)
!1116 = !DILocation(line: 488, column: 10, scope: !1056, atomGroup: 38, atomRank: 1)
!1117 = !DILocation(line: 489, column: 5, scope: !1056)
!1118 = !DILocation(line: 489, column: 10, scope: !1056, atomGroup: 39, atomRank: 1)
!1119 = !DILocation(line: 490, column: 7, scope: !1056, atomGroup: 40, atomRank: 2)
!1120 = !DILocation(line: 491, column: 19, scope: !1056)
!1121 = !DILocation(line: 491, column: 5, scope: !1056)
!1122 = !DILocation(line: 492, column: 1, scope: !1056, atomGroup: 41, atomRank: 1)
!1123 = distinct !DISubprogram(name: "EftBurst_DrawModel", scope: !71, file: !71, line: 562, type: !1124, scopeLine: 562, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1126, keyInstructions: true)
!1124 = !DISubroutineType(types: !1125)
!1125 = !{null, !858, !19}
!1126 = !{!1127, !1128, !1129, !1130, !1131, !1132, !1133, !1135, !1137, !1138, !1139, !1141, !1142, !1143, !1144, !1145, !1146, !1147, !1148, !1149, !1150, !1151, !1152, !1153, !1154, !1155, !1156, !1157, !1158, !1159, !1160, !1161, !1168, !1173, !1174, !1175, !1176, !1177}
!1127 = !DILocalVariable(name: "model", arg: 1, scope: !1123, file: !71, line: 562, type: !858)
!1128 = !DILocalVariable(name: "unused", arg: 2, scope: !1123, file: !71, line: 562, type: !19)
!1129 = !DILocalVariable(name: "origin", scope: !1123, file: !71, line: 563, type: !210)
!1130 = !DILocalVariable(name: "d", scope: !1123, file: !71, line: 564, type: !210)
!1131 = !DILocalVariable(name: "ang", scope: !1123, file: !71, line: 565, type: !210)
!1132 = !DILocalVariable(name: "pos", scope: !1123, file: !71, line: 566, type: !210)
!1133 = !DILocalVariable(name: "scr", scope: !1123, file: !71, line: 567, type: !1134)
!1134 = !DICompositeType(tag: DW_TAG_array_type, baseType: !219, size: 384, align: 128, elements: !76)
!1135 = !DILocalVariable(name: "nrm", scope: !1123, file: !71, line: 568, type: !1136)
!1136 = !DICompositeType(tag: DW_TAG_array_type, baseType: !210, size: 384, align: 128, elements: !76)
!1137 = !DILocalVariable(name: "st", scope: !1123, file: !71, line: 569, type: !1136)
!1138 = !DILocalVariable(name: "st2", scope: !1123, file: !71, line: 570, type: !1136)
!1139 = !DILocalVariable(name: "rgbaq", scope: !1123, file: !71, line: 571, type: !1140)
!1140 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 384, elements: !80)
!1141 = !DILocalVariable(name: "rgba", scope: !1123, file: !71, line: 572, type: !219)
!1142 = !DILocalVariable(name: "grp", scope: !1123, file: !71, line: 573, type: !32)
!1143 = !DILocalVariable(name: "texs", scope: !1123, file: !71, line: 574, type: !50)
!1144 = !DILocalVariable(name: "envTex", scope: !1123, file: !71, line: 575, type: !50)
!1145 = !DILocalVariable(name: "i", scope: !1123, file: !71, line: 576, type: !19)
!1146 = !DILocalVariable(name: "verts", scope: !1123, file: !71, line: 577, type: !39)
!1147 = !DILocalVariable(name: "tri", scope: !1123, file: !71, line: 578, type: !69)
!1148 = !DILocalVariable(name: "tex", scope: !1123, file: !71, line: 579, type: !50)
!1149 = !DILocalVariable(name: "t", scope: !1123, file: !71, line: 580, type: !19)
!1150 = !DILocalVariable(name: "vis", scope: !1123, file: !71, line: 581, type: !19)
!1151 = !DILocalVariable(name: "env", scope: !1123, file: !71, line: 582, type: !19)
!1152 = !DILocalVariable(name: "pkt", scope: !1123, file: !71, line: 583, type: !222)
!1153 = !DILocalVariable(name: "flags", scope: !1123, file: !71, line: 584, type: !19)
!1154 = !DILocalVariable(name: "k", scope: !1123, file: !71, line: 585, type: !19)
!1155 = !DILocalVariable(name: "n", scope: !1123, file: !71, line: 586, type: !19)
!1156 = !DILocalVariable(name: "x", scope: !1123, file: !71, line: 587, type: !19)
!1157 = !DILocalVariable(name: "y", scope: !1123, file: !71, line: 588, type: !19)
!1158 = !DILocalVariable(name: "fade", scope: !1123, file: !71, line: 589, type: !44)
!1159 = !DILocalVariable(name: "dist", scope: !1123, file: !71, line: 590, type: !44)
!1160 = !DILocalVariable(name: "scale", scope: !1123, file: !71, line: 591, type: !44)
!1161 = !DILocalVariable(name: "v", scope: !1162, file: !71, line: 643, type: !39)
!1162 = distinct !DILexicalBlock(scope: !1163, file: !71, line: 642, column: 37)
!1163 = distinct !DILexicalBlock(scope: !1164, file: !71, line: 642, column: 13)
!1164 = distinct !DILexicalBlock(scope: !1165, file: !71, line: 639, column: 52)
!1165 = distinct !DILexicalBlock(scope: !1166, file: !71, line: 639, column: 9)
!1166 = distinct !DILexicalBlock(scope: !1167, file: !71, line: 607, column: 36)
!1167 = distinct !DILexicalBlock(scope: !1123, file: !71, line: 607, column: 5)
!1168 = !DILocalVariable(name: "light", scope: !1169, file: !71, line: 664, type: !210)
!1169 = distinct !DILexicalBlock(scope: !1170, file: !71, line: 663, column: 49)
!1170 = distinct !DILexicalBlock(scope: !1171, file: !71, line: 663, column: 25)
!1171 = distinct !DILexicalBlock(scope: !1172, file: !71, line: 659, column: 26)
!1172 = distinct !DILexicalBlock(scope: !1162, file: !71, line: 659, column: 21)
!1173 = !DILocalVariable(name: "lightDir", scope: !1169, file: !71, line: 665, type: !210)
!1174 = !DILocalVariable(name: "ambient", scope: !1169, file: !71, line: 666, type: !210)
!1175 = !DILocalVariable(name: "colF", scope: !1169, file: !71, line: 667, type: !210)
!1176 = !DILocalVariable(name: "len", scope: !1169, file: !71, line: 668, type: !44)
!1177 = !DILocalVariable(name: "lit", scope: !1169, file: !71, line: 669, type: !44)
!1178 = distinct !DIAssignID()
!1179 = !DILocation(line: 0, scope: !1123)
!1180 = distinct !DIAssignID()
!1181 = distinct !DIAssignID()
!1182 = distinct !DIAssignID()
!1183 = distinct !DIAssignID()
!1184 = distinct !DIAssignID()
!1185 = distinct !DIAssignID()
!1186 = distinct !DIAssignID()
!1187 = distinct !DIAssignID()
!1188 = distinct !DIAssignID()
!1189 = distinct !DIAssignID()
!1190 = !DILocation(line: 0, scope: !1169)
!1191 = distinct !DIAssignID()
!1192 = distinct !DIAssignID()
!1193 = distinct !DIAssignID()
!1194 = !DILocation(line: 563, column: 5, scope: !1123)
!1195 = !DILocation(line: 564, column: 5, scope: !1123)
!1196 = !DILocation(line: 565, column: 5, scope: !1123)
!1197 = !DILocation(line: 566, column: 5, scope: !1123)
!1198 = !DILocation(line: 567, column: 5, scope: !1123)
!1199 = !DILocation(line: 568, column: 5, scope: !1123)
!1200 = !DILocation(line: 569, column: 5, scope: !1123)
!1201 = !DILocation(line: 570, column: 5, scope: !1123)
!1202 = !DILocation(line: 571, column: 5, scope: !1123)
!1203 = !DILocation(line: 572, column: 5, scope: !1123)
!1204 = !DILocation(line: 593, column: 18, scope: !1123)
!1205 = !DILocation(line: 593, column: 18, scope: !1123, atomGroup: 1, atomRank: 2)
!1206 = !DILocation(line: 594, column: 28, scope: !1123)
!1207 = !DILocation(line: 594, column: 37, scope: !1123)
!1208 = !DILocation(line: 594, column: 15, scope: !1123, atomGroup: 2, atomRank: 2)
!1209 = !DILocation(line: 595, column: 19, scope: !1123)
!1210 = !DILocation(line: 595, column: 19, scope: !1123, atomGroup: 3, atomRank: 2)
!1211 = !DILocation(line: 596, column: 5, scope: !1123)
!1212 = !DILocation(line: 597, column: 5, scope: !1123)
!1213 = !DILocation(line: 597, column: 15, scope: !1123, atomGroup: 4, atomRank: 1)
!1214 = distinct !DIAssignID()
!1215 = !DILocation(line: 598, column: 16, scope: !1123)
!1216 = !DILocation(line: 598, column: 16, scope: !1123, atomGroup: 5, atomRank: 2)
!1217 = !DILocation(line: 599, column: 17, scope: !1123)
!1218 = !DILocation(line: 599, column: 28, scope: !1123)
!1219 = !DILocation(line: 599, column: 12, scope: !1123)
!1220 = !DILocation(line: 599, column: 34, scope: !1123, atomGroup: 6, atomRank: 2)
!1221 = !DILocation(line: 600, column: 23, scope: !1123)
!1222 = !DILocation(line: 600, column: 23, scope: !1123, atomGroup: 7, atomRank: 2)
!1223 = !DILocation(line: 601, column: 14, scope: !1224, atomGroup: 8, atomRank: 2)
!1224 = distinct !DILexicalBlock(scope: !1123, file: !71, line: 601, column: 9)
!1225 = !DILocation(line: 601, column: 14, scope: !1224, atomGroup: 8, atomRank: 1)
!1226 = !DILocation(line: 0, scope: !292, inlinedAt: !1227)
!1227 = distinct !DILocation(line: 604, column: 5, scope: !1123)
!1228 = !DILocation(line: 771, column: 12, scope: !318, inlinedAt: !1227)
!1229 = !DILocation(line: 771, column: 19, scope: !318, inlinedAt: !1227, atomGroup: 2, atomRank: 2)
!1230 = !DILocation(line: 771, column: 19, scope: !318, inlinedAt: !1227, atomGroup: 2, atomRank: 1)
!1231 = !DILocation(line: 772, column: 19, scope: !322, inlinedAt: !1227, atomGroup: 3, atomRank: 1)
!1232 = !DILocation(line: 773, column: 17, scope: !324, inlinedAt: !1227, atomGroup: 4, atomRank: 1)
!1233 = !DILocation(line: 450, column: 30, scope: !1056, inlinedAt: !1234, atomGroup: 1, atomRank: 3)
!1234 = distinct !DILocation(line: 605, column: 5, scope: !1123)
!1235 = !DILocation(line: 450, column: 30, scope: !1056, inlinedAt: !1234, atomGroup: 1, atomRank: 2)
!1236 = !DILocation(line: 0, scope: !1056, inlinedAt: !1234)
!1237 = !DILocation(line: 452, column: 10, scope: !1056, inlinedAt: !1234, atomGroup: 2, atomRank: 1)
!1238 = !DILocation(line: 453, column: 5, scope: !1056, inlinedAt: !1234)
!1239 = !DILocation(line: 453, column: 10, scope: !1056, inlinedAt: !1234, atomGroup: 3, atomRank: 1)
!1240 = !DILocation(line: 454, column: 7, scope: !1056, inlinedAt: !1234, atomGroup: 4, atomRank: 2)
!1241 = !DILocation(line: 455, column: 10, scope: !1056, inlinedAt: !1234, atomGroup: 5, atomRank: 1)
!1242 = !DILocation(line: 456, column: 5, scope: !1056, inlinedAt: !1234)
!1243 = !DILocation(line: 456, column: 10, scope: !1056, inlinedAt: !1234, atomGroup: 6, atomRank: 1)
!1244 = !DILocation(line: 457, column: 7, scope: !1056, inlinedAt: !1234, atomGroup: 7, atomRank: 2)
!1245 = !DILocation(line: 458, column: 10, scope: !1056, inlinedAt: !1234, atomGroup: 8, atomRank: 1)
!1246 = !DILocation(line: 459, column: 5, scope: !1056, inlinedAt: !1234)
!1247 = !DILocation(line: 459, column: 10, scope: !1056, inlinedAt: !1234, atomGroup: 9, atomRank: 1)
!1248 = !DILocation(line: 460, column: 7, scope: !1056, inlinedAt: !1234, atomGroup: 10, atomRank: 2)
!1249 = !DILocation(line: 461, column: 10, scope: !1056, inlinedAt: !1234, atomGroup: 11, atomRank: 1)
!1250 = !DILocation(line: 462, column: 5, scope: !1056, inlinedAt: !1234)
!1251 = !DILocation(line: 462, column: 10, scope: !1056, inlinedAt: !1234, atomGroup: 12, atomRank: 1)
!1252 = !DILocation(line: 463, column: 7, scope: !1056, inlinedAt: !1234, atomGroup: 13, atomRank: 2)
!1253 = !DILocation(line: 464, column: 10, scope: !1056, inlinedAt: !1234, atomGroup: 14, atomRank: 1)
!1254 = !DILocation(line: 465, column: 5, scope: !1056, inlinedAt: !1234)
!1255 = !DILocation(line: 465, column: 10, scope: !1056, inlinedAt: !1234, atomGroup: 15, atomRank: 1)
!1256 = !DILocation(line: 466, column: 7, scope: !1056, inlinedAt: !1234, atomGroup: 16, atomRank: 2)
!1257 = !DILocation(line: 467, column: 10, scope: !1056, inlinedAt: !1234, atomGroup: 17, atomRank: 1)
!1258 = !DILocation(line: 468, column: 5, scope: !1056, inlinedAt: !1234)
!1259 = !DILocation(line: 468, column: 10, scope: !1056, inlinedAt: !1234, atomGroup: 18, atomRank: 1)
!1260 = !DILocation(line: 469, column: 7, scope: !1056, inlinedAt: !1234, atomGroup: 19, atomRank: 2)
!1261 = !DILocation(line: 470, column: 10, scope: !1056, inlinedAt: !1234, atomGroup: 20, atomRank: 1)
!1262 = !DILocation(line: 471, column: 5, scope: !1056, inlinedAt: !1234)
!1263 = !DILocation(line: 471, column: 10, scope: !1056, inlinedAt: !1234, atomGroup: 21, atomRank: 1)
!1264 = !DILocation(line: 472, column: 7, scope: !1056, inlinedAt: !1234, atomGroup: 22, atomRank: 2)
!1265 = !DILocation(line: 473, column: 19, scope: !1056, inlinedAt: !1234)
!1266 = !DILocation(line: 473, column: 25, scope: !1056, inlinedAt: !1234)
!1267 = !DILocation(line: 473, column: 12, scope: !1056, inlinedAt: !1234)
!1268 = !DILocation(line: 473, column: 12, scope: !1056, inlinedAt: !1234, atomGroup: 23, atomRank: 2)
!1269 = !DILocation(line: 473, column: 10, scope: !1056, inlinedAt: !1234, atomGroup: 23, atomRank: 1)
!1270 = !DILocation(line: 474, column: 5, scope: !1056, inlinedAt: !1234)
!1271 = !DILocation(line: 474, column: 10, scope: !1056, inlinedAt: !1234, atomGroup: 24, atomRank: 1)
!1272 = !DILocation(line: 475, column: 7, scope: !1056, inlinedAt: !1234, atomGroup: 25, atomRank: 2)
!1273 = !DILocation(line: 476, column: 10, scope: !1056, inlinedAt: !1234, atomGroup: 26, atomRank: 1)
!1274 = !DILocation(line: 477, column: 5, scope: !1056, inlinedAt: !1234)
!1275 = !DILocation(line: 477, column: 10, scope: !1056, inlinedAt: !1234, atomGroup: 27, atomRank: 1)
!1276 = !DILocation(line: 478, column: 7, scope: !1056, inlinedAt: !1234, atomGroup: 28, atomRank: 2)
!1277 = !DILocation(line: 479, column: 10, scope: !1056, inlinedAt: !1234, atomGroup: 29, atomRank: 1)
!1278 = !DILocation(line: 480, column: 5, scope: !1056, inlinedAt: !1234)
!1279 = !DILocation(line: 480, column: 10, scope: !1056, inlinedAt: !1234, atomGroup: 30, atomRank: 1)
!1280 = !DILocation(line: 481, column: 7, scope: !1056, inlinedAt: !1234, atomGroup: 31, atomRank: 2)
!1281 = !DILocation(line: 482, column: 10, scope: !1056, inlinedAt: !1234, atomGroup: 32, atomRank: 1)
!1282 = !DILocation(line: 483, column: 5, scope: !1056, inlinedAt: !1234)
!1283 = !DILocation(line: 483, column: 10, scope: !1056, inlinedAt: !1234, atomGroup: 33, atomRank: 1)
!1284 = !DILocation(line: 484, column: 7, scope: !1056, inlinedAt: !1234, atomGroup: 34, atomRank: 2)
!1285 = !DILocation(line: 485, column: 10, scope: !1056, inlinedAt: !1234, atomGroup: 35, atomRank: 1)
!1286 = !DILocation(line: 486, column: 5, scope: !1056, inlinedAt: !1234)
!1287 = !DILocation(line: 486, column: 10, scope: !1056, inlinedAt: !1234, atomGroup: 36, atomRank: 1)
!1288 = !DILocation(line: 487, column: 7, scope: !1056, inlinedAt: !1234, atomGroup: 37, atomRank: 2)
!1289 = !DILocation(line: 488, column: 10, scope: !1056, inlinedAt: !1234, atomGroup: 38, atomRank: 1)
!1290 = !DILocation(line: 489, column: 5, scope: !1056, inlinedAt: !1234)
!1291 = !DILocation(line: 489, column: 10, scope: !1056, inlinedAt: !1234, atomGroup: 39, atomRank: 1)
!1292 = !DILocation(line: 490, column: 7, scope: !1056, inlinedAt: !1234, atomGroup: 40, atomRank: 2)
!1293 = !DILocation(line: 491, column: 19, scope: !1056, inlinedAt: !1234)
!1294 = !DILocation(line: 491, column: 5, scope: !1056, inlinedAt: !1234)
!1295 = !DILocation(line: 606, column: 40, scope: !1123)
!1296 = !DILocation(line: 0, scope: !952, inlinedAt: !1297)
!1297 = distinct !DILocation(line: 606, column: 19, scope: !1123)
!1298 = !DILocation(line: 380, column: 10, scope: !952, inlinedAt: !1297, atomGroup: 1, atomRank: 1)
!1299 = !DILocation(line: 381, column: 5, scope: !952, inlinedAt: !1297)
!1300 = !DILocation(line: 381, column: 10, scope: !952, inlinedAt: !1297, atomGroup: 2, atomRank: 1)
!1301 = !DILocation(line: 382, column: 7, scope: !952, inlinedAt: !1297, atomGroup: 3, atomRank: 2)
!1302 = !DILocation(line: 383, column: 10, scope: !952, inlinedAt: !1297, atomGroup: 4, atomRank: 1)
!1303 = !DILocation(line: 384, column: 5, scope: !952, inlinedAt: !1297)
!1304 = !DILocation(line: 384, column: 10, scope: !952, inlinedAt: !1297, atomGroup: 5, atomRank: 1)
!1305 = !DILocation(line: 385, column: 7, scope: !952, inlinedAt: !1297, atomGroup: 6, atomRank: 2)
!1306 = !DILocation(line: 386, column: 10, scope: !952, inlinedAt: !1297, atomGroup: 7, atomRank: 1)
!1307 = !DILocation(line: 387, column: 5, scope: !952, inlinedAt: !1297)
!1308 = !DILocation(line: 387, column: 10, scope: !952, inlinedAt: !1297, atomGroup: 8, atomRank: 1)
!1309 = !DILocation(line: 388, column: 7, scope: !952, inlinedAt: !1297, atomGroup: 9, atomRank: 2)
!1310 = !DILocation(line: 389, column: 10, scope: !952, inlinedAt: !1297, atomGroup: 10, atomRank: 1)
!1311 = !DILocation(line: 390, column: 5, scope: !952, inlinedAt: !1297)
!1312 = !DILocation(line: 390, column: 10, scope: !952, inlinedAt: !1297, atomGroup: 11, atomRank: 1)
!1313 = !DILocation(line: 391, column: 7, scope: !952, inlinedAt: !1297, atomGroup: 12, atomRank: 2)
!1314 = !DILocation(line: 392, column: 10, scope: !952, inlinedAt: !1297, atomGroup: 13, atomRank: 1)
!1315 = !DILocation(line: 393, column: 5, scope: !952, inlinedAt: !1297)
!1316 = !DILocation(line: 393, column: 10, scope: !952, inlinedAt: !1297, atomGroup: 14, atomRank: 1)
!1317 = !DILocation(line: 394, column: 7, scope: !952, inlinedAt: !1297, atomGroup: 15, atomRank: 2)
!1318 = !DILocation(line: 395, column: 10, scope: !952, inlinedAt: !1297, atomGroup: 16, atomRank: 1)
!1319 = !DILocation(line: 396, column: 5, scope: !952, inlinedAt: !1297)
!1320 = !DILocation(line: 396, column: 10, scope: !952, inlinedAt: !1297, atomGroup: 17, atomRank: 1)
!1321 = !DILocation(line: 397, column: 7, scope: !952, inlinedAt: !1297, atomGroup: 18, atomRank: 2)
!1322 = !DILocation(line: 398, column: 19, scope: !952, inlinedAt: !1297)
!1323 = !DILocation(line: 398, column: 25, scope: !952, inlinedAt: !1297)
!1324 = !DILocation(line: 398, column: 12, scope: !952, inlinedAt: !1297)
!1325 = !DILocation(line: 398, column: 12, scope: !952, inlinedAt: !1297, atomGroup: 19, atomRank: 2)
!1326 = !DILocation(line: 398, column: 10, scope: !952, inlinedAt: !1297, atomGroup: 19, atomRank: 1)
!1327 = !DILocation(line: 399, column: 5, scope: !952, inlinedAt: !1297)
!1328 = !DILocation(line: 399, column: 10, scope: !952, inlinedAt: !1297, atomGroup: 20, atomRank: 1)
!1329 = !DILocation(line: 400, column: 7, scope: !952, inlinedAt: !1297, atomGroup: 21, atomRank: 2)
!1330 = !DILocation(line: 401, column: 10, scope: !952, inlinedAt: !1297, atomGroup: 22, atomRank: 1)
!1331 = !DILocation(line: 402, column: 5, scope: !952, inlinedAt: !1297)
!1332 = !DILocation(line: 402, column: 10, scope: !952, inlinedAt: !1297, atomGroup: 23, atomRank: 1)
!1333 = !DILocation(line: 403, column: 7, scope: !952, inlinedAt: !1297, atomGroup: 24, atomRank: 2)
!1334 = !DILocation(line: 404, column: 10, scope: !952, inlinedAt: !1297, atomGroup: 25, atomRank: 1)
!1335 = !DILocation(line: 405, column: 5, scope: !952, inlinedAt: !1297)
!1336 = !DILocation(line: 405, column: 10, scope: !952, inlinedAt: !1297, atomGroup: 26, atomRank: 1)
!1337 = !DILocation(line: 406, column: 7, scope: !952, inlinedAt: !1297, atomGroup: 27, atomRank: 2)
!1338 = !DILocation(line: 407, column: 10, scope: !952, inlinedAt: !1297, atomGroup: 28, atomRank: 1)
!1339 = !DILocation(line: 408, column: 5, scope: !952, inlinedAt: !1297)
!1340 = !DILocation(line: 408, column: 10, scope: !952, inlinedAt: !1297, atomGroup: 29, atomRank: 1)
!1341 = !DILocation(line: 409, column: 7, scope: !952, inlinedAt: !1297, atomGroup: 30, atomRank: 2)
!1342 = !DILocation(line: 410, column: 10, scope: !952, inlinedAt: !1297, atomGroup: 31, atomRank: 1)
!1343 = !DILocation(line: 411, column: 5, scope: !952, inlinedAt: !1297)
!1344 = !DILocation(line: 411, column: 10, scope: !952, inlinedAt: !1297, atomGroup: 32, atomRank: 1)
!1345 = !DILocation(line: 412, column: 7, scope: !952, inlinedAt: !1297, atomGroup: 33, atomRank: 2)
!1346 = !DILocation(line: 413, column: 10, scope: !952, inlinedAt: !1297, atomGroup: 34, atomRank: 1)
!1347 = !DILocation(line: 414, column: 5, scope: !952, inlinedAt: !1297)
!1348 = !DILocation(line: 414, column: 10, scope: !952, inlinedAt: !1297, atomGroup: 35, atomRank: 1)
!1349 = !DILocation(line: 415, column: 7, scope: !952, inlinedAt: !1297, atomGroup: 36, atomRank: 2)
!1350 = !DILocation(line: 416, column: 10, scope: !952, inlinedAt: !1297, atomGroup: 37, atomRank: 1)
!1351 = !DILocation(line: 417, column: 5, scope: !952, inlinedAt: !1297)
!1352 = !DILocation(line: 417, column: 10, scope: !952, inlinedAt: !1297, atomGroup: 38, atomRank: 1)
!1353 = !DILocation(line: 418, column: 7, scope: !952, inlinedAt: !1297, atomGroup: 39, atomRank: 2)
!1354 = !DILocation(line: 419, column: 19, scope: !952, inlinedAt: !1297)
!1355 = !DILocation(line: 419, column: 25, scope: !952, inlinedAt: !1297)
!1356 = !DILocation(line: 419, column: 12, scope: !952, inlinedAt: !1297)
!1357 = !DILocation(line: 419, column: 12, scope: !952, inlinedAt: !1297, atomGroup: 40, atomRank: 3)
!1358 = !DILocation(line: 419, column: 10, scope: !952, inlinedAt: !1297, atomGroup: 40, atomRank: 1)
!1359 = !DILocation(line: 420, column: 5, scope: !952, inlinedAt: !1297)
!1360 = !DILocation(line: 420, column: 10, scope: !952, inlinedAt: !1297, atomGroup: 41, atomRank: 1)
!1361 = !DILocation(line: 421, column: 7, scope: !952, inlinedAt: !1297, atomGroup: 42, atomRank: 2)
!1362 = !DILocation(line: 606, column: 5, scope: !1123)
!1363 = !DILocation(line: 607, column: 19, scope: !1167, atomGroup: 210, atomRank: 1)
!1364 = !DILocation(line: 607, column: 5, scope: !1123, atomGroup: 211, atomRank: 1)
!1365 = !DILocation(line: 608, column: 22, scope: !1166)
!1366 = !DILocation(line: 608, column: 22, scope: !1166, atomGroup: 13, atomRank: 2)
!1367 = !DILocation(line: 609, column: 51, scope: !1166)
!1368 = !DILocation(line: 609, column: 51, scope: !1166, atomGroup: 14, atomRank: 2)
!1369 = !DILocation(line: 610, column: 26, scope: !1166)
!1370 = !DILocation(line: 610, column: 16, scope: !1166, atomGroup: 15, atomRank: 2)
!1371 = !DILocation(line: 611, column: 22, scope: !1166, atomGroup: 16, atomRank: 2)
!1372 = !DILocation(line: 612, column: 22, scope: !1166)
!1373 = !DILocation(line: 612, column: 22, scope: !1166, atomGroup: 17, atomRank: 2)
!1374 = !DILocation(line: 615, column: 29, scope: !1166)
!1375 = !DILocation(line: 0, scope: !292, inlinedAt: !1376)
!1376 = distinct !DILocation(line: 615, column: 9, scope: !1166)
!1377 = !DILocation(line: 769, column: 39, scope: !292, inlinedAt: !1376, atomGroup: 1, atomRank: 2)
!1378 = !DILocation(line: 771, column: 12, scope: !318, inlinedAt: !1376)
!1379 = !DILocation(line: 771, column: 19, scope: !318, inlinedAt: !1376, atomGroup: 2, atomRank: 2)
!1380 = !DILocation(line: 771, column: 19, scope: !318, inlinedAt: !1376, atomGroup: 2, atomRank: 1)
!1381 = !DILocation(line: 772, column: 19, scope: !322, inlinedAt: !1376, atomGroup: 3, atomRank: 1)
!1382 = !DILocation(line: 773, column: 17, scope: !324, inlinedAt: !1376, atomGroup: 4, atomRank: 2)
!1383 = !DILocation(line: 773, column: 17, scope: !324, inlinedAt: !1376, atomGroup: 4, atomRank: 1)
!1384 = !DILocation(line: 774, column: 13, scope: !327, inlinedAt: !1376)
!1385 = !DILocation(line: 775, column: 9, scope: !327, inlinedAt: !1376)
!1386 = !DILocation(line: 616, column: 14, scope: !1166)
!1387 = !DILocation(line: 616, column: 20, scope: !1166, atomGroup: 20, atomRank: 1)
!1388 = !DILocation(line: 617, column: 14, scope: !1166)
!1389 = !DILocation(line: 617, column: 20, scope: !1166, atomGroup: 21, atomRank: 1)
!1390 = !DILocation(line: 618, column: 19, scope: !1166)
!1391 = !DILocation(line: 618, column: 11, scope: !1166, atomGroup: 22, atomRank: 2)
!1392 = !DILocation(line: 619, column: 19, scope: !1166)
!1393 = !DILocation(line: 619, column: 11, scope: !1166, atomGroup: 23, atomRank: 2)
!1394 = !DILocation(line: 0, scope: !292, inlinedAt: !1395)
!1395 = distinct !DILocation(line: 620, column: 9, scope: !1166)
!1396 = !DILocation(line: 769, column: 39, scope: !292, inlinedAt: !1395, atomGroup: 1, atomRank: 2)
!1397 = !DILocation(line: 771, column: 12, scope: !318, inlinedAt: !1395)
!1398 = !DILocation(line: 771, column: 19, scope: !318, inlinedAt: !1395, atomGroup: 2, atomRank: 2)
!1399 = !DILocation(line: 771, column: 19, scope: !318, inlinedAt: !1395, atomGroup: 2, atomRank: 1)
!1400 = !DILocation(line: 772, column: 19, scope: !322, inlinedAt: !1395, atomGroup: 3, atomRank: 1)
!1401 = !DILocation(line: 773, column: 17, scope: !324, inlinedAt: !1395, atomGroup: 4, atomRank: 1)
!1402 = !DILocation(line: 774, column: 13, scope: !327, inlinedAt: !1395)
!1403 = !DILocation(line: 775, column: 9, scope: !327, inlinedAt: !1395)
!1404 = !DILocation(line: 621, column: 23, scope: !1166, atomGroup: 24, atomRank: 1)
!1405 = !DILocation(line: 622, column: 23, scope: !1166, atomGroup: 25, atomRank: 1)
!1406 = !DILocation(line: 623, column: 15, scope: !1166, atomGroup: 26, atomRank: 3)
!1407 = !DILocation(line: 623, column: 15, scope: !1166, atomGroup: 26, atomRank: 2)
!1408 = !DILocation(line: 624, column: 16, scope: !1166, atomGroup: 27, atomRank: 1)
!1409 = !DILocation(line: 625, column: 9, scope: !1166)
!1410 = !DILocation(line: 625, column: 16, scope: !1166, atomGroup: 28, atomRank: 1)
!1411 = !DILocation(line: 626, column: 13, scope: !1166, atomGroup: 29, atomRank: 2)
!1412 = !DILocation(line: 627, column: 16, scope: !1166, atomGroup: 30, atomRank: 1)
!1413 = !DILocation(line: 628, column: 9, scope: !1166)
!1414 = !DILocation(line: 628, column: 16, scope: !1166, atomGroup: 31, atomRank: 1)
!1415 = !DILocation(line: 629, column: 13, scope: !1166, atomGroup: 32, atomRank: 2)
!1416 = !DILocation(line: 630, column: 16, scope: !1166, atomGroup: 33, atomRank: 1)
!1417 = !DILocation(line: 631, column: 9, scope: !1166)
!1418 = !DILocation(line: 631, column: 16, scope: !1166, atomGroup: 34, atomRank: 1)
!1419 = !DILocation(line: 632, column: 13, scope: !1166, atomGroup: 35, atomRank: 2)
!1420 = !DILocation(line: 633, column: 16, scope: !1166, atomGroup: 36, atomRank: 1)
!1421 = !DILocation(line: 634, column: 9, scope: !1166)
!1422 = !DILocation(line: 634, column: 16, scope: !1166, atomGroup: 37, atomRank: 1)
!1423 = !DILocation(line: 635, column: 13, scope: !1166, atomGroup: 38, atomRank: 2)
!1424 = !DILocation(line: 636, column: 16, scope: !1166, atomGroup: 39, atomRank: 1)
!1425 = !DILocation(line: 637, column: 9, scope: !1166)
!1426 = !DILocation(line: 637, column: 16, scope: !1166, atomGroup: 40, atomRank: 1)
!1427 = !DILocation(line: 638, column: 13, scope: !1166, atomGroup: 41, atomRank: 2)
!1428 = !DILocation(line: 639, column: 30, scope: !1165)
!1429 = !DILocation(line: 639, column: 23, scope: !1165, atomGroup: 208, atomRank: 1)
!1430 = !DILocation(line: 639, column: 9, scope: !1166, atomGroup: 209, atomRank: 1)
!1431 = !DILocation(line: 642, column: 13, scope: !1164, atomGroup: 207, atomRank: 1)
!1432 = !DILocation(line: 643, column: 49, scope: !1162)
!1433 = !DILocation(line: 643, column: 43, scope: !1162, atomGroup: 50, atomRank: 2)
!1434 = !DILocation(line: 0, scope: !1162)
!1435 = !DILocation(line: 645, column: 32, scope: !1162)
!1436 = !DILocation(line: 645, column: 38, scope: !1162)
!1437 = !DILocation(line: 645, column: 44, scope: !1162)
!1438 = !DILocation(line: 645, column: 17, scope: !1162)
!1439 = !DILocation(line: 646, column: 17, scope: !1162)
!1440 = !DILocation(line: 647, column: 32, scope: !1162)
!1441 = !DILocation(line: 647, column: 48, scope: !1162)
!1442 = !DILocation(line: 647, column: 17, scope: !1162)
!1443 = !DILocation(line: 648, column: 33, scope: !1162)
!1444 = !DILocation(line: 648, column: 17, scope: !1162)
!1445 = !DILocation(line: 649, column: 17, scope: !1162)
!1446 = !DILocation(line: 650, column: 17, scope: !1162)
!1447 = !DILocation(line: 651, column: 24, scope: !1162, atomGroup: 51, atomRank: 1)
!1448 = distinct !DIAssignID()
!1449 = !DILocation(line: 652, column: 37, scope: !1162)
!1450 = !DILocation(line: 652, column: 45, scope: !1162)
!1451 = !DILocation(line: 652, column: 53, scope: !1162)
!1452 = !DILocation(line: 652, column: 66, scope: !1162)
!1453 = !DILocation(line: 652, column: 52, scope: !1162)
!1454 = !DILocation(line: 652, column: 17, scope: !1162)
!1455 = !DILocation(line: 653, column: 27, scope: !1162)
!1456 = !DILocation(line: 653, column: 42, scope: !1162, atomGroup: 52, atomRank: 2)
!1457 = !DILocation(line: 653, column: 25, scope: !1162, atomGroup: 52, atomRank: 1)
!1458 = distinct !DIAssignID()
!1459 = !DILocation(line: 654, column: 28, scope: !1162)
!1460 = !DILocation(line: 654, column: 43, scope: !1162)
!1461 = !DILocation(line: 654, column: 25, scope: !1162, atomGroup: 53, atomRank: 1)
!1462 = distinct !DIAssignID()
!1463 = !DILocation(line: 655, column: 27, scope: !1162)
!1464 = !DILocation(line: 655, column: 42, scope: !1162, atomGroup: 54, atomRank: 2)
!1465 = !DILocation(line: 655, column: 25, scope: !1162, atomGroup: 54, atomRank: 1)
!1466 = distinct !DIAssignID()
!1467 = !DILocation(line: 656, column: 28, scope: !1162)
!1468 = !DILocation(line: 656, column: 43, scope: !1162)
!1469 = !DILocation(line: 656, column: 25, scope: !1162, atomGroup: 55, atomRank: 1)
!1470 = distinct !DIAssignID()
!1471 = !DILocation(line: 657, column: 60, scope: !1162)
!1472 = !DILocation(line: 657, column: 44, scope: !1162)
!1473 = !DILocation(line: 657, column: 69, scope: !1162)
!1474 = !DILocation(line: 657, column: 82, scope: !1162)
!1475 = !DILocation(line: 657, column: 66, scope: !1162)
!1476 = !DILocation(line: 657, column: 92, scope: !1162)
!1477 = !DILocation(line: 657, column: 105, scope: !1162)
!1478 = !DILocation(line: 657, column: 89, scope: !1162)
!1479 = !DILocation(line: 658, column: 37, scope: !1162)
!1480 = !DILocation(line: 658, column: 32, scope: !1162)
!1481 = !DILocation(line: 658, column: 71, scope: !1162)
!1482 = !DILocation(line: 657, column: 112, scope: !1162, atomGroup: 56, atomRank: 2)
!1483 = !DILocation(line: 657, column: 17, scope: !1162)
!1484 = !DILocation(line: 657, column: 29, scope: !1162, atomGroup: 56, atomRank: 1)
!1485 = !DILocation(line: 659, column: 21, scope: !1172, atomGroup: 57, atomRank: 1)
!1486 = !DILocation(line: 660, column: 55, scope: !1171)
!1487 = !DILocation(line: 660, column: 21, scope: !1171)
!1488 = !DILocation(line: 661, column: 31, scope: !1171)
!1489 = !DILocation(line: 661, column: 31, scope: !1171, atomGroup: 58, atomRank: 2)
!1490 = !DILocation(line: 661, column: 31, scope: !1171, atomGroup: 58, atomRank: 1)
!1491 = !DILocation(line: 662, column: 21, scope: !1171)
!1492 = !DILocation(line: 662, column: 31, scope: !1171)
!1493 = !DILocation(line: 662, column: 31, scope: !1171, atomGroup: 59, atomRank: 2)
!1494 = !DILocation(line: 662, column: 31, scope: !1171, atomGroup: 59, atomRank: 1)
!1495 = !DILocation(line: 663, column: 25, scope: !1170)
!1496 = !DILocation(line: 663, column: 36, scope: !1170)
!1497 = !DILocation(line: 663, column: 42, scope: !1170, atomGroup: 60, atomRank: 2)
!1498 = !DILocation(line: 663, column: 42, scope: !1170, atomGroup: 60, atomRank: 1)
!1499 = !DILocation(line: 664, column: 25, scope: !1169)
!1500 = !DILocation(line: 664, column: 33, scope: !1169, atomGroup: 61, atomRank: 1)
!1501 = distinct !DIAssignID()
!1502 = !DILocation(line: 665, column: 25, scope: !1169)
!1503 = !DILocation(line: 665, column: 33, scope: !1169, atomGroup: 62, atomRank: 1)
!1504 = distinct !DIAssignID()
!1505 = !DILocation(line: 666, column: 25, scope: !1169)
!1506 = !DILocation(line: 666, column: 33, scope: !1169, atomGroup: 63, atomRank: 1)
!1507 = distinct !DIAssignID()
!1508 = !DILocation(line: 667, column: 25, scope: !1169)
!1509 = !DILocation(line: 671, column: 42, scope: !1169)
!1510 = !DILocation(line: 671, column: 31, scope: !1169, atomGroup: 64, atomRank: 2)
!1511 = !DILocation(line: 672, column: 51, scope: !1169)
!1512 = !DILocation(line: 672, column: 58, scope: !1169)
!1513 = !DILocation(line: 672, column: 45, scope: !1169, atomGroup: 65, atomRank: 2)
!1514 = !DILocation(line: 673, column: 33, scope: !1515, atomGroup: 66, atomRank: 2)
!1515 = distinct !DILexicalBlock(scope: !1169, file: !71, line: 673, column: 29)
!1516 = !DILocation(line: 673, column: 33, scope: !1515, atomGroup: 66, atomRank: 1)
!1517 = !DILocation(line: 676, column: 25, scope: !1169)
!1518 = !DILocation(line: 677, column: 119, scope: !1169)
!1519 = !DILocation(line: 677, column: 25, scope: !1169)
!1520 = !DILocation(line: 678, column: 25, scope: !1169)
!1521 = !DILocation(line: 679, column: 25, scope: !1169)
!1522 = !DILocation(line: 680, column: 25, scope: !1169)
!1523 = !DILocation(line: 681, column: 44, scope: !1169)
!1524 = !DILocation(line: 681, column: 39, scope: !1169)
!1525 = !DILocation(line: 681, column: 60, scope: !1169)
!1526 = !DILocation(line: 681, column: 55, scope: !1169)
!1527 = !DILocation(line: 681, column: 68, scope: !1169)
!1528 = !DILocation(line: 681, column: 52, scope: !1169)
!1529 = !DILocation(line: 681, column: 82, scope: !1169)
!1530 = !DILocation(line: 681, column: 77, scope: !1169)
!1531 = !DILocation(line: 681, column: 90, scope: !1169)
!1532 = !DILocation(line: 681, column: 74, scope: !1169)
!1533 = !DILocation(line: 682, column: 45, scope: !1169)
!1534 = !DILocation(line: 682, column: 40, scope: !1169)
!1535 = !DILocation(line: 682, column: 53, scope: !1169)
!1536 = !DILocation(line: 681, column: 97, scope: !1169)
!1537 = !DILocation(line: 682, column: 68, scope: !1169)
!1538 = !DILocation(line: 682, column: 63, scope: !1169)
!1539 = !DILocation(line: 682, column: 102, scope: !1169)
!1540 = !DILocation(line: 682, column: 60, scope: !1169, atomGroup: 68, atomRank: 2)
!1541 = !DILocation(line: 681, column: 25, scope: !1169)
!1542 = !DILocation(line: 681, column: 37, scope: !1169, atomGroup: 68, atomRank: 1)
!1543 = !DILocation(line: 683, column: 33, scope: !1544, atomGroup: 69, atomRank: 2)
!1544 = distinct !DILexicalBlock(scope: !1169, file: !71, line: 683, column: 29)
!1545 = !DILocation(line: 683, column: 33, scope: !1544, atomGroup: 69, atomRank: 1)
!1546 = !DILocation(line: 684, column: 29, scope: !1547)
!1547 = distinct !DILexicalBlock(scope: !1544, file: !71, line: 683, column: 41)
!1548 = !DILocation(line: 685, column: 29, scope: !1547)
!1549 = !DILocation(line: 686, column: 29, scope: !1547)
!1550 = !DILocation(line: 687, column: 29, scope: !1547)
!1551 = !DILocation(line: 688, column: 48, scope: !1547)
!1552 = !DILocation(line: 688, column: 43, scope: !1547)
!1553 = !DILocation(line: 688, column: 64, scope: !1547)
!1554 = !DILocation(line: 688, column: 59, scope: !1547)
!1555 = !DILocation(line: 688, column: 72, scope: !1547)
!1556 = !DILocation(line: 688, column: 56, scope: !1547)
!1557 = !DILocation(line: 688, column: 86, scope: !1547)
!1558 = !DILocation(line: 688, column: 81, scope: !1547)
!1559 = !DILocation(line: 688, column: 94, scope: !1547)
!1560 = !DILocation(line: 688, column: 78, scope: !1547)
!1561 = !DILocation(line: 689, column: 49, scope: !1547)
!1562 = !DILocation(line: 689, column: 44, scope: !1547)
!1563 = !DILocation(line: 689, column: 57, scope: !1547)
!1564 = !DILocation(line: 688, column: 101, scope: !1547)
!1565 = !DILocation(line: 689, column: 72, scope: !1547)
!1566 = !DILocation(line: 689, column: 67, scope: !1547)
!1567 = !DILocation(line: 689, column: 106, scope: !1547)
!1568 = !DILocation(line: 689, column: 64, scope: !1547, atomGroup: 70, atomRank: 2)
!1569 = !DILocation(line: 688, column: 41, scope: !1547, atomGroup: 70, atomRank: 1)
!1570 = !DILocation(line: 690, column: 25, scope: !1547)
!1571 = !DILocation(line: 691, column: 21, scope: !1170)
!1572 = !DILocation(line: 691, column: 21, scope: !1169)
!1573 = !DILocation(line: 692, column: 44, scope: !1574)
!1574 = distinct !DILexicalBlock(scope: !1170, file: !71, line: 691, column: 28)
!1575 = !DILocation(line: 692, column: 39, scope: !1574)
!1576 = !DILocation(line: 692, column: 78, scope: !1574, atomGroup: 71, atomRank: 2)
!1577 = !DILocation(line: 692, column: 25, scope: !1574)
!1578 = !DILocation(line: 692, column: 37, scope: !1574, atomGroup: 71, atomRank: 1)
!1579 = !DILocalVariable(name: "pos", arg: 1, scope: !1580, file: !71, line: 537, type: !1583)
!1580 = distinct !DISubprogram(name: "EftBurst_IsVisible", scope: !71, file: !71, line: 537, type: !1581, scopeLine: 537, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1584, keyInstructions: true)
!1581 = !DISubroutineType(types: !1582)
!1582 = !{!19, !1583}
!1583 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!1584 = !{!1579, !1585}
!1585 = !DILocalVariable(name: "p", scope: !1580, file: !71, line: 538, type: !1586)
!1586 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 32)
!1587 = !DILocation(line: 0, scope: !1580, inlinedAt: !1588)
!1588 = distinct !DILocation(line: 695, column: 24, scope: !1162)
!1589 = !DILocation(line: 538, column: 30, scope: !1580, inlinedAt: !1588, atomGroup: 1, atomRank: 2)
!1590 = !DILocation(line: 540, column: 9, scope: !1591, inlinedAt: !1588)
!1591 = distinct !DILexicalBlock(scope: !1580, file: !71, line: 540, column: 9)
!1592 = !DILocation(line: 540, column: 14, scope: !1591, inlinedAt: !1588, atomGroup: 2, atomRank: 2)
!1593 = !DILocation(line: 540, column: 14, scope: !1591, inlinedAt: !1588, atomGroup: 2, atomRank: 1)
!1594 = !DILocation(line: 543, column: 9, scope: !1595, inlinedAt: !1588)
!1595 = distinct !DILexicalBlock(scope: !1580, file: !71, line: 543, column: 9)
!1596 = !DILocation(line: 543, column: 14, scope: !1595, inlinedAt: !1588, atomGroup: 4, atomRank: 1)
!1597 = !DILocation(line: 549, column: 9, scope: !1598, inlinedAt: !1588)
!1598 = distinct !DILexicalBlock(scope: !1580, file: !71, line: 549, column: 9)
!1599 = !DILocation(line: 549, column: 14, scope: !1598, inlinedAt: !1588, atomGroup: 8, atomRank: 2)
!1600 = !DILocation(line: 549, column: 14, scope: !1598, inlinedAt: !1588, atomGroup: 8, atomRank: 1)
!1601 = !DILocation(line: 552, column: 14, scope: !1602, inlinedAt: !1588, atomGroup: 10, atomRank: 2)
!1602 = distinct !DILexicalBlock(scope: !1580, file: !71, line: 552, column: 9)
!1603 = !DILocation(line: 695, column: 21, scope: !1162, atomGroup: 72, atomRank: 2)
!1604 = !DILocation(line: 642, column: 33, scope: !1163, atomGroup: 73, atomRank: 2)
!1605 = !DILocation(line: 642, column: 27, scope: !1163, atomGroup: 48, atomRank: 1)
!1606 = !DILocation(line: 642, column: 13, scope: !1164, atomGroup: 49, atomRank: 1)
!1607 = distinct !{!1607, !1608, !1609}
!1608 = !DILocation(line: 642, column: 13, scope: !1164)
!1609 = !DILocation(line: 696, column: 13, scope: !1164)
!1610 = !DILocation(line: 697, column: 21, scope: !1611, atomGroup: 75, atomRank: 2)
!1611 = distinct !DILexicalBlock(scope: !1164, file: !71, line: 697, column: 17)
!1612 = !DILocation(line: 697, column: 21, scope: !1611, atomGroup: 75, atomRank: 1)
!1613 = !DILocation(line: 698, column: 24, scope: !1614, atomGroup: 76, atomRank: 1)
!1614 = distinct !DILexicalBlock(scope: !1611, file: !71, line: 697, column: 27)
!1615 = !DILocation(line: 699, column: 17, scope: !1614)
!1616 = !DILocation(line: 699, column: 24, scope: !1614, atomGroup: 77, atomRank: 1)
!1617 = !DILocation(line: 700, column: 21, scope: !1614, atomGroup: 78, atomRank: 2)
!1618 = !DILocation(line: 701, column: 31, scope: !1614)
!1619 = !DILocation(line: 701, column: 36, scope: !1614, atomGroup: 79, atomRank: 2)
!1620 = !DILocation(line: 701, column: 24, scope: !1614, atomGroup: 79, atomRank: 1)
!1621 = !DILocation(line: 702, column: 17, scope: !1614)
!1622 = !DILocation(line: 702, column: 24, scope: !1614, atomGroup: 80, atomRank: 1)
!1623 = !DILocation(line: 703, column: 21, scope: !1614, atomGroup: 81, atomRank: 2)
!1624 = !DILocation(line: 704, column: 24, scope: !1614, atomGroup: 82, atomRank: 1)
!1625 = !DILocation(line: 705, column: 17, scope: !1614)
!1626 = !DILocation(line: 705, column: 24, scope: !1614, atomGroup: 83, atomRank: 1)
!1627 = !DILocation(line: 706, column: 21, scope: !1614, atomGroup: 84, atomRank: 2)
!1628 = !DILocation(line: 707, column: 24, scope: !1614, atomGroup: 85, atomRank: 1)
!1629 = !DILocation(line: 708, column: 17, scope: !1614)
!1630 = !DILocation(line: 708, column: 24, scope: !1614, atomGroup: 86, atomRank: 1)
!1631 = !DILocation(line: 709, column: 21, scope: !1614, atomGroup: 87, atomRank: 2)
!1632 = !DILocation(line: 710, column: 26, scope: !1614, atomGroup: 88, atomRank: 2)
!1633 = !DILocation(line: 710, column: 24, scope: !1614, atomGroup: 88, atomRank: 1)
!1634 = !DILocation(line: 711, column: 31, scope: !1614)
!1635 = !DILocation(line: 711, column: 17, scope: !1614)
!1636 = !DILocation(line: 711, column: 24, scope: !1614, atomGroup: 89, atomRank: 1)
!1637 = !DILocation(line: 712, column: 21, scope: !1614, atomGroup: 90, atomRank: 2)
!1638 = !DILocation(line: 713, column: 31, scope: !1614)
!1639 = !DILocation(line: 713, column: 26, scope: !1614)
!1640 = !DILocation(line: 713, column: 49, scope: !1614)
!1641 = !DILocation(line: 713, column: 44, scope: !1614)
!1642 = !DILocation(line: 713, column: 59, scope: !1614)
!1643 = !DILocation(line: 713, column: 41, scope: !1614)
!1644 = !DILocation(line: 713, column: 74, scope: !1614)
!1645 = !DILocation(line: 713, column: 69, scope: !1614)
!1646 = !DILocation(line: 713, column: 84, scope: !1614)
!1647 = !DILocation(line: 713, column: 66, scope: !1614, atomGroup: 91, atomRank: 2)
!1648 = !DILocation(line: 713, column: 24, scope: !1614, atomGroup: 91, atomRank: 1)
!1649 = !DILocation(line: 714, column: 26, scope: !1614, atomGroup: 92, atomRank: 2)
!1650 = !DILocation(line: 714, column: 17, scope: !1614)
!1651 = !DILocation(line: 714, column: 24, scope: !1614, atomGroup: 92, atomRank: 1)
!1652 = !DILocation(line: 715, column: 21, scope: !1614, atomGroup: 93, atomRank: 2)
!1653 = !DILocation(line: 716, column: 31, scope: !1614)
!1654 = !DILocation(line: 716, column: 24, scope: !1614, atomGroup: 94, atomRank: 1)
!1655 = !DILocation(line: 717, column: 31, scope: !1614)
!1656 = !DILocation(line: 717, column: 26, scope: !1614)
!1657 = !DILocation(line: 717, column: 49, scope: !1614)
!1658 = !DILocation(line: 717, column: 44, scope: !1614)
!1659 = !DILocation(line: 717, column: 59, scope: !1614)
!1660 = !DILocation(line: 717, column: 41, scope: !1614)
!1661 = !DILocation(line: 717, column: 74, scope: !1614)
!1662 = !DILocation(line: 717, column: 69, scope: !1614)
!1663 = !DILocation(line: 717, column: 84, scope: !1614)
!1664 = !DILocation(line: 717, column: 66, scope: !1614, atomGroup: 95, atomRank: 2)
!1665 = !DILocation(line: 717, column: 17, scope: !1614)
!1666 = !DILocation(line: 717, column: 24, scope: !1614, atomGroup: 95, atomRank: 1)
!1667 = !DILocation(line: 718, column: 21, scope: !1614, atomGroup: 96, atomRank: 2)
!1668 = !DILocation(line: 719, column: 26, scope: !1614, atomGroup: 97, atomRank: 2)
!1669 = !DILocation(line: 719, column: 24, scope: !1614, atomGroup: 97, atomRank: 1)
!1670 = !DILocation(line: 720, column: 31, scope: !1614)
!1671 = !DILocation(line: 720, column: 17, scope: !1614)
!1672 = !DILocation(line: 720, column: 24, scope: !1614, atomGroup: 98, atomRank: 1)
!1673 = !DILocation(line: 721, column: 21, scope: !1614, atomGroup: 99, atomRank: 2)
!1674 = !DILocation(line: 722, column: 31, scope: !1614)
!1675 = !DILocation(line: 722, column: 26, scope: !1614)
!1676 = !DILocation(line: 722, column: 49, scope: !1614)
!1677 = !DILocation(line: 722, column: 44, scope: !1614)
!1678 = !DILocation(line: 722, column: 59, scope: !1614)
!1679 = !DILocation(line: 722, column: 41, scope: !1614)
!1680 = !DILocation(line: 722, column: 74, scope: !1614)
!1681 = !DILocation(line: 722, column: 69, scope: !1614)
!1682 = !DILocation(line: 722, column: 84, scope: !1614)
!1683 = !DILocation(line: 722, column: 66, scope: !1614, atomGroup: 100, atomRank: 2)
!1684 = !DILocation(line: 722, column: 24, scope: !1614, atomGroup: 100, atomRank: 1)
!1685 = !DILocation(line: 723, column: 17, scope: !1614)
!1686 = !DILocation(line: 723, column: 24, scope: !1614, atomGroup: 101, atomRank: 1)
!1687 = !DILocation(line: 724, column: 21, scope: !1614, atomGroup: 102, atomRank: 2)
!1688 = !DILocation(line: 725, column: 21, scope: !1689, atomGroup: 103, atomRank: 1)
!1689 = distinct !DILexicalBlock(scope: !1614, file: !71, line: 725, column: 21)
!1690 = !DILocation(line: 726, column: 28, scope: !1691, atomGroup: 104, atomRank: 1)
!1691 = distinct !DILexicalBlock(scope: !1689, file: !71, line: 725, column: 26)
!1692 = !DILocation(line: 727, column: 21, scope: !1691)
!1693 = !DILocation(line: 727, column: 28, scope: !1691, atomGroup: 105, atomRank: 1)
!1694 = !DILocation(line: 728, column: 25, scope: !1691, atomGroup: 106, atomRank: 2)
!1695 = !DILocation(line: 729, column: 38, scope: !1691)
!1696 = !DILocation(line: 729, column: 65, scope: !1691)
!1697 = !DILocation(line: 729, column: 47, scope: !1691)
!1698 = !DILocation(line: 729, column: 71, scope: !1691)
!1699 = !DILocation(line: 729, column: 98, scope: !1691)
!1700 = !DILocation(line: 729, column: 80, scope: !1691)
!1701 = !DILocation(line: 729, column: 104, scope: !1691)
!1702 = !DILocation(line: 729, column: 43, scope: !1691, atomGroup: 107, atomRank: 2)
!1703 = !DILocation(line: 729, column: 28, scope: !1691, atomGroup: 107, atomRank: 1)
!1704 = !DILocation(line: 730, column: 21, scope: !1691)
!1705 = !DILocation(line: 730, column: 28, scope: !1691, atomGroup: 108, atomRank: 1)
!1706 = !DILocation(line: 731, column: 25, scope: !1691, atomGroup: 109, atomRank: 2)
!1707 = !DILocation(line: 732, column: 28, scope: !1691, atomGroup: 110, atomRank: 1)
!1708 = !DILocation(line: 733, column: 21, scope: !1691)
!1709 = !DILocation(line: 733, column: 28, scope: !1691, atomGroup: 111, atomRank: 1)
!1710 = !DILocation(line: 734, column: 25, scope: !1691, atomGroup: 112, atomRank: 2)
!1711 = !DILocation(line: 735, column: 28, scope: !1691, atomGroup: 113, atomRank: 1)
!1712 = !DILocation(line: 736, column: 21, scope: !1691)
!1713 = !DILocation(line: 736, column: 28, scope: !1691, atomGroup: 114, atomRank: 1)
!1714 = !DILocation(line: 737, column: 25, scope: !1691, atomGroup: 115, atomRank: 2)
!1715 = !DILocation(line: 738, column: 30, scope: !1691, atomGroup: 116, atomRank: 2)
!1716 = !DILocation(line: 738, column: 28, scope: !1691, atomGroup: 116, atomRank: 1)
!1717 = !DILocation(line: 739, column: 35, scope: !1691)
!1718 = !DILocation(line: 739, column: 21, scope: !1691)
!1719 = !DILocation(line: 739, column: 28, scope: !1691, atomGroup: 117, atomRank: 1)
!1720 = !DILocation(line: 740, column: 25, scope: !1691, atomGroup: 118, atomRank: 2)
!1721 = !DILocation(line: 741, column: 35, scope: !1691)
!1722 = !DILocation(line: 741, column: 30, scope: !1691)
!1723 = !DILocation(line: 741, column: 53, scope: !1691)
!1724 = !DILocation(line: 741, column: 48, scope: !1691)
!1725 = !DILocation(line: 741, column: 63, scope: !1691)
!1726 = !DILocation(line: 741, column: 45, scope: !1691)
!1727 = !DILocation(line: 741, column: 78, scope: !1691)
!1728 = !DILocation(line: 741, column: 73, scope: !1691)
!1729 = !DILocation(line: 741, column: 88, scope: !1691)
!1730 = !DILocation(line: 741, column: 70, scope: !1691, atomGroup: 119, atomRank: 2)
!1731 = !DILocation(line: 741, column: 28, scope: !1691, atomGroup: 119, atomRank: 1)
!1732 = !DILocation(line: 742, column: 30, scope: !1691, atomGroup: 120, atomRank: 2)
!1733 = !DILocation(line: 742, column: 21, scope: !1691)
!1734 = !DILocation(line: 742, column: 28, scope: !1691, atomGroup: 120, atomRank: 1)
!1735 = !DILocation(line: 743, column: 25, scope: !1691, atomGroup: 121, atomRank: 2)
!1736 = !DILocation(line: 744, column: 35, scope: !1691)
!1737 = !DILocation(line: 744, column: 28, scope: !1691, atomGroup: 122, atomRank: 1)
!1738 = !DILocation(line: 745, column: 35, scope: !1691)
!1739 = !DILocation(line: 745, column: 30, scope: !1691)
!1740 = !DILocation(line: 745, column: 53, scope: !1691)
!1741 = !DILocation(line: 745, column: 48, scope: !1691)
!1742 = !DILocation(line: 745, column: 63, scope: !1691)
!1743 = !DILocation(line: 745, column: 45, scope: !1691)
!1744 = !DILocation(line: 745, column: 78, scope: !1691)
!1745 = !DILocation(line: 745, column: 73, scope: !1691)
!1746 = !DILocation(line: 745, column: 88, scope: !1691)
!1747 = !DILocation(line: 745, column: 70, scope: !1691, atomGroup: 123, atomRank: 2)
!1748 = !DILocation(line: 745, column: 21, scope: !1691)
!1749 = !DILocation(line: 745, column: 28, scope: !1691, atomGroup: 123, atomRank: 1)
!1750 = !DILocation(line: 746, column: 25, scope: !1691, atomGroup: 124, atomRank: 2)
!1751 = !DILocation(line: 747, column: 30, scope: !1691, atomGroup: 125, atomRank: 2)
!1752 = !DILocation(line: 747, column: 28, scope: !1691, atomGroup: 125, atomRank: 1)
!1753 = !DILocation(line: 748, column: 35, scope: !1691)
!1754 = !DILocation(line: 748, column: 21, scope: !1691)
!1755 = !DILocation(line: 748, column: 28, scope: !1691, atomGroup: 126, atomRank: 1)
!1756 = !DILocation(line: 749, column: 25, scope: !1691, atomGroup: 127, atomRank: 2)
!1757 = !DILocation(line: 750, column: 35, scope: !1691)
!1758 = !DILocation(line: 750, column: 30, scope: !1691)
!1759 = !DILocation(line: 750, column: 53, scope: !1691)
!1760 = !DILocation(line: 750, column: 48, scope: !1691)
!1761 = !DILocation(line: 750, column: 63, scope: !1691)
!1762 = !DILocation(line: 750, column: 45, scope: !1691)
!1763 = !DILocation(line: 750, column: 78, scope: !1691)
!1764 = !DILocation(line: 750, column: 73, scope: !1691)
!1765 = !DILocation(line: 750, column: 88, scope: !1691)
!1766 = !DILocation(line: 750, column: 70, scope: !1691, atomGroup: 128, atomRank: 2)
!1767 = !DILocation(line: 750, column: 28, scope: !1691, atomGroup: 128, atomRank: 1)
!1768 = !DILocation(line: 751, column: 21, scope: !1691)
!1769 = !DILocation(line: 751, column: 28, scope: !1691, atomGroup: 129, atomRank: 1)
!1770 = !DILocation(line: 752, column: 25, scope: !1691, atomGroup: 130, atomRank: 2)
!1771 = !DILocation(line: 753, column: 17, scope: !1691)
!1772 = !DILocation(line: 0, scope: !1166)
!1773 = !DILocation(line: 639, column: 41, scope: !1165, atomGroup: 131, atomRank: 2)
!1774 = !DILocation(line: 639, column: 48, scope: !1165, atomGroup: 132, atomRank: 2)
!1775 = !DILocation(line: 639, column: 25, scope: !1165)
!1776 = !DILocation(line: 639, column: 23, scope: !1165, atomGroup: 43, atomRank: 1)
!1777 = !DILocation(line: 639, column: 9, scope: !1166, atomGroup: 44, atomRank: 1)
!1778 = distinct !{!1778, !1779, !1780}
!1779 = !DILocation(line: 639, column: 9, scope: !1166)
!1780 = !DILocation(line: 755, column: 9, scope: !1166)
!1781 = !DILocation(line: 756, column: 23, scope: !1166)
!1782 = !DILocation(line: 756, column: 9, scope: !1166)
!1783 = !DILocation(line: 607, column: 25, scope: !1167, atomGroup: 134, atomRank: 2)
!1784 = !DILocation(line: 607, column: 32, scope: !1167, atomGroup: 135, atomRank: 2)
!1785 = !DILocation(line: 607, column: 19, scope: !1167, atomGroup: 11, atomRank: 1)
!1786 = !DILocation(line: 607, column: 5, scope: !1123, atomGroup: 12, atomRank: 1)
!1787 = distinct !{!1787, !1788, !1789}
!1788 = !DILocation(line: 607, column: 5, scope: !1123)
!1789 = !DILocation(line: 757, column: 5, scope: !1123)
!1790 = !DILocation(line: 758, column: 43, scope: !1123)
!1791 = !DILocation(line: 0, scope: !1023, inlinedAt: !1792)
!1792 = distinct !DILocation(line: 758, column: 19, scope: !1123)
!1793 = !DILocation(line: 427, column: 10, scope: !1023, inlinedAt: !1792, atomGroup: 1, atomRank: 1)
!1794 = !DILocation(line: 428, column: 5, scope: !1023, inlinedAt: !1792)
!1795 = !DILocation(line: 428, column: 10, scope: !1023, inlinedAt: !1792, atomGroup: 2, atomRank: 1)
!1796 = !DILocation(line: 429, column: 7, scope: !1023, inlinedAt: !1792, atomGroup: 3, atomRank: 2)
!1797 = !DILocation(line: 430, column: 10, scope: !1023, inlinedAt: !1792, atomGroup: 4, atomRank: 1)
!1798 = !DILocation(line: 431, column: 5, scope: !1023, inlinedAt: !1792)
!1799 = !DILocation(line: 431, column: 10, scope: !1023, inlinedAt: !1792, atomGroup: 5, atomRank: 1)
!1800 = !DILocation(line: 432, column: 7, scope: !1023, inlinedAt: !1792, atomGroup: 6, atomRank: 2)
!1801 = !DILocation(line: 433, column: 10, scope: !1023, inlinedAt: !1792, atomGroup: 7, atomRank: 1)
!1802 = !DILocation(line: 434, column: 5, scope: !1023, inlinedAt: !1792)
!1803 = !DILocation(line: 434, column: 10, scope: !1023, inlinedAt: !1792, atomGroup: 8, atomRank: 1)
!1804 = !DILocation(line: 435, column: 7, scope: !1023, inlinedAt: !1792, atomGroup: 9, atomRank: 2)
!1805 = !DILocation(line: 436, column: 10, scope: !1023, inlinedAt: !1792, atomGroup: 10, atomRank: 1)
!1806 = !DILocation(line: 437, column: 5, scope: !1023, inlinedAt: !1792)
!1807 = !DILocation(line: 437, column: 10, scope: !1023, inlinedAt: !1792, atomGroup: 11, atomRank: 1)
!1808 = !DILocation(line: 438, column: 7, scope: !1023, inlinedAt: !1792, atomGroup: 12, atomRank: 2)
!1809 = !DILocation(line: 439, column: 10, scope: !1023, inlinedAt: !1792, atomGroup: 13, atomRank: 1)
!1810 = !DILocation(line: 440, column: 5, scope: !1023, inlinedAt: !1792)
!1811 = !DILocation(line: 440, column: 10, scope: !1023, inlinedAt: !1792, atomGroup: 14, atomRank: 1)
!1812 = !DILocation(line: 441, column: 7, scope: !1023, inlinedAt: !1792, atomGroup: 15, atomRank: 2)
!1813 = !DILocation(line: 442, column: 19, scope: !1023, inlinedAt: !1792)
!1814 = !DILocation(line: 442, column: 25, scope: !1023, inlinedAt: !1792)
!1815 = !DILocation(line: 442, column: 12, scope: !1023, inlinedAt: !1792)
!1816 = !DILocation(line: 442, column: 12, scope: !1023, inlinedAt: !1792, atomGroup: 16, atomRank: 3)
!1817 = !DILocation(line: 442, column: 10, scope: !1023, inlinedAt: !1792, atomGroup: 16, atomRank: 1)
!1818 = !DILocation(line: 443, column: 5, scope: !1023, inlinedAt: !1792)
!1819 = !DILocation(line: 443, column: 10, scope: !1023, inlinedAt: !1792, atomGroup: 17, atomRank: 1)
!1820 = !DILocation(line: 444, column: 7, scope: !1023, inlinedAt: !1792, atomGroup: 18, atomRank: 2)
!1821 = !DILocation(line: 758, column: 5, scope: !1123)
!1822 = !DILocation(line: 759, column: 1, scope: !1123)
!1823 = !DILocation(line: 759, column: 1, scope: !1123, atomGroup: 137, atomRank: 1)
!1824 = !DISubprogram(name: "IVec4_Set", scope: !71, file: !71, line: 45, type: !1825, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1825 = !DISubroutineType(types: !1826)
!1826 = !{null, !1827, !19, !19, !19, !19}
!1827 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !44, size: 64)
!1828 = !DISubprogram(name: "IVec4_ToFloat12", scope: !71, file: !71, line: 46, type: !1829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1829 = !DISubroutineType(types: !1830)
!1830 = !{null, !1827, !1827}
!1831 = !DISubprogram(name: "Vec4_Sub", scope: !71, file: !71, line: 34, type: !412, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1832 = !DISubprogram(name: "Mtx_ProjectPointStq", scope: !71, file: !71, line: 51, type: !1833, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1833 = !DISubroutineType(types: !1834)
!1834 = !{null, !1583, !1827, !418, !1827, !1827}
!1835 = !DISubprogram(name: "Port_sqrtf", scope: !71, file: !71, line: 30, type: !1836, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1836 = !DISubroutineType(types: !1837)
!1837 = !{!9, !44}
!1838 = !DISubprogram(name: "Vec3_Dot", scope: !71, file: !71, line: 37, type: !1839, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1839 = !DISubroutineType(types: !1840)
!1840 = !{!44, !410, !410}
!1841 = !DISubprogram(name: "IVec4_ToFloat", scope: !71, file: !71, line: 47, type: !1842, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1842 = !DISubroutineType(types: !1843)
!1843 = !{null, !1827, !1583}
!1844 = !DISubprogram(name: "Vec4_Clamp", scope: !71, file: !71, line: 49, type: !1845, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1845 = !DISubroutineType(types: !1846)
!1846 = !{null, !1827, !1827, !44, !44}
!1847 = !DISubprogram(name: "Vec4_ToInt", scope: !71, file: !71, line: 48, type: !1848, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1848 = !DISubroutineType(types: !1849)
!1849 = !{null, !1583, !410}
!1850 = !DISubprogram(name: "Tex_Upload", scope: !71, file: !71, line: 40, type: !293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1851 = distinct !DISubprogram(name: "EftBurst_AllocPtcl", scope: !71, file: !71, line: 780, type: !1852, scopeLine: 780, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1854, keyInstructions: true)
!1852 = !DISubroutineType(types: !1853)
!1853 = !{!178}
!1854 = !{!1855, !1857}
!1855 = !DILocalVariable(name: "p", scope: !1851, file: !71, line: 781, type: !1856)
!1856 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !179, size: 32)
!1857 = !DILocalVariable(name: "i", scope: !1851, file: !71, line: 782, type: !19)
!1858 = !DILocation(line: 781, column: 39, scope: !1851)
!1859 = !DILocation(line: 781, column: 50, scope: !1851)
!1860 = !DILocation(line: 0, scope: !1851)
!1861 = !DILocation(line: 785, column: 5, scope: !1851)
!1862 = !DILocation(line: 786, column: 16, scope: !1863)
!1863 = distinct !DILexicalBlock(scope: !1864, file: !71, line: 786, column: 13)
!1864 = distinct !DILexicalBlock(scope: !1851, file: !71, line: 785, column: 8)
!1865 = !DILocation(line: 786, column: 21, scope: !1863, atomGroup: 3, atomRank: 2)
!1866 = !DILocation(line: 786, column: 21, scope: !1863, atomGroup: 3, atomRank: 1)
!1867 = !DILocation(line: 787, column: 20, scope: !1868, atomGroup: 4, atomRank: 2)
!1868 = distinct !DILexicalBlock(scope: !1863, file: !71, line: 786, column: 27)
!1869 = !DILocation(line: 787, column: 13, scope: !1868, atomGroup: 4, atomRank: 1)
!1870 = !DILocation(line: 786, column: 21, scope: !1863, atomGroup: 342, atomRank: 2)
!1871 = !DILocation(line: 786, column: 21, scope: !1863, atomGroup: 342, atomRank: 1)
!1872 = !DILocation(line: 786, column: 21, scope: !1863, atomGroup: 347, atomRank: 2)
!1873 = !DILocation(line: 786, column: 21, scope: !1863, atomGroup: 347, atomRank: 1)
!1874 = !DILocation(line: 786, column: 21, scope: !1863, atomGroup: 352, atomRank: 2)
!1875 = !DILocation(line: 786, column: 21, scope: !1863, atomGroup: 352, atomRank: 1)
!1876 = !DILocation(line: 786, column: 21, scope: !1863, atomGroup: 357, atomRank: 2)
!1877 = !DILocation(line: 786, column: 21, scope: !1863, atomGroup: 357, atomRank: 1)
!1878 = !DILocation(line: 789, column: 10, scope: !1864, atomGroup: 358, atomRank: 2)
!1879 = !DILocation(line: 790, column: 14, scope: !1851, atomGroup: 359, atomRank: 2)
!1880 = !DILocation(line: 790, column: 18, scope: !1851, atomGroup: 360, atomRank: 1)
!1881 = !DILocation(line: 790, column: 5, scope: !1864, atomGroup: 361, atomRank: 1)
!1882 = distinct !{!1882, !1861, !1883}
!1883 = !DILocation(line: 790, column: 22, scope: !1851)
!1884 = !DILocation(line: 792, column: 1, scope: !1851, atomGroup: 10, atomRank: 1)
!1885 = distinct !DISubprogram(name: "EftBurst_InitSpark", scope: !71, file: !71, line: 795, type: !1886, scopeLine: 795, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1888, keyInstructions: true)
!1886 = !DISubroutineType(types: !1887)
!1887 = !{null, !178, !19}
!1888 = !{!1889, !1890, !1891}
!1889 = !DILocalVariable(name: "p", arg: 1, scope: !1885, file: !71, line: 795, type: !178)
!1890 = !DILocalVariable(name: "idx", arg: 2, scope: !1885, file: !71, line: 795, type: !19)
!1891 = !DILocalVariable(name: "fi", scope: !1885, file: !71, line: 796, type: !44)
!1892 = !DILocation(line: 0, scope: !1885)
!1893 = !DILocation(line: 796, column: 14, scope: !1885, atomGroup: 1, atomRank: 2)
!1894 = !DILocation(line: 798, column: 56, scope: !1885)
!1895 = !DILocation(line: 798, column: 5, scope: !1885)
!1896 = !DILocation(line: 799, column: 23, scope: !1885)
!1897 = !DILocation(line: 799, column: 35, scope: !1885)
!1898 = !DILocation(line: 799, column: 43, scope: !1885)
!1899 = !DILocation(line: 799, column: 16, scope: !1885)
!1900 = !DILocation(line: 799, column: 51, scope: !1885)
!1901 = !DILocation(line: 799, column: 67, scope: !1885, atomGroup: 2, atomRank: 2)
!1902 = !DILocation(line: 799, column: 8, scope: !1885)
!1903 = !DILocation(line: 799, column: 14, scope: !1885, atomGroup: 2, atomRank: 1)
!1904 = !DILocation(line: 800, column: 23, scope: !1885)
!1905 = !DILocation(line: 800, column: 35, scope: !1885)
!1906 = !DILocation(line: 800, column: 43, scope: !1885)
!1907 = !DILocation(line: 800, column: 16, scope: !1885)
!1908 = !DILocation(line: 800, column: 51, scope: !1885)
!1909 = !DILocation(line: 800, column: 67, scope: !1885, atomGroup: 3, atomRank: 2)
!1910 = !DILocation(line: 800, column: 12, scope: !1885)
!1911 = !DILocation(line: 800, column: 14, scope: !1885, atomGroup: 3, atomRank: 1)
!1912 = !DILocation(line: 801, column: 23, scope: !1885)
!1913 = !DILocation(line: 801, column: 35, scope: !1885)
!1914 = !DILocation(line: 801, column: 17, scope: !1885)
!1915 = !DILocation(line: 801, column: 43, scope: !1885)
!1916 = !DILocation(line: 801, column: 59, scope: !1885, atomGroup: 4, atomRank: 2)
!1917 = !DILocation(line: 801, column: 12, scope: !1885)
!1918 = !DILocation(line: 801, column: 14, scope: !1885, atomGroup: 4, atomRank: 1)
!1919 = !DILocation(line: 802, column: 12, scope: !1885)
!1920 = !DILocation(line: 802, column: 14, scope: !1885, atomGroup: 5, atomRank: 1)
!1921 = !DILocation(line: 803, column: 5, scope: !1885)
!1922 = !DILocation(line: 804, column: 5, scope: !1885)
!1923 = !DILocation(line: 805, column: 14, scope: !1885)
!1924 = !DILocation(line: 805, column: 14, scope: !1885, atomGroup: 6, atomRank: 2)
!1925 = !DILocation(line: 805, column: 14, scope: !1885, atomGroup: 6, atomRank: 1)
!1926 = !DILocation(line: 806, column: 28, scope: !1885)
!1927 = !DILocation(line: 806, column: 37, scope: !1885)
!1928 = !DILocation(line: 806, column: 15, scope: !1885, atomGroup: 7, atomRank: 2)
!1929 = !DILocation(line: 806, column: 8, scope: !1885)
!1930 = !DILocation(line: 806, column: 12, scope: !1885, atomGroup: 7, atomRank: 1)
!1931 = !DILocation(line: 807, column: 35, scope: !1885)
!1932 = !DILocation(line: 807, column: 30, scope: !1885)
!1933 = !DILocation(line: 807, column: 53, scope: !1885)
!1934 = !DILocation(line: 807, column: 64, scope: !1885)
!1935 = !DILocation(line: 807, column: 51, scope: !1885, atomGroup: 8, atomRank: 2)
!1936 = !DILocation(line: 807, column: 8, scope: !1885)
!1937 = !DILocation(line: 807, column: 14, scope: !1885, atomGroup: 8, atomRank: 1)
!1938 = !DILocation(line: 808, column: 8, scope: !1885)
!1939 = !DILocation(line: 808, column: 14, scope: !1885, atomGroup: 9, atomRank: 1)
!1940 = !DILocation(line: 809, column: 33, scope: !1885, atomGroup: 10, atomRank: 2)
!1941 = !DILocation(line: 809, column: 18, scope: !1885)
!1942 = !DILocation(line: 809, column: 26, scope: !1885, atomGroup: 11, atomRank: 1)
!1943 = !DILocation(line: 809, column: 8, scope: !1885)
!1944 = !DILocation(line: 809, column: 13, scope: !1885, atomGroup: 10, atomRank: 1)
!1945 = !DILocation(line: 810, column: 8, scope: !1885)
!1946 = !DILocation(line: 810, column: 14, scope: !1885, atomGroup: 12, atomRank: 1)
!1947 = !DILocation(line: 811, column: 8, scope: !1885)
!1948 = !DILocation(line: 811, column: 14, scope: !1885, atomGroup: 13, atomRank: 1)
!1949 = !DILocation(line: 812, column: 17, scope: !1950, atomGroup: 14, atomRank: 2)
!1950 = distinct !DILexicalBlock(scope: !1885, file: !71, line: 812, column: 9)
!1951 = !DILocation(line: 812, column: 17, scope: !1950, atomGroup: 14, atomRank: 1)
!1952 = !DILocation(line: 813, column: 17, scope: !1953, atomGroup: 15, atomRank: 1)
!1953 = distinct !DILexicalBlock(scope: !1950, file: !71, line: 812, column: 23)
!1954 = !DILocation(line: 814, column: 5, scope: !1953)
!1955 = !DILocation(line: 815, column: 8, scope: !1885)
!1956 = !DILocation(line: 815, column: 15, scope: !1885, atomGroup: 16, atomRank: 1)
!1957 = !DILocation(line: 816, column: 8, scope: !1885)
!1958 = !DILocation(line: 816, column: 13, scope: !1885, atomGroup: 17, atomRank: 1)
!1959 = !DILocation(line: 817, column: 1, scope: !1885, atomGroup: 18, atomRank: 1)
!1960 = !DISubprogram(name: "Vec4_Set", scope: !71, file: !71, line: 31, type: !1961, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1961 = !DISubroutineType(types: !1962)
!1962 = !{null, !410, !44, !44, !44, !44}
!1963 = !DISubprogram(name: "Port_Rand", scope: !71, file: !71, line: 27, type: !1964, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1964 = !DISubroutineType(types: !1965)
!1965 = !{!19}
!1966 = !DISubprogram(name: "Vec3_Normalize", scope: !71, file: !71, line: 36, type: !656, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1967 = distinct !DISubprogram(name: "EftBurst_UpdateSpark", scope: !71, file: !71, line: 993, type: !1968, scopeLine: 993, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1970, keyInstructions: true)
!1968 = !DISubroutineType(types: !1969)
!1969 = !{!19, !178}
!1970 = !{!1971}
!1971 = !DILocalVariable(name: "p", arg: 1, scope: !1967, file: !71, line: 993, type: !178)
!1972 = !DILocation(line: 0, scope: !1967)
!1973 = !DILocation(line: 994, column: 36, scope: !1967)
!1974 = !DILocation(line: 994, column: 5, scope: !1967)
!1975 = !DILocation(line: 995, column: 5, scope: !1967)
!1976 = !DILocation(line: 996, column: 8, scope: !1967)
!1977 = !DILocation(line: 996, column: 14, scope: !1967)
!1978 = !DILocation(line: 996, column: 14, scope: !1967, atomGroup: 1, atomRank: 2)
!1979 = !DILocation(line: 996, column: 14, scope: !1967, atomGroup: 1, atomRank: 1)
!1980 = !DILocation(line: 997, column: 12, scope: !1981)
!1981 = distinct !DILexicalBlock(scope: !1967, file: !71, line: 997, column: 9)
!1982 = !DILocation(line: 997, column: 17, scope: !1981, atomGroup: 2, atomRank: 2)
!1983 = !DILocation(line: 997, column: 17, scope: !1981, atomGroup: 2, atomRank: 1)
!1984 = !DILocation(line: 998, column: 12, scope: !1985)
!1985 = distinct !DILexicalBlock(scope: !1981, file: !71, line: 997, column: 23)
!1986 = !DILocation(line: 998, column: 18, scope: !1985, atomGroup: 3, atomRank: 1)
!1987 = !DILocation(line: 999, column: 5, scope: !1985)
!1988 = !DILocation(line: 1000, column: 12, scope: !1989)
!1989 = distinct !DILexicalBlock(scope: !1967, file: !71, line: 1000, column: 9)
!1990 = !DILocation(line: 1000, column: 18, scope: !1989)
!1991 = !DILocation(line: 1000, column: 18, scope: !1989, atomGroup: 4, atomRank: 2)
!1992 = !DILocation(line: 1000, column: 18, scope: !1989, atomGroup: 4, atomRank: 1)
!1993 = !DILocation(line: 1001, column: 21, scope: !1994, atomGroup: 5, atomRank: 2)
!1994 = distinct !DILexicalBlock(scope: !1995, file: !71, line: 1001, column: 13)
!1995 = distinct !DILexicalBlock(scope: !1989, file: !71, line: 1000, column: 26)
!1996 = !DILocation(line: 1001, column: 21, scope: !1994, atomGroup: 5, atomRank: 1)
!1997 = !DILocation(line: 1002, column: 20, scope: !1998, atomGroup: 6, atomRank: 2)
!1998 = distinct !DILexicalBlock(scope: !1994, file: !71, line: 1001, column: 27)
!1999 = !DILocation(line: 1002, column: 20, scope: !1998, atomGroup: 6, atomRank: 1)
!2000 = !DILocation(line: 1006, column: 5, scope: !1995)
!2001 = !DILocation(line: 1008, column: 1, scope: !1967, atomGroup: 9, atomRank: 1)
!2002 = distinct !DISubprogram(name: "EftBurst_InitStreak", scope: !71, file: !71, line: 820, type: !176, scopeLine: 820, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2003, keyInstructions: true)
!2003 = !{!2004, !2005, !2006, !2007, !2008}
!2004 = !DILocalVariable(name: "p", arg: 1, scope: !2002, file: !71, line: 820, type: !178)
!2005 = !DILocalVariable(name: "t", scope: !2002, file: !71, line: 821, type: !44)
!2006 = !DILocalVariable(name: "ang", scope: !2002, file: !71, line: 822, type: !44)
!2007 = !DILocalVariable(name: "r", scope: !2002, file: !71, line: 823, type: !44)
!2008 = !DILocalVariable(name: "v", scope: !2009, file: !71, line: 839, type: !2010)
!2009 = distinct !DILexicalBlock(scope: !2002, file: !71, line: 838, column: 5)
!2010 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVec16", file: !71, line: 61, baseType: !2011)
!2011 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVec16", file: !71, line: 59, size: 128, align: 128, elements: !2012)
!2012 = !{!2013}
!2013 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !2011, file: !71, line: 60, baseType: !211, size: 128)
!2014 = distinct !DIAssignID()
!2015 = !DILocation(line: 0, scope: !2009)
!2016 = !DILocation(line: 0, scope: !2002)
!2017 = !DILocation(line: 825, column: 5, scope: !2002)
!2018 = !DILocation(line: 826, column: 8, scope: !2002)
!2019 = !DILocation(line: 826, column: 14, scope: !2002, atomGroup: 1, atomRank: 1)
!2020 = !DILocation(line: 827, column: 28, scope: !2002)
!2021 = !DILocation(line: 827, column: 37, scope: !2002)
!2022 = !DILocation(line: 827, column: 15, scope: !2002, atomGroup: 2, atomRank: 2)
!2023 = !DILocation(line: 827, column: 8, scope: !2002)
!2024 = !DILocation(line: 827, column: 12, scope: !2002, atomGroup: 2, atomRank: 1)
!2025 = !DILocation(line: 828, column: 29, scope: !2002)
!2026 = !DILocation(line: 828, column: 41, scope: !2002)
!2027 = !DILocation(line: 828, column: 48, scope: !2002, atomGroup: 3, atomRank: 2)
!2028 = !DILocation(line: 828, column: 21, scope: !2002)
!2029 = !DILocation(line: 828, column: 26, scope: !2002, atomGroup: 4, atomRank: 1)
!2030 = !DILocation(line: 828, column: 8, scope: !2002)
!2031 = !DILocation(line: 828, column: 16, scope: !2002, atomGroup: 3, atomRank: 1)
!2032 = !DILocation(line: 829, column: 22, scope: !2002)
!2033 = !DILocation(line: 829, column: 34, scope: !2002)
!2034 = !DILocation(line: 829, column: 16, scope: !2002)
!2035 = !DILocation(line: 829, column: 42, scope: !2002)
!2036 = !DILocation(line: 829, column: 58, scope: !2002)
!2037 = !DILocation(line: 829, column: 74, scope: !2002, atomGroup: 5, atomRank: 2)
!2038 = !DILocation(line: 829, column: 8, scope: !2002)
!2039 = !DILocation(line: 829, column: 14, scope: !2002, atomGroup: 5, atomRank: 1)
!2040 = !DILocation(line: 830, column: 18, scope: !2002)
!2041 = !DILocation(line: 830, column: 5, scope: !2002)
!2042 = !DILocation(line: 831, column: 18, scope: !2002)
!2043 = !DILocation(line: 831, column: 5, scope: !2002)
!2044 = !DILocation(line: 832, column: 14, scope: !2002)
!2045 = !DILocation(line: 832, column: 25, scope: !2002)
!2046 = !DILocation(line: 832, column: 9, scope: !2002)
!2047 = !DILocation(line: 832, column: 31, scope: !2002, atomGroup: 6, atomRank: 2)
!2048 = !DILocation(line: 833, column: 11, scope: !2002)
!2049 = !DILocation(line: 833, column: 32, scope: !2002)
!2050 = !DILocation(line: 833, column: 48, scope: !2002, atomGroup: 7, atomRank: 2)
!2051 = !DILocation(line: 834, column: 11, scope: !2052, atomGroup: 8, atomRank: 2)
!2052 = distinct !DILexicalBlock(scope: !2002, file: !71, line: 834, column: 9)
!2053 = !DILocation(line: 834, column: 11, scope: !2052, atomGroup: 8, atomRank: 1)
!2054 = !DILocation(line: 837, column: 15, scope: !2002)
!2055 = !DILocation(line: 837, column: 27, scope: !2002)
!2056 = !DILocation(line: 837, column: 9, scope: !2002)
!2057 = !DILocation(line: 837, column: 35, scope: !2002)
!2058 = !DILocation(line: 837, column: 56, scope: !2002)
!2059 = !DILocation(line: 837, column: 51, scope: !2002)
!2060 = !DILocation(line: 837, column: 73, scope: !2002, atomGroup: 10, atomRank: 2)
!2061 = !DILocation(line: 839, column: 9, scope: !2009)
!2062 = !DILocation(line: 839, column: 26, scope: !2009)
!2063 = !DILocation(line: 839, column: 41, scope: !2009, atomGroup: 11, atomRank: 2)
!2064 = !DILocation(line: 839, column: 24, scope: !2009, atomGroup: 11, atomRank: 1)
!2065 = distinct !DIAssignID()
!2066 = !DILocation(line: 839, column: 24, scope: !2009)
!2067 = !DILocation(line: 839, column: 46, scope: !2009)
!2068 = !DILocation(line: 839, column: 61, scope: !2009, atomGroup: 11, atomRank: 2)
!2069 = distinct !DIAssignID()
!2070 = distinct !DIAssignID()
!2071 = distinct !DIAssignID()
!2072 = !DILocation(line: 841, column: 9, scope: !2009)
!2073 = !DILocation(line: 842, column: 5, scope: !2009)
!2074 = !DILocation(line: 843, column: 20, scope: !2009)
!2075 = !DILocation(line: 843, column: 32, scope: !2009)
!2076 = !DILocation(line: 843, column: 14, scope: !2009)
!2077 = !DILocation(line: 843, column: 40, scope: !2009)
!2078 = !DILocation(line: 843, column: 56, scope: !2009)
!2079 = !DILocation(line: 843, column: 79, scope: !2009)
!2080 = !DILocation(line: 843, column: 75, scope: !2009, atomGroup: 12, atomRank: 2)
!2081 = !DILocation(line: 843, column: 12, scope: !2009, atomGroup: 12, atomRank: 1)
!2082 = distinct !DIAssignID()
!2083 = !DILocation(line: 844, column: 23, scope: !2009)
!2084 = !DILocation(line: 844, column: 9, scope: !2009)
!2085 = !DILocation(line: 845, column: 5, scope: !2002)
!2086 = !DILocation(line: 846, column: 56, scope: !2002)
!2087 = !DILocation(line: 846, column: 77, scope: !2002)
!2088 = !DILocation(line: 846, column: 93, scope: !2002)
!2089 = !DILocation(line: 846, column: 5, scope: !2002)
!2090 = !DILocation(line: 847, column: 9, scope: !2091)
!2091 = distinct !DILexicalBlock(scope: !2002, file: !71, line: 847, column: 9)
!2092 = !DILocation(line: 847, column: 21, scope: !2091)
!2093 = !DILocation(line: 847, column: 21, scope: !2091, atomGroup: 13, atomRank: 2)
!2094 = !DILocation(line: 847, column: 21, scope: !2091, atomGroup: 13, atomRank: 1)
!2095 = !DILocation(line: 850, column: 18, scope: !2096)
!2096 = distinct !DILexicalBlock(scope: !2091, file: !71, line: 847, column: 26)
!2097 = !DILocation(line: 850, column: 18, scope: !2096, atomGroup: 16, atomRank: 2)
!2098 = !DILocation(line: 850, column: 18, scope: !2096, atomGroup: 16, atomRank: 1)
!2099 = !DILocation(line: 851, column: 5, scope: !2096)
!2100 = !DILocation(line: 0, scope: !2091)
!2101 = !DILocation(line: 855, column: 35, scope: !2002)
!2102 = !DILocation(line: 855, column: 47, scope: !2002)
!2103 = !DILocation(line: 855, column: 29, scope: !2002)
!2104 = !DILocation(line: 855, column: 26, scope: !2002)
!2105 = !DILocation(line: 855, column: 26, scope: !2002, atomGroup: 19, atomRank: 2)
!2106 = !DILocation(line: 856, column: 30, scope: !2107, atomGroup: 20, atomRank: 2)
!2107 = distinct !DILexicalBlock(scope: !2002, file: !71, line: 856, column: 9)
!2108 = !DILocation(line: 856, column: 30, scope: !2107, atomGroup: 20, atomRank: 1)
!2109 = !DILocation(line: 859, column: 8, scope: !2002)
!2110 = !DILocation(line: 859, column: 15, scope: !2002, atomGroup: 22, atomRank: 1)
!2111 = !DILocation(line: 860, column: 8, scope: !2002)
!2112 = !DILocation(line: 860, column: 13, scope: !2002, atomGroup: 23, atomRank: 1)
!2113 = !DILocation(line: 861, column: 1, scope: !2002, atomGroup: 24, atomRank: 1)
!2114 = distinct !DISubprogram(name: "EftBurst_InitDebris", scope: !71, file: !71, line: 909, type: !176, scopeLine: 909, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2115, keyInstructions: true)
!2115 = !{!2116, !2117}
!2116 = !DILocalVariable(name: "p", arg: 1, scope: !2114, file: !71, line: 909, type: !178)
!2117 = !DILocalVariable(name: "c", scope: !2114, file: !71, line: 910, type: !4)
!2118 = distinct !DIAssignID()
!2119 = !DILocation(line: 0, scope: !2114)
!2120 = !DILocation(line: 910, column: 5, scope: !2114)
!2121 = !DILocation(line: 912, column: 8, scope: !2114)
!2122 = !DILocation(line: 912, column: 14, scope: !2114, atomGroup: 1, atomRank: 1)
!2123 = !DILocation(line: 913, column: 22, scope: !2114)
!2124 = !DILocation(line: 913, column: 42, scope: !2114)
!2125 = !DILocation(line: 913, column: 58, scope: !2114)
!2126 = !DILocation(line: 913, column: 74, scope: !2114, atomGroup: 2, atomRank: 2)
!2127 = !DILocation(line: 913, column: 8, scope: !2114)
!2128 = !DILocation(line: 913, column: 14, scope: !2114, atomGroup: 2, atomRank: 1)
!2129 = !DILocation(line: 914, column: 23, scope: !2114)
!2130 = !DILocation(line: 914, column: 35, scope: !2114)
!2131 = !DILocation(line: 914, column: 43, scope: !2114)
!2132 = !DILocation(line: 914, column: 16, scope: !2114)
!2133 = !DILocation(line: 914, column: 51, scope: !2114)
!2134 = !DILocation(line: 914, column: 67, scope: !2114, atomGroup: 3, atomRank: 2)
!2135 = !DILocation(line: 914, column: 14, scope: !2114, atomGroup: 3, atomRank: 1)
!2136 = !DILocation(line: 915, column: 23, scope: !2114)
!2137 = !DILocation(line: 915, column: 35, scope: !2114)
!2138 = !DILocation(line: 915, column: 43, scope: !2114)
!2139 = !DILocation(line: 915, column: 16, scope: !2114)
!2140 = !DILocation(line: 915, column: 51, scope: !2114)
!2141 = !DILocation(line: 915, column: 67, scope: !2114, atomGroup: 4, atomRank: 2)
!2142 = !DILocation(line: 915, column: 12, scope: !2114)
!2143 = !DILocation(line: 915, column: 14, scope: !2114, atomGroup: 4, atomRank: 1)
!2144 = !DILocation(line: 916, column: 23, scope: !2114)
!2145 = !DILocation(line: 916, column: 43, scope: !2114)
!2146 = !DILocation(line: 916, column: 59, scope: !2114)
!2147 = !DILocation(line: 916, column: 75, scope: !2114, atomGroup: 5, atomRank: 2)
!2148 = !DILocation(line: 916, column: 12, scope: !2114)
!2149 = !DILocation(line: 916, column: 14, scope: !2114, atomGroup: 5, atomRank: 1)
!2150 = !DILocation(line: 917, column: 12, scope: !2114)
!2151 = !DILocation(line: 917, column: 14, scope: !2114, atomGroup: 6, atomRank: 1)
!2152 = !DILocation(line: 918, column: 23, scope: !2114)
!2153 = !DILocation(line: 918, column: 35, scope: !2114)
!2154 = !DILocation(line: 918, column: 43, scope: !2114)
!2155 = !DILocation(line: 918, column: 16, scope: !2114)
!2156 = !DILocation(line: 918, column: 51, scope: !2114)
!2157 = !DILocation(line: 918, column: 67, scope: !2114, atomGroup: 7, atomRank: 2)
!2158 = !DILocation(line: 918, column: 8, scope: !2114)
!2159 = !DILocation(line: 918, column: 14, scope: !2114, atomGroup: 7, atomRank: 1)
!2160 = !DILocation(line: 919, column: 23, scope: !2114)
!2161 = !DILocation(line: 919, column: 35, scope: !2114)
!2162 = !DILocation(line: 919, column: 43, scope: !2114)
!2163 = !DILocation(line: 919, column: 16, scope: !2114)
!2164 = !DILocation(line: 919, column: 51, scope: !2114)
!2165 = !DILocation(line: 919, column: 67, scope: !2114, atomGroup: 8, atomRank: 2)
!2166 = !DILocation(line: 919, column: 12, scope: !2114)
!2167 = !DILocation(line: 919, column: 14, scope: !2114, atomGroup: 8, atomRank: 1)
!2168 = !DILocation(line: 920, column: 23, scope: !2114)
!2169 = !DILocation(line: 920, column: 35, scope: !2114)
!2170 = !DILocation(line: 920, column: 17, scope: !2114)
!2171 = !DILocation(line: 920, column: 43, scope: !2114)
!2172 = !DILocation(line: 920, column: 59, scope: !2114, atomGroup: 9, atomRank: 2)
!2173 = !DILocation(line: 920, column: 12, scope: !2114)
!2174 = !DILocation(line: 920, column: 14, scope: !2114, atomGroup: 9, atomRank: 1)
!2175 = !DILocation(line: 921, column: 12, scope: !2114)
!2176 = !DILocation(line: 921, column: 14, scope: !2114, atomGroup: 10, atomRank: 1)
!2177 = !DILocation(line: 922, column: 5, scope: !2114)
!2178 = !DILocation(line: 923, column: 7, scope: !2114)
!2179 = !DILocation(line: 923, column: 9, scope: !2114, atomGroup: 11, atomRank: 1)
!2180 = distinct !DIAssignID()
!2181 = !DILocation(line: 924, column: 5, scope: !2114)
!2182 = !DILocation(line: 925, column: 9, scope: !2114, atomGroup: 12, atomRank: 1)
!2183 = distinct !DIAssignID()
!2184 = !DILocation(line: 926, column: 5, scope: !2114)
!2185 = !DILocation(line: 927, column: 5, scope: !2114)
!2186 = !DILocation(line: 928, column: 5, scope: !2114)
!2187 = !DILocation(line: 929, column: 29, scope: !2114)
!2188 = !DILocation(line: 929, column: 41, scope: !2114)
!2189 = !DILocation(line: 929, column: 46, scope: !2114, atomGroup: 13, atomRank: 2)
!2190 = !DILocation(line: 929, column: 18, scope: !2114)
!2191 = !DILocation(line: 929, column: 26, scope: !2114, atomGroup: 14, atomRank: 1)
!2192 = !DILocation(line: 929, column: 8, scope: !2114)
!2193 = !DILocation(line: 929, column: 13, scope: !2114, atomGroup: 13, atomRank: 1)
!2194 = !DILocation(line: 930, column: 28, scope: !2114)
!2195 = !DILocation(line: 930, column: 37, scope: !2114)
!2196 = !DILocation(line: 930, column: 15, scope: !2114, atomGroup: 15, atomRank: 2)
!2197 = !DILocation(line: 930, column: 8, scope: !2114)
!2198 = !DILocation(line: 930, column: 12, scope: !2114, atomGroup: 15, atomRank: 1)
!2199 = !DILocation(line: 931, column: 8, scope: !2114)
!2200 = !DILocation(line: 931, column: 15, scope: !2114, atomGroup: 16, atomRank: 1)
!2201 = !DILocation(line: 932, column: 8, scope: !2114)
!2202 = !DILocation(line: 932, column: 13, scope: !2114, atomGroup: 17, atomRank: 1)
!2203 = !DILocation(line: 933, column: 8, scope: !2114)
!2204 = !DILocation(line: 933, column: 14, scope: !2114, atomGroup: 18, atomRank: 1)
!2205 = !DILocation(line: 934, column: 8, scope: !2114)
!2206 = !DILocation(line: 934, column: 14, scope: !2114, atomGroup: 19, atomRank: 1)
!2207 = !DILocation(line: 935, column: 1, scope: !2114)
!2208 = !DILocation(line: 935, column: 1, scope: !2114, atomGroup: 20, atomRank: 1)
!2209 = !DISubprogram(name: "Port_cosf", scope: !71, file: !71, line: 29, type: !1836, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2210 = !DISubprogram(name: "Port_sinf", scope: !71, file: !71, line: 28, type: !1836, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2211 = distinct !DISubprogram(name: "EftBurst_UpdateStreak", scope: !71, file: !71, line: 953, type: !1968, scopeLine: 953, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2212, keyInstructions: true)
!2212 = !{!2213, !2214, !2215, !2216, !2217, !2218, !2219, !2220}
!2213 = !DILocalVariable(name: "p", arg: 1, scope: !2211, file: !71, line: 953, type: !178)
!2214 = !DILocalVariable(name: "center", scope: !2211, file: !71, line: 954, type: !4)
!2215 = !DILocalVariable(name: "d", scope: !2211, file: !71, line: 955, type: !4)
!2216 = !DILocalVariable(name: "i", scope: !2211, file: !71, line: 956, type: !19)
!2217 = !DILocalVariable(name: "pos", scope: !2211, file: !71, line: 957, type: !3)
!2218 = !DILocalVariable(name: "vel", scope: !2211, file: !71, line: 958, type: !3)
!2219 = !DILocalVariable(name: "rot", scope: !2211, file: !71, line: 959, type: !3)
!2220 = !DILocalVariable(name: "rotVel", scope: !2211, file: !71, line: 960, type: !3)
!2221 = distinct !DIAssignID()
!2222 = !DILocation(line: 0, scope: !2211)
!2223 = distinct !DIAssignID()
!2224 = !DILocation(line: 954, column: 5, scope: !2211)
!2225 = !DILocation(line: 955, column: 5, scope: !2211)
!2226 = !DILocation(line: 958, column: 37, scope: !2211, atomGroup: 2, atomRank: 3)
!2227 = !DILocation(line: 959, column: 37, scope: !2211, atomGroup: 3, atomRank: 3)
!2228 = !DILocation(line: 959, column: 33, scope: !2211, atomGroup: 3, atomRank: 2)
!2229 = !DILocation(line: 960, column: 40, scope: !2211, atomGroup: 4, atomRank: 3)
!2230 = !DILocation(line: 960, column: 36, scope: !2211, atomGroup: 4, atomRank: 2)
!2231 = !DILocation(line: 962, column: 5, scope: !2211)
!2232 = !DILocation(line: 963, column: 5, scope: !2211)
!2233 = !DILocation(line: 964, column: 5, scope: !2211)
!2234 = !DILocation(line: 965, column: 5, scope: !2211)
!2235 = !DILocation(line: 966, column: 5, scope: !2211)
!2236 = !DILocation(line: 967, column: 5, scope: !2211)
!2237 = !DILocation(line: 968, column: 5, scope: !2211)
!2238 = !DILocation(line: 969, column: 12, scope: !2211)
!2239 = !DILocation(line: 969, column: 14, scope: !2211, atomGroup: 5, atomRank: 1)
!2240 = !DILocation(line: 970, column: 5, scope: !2211)
!2241 = !DILocation(line: 971, column: 15, scope: !2211)
!2242 = !DILocation(line: 971, column: 15, scope: !2211, atomGroup: 6, atomRank: 2)
!2243 = !DILocation(line: 971, column: 15, scope: !2211, atomGroup: 6, atomRank: 1)
!2244 = !DILocation(line: 973, column: 13, scope: !2245)
!2245 = distinct !DILexicalBlock(scope: !2246, file: !71, line: 973, column: 13)
!2246 = distinct !DILexicalBlock(scope: !2247, file: !71, line: 972, column: 29)
!2247 = distinct !DILexicalBlock(scope: !2211, file: !71, line: 972, column: 5)
!2248 = !DILocation(line: 973, column: 26, scope: !2245, atomGroup: 10, atomRank: 2)
!2249 = !DILocation(line: 973, column: 26, scope: !2245, atomGroup: 10, atomRank: 1)
!2250 = !DILocation(line: 976, column: 26, scope: !2251, atomGroup: 12, atomRank: 2)
!2251 = distinct !DILexicalBlock(scope: !2246, file: !71, line: 976, column: 13)
!2252 = !DILocation(line: 976, column: 26, scope: !2251, atomGroup: 12, atomRank: 1)
!2253 = !DILocation(line: 0, scope: !2246)
!2254 = !DILocation(line: 973, column: 26, scope: !2245, atomGroup: 215, atomRank: 2)
!2255 = !DILocation(line: 973, column: 26, scope: !2245, atomGroup: 215, atomRank: 1)
!2256 = !DILocation(line: 976, column: 26, scope: !2251, atomGroup: 216, atomRank: 2)
!2257 = !DILocation(line: 976, column: 26, scope: !2251, atomGroup: 216, atomRank: 1)
!2258 = !DILocation(line: 973, column: 26, scope: !2245, atomGroup: 223, atomRank: 2)
!2259 = !DILocation(line: 973, column: 26, scope: !2245, atomGroup: 223, atomRank: 1)
!2260 = !DILocation(line: 976, column: 26, scope: !2251, atomGroup: 224, atomRank: 2)
!2261 = !DILocation(line: 976, column: 26, scope: !2251, atomGroup: 224, atomRank: 1)
!2262 = !DILocation(line: 980, column: 12, scope: !2263)
!2263 = distinct !DILexicalBlock(scope: !2211, file: !71, line: 980, column: 9)
!2264 = !DILocation(line: 980, column: 18, scope: !2263)
!2265 = !DILocation(line: 980, column: 18, scope: !2263, atomGroup: 16, atomRank: 2)
!2266 = !DILocation(line: 980, column: 18, scope: !2263, atomGroup: 16, atomRank: 1)
!2267 = !DILocation(line: 981, column: 16, scope: !2268)
!2268 = distinct !DILexicalBlock(scope: !2269, file: !71, line: 981, column: 13)
!2269 = distinct !DILexicalBlock(scope: !2263, file: !71, line: 980, column: 26)
!2270 = !DILocation(line: 981, column: 21, scope: !2268, atomGroup: 17, atomRank: 2)
!2271 = !DILocation(line: 981, column: 21, scope: !2268, atomGroup: 17, atomRank: 1)
!2272 = !DILocation(line: 982, column: 17, scope: !2273, atomGroup: 18, atomRank: 2)
!2273 = distinct !DILexicalBlock(scope: !2274, file: !71, line: 982, column: 17)
!2274 = distinct !DILexicalBlock(scope: !2268, file: !71, line: 981, column: 27)
!2275 = !DILocation(line: 982, column: 17, scope: !2273, atomGroup: 18, atomRank: 1)
!2276 = !DILocation(line: 982, column: 27, scope: !2273, atomGroup: 19, atomRank: 2)
!2277 = !DILocation(line: 982, column: 27, scope: !2273, atomGroup: 19, atomRank: 1)
!2278 = !DILocation(line: 983, column: 17, scope: !2279)
!2279 = distinct !DILexicalBlock(scope: !2273, file: !71, line: 982, column: 33)
!2280 = !DILocation(line: 984, column: 13, scope: !2279)
!2281 = !DILocation(line: 990, column: 1, scope: !2211)
!2282 = !DILocation(line: 990, column: 1, scope: !2211, atomGroup: 22, atomRank: 1)
!2283 = distinct !DISubprogram(name: "EftBurst_InitFlash", scope: !71, file: !71, line: 864, type: !176, scopeLine: 864, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2284, keyInstructions: true)
!2284 = !{!2285}
!2285 = !DILocalVariable(name: "p", arg: 1, scope: !2283, file: !71, line: 864, type: !178)
!2286 = !DILocation(line: 0, scope: !2283)
!2287 = !DILocation(line: 865, column: 8, scope: !2283)
!2288 = !DILocation(line: 865, column: 14, scope: !2283, atomGroup: 1, atomRank: 1)
!2289 = !DILocation(line: 866, column: 28, scope: !2283)
!2290 = !DILocation(line: 866, column: 37, scope: !2283)
!2291 = !DILocation(line: 866, column: 8, scope: !2283)
!2292 = !DILocation(line: 866, column: 12, scope: !2283, atomGroup: 2, atomRank: 1)
!2293 = !DILocation(line: 867, column: 8, scope: !2283)
!2294 = !DILocation(line: 867, column: 13, scope: !2283, atomGroup: 3, atomRank: 1)
!2295 = !DILocation(line: 868, column: 8, scope: !2283)
!2296 = !DILocation(line: 868, column: 16, scope: !2283, atomGroup: 4, atomRank: 1)
!2297 = !DILocation(line: 869, column: 8, scope: !2283)
!2298 = !DILocation(line: 869, column: 14, scope: !2283, atomGroup: 5, atomRank: 1)
!2299 = !DILocation(line: 870, column: 5, scope: !2283)
!2300 = !DILocation(line: 871, column: 18, scope: !2283)
!2301 = !DILocation(line: 871, column: 5, scope: !2283)
!2302 = !DILocation(line: 872, column: 8, scope: !2283)
!2303 = !DILocation(line: 872, column: 14, scope: !2283, atomGroup: 6, atomRank: 1)
!2304 = !DILocation(line: 873, column: 8, scope: !2283)
!2305 = !DILocation(line: 873, column: 14, scope: !2283, atomGroup: 7, atomRank: 1)
!2306 = !DILocation(line: 874, column: 8, scope: !2283)
!2307 = !DILocation(line: 874, column: 15, scope: !2283, atomGroup: 8, atomRank: 1)
!2308 = !DILocation(line: 875, column: 8, scope: !2283)
!2309 = !DILocation(line: 875, column: 13, scope: !2283, atomGroup: 9, atomRank: 1)
!2310 = !DILocation(line: 876, column: 1, scope: !2283, atomGroup: 10, atomRank: 1)
!2311 = distinct !DISubprogram(name: "EftBurst_UpdateFlash", scope: !71, file: !71, line: 938, type: !1968, scopeLine: 938, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2312, keyInstructions: true)
!2312 = !{!2313}
!2313 = !DILocalVariable(name: "p", arg: 1, scope: !2311, file: !71, line: 938, type: !178)
!2314 = !DILocation(line: 0, scope: !2311)
!2315 = !DILocation(line: 939, column: 36, scope: !2311)
!2316 = !DILocation(line: 939, column: 5, scope: !2311)
!2317 = !DILocation(line: 940, column: 5, scope: !2311)
!2318 = !DILocation(line: 941, column: 20, scope: !2311)
!2319 = !DILocation(line: 941, column: 26, scope: !2311)
!2320 = !DILocation(line: 941, column: 43, scope: !2311, atomGroup: 1, atomRank: 2)
!2321 = !DILocation(line: 941, column: 14, scope: !2311, atomGroup: 1, atomRank: 1)
!2322 = !DILocation(line: 942, column: 12, scope: !2323)
!2323 = distinct !DILexicalBlock(scope: !2311, file: !71, line: 942, column: 9)
!2324 = !DILocation(line: 942, column: 18, scope: !2323)
!2325 = !DILocation(line: 942, column: 18, scope: !2323, atomGroup: 2, atomRank: 2)
!2326 = !DILocation(line: 942, column: 18, scope: !2323, atomGroup: 2, atomRank: 1)
!2327 = !DILocation(line: 943, column: 16, scope: !2328)
!2328 = distinct !DILexicalBlock(scope: !2329, file: !71, line: 943, column: 13)
!2329 = distinct !DILexicalBlock(scope: !2323, file: !71, line: 942, column: 26)
!2330 = !DILocation(line: 943, column: 21, scope: !2328, atomGroup: 3, atomRank: 2)
!2331 = !DILocation(line: 943, column: 21, scope: !2328, atomGroup: 3, atomRank: 1)
!2332 = !DILocation(line: 944, column: 20, scope: !2333, atomGroup: 4, atomRank: 2)
!2333 = distinct !DILexicalBlock(scope: !2328, file: !71, line: 943, column: 27)
!2334 = !DILocation(line: 944, column: 20, scope: !2333, atomGroup: 4, atomRank: 1)
!2335 = !DILocation(line: 948, column: 5, scope: !2329)
!2336 = !DILocation(line: 950, column: 1, scope: !2311, atomGroup: 7, atomRank: 1)
!2337 = distinct !DISubprogram(name: "EftBurst_InitRing", scope: !71, file: !71, line: 879, type: !176, scopeLine: 879, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2338, keyInstructions: true)
!2338 = !{!2339}
!2339 = !DILocalVariable(name: "p", arg: 1, scope: !2337, file: !71, line: 879, type: !178)
!2340 = !DILocation(line: 0, scope: !2337)
!2341 = !DILocation(line: 880, column: 8, scope: !2337)
!2342 = !DILocation(line: 880, column: 14, scope: !2337, atomGroup: 1, atomRank: 1)
!2343 = !DILocation(line: 881, column: 28, scope: !2337)
!2344 = !DILocation(line: 881, column: 37, scope: !2337)
!2345 = !DILocation(line: 881, column: 15, scope: !2337, atomGroup: 2, atomRank: 2)
!2346 = !DILocation(line: 881, column: 8, scope: !2337)
!2347 = !DILocation(line: 881, column: 12, scope: !2337, atomGroup: 2, atomRank: 1)
!2348 = !DILocation(line: 882, column: 8, scope: !2337)
!2349 = !DILocation(line: 882, column: 13, scope: !2337, atomGroup: 3, atomRank: 1)
!2350 = !DILocation(line: 883, column: 8, scope: !2337)
!2351 = !DILocation(line: 883, column: 16, scope: !2337, atomGroup: 4, atomRank: 1)
!2352 = !DILocation(line: 884, column: 8, scope: !2337)
!2353 = !DILocation(line: 884, column: 14, scope: !2337, atomGroup: 5, atomRank: 1)
!2354 = !DILocation(line: 885, column: 8, scope: !2337)
!2355 = !DILocation(line: 885, column: 14, scope: !2337, atomGroup: 6, atomRank: 1)
!2356 = !DILocation(line: 886, column: 8, scope: !2337)
!2357 = !DILocation(line: 886, column: 14, scope: !2337, atomGroup: 7, atomRank: 1)
!2358 = !DILocation(line: 887, column: 8, scope: !2337)
!2359 = !DILocation(line: 887, column: 13, scope: !2337, atomGroup: 8, atomRank: 1)
!2360 = !DILocation(line: 888, column: 5, scope: !2337)
!2361 = !DILocation(line: 889, column: 18, scope: !2337)
!2362 = !DILocation(line: 889, column: 5, scope: !2337)
!2363 = !DILocation(line: 890, column: 8, scope: !2337)
!2364 = !DILocation(line: 890, column: 15, scope: !2337, atomGroup: 9, atomRank: 1)
!2365 = !DILocation(line: 891, column: 8, scope: !2337)
!2366 = !DILocation(line: 891, column: 13, scope: !2337, atomGroup: 10, atomRank: 1)
!2367 = !DILocation(line: 892, column: 1, scope: !2337, atomGroup: 11, atomRank: 1)
!2368 = distinct !DISubprogram(name: "EftBurst_UpdateRing", scope: !71, file: !71, line: 1025, type: !1968, scopeLine: 1025, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2369, keyInstructions: true)
!2369 = !{!2370}
!2370 = !DILocalVariable(name: "p", arg: 1, scope: !2368, file: !71, line: 1025, type: !178)
!2371 = !DILocation(line: 0, scope: !2368)
!2372 = !DILocation(line: 1026, column: 36, scope: !2368)
!2373 = !DILocation(line: 1026, column: 5, scope: !2368)
!2374 = !DILocation(line: 1027, column: 5, scope: !2368)
!2375 = !DILocation(line: 1028, column: 25, scope: !2368)
!2376 = !DILocation(line: 1028, column: 38, scope: !2368)
!2377 = !DILocation(line: 1028, column: 33, scope: !2368)
!2378 = !DILocation(line: 1028, column: 16, scope: !2368)
!2379 = !DILocation(line: 1028, column: 46, scope: !2368)
!2380 = !DILocation(line: 1028, column: 44, scope: !2368, atomGroup: 1, atomRank: 2)
!2381 = !DILocation(line: 1028, column: 8, scope: !2368)
!2382 = !DILocation(line: 1029, column: 18, scope: !2383, atomGroup: 2, atomRank: 2)
!2383 = distinct !DILexicalBlock(scope: !2368, file: !71, line: 1029, column: 9)
!2384 = !DILocation(line: 1029, column: 18, scope: !2383, atomGroup: 2, atomRank: 1)
!2385 = !DILocation(line: 1032, column: 30, scope: !2368)
!2386 = !DILocation(line: 1032, column: 25, scope: !2368)
!2387 = !DILocation(line: 1032, column: 35, scope: !2368, atomGroup: 4, atomRank: 2)
!2388 = !DILocation(line: 1032, column: 14, scope: !2368, atomGroup: 4, atomRank: 1)
!2389 = !DILocation(line: 1033, column: 12, scope: !2390)
!2390 = distinct !DILexicalBlock(scope: !2368, file: !71, line: 1033, column: 9)
!2391 = !DILocation(line: 1033, column: 18, scope: !2390)
!2392 = !DILocation(line: 1033, column: 18, scope: !2390, atomGroup: 5, atomRank: 2)
!2393 = !DILocation(line: 1033, column: 18, scope: !2390, atomGroup: 5, atomRank: 1)
!2394 = !DILocation(line: 1034, column: 21, scope: !2395, atomGroup: 6, atomRank: 2)
!2395 = distinct !DILexicalBlock(scope: !2396, file: !71, line: 1034, column: 13)
!2396 = distinct !DILexicalBlock(scope: !2390, file: !71, line: 1033, column: 26)
!2397 = !DILocation(line: 1034, column: 21, scope: !2395, atomGroup: 6, atomRank: 1)
!2398 = !DILocation(line: 1035, column: 20, scope: !2399, atomGroup: 7, atomRank: 2)
!2399 = distinct !DILexicalBlock(scope: !2395, file: !71, line: 1034, column: 27)
!2400 = !DILocation(line: 1035, column: 20, scope: !2399, atomGroup: 7, atomRank: 1)
!2401 = !DILocation(line: 1039, column: 5, scope: !2396)
!2402 = !DILocation(line: 1041, column: 1, scope: !2368, atomGroup: 10, atomRank: 1)
!2403 = distinct !DISubprogram(name: "EftBurst_InitGlow", scope: !71, file: !71, line: 895, type: !176, scopeLine: 895, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2404, keyInstructions: true)
!2404 = !{!2405}
!2405 = !DILocalVariable(name: "p", arg: 1, scope: !2403, file: !71, line: 895, type: !178)
!2406 = !DILocation(line: 0, scope: !2403)
!2407 = !DILocation(line: 896, column: 5, scope: !2403)
!2408 = !DILocation(line: 897, column: 18, scope: !2403)
!2409 = !DILocation(line: 897, column: 5, scope: !2403)
!2410 = !DILocation(line: 898, column: 28, scope: !2403)
!2411 = !DILocation(line: 898, column: 37, scope: !2403)
!2412 = !DILocation(line: 898, column: 15, scope: !2403, atomGroup: 1, atomRank: 2)
!2413 = !DILocation(line: 898, column: 8, scope: !2403)
!2414 = !DILocation(line: 898, column: 12, scope: !2403, atomGroup: 1, atomRank: 1)
!2415 = !DILocation(line: 899, column: 8, scope: !2403)
!2416 = !DILocation(line: 899, column: 14, scope: !2403, atomGroup: 2, atomRank: 1)
!2417 = !DILocation(line: 900, column: 8, scope: !2403)
!2418 = !DILocation(line: 900, column: 14, scope: !2403, atomGroup: 3, atomRank: 1)
!2419 = !DILocation(line: 901, column: 16, scope: !2403)
!2420 = !DILocation(line: 901, column: 28, scope: !2403)
!2421 = !DILocation(line: 901, column: 35, scope: !2403, atomGroup: 4, atomRank: 2)
!2422 = !DILocation(line: 901, column: 8, scope: !2403)
!2423 = !DILocation(line: 901, column: 13, scope: !2403, atomGroup: 4, atomRank: 1)
!2424 = !DILocation(line: 902, column: 8, scope: !2403)
!2425 = !DILocation(line: 902, column: 16, scope: !2403, atomGroup: 5, atomRank: 1)
!2426 = !DILocation(line: 903, column: 14, scope: !2403, atomGroup: 6, atomRank: 1)
!2427 = !DILocation(line: 904, column: 8, scope: !2403)
!2428 = !DILocation(line: 904, column: 13, scope: !2403, atomGroup: 7, atomRank: 1)
!2429 = !DILocation(line: 905, column: 8, scope: !2403)
!2430 = !DILocation(line: 905, column: 15, scope: !2403, atomGroup: 8, atomRank: 1)
!2431 = !DILocation(line: 906, column: 1, scope: !2403, atomGroup: 9, atomRank: 1)
!2432 = distinct !DISubprogram(name: "EftBurst_UpdateGlow", scope: !71, file: !71, line: 1044, type: !1968, scopeLine: 1044, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2433, keyInstructions: true)
!2433 = !{!2434}
!2434 = !DILocalVariable(name: "p", arg: 1, scope: !2432, file: !71, line: 1044, type: !178)
!2435 = !DILocation(line: 0, scope: !2432)
!2436 = !DILocation(line: 1045, column: 36, scope: !2432)
!2437 = !DILocation(line: 1045, column: 5, scope: !2432)
!2438 = !DILocation(line: 1046, column: 5, scope: !2432)
!2439 = !DILocation(line: 1047, column: 8, scope: !2432)
!2440 = !DILocation(line: 1047, column: 14, scope: !2432)
!2441 = !DILocation(line: 1047, column: 14, scope: !2432, atomGroup: 1, atomRank: 2)
!2442 = !DILocation(line: 1047, column: 14, scope: !2432, atomGroup: 1, atomRank: 1)
!2443 = !DILocation(line: 1048, column: 12, scope: !2444)
!2444 = distinct !DILexicalBlock(scope: !2432, file: !71, line: 1048, column: 9)
!2445 = !DILocation(line: 1048, column: 18, scope: !2444)
!2446 = !DILocation(line: 1048, column: 18, scope: !2444, atomGroup: 2, atomRank: 2)
!2447 = !DILocation(line: 1048, column: 18, scope: !2444, atomGroup: 2, atomRank: 1)
!2448 = !DILocation(line: 1049, column: 16, scope: !2449)
!2449 = distinct !DILexicalBlock(scope: !2450, file: !71, line: 1049, column: 13)
!2450 = distinct !DILexicalBlock(scope: !2444, file: !71, line: 1048, column: 26)
!2451 = !DILocation(line: 1049, column: 21, scope: !2449, atomGroup: 3, atomRank: 2)
!2452 = !DILocation(line: 1049, column: 21, scope: !2449, atomGroup: 3, atomRank: 1)
!2453 = !DILocation(line: 1050, column: 20, scope: !2454, atomGroup: 4, atomRank: 2)
!2454 = distinct !DILexicalBlock(scope: !2449, file: !71, line: 1049, column: 27)
!2455 = !DILocation(line: 1050, column: 20, scope: !2454, atomGroup: 4, atomRank: 1)
!2456 = !DILocation(line: 1054, column: 5, scope: !2450)
!2457 = !DILocation(line: 1056, column: 1, scope: !2432, atomGroup: 7, atomRank: 1)
!2458 = distinct !DISubprogram(name: "EftBurst_UpdateDebris", scope: !71, file: !71, line: 1059, type: !1968, scopeLine: 1059, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2459, keyInstructions: true)
!2459 = !{!2460}
!2460 = !DILocalVariable(name: "p", arg: 1, scope: !2458, file: !71, line: 1059, type: !178)
!2461 = !DILocation(line: 0, scope: !2458)
!2462 = !DILocation(line: 1060, column: 36, scope: !2458)
!2463 = !DILocation(line: 1060, column: 5, scope: !2458)
!2464 = !DILocation(line: 1061, column: 5, scope: !2458)
!2465 = !DILocation(line: 1062, column: 19, scope: !2458)
!2466 = !DILocation(line: 1062, column: 24, scope: !2458)
!2467 = !DILocation(line: 1062, column: 34, scope: !2458)
!2468 = !DILocation(line: 1062, column: 29, scope: !2458, atomGroup: 1, atomRank: 2)
!2469 = !DILocation(line: 1062, column: 8, scope: !2458)
!2470 = !DILocation(line: 1063, column: 18, scope: !2471, atomGroup: 2, atomRank: 2)
!2471 = distinct !DILexicalBlock(scope: !2458, file: !71, line: 1063, column: 9)
!2472 = !DILocation(line: 1063, column: 18, scope: !2471, atomGroup: 2, atomRank: 1)
!2473 = !DILocation(line: 1066, column: 12, scope: !2474)
!2474 = distinct !DILexicalBlock(scope: !2458, file: !71, line: 1066, column: 9)
!2475 = !DILocation(line: 1066, column: 18, scope: !2474)
!2476 = !DILocation(line: 1066, column: 18, scope: !2474, atomGroup: 4, atomRank: 2)
!2477 = !DILocation(line: 1066, column: 18, scope: !2474, atomGroup: 4, atomRank: 1)
!2478 = !DILocation(line: 1067, column: 21, scope: !2479, atomGroup: 5, atomRank: 2)
!2479 = distinct !DILexicalBlock(scope: !2480, file: !71, line: 1067, column: 13)
!2480 = distinct !DILexicalBlock(scope: !2474, file: !71, line: 1066, column: 26)
!2481 = !DILocation(line: 1067, column: 21, scope: !2479, atomGroup: 5, atomRank: 1)
!2482 = !DILocation(line: 1068, column: 20, scope: !2483, atomGroup: 6, atomRank: 2)
!2483 = distinct !DILexicalBlock(scope: !2479, file: !71, line: 1067, column: 27)
!2484 = !DILocation(line: 1068, column: 20, scope: !2483, atomGroup: 6, atomRank: 1)
!2485 = !DILocation(line: 1072, column: 5, scope: !2480)
!2486 = !DILocation(line: 1074, column: 1, scope: !2458, atomGroup: 9, atomRank: 1)
!2487 = distinct !DISubprogram(name: "EftBurst_UpdateMove", scope: !71, file: !71, line: 1011, type: !1968, scopeLine: 1011, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2488, keyInstructions: true)
!2488 = !{!2489}
!2489 = !DILocalVariable(name: "p", arg: 1, scope: !2487, file: !71, line: 1011, type: !178)
!2490 = !DILocation(line: 0, scope: !2487)
!2491 = !DILocation(line: 1012, column: 36, scope: !2487)
!2492 = !DILocation(line: 1012, column: 5, scope: !2487)
!2493 = !DILocation(line: 1013, column: 5, scope: !2487)
!2494 = !DILocation(line: 1014, column: 12, scope: !2495)
!2495 = distinct !DILexicalBlock(scope: !2487, file: !71, line: 1014, column: 9)
!2496 = !DILocation(line: 1014, column: 18, scope: !2495)
!2497 = !DILocation(line: 1014, column: 18, scope: !2495, atomGroup: 1, atomRank: 2)
!2498 = !DILocation(line: 1014, column: 18, scope: !2495, atomGroup: 1, atomRank: 1)
!2499 = !DILocation(line: 1015, column: 16, scope: !2500)
!2500 = distinct !DILexicalBlock(scope: !2501, file: !71, line: 1015, column: 13)
!2501 = distinct !DILexicalBlock(scope: !2495, file: !71, line: 1014, column: 26)
!2502 = !DILocation(line: 1015, column: 21, scope: !2500, atomGroup: 2, atomRank: 2)
!2503 = !DILocation(line: 1015, column: 21, scope: !2500, atomGroup: 2, atomRank: 1)
!2504 = !DILocation(line: 1016, column: 20, scope: !2505, atomGroup: 3, atomRank: 2)
!2505 = distinct !DILexicalBlock(scope: !2500, file: !71, line: 1015, column: 27)
!2506 = !DILocation(line: 1016, column: 20, scope: !2505, atomGroup: 3, atomRank: 1)
!2507 = !DILocation(line: 1020, column: 5, scope: !2501)
!2508 = !DILocation(line: 1022, column: 1, scope: !2487, atomGroup: 6, atomRank: 1)
!2509 = distinct !DISubprogram(name: "EftBurstLayer_Init", scope: !71, file: !71, line: 1292, type: !165, scopeLine: 1292, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2510, keyInstructions: true)
!2510 = !{!2511}
!2511 = !DILocalVariable(name: "task", arg: 1, scope: !2509, file: !71, line: 1292, type: !160)
!2512 = !DILocation(line: 0, scope: !2509)
!2513 = !DILocation(line: 1293, column: 60, scope: !2509, atomGroup: 1, atomRank: 3)
!2514 = !DILocation(line: 1293, column: 60, scope: !2509, atomGroup: 1, atomRank: 2)
!2515 = !DILocation(line: 1293, column: 58, scope: !2509, atomGroup: 1, atomRank: 1)
!2516 = !DILocation(line: 1294, column: 62, scope: !2509, atomGroup: 2, atomRank: 1)
!2517 = !DILocation(line: 1295, column: 60, scope: !2509, atomGroup: 3, atomRank: 1)
!2518 = !DILocation(line: 1296, column: 1, scope: !2509, atomGroup: 4, atomRank: 1)
!2519 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !71, file: !71, line: 1119, type: !2520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2520 = !DISubroutineType(types: !2521)
!2521 = !{!160, !160, !19, !19}
!2522 = distinct !DISubprogram(name: "EftBurstLayer_Term", scope: !71, file: !71, line: 1299, type: !1057, scopeLine: 1299, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2523 = !DILocation(line: 1300, column: 1, scope: !2522, atomGroup: 1, atomRank: 1)
!2524 = distinct !DISubprogram(name: "EftBurstLayer_Update", scope: !71, file: !71, line: 1303, type: !1057, scopeLine: 1303, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2525, keyInstructions: true)
!2525 = !{!2526}
!2526 = !DILocalVariable(name: "arg", scope: !2524, file: !71, line: 1304, type: !19)
!2527 = distinct !DIAssignID()
!2528 = !DILocation(line: 0, scope: !2524)
!2529 = !DILocation(line: 1304, column: 5, scope: !2524)
!2530 = !DILocation(line: 1306, column: 57, scope: !2531)
!2531 = distinct !DILexicalBlock(scope: !2524, file: !71, line: 1306, column: 9)
!2532 = !DILocation(line: 1306, column: 66, scope: !2531, atomGroup: 1, atomRank: 2)
!2533 = !DILocation(line: 1306, column: 66, scope: !2531, atomGroup: 1, atomRank: 1)
!2534 = !DILocation(line: 1307, column: 13, scope: !2535, atomGroup: 2, atomRank: 1)
!2535 = distinct !DILexicalBlock(scope: !2531, file: !71, line: 1306, column: 72)
!2536 = distinct !DIAssignID()
!2537 = !DILocation(line: 1308, column: 77, scope: !2535)
!2538 = !DILocation(line: 1308, column: 29, scope: !2535)
!2539 = !DILocation(line: 1308, column: 9, scope: !2535)
!2540 = !DILocation(line: 1309, column: 66, scope: !2535, atomGroup: 3, atomRank: 1)
!2541 = !DILocation(line: 1310, column: 5, scope: !2535)
!2542 = !DILocation(line: 1311, column: 1, scope: !2524)
!2543 = !DILocation(line: 1311, column: 1, scope: !2524, atomGroup: 4, atomRank: 1)
!2544 = !DISubprogram(name: "BtlTaskList_AddTail", scope: !71, file: !71, line: 1120, type: !2545, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2545 = !DISubroutineType(types: !2546)
!2546 = !{!160, !160, !2547, !160}
!2547 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2548, size: 64)
!2548 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlTaskClass", file: !2549, line: 90, baseType: !2550)
!2549 = !DIFile(filename: "include/battle/btl_scene.h", directory: "/src")
!2550 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlTaskClass", file: !2549, line: 83, size: 192, elements: !2551)
!2551 = !{!2552, !2553, !2557, !2558, !2559, !2560}
!2552 = !DIDerivedType(tag: DW_TAG_member, name: "update", scope: !2550, file: !2549, line: 84, baseType: !164, size: 32)
!2553 = !DIDerivedType(tag: DW_TAG_member, name: "init", scope: !2550, file: !2549, line: 85, baseType: !2554, size: 32, offset: 32)
!2554 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2555, size: 32)
!2555 = !DISubroutineType(types: !2556)
!2556 = !{null, !160, !160}
!2557 = !DIDerivedType(tag: DW_TAG_member, name: "term", scope: !2550, file: !2549, line: 86, baseType: !164, size: 32, offset: 64)
!2558 = !DIDerivedType(tag: DW_TAG_member, name: "postUpdate", scope: !2550, file: !2549, line: 87, baseType: !164, size: 32, offset: 96)
!2559 = !DIDerivedType(tag: DW_TAG_member, name: "reset", scope: !2550, file: !2549, line: 88, baseType: !164, size: 32, offset: 128)
!2560 = !DIDerivedType(tag: DW_TAG_member, name: "draw", scope: !2550, file: !2549, line: 89, baseType: !164, size: 32, offset: 160)
!2561 = distinct !DISubprogram(name: "EftBurst_Init", scope: !71, file: !71, line: 1314, type: !1057, scopeLine: 1314, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2562, keyInstructions: true)
!2562 = !{!2563, !2564}
!2563 = !DILocalVariable(name: "i", scope: !2561, file: !71, line: 1315, type: !19)
!2564 = !DILocalVariable(name: "off", scope: !2561, file: !71, line: 1316, type: !19)
!2565 = !DILocation(line: 1318, column: 70, scope: !2561, atomGroup: 1, atomRank: 3)
!2566 = !DILocation(line: 1318, column: 70, scope: !2561, atomGroup: 1, atomRank: 2)
!2567 = !DILocation(line: 1318, column: 68, scope: !2561, atomGroup: 1, atomRank: 1)
!2568 = !DILocation(line: 1319, column: 5, scope: !2561)
!2569 = !DILocation(line: 1320, column: 60, scope: !2561, atomGroup: 2, atomRank: 1)
!2570 = !DILocation(line: 0, scope: !2561)
!2571 = !DILocation(line: 1321, column: 5, scope: !2561, atomGroup: 232, atomRank: 1)
!2572 = !DILocation(line: 1322, column: 39, scope: !2573)
!2573 = distinct !DILexicalBlock(scope: !2574, file: !71, line: 1321, column: 69)
!2574 = distinct !DILexicalBlock(scope: !2561, file: !71, line: 1321, column: 5)
!2575 = !DILocation(line: 1322, column: 101, scope: !2573)
!2576 = !DILocation(line: 1322, column: 107, scope: !2573)
!2577 = !DILocation(line: 1322, column: 16, scope: !2573)
!2578 = !DILocation(line: 1322, column: 9, scope: !2573)
!2579 = !DILocation(line: 1321, column: 36, scope: !2574, atomGroup: 7, atomRank: 2)
!2580 = !DILocation(line: 1321, column: 44, scope: !2574, atomGroup: 8, atomRank: 3)
!2581 = !DILocation(line: 1321, column: 28, scope: !2574, atomGroup: 5, atomRank: 1)
!2582 = !DILocation(line: 1321, column: 5, scope: !2561, atomGroup: 6, atomRank: 1)
!2583 = distinct !{!2583, !2584, !2585}
!2584 = !DILocation(line: 1321, column: 5, scope: !2561)
!2585 = !DILocation(line: 1323, column: 5, scope: !2561)
!2586 = !DILocation(line: 1324, column: 6, scope: !2561)
!2587 = !DILocation(line: 1324, column: 69, scope: !2561)
!2588 = !DILocation(line: 1324, column: 78, scope: !2561, atomGroup: 10, atomRank: 1)
!2589 = !DILocation(line: 1325, column: 6, scope: !2561)
!2590 = !DILocation(line: 1325, column: 69, scope: !2561)
!2591 = !DILocation(line: 1325, column: 74, scope: !2561, atomGroup: 11, atomRank: 1)
!2592 = !DILocation(line: 1326, column: 6, scope: !2561)
!2593 = !DILocation(line: 1326, column: 69, scope: !2561)
!2594 = !DILocation(line: 1326, column: 75, scope: !2561, atomGroup: 12, atomRank: 1)
!2595 = !DILocation(line: 1327, column: 6, scope: !2561)
!2596 = !DILocation(line: 1327, column: 69, scope: !2561)
!2597 = !DILocation(line: 1327, column: 76, scope: !2561, atomGroup: 13, atomRank: 1)
!2598 = !DILocation(line: 1328, column: 134, scope: !2561, atomGroup: 14, atomRank: 3)
!2599 = !DILocation(line: 1328, column: 81, scope: !2561, atomGroup: 14, atomRank: 2)
!2600 = !DILocation(line: 1328, column: 6, scope: !2561)
!2601 = !DILocation(line: 1328, column: 69, scope: !2561)
!2602 = !DILocation(line: 1328, column: 79, scope: !2561, atomGroup: 14, atomRank: 1)
!2603 = !DILocation(line: 1329, column: 6, scope: !2561)
!2604 = !DILocation(line: 1329, column: 5, scope: !2561)
!2605 = !DILocation(line: 1329, column: 79, scope: !2561, atomGroup: 15, atomRank: 1)
!2606 = !DILocation(line: 1330, column: 6, scope: !2561)
!2607 = !DILocation(line: 1330, column: 5, scope: !2561)
!2608 = !DILocation(line: 1330, column: 79, scope: !2561, atomGroup: 16, atomRank: 1)
!2609 = !DILocation(line: 1331, column: 19, scope: !2561)
!2610 = !DILocation(line: 1331, column: 82, scope: !2561)
!2611 = !DILocation(line: 1331, column: 18, scope: !2561)
!2612 = !DILocation(line: 1331, column: 5, scope: !2561)
!2613 = !DILocation(line: 1332, column: 5, scope: !2561)
!2614 = !DILocation(line: 1333, column: 1, scope: !2561, atomGroup: 17, atomRank: 1)
!2615 = !DISubprogram(name: "Heap_Alloc", scope: !71, file: !71, line: 1111, type: !2616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2616 = !DISubroutineType(types: !2617)
!2617 = !{!160, !19, !30, !19, !19}
!2618 = !DISubprogram(name: "EftCam_Start", scope: !71, file: !71, line: 1122, type: !2619, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2619 = !DISubroutineType(types: !2620)
!2620 = !{null, !1583}
!2621 = !DISubprogram(name: "EftCam_SetHold", scope: !71, file: !71, line: 1123, type: !2622, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2622 = !DISubroutineType(types: !2623)
!2623 = !{null, !19}
!2624 = distinct !DISubprogram(name: "EftBurst_Term", scope: !71, file: !71, line: 1336, type: !1057, scopeLine: 1336, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2625 = !DILocation(line: 1337, column: 10, scope: !2626)
!2626 = distinct !DILexicalBlock(scope: !2624, file: !71, line: 1337, column: 9)
!2627 = !DILocation(line: 1337, column: 72, scope: !2626, atomGroup: 1, atomRank: 2)
!2628 = !DILocation(line: 1337, column: 72, scope: !2626, atomGroup: 1, atomRank: 1)
!2629 = !DILocation(line: 1338, column: 19, scope: !2630)
!2630 = distinct !DILexicalBlock(scope: !2626, file: !71, line: 1337, column: 78)
!2631 = !DILocation(line: 1338, column: 9, scope: !2630)
!2632 = !DILocation(line: 1339, column: 72, scope: !2630, atomGroup: 2, atomRank: 1)
!2633 = !DILocation(line: 1340, column: 5, scope: !2630)
!2634 = !DILocation(line: 1341, column: 1, scope: !2624, atomGroup: 3, atomRank: 1)
!2635 = !DISubprogram(name: "Heap_Free", scope: !71, file: !71, line: 1112, type: !165, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2636 = distinct !DISubprogram(name: "EftBurst_Update", scope: !71, file: !71, line: 1354, type: !165, scopeLine: 1354, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2637, keyInstructions: true)
!2637 = !{!2638, !2639, !2640, !2641, !2645, !2647, !2651, !2657, !2661, !2667, !2673, !2677, !2681, !2683}
!2638 = !DILocalVariable(name: "task", arg: 1, scope: !2636, file: !71, line: 1354, type: !160)
!2639 = !DILocalVariable(name: "i", scope: !2636, file: !71, line: 1355, type: !19)
!2640 = !DILocalVariable(name: "j", scope: !2636, file: !71, line: 1356, type: !19)
!2641 = !DILocalVariable(name: "part", scope: !2642, file: !71, line: 1368, type: !149)
!2642 = distinct !DILexicalBlock(scope: !2643, file: !71, line: 1367, column: 9)
!2643 = distinct !DILexicalBlock(scope: !2644, file: !71, line: 1366, column: 85)
!2644 = distinct !DILexicalBlock(scope: !2636, file: !71, line: 1366, column: 9)
!2645 = !DILocalVariable(name: "part", scope: !2646, file: !71, line: 1378, type: !149)
!2646 = distinct !DILexicalBlock(scope: !2643, file: !71, line: 1377, column: 9)
!2647 = !DILocalVariable(name: "part", scope: !2648, file: !71, line: 1390, type: !149)
!2648 = distinct !DILexicalBlock(scope: !2649, file: !71, line: 1389, column: 9)
!2649 = distinct !DILexicalBlock(scope: !2650, file: !71, line: 1388, column: 85)
!2650 = distinct !DILexicalBlock(scope: !2636, file: !71, line: 1388, column: 9)
!2651 = !DILocalVariable(name: "part", scope: !2652, file: !71, line: 1401, type: !149)
!2652 = distinct !DILexicalBlock(scope: !2653, file: !71, line: 1400, column: 13)
!2653 = distinct !DILexicalBlock(scope: !2654, file: !71, line: 1399, column: 35)
!2654 = distinct !DILexicalBlock(scope: !2655, file: !71, line: 1399, column: 9)
!2655 = distinct !DILexicalBlock(scope: !2656, file: !71, line: 1398, column: 86)
!2656 = distinct !DILexicalBlock(scope: !2636, file: !71, line: 1398, column: 9)
!2657 = !DILocalVariable(name: "part", scope: !2658, file: !71, line: 1411, type: !149)
!2658 = distinct !DILexicalBlock(scope: !2659, file: !71, line: 1410, column: 9)
!2659 = distinct !DILexicalBlock(scope: !2660, file: !71, line: 1409, column: 86)
!2660 = distinct !DILexicalBlock(scope: !2636, file: !71, line: 1409, column: 9)
!2661 = !DILocalVariable(name: "part", scope: !2662, file: !71, line: 1424, type: !149)
!2662 = distinct !DILexicalBlock(scope: !2663, file: !71, line: 1423, column: 13)
!2663 = distinct !DILexicalBlock(scope: !2664, file: !71, line: 1422, column: 16)
!2664 = distinct !DILexicalBlock(scope: !2665, file: !71, line: 1420, column: 13)
!2665 = distinct !DILexicalBlock(scope: !2666, file: !71, line: 1419, column: 85)
!2666 = distinct !DILexicalBlock(scope: !2636, file: !71, line: 1419, column: 9)
!2667 = !DILocalVariable(name: "part", scope: !2668, file: !71, line: 1436, type: !149)
!2668 = distinct !DILexicalBlock(scope: !2669, file: !71, line: 1435, column: 13)
!2669 = distinct !DILexicalBlock(scope: !2670, file: !71, line: 1434, column: 34)
!2670 = distinct !DILexicalBlock(scope: !2671, file: !71, line: 1434, column: 9)
!2671 = distinct !DILexicalBlock(scope: !2672, file: !71, line: 1433, column: 86)
!2672 = distinct !DILexicalBlock(scope: !2636, file: !71, line: 1433, column: 9)
!2673 = !DILocalVariable(name: "part", scope: !2674, file: !71, line: 1445, type: !149)
!2674 = distinct !DILexicalBlock(scope: !2675, file: !71, line: 1444, column: 13)
!2675 = distinct !DILexicalBlock(scope: !2676, file: !71, line: 1443, column: 34)
!2676 = distinct !DILexicalBlock(scope: !2671, file: !71, line: 1443, column: 9)
!2677 = !DILocalVariable(name: "part", scope: !2678, file: !71, line: 1455, type: !149)
!2678 = distinct !DILexicalBlock(scope: !2679, file: !71, line: 1454, column: 9)
!2679 = distinct !DILexicalBlock(scope: !2680, file: !71, line: 1453, column: 86)
!2680 = distinct !DILexicalBlock(scope: !2636, file: !71, line: 1453, column: 9)
!2681 = !DILocalVariable(name: "part", scope: !2682, file: !71, line: 1462, type: !149)
!2682 = distinct !DILexicalBlock(scope: !2679, file: !71, line: 1461, column: 9)
!2683 = !DILocalVariable(name: "part", scope: !2684, file: !71, line: 1488, type: !149)
!2684 = distinct !DILexicalBlock(scope: !2636, file: !71, line: 1487, column: 5)
!2685 = !DILocation(line: 0, scope: !2636)
!2686 = !DILocation(line: 1358, column: 57, scope: !2687)
!2687 = distinct !DILexicalBlock(scope: !2636, file: !71, line: 1358, column: 9)
!2688 = !DILocation(line: 1358, column: 64, scope: !2687, atomGroup: 1, atomRank: 2)
!2689 = !DILocation(line: 1358, column: 64, scope: !2687, atomGroup: 1, atomRank: 1)
!2690 = !DILocation(line: 1359, column: 9, scope: !2691)
!2691 = distinct !DILexicalBlock(scope: !2687, file: !71, line: 1358, column: 70)
!2692 = !DILocation(line: 1360, column: 9, scope: !2691)
!2693 = !DILocation(line: 1361, column: 9, scope: !2691, atomGroup: 2, atomRank: 1)
!2694 = !DILocation(line: 1363, column: 9, scope: !2695)
!2695 = distinct !DILexicalBlock(scope: !2636, file: !71, line: 1363, column: 9)
!2696 = !DILocation(line: 1363, column: 27, scope: !2695)
!2697 = !DILocation(line: 1363, column: 33, scope: !2695)
!2698 = !DILocation(line: 1363, column: 33, scope: !2695, atomGroup: 3, atomRank: 2)
!2699 = !DILocation(line: 1363, column: 33, scope: !2695, atomGroup: 3, atomRank: 1)
!2700 = !DILocation(line: 1366, column: 10, scope: !2644)
!2701 = !DILocation(line: 1366, column: 73, scope: !2644)
!2702 = !DILocation(line: 1366, column: 79, scope: !2644, atomGroup: 5, atomRank: 2)
!2703 = !DILocation(line: 1366, column: 79, scope: !2644, atomGroup: 5, atomRank: 1)
!2704 = !DILocation(line: 1368, column: 50, scope: !2642, atomGroup: 6, atomRank: 2)
!2705 = !DILocation(line: 0, scope: !2642)
!2706 = !DILocation(line: 1370, column: 22, scope: !2707, atomGroup: 7, atomRank: 2)
!2707 = distinct !DILexicalBlock(scope: !2642, file: !71, line: 1370, column: 17)
!2708 = !DILocation(line: 1370, column: 22, scope: !2707, atomGroup: 7, atomRank: 1)
!2709 = !DILocation(line: 1371, column: 171, scope: !2710)
!2710 = distinct !DILexicalBlock(scope: !2707, file: !71, line: 1370, column: 28)
!2711 = !DILocation(line: 0, scope: !2337, inlinedAt: !2712)
!2712 = distinct !DILocation(line: 1371, column: 17, scope: !2710)
!2713 = !DILocation(line: 880, column: 8, scope: !2337, inlinedAt: !2712)
!2714 = !DILocation(line: 880, column: 14, scope: !2337, inlinedAt: !2712, atomGroup: 1, atomRank: 1)
!2715 = !DILocation(line: 881, column: 28, scope: !2337, inlinedAt: !2712)
!2716 = !DILocation(line: 881, column: 37, scope: !2337, inlinedAt: !2712)
!2717 = !DILocation(line: 881, column: 15, scope: !2337, inlinedAt: !2712, atomGroup: 2, atomRank: 2)
!2718 = !DILocation(line: 881, column: 8, scope: !2337, inlinedAt: !2712)
!2719 = !DILocation(line: 881, column: 12, scope: !2337, inlinedAt: !2712, atomGroup: 2, atomRank: 1)
!2720 = !DILocation(line: 882, column: 8, scope: !2337, inlinedAt: !2712)
!2721 = !DILocation(line: 882, column: 13, scope: !2337, inlinedAt: !2712, atomGroup: 3, atomRank: 1)
!2722 = !DILocation(line: 883, column: 8, scope: !2337, inlinedAt: !2712)
!2723 = !DILocation(line: 883, column: 16, scope: !2337, inlinedAt: !2712, atomGroup: 4, atomRank: 1)
!2724 = !DILocation(line: 884, column: 8, scope: !2337, inlinedAt: !2712)
!2725 = !DILocation(line: 884, column: 14, scope: !2337, inlinedAt: !2712, atomGroup: 5, atomRank: 1)
!2726 = !DILocation(line: 885, column: 8, scope: !2337, inlinedAt: !2712)
!2727 = !DILocation(line: 885, column: 14, scope: !2337, inlinedAt: !2712, atomGroup: 6, atomRank: 1)
!2728 = !DILocation(line: 886, column: 8, scope: !2337, inlinedAt: !2712)
!2729 = !DILocation(line: 886, column: 14, scope: !2337, inlinedAt: !2712, atomGroup: 7, atomRank: 1)
!2730 = !DILocation(line: 887, column: 8, scope: !2337, inlinedAt: !2712)
!2731 = !DILocation(line: 887, column: 13, scope: !2337, inlinedAt: !2712, atomGroup: 8, atomRank: 1)
!2732 = !DILocation(line: 888, column: 5, scope: !2337, inlinedAt: !2712)
!2733 = !DILocation(line: 889, column: 18, scope: !2337, inlinedAt: !2712)
!2734 = !DILocation(line: 889, column: 5, scope: !2337, inlinedAt: !2712)
!2735 = !DILocation(line: 890, column: 8, scope: !2337, inlinedAt: !2712)
!2736 = !DILocation(line: 890, column: 15, scope: !2337, inlinedAt: !2712, atomGroup: 9, atomRank: 1)
!2737 = !DILocation(line: 891, column: 8, scope: !2337, inlinedAt: !2712)
!2738 = !DILocation(line: 891, column: 13, scope: !2337, inlinedAt: !2712, atomGroup: 10, atomRank: 1)
!2739 = !DILocation(line: 1372, column: 23, scope: !2710)
!2740 = !DILocation(line: 1372, column: 29, scope: !2710)
!2741 = !DILocation(line: 1372, column: 29, scope: !2710, atomGroup: 8, atomRank: 2)
!2742 = !DILocation(line: 1372, column: 29, scope: !2710, atomGroup: 8, atomRank: 1)
!2743 = !DILocation(line: 1373, column: 23, scope: !2710)
!2744 = !DILocation(line: 1373, column: 28, scope: !2710, atomGroup: 9, atomRank: 1)
!2745 = !DILocation(line: 1374, column: 23, scope: !2710)
!2746 = !DILocation(line: 1374, column: 29, scope: !2710, atomGroup: 10, atomRank: 1)
!2747 = !DILocation(line: 1375, column: 13, scope: !2710)
!2748 = !DILocation(line: 1378, column: 50, scope: !2646, atomGroup: 11, atomRank: 2)
!2749 = !DILocation(line: 0, scope: !2646)
!2750 = !DILocation(line: 1380, column: 22, scope: !2751, atomGroup: 12, atomRank: 2)
!2751 = distinct !DILexicalBlock(scope: !2646, file: !71, line: 1380, column: 17)
!2752 = !DILocation(line: 1380, column: 22, scope: !2751, atomGroup: 12, atomRank: 1)
!2753 = !DILocation(line: 1381, column: 171, scope: !2754)
!2754 = distinct !DILexicalBlock(scope: !2751, file: !71, line: 1380, column: 28)
!2755 = !DILocation(line: 0, scope: !2337, inlinedAt: !2756)
!2756 = distinct !DILocation(line: 1381, column: 17, scope: !2754)
!2757 = !DILocation(line: 880, column: 8, scope: !2337, inlinedAt: !2756)
!2758 = !DILocation(line: 880, column: 14, scope: !2337, inlinedAt: !2756, atomGroup: 1, atomRank: 1)
!2759 = !DILocation(line: 881, column: 28, scope: !2337, inlinedAt: !2756)
!2760 = !DILocation(line: 881, column: 37, scope: !2337, inlinedAt: !2756)
!2761 = !DILocation(line: 881, column: 15, scope: !2337, inlinedAt: !2756, atomGroup: 2, atomRank: 2)
!2762 = !DILocation(line: 881, column: 8, scope: !2337, inlinedAt: !2756)
!2763 = !DILocation(line: 881, column: 12, scope: !2337, inlinedAt: !2756, atomGroup: 2, atomRank: 1)
!2764 = !DILocation(line: 882, column: 8, scope: !2337, inlinedAt: !2756)
!2765 = !DILocation(line: 882, column: 13, scope: !2337, inlinedAt: !2756, atomGroup: 3, atomRank: 1)
!2766 = !DILocation(line: 883, column: 8, scope: !2337, inlinedAt: !2756)
!2767 = !DILocation(line: 883, column: 16, scope: !2337, inlinedAt: !2756, atomGroup: 4, atomRank: 1)
!2768 = !DILocation(line: 884, column: 8, scope: !2337, inlinedAt: !2756)
!2769 = !DILocation(line: 884, column: 14, scope: !2337, inlinedAt: !2756, atomGroup: 5, atomRank: 1)
!2770 = !DILocation(line: 885, column: 8, scope: !2337, inlinedAt: !2756)
!2771 = !DILocation(line: 885, column: 14, scope: !2337, inlinedAt: !2756, atomGroup: 6, atomRank: 1)
!2772 = !DILocation(line: 886, column: 8, scope: !2337, inlinedAt: !2756)
!2773 = !DILocation(line: 886, column: 14, scope: !2337, inlinedAt: !2756, atomGroup: 7, atomRank: 1)
!2774 = !DILocation(line: 887, column: 8, scope: !2337, inlinedAt: !2756)
!2775 = !DILocation(line: 887, column: 13, scope: !2337, inlinedAt: !2756, atomGroup: 8, atomRank: 1)
!2776 = !DILocation(line: 888, column: 5, scope: !2337, inlinedAt: !2756)
!2777 = !DILocation(line: 889, column: 18, scope: !2337, inlinedAt: !2756)
!2778 = !DILocation(line: 889, column: 5, scope: !2337, inlinedAt: !2756)
!2779 = !DILocation(line: 890, column: 8, scope: !2337, inlinedAt: !2756)
!2780 = !DILocation(line: 890, column: 15, scope: !2337, inlinedAt: !2756, atomGroup: 9, atomRank: 1)
!2781 = !DILocation(line: 891, column: 8, scope: !2337, inlinedAt: !2756)
!2782 = !DILocation(line: 891, column: 13, scope: !2337, inlinedAt: !2756, atomGroup: 10, atomRank: 1)
!2783 = !DILocation(line: 1382, column: 23, scope: !2754)
!2784 = !DILocation(line: 1382, column: 29, scope: !2754)
!2785 = !DILocation(line: 1382, column: 29, scope: !2754, atomGroup: 13, atomRank: 2)
!2786 = !DILocation(line: 1382, column: 29, scope: !2754, atomGroup: 13, atomRank: 1)
!2787 = !DILocation(line: 1383, column: 23, scope: !2754)
!2788 = !DILocation(line: 1383, column: 28, scope: !2754, atomGroup: 14, atomRank: 1)
!2789 = !DILocation(line: 1384, column: 23, scope: !2754)
!2790 = !DILocation(line: 1384, column: 29, scope: !2754, atomGroup: 15, atomRank: 1)
!2791 = !DILocation(line: 1385, column: 13, scope: !2754)
!2792 = !DILocation(line: 1388, column: 10, scope: !2650)
!2793 = !DILocation(line: 1388, column: 73, scope: !2650)
!2794 = !DILocation(line: 1388, column: 79, scope: !2650, atomGroup: 16, atomRank: 2)
!2795 = !DILocation(line: 1388, column: 79, scope: !2650, atomGroup: 16, atomRank: 1)
!2796 = !DILocation(line: 1390, column: 50, scope: !2648, atomGroup: 17, atomRank: 2)
!2797 = !DILocation(line: 0, scope: !2648)
!2798 = !DILocation(line: 1392, column: 22, scope: !2799, atomGroup: 18, atomRank: 2)
!2799 = distinct !DILexicalBlock(scope: !2648, file: !71, line: 1392, column: 17)
!2800 = !DILocation(line: 1392, column: 22, scope: !2799, atomGroup: 18, atomRank: 1)
!2801 = !DILocation(line: 1393, column: 173, scope: !2802)
!2802 = distinct !DILexicalBlock(scope: !2799, file: !71, line: 1392, column: 28)
!2803 = !DILocation(line: 0, scope: !2283, inlinedAt: !2804)
!2804 = distinct !DILocation(line: 1393, column: 17, scope: !2802)
!2805 = !DILocation(line: 865, column: 8, scope: !2283, inlinedAt: !2804)
!2806 = !DILocation(line: 865, column: 14, scope: !2283, inlinedAt: !2804, atomGroup: 1, atomRank: 1)
!2807 = !DILocation(line: 866, column: 28, scope: !2283, inlinedAt: !2804)
!2808 = !DILocation(line: 866, column: 37, scope: !2283, inlinedAt: !2804)
!2809 = !DILocation(line: 866, column: 8, scope: !2283, inlinedAt: !2804)
!2810 = !DILocation(line: 866, column: 12, scope: !2283, inlinedAt: !2804, atomGroup: 2, atomRank: 1)
!2811 = !DILocation(line: 867, column: 8, scope: !2283, inlinedAt: !2804)
!2812 = !DILocation(line: 867, column: 13, scope: !2283, inlinedAt: !2804, atomGroup: 3, atomRank: 1)
!2813 = !DILocation(line: 868, column: 8, scope: !2283, inlinedAt: !2804)
!2814 = !DILocation(line: 868, column: 16, scope: !2283, inlinedAt: !2804, atomGroup: 4, atomRank: 1)
!2815 = !DILocation(line: 869, column: 8, scope: !2283, inlinedAt: !2804)
!2816 = !DILocation(line: 869, column: 14, scope: !2283, inlinedAt: !2804, atomGroup: 5, atomRank: 1)
!2817 = !DILocation(line: 870, column: 5, scope: !2283, inlinedAt: !2804)
!2818 = !DILocation(line: 871, column: 18, scope: !2283, inlinedAt: !2804)
!2819 = !DILocation(line: 871, column: 5, scope: !2283, inlinedAt: !2804)
!2820 = !DILocation(line: 873, column: 8, scope: !2283, inlinedAt: !2804)
!2821 = !DILocation(line: 873, column: 14, scope: !2283, inlinedAt: !2804, atomGroup: 7, atomRank: 1)
!2822 = !DILocation(line: 874, column: 8, scope: !2283, inlinedAt: !2804)
!2823 = !DILocation(line: 874, column: 15, scope: !2283, inlinedAt: !2804, atomGroup: 8, atomRank: 1)
!2824 = !DILocation(line: 875, column: 8, scope: !2283, inlinedAt: !2804)
!2825 = !DILocation(line: 875, column: 13, scope: !2283, inlinedAt: !2804, atomGroup: 9, atomRank: 1)
!2826 = !DILocation(line: 1394, column: 23, scope: !2802)
!2827 = !DILocation(line: 1394, column: 29, scope: !2802, atomGroup: 19, atomRank: 1)
!2828 = !DILocation(line: 1395, column: 13, scope: !2802)
!2829 = !DILocation(line: 1398, column: 10, scope: !2656)
!2830 = !DILocation(line: 1398, column: 73, scope: !2656)
!2831 = !DILocation(line: 1398, column: 79, scope: !2656, atomGroup: 20, atomRank: 2)
!2832 = !DILocation(line: 1398, column: 79, scope: !2656, atomGroup: 20, atomRank: 1)
!2833 = !DILocation(line: 1401, column: 54, scope: !2652, atomGroup: 24, atomRank: 2)
!2834 = !DILocation(line: 0, scope: !2652)
!2835 = !DILocation(line: 1403, column: 26, scope: !2836, atomGroup: 25, atomRank: 2)
!2836 = distinct !DILexicalBlock(scope: !2652, file: !71, line: 1403, column: 21)
!2837 = !DILocation(line: 1403, column: 26, scope: !2836, atomGroup: 25, atomRank: 1)
!2838 = !DILocation(line: 1404, column: 179, scope: !2839)
!2839 = distinct !DILexicalBlock(scope: !2836, file: !71, line: 1403, column: 32)
!2840 = !DILocation(line: 1404, column: 21, scope: !2839)
!2841 = !DILocation(line: 1405, column: 17, scope: !2839)
!2842 = !DILocation(line: 1399, column: 31, scope: !2654, atomGroup: 26, atomRank: 2)
!2843 = !DILocation(line: 1399, column: 23, scope: !2654, atomGroup: 22, atomRank: 1)
!2844 = !DILocation(line: 1399, column: 9, scope: !2655, atomGroup: 23, atomRank: 1)
!2845 = distinct !{!2845, !2846, !2847}
!2846 = !DILocation(line: 1399, column: 9, scope: !2655)
!2847 = !DILocation(line: 1407, column: 9, scope: !2655)
!2848 = !DILocation(line: 1409, column: 10, scope: !2660)
!2849 = !DILocation(line: 1409, column: 73, scope: !2660)
!2850 = !DILocation(line: 1409, column: 79, scope: !2660, atomGroup: 28, atomRank: 2)
!2851 = !DILocation(line: 1409, column: 79, scope: !2660, atomGroup: 28, atomRank: 1)
!2852 = !DILocation(line: 1411, column: 50, scope: !2658, atomGroup: 29, atomRank: 2)
!2853 = !DILocation(line: 0, scope: !2658)
!2854 = !DILocation(line: 1413, column: 22, scope: !2855, atomGroup: 30, atomRank: 2)
!2855 = distinct !DILexicalBlock(scope: !2658, file: !71, line: 1413, column: 17)
!2856 = !DILocation(line: 1413, column: 22, scope: !2855, atomGroup: 30, atomRank: 1)
!2857 = !DILocation(line: 1414, column: 173, scope: !2858)
!2858 = distinct !DILexicalBlock(scope: !2855, file: !71, line: 1413, column: 28)
!2859 = !DILocation(line: 0, scope: !2283, inlinedAt: !2860)
!2860 = distinct !DILocation(line: 1414, column: 17, scope: !2858)
!2861 = !DILocation(line: 865, column: 8, scope: !2283, inlinedAt: !2860)
!2862 = !DILocation(line: 865, column: 14, scope: !2283, inlinedAt: !2860, atomGroup: 1, atomRank: 1)
!2863 = !DILocation(line: 866, column: 28, scope: !2283, inlinedAt: !2860)
!2864 = !DILocation(line: 866, column: 37, scope: !2283, inlinedAt: !2860)
!2865 = !DILocation(line: 866, column: 8, scope: !2283, inlinedAt: !2860)
!2866 = !DILocation(line: 866, column: 12, scope: !2283, inlinedAt: !2860, atomGroup: 2, atomRank: 1)
!2867 = !DILocation(line: 867, column: 8, scope: !2283, inlinedAt: !2860)
!2868 = !DILocation(line: 867, column: 13, scope: !2283, inlinedAt: !2860, atomGroup: 3, atomRank: 1)
!2869 = !DILocation(line: 868, column: 8, scope: !2283, inlinedAt: !2860)
!2870 = !DILocation(line: 868, column: 16, scope: !2283, inlinedAt: !2860, atomGroup: 4, atomRank: 1)
!2871 = !DILocation(line: 869, column: 8, scope: !2283, inlinedAt: !2860)
!2872 = !DILocation(line: 869, column: 14, scope: !2283, inlinedAt: !2860, atomGroup: 5, atomRank: 1)
!2873 = !DILocation(line: 870, column: 5, scope: !2283, inlinedAt: !2860)
!2874 = !DILocation(line: 871, column: 18, scope: !2283, inlinedAt: !2860)
!2875 = !DILocation(line: 871, column: 5, scope: !2283, inlinedAt: !2860)
!2876 = !DILocation(line: 873, column: 8, scope: !2283, inlinedAt: !2860)
!2877 = !DILocation(line: 873, column: 14, scope: !2283, inlinedAt: !2860, atomGroup: 7, atomRank: 1)
!2878 = !DILocation(line: 874, column: 8, scope: !2283, inlinedAt: !2860)
!2879 = !DILocation(line: 874, column: 15, scope: !2283, inlinedAt: !2860, atomGroup: 8, atomRank: 1)
!2880 = !DILocation(line: 875, column: 8, scope: !2283, inlinedAt: !2860)
!2881 = !DILocation(line: 875, column: 13, scope: !2283, inlinedAt: !2860, atomGroup: 9, atomRank: 1)
!2882 = !DILocation(line: 1415, column: 23, scope: !2858)
!2883 = !DILocation(line: 1415, column: 29, scope: !2858, atomGroup: 31, atomRank: 1)
!2884 = !DILocation(line: 1416, column: 13, scope: !2858)
!2885 = !DILocation(line: 1419, column: 10, scope: !2666)
!2886 = !DILocation(line: 1419, column: 73, scope: !2666)
!2887 = !DILocation(line: 1419, column: 79, scope: !2666, atomGroup: 32, atomRank: 2)
!2888 = !DILocation(line: 1419, column: 79, scope: !2666, atomGroup: 32, atomRank: 1)
!2889 = !DILocation(line: 1420, column: 77, scope: !2664)
!2890 = !DILocation(line: 1420, column: 87, scope: !2664, atomGroup: 33, atomRank: 2)
!2891 = !DILocation(line: 1420, column: 87, scope: !2664, atomGroup: 33, atomRank: 1)
!2892 = !DILocation(line: 1421, column: 86, scope: !2893, atomGroup: 34, atomRank: 2)
!2893 = distinct !DILexicalBlock(scope: !2664, file: !71, line: 1420, column: 93)
!2894 = !DILocation(line: 1421, column: 86, scope: !2893, atomGroup: 34, atomRank: 1)
!2895 = !DILocation(line: 1422, column: 9, scope: !2893)
!2896 = !DILocation(line: 1424, column: 54, scope: !2662, atomGroup: 35, atomRank: 2)
!2897 = !DILocation(line: 0, scope: !2662)
!2898 = !DILocation(line: 1426, column: 26, scope: !2899, atomGroup: 36, atomRank: 2)
!2899 = distinct !DILexicalBlock(scope: !2662, file: !71, line: 1426, column: 21)
!2900 = !DILocation(line: 1426, column: 26, scope: !2899, atomGroup: 36, atomRank: 1)
!2901 = !DILocation(line: 1427, column: 175, scope: !2902)
!2902 = distinct !DILexicalBlock(scope: !2899, file: !71, line: 1426, column: 32)
!2903 = !DILocation(line: 0, scope: !2403, inlinedAt: !2904)
!2904 = distinct !DILocation(line: 1427, column: 21, scope: !2902)
!2905 = !DILocation(line: 896, column: 5, scope: !2403, inlinedAt: !2904)
!2906 = !DILocation(line: 897, column: 18, scope: !2403, inlinedAt: !2904)
!2907 = !DILocation(line: 897, column: 5, scope: !2403, inlinedAt: !2904)
!2908 = !DILocation(line: 898, column: 28, scope: !2403, inlinedAt: !2904)
!2909 = !DILocation(line: 898, column: 37, scope: !2403, inlinedAt: !2904)
!2910 = !DILocation(line: 898, column: 15, scope: !2403, inlinedAt: !2904, atomGroup: 1, atomRank: 2)
!2911 = !DILocation(line: 898, column: 8, scope: !2403, inlinedAt: !2904)
!2912 = !DILocation(line: 898, column: 12, scope: !2403, inlinedAt: !2904, atomGroup: 1, atomRank: 1)
!2913 = !DILocation(line: 899, column: 8, scope: !2403, inlinedAt: !2904)
!2914 = !DILocation(line: 899, column: 14, scope: !2403, inlinedAt: !2904, atomGroup: 2, atomRank: 1)
!2915 = !DILocation(line: 900, column: 8, scope: !2403, inlinedAt: !2904)
!2916 = !DILocation(line: 900, column: 14, scope: !2403, inlinedAt: !2904, atomGroup: 3, atomRank: 1)
!2917 = !DILocation(line: 901, column: 16, scope: !2403, inlinedAt: !2904)
!2918 = !DILocation(line: 901, column: 28, scope: !2403, inlinedAt: !2904)
!2919 = !DILocation(line: 901, column: 35, scope: !2403, inlinedAt: !2904, atomGroup: 4, atomRank: 2)
!2920 = !DILocation(line: 901, column: 8, scope: !2403, inlinedAt: !2904)
!2921 = !DILocation(line: 901, column: 13, scope: !2403, inlinedAt: !2904, atomGroup: 4, atomRank: 1)
!2922 = !DILocation(line: 902, column: 8, scope: !2403, inlinedAt: !2904)
!2923 = !DILocation(line: 902, column: 16, scope: !2403, inlinedAt: !2904, atomGroup: 5, atomRank: 1)
!2924 = !DILocation(line: 903, column: 14, scope: !2403, inlinedAt: !2904, atomGroup: 6, atomRank: 1)
!2925 = !DILocation(line: 904, column: 8, scope: !2403, inlinedAt: !2904)
!2926 = !DILocation(line: 904, column: 13, scope: !2403, inlinedAt: !2904, atomGroup: 7, atomRank: 1)
!2927 = !DILocation(line: 905, column: 8, scope: !2403, inlinedAt: !2904)
!2928 = !DILocation(line: 905, column: 15, scope: !2403, inlinedAt: !2904, atomGroup: 8, atomRank: 1)
!2929 = !DILocation(line: 1428, column: 17, scope: !2902)
!2930 = !DILocation(line: 1430, column: 90, scope: !2663)
!2931 = !DILocation(line: 1430, column: 102, scope: !2663)
!2932 = !DILocation(line: 1430, column: 107, scope: !2663, atomGroup: 37, atomRank: 2)
!2933 = !DILocation(line: 1430, column: 14, scope: !2663)
!2934 = !DILocation(line: 1430, column: 87, scope: !2663, atomGroup: 37, atomRank: 1)
!2935 = !DILocation(line: 1433, column: 10, scope: !2672)
!2936 = !DILocation(line: 1433, column: 73, scope: !2672)
!2937 = !DILocation(line: 1433, column: 79, scope: !2672, atomGroup: 38, atomRank: 2)
!2938 = !DILocation(line: 1433, column: 79, scope: !2672, atomGroup: 38, atomRank: 1)
!2939 = !DILocation(line: 1436, column: 54, scope: !2668, atomGroup: 42, atomRank: 2)
!2940 = !DILocation(line: 0, scope: !2668)
!2941 = !DILocation(line: 1438, column: 26, scope: !2942, atomGroup: 43, atomRank: 2)
!2942 = distinct !DILexicalBlock(scope: !2668, file: !71, line: 1438, column: 21)
!2943 = !DILocation(line: 1438, column: 26, scope: !2942, atomGroup: 43, atomRank: 1)
!2944 = !DILocation(line: 1439, column: 195, scope: !2945)
!2945 = distinct !DILexicalBlock(scope: !2942, file: !71, line: 1438, column: 32)
!2946 = !DILocation(line: 1439, column: 21, scope: !2945)
!2947 = !DILocation(line: 1440, column: 17, scope: !2945)
!2948 = !DILocation(line: 1434, column: 30, scope: !2670, atomGroup: 44, atomRank: 2)
!2949 = !DILocation(line: 1434, column: 23, scope: !2670, atomGroup: 40, atomRank: 1)
!2950 = !DILocation(line: 1434, column: 9, scope: !2671, atomGroup: 41, atomRank: 1)
!2951 = distinct !{!2951, !2952, !2953}
!2952 = !DILocation(line: 1434, column: 9, scope: !2671)
!2953 = !DILocation(line: 1442, column: 9, scope: !2671)
!2954 = !DILocation(line: 1445, column: 54, scope: !2674, atomGroup: 49, atomRank: 2)
!2955 = !DILocation(line: 0, scope: !2674)
!2956 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 50, atomRank: 2)
!2957 = distinct !DILexicalBlock(scope: !2674, file: !71, line: 1447, column: 21)
!2958 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 50, atomRank: 1)
!2959 = !DILocation(line: 1448, column: 179, scope: !2960)
!2960 = distinct !DILexicalBlock(scope: !2957, file: !71, line: 1447, column: 32)
!2961 = !DILocation(line: 1448, column: 21, scope: !2960)
!2962 = !DILocation(line: 1449, column: 17, scope: !2960)
!2963 = !DILocation(line: 1445, column: 54, scope: !2674, atomGroup: 241, atomRank: 2)
!2964 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 242, atomRank: 2)
!2965 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 242, atomRank: 1)
!2966 = !DILocation(line: 1445, column: 54, scope: !2674, atomGroup: 246, atomRank: 2)
!2967 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 247, atomRank: 2)
!2968 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 247, atomRank: 1)
!2969 = !DILocation(line: 1445, column: 54, scope: !2674, atomGroup: 251, atomRank: 2)
!2970 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 252, atomRank: 2)
!2971 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 252, atomRank: 1)
!2972 = !DILocation(line: 1445, column: 54, scope: !2674, atomGroup: 256, atomRank: 2)
!2973 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 257, atomRank: 2)
!2974 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 257, atomRank: 1)
!2975 = !DILocation(line: 1445, column: 54, scope: !2674, atomGroup: 261, atomRank: 2)
!2976 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 262, atomRank: 2)
!2977 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 262, atomRank: 1)
!2978 = !DILocation(line: 1445, column: 54, scope: !2674, atomGroup: 266, atomRank: 2)
!2979 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 267, atomRank: 2)
!2980 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 267, atomRank: 1)
!2981 = !DILocation(line: 1445, column: 54, scope: !2674, atomGroup: 271, atomRank: 2)
!2982 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 272, atomRank: 2)
!2983 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 272, atomRank: 1)
!2984 = !DILocation(line: 1445, column: 54, scope: !2674, atomGroup: 276, atomRank: 2)
!2985 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 277, atomRank: 2)
!2986 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 277, atomRank: 1)
!2987 = !DILocation(line: 1445, column: 54, scope: !2674, atomGroup: 281, atomRank: 2)
!2988 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 282, atomRank: 2)
!2989 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 282, atomRank: 1)
!2990 = !DILocation(line: 1445, column: 54, scope: !2674, atomGroup: 286, atomRank: 2)
!2991 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 287, atomRank: 2)
!2992 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 287, atomRank: 1)
!2993 = !DILocation(line: 1445, column: 54, scope: !2674, atomGroup: 291, atomRank: 2)
!2994 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 292, atomRank: 2)
!2995 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 292, atomRank: 1)
!2996 = !DILocation(line: 1445, column: 54, scope: !2674, atomGroup: 296, atomRank: 2)
!2997 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 297, atomRank: 2)
!2998 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 297, atomRank: 1)
!2999 = !DILocation(line: 1445, column: 54, scope: !2674, atomGroup: 301, atomRank: 2)
!3000 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 302, atomRank: 2)
!3001 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 302, atomRank: 1)
!3002 = !DILocation(line: 1445, column: 54, scope: !2674, atomGroup: 306, atomRank: 2)
!3003 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 307, atomRank: 2)
!3004 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 307, atomRank: 1)
!3005 = !DILocation(line: 1445, column: 54, scope: !2674, atomGroup: 311, atomRank: 2)
!3006 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 312, atomRank: 2)
!3007 = !DILocation(line: 1447, column: 26, scope: !2957, atomGroup: 312, atomRank: 1)
!3008 = !DILocation(line: 1453, column: 10, scope: !2680)
!3009 = !DILocation(line: 1453, column: 73, scope: !2680)
!3010 = !DILocation(line: 1453, column: 79, scope: !2680, atomGroup: 53, atomRank: 2)
!3011 = !DILocation(line: 1453, column: 79, scope: !2680, atomGroup: 53, atomRank: 1)
!3012 = !DILocation(line: 1455, column: 50, scope: !2678, atomGroup: 54, atomRank: 2)
!3013 = !DILocation(line: 0, scope: !2678)
!3014 = !DILocation(line: 1457, column: 22, scope: !3015, atomGroup: 55, atomRank: 2)
!3015 = distinct !DILexicalBlock(scope: !2678, file: !71, line: 1457, column: 17)
!3016 = !DILocation(line: 1457, column: 22, scope: !3015, atomGroup: 55, atomRank: 1)
!3017 = !DILocation(line: 1458, column: 191, scope: !3018)
!3018 = distinct !DILexicalBlock(scope: !3015, file: !71, line: 1457, column: 28)
!3019 = !DILocation(line: 1458, column: 17, scope: !3018)
!3020 = !DILocation(line: 1459, column: 13, scope: !3018)
!3021 = !DILocation(line: 1462, column: 50, scope: !2682, atomGroup: 56, atomRank: 2)
!3022 = !DILocation(line: 0, scope: !2682)
!3023 = !DILocation(line: 1464, column: 22, scope: !3024, atomGroup: 57, atomRank: 2)
!3024 = distinct !DILexicalBlock(scope: !2682, file: !71, line: 1464, column: 17)
!3025 = !DILocation(line: 1464, column: 22, scope: !3024, atomGroup: 57, atomRank: 1)
!3026 = !DILocation(line: 1465, column: 175, scope: !3027)
!3027 = distinct !DILexicalBlock(scope: !3024, file: !71, line: 1464, column: 28)
!3028 = !DILocation(line: 1465, column: 17, scope: !3027)
!3029 = !DILocation(line: 1466, column: 13, scope: !3027)
!3030 = !DILocation(line: 1469, column: 10, scope: !3031)
!3031 = distinct !DILexicalBlock(scope: !2636, file: !71, line: 1469, column: 9)
!3032 = !DILocation(line: 1469, column: 73, scope: !3031)
!3033 = !DILocation(line: 1469, column: 79, scope: !3031, atomGroup: 58, atomRank: 2)
!3034 = !DILocation(line: 1469, column: 79, scope: !3031, atomGroup: 58, atomRank: 1)
!3035 = !DILocation(line: 1470, column: 78, scope: !3036, atomGroup: 59, atomRank: 2)
!3036 = distinct !DILexicalBlock(scope: !3031, file: !71, line: 1469, column: 86)
!3037 = !DILocation(line: 1470, column: 78, scope: !3036, atomGroup: 59, atomRank: 1)
!3038 = !DILocation(line: 1472, column: 10, scope: !3039)
!3039 = distinct !DILexicalBlock(scope: !2636, file: !71, line: 1472, column: 9)
!3040 = !DILocation(line: 1471, column: 5, scope: !3036)
!3041 = !DILocation(line: 1472, column: 73, scope: !3039)
!3042 = !DILocation(line: 1472, column: 82, scope: !3039, atomGroup: 60, atomRank: 2)
!3043 = !DILocation(line: 1472, column: 82, scope: !3039, atomGroup: 60, atomRank: 1)
!3044 = !DILocation(line: 1473, column: 82, scope: !3045, atomGroup: 61, atomRank: 2)
!3045 = distinct !DILexicalBlock(scope: !3039, file: !71, line: 1472, column: 99)
!3046 = !DILocation(line: 1473, column: 82, scope: !3045, atomGroup: 61, atomRank: 1)
!3047 = !DILocation(line: 1475, column: 6, scope: !2636)
!3048 = !DILocation(line: 1474, column: 5, scope: !3045)
!3049 = !DILocation(line: 1475, column: 69, scope: !2636)
!3050 = !DILocation(line: 1475, column: 74, scope: !2636)
!3051 = !DILocation(line: 1475, column: 74, scope: !2636, atomGroup: 62, atomRank: 2)
!3052 = !DILocation(line: 1475, column: 74, scope: !2636, atomGroup: 62, atomRank: 1)
!3053 = !DILocation(line: 1476, column: 79, scope: !2636)
!3054 = !DILocation(line: 1476, column: 91, scope: !2636)
!3055 = !DILocation(line: 1476, column: 96, scope: !2636)
!3056 = !DILocation(line: 1476, column: 6, scope: !2636)
!3057 = !DILocation(line: 1476, column: 69, scope: !2636)
!3058 = !DILocation(line: 1476, column: 75, scope: !2636)
!3059 = !DILocation(line: 1476, column: 75, scope: !2636, atomGroup: 63, atomRank: 2)
!3060 = !DILocation(line: 1476, column: 75, scope: !2636, atomGroup: 63, atomRank: 1)
!3061 = !DILocation(line: 1477, column: 10, scope: !3062)
!3062 = distinct !DILexicalBlock(scope: !2636, file: !71, line: 1477, column: 9)
!3063 = !DILocation(line: 1477, column: 73, scope: !3062)
!3064 = !DILocation(line: 1477, column: 79, scope: !3062, atomGroup: 64, atomRank: 2)
!3065 = !DILocation(line: 1477, column: 79, scope: !3062, atomGroup: 64, atomRank: 1)
!3066 = !DILocation(line: 1478, column: 79, scope: !3067, atomGroup: 65, atomRank: 2)
!3067 = distinct !DILexicalBlock(scope: !3062, file: !71, line: 1477, column: 86)
!3068 = !DILocation(line: 1478, column: 79, scope: !3067, atomGroup: 65, atomRank: 1)
!3069 = !DILocation(line: 1480, column: 88, scope: !2636)
!3070 = !DILocation(line: 1480, column: 151, scope: !2636)
!3071 = !DILocation(line: 1479, column: 5, scope: !3067)
!3072 = !DILocation(line: 1480, column: 87, scope: !2636)
!3073 = !DILocation(line: 1480, column: 157, scope: !2636)
!3074 = !DILocation(line: 1480, column: 173, scope: !2636)
!3075 = !DILocation(line: 1480, column: 77, scope: !2636)
!3076 = !DILocation(line: 1481, column: 36, scope: !2636)
!3077 = !DILocation(line: 1481, column: 99, scope: !2636)
!3078 = !DILocation(line: 1481, column: 105, scope: !2636)
!3079 = !DILocation(line: 1481, column: 109, scope: !2636)
!3080 = !DILocation(line: 1481, column: 34, scope: !2636)
!3081 = !DILocation(line: 1481, column: 116, scope: !2636)
!3082 = !DILocation(line: 1481, column: 132, scope: !2636)
!3083 = !DILocation(line: 1481, column: 24, scope: !2636)
!3084 = !DILocation(line: 1480, column: 190, scope: !2636)
!3085 = !DILocation(line: 1482, column: 36, scope: !2636)
!3086 = !DILocation(line: 1482, column: 99, scope: !2636)
!3087 = !DILocation(line: 1482, column: 105, scope: !2636)
!3088 = !DILocation(line: 1482, column: 109, scope: !2636)
!3089 = !DILocation(line: 1482, column: 34, scope: !2636)
!3090 = !DILocation(line: 1482, column: 116, scope: !2636)
!3091 = !DILocation(line: 1482, column: 132, scope: !2636)
!3092 = !DILocation(line: 1482, column: 24, scope: !2636)
!3093 = !DILocation(line: 1481, column: 149, scope: !2636)
!3094 = !DILocation(line: 1483, column: 36, scope: !2636)
!3095 = !DILocation(line: 1483, column: 99, scope: !2636)
!3096 = !DILocation(line: 1483, column: 105, scope: !2636)
!3097 = !DILocation(line: 1483, column: 109, scope: !2636)
!3098 = !DILocation(line: 1483, column: 34, scope: !2636)
!3099 = !DILocation(line: 1483, column: 116, scope: !2636)
!3100 = !DILocation(line: 1483, column: 132, scope: !2636)
!3101 = !DILocation(line: 1483, column: 24, scope: !2636)
!3102 = !DILocation(line: 1482, column: 149, scope: !2636)
!3103 = !DILocation(line: 1484, column: 36, scope: !2636)
!3104 = !DILocation(line: 1484, column: 99, scope: !2636)
!3105 = !DILocation(line: 1484, column: 105, scope: !2636)
!3106 = !DILocation(line: 1484, column: 109, scope: !2636)
!3107 = !DILocation(line: 1484, column: 34, scope: !2636)
!3108 = !DILocation(line: 1484, column: 116, scope: !2636)
!3109 = !DILocation(line: 1484, column: 132, scope: !2636)
!3110 = !DILocation(line: 1484, column: 24, scope: !2636)
!3111 = !DILocation(line: 1483, column: 149, scope: !2636)
!3112 = !DILocation(line: 1485, column: 36, scope: !2636)
!3113 = !DILocation(line: 1485, column: 99, scope: !2636)
!3114 = !DILocation(line: 1485, column: 105, scope: !2636)
!3115 = !DILocation(line: 1485, column: 109, scope: !2636)
!3116 = !DILocation(line: 1485, column: 34, scope: !2636)
!3117 = !DILocation(line: 1485, column: 116, scope: !2636)
!3118 = !DILocation(line: 1485, column: 132, scope: !2636)
!3119 = !DILocation(line: 1485, column: 24, scope: !2636)
!3120 = !DILocation(line: 1484, column: 149, scope: !2636)
!3121 = !DILocation(line: 1485, column: 150, scope: !2636, atomGroup: 66, atomRank: 2)
!3122 = !DILocation(line: 1480, column: 6, scope: !2636)
!3123 = !DILocation(line: 1480, column: 69, scope: !2636)
!3124 = !DILocation(line: 1480, column: 74, scope: !2636, atomGroup: 66, atomRank: 1)
!3125 = !DILocation(line: 1488, column: 47, scope: !2684)
!3126 = !DILocation(line: 1488, column: 110, scope: !2684)
!3127 = !DILocation(line: 0, scope: !2684)
!3128 = !DILocation(line: 1490, column: 9, scope: !2684, atomGroup: 240, atomRank: 1)
!3129 = !DILocation(line: 1491, column: 19, scope: !3130)
!3130 = distinct !DILexicalBlock(scope: !3131, file: !71, line: 1490, column: 43)
!3131 = distinct !DILexicalBlock(scope: !2684, file: !71, line: 1490, column: 9)
!3132 = !DILocation(line: 1491, column: 27, scope: !3130, atomGroup: 71, atomRank: 1)
!3133 = !DILocation(line: 1492, column: 23, scope: !3134)
!3134 = distinct !DILexicalBlock(scope: !3130, file: !71, line: 1492, column: 17)
!3135 = !DILocation(line: 1492, column: 30, scope: !3134, atomGroup: 72, atomRank: 2)
!3136 = !DILocation(line: 1492, column: 30, scope: !3134, atomGroup: 72, atomRank: 1)
!3137 = !DILocation(line: 1493, column: 69, scope: !3138)
!3138 = distinct !DILexicalBlock(scope: !3139, file: !71, line: 1493, column: 21)
!3139 = distinct !DILexicalBlock(scope: !3134, file: !71, line: 1492, column: 36)
!3140 = !DILocation(line: 1493, column: 21, scope: !3138)
!3141 = !DILocation(line: 1493, column: 21, scope: !3138, atomGroup: 73, atomRank: 2)
!3142 = !DILocation(line: 1493, column: 21, scope: !3138, atomGroup: 73, atomRank: 1)
!3143 = !DILocation(line: 1494, column: 35, scope: !3144, atomGroup: 74, atomRank: 1)
!3144 = distinct !DILexicalBlock(scope: !3138, file: !71, line: 1493, column: 76)
!3145 = !DILocation(line: 1495, column: 17, scope: !3144)
!3146 = !DILocation(line: 1490, column: 31, scope: !3131, atomGroup: 75, atomRank: 2)
!3147 = !DILocation(line: 1490, column: 39, scope: !3131, atomGroup: 76, atomRank: 2)
!3148 = !DILocation(line: 1490, column: 23, scope: !3131, atomGroup: 69, atomRank: 1)
!3149 = !DILocation(line: 1490, column: 9, scope: !2684, atomGroup: 70, atomRank: 1)
!3150 = distinct !{!3150, !3151, !3152}
!3151 = !DILocation(line: 1490, column: 9, scope: !2684)
!3152 = !DILocation(line: 1497, column: 9, scope: !2684)
!3153 = !DILocation(line: 1499, column: 10, scope: !3154)
!3154 = distinct !DILexicalBlock(scope: !2636, file: !71, line: 1499, column: 9)
!3155 = !DILocation(line: 1499, column: 73, scope: !3154)
!3156 = !DILocation(line: 1499, column: 79, scope: !3154, atomGroup: 78, atomRank: 2)
!3157 = !DILocation(line: 1499, column: 79, scope: !3154, atomGroup: 78, atomRank: 1)
!3158 = !DILocation(line: 1500, column: 9, scope: !3159)
!3159 = distinct !DILexicalBlock(scope: !3154, file: !71, line: 1499, column: 85)
!3160 = !DILocation(line: 1502, column: 10, scope: !3161)
!3161 = distinct !DILexicalBlock(scope: !2636, file: !71, line: 1502, column: 9)
!3162 = !DILocation(line: 1502, column: 73, scope: !3161)
!3163 = !DILocation(line: 1501, column: 5, scope: !3159)
!3164 = !DILocation(line: 1502, column: 79, scope: !3161, atomGroup: 79, atomRank: 2)
!3165 = !DILocation(line: 1502, column: 79, scope: !3161, atomGroup: 79, atomRank: 1)
!3166 = !DILocation(line: 1503, column: 9, scope: !3167)
!3167 = distinct !DILexicalBlock(scope: !3161, file: !71, line: 1502, column: 86)
!3168 = !DILocation(line: 1505, column: 10, scope: !3169)
!3169 = distinct !DILexicalBlock(scope: !2636, file: !71, line: 1505, column: 9)
!3170 = !DILocation(line: 1505, column: 73, scope: !3169)
!3171 = !DILocation(line: 1504, column: 5, scope: !3167)
!3172 = !DILocation(line: 1505, column: 79, scope: !3169, atomGroup: 80, atomRank: 2)
!3173 = !DILocation(line: 1505, column: 79, scope: !3169, atomGroup: 80, atomRank: 1)
!3174 = !DILocation(line: 1506, column: 83, scope: !3175)
!3175 = distinct !DILexicalBlock(scope: !3176, file: !71, line: 1506, column: 13)
!3176 = distinct !DILexicalBlock(scope: !3169, file: !71, line: 1505, column: 86)
!3177 = !DILocation(line: 1506, column: 88, scope: !3175, atomGroup: 81, atomRank: 2)
!3178 = !DILocation(line: 1506, column: 88, scope: !3175, atomGroup: 81, atomRank: 1)
!3179 = !DILocation(line: 1507, column: 17, scope: !3180)
!3180 = distinct !DILexicalBlock(scope: !3181, file: !71, line: 1507, column: 17)
!3181 = distinct !DILexicalBlock(scope: !3175, file: !71, line: 1506, column: 94)
!3182 = !DILocation(line: 1507, column: 29, scope: !3180)
!3183 = !DILocation(line: 1507, column: 35, scope: !3180, atomGroup: 82, atomRank: 2)
!3184 = !DILocation(line: 1507, column: 35, scope: !3180, atomGroup: 82, atomRank: 1)
!3185 = !DILocation(line: 1508, column: 17, scope: !3186)
!3186 = distinct !DILexicalBlock(scope: !3180, file: !71, line: 1507, column: 41)
!3187 = !DILocation(line: 1509, column: 13, scope: !3186)
!3188 = !DILocation(line: 1511, column: 10, scope: !3176)
!3189 = !DILocation(line: 1511, column: 73, scope: !3176)
!3190 = !DILocation(line: 1511, column: 79, scope: !3176)
!3191 = !DILocation(line: 1511, column: 79, scope: !3176, atomGroup: 83, atomRank: 2)
!3192 = !DILocation(line: 1511, column: 79, scope: !3176, atomGroup: 83, atomRank: 1)
!3193 = !DILocation(line: 1512, column: 14, scope: !3194)
!3194 = distinct !DILexicalBlock(scope: !3176, file: !71, line: 1512, column: 13)
!3195 = !DILocation(line: 1512, column: 77, scope: !3194)
!3196 = !DILocation(line: 1512, column: 84, scope: !3194, atomGroup: 84, atomRank: 2)
!3197 = !DILocation(line: 1512, column: 84, scope: !3194, atomGroup: 84, atomRank: 1)
!3198 = !DILocation(line: 1513, column: 13, scope: !3199)
!3199 = distinct !DILexicalBlock(scope: !3194, file: !71, line: 1512, column: 90)
!3200 = !DILocation(line: 1514, column: 86, scope: !3199)
!3201 = !DILocation(line: 1514, column: 98, scope: !3199)
!3202 = !DILocation(line: 1514, column: 103, scope: !3199, atomGroup: 85, atomRank: 2)
!3203 = !DILocation(line: 1514, column: 14, scope: !3199)
!3204 = !DILocation(line: 1514, column: 77, scope: !3199)
!3205 = !DILocation(line: 1514, column: 84, scope: !3199, atomGroup: 85, atomRank: 1)
!3206 = !DILocation(line: 1515, column: 9, scope: !3199)
!3207 = !DILocation(line: 1517, column: 1, scope: !2636, atomGroup: 86, atomRank: 1)
!3208 = !DISubprogram(name: "BtlTask_SetDead", scope: !71, file: !71, line: 1121, type: !165, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3209 = !DISubprogram(name: "EftCam_Stop", scope: !71, file: !71, line: 1124, type: !1057, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3210 = !DISubprogram(name: "Battle_GetWork", scope: !71, file: !71, line: 1230, type: !3211, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3211 = !DISubroutineType(types: !3212)
!3212 = !{!3213}
!3213 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3214, size: 64)
!3214 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBattleWork", file: !71, line: 1229, baseType: !3215)
!3215 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBattleWork", file: !71, line: 1226, size: 53184, elements: !3216)
!3216 = !{!3217, !3221}
!3217 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !3215, file: !71, line: 1227, baseType: !3218, size: 53120)
!3218 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 53120, elements: !3219)
!3219 = !{!3220}
!3220 = !DISubrange(count: 6640)
!3221 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3215, file: !71, line: 1228, baseType: !27, size: 64, offset: 53120)
!3222 = !DISubprogram(name: "Snd_PlaySeEx", scope: !71, file: !71, line: 1241, type: !3223, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3223 = !DISubroutineType(types: !3224)
!3224 = !{!19, !30, !19, !19, !19, !19}
!3225 = distinct !DISubprogram(name: "EftBurst_Draw", scope: !71, file: !71, line: 1520, type: !1057, scopeLine: 1520, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3226, keyInstructions: true)
!3226 = !{!3227, !3228}
!3227 = !DILocalVariable(name: "i", scope: !3225, file: !71, line: 1521, type: !19)
!3228 = !DILocalVariable(name: "part", scope: !3225, file: !71, line: 1522, type: !149)
!3229 = !DILocation(line: 1524, column: 57, scope: !3230)
!3230 = distinct !DILexicalBlock(scope: !3225, file: !71, line: 1524, column: 9)
!3231 = !DILocation(line: 1524, column: 64, scope: !3230, atomGroup: 1, atomRank: 2)
!3232 = !DILocation(line: 1524, column: 64, scope: !3230, atomGroup: 1, atomRank: 1)
!3233 = !DILocation(line: 1525, column: 9, scope: !3234)
!3234 = distinct !DILexicalBlock(scope: !3230, file: !71, line: 1524, column: 70)
!3235 = !DILocation(line: 1526, column: 217, scope: !3234)
!3236 = !DILocation(line: 1526, column: 169, scope: !3234)
!3237 = !DILocation(line: 1526, column: 9, scope: !3234)
!3238 = !DILocation(line: 0, scope: !292, inlinedAt: !3239)
!3239 = distinct !DILocation(line: 1527, column: 9, scope: !3234)
!3240 = !DILocation(line: 769, column: 39, scope: !292, inlinedAt: !3239, atomGroup: 1, atomRank: 2)
!3241 = !DILocation(line: 771, column: 12, scope: !318, inlinedAt: !3239)
!3242 = !DILocation(line: 771, column: 19, scope: !318, inlinedAt: !3239, atomGroup: 2, atomRank: 2)
!3243 = !DILocation(line: 771, column: 19, scope: !318, inlinedAt: !3239, atomGroup: 2, atomRank: 1)
!3244 = !DILocation(line: 772, column: 19, scope: !322, inlinedAt: !3239, atomGroup: 3, atomRank: 1)
!3245 = !DILocation(line: 1528, column: 17, scope: !3234)
!3246 = !DILocation(line: 773, column: 17, scope: !324, inlinedAt: !3239, atomGroup: 4, atomRank: 1)
!3247 = !DILocation(line: 1528, column: 80, scope: !3234)
!3248 = !DILocation(line: 0, scope: !3225)
!3249 = !DILocation(line: 1529, column: 9, scope: !3234, atomGroup: 317, atomRank: 1)
!3250 = !DILocation(line: 1530, column: 23, scope: !3251)
!3251 = distinct !DILexicalBlock(scope: !3252, file: !71, line: 1530, column: 17)
!3252 = distinct !DILexicalBlock(scope: !3253, file: !71, line: 1529, column: 43)
!3253 = distinct !DILexicalBlock(scope: !3234, file: !71, line: 1529, column: 9)
!3254 = !DILocation(line: 1530, column: 31, scope: !3251, atomGroup: 6, atomRank: 2)
!3255 = !DILocation(line: 1530, column: 31, scope: !3251, atomGroup: 6, atomRank: 1)
!3256 = !DILocation(line: 1531, column: 54, scope: !3257)
!3257 = distinct !DILexicalBlock(scope: !3251, file: !71, line: 1530, column: 37)
!3258 = !DILocation(line: 1531, column: 61, scope: !3257)
!3259 = !DILocation(line: 1531, column: 17, scope: !3257)
!3260 = !DILocation(line: 1532, column: 13, scope: !3257)
!3261 = !DILocation(line: 1529, column: 31, scope: !3253, atomGroup: 7, atomRank: 2)
!3262 = !DILocation(line: 1529, column: 39, scope: !3253, atomGroup: 8, atomRank: 2)
!3263 = !DILocation(line: 1529, column: 23, scope: !3253, atomGroup: 4, atomRank: 1)
!3264 = !DILocation(line: 1529, column: 9, scope: !3234, atomGroup: 5, atomRank: 1)
!3265 = distinct !{!3265, !3266, !3267}
!3266 = !DILocation(line: 1529, column: 9, scope: !3234)
!3267 = !DILocation(line: 1533, column: 9, scope: !3234)
!3268 = !DILocation(line: 1535, column: 1, scope: !3225, atomGroup: 10, atomRank: 1)
!3269 = !DISubprogram(name: "Gfx_AddDefaultEnv", scope: !71, file: !71, line: 1125, type: !1057, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3270 = distinct !DISubprogram(name: "EftBurst_PostUpdate", scope: !71, file: !71, line: 1538, type: !1057, scopeLine: 1538, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!3271 = !DILocation(line: 1539, column: 1, scope: !3270, atomGroup: 1, atomRank: 1)
!3272 = distinct !DISubprogram(name: "EftBurst_Reset", scope: !71, file: !71, line: 1542, type: !165, scopeLine: 1542, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3273, keyInstructions: true)
!3273 = !{!3274}
!3274 = !DILocalVariable(name: "task", arg: 1, scope: !3272, file: !71, line: 1542, type: !160)
!3275 = !DILocation(line: 0, scope: !3272)
!3276 = !DILocation(line: 1543, column: 5, scope: !3272)
!3277 = !DILocation(line: 1544, column: 5, scope: !3272)
!3278 = !DILocation(line: 1545, column: 1, scope: !3272, atomGroup: 1, atomRank: 1)
!3279 = distinct !DISubprogram(name: "EftBurst_Start", scope: !71, file: !71, line: 1548, type: !1057, scopeLine: 1548, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3280, keyInstructions: true)
!3280 = !{!3281}
!3281 = !DILocalVariable(name: "pack", scope: !3279, file: !71, line: 1549, type: !1586)
!3282 = !DILocation(line: 1549, column: 33, scope: !3279)
!3283 = !DILocation(line: 1549, column: 45, scope: !3279)
!3284 = !DILocation(line: 1549, column: 45, scope: !3279, atomGroup: 1, atomRank: 2)
!3285 = !DILocation(line: 0, scope: !3279)
!3286 = !DILocation(line: 1551, column: 83, scope: !3279)
!3287 = !DILocation(line: 1551, column: 61, scope: !3279, atomGroup: 2, atomRank: 3)
!3288 = !DILocation(line: 1551, column: 61, scope: !3279, atomGroup: 2, atomRank: 2)
!3289 = !DILocation(line: 1551, column: 59, scope: !3279, atomGroup: 2, atomRank: 1)
!3290 = !DILocation(line: 0, scope: !855, inlinedAt: !3291)
!3291 = distinct !DILocation(line: 1552, column: 5, scope: !3279)
!3292 = !DILocation(line: 356, column: 16, scope: !876, inlinedAt: !3291)
!3293 = !DILocation(line: 356, column: 26, scope: !876, inlinedAt: !3291, atomGroup: 2, atomRank: 2)
!3294 = !DILocation(line: 356, column: 26, scope: !876, inlinedAt: !3291, atomGroup: 2, atomRank: 1)
!3295 = !DILocation(line: 354, column: 20, scope: !855, inlinedAt: !3291)
!3296 = !DILocation(line: 354, column: 20, scope: !855, inlinedAt: !3291, atomGroup: 1, atomRank: 2)
!3297 = !DILocation(line: 357, column: 26, scope: !882, inlinedAt: !3291, atomGroup: 3, atomRank: 1)
!3298 = !DILocation(line: 358, column: 88, scope: !882, inlinedAt: !3291)
!3299 = !DILocation(line: 358, column: 97, scope: !882, inlinedAt: !3291)
!3300 = !DILocation(line: 358, column: 95, scope: !882, inlinedAt: !3291, atomGroup: 4, atomRank: 2)
!3301 = !DILocation(line: 358, column: 23, scope: !882, inlinedAt: !3291, atomGroup: 4, atomRank: 1)
!3302 = !DILocation(line: 360, column: 15, scope: !888, inlinedAt: !3291, atomGroup: 6, atomRank: 2)
!3303 = !DILocation(line: 360, column: 15, scope: !888, inlinedAt: !3291, atomGroup: 6, atomRank: 1)
!3304 = !DILocation(line: 362, column: 13, scope: !891, inlinedAt: !3291)
!3305 = !DILocation(line: 0, scope: !891, inlinedAt: !3291)
!3306 = !DILocation(line: 0, scope: !882, inlinedAt: !3291)
!3307 = !DILocation(line: 363, column: 81, scope: !895, inlinedAt: !3291)
!3308 = !DILocation(line: 363, column: 87, scope: !895, inlinedAt: !3291, atomGroup: 362, atomRank: 2)
!3309 = !DILocation(line: 363, column: 28, scope: !895, inlinedAt: !3291, atomGroup: 362, atomRank: 1)
!3310 = !DILocation(line: 364, column: 80, scope: !895, inlinedAt: !3291)
!3311 = !DILocation(line: 364, column: 85, scope: !895, inlinedAt: !3291, atomGroup: 363, atomRank: 2)
!3312 = !DILocation(line: 364, column: 27, scope: !895, inlinedAt: !3291, atomGroup: 363, atomRank: 1)
!3313 = !DILocation(line: 365, column: 20, scope: !895, inlinedAt: !3291, atomGroup: 364, atomRank: 2)
!3314 = !DILocation(line: 366, column: 22, scope: !891, inlinedAt: !3291, atomGroup: 365, atomRank: 2)
!3315 = !DILocation(line: 366, column: 13, scope: !895, inlinedAt: !3291, atomGroup: 367, atomRank: 1)
!3316 = distinct !{!3316, !905}
!3317 = !DILocation(line: 363, column: 87, scope: !895, inlinedAt: !3291, atomGroup: 8, atomRank: 2)
!3318 = !DILocation(line: 363, column: 28, scope: !895, inlinedAt: !3291, atomGroup: 8, atomRank: 1)
!3319 = !DILocation(line: 364, column: 85, scope: !895, inlinedAt: !3291, atomGroup: 9, atomRank: 2)
!3320 = !DILocation(line: 364, column: 27, scope: !895, inlinedAt: !3291, atomGroup: 9, atomRank: 1)
!3321 = !DILocation(line: 363, column: 87, scope: !895, inlinedAt: !3291, atomGroup: 368, atomRank: 2)
!3322 = !DILocation(line: 363, column: 28, scope: !895, inlinedAt: !3291, atomGroup: 368, atomRank: 1)
!3323 = !DILocation(line: 364, column: 85, scope: !895, inlinedAt: !3291, atomGroup: 369, atomRank: 2)
!3324 = !DILocation(line: 364, column: 27, scope: !895, inlinedAt: !3291, atomGroup: 369, atomRank: 1)
!3325 = !DILocation(line: 363, column: 87, scope: !895, inlinedAt: !3291, atomGroup: 374, atomRank: 2)
!3326 = !DILocation(line: 363, column: 28, scope: !895, inlinedAt: !3291, atomGroup: 374, atomRank: 1)
!3327 = !DILocation(line: 364, column: 85, scope: !895, inlinedAt: !3291, atomGroup: 375, atomRank: 2)
!3328 = !DILocation(line: 364, column: 27, scope: !895, inlinedAt: !3291, atomGroup: 375, atomRank: 1)
!3329 = !DILocation(line: 363, column: 87, scope: !895, inlinedAt: !3291, atomGroup: 380, atomRank: 2)
!3330 = !DILocation(line: 363, column: 28, scope: !895, inlinedAt: !3291, atomGroup: 380, atomRank: 1)
!3331 = !DILocation(line: 364, column: 85, scope: !895, inlinedAt: !3291, atomGroup: 381, atomRank: 2)
!3332 = !DILocation(line: 364, column: 27, scope: !895, inlinedAt: !3291, atomGroup: 381, atomRank: 1)
!3333 = !DILocation(line: 365, column: 20, scope: !895, inlinedAt: !3291, atomGroup: 382, atomRank: 2)
!3334 = !DILocation(line: 366, column: 22, scope: !891, inlinedAt: !3291, atomGroup: 383, atomRank: 2)
!3335 = !DILocation(line: 366, column: 26, scope: !891, inlinedAt: !3291, atomGroup: 384, atomRank: 1)
!3336 = !DILocation(line: 366, column: 13, scope: !895, inlinedAt: !3291, atomGroup: 385, atomRank: 1)
!3337 = distinct !{!3337, !3304, !3338}
!3338 = !DILocation(line: 366, column: 30, scope: !891, inlinedAt: !3291)
!3339 = !DILocation(line: 368, column: 83, scope: !882, inlinedAt: !3291)
!3340 = !DILocation(line: 368, column: 87, scope: !882, inlinedAt: !3291, atomGroup: 14, atomRank: 2)
!3341 = !DILocation(line: 368, column: 20, scope: !882, inlinedAt: !3291, atomGroup: 14, atomRank: 1)
!3342 = !DILocation(line: 370, column: 32, scope: !932, inlinedAt: !3291)
!3343 = !DILocation(line: 370, column: 23, scope: !932, inlinedAt: !3291, atomGroup: 204, atomRank: 1)
!3344 = !DILocation(line: 370, column: 9, scope: !882, inlinedAt: !3291, atomGroup: 205, atomRank: 1)
!3345 = !DILocation(line: 371, column: 30, scope: !936, inlinedAt: !3291)
!3346 = !DILocation(line: 371, column: 35, scope: !936, inlinedAt: !3291, atomGroup: 19, atomRank: 2)
!3347 = !DILocation(line: 371, column: 18, scope: !936, inlinedAt: !3291)
!3348 = !DILocation(line: 371, column: 23, scope: !936, inlinedAt: !3291, atomGroup: 19, atomRank: 1)
!3349 = !DILocation(line: 372, column: 30, scope: !936, inlinedAt: !3291)
!3350 = !DILocation(line: 372, column: 35, scope: !936, inlinedAt: !3291, atomGroup: 20, atomRank: 2)
!3351 = !DILocation(line: 372, column: 18, scope: !936, inlinedAt: !3291)
!3352 = !DILocation(line: 372, column: 23, scope: !936, inlinedAt: !3291, atomGroup: 20, atomRank: 1)
!3353 = !DILocation(line: 373, column: 16, scope: !936, inlinedAt: !3291, atomGroup: 21, atomRank: 2)
!3354 = !DILocation(line: 370, column: 43, scope: !932, inlinedAt: !3291, atomGroup: 22, atomRank: 2)
!3355 = !DILocation(line: 370, column: 23, scope: !932, inlinedAt: !3291, atomGroup: 17, atomRank: 1)
!3356 = !DILocation(line: 370, column: 9, scope: !882, inlinedAt: !3291, atomGroup: 18, atomRank: 1)
!3357 = distinct !{!3357, !3358, !3359}
!3358 = !DILocation(line: 370, column: 9, scope: !882, inlinedAt: !3291)
!3359 = !DILocation(line: 374, column: 9, scope: !882, inlinedAt: !3291)
!3360 = !DILocation(line: 1553, column: 61, scope: !3279, atomGroup: 3, atomRank: 3)
!3361 = !DILocation(line: 1553, column: 61, scope: !3279, atomGroup: 3, atomRank: 2)
!3362 = !DILocation(line: 1553, column: 59, scope: !3279, atomGroup: 3, atomRank: 1)
!3363 = !DILocation(line: 1554, column: 5, scope: !3279)
!3364 = !DILocation(line: 1555, column: 61, scope: !3279, atomGroup: 4, atomRank: 3)
!3365 = !DILocation(line: 1555, column: 61, scope: !3279, atomGroup: 4, atomRank: 2)
!3366 = !DILocation(line: 1555, column: 59, scope: !3279, atomGroup: 4, atomRank: 1)
!3367 = !DILocation(line: 1556, column: 62, scope: !3279, atomGroup: 5, atomRank: 1)
!3368 = !DILocation(line: 1557, column: 60, scope: !3279, atomGroup: 6, atomRank: 1)
!3369 = !DILocation(line: 1558, column: 1, scope: !3279, atomGroup: 7, atomRank: 1)
!3370 = !DISubprogram(name: "BtlScene_GetPackEntry", scope: !2549, file: !2549, line: 137, type: !3371, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3371 = !DISubroutineType(types: !3372)
!3372 = !{!1583, !1583, !19}
!3373 = !DISubprogram(name: "Res_RelocateOffsets", scope: !71, file: !71, line: 1129, type: !3374, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3374 = !DISubroutineType(types: !3375)
!3375 = !{null, !160, !160, !160}
!3376 = distinct !DISubprogram(name: "EftBurst_IsBusy", scope: !71, file: !71, line: 1561, type: !1964, scopeLine: 1561, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!3377 = !DILocation(line: 1562, column: 10, scope: !3378)
!3378 = distinct !DILexicalBlock(scope: !3376, file: !71, line: 1562, column: 9)
!3379 = !DILocation(line: 1562, column: 72, scope: !3378, atomGroup: 1, atomRank: 2)
!3380 = !DILocation(line: 1562, column: 77, scope: !3378, atomGroup: 1, atomRank: 1)
!3381 = !DILocation(line: 1562, column: 144, scope: !3378)
!3382 = !DILocation(line: 1562, column: 150, scope: !3378, atomGroup: 2, atomRank: 2)
!3383 = !DILocation(line: 1562, column: 77, scope: !3378, atomGroup: 2, atomRank: 1)
!3384 = !DILocation(line: 1565, column: 5, scope: !3376, atomGroup: 4, atomRank: 1)
!3385 = !DILocation(line: 0, scope: !3376)
!3386 = !DILocation(line: 1566, column: 1, scope: !3376, atomGroup: 5, atomRank: 1)
!3387 = distinct !DISubprogram(name: "EftBurst_End", scope: !71, file: !71, line: 1569, type: !1057, scopeLine: 1569, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!3388 = !DILocation(line: 1570, column: 60, scope: !3387, atomGroup: 1, atomRank: 1)
!3389 = !DILocation(line: 1571, column: 1, scope: !3387, atomGroup: 2, atomRank: 1)
!3390 = distinct !DISubprogram(name: "Eft_IsScreenPosVisible", scope: !71, file: !71, line: 1574, type: !1581, scopeLine: 1574, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3391, keyInstructions: true)
!3391 = !{!3392, !3393}
!3392 = !DILocalVariable(name: "pos", arg: 1, scope: !3390, file: !71, line: 1574, type: !1583)
!3393 = !DILocalVariable(name: "p", scope: !3390, file: !71, line: 1575, type: !1586)
!3394 = !DILocation(line: 0, scope: !3390)
!3395 = !DILocation(line: 1575, column: 30, scope: !3390, atomGroup: 1, atomRank: 2)
!3396 = !DILocation(line: 1577, column: 9, scope: !3397)
!3397 = distinct !DILexicalBlock(scope: !3390, file: !71, line: 1577, column: 9)
!3398 = !DILocation(line: 1577, column: 14, scope: !3397, atomGroup: 2, atomRank: 2)
!3399 = !DILocation(line: 1577, column: 14, scope: !3397, atomGroup: 2, atomRank: 1)
!3400 = !DILocation(line: 1580, column: 9, scope: !3401)
!3401 = distinct !DILexicalBlock(scope: !3390, file: !71, line: 1580, column: 9)
!3402 = !DILocation(line: 1580, column: 14, scope: !3401, atomGroup: 4, atomRank: 1)
!3403 = !DILocation(line: 1586, column: 9, scope: !3404)
!3404 = distinct !DILexicalBlock(scope: !3390, file: !71, line: 1586, column: 9)
!3405 = !DILocation(line: 1586, column: 14, scope: !3404, atomGroup: 8, atomRank: 2)
!3406 = !DILocation(line: 1586, column: 14, scope: !3404, atomGroup: 8, atomRank: 1)
!3407 = !DILocation(line: 1589, column: 14, scope: !3408, atomGroup: 10, atomRank: 2)
!3408 = distinct !DILexicalBlock(scope: !3390, file: !71, line: 1589, column: 9)
!3409 = !DILocation(line: 1593, column: 1, scope: !3390, atomGroup: 13, atomRank: 1)
!3410 = distinct !DISubprogram(name: "Eft_IsScreenPosInFront", scope: !71, file: !71, line: 1596, type: !1581, scopeLine: 1596, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3411, keyInstructions: true)
!3411 = !{!3412}
!3412 = !DILocalVariable(name: "pos", arg: 1, scope: !3410, file: !71, line: 1596, type: !1583)
!3413 = !DILocation(line: 0, scope: !3410)
!3414 = !DILocation(line: 1597, column: 12, scope: !3410)
!3415 = !DILocation(line: 1597, column: 19, scope: !3410, atomGroup: 1, atomRank: 3)
!3416 = !DILocation(line: 1597, column: 19, scope: !3410, atomGroup: 1, atomRank: 2)
!3417 = !DILocation(line: 1597, column: 5, scope: !3410, atomGroup: 1, atomRank: 1)
