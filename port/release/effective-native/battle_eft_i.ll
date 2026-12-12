; ModuleID = '/src/port/build/gen/src/src/battle/eft_i.c'
source_filename = "/src/port/build/gen/src/src/battle/eft_i.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }
%struct.EftArg9 = type { %struct.EftEmitRes, i32, [4 x i8], %struct.Vec4, %struct.Vec4, float, float, i32, [4 x i8] }
%struct.EftEmitRes = type { i32, i32 }
%struct.EftEmitDef = type { i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, float, float, float, float, float, float, float, float, float, float, i8, i8, i8, i8, [8 x i8] }
%struct.EftArg10 = type { %struct.EftEmitRes, i32, [4 x i8], %struct.Vec4, %struct.Vec4, float, float, i32, i32, i32, [12 x i8] }
%struct.EftArg15 = type { %struct.EftEmitRes, i32, [4 x i8], %struct.Vec4, %struct.Vec4, float, float, i32, i32, i32, [12 x i8] }
%struct.EftArg12 = type { %struct.EftEmitRes, i32, [4 x i8], %struct.Vec4, %struct.Vec4, float, float, i32, i32, [1 x i8], [15 x i8] }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.EftEmitGroup = type { i32, i32, i8, i8, [2 x i8], i8, [3 x i8] }
%struct.EftEmitNode = type { i32, [3 x i32], %struct.Vec4 }
%struct.EftEmitHandles = type { [40 x i32] }
%struct.EftIMarkArg = type { %union.EftIVecU, %union.EftIVecU, i32, i32, i32, [4 x i8] }
%union.EftIVecU = type { %struct.anon }
%struct.anon = type { float, float, float, float }
%struct.EftSweepMark = type { %struct.EftIVec4A, i32, float, [2 x i32] }
%struct.EftIVec4A = type { float, float, float, float }
%struct.EftISegment = type { %struct.Vec4, %struct.Vec4 }

@gEftEmitNodeSlot = external local_unnamed_addr global [8 x i32], align 16
@__const.EftFollow_UpdateLight.bits = private unnamed_addr constant [6 x i32] [i32 2, i32 4, i32 8, i32 16, i32 32, i32 64], align 16

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftEmit_SpawnType9(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, float noundef %6, float noundef %7, float noundef %8, ptr noundef %9, ptr noundef %10) local_unnamed_addr #0 !dbg !213 {
  %12 = alloca %struct.Vec4, align 4, !DIAssignID !262
    #dbg_assign(i1 poison, !239, !DIExpression(), !262, ptr %12, !DIExpression(), !263)
  %13 = alloca %struct.EftArg9, align 16, !DIAssignID !264
    #dbg_assign(i1 poison, !251, !DIExpression(), !264, ptr %13, !DIExpression(), !265)
  %14 = alloca %struct.Vec4, align 4
  %15 = alloca %struct.Vec4, align 4
  %16 = alloca %struct.Vec4, align 4
    #dbg_value(ptr %0, !228, !DIExpression(), !263)
    #dbg_value(ptr %1, !229, !DIExpression(), !263)
    #dbg_value(i32 %2, !230, !DIExpression(), !263)
    #dbg_value(i32 %3, !231, !DIExpression(), !263)
    #dbg_value(i32 %4, !232, !DIExpression(), !263)
    #dbg_value(i32 %5, !233, !DIExpression(), !263)
    #dbg_value(float %6, !234, !DIExpression(), !263)
    #dbg_value(float %7, !235, !DIExpression(), !263)
    #dbg_value(float %8, !236, !DIExpression(), !263)
    #dbg_value(ptr %9, !237, !DIExpression(), !263)
    #dbg_value(ptr %10, !238, !DIExpression(), !263)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #10, !dbg !266
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 156, !dbg !267
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !268
    #dbg_value(ptr addrspace(271) %18, !240, !DIExpression(), !263)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 8, !dbg !269
  %20 = load i8, ptr addrspace(271) %19, align 4, !dbg !269
  %21 = zext i8 %20 to i32, !dbg !270
  %22 = add nsw i32 %5, %21, !dbg !271
    #dbg_value(i32 %22, !242, !DIExpression(), !263)
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !272
  %24 = load ptr addrspace(271), ptr %23, align 4, !dbg !272
  %25 = sext i32 %22 to i64, !dbg !273
  %26 = getelementptr inbounds %struct.EftEmitDef, ptr addrspace(271) %24, i32 %22, !dbg !274
    #dbg_value(ptr addrspace(271) %26, !243, !DIExpression(), !263)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 16, !dbg !275
  %28 = load float, ptr addrspace(271) %27, align 4, !dbg !275
  %29 = fmul float %7, %28, !dbg !276
  call void @Vec3_ScaleAdd(ptr noundef nonnull %12, ptr noundef %10, ptr noundef %9, float noundef %29) #11, !dbg !277
  %30 = getelementptr inbounds nuw i8, ptr %12, i64 12, !dbg !278
  store float 1.000000e+00, ptr %30, align 4, !dbg !279, !DIAssignID !280
    #dbg_assign(float 1.000000e+00, !239, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !280, ptr %30, !DIExpression(), !263)
  %31 = and i32 %2, 1, !dbg !281
  %32 = icmp eq i32 %31, 0, !dbg !282
  br i1 %32, label %118, label %33, !dbg !283

33:                                               ; preds = %11
  %34 = getelementptr inbounds ptr addrspace(271), ptr %1, i64 %25, !dbg !284
  %35 = load ptr addrspace(271), ptr %34, align 4, !dbg !284
  %36 = icmp eq ptr addrspace(271) %35, null, !dbg !285
  br i1 %36, label %37, label %118, !dbg !286

37:                                               ; preds = %33
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 772, !dbg !287
  %39 = load ptr addrspace(271), ptr %38, align 4, !dbg !287
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 12, !dbg !288
  %41 = load i8, ptr addrspace(271) %40, align 4, !dbg !288
  %42 = zext i8 %41 to i32, !dbg !289
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 1, !dbg !290
  %44 = load i8, ptr addrspace(271) %43, align 1, !dbg !290
  %45 = zext i8 %44 to i32, !dbg !291
  %46 = add nuw nsw i32 %45, %42, !dbg !292
  %47 = mul nuw nsw i32 %46, 136, !dbg !293
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 %47, !dbg !294
    #dbg_value(ptr addrspace(271) %48, !244, !DIExpression(), !265)
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 9, !dbg !295
  %50 = load i8, ptr addrspace(271) %49, align 1, !dbg !295
  %51 = zext i8 %50 to i32, !dbg !296
  %52 = add nsw i32 %5, %51, !dbg !297
  %53 = sext i32 %52 to i64, !dbg !298
  %54 = getelementptr %struct.EftEmitRes, ptr %0, i64 %53, !dbg !298
  %55 = getelementptr i8, ptr %54, i64 444, !dbg !298
  %56 = load i32, ptr %55, align 4, !dbg !299
    #dbg_value(i32 %56, !249, !DIExpression(), !265)
  %57 = getelementptr i8, ptr %54, i64 448, !dbg !300
  %58 = load i32, ptr %57, align 4, !dbg !301
    #dbg_value(i32 %58, !250, !DIExpression(), !265)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #10, !dbg !302
  store i32 %56, ptr %13, align 16, !dbg !303, !DIAssignID !304
    #dbg_assign(i32 %56, !251, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !304, ptr %13, !DIExpression(), !265)
  %59 = getelementptr inbounds nuw i8, ptr %13, i64 4, !dbg !305
  store i32 %58, ptr %59, align 4, !dbg !303, !DIAssignID !306
    #dbg_assign(i32 %58, !251, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !306, ptr %59, !DIExpression(), !265)
  %60 = getelementptr inbounds nuw i8, ptr %13, i64 8, !dbg !307
  store ptr addrspace(271) %48, ptr %60, align 8, !dbg !308, !DIAssignID !309
    #dbg_assign(ptr addrspace(271) %48, !251, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !309, ptr %60, !DIExpression(), !265)
  %61 = getelementptr inbounds nuw i8, ptr %13, i64 12, !dbg !307
  store i32 0, ptr %61, align 4, !dbg !307, !DIAssignID !310
    #dbg_assign(i32 0, !251, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !310, ptr %61, !DIExpression(), !265)
  %62 = getelementptr inbounds nuw i8, ptr %13, i64 16, !dbg !307
  store float 0.000000e+00, ptr %62, align 16, !dbg !311, !DIAssignID !312
    #dbg_assign(float 0.000000e+00, !251, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !312, ptr %62, !DIExpression(), !265)
  %63 = getelementptr inbounds nuw i8, ptr %13, i64 20, !dbg !313
  store float 0.000000e+00, ptr %63, align 4, !dbg !311, !DIAssignID !314
    #dbg_assign(float 0.000000e+00, !251, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !314, ptr %63, !DIExpression(), !265)
  %64 = getelementptr inbounds nuw i8, ptr %13, i64 24, !dbg !313
  store float 0.000000e+00, ptr %64, align 8, !dbg !311, !DIAssignID !315
    #dbg_assign(float 0.000000e+00, !251, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !315, ptr %64, !DIExpression(), !265)
  %65 = getelementptr inbounds nuw i8, ptr %13, i64 28, !dbg !313
  store float 0.000000e+00, ptr %65, align 4, !dbg !311, !DIAssignID !316
    #dbg_assign(float 0.000000e+00, !251, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !316, ptr %65, !DIExpression(), !265)
  %66 = getelementptr inbounds nuw i8, ptr %13, i64 32, !dbg !307
  store float 0.000000e+00, ptr %66, align 16, !dbg !317, !DIAssignID !318
    #dbg_assign(float 0.000000e+00, !251, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !318, ptr %66, !DIExpression(), !265)
  %67 = getelementptr inbounds nuw i8, ptr %13, i64 36, !dbg !319
  store float 0.000000e+00, ptr %67, align 4, !dbg !317, !DIAssignID !320
    #dbg_assign(float 0.000000e+00, !251, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !320, ptr %67, !DIExpression(), !265)
  %68 = getelementptr inbounds nuw i8, ptr %13, i64 40, !dbg !319
  store float 0.000000e+00, ptr %68, align 8, !dbg !317, !DIAssignID !321
    #dbg_assign(float 0.000000e+00, !251, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !321, ptr %68, !DIExpression(), !265)
  %69 = getelementptr inbounds nuw i8, ptr %13, i64 44, !dbg !319
  store float 0.000000e+00, ptr %69, align 4, !dbg !317, !DIAssignID !322
    #dbg_assign(float 0.000000e+00, !251, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !322, ptr %69, !DIExpression(), !265)
  %70 = getelementptr inbounds nuw i8, ptr %13, i64 48, !dbg !307
  store float %6, ptr %70, align 16, !dbg !308, !DIAssignID !323
    #dbg_assign(float %6, !251, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !323, ptr %70, !DIExpression(), !265)
  %71 = getelementptr inbounds nuw i8, ptr %13, i64 52, !dbg !307
  store float %8, ptr %71, align 4, !dbg !308, !DIAssignID !324
    #dbg_assign(float %8, !251, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !324, ptr %71, !DIExpression(), !265)
  %72 = getelementptr inbounds nuw i8, ptr %13, i64 56, !dbg !307
  store i32 %4, ptr %72, align 8, !dbg !308, !DIAssignID !325
    #dbg_assign(i32 %4, !251, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !325, ptr %72, !DIExpression(), !265)
  %73 = getelementptr inbounds nuw i8, ptr %13, i64 60, !dbg !307
  store i32 0, ptr %73, align 4, !dbg !307, !DIAssignID !326
    #dbg_assign(i32 0, !251, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !326, ptr %73, !DIExpression(), !265)
  call void @Vec4_Copy(ptr noundef nonnull %66, ptr noundef %10) #11, !dbg !327
  %74 = load i8, ptr addrspace(271) %26, align 4, !dbg !328
  %75 = and i8 %74, 64, !dbg !330
  %76 = icmp eq i8 %75, 0, !dbg !331
  %77 = select i1 %76, ptr %12, ptr %9
  call void @Vec4_Copy(ptr noundef nonnull %62, ptr noundef %77) #11, !dbg !332
  %78 = call ptr @EftQuad_Create(ptr noundef nonnull %13) #11, !dbg !333
  %79 = addrspacecast ptr %78 to ptr addrspace(271), !dbg !334
  store ptr addrspace(271) %79, ptr %34, align 4, !dbg !335
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 5, !dbg !336
  %81 = load i8, ptr addrspace(271) %80, align 1, !dbg !336
  %82 = zext i8 %81 to i32, !dbg !337
  call void @EftQuad_SetDelay(ptr noundef %78, i32 noundef %82) #11, !dbg !338
  %83 = load ptr addrspace(271), ptr %34, align 4, !dbg !339
  %84 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !340
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 6, !dbg !341
  %86 = load i8, ptr addrspace(271) %85, align 2, !dbg !341
  %87 = zext i8 %86 to i32, !dbg !342
  call void @EftQuad_SetStopDelay(ptr noundef %84, i32 noundef %87) #11, !dbg !343
  %88 = load ptr addrspace(271), ptr %34, align 4, !dbg !344
  %89 = addrspacecast ptr addrspace(271) %88 to ptr, !dbg !345
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 7, !dbg !346
  %91 = load i8, ptr addrspace(271) %90, align 1, !dbg !346
  %92 = zext i8 %91 to i32, !dbg !347
  call void @EftQuad_SetFade(ptr noundef %89, i32 noundef %92) #11, !dbg !348
  %93 = load ptr addrspace(271), ptr %34, align 4, !dbg !349
  %94 = addrspacecast ptr addrspace(271) %93 to ptr, !dbg !350
  %95 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !351
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 2, !dbg !352
  %97 = load i8, ptr addrspace(271) %96, align 2, !dbg !352
  %98 = zext i8 %97 to i32, !dbg !353
  call void @EftQuad_SetTexPair(ptr noundef %94, ptr noundef %95, i32 noundef %98, i32 noundef %98) #11, !dbg !354
  %99 = load i8, ptr addrspace(271) %26, align 4, !dbg !355
  %100 = and i8 %99, 32, !dbg !357
  %101 = icmp eq i8 %100, 0, !dbg !358
  br i1 %101, label %105, label %102, !dbg !359

102:                                              ; preds = %37
  %103 = load ptr addrspace(271), ptr %34, align 4, !dbg !360
  %104 = addrspacecast ptr addrspace(271) %103 to ptr, !dbg !362
  call void @EftQuad_SetViewOnly(ptr noundef %104) #11, !dbg !363
  br label %105, !dbg !364

105:                                              ; preds = %102, %37
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 52, !dbg !365
  %107 = load i8, ptr addrspace(271) %106, align 4, !dbg !365
  %108 = and i8 %107, 8, !dbg !367
  %109 = icmp eq i8 %108, 0, !dbg !368
  br i1 %109, label %113, label %110, !dbg !369

110:                                              ; preds = %105
  %111 = load ptr addrspace(271), ptr %34, align 4, !dbg !370
  %112 = addrspacecast ptr addrspace(271) %111 to ptr, !dbg !372
  call void @EftQuad_SetOwnOrigin(ptr noundef %112, i32 noundef 1) #11, !dbg !373
  br label %113, !dbg !374

113:                                              ; preds = %110, %105
  %114 = load ptr addrspace(271), ptr %34, align 4, !dbg !375
  %115 = addrspacecast ptr addrspace(271) %114 to ptr, !dbg !376
  call void @EftQuad_SetCut(ptr noundef %115, i32 noundef %3) #11, !dbg !377
  %116 = load ptr addrspace(271), ptr %34, align 4, !dbg !378
  %117 = addrspacecast ptr addrspace(271) %116 to ptr, !dbg !379
  call void @EftEmit_TagTask(ptr noundef %117, i32 noundef %4, i32 noundef %3) #11, !dbg !380
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #10, !dbg !381
  br label %118, !dbg !382

118:                                              ; preds = %33, %113, %11
  %119 = getelementptr inbounds ptr addrspace(271), ptr %1, i64 %25, !dbg !383
  %120 = load ptr addrspace(271), ptr %119, align 4, !dbg !383
  %121 = icmp eq ptr addrspace(271) %120, null, !dbg !385
  br i1 %121, label %164, label %122, !dbg !386

122:                                              ; preds = %118
  %123 = and i32 %2, 16, !dbg !387
  %124 = icmp eq i32 %123, 0, !dbg !390
  br i1 %124, label %132, label %125, !dbg !391

125:                                              ; preds = %122
  %126 = and i32 %2, 32, !dbg !392
  %127 = icmp eq i32 %126, 0, !dbg !395
  %128 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !396
  %129 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !396
  br i1 %127, label %131, label %130, !dbg !397

130:                                              ; preds = %125
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #10, !dbg !398
  %p32fix.1 = addrspacecast ptr addrspace(271) %129 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %14, ptr noundef align 4 dereferenceable(16) %p32fix.1, i64 16, i1 false), !dbg !398
  call void @EftQuad_Warp(ptr noundef %128, ptr dead_on_return noundef nonnull %14) #11, !dbg !398
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #10, !dbg !398
  br label %132, !dbg !400

131:                                              ; preds = %125
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #10, !dbg !401
  %p32fix.2 = addrspacecast ptr addrspace(271) %129 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %15, ptr noundef align 4 dereferenceable(16) %p32fix.2, i64 16, i1 false), !dbg !401
  call void @EftQuad_SetPos(ptr noundef %128, ptr dead_on_return noundef nonnull %15) #11, !dbg !401
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #10, !dbg !401
  br label %132

132:                                              ; preds = %130, %131, %122
  %133 = and i32 %2, 64, !dbg !403
  %134 = icmp eq i32 %133, 0, !dbg !405
  br i1 %134, label %138, label %135, !dbg !406

135:                                              ; preds = %132
  %136 = load ptr addrspace(271), ptr %119, align 4, !dbg !407
  %137 = addrspacecast ptr addrspace(271) %136 to ptr, !dbg !409
  call void @EftQuad_SetSize(ptr noundef %137, float noundef %6) #11, !dbg !410
  br label %138, !dbg !411

138:                                              ; preds = %135, %132
  %139 = and i32 %2, 128, !dbg !412
  %140 = icmp eq i32 %139, 0, !dbg !414
  br i1 %140, label %145, label %141, !dbg !415

141:                                              ; preds = %138
  %142 = load ptr addrspace(271), ptr %119, align 4, !dbg !416
  %143 = addrspacecast ptr addrspace(271) %142 to ptr, !dbg !418
  %144 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !419
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #10, !dbg !420
  %p32fix.3 = addrspacecast ptr addrspace(271) %144 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %16, ptr noundef align 4 dereferenceable(16) %p32fix.3, i64 16, i1 false), !dbg !420
  call void @EftQuad_SetDir(ptr noundef %143, ptr dead_on_return noundef nonnull %16) #11, !dbg !420
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #10, !dbg !420
  br label %145, !dbg !421

145:                                              ; preds = %141, %138
  %146 = and i32 %2, 8, !dbg !422
  %147 = icmp eq i32 %146, 0, !dbg !424
  br i1 %147, label %151, label %148, !dbg !425

148:                                              ; preds = %145
  %149 = load ptr addrspace(271), ptr %119, align 4, !dbg !426
  %150 = addrspacecast ptr addrspace(271) %149 to ptr, !dbg !428
  call void @EftQuad_Kill(ptr noundef %150) #11, !dbg !429
  store ptr addrspace(271) null, ptr %119, align 4, !dbg !430
  br label %164, !dbg !431

151:                                              ; preds = %145
  %152 = and i32 %2, 2, !dbg !432
  %153 = icmp eq i32 %152, 0, !dbg !434
  br i1 %153, label %164, label %154, !dbg !435

154:                                              ; preds = %151
  %155 = and i32 %2, 4, !dbg !436
  %156 = icmp eq i32 %155, 0, !dbg !439
  %157 = load ptr addrspace(271), ptr %119, align 4, !dbg !440
  br i1 %156, label %161, label %158, !dbg !441

158:                                              ; preds = %154
  %159 = addrspacecast ptr addrspace(271) %157 to ptr, !dbg !442
  call void @EftQuad_SetStopDelay(ptr noundef %159, i32 noundef 0) #11, !dbg !444
  %160 = load ptr addrspace(271), ptr %119, align 4, !dbg !440
  br label %161, !dbg !445

161:                                              ; preds = %158, %154
  %162 = phi ptr addrspace(271) [ %160, %158 ], [ %157, %154 ], !dbg !440
  %163 = addrspacecast ptr addrspace(271) %162 to ptr, !dbg !446
  call void @EftQuad_Stop(ptr noundef %163) #11, !dbg !447
  br label %164, !dbg !448

164:                                              ; preds = %148, %161, %151, %118
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #10, !dbg !449
  ret void, !dbg !450
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !451 dso_local void @Vec3_ScaleAdd(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !454 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !457 dso_local ptr @EftQuad_Create(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !462 dso_local void @EftQuad_SetDelay(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !465 dso_local void @EftQuad_SetStopDelay(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !466 dso_local void @EftQuad_SetFade(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !467 dso_local void @EftQuad_SetTexPair(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !470 dso_local void @EftQuad_SetViewOnly(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !473 dso_local void @EftQuad_SetOwnOrigin(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !474 dso_local void @EftQuad_SetCut(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !475 dso_local void @EftEmit_TagTask(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !478 dso_local void @EftQuad_Warp(ptr noundef, ptr dead_on_return noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !481 dso_local void @EftQuad_SetPos(ptr noundef, ptr dead_on_return noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !482 dso_local void @EftQuad_SetSize(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !485 dso_local void @EftQuad_SetDir(ptr noundef, ptr dead_on_return noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !486 dso_local void @EftQuad_Kill(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !487 dso_local void @EftQuad_Stop(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftEmit_SpawnType10(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, float noundef %6, float noundef %7, float noundef %8, ptr noundef %9, ptr readnone captures(none) %10, ptr noundef %11) local_unnamed_addr #0 !dbg !488 {
  %13 = alloca %struct.Vec4, align 4, !DIAssignID !528
    #dbg_assign(i1 poison, !504, !DIExpression(), !528, ptr %13, !DIExpression(), !529)
  %14 = alloca %struct.EftArg10, align 16, !DIAssignID !530
    #dbg_assign(i1 poison, !515, !DIExpression(), !530, ptr %14, !DIExpression(), !531)
  %15 = alloca %struct.Vec4, align 4
  %16 = alloca %struct.Vec4, align 4
  %17 = alloca %struct.Vec4, align 4
    #dbg_value(ptr %0, !492, !DIExpression(), !529)
    #dbg_value(ptr %1, !493, !DIExpression(), !529)
    #dbg_value(i32 %2, !494, !DIExpression(), !529)
    #dbg_value(i32 %3, !495, !DIExpression(), !529)
    #dbg_value(i32 %4, !496, !DIExpression(), !529)
    #dbg_value(i32 %5, !497, !DIExpression(), !529)
    #dbg_value(float %6, !498, !DIExpression(), !529)
    #dbg_value(float %7, !499, !DIExpression(), !529)
    #dbg_value(float %8, !500, !DIExpression(), !529)
    #dbg_value(ptr %9, !501, !DIExpression(), !529)
    #dbg_value(ptr poison, !502, !DIExpression(), !529)
    #dbg_value(ptr %11, !503, !DIExpression(), !529)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #10, !dbg !532
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 172, !dbg !533
  %19 = addrspacecast ptr %18 to ptr addrspace(271), !dbg !534
    #dbg_value(ptr addrspace(271) %19, !505, !DIExpression(), !529)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8, !dbg !535
  %21 = load i8, ptr addrspace(271) %20, align 4, !dbg !535
  %22 = zext i8 %21 to i32, !dbg !536
  %23 = add nsw i32 %5, %22, !dbg !537
    #dbg_value(i32 %23, !506, !DIExpression(), !529)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !538
  %25 = load ptr addrspace(271), ptr %24, align 4, !dbg !538
  %26 = sext i32 %23 to i64, !dbg !539
  %27 = getelementptr inbounds %struct.EftEmitDef, ptr addrspace(271) %25, i32 %23, !dbg !540
    #dbg_value(ptr addrspace(271) %27, !507, !DIExpression(), !529)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 16, !dbg !541
  %29 = load float, ptr addrspace(271) %28, align 4, !dbg !541
  %30 = fmul float %7, %29, !dbg !542
  call void @Vec3_ScaleAdd(ptr noundef nonnull %13, ptr noundef %11, ptr noundef %9, float noundef %30) #11, !dbg !543
  %31 = getelementptr inbounds nuw i8, ptr %13, i64 12, !dbg !544
  store float 1.000000e+00, ptr %31, align 4, !dbg !545, !DIAssignID !546
    #dbg_assign(float 1.000000e+00, !504, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !546, ptr %31, !DIExpression(), !529)
  %32 = and i32 %2, 1, !dbg !547
  %33 = icmp eq i32 %32, 0, !dbg !548
  br i1 %33, label %110, label %34, !dbg !549

34:                                               ; preds = %12
  %35 = getelementptr inbounds ptr addrspace(271), ptr %1, i64 %26, !dbg !550
  %36 = load ptr addrspace(271), ptr %35, align 4, !dbg !550
  %37 = icmp eq ptr addrspace(271) %36, null, !dbg !551
  br i1 %37, label %38, label %110, !dbg !552

38:                                               ; preds = %34
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 768, !dbg !553
  %40 = load ptr addrspace(271), ptr %39, align 4, !dbg !553
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 12, !dbg !554
  %42 = load i8, ptr addrspace(271) %41, align 4, !dbg !554
  %43 = zext i8 %42 to i32, !dbg !555
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 1, !dbg !556
  %45 = load i8, ptr addrspace(271) %44, align 1, !dbg !556
  %46 = zext i8 %45 to i32, !dbg !557
  %47 = add nuw nsw i32 %46, %43, !dbg !558
  %48 = mul nuw nsw i32 %47, 264, !dbg !559
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 %48, !dbg !560
    #dbg_value(ptr addrspace(271) %49, !508, !DIExpression(), !531)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 9, !dbg !561
  %51 = load i8, ptr addrspace(271) %50, align 1, !dbg !561
  %52 = zext i8 %51 to i32, !dbg !562
  %53 = add nsw i32 %5, %52, !dbg !563
  %54 = sext i32 %53 to i64, !dbg !564
  %55 = getelementptr %struct.EftEmitRes, ptr %0, i64 %54, !dbg !564
  %56 = getelementptr i8, ptr %55, i64 444, !dbg !564
  %57 = load i32, ptr %56, align 4, !dbg !565
    #dbg_value(i32 %57, !513, !DIExpression(), !531)
  %58 = getelementptr i8, ptr %55, i64 448, !dbg !566
  %59 = load i32, ptr %58, align 4, !dbg !567
    #dbg_value(i32 %59, !514, !DIExpression(), !531)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #10, !dbg !568
  store i32 %57, ptr %14, align 16, !dbg !569, !DIAssignID !570
    #dbg_assign(i32 %57, !515, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !570, ptr %14, !DIExpression(), !531)
  %60 = getelementptr inbounds nuw i8, ptr %14, i64 4, !dbg !571
  store i32 %59, ptr %60, align 4, !dbg !569, !DIAssignID !572
    #dbg_assign(i32 %59, !515, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !572, ptr %60, !DIExpression(), !531)
  %61 = getelementptr inbounds nuw i8, ptr %14, i64 8, !dbg !573
  store ptr addrspace(271) %49, ptr %61, align 8, !dbg !574, !DIAssignID !575
    #dbg_assign(ptr addrspace(271) %49, !515, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !575, ptr %61, !DIExpression(), !531)
  %62 = getelementptr inbounds nuw i8, ptr %14, i64 12, !dbg !573
  store i32 0, ptr %62, align 4, !dbg !573, !DIAssignID !576
    #dbg_assign(i32 0, !515, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !576, ptr %62, !DIExpression(), !531)
  %63 = getelementptr inbounds nuw i8, ptr %14, i64 16, !dbg !573
  store float 0.000000e+00, ptr %63, align 16, !dbg !577, !DIAssignID !578
    #dbg_assign(float 0.000000e+00, !515, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !578, ptr %63, !DIExpression(), !531)
  %64 = getelementptr inbounds nuw i8, ptr %14, i64 20, !dbg !579
  store float 0.000000e+00, ptr %64, align 4, !dbg !577, !DIAssignID !580
    #dbg_assign(float 0.000000e+00, !515, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !580, ptr %64, !DIExpression(), !531)
  %65 = getelementptr inbounds nuw i8, ptr %14, i64 24, !dbg !579
  store float 0.000000e+00, ptr %65, align 8, !dbg !577, !DIAssignID !581
    #dbg_assign(float 0.000000e+00, !515, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !581, ptr %65, !DIExpression(), !531)
  %66 = getelementptr inbounds nuw i8, ptr %14, i64 28, !dbg !579
  store float 0.000000e+00, ptr %66, align 4, !dbg !577, !DIAssignID !582
    #dbg_assign(float 0.000000e+00, !515, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !582, ptr %66, !DIExpression(), !531)
  %67 = getelementptr inbounds nuw i8, ptr %14, i64 32, !dbg !573
  store float 0.000000e+00, ptr %67, align 16, !dbg !583, !DIAssignID !584
    #dbg_assign(float 0.000000e+00, !515, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !584, ptr %67, !DIExpression(), !531)
  %68 = getelementptr inbounds nuw i8, ptr %14, i64 36, !dbg !585
  store float 0.000000e+00, ptr %68, align 4, !dbg !583, !DIAssignID !586
    #dbg_assign(float 0.000000e+00, !515, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !586, ptr %68, !DIExpression(), !531)
  %69 = getelementptr inbounds nuw i8, ptr %14, i64 40, !dbg !585
  store float 0.000000e+00, ptr %69, align 8, !dbg !583, !DIAssignID !587
    #dbg_assign(float 0.000000e+00, !515, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !587, ptr %69, !DIExpression(), !531)
  %70 = getelementptr inbounds nuw i8, ptr %14, i64 44, !dbg !585
  store float 0.000000e+00, ptr %70, align 4, !dbg !583, !DIAssignID !588
    #dbg_assign(float 0.000000e+00, !515, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !588, ptr %70, !DIExpression(), !531)
  %71 = getelementptr inbounds nuw i8, ptr %14, i64 48, !dbg !573
  store float %6, ptr %71, align 16, !dbg !574, !DIAssignID !589
    #dbg_assign(float %6, !515, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !589, ptr %71, !DIExpression(), !531)
  %72 = getelementptr inbounds nuw i8, ptr %14, i64 52, !dbg !573
  store float %8, ptr %72, align 4, !dbg !574, !DIAssignID !590
    #dbg_assign(float %8, !515, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !590, ptr %72, !DIExpression(), !531)
  %73 = getelementptr inbounds nuw i8, ptr %14, i64 56, !dbg !573
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 2, !dbg !591
  %75 = load i8, ptr addrspace(271) %74, align 2, !dbg !592
  %76 = zext i8 %75 to i32, !dbg !593
  store i32 %76, ptr %73, align 8, !dbg !574, !DIAssignID !594
    #dbg_assign(i32 %76, !515, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !594, ptr %73, !DIExpression(), !531)
  %77 = getelementptr inbounds nuw i8, ptr %14, i64 60, !dbg !573
  store i32 %76, ptr %77, align 4, !dbg !574, !DIAssignID !595
    #dbg_assign(i32 %76, !515, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !595, ptr %77, !DIExpression(), !531)
  %78 = getelementptr inbounds nuw i8, ptr %14, i64 64, !dbg !573
  store i32 %4, ptr %78, align 16, !dbg !574, !DIAssignID !596
    #dbg_assign(i32 %4, !515, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !596, ptr %78, !DIExpression(), !531)
  %79 = getelementptr inbounds nuw i8, ptr %14, i64 68, !dbg !573
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(12) %79, i8 0, i64 12, i1 false), !dbg !573, !DIAssignID !597
    #dbg_assign(i8 0, !515, !DIExpression(DW_OP_LLVM_fragment, 544, 96), !597, ptr %79, !DIExpression(), !531)
  call void @Vec4_Copy(ptr noundef nonnull %67, ptr noundef %11) #11, !dbg !598
  %80 = load i8, ptr addrspace(271) %27, align 4, !dbg !599
  %81 = and i8 %80, 64, !dbg !601
  %82 = icmp eq i8 %81, 0, !dbg !602
  %83 = select i1 %82, ptr %13, ptr %9
  call void @Vec4_Copy(ptr noundef nonnull %63, ptr noundef %83) #11, !dbg !603
  %84 = call ptr @EftPart10_Create(ptr noundef nonnull %14) #11, !dbg !604
  %85 = addrspacecast ptr %84 to ptr addrspace(271), !dbg !605
  store ptr addrspace(271) %85, ptr %35, align 4, !dbg !606
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 5, !dbg !607
  %87 = load i8, ptr addrspace(271) %86, align 1, !dbg !607
  %88 = zext i8 %87 to i32, !dbg !608
  call void @EftPart10_SetDelay(ptr noundef %84, i32 noundef %88) #11, !dbg !609
  %89 = load ptr addrspace(271), ptr %35, align 4, !dbg !610
  %90 = addrspacecast ptr addrspace(271) %89 to ptr, !dbg !611
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 6, !dbg !612
  %92 = load i8, ptr addrspace(271) %91, align 2, !dbg !612
  %93 = zext i8 %92 to i32, !dbg !613
  call void @EftPart10_SetHold(ptr noundef %90, i32 noundef %93) #11, !dbg !614
  %94 = load ptr addrspace(271), ptr %35, align 4, !dbg !615
  %95 = addrspacecast ptr addrspace(271) %94 to ptr, !dbg !616
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 7, !dbg !617
  %97 = load i8, ptr addrspace(271) %96, align 1, !dbg !617
  %98 = zext i8 %97 to i32, !dbg !618
  call void @EftPart10_SetFade(ptr noundef %95, i32 noundef %98) #11, !dbg !619
  %99 = load i8, ptr addrspace(271) %27, align 4, !dbg !620
  %100 = and i8 %99, 32, !dbg !622
  %101 = icmp eq i8 %100, 0, !dbg !623
  br i1 %101, label %105, label %102, !dbg !624

102:                                              ; preds = %38
  %103 = load ptr addrspace(271), ptr %35, align 4, !dbg !625
  %104 = addrspacecast ptr addrspace(271) %103 to ptr, !dbg !627
  call void @EftPart10_SetNoDepth(ptr noundef %104) #11, !dbg !628
  br label %105, !dbg !629

105:                                              ; preds = %102, %38
  %106 = load ptr addrspace(271), ptr %35, align 4, !dbg !630
  %107 = addrspacecast ptr addrspace(271) %106 to ptr, !dbg !631
  call void @EftPart10_SetKind(ptr noundef %107, i32 noundef %3) #11, !dbg !632
  %108 = load ptr addrspace(271), ptr %35, align 4, !dbg !633
  %109 = addrspacecast ptr addrspace(271) %108 to ptr, !dbg !634
  call void @EftEmit_TagTask(ptr noundef %109, i32 noundef %4, i32 noundef %3) #11, !dbg !635
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #10, !dbg !636
  br label %110, !dbg !637

110:                                              ; preds = %34, %105, %12
  %111 = getelementptr inbounds ptr addrspace(271), ptr %1, i64 %26, !dbg !638
  %112 = load ptr addrspace(271), ptr %111, align 4, !dbg !638
  %113 = icmp eq ptr addrspace(271) %112, null, !dbg !640
  br i1 %113, label %156, label %114, !dbg !641

114:                                              ; preds = %110
  %115 = and i32 %2, 16, !dbg !642
  %116 = icmp eq i32 %115, 0, !dbg !645
  br i1 %116, label %124, label %117, !dbg !646

117:                                              ; preds = %114
  %118 = and i32 %2, 32, !dbg !647
  %119 = icmp eq i32 %118, 0, !dbg !650
  %120 = addrspacecast ptr addrspace(271) %112 to ptr, !dbg !651
  %121 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !651
  br i1 %119, label %123, label %122, !dbg !652

122:                                              ; preds = %117
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #10, !dbg !653
  %p32fix.4 = addrspacecast ptr addrspace(271) %121 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %15, ptr noundef align 4 dereferenceable(16) %p32fix.4, i64 16, i1 false), !dbg !653
  call void @EftPart10_Warp(ptr noundef %120, ptr dead_on_return noundef nonnull %15) #11, !dbg !653
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #10, !dbg !653
  br label %124, !dbg !655

123:                                              ; preds = %117
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #10, !dbg !656
  %p32fix.5 = addrspacecast ptr addrspace(271) %121 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %16, ptr noundef align 4 dereferenceable(16) %p32fix.5, i64 16, i1 false), !dbg !656
  call void @EftPart10_SetPos(ptr noundef %120, ptr dead_on_return noundef nonnull %16) #11, !dbg !656
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #10, !dbg !656
  br label %124

124:                                              ; preds = %122, %123, %114
  %125 = and i32 %2, 64, !dbg !658
  %126 = icmp eq i32 %125, 0, !dbg !660
  br i1 %126, label %130, label %127, !dbg !661

127:                                              ; preds = %124
  %128 = load ptr addrspace(271), ptr %111, align 4, !dbg !662
  %129 = addrspacecast ptr addrspace(271) %128 to ptr, !dbg !664
  call void @EftPart10_SetSize(ptr noundef %129, float noundef %6) #11, !dbg !665
  br label %130, !dbg !666

130:                                              ; preds = %127, %124
  %131 = and i32 %2, 128, !dbg !667
  %132 = icmp eq i32 %131, 0, !dbg !669
  br i1 %132, label %137, label %133, !dbg !670

133:                                              ; preds = %130
  %134 = load ptr addrspace(271), ptr %111, align 4, !dbg !671
  %135 = addrspacecast ptr addrspace(271) %134 to ptr, !dbg !673
  %136 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !674
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #10, !dbg !675
  %p32fix.6 = addrspacecast ptr addrspace(271) %136 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %17, ptr noundef align 4 dereferenceable(16) %p32fix.6, i64 16, i1 false), !dbg !675
  call void @EftPart10_SetDir(ptr noundef %135, ptr dead_on_return noundef nonnull %17) #11, !dbg !675
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #10, !dbg !675
  br label %137, !dbg !676

137:                                              ; preds = %133, %130
  %138 = and i32 %2, 8, !dbg !677
  %139 = icmp eq i32 %138, 0, !dbg !679
  br i1 %139, label %143, label %140, !dbg !680

140:                                              ; preds = %137
  %141 = load ptr addrspace(271), ptr %111, align 4, !dbg !681
  %142 = addrspacecast ptr addrspace(271) %141 to ptr, !dbg !683
  call void @EftPart10_Kill(ptr noundef %142) #11, !dbg !684
  store ptr addrspace(271) null, ptr %111, align 4, !dbg !685
  br label %156, !dbg !686

143:                                              ; preds = %137
  %144 = and i32 %2, 2, !dbg !687
  %145 = icmp eq i32 %144, 0, !dbg !689
  br i1 %145, label %156, label %146, !dbg !690

146:                                              ; preds = %143
  %147 = and i32 %2, 4, !dbg !691
  %148 = icmp eq i32 %147, 0, !dbg !694
  %149 = load ptr addrspace(271), ptr %111, align 4, !dbg !695
  br i1 %148, label %153, label %150, !dbg !696

150:                                              ; preds = %146
  %151 = addrspacecast ptr addrspace(271) %149 to ptr, !dbg !697
  call void @EftPart10_SetHold(ptr noundef %151, i32 noundef 0) #11, !dbg !699
  %152 = load ptr addrspace(271), ptr %111, align 4, !dbg !695
  br label %153, !dbg !700

153:                                              ; preds = %150, %146
  %154 = phi ptr addrspace(271) [ %152, %150 ], [ %149, %146 ], !dbg !695
  %155 = addrspacecast ptr addrspace(271) %154 to ptr, !dbg !701
  call void @EftPart10_Stop(ptr noundef %155) #11, !dbg !702
  br label %156, !dbg !703

156:                                              ; preds = %140, %153, %143, %110
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #10, !dbg !704
  ret void, !dbg !705
}

; Function Attrs: noimplicitfloat
declare !dbg !706 dso_local ptr @EftPart10_Create(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !710 dso_local void @EftPart10_SetDelay(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !711 dso_local void @EftPart10_SetHold(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !712 dso_local void @EftPart10_SetFade(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !713 dso_local void @EftPart10_SetNoDepth(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !714 dso_local void @EftPart10_SetKind(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !715 dso_local void @EftPart10_Warp(ptr noundef, ptr dead_on_return noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !716 dso_local void @EftPart10_SetPos(ptr noundef, ptr dead_on_return noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !717 dso_local void @EftPart10_SetSize(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !718 dso_local void @EftPart10_SetDir(ptr noundef, ptr dead_on_return noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !719 dso_local void @EftPart10_Kill(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !720 dso_local void @EftPart10_Stop(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftEmit_SpawnType15(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, float noundef %6, float noundef %7, float noundef %8, ptr noundef %9, ptr noundef %10, ptr noundef %11) local_unnamed_addr #0 !dbg !721 {
  %13 = alloca %struct.Vec4, align 4, !DIAssignID !760
    #dbg_assign(i1 poison, !735, !DIExpression(), !760, ptr %13, !DIExpression(), !761)
  %14 = alloca %struct.Vec4, align 4, !DIAssignID !762
    #dbg_assign(i1 poison, !736, !DIExpression(), !762, ptr %14, !DIExpression(), !761)
  %15 = alloca %struct.EftArg15, align 16, !DIAssignID !763
    #dbg_assign(i1 poison, !747, !DIExpression(), !763, ptr %15, !DIExpression(), !764)
  %16 = alloca %struct.Vec4, align 4
  %17 = alloca %struct.Vec4, align 4
  %18 = alloca %struct.Vec4, align 4
  %19 = alloca %struct.Vec4, align 4
  %20 = alloca %struct.Vec4, align 4
    #dbg_value(ptr %0, !723, !DIExpression(), !761)
    #dbg_value(ptr %1, !724, !DIExpression(), !761)
    #dbg_value(i32 %2, !725, !DIExpression(), !761)
    #dbg_value(i32 %3, !726, !DIExpression(), !761)
    #dbg_value(i32 %4, !727, !DIExpression(), !761)
    #dbg_value(i32 %5, !728, !DIExpression(), !761)
    #dbg_value(float %6, !729, !DIExpression(), !761)
    #dbg_value(float %7, !730, !DIExpression(), !761)
    #dbg_value(float %8, !731, !DIExpression(), !761)
    #dbg_value(ptr %9, !732, !DIExpression(), !761)
    #dbg_value(ptr %10, !733, !DIExpression(), !761)
    #dbg_value(ptr %11, !734, !DIExpression(), !761)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #10, !dbg !765
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #10, !dbg !766
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 252, !dbg !767
  %22 = addrspacecast ptr %21 to ptr addrspace(271), !dbg !768
    #dbg_value(ptr addrspace(271) %22, !737, !DIExpression(), !761)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 8, !dbg !769
  %24 = load i8, ptr addrspace(271) %23, align 4, !dbg !769
  %25 = zext i8 %24 to i32, !dbg !770
  %26 = add nsw i32 %5, %25, !dbg !771
    #dbg_value(i32 %26, !738, !DIExpression(), !761)
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !772
  %28 = load ptr addrspace(271), ptr %27, align 4, !dbg !772
  %29 = sext i32 %26 to i64, !dbg !773
  %30 = getelementptr inbounds %struct.EftEmitDef, ptr addrspace(271) %28, i32 %26, !dbg !774
    #dbg_value(ptr addrspace(271) %30, !739, !DIExpression(), !761)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 16, !dbg !775
  %32 = load float, ptr addrspace(271) %31, align 4, !dbg !775
  %33 = fmul float %7, %32, !dbg !776
  call void @Vec3_ScaleAdd(ptr noundef nonnull %13, ptr noundef %11, ptr noundef %9, float noundef %33) #11, !dbg !777
  %34 = getelementptr inbounds nuw i8, ptr %13, i64 12, !dbg !778
  store float 1.000000e+00, ptr %34, align 4, !dbg !779, !DIAssignID !780
    #dbg_assign(float 1.000000e+00, !735, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !780, ptr %34, !DIExpression(), !761)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 20, !dbg !781
  %36 = load float, ptr addrspace(271) %35, align 4, !dbg !781
  %37 = fmul float %7, %36, !dbg !782
  call void @Vec3_ScaleAdd(ptr noundef nonnull %14, ptr noundef %11, ptr noundef %10, float noundef %37) #11, !dbg !783
  %38 = getelementptr inbounds nuw i8, ptr %14, i64 12, !dbg !784
  store float 1.000000e+00, ptr %38, align 4, !dbg !785, !DIAssignID !786
    #dbg_assign(float 1.000000e+00, !736, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !786, ptr %38, !DIExpression(), !761)
  %39 = and i32 %2, 1, !dbg !787
  %40 = icmp eq i32 %39, 0, !dbg !788
  br i1 %40, label %111, label %41, !dbg !789

41:                                               ; preds = %12
  %42 = getelementptr inbounds ptr addrspace(271), ptr %1, i64 %29, !dbg !790
  %43 = load ptr addrspace(271), ptr %42, align 4, !dbg !790
  %44 = icmp eq ptr addrspace(271) %43, null, !dbg !791
  br i1 %44, label %45, label %111, !dbg !792

45:                                               ; preds = %41
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 768, !dbg !793
  %47 = load ptr addrspace(271), ptr %46, align 4, !dbg !793
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 12, !dbg !794
  %49 = load i8, ptr addrspace(271) %48, align 4, !dbg !794
  %50 = zext i8 %49 to i32, !dbg !795
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 1, !dbg !796
  %52 = load i8, ptr addrspace(271) %51, align 1, !dbg !796
  %53 = zext i8 %52 to i32, !dbg !797
  %54 = add nuw nsw i32 %53, %50, !dbg !798
  %55 = mul nuw nsw i32 %54, 264, !dbg !799
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 %55, !dbg !800
    #dbg_value(ptr addrspace(271) %56, !740, !DIExpression(), !764)
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 9, !dbg !801
  %58 = load i8, ptr addrspace(271) %57, align 1, !dbg !801
  %59 = zext i8 %58 to i32, !dbg !802
  %60 = add nsw i32 %5, %59, !dbg !803
  %61 = sext i32 %60 to i64, !dbg !804
  %62 = getelementptr %struct.EftEmitRes, ptr %0, i64 %61, !dbg !804
  %63 = getelementptr i8, ptr %62, i64 444, !dbg !804
  %64 = load i32, ptr %63, align 4, !dbg !805
    #dbg_value(i32 %64, !745, !DIExpression(), !764)
  %65 = getelementptr i8, ptr %62, i64 448, !dbg !806
  %66 = load i32, ptr %65, align 4, !dbg !807
    #dbg_value(i32 %66, !746, !DIExpression(), !764)
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #10, !dbg !808
  store i32 %64, ptr %15, align 16, !dbg !809, !DIAssignID !810
    #dbg_assign(i32 %64, !747, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !810, ptr %15, !DIExpression(), !764)
  %67 = getelementptr inbounds nuw i8, ptr %15, i64 4, !dbg !811
  store i32 %66, ptr %67, align 4, !dbg !809, !DIAssignID !812
    #dbg_assign(i32 %66, !747, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !812, ptr %67, !DIExpression(), !764)
  %68 = getelementptr inbounds nuw i8, ptr %15, i64 8, !dbg !813
  store ptr addrspace(271) %56, ptr %68, align 8, !dbg !814, !DIAssignID !815
    #dbg_assign(ptr addrspace(271) %56, !747, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !815, ptr %68, !DIExpression(), !764)
  %69 = getelementptr inbounds nuw i8, ptr %15, i64 12, !dbg !813
  store i32 0, ptr %69, align 4, !dbg !813, !DIAssignID !816
    #dbg_assign(i32 0, !747, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !816, ptr %69, !DIExpression(), !764)
  %70 = getelementptr inbounds nuw i8, ptr %15, i64 16, !dbg !813
  store float 0.000000e+00, ptr %70, align 16, !dbg !817, !DIAssignID !818
    #dbg_assign(float 0.000000e+00, !747, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !818, ptr %70, !DIExpression(), !764)
  %71 = getelementptr inbounds nuw i8, ptr %15, i64 20, !dbg !819
  store float 0.000000e+00, ptr %71, align 4, !dbg !817, !DIAssignID !820
    #dbg_assign(float 0.000000e+00, !747, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !820, ptr %71, !DIExpression(), !764)
  %72 = getelementptr inbounds nuw i8, ptr %15, i64 24, !dbg !819
  store float 0.000000e+00, ptr %72, align 8, !dbg !817, !DIAssignID !821
    #dbg_assign(float 0.000000e+00, !747, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !821, ptr %72, !DIExpression(), !764)
  %73 = getelementptr inbounds nuw i8, ptr %15, i64 28, !dbg !819
  store float 0.000000e+00, ptr %73, align 4, !dbg !817, !DIAssignID !822
    #dbg_assign(float 0.000000e+00, !747, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !822, ptr %73, !DIExpression(), !764)
  %74 = getelementptr inbounds nuw i8, ptr %15, i64 32, !dbg !813
  store float 0.000000e+00, ptr %74, align 16, !dbg !823, !DIAssignID !824
    #dbg_assign(float 0.000000e+00, !747, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !824, ptr %74, !DIExpression(), !764)
  %75 = getelementptr inbounds nuw i8, ptr %15, i64 36, !dbg !825
  store float 0.000000e+00, ptr %75, align 4, !dbg !823, !DIAssignID !826
    #dbg_assign(float 0.000000e+00, !747, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !826, ptr %75, !DIExpression(), !764)
  %76 = getelementptr inbounds nuw i8, ptr %15, i64 40, !dbg !825
  store float 0.000000e+00, ptr %76, align 8, !dbg !823, !DIAssignID !827
    #dbg_assign(float 0.000000e+00, !747, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !827, ptr %76, !DIExpression(), !764)
  %77 = getelementptr inbounds nuw i8, ptr %15, i64 44, !dbg !825
  store float 0.000000e+00, ptr %77, align 4, !dbg !823, !DIAssignID !828
    #dbg_assign(float 0.000000e+00, !747, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !828, ptr %77, !DIExpression(), !764)
  %78 = getelementptr inbounds nuw i8, ptr %15, i64 48, !dbg !813
  store float %6, ptr %78, align 16, !dbg !814, !DIAssignID !829
    #dbg_assign(float %6, !747, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !829, ptr %78, !DIExpression(), !764)
  %79 = getelementptr inbounds nuw i8, ptr %15, i64 52, !dbg !813
  store float %8, ptr %79, align 4, !dbg !814, !DIAssignID !830
    #dbg_assign(float %8, !747, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !830, ptr %79, !DIExpression(), !764)
  %80 = getelementptr inbounds nuw i8, ptr %15, i64 56, !dbg !813
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 2, !dbg !831
  %82 = load i8, ptr addrspace(271) %81, align 2, !dbg !832
  %83 = zext i8 %82 to i32, !dbg !833
  store i32 %83, ptr %80, align 8, !dbg !814, !DIAssignID !834
    #dbg_assign(i32 %83, !747, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !834, ptr %80, !DIExpression(), !764)
  %84 = getelementptr inbounds nuw i8, ptr %15, i64 60, !dbg !813
  store i32 0, ptr %84, align 4, !dbg !814, !DIAssignID !835
    #dbg_assign(i32 0, !747, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !835, ptr %84, !DIExpression(), !764)
  %85 = getelementptr inbounds nuw i8, ptr %15, i64 64, !dbg !813
  store i32 %4, ptr %85, align 16, !dbg !814, !DIAssignID !836
    #dbg_assign(i32 %4, !747, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !836, ptr %85, !DIExpression(), !764)
  %86 = getelementptr inbounds nuw i8, ptr %15, i64 68, !dbg !813
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(12) %86, i8 0, i64 12, i1 false), !dbg !813, !DIAssignID !837
    #dbg_assign(i8 0, !747, !DIExpression(DW_OP_LLVM_fragment, 544, 96), !837, ptr %86, !DIExpression(), !764)
  %87 = load i8, ptr addrspace(271) %30, align 4, !dbg !838
  %88 = and i8 %87, 64, !dbg !840
  %89 = icmp eq i8 %88, 0, !dbg !841
  %90 = select i1 %89, ptr %13, ptr %9
  %91 = select i1 %89, ptr %14, ptr %10
  call void @Vec4_Copy(ptr noundef nonnull %70, ptr noundef %90) #11, !dbg !842
  call void @Vec4_Copy(ptr noundef nonnull %74, ptr noundef %91) #11, !dbg !842
  %92 = call ptr @EftLink_Create(ptr noundef nonnull %15) #11, !dbg !843
  %93 = addrspacecast ptr %92 to ptr addrspace(271), !dbg !844
  store ptr addrspace(271) %93, ptr %42, align 4, !dbg !845
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 5, !dbg !846
  %95 = load i8, ptr addrspace(271) %94, align 1, !dbg !846
  %96 = zext i8 %95 to i32, !dbg !847
  call void @EftLink_SetDelay(ptr noundef %92, i32 noundef %96) #11, !dbg !848
  %97 = load ptr addrspace(271), ptr %42, align 4, !dbg !849
  %98 = addrspacecast ptr addrspace(271) %97 to ptr, !dbg !850
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 6, !dbg !851
  %100 = load i8, ptr addrspace(271) %99, align 2, !dbg !851
  %101 = zext i8 %100 to i32, !dbg !852
  call void @EftLink_SetStopDelay(ptr noundef %98, i32 noundef %101) #11, !dbg !853
  %102 = load ptr addrspace(271), ptr %42, align 4, !dbg !854
  %103 = addrspacecast ptr addrspace(271) %102 to ptr, !dbg !855
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 7, !dbg !856
  %105 = load i8, ptr addrspace(271) %104, align 1, !dbg !856
  %106 = zext i8 %105 to i32, !dbg !857
  call void @EftLink_SetFade(ptr noundef %103, i32 noundef %106) #11, !dbg !858
  %107 = load ptr addrspace(271), ptr %42, align 4, !dbg !859
  %108 = addrspacecast ptr addrspace(271) %107 to ptr, !dbg !860
  call void @EftLink_SetType(ptr noundef %108, i32 noundef %3) #11, !dbg !861
  %109 = load ptr addrspace(271), ptr %42, align 4, !dbg !862
  %110 = addrspacecast ptr addrspace(271) %109 to ptr, !dbg !863
  call void @EftEmit_TagTask(ptr noundef %110, i32 noundef %4, i32 noundef %3) #11, !dbg !864
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #10, !dbg !865
  br label %111, !dbg !866

111:                                              ; preds = %41, %45, %12
  %112 = getelementptr inbounds ptr addrspace(271), ptr %1, i64 %29, !dbg !867
  %113 = load ptr addrspace(271), ptr %112, align 4, !dbg !867
  %114 = icmp eq ptr addrspace(271) %113, null, !dbg !869
  br i1 %114, label %166, label %115, !dbg !870

115:                                              ; preds = %111
  %116 = and i32 %2, 16, !dbg !871
  %117 = icmp eq i32 %116, 0, !dbg !874
  br i1 %117, label %128, label %118, !dbg !875

118:                                              ; preds = %115
  %119 = and i32 %2, 32, !dbg !876
  %120 = icmp eq i32 %119, 0, !dbg !879
  %121 = addrspacecast ptr addrspace(271) %113 to ptr, !dbg !880
  %122 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !880
  br i1 %120, label %124, label %123, !dbg !881

123:                                              ; preds = %118
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #10, !dbg !882
  %p32fix.7 = addrspacecast ptr addrspace(271) %122 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %16, ptr noundef align 4 dereferenceable(16) %p32fix.7, i64 16, i1 false), !dbg !882
  call void @EftLink_Warp(ptr noundef %121, ptr dead_on_return noundef nonnull %16) #11, !dbg !882
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #10, !dbg !882
  br label %134, !dbg !884

124:                                              ; preds = %118
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #10, !dbg !885
  %p32fix.8 = addrspacecast ptr addrspace(271) %122 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %17, ptr noundef align 4 dereferenceable(16) %p32fix.8, i64 16, i1 false), !dbg !885
  call void @EftLink_SetPos(ptr noundef %121, ptr dead_on_return noundef nonnull %17) #11, !dbg !885
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #10, !dbg !885
  %125 = load ptr addrspace(271), ptr %112, align 4, !dbg !887
  %126 = addrspacecast ptr addrspace(271) %125 to ptr, !dbg !888
  %127 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !889
  call void @llvm.lifetime.start.p0(ptr nonnull %18) #10, !dbg !890
  %p32fix.9 = addrspacecast ptr addrspace(271) %127 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %18, ptr noundef align 4 dereferenceable(16) %p32fix.9, i64 16, i1 false), !dbg !890
  call void @EftLink_SetPos2(ptr noundef %126, ptr dead_on_return noundef nonnull %18) #11, !dbg !890
  call void @llvm.lifetime.end.p0(ptr nonnull %18) #10, !dbg !890
  br label %134

128:                                              ; preds = %115
  %129 = and i32 %2, 512, !dbg !891
  %130 = icmp eq i32 %129, 0, !dbg !893
  br i1 %130, label %134, label %131, !dbg !894

131:                                              ; preds = %128
  %132 = addrspacecast ptr addrspace(271) %113 to ptr, !dbg !895
  %133 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !897
  call void @llvm.lifetime.start.p0(ptr nonnull %19) #10, !dbg !898
  %p32fix.10 = addrspacecast ptr addrspace(271) %133 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %19, ptr noundef align 4 dereferenceable(16) %p32fix.10, i64 16, i1 false), !dbg !898
  call void @EftLink_SetPos2(ptr noundef %132, ptr dead_on_return noundef nonnull %19) #11, !dbg !898
  call void @llvm.lifetime.end.p0(ptr nonnull %19) #10, !dbg !898
  br label %134, !dbg !899

134:                                              ; preds = %128, %131, %123, %124
  %135 = and i32 %2, 64, !dbg !900
  %136 = icmp eq i32 %135, 0, !dbg !902
  br i1 %136, label %140, label %137, !dbg !903

137:                                              ; preds = %134
  %138 = load ptr addrspace(271), ptr %112, align 4, !dbg !904
  %139 = addrspacecast ptr addrspace(271) %138 to ptr, !dbg !906
  call void @EftLink_SetSize(ptr noundef %139, float noundef %6) #11, !dbg !907
  br label %140, !dbg !908

140:                                              ; preds = %137, %134
  %141 = and i32 %2, 128, !dbg !909
  %142 = icmp eq i32 %141, 0, !dbg !911
  br i1 %142, label %147, label %143, !dbg !912

143:                                              ; preds = %140
  %144 = load ptr addrspace(271), ptr %112, align 4, !dbg !913
  %145 = addrspacecast ptr addrspace(271) %144 to ptr, !dbg !915
  %146 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !916
  call void @llvm.lifetime.start.p0(ptr nonnull %20) #10, !dbg !917
  %p32fix.11 = addrspacecast ptr addrspace(271) %146 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %20, ptr noundef align 4 dereferenceable(16) %p32fix.11, i64 16, i1 false), !dbg !917
  call void @EftLink_SetDir(ptr noundef %145, ptr dead_on_return noundef nonnull %20) #11, !dbg !917
  call void @llvm.lifetime.end.p0(ptr nonnull %20) #10, !dbg !917
  br label %147, !dbg !918

147:                                              ; preds = %143, %140
  %148 = and i32 %2, 8, !dbg !919
  %149 = icmp eq i32 %148, 0, !dbg !921
  br i1 %149, label %153, label %150, !dbg !922

150:                                              ; preds = %147
  %151 = load ptr addrspace(271), ptr %112, align 4, !dbg !923
  %152 = addrspacecast ptr addrspace(271) %151 to ptr, !dbg !925
  call void @EftLink_Kill(ptr noundef %152) #11, !dbg !926
  store ptr addrspace(271) null, ptr %112, align 4, !dbg !927
  br label %166, !dbg !928

153:                                              ; preds = %147
  %154 = and i32 %2, 2, !dbg !929
  %155 = icmp eq i32 %154, 0, !dbg !931
  br i1 %155, label %166, label %156, !dbg !932

156:                                              ; preds = %153
  %157 = and i32 %2, 4, !dbg !933
  %158 = icmp eq i32 %157, 0, !dbg !936
  %159 = load ptr addrspace(271), ptr %112, align 4, !dbg !937
  br i1 %158, label %163, label %160, !dbg !938

160:                                              ; preds = %156
  %161 = addrspacecast ptr addrspace(271) %159 to ptr, !dbg !939
  call void @EftLink_SetStopDelay(ptr noundef %161, i32 noundef 0) #11, !dbg !941
  %162 = load ptr addrspace(271), ptr %112, align 4, !dbg !937
  br label %163, !dbg !942

163:                                              ; preds = %160, %156
  %164 = phi ptr addrspace(271) [ %162, %160 ], [ %159, %156 ], !dbg !937
  %165 = addrspacecast ptr addrspace(271) %164 to ptr, !dbg !943
  call void @EftLink_Stop(ptr noundef %165) #11, !dbg !944
  br label %166, !dbg !945

166:                                              ; preds = %150, %163, %153, %111
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #10, !dbg !946
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #10, !dbg !946
  ret void, !dbg !947
}

; Function Attrs: noimplicitfloat
declare !dbg !948 dso_local ptr @EftLink_Create(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !952 dso_local void @EftLink_SetDelay(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !953 dso_local void @EftLink_SetStopDelay(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !954 dso_local void @EftLink_SetFade(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !955 dso_local void @EftLink_SetType(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !956 dso_local void @EftLink_Warp(ptr noundef, ptr dead_on_return noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !957 dso_local void @EftLink_SetPos(ptr noundef, ptr dead_on_return noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !958 dso_local void @EftLink_SetPos2(ptr noundef, ptr dead_on_return noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !959 dso_local void @EftLink_SetSize(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !960 dso_local void @EftLink_SetDir(ptr noundef, ptr dead_on_return noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !961 dso_local void @EftLink_Kill(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !962 dso_local void @EftLink_Stop(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftEmit_SpawnType12(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, float noundef %6, float noundef %7, float noundef %8, ptr noundef %9, ptr noundef %10) local_unnamed_addr #0 !dbg !963 {
  %12 = alloca %struct.Vec4, align 4, !DIAssignID !1003
    #dbg_assign(i1 poison, !976, !DIExpression(), !1003, ptr %12, !DIExpression(), !1004)
  %13 = alloca %struct.EftArg12, align 16, !DIAssignID !1005
    #dbg_assign(i1 poison, !987, !DIExpression(), !1005, ptr %13, !DIExpression(), !1006)
  %14 = alloca %struct.Vec4, align 4
  %15 = alloca %struct.Vec4, align 4
  %16 = alloca %struct.Vec4, align 4
    #dbg_value(ptr %0, !965, !DIExpression(), !1004)
    #dbg_value(ptr %1, !966, !DIExpression(), !1004)
    #dbg_value(i32 %2, !967, !DIExpression(), !1004)
    #dbg_value(i32 %3, !968, !DIExpression(), !1004)
    #dbg_value(i32 %4, !969, !DIExpression(), !1004)
    #dbg_value(i32 %5, !970, !DIExpression(), !1004)
    #dbg_value(float %6, !971, !DIExpression(), !1004)
    #dbg_value(float %7, !972, !DIExpression(), !1004)
    #dbg_value(float %8, !973, !DIExpression(), !1004)
    #dbg_value(ptr %9, !974, !DIExpression(), !1004)
    #dbg_value(ptr %10, !975, !DIExpression(), !1004)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #10, !dbg !1007
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 204, !dbg !1008
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !1009
    #dbg_value(ptr addrspace(271) %18, !977, !DIExpression(), !1004)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 8, !dbg !1010
  %20 = load i8, ptr addrspace(271) %19, align 4, !dbg !1010
  %21 = zext i8 %20 to i32, !dbg !1011
  %22 = add nsw i32 %5, %21, !dbg !1012
    #dbg_value(i32 %22, !978, !DIExpression(), !1004)
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1013
  %24 = load ptr addrspace(271), ptr %23, align 4, !dbg !1013
  %25 = sext i32 %22 to i64, !dbg !1014
  %26 = getelementptr inbounds %struct.EftEmitDef, ptr addrspace(271) %24, i32 %22, !dbg !1015
    #dbg_value(ptr addrspace(271) %26, !979, !DIExpression(), !1004)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 16, !dbg !1016
  %28 = load float, ptr addrspace(271) %27, align 4, !dbg !1016
  %29 = fmul float %7, %28, !dbg !1017
  call void @Vec3_ScaleAdd(ptr noundef nonnull %12, ptr noundef %10, ptr noundef %9, float noundef %29) #11, !dbg !1018
  %30 = getelementptr inbounds nuw i8, ptr %12, i64 12, !dbg !1019
  store float 1.000000e+00, ptr %30, align 4, !dbg !1020, !DIAssignID !1021
    #dbg_assign(float 1.000000e+00, !976, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1021, ptr %30, !DIExpression(), !1004)
  %31 = and i32 %2, 1, !dbg !1022
  %32 = icmp eq i32 %31, 0, !dbg !1023
  br i1 %32, label %108, label %33, !dbg !1024

33:                                               ; preds = %11
  %34 = getelementptr inbounds ptr addrspace(271), ptr %1, i64 %25, !dbg !1025
  %35 = load ptr addrspace(271), ptr %34, align 4, !dbg !1025
  %36 = icmp eq ptr addrspace(271) %35, null, !dbg !1026
  br i1 %36, label %37, label %108, !dbg !1027

37:                                               ; preds = %33
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 768, !dbg !1028
  %39 = load ptr addrspace(271), ptr %38, align 4, !dbg !1028
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 12, !dbg !1029
  %41 = load i8, ptr addrspace(271) %40, align 4, !dbg !1029
  %42 = zext i8 %41 to i32, !dbg !1030
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 1, !dbg !1031
  %44 = load i8, ptr addrspace(271) %43, align 1, !dbg !1031
  %45 = zext i8 %44 to i32, !dbg !1032
  %46 = add nuw nsw i32 %45, %42, !dbg !1033
  %47 = mul nuw nsw i32 %46, 264, !dbg !1034
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 %47, !dbg !1035
    #dbg_value(ptr addrspace(271) %48, !980, !DIExpression(), !1006)
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 9, !dbg !1036
  %50 = load i8, ptr addrspace(271) %49, align 1, !dbg !1036
  %51 = zext i8 %50 to i32, !dbg !1037
  %52 = add nsw i32 %5, %51, !dbg !1038
  %53 = sext i32 %52 to i64, !dbg !1039
  %54 = getelementptr %struct.EftEmitRes, ptr %0, i64 %53, !dbg !1039
  %55 = getelementptr i8, ptr %54, i64 444, !dbg !1039
  %56 = load i32, ptr %55, align 4, !dbg !1040
    #dbg_value(i32 %56, !985, !DIExpression(), !1006)
  %57 = getelementptr i8, ptr %54, i64 448, !dbg !1041
  %58 = load i32, ptr %57, align 4, !dbg !1042
    #dbg_value(i32 %58, !986, !DIExpression(), !1006)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #10, !dbg !1043
  store i32 %56, ptr %13, align 16, !dbg !1044, !DIAssignID !1045
    #dbg_assign(i32 %56, !987, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1045, ptr %13, !DIExpression(), !1006)
  %59 = getelementptr inbounds nuw i8, ptr %13, i64 4, !dbg !1046
  store i32 %58, ptr %59, align 4, !dbg !1044, !DIAssignID !1047
    #dbg_assign(i32 %58, !987, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1047, ptr %59, !DIExpression(), !1006)
  %60 = getelementptr inbounds nuw i8, ptr %13, i64 8, !dbg !1048
  store ptr addrspace(271) %48, ptr %60, align 8, !dbg !1049, !DIAssignID !1050
    #dbg_assign(ptr addrspace(271) %48, !987, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1050, ptr %60, !DIExpression(), !1006)
  %61 = getelementptr inbounds nuw i8, ptr %13, i64 12, !dbg !1048
  store i32 0, ptr %61, align 4, !dbg !1048, !DIAssignID !1051
    #dbg_assign(i32 0, !987, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1051, ptr %61, !DIExpression(), !1006)
  %62 = getelementptr inbounds nuw i8, ptr %13, i64 16, !dbg !1048
  store float 0.000000e+00, ptr %62, align 16, !dbg !1052, !DIAssignID !1053
    #dbg_assign(float 0.000000e+00, !987, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1053, ptr %62, !DIExpression(), !1006)
  %63 = getelementptr inbounds nuw i8, ptr %13, i64 20, !dbg !1054
  store float 0.000000e+00, ptr %63, align 4, !dbg !1052, !DIAssignID !1055
    #dbg_assign(float 0.000000e+00, !987, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1055, ptr %63, !DIExpression(), !1006)
  %64 = getelementptr inbounds nuw i8, ptr %13, i64 24, !dbg !1054
  store float 0.000000e+00, ptr %64, align 8, !dbg !1052, !DIAssignID !1056
    #dbg_assign(float 0.000000e+00, !987, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1056, ptr %64, !DIExpression(), !1006)
  %65 = getelementptr inbounds nuw i8, ptr %13, i64 28, !dbg !1054
  store float 0.000000e+00, ptr %65, align 4, !dbg !1052, !DIAssignID !1057
    #dbg_assign(float 0.000000e+00, !987, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1057, ptr %65, !DIExpression(), !1006)
  %66 = getelementptr inbounds nuw i8, ptr %13, i64 32, !dbg !1048
  store float 0.000000e+00, ptr %66, align 16, !dbg !1058, !DIAssignID !1059
    #dbg_assign(float 0.000000e+00, !987, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1059, ptr %66, !DIExpression(), !1006)
  %67 = getelementptr inbounds nuw i8, ptr %13, i64 36, !dbg !1060
  store float 0.000000e+00, ptr %67, align 4, !dbg !1058, !DIAssignID !1061
    #dbg_assign(float 0.000000e+00, !987, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !1061, ptr %67, !DIExpression(), !1006)
  %68 = getelementptr inbounds nuw i8, ptr %13, i64 40, !dbg !1060
  store float 0.000000e+00, ptr %68, align 8, !dbg !1058, !DIAssignID !1062
    #dbg_assign(float 0.000000e+00, !987, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1062, ptr %68, !DIExpression(), !1006)
  %69 = getelementptr inbounds nuw i8, ptr %13, i64 44, !dbg !1060
  store float 0.000000e+00, ptr %69, align 4, !dbg !1058, !DIAssignID !1063
    #dbg_assign(float 0.000000e+00, !987, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1063, ptr %69, !DIExpression(), !1006)
  %70 = getelementptr inbounds nuw i8, ptr %13, i64 48, !dbg !1048
  store float %6, ptr %70, align 16, !dbg !1049, !DIAssignID !1064
    #dbg_assign(float %6, !987, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !1064, ptr %70, !DIExpression(), !1006)
  %71 = getelementptr inbounds nuw i8, ptr %13, i64 52, !dbg !1048
  store float %8, ptr %71, align 4, !dbg !1049, !DIAssignID !1065
    #dbg_assign(float %8, !987, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !1065, ptr %71, !DIExpression(), !1006)
  %72 = getelementptr inbounds nuw i8, ptr %13, i64 56, !dbg !1048
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 2, !dbg !1066
  %74 = load i8, ptr addrspace(271) %73, align 2, !dbg !1067
  %75 = zext i8 %74 to i32, !dbg !1068
  store i32 %75, ptr %72, align 8, !dbg !1049, !DIAssignID !1069
    #dbg_assign(i32 %75, !987, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !1069, ptr %72, !DIExpression(), !1006)
  %76 = getelementptr inbounds nuw i8, ptr %13, i64 60, !dbg !1048
  store i32 %4, ptr %76, align 4, !dbg !1049, !DIAssignID !1070
    #dbg_assign(i32 %4, !987, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !1070, ptr %76, !DIExpression(), !1006)
  %77 = getelementptr inbounds nuw i8, ptr %13, i64 64, !dbg !1048
  %78 = trunc i32 %3 to i8, !dbg !1071
  store i8 %78, ptr %77, align 16, !dbg !1072, !DIAssignID !1073
    #dbg_assign(i8 %78, !987, !DIExpression(DW_OP_LLVM_fragment, 512, 8), !1073, ptr %77, !DIExpression(), !1006)
  %79 = getelementptr inbounds nuw i8, ptr %13, i64 65, !dbg !1048
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(15) %79, i8 0, i64 15, i1 false), !dbg !1048, !DIAssignID !1074
    #dbg_assign(i8 0, !987, !DIExpression(DW_OP_LLVM_fragment, 520, 120), !1074, ptr %79, !DIExpression(), !1006)
  %80 = load i8, ptr addrspace(271) %26, align 4, !dbg !1075
  %81 = and i8 %80, 64, !dbg !1077
  %82 = icmp eq i8 %81, 0, !dbg !1078
  %83 = select i1 %82, ptr %12, ptr %9
  call void @Vec4_Copy(ptr noundef nonnull %66, ptr noundef %83) #11, !dbg !1079
  call void @Vec4_Copy(ptr noundef nonnull %62, ptr noundef %10) #11, !dbg !1080
  %84 = call ptr @EftZap_Create(ptr noundef nonnull %13) #11, !dbg !1081
  %85 = addrspacecast ptr %84 to ptr addrspace(271), !dbg !1082
  store ptr addrspace(271) %85, ptr %34, align 4, !dbg !1083
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 5, !dbg !1084
  %87 = load i8, ptr addrspace(271) %86, align 1, !dbg !1084
  %88 = zext i8 %87 to i32, !dbg !1085
  call void @EftZap_SetDelay(ptr noundef %84, i32 noundef %88) #11, !dbg !1086
  %89 = load ptr addrspace(271), ptr %34, align 4, !dbg !1087
  %90 = addrspacecast ptr addrspace(271) %89 to ptr, !dbg !1088
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 6, !dbg !1089
  %92 = load i8, ptr addrspace(271) %91, align 2, !dbg !1089
  %93 = zext i8 %92 to i32, !dbg !1090
  call void @EftZap_SetFadeDelay(ptr noundef %90, i32 noundef %93) #11, !dbg !1091
  %94 = load ptr addrspace(271), ptr %34, align 4, !dbg !1092
  %95 = addrspacecast ptr addrspace(271) %94 to ptr, !dbg !1093
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 7, !dbg !1094
  %97 = load i8, ptr addrspace(271) %96, align 1, !dbg !1094
  %98 = zext i8 %97 to i32, !dbg !1095
  call void @EftZap_SetFadeTime(ptr noundef %95, i32 noundef %98) #11, !dbg !1096
  %99 = load i8, ptr addrspace(271) %26, align 4, !dbg !1097
  %100 = and i8 %99, 32, !dbg !1099
  %101 = icmp eq i8 %100, 0, !dbg !1100
  br i1 %101, label %105, label %102, !dbg !1101

102:                                              ; preds = %37
  %103 = load ptr addrspace(271), ptr %34, align 4, !dbg !1102
  %104 = addrspacecast ptr addrspace(271) %103 to ptr, !dbg !1104
  call void @EftZap_SetFlag20000(ptr noundef %104) #11, !dbg !1105
  br label %105, !dbg !1106

105:                                              ; preds = %102, %37
  %106 = load ptr addrspace(271), ptr %34, align 4, !dbg !1107
  %107 = addrspacecast ptr addrspace(271) %106 to ptr, !dbg !1108
  call void @EftEmit_TagTask(ptr noundef %107, i32 noundef %4, i32 noundef %3) #11, !dbg !1109
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #10, !dbg !1110
  br label %108, !dbg !1111

108:                                              ; preds = %33, %105, %11
  %109 = getelementptr inbounds ptr addrspace(271), ptr %1, i64 %25, !dbg !1112
  %110 = load ptr addrspace(271), ptr %109, align 4, !dbg !1112
  %111 = icmp eq ptr addrspace(271) %110, null, !dbg !1114
  br i1 %111, label %154, label %112, !dbg !1115

112:                                              ; preds = %108
  %113 = and i32 %2, 16, !dbg !1116
  %114 = icmp eq i32 %113, 0, !dbg !1119
  br i1 %114, label %122, label %115, !dbg !1120

115:                                              ; preds = %112
  %116 = and i32 %2, 32, !dbg !1121
  %117 = icmp eq i32 %116, 0, !dbg !1124
  %118 = addrspacecast ptr addrspace(271) %110 to ptr, !dbg !1125
  %119 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !1125
  br i1 %117, label %121, label %120, !dbg !1126

120:                                              ; preds = %115
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #10, !dbg !1127
  %p32fix.12 = addrspacecast ptr addrspace(271) %119 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %14, ptr noundef align 4 dereferenceable(16) %p32fix.12, i64 16, i1 false), !dbg !1127
  call void @EftZap_WarpPos(ptr noundef %118, ptr dead_on_return noundef nonnull %14) #11, !dbg !1127
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #10, !dbg !1127
  br label %122, !dbg !1129

121:                                              ; preds = %115
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #10, !dbg !1130
  %p32fix.13 = addrspacecast ptr addrspace(271) %119 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %15, ptr noundef align 4 dereferenceable(16) %p32fix.13, i64 16, i1 false), !dbg !1130
  call void @EftZap_SetPos(ptr noundef %118, ptr dead_on_return noundef nonnull %15) #11, !dbg !1130
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #10, !dbg !1130
  br label %122

122:                                              ; preds = %120, %121, %112
  %123 = and i32 %2, 64, !dbg !1132
  %124 = icmp eq i32 %123, 0, !dbg !1134
  br i1 %124, label %128, label %125, !dbg !1135

125:                                              ; preds = %122
  %126 = load ptr addrspace(271), ptr %109, align 4, !dbg !1136
  %127 = addrspacecast ptr addrspace(271) %126 to ptr, !dbg !1138
  call void @EftZap_SetSize(ptr noundef %127, float noundef %6) #11, !dbg !1139
  br label %128, !dbg !1140

128:                                              ; preds = %125, %122
  %129 = and i32 %2, 128, !dbg !1141
  %130 = icmp eq i32 %129, 0, !dbg !1143
  br i1 %130, label %135, label %131, !dbg !1144

131:                                              ; preds = %128
  %132 = load ptr addrspace(271), ptr %109, align 4, !dbg !1145
  %133 = addrspacecast ptr addrspace(271) %132 to ptr, !dbg !1147
  %134 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !1148
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #10, !dbg !1149
  %p32fix.14 = addrspacecast ptr addrspace(271) %134 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %16, ptr noundef align 4 dereferenceable(16) %p32fix.14, i64 16, i1 false), !dbg !1149
  call void @EftZap_SetDir(ptr noundef %133, ptr dead_on_return noundef nonnull %16) #11, !dbg !1149
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #10, !dbg !1149
  br label %135, !dbg !1150

135:                                              ; preds = %131, %128
  %136 = and i32 %2, 8, !dbg !1151
  %137 = icmp eq i32 %136, 0, !dbg !1153
  br i1 %137, label %141, label %138, !dbg !1154

138:                                              ; preds = %135
  %139 = load ptr addrspace(271), ptr %109, align 4, !dbg !1155
  %140 = addrspacecast ptr addrspace(271) %139 to ptr, !dbg !1157
  call void @EftZap_Kill(ptr noundef %140) #11, !dbg !1158
  store ptr addrspace(271) null, ptr %109, align 4, !dbg !1159
  br label %154, !dbg !1160

141:                                              ; preds = %135
  %142 = and i32 %2, 2, !dbg !1161
  %143 = icmp eq i32 %142, 0, !dbg !1163
  br i1 %143, label %154, label %144, !dbg !1164

144:                                              ; preds = %141
  %145 = and i32 %2, 4, !dbg !1165
  %146 = icmp eq i32 %145, 0, !dbg !1168
  %147 = load ptr addrspace(271), ptr %109, align 4, !dbg !1169
  br i1 %146, label %151, label %148, !dbg !1170

148:                                              ; preds = %144
  %149 = addrspacecast ptr addrspace(271) %147 to ptr, !dbg !1171
  call void @EftZap_SetFadeDelay(ptr noundef %149, i32 noundef 0) #11, !dbg !1173
  %150 = load ptr addrspace(271), ptr %109, align 4, !dbg !1169
  br label %151, !dbg !1174

151:                                              ; preds = %148, %144
  %152 = phi ptr addrspace(271) [ %150, %148 ], [ %147, %144 ], !dbg !1169
  %153 = addrspacecast ptr addrspace(271) %152 to ptr, !dbg !1175
  call void @EftZap_Stop(ptr noundef %153) #11, !dbg !1176
  br label %154, !dbg !1177

154:                                              ; preds = %138, %151, %141, %108
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #10, !dbg !1178
  ret void, !dbg !1179
}

; Function Attrs: noimplicitfloat
declare !dbg !1180 dso_local ptr @EftZap_Create(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1184 dso_local void @EftZap_SetDelay(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1185 dso_local void @EftZap_SetFadeDelay(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1186 dso_local void @EftZap_SetFadeTime(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1187 dso_local void @EftZap_SetFlag20000(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1188 dso_local void @EftZap_WarpPos(ptr noundef, ptr dead_on_return noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1189 dso_local void @EftZap_SetPos(ptr noundef, ptr dead_on_return noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1190 dso_local void @EftZap_SetSize(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1191 dso_local void @EftZap_SetDir(ptr noundef, ptr dead_on_return noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1192 dso_local void @EftZap_Kill(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1193 dso_local void @EftZap_Stop(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftEmit_SpawnOwn(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, float noundef %8) local_unnamed_addr #0 !dbg !1194 {
    #dbg_value(ptr %0, !1236, !DIExpression(), !1245)
    #dbg_value(ptr %1, !1237, !DIExpression(), !1245)
    #dbg_value(ptr %2, !1238, !DIExpression(), !1245)
    #dbg_value(ptr %3, !1239, !DIExpression(), !1245)
    #dbg_value(ptr %4, !1240, !DIExpression(), !1245)
    #dbg_value(i32 %5, !1241, !DIExpression(), !1245)
    #dbg_value(i32 %6, !1242, !DIExpression(), !1245)
    #dbg_value(i32 %7, !1243, !DIExpression(), !1245)
    #dbg_value(float %8, !1244, !DIExpression(), !1245)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 796, !dbg !1246
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !1246
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1247
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 36, !dbg !1248
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !1248
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 6, !dbg !1249
  %16 = load i8, ptr addrspace(271) %15, align 2, !dbg !1249
  %17 = sext i8 %16 to i32, !dbg !1250
  tail call void @EftEmit_Spawn(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4, i32 noundef %12, i32 noundef %17, i32 noundef 1, i32 noundef %5, i32 noundef %6, i32 noundef %7, float noundef %8) #12, !dbg !1251
  ret void, !dbg !1252
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftEmit_Spawn(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %10, float noundef %11) local_unnamed_addr #0 !dbg !1253 {
  %13 = alloca %struct.Vec4, align 4, !DIAssignID !1323
    #dbg_assign(i1 poison, !1269, !DIExpression(), !1323, ptr %13, !DIExpression(), !1324)
  %14 = alloca %struct.Vec4, align 4, !DIAssignID !1325
    #dbg_assign(i1 poison, !1270, !DIExpression(), !1325, ptr %14, !DIExpression(), !1324)
  %15 = alloca %struct.Vec4, align 4, !DIAssignID !1326
    #dbg_assign(i1 poison, !1271, !DIExpression(), !1326, ptr %15, !DIExpression(), !1324)
  %16 = alloca %struct.Vec4, align 4, !DIAssignID !1327
    #dbg_assign(i1 poison, !1272, !DIExpression(), !1327, ptr %16, !DIExpression(), !1324)
  %17 = alloca %struct.Mtx44, align 4, !DIAssignID !1328
    #dbg_assign(i1 poison, !1273, !DIExpression(), !1328, ptr %17, !DIExpression(), !1324)
    #dbg_value(ptr %0, !1257, !DIExpression(), !1324)
    #dbg_value(ptr %1, !1258, !DIExpression(), !1324)
    #dbg_value(ptr %2, !1259, !DIExpression(), !1324)
    #dbg_value(ptr %3, !1260, !DIExpression(), !1324)
    #dbg_value(ptr %4, !1261, !DIExpression(), !1324)
    #dbg_value(i32 %5, !1262, !DIExpression(), !1324)
    #dbg_value(i32 %6, !1263, !DIExpression(), !1324)
    #dbg_value(i32 %7, !1264, !DIExpression(), !1324)
    #dbg_value(i32 %8, !1265, !DIExpression(), !1324)
    #dbg_value(i32 %9, !1266, !DIExpression(), !1324)
    #dbg_value(i32 %10, !1267, !DIExpression(), !1324)
    #dbg_value(float %11, !1268, !DIExpression(), !1324)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #10, !dbg !1329
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #10, !dbg !1330
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #10, !dbg !1331
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #10, !dbg !1332
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #10, !dbg !1333
    #dbg_value(i32 1, !1281, !DIExpression(), !1324)
  %18 = sext i32 %8 to i64, !dbg !1334
  %19 = getelementptr %struct.EftEmitGroup, ptr %0, i64 %18, !dbg !1334
  %20 = getelementptr i8, ptr %19, i64 20, !dbg !1335
  %21 = load i8, ptr %20, align 4, !dbg !1335
  %22 = zext i8 %21 to i32, !dbg !1334
  %23 = add nsw i32 %9, %22, !dbg !1336
    #dbg_value(i32 %23, !1284, !DIExpression(), !1324)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1337
  %25 = load ptr addrspace(271), ptr %24, align 4, !dbg !1337
  %26 = sext i32 %23 to i64, !dbg !1338
  %27 = getelementptr inbounds %struct.EftEmitDef, ptr addrspace(271) %25, i32 %23, !dbg !1339
    #dbg_value(ptr addrspace(271) %27, !1285, !DIExpression(), !1324)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 52, !dbg !1340
  %29 = load i8, ptr addrspace(271) %28, align 4, !dbg !1340
  %30 = zext i8 %29 to i32, !dbg !1342
  %31 = and i32 %30, 1, !dbg !1343
  %32 = icmp eq i32 %31, 0, !dbg !1344
  br i1 %32, label %41, label %33, !dbg !1345

33:                                               ; preds = %12
  %34 = and i32 %30, 16, !dbg !1346
  %35 = icmp eq i32 %34, 0, !dbg !1349
  %36 = tail call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %5) #11, !dbg !1350
  %37 = tail call i32 @BtlCharApi_ObjGetParamFlags0(i32 noundef %36) #11, !dbg !1350
  %38 = and i32 %37, 128, !dbg !1350
  %39 = icmp eq i32 %38, 0, !dbg !1350
  %40 = xor i1 %35, %39, !dbg !1351
  br i1 %40, label %293, label %41, !dbg !1351

41:                                               ; preds = %33, %12
    #dbg_value(i8 poison, !1283, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1324)
  %42 = getelementptr inbounds nuw i8, ptr %1, i64 320, !dbg !1352
  %43 = getelementptr inbounds i8, ptr %42, i64 %26, !dbg !1354
  %44 = load i8, ptr %43, align 1, !dbg !1354
  %45 = and i8 %44, 32, !dbg !1355
  %46 = icmp eq i8 %45, 0, !dbg !1356
  %47 = select i1 %46, i32 10, i32 54, !dbg !1357
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 %47, !dbg !1357
  %49 = load i8, ptr addrspace(271) %48, align 2, !dbg !1324
    #dbg_value(i8 %49, !1283, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1324)
  %50 = zext i8 %49 to i64, !dbg !1358
  %51 = getelementptr inbounds nuw i32, ptr @gEftEmitNodeSlot, i64 %50, !dbg !1358
  %52 = load i32, ptr %51, align 4, !dbg !1359
    #dbg_value(i32 %52, !1282, !DIExpression(), !1324)
  %53 = and i32 %10, 1, !dbg !1360
  %54 = icmp ne i32 %53, 0, !dbg !1362
  %55 = and i8 %44, 2
  %56 = icmp eq i8 %55, 0
  %57 = and i1 %54, %56, !dbg !1363
  br i1 %57, label %58, label %79, !dbg !1363

58:                                               ; preds = %41
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 8, !dbg !1364
  %60 = load i8, ptr addrspace(271) %59, align 4, !dbg !1364
  switch i8 %60, label %71 [
    i8 2, label %61
    i8 6, label %61
  ], !dbg !1369

61:                                               ; preds = %58, %58
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 9, !dbg !1370
  %63 = load i8, ptr addrspace(271) %62, align 1, !dbg !1370
  %64 = icmp eq i8 %63, 0, !dbg !1373
  br i1 %64, label %65, label %293, !dbg !1374

65:                                               ; preds = %61
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 24, !dbg !1375
  %67 = load float, ptr addrspace(271) %66, align 4, !dbg !1375
  %68 = fcmp ugt float %67, 0.000000e+00, !dbg !1377
  br i1 %68, label %69, label %293, !dbg !1378

69:                                               ; preds = %65
  %70 = or i8 %44, 1, !dbg !1379
  store i8 %70, ptr %43, align 1, !dbg !1380
  br label %71, !dbg !1381

71:                                               ; preds = %58, %69
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 9, !dbg !1382
  %73 = load i8, ptr addrspace(271) %72, align 1, !dbg !1382
  %74 = icmp eq i8 %73, 0, !dbg !1384
  br i1 %74, label %75, label %79, !dbg !1385

75:                                               ; preds = %71
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 24, !dbg !1386
  %77 = load float, ptr addrspace(271) %76, align 4, !dbg !1388
    #dbg_value(float %77, !1286, !DIExpression(), !1324)
  %78 = fcmp ugt float %77, 0.000000e+00, !dbg !1389
  br i1 %78, label %82, label %293, !dbg !1391

79:                                               ; preds = %71, %41
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 24, !dbg !1392
  %81 = load float, ptr addrspace(271) %80, align 4, !dbg !1393
    #dbg_value(float %81, !1286, !DIExpression(), !1324)
  br label %82, !dbg !1394

82:                                               ; preds = %75, %79
  %83 = phi float [ %81, %79 ], [ %77, %75 ], !dbg !1324
    #dbg_value(float %83, !1286, !DIExpression(), !1324)
    #dbg_label(!1288, !1395)
  %84 = and i32 %10, 2, !dbg !1396
  %85 = icmp eq i32 %84, 0, !dbg !1398
  br i1 %85, label %92, label %86, !dbg !1399

86:                                               ; preds = %82
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 8, !dbg !1400
  %88 = load i8, ptr addrspace(271) %87, align 4, !dbg !1400
  %89 = icmp eq i8 %88, 2, !dbg !1403
  %90 = and i32 %10, -3
  %91 = select i1 %89, i32 %90, i32 %10, !dbg !1404
  br label %92, !dbg !1404

92:                                               ; preds = %86, %82
  %93 = phi i32 [ %10, %82 ], [ %91, %86 ]
    #dbg_value(i32 %93, !1267, !DIExpression(), !1324)
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 55, !dbg !1405
  %95 = load i8, ptr addrspace(271) %94, align 1, !dbg !1406
  %96 = getelementptr inbounds nuw i8, ptr %1, i64 360, !dbg !1407
  %97 = getelementptr inbounds float, ptr %96, i64 %26, !dbg !1407
  %98 = load float, ptr %97, align 4, !dbg !1407
  switch i8 %95, label %108 [
    i8 0, label %99
    i8 1, label %101
    i8 2, label %104
  ], !dbg !1409

99:                                               ; preds = %92
  %100 = fmul float %11, %98, !dbg !1410
    #dbg_value(float %100, !1287, !DIExpression(), !1324)
  br label %110, !dbg !1411

101:                                              ; preds = %92
  %102 = tail call float @BtlScene_GetCharScale(i32 noundef %5) #11, !dbg !1412
  %103 = fmul float %98, %102, !dbg !1413
    #dbg_value(float %103, !1287, !DIExpression(), !1324)
  br label %110, !dbg !1414

104:                                              ; preds = %92
  %105 = tail call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %5) #11, !dbg !1415
  %106 = tail call float @BtlScene_GetCharScale(i32 noundef %105) #11, !dbg !1416
  %107 = fmul float %98, %106, !dbg !1417
    #dbg_value(float %107, !1287, !DIExpression(), !1324)
  br label %110, !dbg !1418

108:                                              ; preds = %92
  %109 = fmul float %11, %98, !dbg !1419
    #dbg_value(float %109, !1287, !DIExpression(), !1324)
  br label %110, !dbg !1420

110:                                              ; preds = %108, %104, %101, %99
  %111 = phi float [ %109, %108 ], [ %100, %99 ], [ %103, %101 ], [ %107, %104 ], !dbg !1407
    #dbg_value(float %111, !1287, !DIExpression(), !1324)
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 11, !dbg !1421
  %113 = load i8, ptr addrspace(271) %112, align 1, !dbg !1422
  switch i8 %113, label %130 [
    i8 0, label %114
    i8 1, label %115
    i8 2, label %116
    i8 3, label %122
    i8 4, label %128
    i8 5, label %129
  ], !dbg !1423

114:                                              ; preds = %110
  call void @Vec4_Copy(ptr noundef nonnull %15, ptr noundef %4) #11, !dbg !1424
  br label %130, !dbg !1426

115:                                              ; preds = %110
  call void @Vec4_Copy(ptr noundef nonnull %15, ptr noundef %4) #11, !dbg !1427
  call void @Vec3_Scale(ptr noundef nonnull %15, ptr noundef nonnull %15, float noundef -1.000000e+00) #11, !dbg !1428
  br label %130, !dbg !1429

116:                                              ; preds = %110
  call void @Vec4_Set(ptr noundef nonnull %16, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #11, !dbg !1430
  %117 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1431
  %118 = load float, ptr %117, align 4, !dbg !1431
  %119 = fcmp oeq float %118, -1.000000e+00, !dbg !1433
  br i1 %119, label %120, label %121, !dbg !1434

120:                                              ; preds = %116
  call void @Vec4_Set(ptr noundef nonnull %16, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00) #11, !dbg !1435
  br label %121, !dbg !1437

121:                                              ; preds = %120, %116
  call void @Vec3_Cross(ptr noundef nonnull %15, ptr noundef nonnull %4, ptr noundef nonnull %16) #11, !dbg !1438
  call void @Vec3_Cross(ptr noundef nonnull %15, ptr noundef nonnull %4, ptr noundef nonnull %15) #11, !dbg !1439
  br label %130, !dbg !1440

122:                                              ; preds = %110
  call void @Vec4_Set(ptr noundef nonnull %16, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #11, !dbg !1441
  %123 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1442
  %124 = load float, ptr %123, align 4, !dbg !1442
  %125 = fcmp oeq float %124, -1.000000e+00, !dbg !1444
  br i1 %125, label %126, label %127, !dbg !1445

126:                                              ; preds = %122
  call void @Vec4_Set(ptr noundef nonnull %16, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00) #11, !dbg !1446
  br label %127, !dbg !1448

127:                                              ; preds = %126, %122
  call void @Vec3_Cross(ptr noundef nonnull %15, ptr noundef nonnull %4, ptr noundef nonnull %16) #11, !dbg !1449
  call void @Vec3_Cross(ptr noundef nonnull %15, ptr noundef nonnull %4, ptr noundef nonnull %15) #11, !dbg !1450
  call void @Vec3_Scale(ptr noundef nonnull %15, ptr noundef nonnull %15, float noundef -1.000000e+00) #11, !dbg !1451
  br label %130, !dbg !1452

128:                                              ; preds = %110
  call void @Vec4_Set(ptr noundef nonnull %15, float noundef 0.000000e+00, float noundef -1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #11, !dbg !1453
  br label %130, !dbg !1454

129:                                              ; preds = %110
  call void @Vec4_Set(ptr noundef nonnull %15, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #11, !dbg !1455
  br label %130, !dbg !1456

130:                                              ; preds = %110, %129, %128, %127, %121, %115, %114
  %131 = load i32, ptr %2, align 4, !dbg !1457
  %132 = shl nsw i32 %52, 1, !dbg !1459
  %133 = shl nuw i32 2, %132, !dbg !1460
  %134 = and i32 %131, %133, !dbg !1461
  %135 = icmp ne i32 %134, 0, !dbg !1462
    #dbg_value(i32 poison, !1281, !DIExpression(), !1324)
    #dbg_value(i32 0, !1280, !DIExpression(), !1324)
  %136 = icmp sgt i32 %52, -1
  %137 = icmp eq i8 %49, 6
  %138 = zext nneg i32 %52 to i64
  %139 = getelementptr inbounds nuw %struct.EftEmitNode, ptr %2, i64 %138
  %140 = getelementptr inbounds nuw i8, ptr %139, i64 416
  %141 = getelementptr inbounds nuw [2 x %struct.EftEmitNode], ptr %2, i64 %138
  %142 = and i32 %93, 1
  %143 = icmp eq i32 %142, 0
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 12
  %145 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %146 = getelementptr inbounds nuw i8, ptr %4, i64 8
  br label %147, !dbg !1463

147:                                              ; preds = %130, %197
  %148 = phi i1 [ true, %130 ], [ false, %197 ]
  %149 = phi i64 [ 0, %130 ], [ 1, %197 ]
    #dbg_value(i64 %149, !1280, !DIExpression(), !1324)
  %150 = getelementptr inbounds nuw %struct.EftEmitHandles, ptr %1, i64 %149, !dbg !1464
    #dbg_value(ptr addrspace(271) poison, !1289, !DIExpression(), !1465)
  br i1 %136, label %151, label %159, !dbg !1466

151:                                              ; preds = %147
  %152 = load i8, ptr addrspace(271) %27, align 4, !dbg !1467
  %153 = and i8 %152, 8, !dbg !1470
  %154 = icmp eq i8 %153, 0, !dbg !1471
  br i1 %154, label %156, label %155, !dbg !1472

155:                                              ; preds = %151
  call void @Vec4_Copy(ptr noundef nonnull %13, ptr noundef nonnull %140) #11, !dbg !1473
  br label %163, !dbg !1475

156:                                              ; preds = %151
  %157 = getelementptr inbounds nuw %struct.EftEmitNode, ptr %141, i64 %149, !dbg !1476
  %158 = getelementptr inbounds nuw i8, ptr %157, i64 32, !dbg !1478
  call void @Vec4_Copy(ptr noundef nonnull %13, ptr noundef nonnull %158) #11, !dbg !1479
  br label %163

159:                                              ; preds = %147
  br i1 %137, label %160, label %162, !dbg !1480

160:                                              ; preds = %159
    #dbg_value(ptr %13, !1293, !DIExpression(), !1481)
  %161 = call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %5) #11, !dbg !1482
    #dbg_value(i32 %161, !1298, !DIExpression(), !1481)
  call void @BtlCharApi_GetNodePos(i32 noundef %161, i32 noundef 3, ptr noundef nonnull %13) #11, !dbg !1483
  br label %163, !dbg !1484

162:                                              ; preds = %159
  call void @Vec4_Copy(ptr noundef nonnull %13, ptr noundef %3) #11, !dbg !1485
  br label %163

163:                                              ; preds = %160, %162, %155, %156
  br i1 %143, label %185, label %164, !dbg !1487

164:                                              ; preds = %163
  call void @Vec4_Set(ptr noundef nonnull %14, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #11, !dbg !1488
  %165 = load float, ptr addrspace(271) %144, align 4, !dbg !1489
    #dbg_value(float %165, !1299, !DIExpression(), !1490)
  %166 = fcmp ogt float %165, 0.000000e+00, !dbg !1491
  br i1 %166, label %167, label %185, !dbg !1492

167:                                              ; preds = %164
  %168 = call i32 @Port_Rand() #11, !dbg !1493
  %169 = sitofp i32 %168 to float, !dbg !1493
  %170 = fdiv float %169, 0x41DFFFFFE0000000, !dbg !1494
  %171 = fmul float %170, 0x401921FB40000000, !dbg !1495
    #dbg_value(float %171, !1302, !DIExpression(), !1496)
  %172 = fcmp ult float %171, 0x400921FB40000000, !dbg !1497
  %173 = fadd float %171, 0xC01921FB40000000, !dbg !1499
  %174 = select i1 %172, float %171, float %173, !dbg !1499
    #dbg_value(float %174, !1302, !DIExpression(), !1496)
    #dbg_value(float 0.000000e+00, !1307, !DIExpression(), !1500)
  %175 = call i32 @Port_Rand() #11, !dbg !1501
  %176 = sitofp i32 %175 to float, !dbg !1501
  %177 = fdiv float %176, 0x41DFFFFFE0000000, !dbg !1502
  %178 = fmul float %165, %177, !dbg !1503
    #dbg_value(float %178, !1309, !DIExpression(), !1500)
    #dbg_value(float 0.000000e+00, !1310, !DIExpression(), !1500)
    #dbg_value(ptr %14, !1311, !DIExpression(), !1500)
  call void @Vec3_Set(ptr noundef nonnull %14, float noundef 0.000000e+00, float noundef %178, float noundef 0.000000e+00) #11, !dbg !1504
  call void @Mtx_StoreIdentity(ptr noundef nonnull %17) #11, !dbg !1505
  call void @Mtx_RotateZ(ptr noundef nonnull %17, ptr noundef nonnull %17, float noundef %174) #11, !dbg !1506
  call void @Mtx_MulVec4(ptr noundef nonnull %14, ptr noundef nonnull %17, ptr noundef nonnull %14) #11, !dbg !1507
  %179 = load float, ptr %145, align 4, !dbg !1508
  %180 = fneg float %179, !dbg !1509
  %181 = call float @Port_asinf(float noundef %180) #11, !dbg !1510
    #dbg_value(float %181, !1305, !DIExpression(), !1496)
  %182 = load float, ptr %4, align 4, !dbg !1511
  %183 = load float, ptr %146, align 4, !dbg !1512
  %184 = call float @Port_atan2f(float noundef %182, float noundef %183) #11, !dbg !1513
    #dbg_value(float %184, !1306, !DIExpression(), !1496)
  call void @Mtx_StoreIdentity(ptr noundef nonnull %17) #11, !dbg !1514
  call void @Mtx_RotateX(ptr noundef nonnull %17, ptr noundef nonnull %17, float noundef %181) #11, !dbg !1515
  call void @Mtx_RotateY(ptr noundef nonnull %17, ptr noundef nonnull %17, float noundef %184) #11, !dbg !1516
  call void @Mtx_MulVec4(ptr noundef nonnull %14, ptr noundef nonnull %17, ptr noundef nonnull %14) #11, !dbg !1517
  call void @Vec3_Add(ptr noundef nonnull %13, ptr noundef nonnull %13, ptr noundef nonnull %14) #11, !dbg !1518
  br label %185, !dbg !1519

185:                                              ; preds = %164, %167, %163
  switch i32 %8, label %197 [
    i32 0, label %186
    i32 2, label %187
    i32 16, label %188
    i32 17, label %189
    i32 18, label %190
    i32 14, label %191
    i32 5, label %192
    i32 9, label %193
    i32 10, label %194
    i32 15, label %195
    i32 12, label %196
  ], !dbg !1520

186:                                              ; preds = %185
  call void @EftEmit_SpawnType0(ptr noundef %0, ptr noundef %150, i32 noundef %93, i32 noundef %7, i32 noundef %5, i32 noundef %9, ptr noundef nonnull %13, float noundef %111, float noundef %11, float noundef %83, ptr noundef nonnull %15) #11, !dbg !1521
  br label %197, !dbg !1523

187:                                              ; preds = %185
  call void @EftEmit_SpawnType2(ptr noundef %0, ptr noundef %150, i32 noundef %93, i32 noundef %7, i32 noundef %5, i32 noundef %9, ptr noundef nonnull %13, ptr noundef nonnull %15, float noundef %111, float noundef %11, float noundef %83) #11, !dbg !1524
  br label %197, !dbg !1525

188:                                              ; preds = %185
  call void @EftEmit_SpawnType16(ptr noundef %0, ptr noundef %150, i32 noundef %93, i32 noundef %7, i32 noundef %5, i32 noundef %9, ptr noundef nonnull %13, ptr noundef nonnull %15, float noundef %111, float noundef %11, float noundef %83) #11, !dbg !1526
  br label %197, !dbg !1527

189:                                              ; preds = %185
  call void @EftEmit_SpawnType17(ptr noundef %0, ptr noundef %150, i32 noundef %93, i32 noundef %7, i32 noundef %5, i32 noundef %6, i32 noundef %9, ptr noundef nonnull %13, ptr noundef %3, ptr noundef nonnull %15, float noundef %111, float noundef %11, float noundef %83) #11, !dbg !1528
  br label %197, !dbg !1529

190:                                              ; preds = %185
  call void @EftEmit_SpawnType18(ptr noundef %0, ptr noundef %150, i32 noundef %93, i32 noundef %7, i32 noundef %5, i32 noundef %6, i32 noundef %9, ptr noundef nonnull %13, ptr noundef nonnull %15, float noundef %111, float noundef %11, float noundef %83) #11, !dbg !1530
  br label %197, !dbg !1531

191:                                              ; preds = %185
  call void @EftEmit_SpawnType14(ptr noundef %0, ptr noundef %150, i32 noundef %93, i32 noundef %7, i32 noundef %5, i32 noundef %9, ptr noundef nonnull %13, ptr noundef nonnull %15, float noundef %111, float noundef %11, float noundef %83) #11, !dbg !1532
  br label %197, !dbg !1533

192:                                              ; preds = %185
  call void @EftEmit_SpawnType5(ptr noundef %0, ptr noundef %150, i32 noundef %93, i32 noundef %7, i32 noundef %5, i32 noundef %9, ptr noundef nonnull %13, ptr noundef nonnull %15, float noundef %111, float noundef %11, float noundef %83) #11, !dbg !1534
  br label %197, !dbg !1535

193:                                              ; preds = %185
  call void @EftEmit_SpawnType9(ptr noundef %0, ptr noundef %150, i32 noundef %93, i32 noundef %7, i32 noundef %5, i32 noundef %9, float noundef %111, float noundef %11, float noundef %83, ptr noundef nonnull %13, ptr noundef nonnull %15) #12, !dbg !1536
  br label %197, !dbg !1537

194:                                              ; preds = %185
  call void @EftEmit_SpawnType10(ptr noundef %0, ptr noundef %150, i32 noundef %93, i32 noundef %7, i32 noundef %5, i32 noundef %9, float noundef %111, float noundef %11, float noundef %83, ptr noundef nonnull %13, ptr poison, ptr noundef nonnull %15) #12, !dbg !1538
  br label %197, !dbg !1539

195:                                              ; preds = %185
  call void @EftEmit_SpawnType15(ptr noundef %0, ptr noundef %150, i32 noundef %93, i32 noundef %7, i32 noundef %5, i32 noundef %9, float noundef %111, float noundef %11, float noundef %83, ptr noundef nonnull %13, ptr noundef %3, ptr noundef nonnull %15) #12, !dbg !1540
  br label %197, !dbg !1541

196:                                              ; preds = %185
  call void @EftEmit_SpawnType12(ptr noundef %0, ptr noundef %150, i32 noundef %93, i32 noundef %7, i32 noundef %5, i32 noundef %9, float noundef %111, float noundef %11, float noundef %83, ptr noundef nonnull %13, ptr noundef nonnull %15) #12, !dbg !1542
  br label %197, !dbg !1543

197:                                              ; preds = %185, %196, %195, %194, %193, %192, %191, %190, %189, %188, %187, %186
    #dbg_value(i64 %149, !1280, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1324)
  %198 = and i1 %135, %148, !dbg !1544
  br i1 %198, label %147, label %199, !dbg !1545, !llvm.loop !1546

199:                                              ; preds = %197
  %200 = load i8, ptr %43, align 1, !dbg !1549
  %201 = and i8 %200, -7, !dbg !1550
  %202 = or disjoint i8 %201, 2, !dbg !1550
  %203 = select i1 %143, i8 %200, i8 %202, !dbg !1550
  %204 = and i32 %93, 3, !dbg !1552
  %205 = icmp eq i32 %204, 0, !dbg !1552
  br i1 %205, label %211, label %206, !dbg !1552

206:                                              ; preds = %199
  %207 = trunc i32 %93 to i8, !dbg !1553
  %208 = shl i8 %207, 1, !dbg !1553
  %209 = and i8 %208, 4, !dbg !1553
  %210 = or i8 %203, %209, !dbg !1553
  store i8 %210, ptr %43, align 1, !dbg !1552
  br label %211, !dbg !1552

211:                                              ; preds = %199, %206
  %212 = and i8 %203, 2, !dbg !1552
  %213 = icmp eq i8 %212, 0, !dbg !1555
  br i1 %213, label %293, label %214, !dbg !1556

214:                                              ; preds = %211
  %215 = load ptr addrspace(271), ptr %24, align 4, !dbg !1557
  %216 = getelementptr inbounds %struct.EftEmitDef, ptr addrspace(271) %215, i32 %23, !dbg !1558
    #dbg_value(ptr addrspace(271) %216, !1285, !DIExpression(), !1324)
  %217 = and i32 %93, 64, !dbg !1559
  %218 = icmp eq i32 %217, 0, !dbg !1560
  br i1 %218, label %293, label %219, !dbg !1561

219:                                              ; preds = %214
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %216, i32 40, !dbg !1562
  %221 = load float, ptr addrspace(271) %220, align 4, !dbg !1562
  %222 = fcmp ogt float %221, 0.000000e+00, !dbg !1563
  br i1 %222, label %223, label %268, !dbg !1564

223:                                              ; preds = %219
  %224 = fmul float %221, 3.000000e+01, !dbg !1565
    #dbg_value(float %224, !1312, !DIExpression(), !1566)
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %216, i32 44, !dbg !1567
  %226 = load float, ptr addrspace(271) %225, align 4, !dbg !1567
  %227 = fmul float %224, %226, !dbg !1568
    #dbg_value(float %227, !1319, !DIExpression(), !1566)
  %228 = getelementptr inbounds nuw i8, ptr %1, i64 520, !dbg !1569
  %229 = getelementptr inbounds float, ptr %228, i64 %26, !dbg !1570
  %230 = load float, ptr %229, align 4, !dbg !1570
  %231 = fadd float %230, 1.000000e+00, !dbg !1571
    #dbg_value(float %231, !1320, !DIExpression(), !1566)
  store float %231, ptr %229, align 4, !dbg !1572
  %232 = fcmp olt float %231, %227, !dbg !1573
  br i1 %232, label %233, label %246, !dbg !1575

233:                                              ; preds = %223
  %234 = fdiv float %231, %227, !dbg !1576
    #dbg_value(float %234, !1322, !DIExpression(), !1566)
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %216, i32 32, !dbg !1578
  %236 = load float, ptr addrspace(271) %235, align 4, !dbg !1578
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %216, i32 28, !dbg !1579
  %238 = load float, ptr addrspace(271) %237, align 4, !dbg !1579
  %239 = fsub float %236, %238, !dbg !1580
    #dbg_value(float %239, !1321, !DIExpression(), !1566)
  %240 = fmul float %234, %239, !dbg !1581
  %241 = fadd float %238, %240, !dbg !1582
  %242 = getelementptr inbounds nuw i8, ptr %1, i64 360, !dbg !1583
  %243 = getelementptr inbounds float, ptr %242, i64 %26, !dbg !1584
  store float %241, ptr %243, align 4, !dbg !1585
  %244 = fcmp olt float %241, 0.000000e+00, !dbg !1586
  br i1 %244, label %245, label %293, !dbg !1588

245:                                              ; preds = %233
  store float 0.000000e+00, ptr %243, align 4, !dbg !1589
  br label %293, !dbg !1591

246:                                              ; preds = %223
  %247 = fcmp olt float %231, %224, !dbg !1592
  br i1 %247, label %248, label %263, !dbg !1594

248:                                              ; preds = %246
  %249 = fsub float %231, %227, !dbg !1595
  %250 = fsub float %224, %227, !dbg !1597
  %251 = fdiv float %249, %250, !dbg !1598
    #dbg_value(float %251, !1322, !DIExpression(), !1566)
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %216, i32 36, !dbg !1599
  %253 = load float, ptr addrspace(271) %252, align 4, !dbg !1599
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %216, i32 32, !dbg !1600
  %255 = load float, ptr addrspace(271) %254, align 4, !dbg !1600
  %256 = fsub float %253, %255, !dbg !1601
    #dbg_value(float %256, !1321, !DIExpression(), !1566)
  %257 = fmul float %251, %256, !dbg !1602
  %258 = fadd float %255, %257, !dbg !1603
  %259 = getelementptr inbounds nuw i8, ptr %1, i64 360, !dbg !1604
  %260 = getelementptr inbounds float, ptr %259, i64 %26, !dbg !1605
  store float %258, ptr %260, align 4, !dbg !1606
  %261 = fcmp olt float %258, 0.000000e+00, !dbg !1607
  br i1 %261, label %262, label %293, !dbg !1609

262:                                              ; preds = %248
  store float 0.000000e+00, ptr %260, align 4, !dbg !1610
  br label %293, !dbg !1612

263:                                              ; preds = %246
  %264 = getelementptr inbounds nuw i8, ptr addrspace(271) %216, i32 36, !dbg !1613
  %265 = load float, ptr addrspace(271) %264, align 4, !dbg !1615
  %266 = getelementptr inbounds nuw i8, ptr %1, i64 360, !dbg !1616
  %267 = getelementptr inbounds float, ptr %266, i64 %26, !dbg !1617
  store float %265, ptr %267, align 4, !dbg !1618
  br label %293

268:                                              ; preds = %219
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %216, i32 48, !dbg !1619
  %270 = load float, ptr addrspace(271) %269, align 4, !dbg !1619
  %271 = getelementptr inbounds nuw i8, ptr %1, i64 360, !dbg !1621
  %272 = getelementptr inbounds float, ptr %271, i64 %26, !dbg !1622
  %273 = load float, ptr %272, align 4, !dbg !1623
  %274 = fadd float %270, %273, !dbg !1624
  store float %274, ptr %272, align 4, !dbg !1625
  %275 = getelementptr inbounds nuw i8, ptr addrspace(271) %216, i32 36, !dbg !1626
  %276 = load float, ptr addrspace(271) %275, align 4, !dbg !1626
  %277 = fcmp une float %276, 0.000000e+00, !dbg !1628
  br i1 %277, label %278, label %293, !dbg !1629

278:                                              ; preds = %268
  %279 = load float, ptr addrspace(271) %269, align 4, !dbg !1630
  %280 = fcmp ogt float %279, 0.000000e+00, !dbg !1633
  br i1 %280, label %281, label %284, !dbg !1634

281:                                              ; preds = %278
  %282 = fcmp olt float %276, %274, !dbg !1635
  br i1 %282, label %283, label %293, !dbg !1638

283:                                              ; preds = %281
  store float %276, ptr %272, align 4, !dbg !1639
  br label %293, !dbg !1641

284:                                              ; preds = %278
  %285 = fcmp olt float %279, 0.000000e+00, !dbg !1642
  br i1 %285, label %286, label %293, !dbg !1644

286:                                              ; preds = %284
  %287 = fcmp olt float %274, %276, !dbg !1645
  %288 = select i1 %287, float %276, float %274, !dbg !1648
  %289 = fcmp olt float %288, 0.000000e+00, !dbg !1649
  %290 = or i1 %287, %289, !dbg !1651
  br i1 %290, label %291, label %293, !dbg !1651

291:                                              ; preds = %286
  %292 = select i1 %289, float 0.000000e+00, float %288, !dbg !1652
  store float %292, ptr %272, align 4, !dbg !1651
  br label %293, !dbg !1651

293:                                              ; preds = %291, %286, %33, %211, %283, %281, %284, %268, %214, %263, %262, %248, %233, %245, %75, %65, %61
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #10, !dbg !1651
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #10, !dbg !1651
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #10, !dbg !1651
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #10, !dbg !1651
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #10, !dbg !1651
  ret void, !dbg !1653
}

; Function Attrs: noimplicitfloat
declare !dbg !1654 dso_local i32 @BtlCharApi_ObjGetParamFlags0(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1657 dso_local i32 @BtlCharApi_GetOpponentObjId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1658 dso_local float @BtlScene_GetCharScale(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1661 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1664 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1667 dso_local void @Vec3_Cross(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1670 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1673 dso_local i32 @Port_Rand() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1676 dso_local void @Vec3_Set(ptr noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1679 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1683 dso_local void @Mtx_RotateZ(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1686 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1689 dso_local float @Port_asinf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1692 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1695 dso_local void @Mtx_RotateX(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1696 dso_local void @Mtx_RotateY(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1697 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1698 dso_local void @EftEmit_SpawnType0(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef, float noundef, float noundef, float noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1701 dso_local void @EftEmit_SpawnType2(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef, ptr noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1704 dso_local void @EftEmit_SpawnType16(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef, ptr noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1705 dso_local void @EftEmit_SpawnType17(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef, ptr noundef, ptr noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1708 dso_local void @EftEmit_SpawnType18(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef, ptr noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1711 dso_local void @EftEmit_SpawnType14(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef, ptr noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1712 dso_local void @EftEmit_SpawnType5(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef, ptr noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftEmit_MarkCond(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef captures(none) %3) local_unnamed_addr #0 !dbg !1713 {
    #dbg_value(i32 %0, !1717, !DIExpression(), !1738)
    #dbg_value(i32 %1, !1718, !DIExpression(), !1738)
    #dbg_value(ptr %2, !1719, !DIExpression(), !1738)
    #dbg_value(ptr %3, !1720, !DIExpression(), !1738)
  %5 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 2) #11, !dbg !1739
  %6 = icmp ne i32 %5, 0, !dbg !1740
  %7 = zext i1 %6 to i32, !dbg !1741
    #dbg_value(i32 %7, !1721, !DIExpression(), !1738)
  %8 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 4) #11, !dbg !1742
  %9 = icmp eq i32 %8, 0, !dbg !1744
  %10 = or disjoint i32 %7, 2
  %11 = select i1 %9, i32 %7, i32 %10, !dbg !1745
    #dbg_value(i32 %11, !1721, !DIExpression(), !1738)
  %12 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 16) #11, !dbg !1746
  %13 = icmp eq i32 %12, 0, !dbg !1748
  %14 = or disjoint i32 %11, 4, !dbg !1749
  %15 = select i1 %13, i32 %11, i32 %14, !dbg !1749
    #dbg_value(i32 %15, !1721, !DIExpression(), !1738)
  %16 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 32) #11, !dbg !1750
  %17 = icmp eq i32 %16, 0, !dbg !1752
  %18 = or disjoint i32 %15, 8, !dbg !1753
  %19 = select i1 %17, i32 %15, i32 %18, !dbg !1753
    #dbg_value(i32 %19, !1721, !DIExpression(), !1738)
  %20 = tail call i32 @EftShot_TestBits(i32 noundef %0, i32 noundef 64) #11, !dbg !1754
  %21 = icmp eq i32 %20, 0, !dbg !1756
  %22 = or i32 %19, 16, !dbg !1757
  %23 = select i1 %21, i32 %19, i32 %22, !dbg !1757
    #dbg_value(i32 %23, !1721, !DIExpression(), !1738)
  %24 = icmp eq i32 %1, 0, !dbg !1758
  %25 = or i32 %23, 32, !dbg !1760
  %26 = select i1 %24, i32 %23, i32 %25, !dbg !1760
    #dbg_value(i32 %26, !1721, !DIExpression(), !1738)
  %27 = load ptr addrspace(271), ptr %2, align 4, !dbg !1761
    #dbg_value(ptr addrspace(271) %27, !1725, !DIExpression(), !1738)
    #dbg_value(i32 0, !1722, !DIExpression(), !1738)
  %28 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %29 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %30 = getelementptr inbounds nuw i8, ptr %3, i64 320
    #dbg_value(i32 0, !1723, !DIExpression(), !1738)
  br label %31, !dbg !1762

31:                                               ; preds = %4, %79
  %32 = phi i64 [ 0, %4 ], [ %80, %79 ]
    #dbg_value(i64 %32, !1723, !DIExpression(), !1738)
  %33 = load i32, ptr addrspace(271) %27, align 4, !dbg !1763
  %34 = trunc nuw nsw i64 %32 to i32, !dbg !1764
  %35 = shl nuw nsw i32 1, %34, !dbg !1764
  %36 = and i32 %33, %35, !dbg !1765
  %37 = icmp eq i32 %36, 0, !dbg !1766
  br i1 %37, label %79, label %38, !dbg !1767

38:                                               ; preds = %31
  %39 = getelementptr inbounds nuw %struct.EftEmitGroup, ptr %28, i64 %32, !dbg !1768
  %40 = addrspacecast ptr %39 to ptr addrspace(271), !dbg !1769
    #dbg_value(ptr addrspace(271) %40, !1726, !DIExpression(), !1770)
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !1771
    #dbg_value(ptr addrspace(271) %41, !1733, !DIExpression(), !1770)
  %42 = icmp eq ptr addrspace(271) %41, null, !dbg !1772
  br i1 %42, label %79, label %43, !dbg !1774

43:                                               ; preds = %38
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 1
    #dbg_value(i32 0, !1724, !DIExpression(), !1738)
  %45 = load i8, ptr addrspace(271) %44, align 1, !dbg !1775
  %46 = icmp eq i8 %45, 0, !dbg !1776
  br i1 %46, label %79, label %47, !dbg !1777

47:                                               ; preds = %43
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 8
  br label %49, !dbg !1777

49:                                               ; preds = %47, %74
  %50 = phi i8 [ %45, %47 ], [ %75, %74 ]
  %51 = phi i32 [ 0, %47 ], [ %76, %74 ]
    #dbg_value(i32 %51, !1724, !DIExpression(), !1738)
  %52 = load i8, ptr addrspace(271) %48, align 4, !dbg !1778
  %53 = zext i8 %52 to i32, !dbg !1779
  %54 = add nuw nsw i32 %51, %53, !dbg !1780
    #dbg_value(i32 %54, !1734, !DIExpression(), !1781)
  %55 = load ptr addrspace(271), ptr %29, align 4, !dbg !1782
  %56 = zext nneg i32 %54 to i64, !dbg !1783
  %57 = getelementptr inbounds nuw %struct.EftEmitDef, ptr addrspace(271) %55, i32 %54, !dbg !1784
    #dbg_value(ptr addrspace(271) %57, !1737, !DIExpression(), !1781)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 52, !dbg !1785
  %59 = load i8, ptr addrspace(271) %58, align 4, !dbg !1785
  %60 = and i8 %59, 4, !dbg !1787
  %61 = icmp eq i8 %60, 0, !dbg !1788
  br i1 %61, label %74, label %62, !dbg !1789

62:                                               ; preds = %49
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 53, !dbg !1790
  %64 = load i8, ptr addrspace(271) %63, align 1, !dbg !1790
  %65 = zext nneg i8 %64 to i32, !dbg !1791
  %66 = shl nuw i32 1, %65, !dbg !1792
  %67 = and i32 %66, %26, !dbg !1793
  %68 = icmp eq i32 %67, 0, !dbg !1794
  br i1 %68, label %74, label %69, !dbg !1795

69:                                               ; preds = %62
  %70 = getelementptr inbounds nuw i8, ptr %30, i64 %56, !dbg !1796
  %71 = load i8, ptr %70, align 1, !dbg !1798
  %72 = or i8 %71, 32, !dbg !1799
  store i8 %72, ptr %70, align 1, !dbg !1800
  %73 = load i8, ptr addrspace(271) %44, align 1, !dbg !1775
  br label %74, !dbg !1801

74:                                               ; preds = %69, %62, %49
  %75 = phi i8 [ %73, %69 ], [ %50, %62 ], [ %50, %49 ], !dbg !1775
  %76 = add nuw nsw i32 %51, 1, !dbg !1802
    #dbg_value(i32 %76, !1724, !DIExpression(), !1738)
  %77 = zext i8 %75 to i32, !dbg !1803
  %78 = icmp samesign ult i32 %76, %77, !dbg !1804
  br i1 %78, label %49, label %79, !dbg !1805, !llvm.loop !1806

79:                                               ; preds = %74, %43, %38, %31
  %80 = add nuw nsw i64 %32, 1, !dbg !1809
    #dbg_value(i64 %80, !1723, !DIExpression(), !1738)
  %81 = icmp eq i64 %80, 19, !dbg !1810
  br i1 %81, label %82, label %31, !dbg !1811, !llvm.loop !1812

82:                                               ; preds = %79, %130
  %83 = phi i64 [ %131, %130 ], [ 0, %79 ]
    #dbg_value(i64 %83, !1723, !DIExpression(), !1738)
  %84 = load i32, ptr addrspace(271) %27, align 4, !dbg !1763
  %85 = trunc nuw nsw i64 %83 to i32, !dbg !1764
  %86 = shl nuw nsw i32 1, %85, !dbg !1764
  %87 = and i32 %84, %86, !dbg !1765
  %88 = icmp eq i32 %87, 0, !dbg !1815
  br i1 %88, label %130, label %89, !dbg !1816

89:                                               ; preds = %82
  %90 = getelementptr inbounds nuw %struct.EftEmitGroup, ptr %28, i64 %83, !dbg !1817
  %91 = addrspacecast ptr %90 to ptr addrspace(271), !dbg !1818
    #dbg_value(ptr addrspace(271) %91, !1726, !DIExpression(), !1770)
  %92 = load ptr addrspace(271), ptr addrspace(271) %91, align 4, !dbg !1819
    #dbg_value(ptr addrspace(271) %92, !1733, !DIExpression(), !1770)
  %93 = icmp eq ptr addrspace(271) %92, null, !dbg !1820
  br i1 %93, label %130, label %94, !dbg !1821

94:                                               ; preds = %89
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 1
    #dbg_value(i32 0, !1724, !DIExpression(), !1738)
  %96 = load i8, ptr addrspace(271) %95, align 1, !dbg !1775
  %97 = icmp eq i8 %96, 0, !dbg !1822
  br i1 %97, label %130, label %98, !dbg !1823

98:                                               ; preds = %94
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 8
  br label %100, !dbg !1824

100:                                              ; preds = %125, %98
  %101 = phi i8 [ %96, %98 ], [ %126, %125 ]
  %102 = phi i32 [ 0, %98 ], [ %127, %125 ]
    #dbg_value(i32 %102, !1724, !DIExpression(), !1738)
  %103 = load i8, ptr addrspace(271) %99, align 4, !dbg !1778
  %104 = zext i8 %103 to i32, !dbg !1779
  %105 = add nuw nsw i32 %102, %104, !dbg !1825
    #dbg_value(i32 %105, !1734, !DIExpression(), !1781)
  %106 = load ptr addrspace(271), ptr %29, align 4, !dbg !1782
  %107 = zext nneg i32 %105 to i64, !dbg !1783
  %108 = getelementptr inbounds nuw %struct.EftEmitDef, ptr addrspace(271) %106, i32 %105, !dbg !1826
    #dbg_value(ptr addrspace(271) %108, !1737, !DIExpression(), !1781)
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 52, !dbg !1785
  %110 = load i8, ptr addrspace(271) %109, align 4, !dbg !1785
  %111 = and i8 %110, 4, !dbg !1787
  %112 = icmp eq i8 %111, 0, !dbg !1827
  br i1 %112, label %125, label %113, !dbg !1828

113:                                              ; preds = %100
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 53, !dbg !1790
  %115 = load i8, ptr addrspace(271) %114, align 1, !dbg !1790
  %116 = zext nneg i8 %115 to i32, !dbg !1791
  %117 = shl nuw i32 1, %116, !dbg !1792
  %118 = and i32 %117, %26, !dbg !1793
  %119 = icmp eq i32 %118, 0, !dbg !1829
  br i1 %119, label %125, label %120, !dbg !1830

120:                                              ; preds = %113
  %121 = getelementptr inbounds nuw i8, ptr %30, i64 %107, !dbg !1796
  %122 = load i8, ptr %121, align 1, !dbg !1798
  %123 = or i8 %122, 32, !dbg !1831
  store i8 %123, ptr %121, align 1, !dbg !1832
  %124 = load i8, ptr addrspace(271) %95, align 1, !dbg !1775
  br label %125, !dbg !1801

125:                                              ; preds = %120, %113, %100
  %126 = phi i8 [ %124, %120 ], [ %101, %113 ], [ %101, %100 ], !dbg !1775
  %127 = add nuw nsw i32 %102, 1, !dbg !1833
    #dbg_value(i32 %127, !1724, !DIExpression(), !1738)
  %128 = zext i8 %126 to i32, !dbg !1803
  %129 = icmp samesign ult i32 %127, %128, !dbg !1834
  br i1 %129, label %100, label %130, !dbg !1835, !llvm.loop !1806

130:                                              ; preds = %125, %94, %89, %82
  %131 = add nuw nsw i64 %83, 1, !dbg !1836
    #dbg_value(i64 %131, !1723, !DIExpression(), !1738)
  %132 = icmp eq i64 %131, 19, !dbg !1837
  br i1 %132, label %133, label %82, !dbg !1838, !llvm.loop !1812

133:                                              ; preds = %130
    #dbg_value(i32 2, !1722, !DIExpression(), !1738)
  ret void, !dbg !1839
}

; Function Attrs: noimplicitfloat
declare !dbg !1840 dso_local i32 @EftShot_TestBits(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftEmit_MarkKind6(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1) local_unnamed_addr #5 !dbg !1843 {
    #dbg_value(ptr %0, !1847, !DIExpression(), !1865)
    #dbg_value(ptr %1, !1848, !DIExpression(), !1865)
  %3 = load ptr addrspace(271), ptr %0, align 4, !dbg !1866
    #dbg_value(ptr addrspace(271) %3, !1851, !DIExpression(), !1865)
    #dbg_value(i32 0, !1849, !DIExpression(), !1865)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 320
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  br label %7, !dbg !1867

7:                                                ; preds = %2, %50
  %8 = phi i64 [ 0, %2 ], [ %51, %50 ]
    #dbg_value(i64 %8, !1849, !DIExpression(), !1865)
  %9 = load i32, ptr addrspace(271) %3, align 4, !dbg !1868
  %10 = trunc nuw nsw i64 %8 to i32, !dbg !1869
  %11 = shl nuw nsw i32 1, %10, !dbg !1869
  %12 = and i32 %9, %11, !dbg !1870
  %13 = icmp eq i32 %12, 0, !dbg !1871
  br i1 %13, label %50, label %14, !dbg !1872

14:                                               ; preds = %7
  %15 = getelementptr inbounds nuw %struct.EftEmitGroup, ptr %4, i64 %8, !dbg !1873
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !1874
    #dbg_value(ptr addrspace(271) %16, !1852, !DIExpression(), !1875)
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !1876
    #dbg_value(ptr addrspace(271) %17, !1857, !DIExpression(), !1875)
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !1877
  br i1 %18, label %50, label %19, !dbg !1879

19:                                               ; preds = %14
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 1
    #dbg_value(i32 0, !1850, !DIExpression(), !1865)
  %21 = load i8, ptr addrspace(271) %20, align 1, !dbg !1880
  %22 = icmp eq i8 %21, 0, !dbg !1881
  br i1 %22, label %50, label %23, !dbg !1882

23:                                               ; preds = %19
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 8
  br label %25, !dbg !1882

25:                                               ; preds = %23, %45
  %26 = phi i8 [ %21, %23 ], [ %46, %45 ]
  %27 = phi i32 [ 0, %23 ], [ %47, %45 ]
    #dbg_value(i32 %27, !1850, !DIExpression(), !1865)
  %28 = load i8, ptr addrspace(271) %24, align 4, !dbg !1883
  %29 = zext i8 %28 to i32, !dbg !1884
  %30 = add nuw nsw i32 %27, %29, !dbg !1885
    #dbg_value(i32 %30, !1858, !DIExpression(), !1886)
  %31 = zext nneg i32 %30 to i64, !dbg !1887
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !1861, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 64, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1886)
  %32 = getelementptr inbounds nuw i8, ptr %5, i64 %31, !dbg !1888
  %33 = load i8, ptr %32, align 1, !dbg !1888
    #dbg_value(i8 %33, !1862, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 4, DW_OP_and, DW_OP_stack_value), !1889)
  %34 = and i8 %33, 6, !dbg !1890
  %35 = icmp eq i8 %34, 0, !dbg !1890
  br i1 %35, label %36, label %45, !dbg !1890

36:                                               ; preds = %25
  %37 = load ptr addrspace(271), ptr %6, align 4, !dbg !1891
    #dbg_value(!DIArgList(ptr addrspace(271) %37, i32 %30), !1861, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 64, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1886)
  %38 = getelementptr inbounds nuw %struct.EftEmitDef, ptr addrspace(271) %37, i32 %30, !dbg !1892
    #dbg_value(ptr addrspace(271) %38, !1861, !DIExpression(), !1886)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 8, !dbg !1893
  %40 = load i8, ptr addrspace(271) %39, align 4, !dbg !1893
  %41 = icmp eq i8 %40, 6, !dbg !1895
  br i1 %41, label %42, label %45, !dbg !1896

42:                                               ; preds = %36
  %43 = or i8 %33, 64, !dbg !1897
  store i8 %43, ptr %32, align 1, !dbg !1899
  %44 = load i8, ptr addrspace(271) %20, align 1, !dbg !1880
  br label %45, !dbg !1900

45:                                               ; preds = %36, %42, %25
  %46 = phi i8 [ %26, %36 ], [ %44, %42 ], [ %26, %25 ], !dbg !1880
  %47 = add nuw nsw i32 %27, 1, !dbg !1901
    #dbg_value(i32 %47, !1850, !DIExpression(), !1865)
  %48 = zext i8 %46 to i32, !dbg !1902
  %49 = icmp samesign ult i32 %47, %48, !dbg !1903
  br i1 %49, label %25, label %50, !dbg !1904, !llvm.loop !1905

50:                                               ; preds = %45, %19, %14, %7
  %51 = add nuw nsw i64 %8, 1, !dbg !1908
    #dbg_value(i64 %51, !1849, !DIExpression(), !1865)
  %52 = icmp eq i64 %51, 19, !dbg !1909
  br i1 %52, label %53, label %7, !dbg !1910, !llvm.loop !1911

53:                                               ; preds = %50
  ret void, !dbg !1914
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftEmit_KillAll(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1) local_unnamed_addr #0 !dbg !1915 {
    #dbg_value(ptr %0, !1917, !DIExpression(), !1935)
    #dbg_value(ptr %1, !1918, !DIExpression(), !1935)
  %3 = load ptr addrspace(271), ptr %0, align 4, !dbg !1936
    #dbg_value(ptr addrspace(271) %3, !1922, !DIExpression(), !1935)
    #dbg_value(i32 0, !1919, !DIExpression(), !1935)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 12
  br label %5, !dbg !1937

5:                                                ; preds = %2, %107
  %6 = phi i1 [ true, %2 ], [ false, %107 ]
  %7 = phi i64 [ 0, %2 ], [ 1, %107 ]
    #dbg_value(i64 %7, !1919, !DIExpression(), !1935)
  %8 = getelementptr inbounds nuw %struct.EftEmitHandles, ptr %1, i64 %7, !dbg !1938
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !1939
    #dbg_value(ptr addrspace(271) %9, !1923, !DIExpression(), !1940)
    #dbg_value(i32 0, !1920, !DIExpression(), !1935)
  br label %10, !dbg !1941

10:                                               ; preds = %5, %104
  %11 = phi i64 [ 0, %5 ], [ %105, %104 ]
    #dbg_value(i64 %11, !1920, !DIExpression(), !1935)
  %12 = load i32, ptr addrspace(271) %3, align 4, !dbg !1942
  %13 = trunc nuw nsw i64 %11 to i32, !dbg !1943
  %14 = shl nuw nsw i32 1, %13, !dbg !1943
  %15 = and i32 %12, %14, !dbg !1944
  %16 = icmp eq i32 %15, 0, !dbg !1945
  br i1 %16, label %104, label %17, !dbg !1946

17:                                               ; preds = %10
  %18 = getelementptr inbounds nuw %struct.EftEmitGroup, ptr %4, i64 %11, !dbg !1947
  %19 = addrspacecast ptr %18 to ptr addrspace(271), !dbg !1948
    #dbg_value(ptr addrspace(271) %19, !1926, !DIExpression(), !1949)
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !1950
    #dbg_value(ptr addrspace(271) %20, !1931, !DIExpression(), !1949)
  %21 = icmp eq ptr addrspace(271) %20, null, !dbg !1951
  br i1 %21, label %104, label %22, !dbg !1953

22:                                               ; preds = %17
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 1
    #dbg_value(i32 0, !1921, !DIExpression(), !1935)
  %24 = load i8, ptr addrspace(271) %23, align 1, !dbg !1954
  %25 = icmp eq i8 %24, 0, !dbg !1955
  br i1 %25, label %104, label %26, !dbg !1956

26:                                               ; preds = %22
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8
  br label %28, !dbg !1956

28:                                               ; preds = %26, %99
  %29 = phi i32 [ 0, %26 ], [ %100, %99 ]
    #dbg_value(i32 %29, !1921, !DIExpression(), !1935)
  %30 = load i8, ptr addrspace(271) %27, align 4, !dbg !1957
  %31 = zext i8 %30 to i32, !dbg !1958
  %32 = add nuw nsw i32 %29, %31, !dbg !1959
    #dbg_value(i32 %32, !1932, !DIExpression(), !1960)
  switch i32 %13, label %99 [
    i32 0, label %33
    i32 2, label %39
    i32 16, label %45
    i32 17, label %51
    i32 18, label %57
    i32 14, label %63
    i32 5, label %69
    i32 9, label %75
    i32 10, label %81
    i32 15, label %87
    i32 12, label %93
  ], !dbg !1961

33:                                               ; preds = %28
  %34 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %9, i32 %32, !dbg !1962
  %35 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !1962
  %36 = icmp eq ptr addrspace(271) %35, null, !dbg !1965
  br i1 %36, label %99, label %37, !dbg !1966

37:                                               ; preds = %33
  %38 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !1967
  tail call void @EftRay_Kill(ptr noundef %38) #11, !dbg !1969
  store ptr addrspace(271) null, ptr addrspace(271) %34, align 4, !dbg !1970
  br label %99, !dbg !1971

39:                                               ; preds = %28
  %40 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %9, i32 %32, !dbg !1972
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !1972
  %42 = icmp eq ptr addrspace(271) %41, null, !dbg !1974
  br i1 %42, label %99, label %43, !dbg !1975

43:                                               ; preds = %39
  %44 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !1976
  tail call void @EftRays_Kill(ptr noundef %44) #11, !dbg !1978
  store ptr addrspace(271) null, ptr addrspace(271) %40, align 4, !dbg !1979
  br label %99, !dbg !1980

45:                                               ; preds = %28
  %46 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %9, i32 %32, !dbg !1981
  %47 = load ptr addrspace(271), ptr addrspace(271) %46, align 4, !dbg !1981
  %48 = icmp eq ptr addrspace(271) %47, null, !dbg !1983
  br i1 %48, label %99, label %49, !dbg !1984

49:                                               ; preds = %45
  %50 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !1985
  tail call void @EftBill_Kill(ptr noundef %50) #11, !dbg !1987
  store ptr addrspace(271) null, ptr addrspace(271) %46, align 4, !dbg !1988
  br label %99, !dbg !1989

51:                                               ; preds = %28
  %52 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %9, i32 %32, !dbg !1990
  %53 = load ptr addrspace(271), ptr addrspace(271) %52, align 4, !dbg !1990
  %54 = icmp eq ptr addrspace(271) %53, null, !dbg !1992
  br i1 %54, label %99, label %55, !dbg !1993

55:                                               ; preds = %51
  %56 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !1994
  tail call void @EftRibbon_Kill(ptr noundef %56) #11, !dbg !1996
  store ptr addrspace(271) null, ptr addrspace(271) %52, align 4, !dbg !1997
  br label %99, !dbg !1998

57:                                               ; preds = %28
  %58 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %9, i32 %32, !dbg !1999
  %59 = load ptr addrspace(271), ptr addrspace(271) %58, align 4, !dbg !1999
  %60 = icmp eq ptr addrspace(271) %59, null, !dbg !2001
  br i1 %60, label %99, label %61, !dbg !2002

61:                                               ; preds = %57
  %62 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !2003
  tail call void @EftChain_Kill(ptr noundef %62) #11, !dbg !2005
  store ptr addrspace(271) null, ptr addrspace(271) %58, align 4, !dbg !2006
  br label %99, !dbg !2007

63:                                               ; preds = %28
  %64 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %9, i32 %32, !dbg !2008
  %65 = load ptr addrspace(271), ptr addrspace(271) %64, align 4, !dbg !2008
  %66 = icmp eq ptr addrspace(271) %65, null, !dbg !2010
  br i1 %66, label %99, label %67, !dbg !2011

67:                                               ; preds = %63
  %68 = addrspacecast ptr addrspace(271) %65 to ptr, !dbg !2012
  tail call void @EftAnimPart_Kill(ptr noundef %68) #11, !dbg !2014
  store ptr addrspace(271) null, ptr addrspace(271) %64, align 4, !dbg !2015
  br label %99, !dbg !2016

69:                                               ; preds = %28
  %70 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %9, i32 %32, !dbg !2017
  %71 = load ptr addrspace(271), ptr addrspace(271) %70, align 4, !dbg !2017
  %72 = icmp eq ptr addrspace(271) %71, null, !dbg !2019
  br i1 %72, label %99, label %73, !dbg !2020

73:                                               ; preds = %69
  %74 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !2021
  tail call void @EftPtcl_Kill(ptr noundef %74) #11, !dbg !2023
  store ptr addrspace(271) null, ptr addrspace(271) %70, align 4, !dbg !2024
  br label %99, !dbg !2025

75:                                               ; preds = %28
  %76 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %9, i32 %32, !dbg !2026
  %77 = load ptr addrspace(271), ptr addrspace(271) %76, align 4, !dbg !2026
  %78 = icmp eq ptr addrspace(271) %77, null, !dbg !2028
  br i1 %78, label %99, label %79, !dbg !2029

79:                                               ; preds = %75
  %80 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !2030
  tail call void @EftQuad_Kill(ptr noundef %80) #11, !dbg !2032
  store ptr addrspace(271) null, ptr addrspace(271) %76, align 4, !dbg !2033
  br label %99, !dbg !2034

81:                                               ; preds = %28
  %82 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %9, i32 %32, !dbg !2035
  %83 = load ptr addrspace(271), ptr addrspace(271) %82, align 4, !dbg !2035
  %84 = icmp eq ptr addrspace(271) %83, null, !dbg !2037
  br i1 %84, label %99, label %85, !dbg !2038

85:                                               ; preds = %81
  %86 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !2039
  tail call void @EftPart10_Kill(ptr noundef %86) #11, !dbg !2041
  store ptr addrspace(271) null, ptr addrspace(271) %82, align 4, !dbg !2042
  br label %99, !dbg !2043

87:                                               ; preds = %28
  %88 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %9, i32 %32, !dbg !2044
  %89 = load ptr addrspace(271), ptr addrspace(271) %88, align 4, !dbg !2044
  %90 = icmp eq ptr addrspace(271) %89, null, !dbg !2046
  br i1 %90, label %99, label %91, !dbg !2047

91:                                               ; preds = %87
  %92 = addrspacecast ptr addrspace(271) %89 to ptr, !dbg !2048
  tail call void @EftLink_Kill(ptr noundef %92) #11, !dbg !2050
  store ptr addrspace(271) null, ptr addrspace(271) %88, align 4, !dbg !2051
  br label %99, !dbg !2052

93:                                               ; preds = %28
  %94 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %9, i32 %32, !dbg !2053
  %95 = load ptr addrspace(271), ptr addrspace(271) %94, align 4, !dbg !2053
  %96 = icmp eq ptr addrspace(271) %95, null, !dbg !2055
  br i1 %96, label %99, label %97, !dbg !2056

97:                                               ; preds = %93
  %98 = addrspacecast ptr addrspace(271) %95 to ptr, !dbg !2057
  tail call void @EftZap_Kill(ptr noundef %98) #11, !dbg !2059
  store ptr addrspace(271) null, ptr addrspace(271) %94, align 4, !dbg !2060
  br label %99, !dbg !2061

99:                                               ; preds = %93, %97, %87, %91, %81, %85, %75, %79, %69, %73, %63, %67, %57, %61, %51, %55, %45, %49, %39, %43, %33, %37, %28
  %100 = add nuw nsw i32 %29, 1, !dbg !2062
    #dbg_value(i32 %100, !1921, !DIExpression(), !1935)
  %101 = load i8, ptr addrspace(271) %23, align 1, !dbg !1954
  %102 = zext i8 %101 to i32, !dbg !2063
  %103 = icmp samesign ult i32 %100, %102, !dbg !2064
  br i1 %103, label %28, label %104, !dbg !2065, !llvm.loop !2066

104:                                              ; preds = %99, %22, %17, %10
  %105 = add nuw nsw i64 %11, 1, !dbg !2069
    #dbg_value(i64 %105, !1920, !DIExpression(), !1935)
  %106 = icmp eq i64 %105, 19, !dbg !2070
  br i1 %106, label %107, label %10, !dbg !2071, !llvm.loop !2072

107:                                              ; preds = %104
    #dbg_value(i64 %7, !1919, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1935)
  br i1 %6, label %5, label %108, !dbg !2075, !llvm.loop !2076

108:                                              ; preds = %107
  ret void, !dbg !2079
}

; Function Attrs: noimplicitfloat
declare !dbg !2080 dso_local void @EftRay_Kill(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2081 dso_local void @EftRays_Kill(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2082 dso_local void @EftBill_Kill(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2083 dso_local void @EftRibbon_Kill(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2084 dso_local void @EftChain_Kill(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2085 dso_local void @EftAnimPart_Kill(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2086 dso_local void @EftPtcl_Kill(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @EftEmit_UpdateAlive(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1) local_unnamed_addr #0 !dbg !2087 {
    #dbg_value(ptr %0, !2091, !DIExpression(), !2111)
    #dbg_value(ptr %1, !2092, !DIExpression(), !2111)
    #dbg_value(i32 0, !2093, !DIExpression(), !2111)
  %3 = load ptr addrspace(271), ptr %0, align 4, !dbg !2112
    #dbg_value(ptr addrspace(271) %3, !2094, !DIExpression(), !2111)
    #dbg_value(i32 0, !2095, !DIExpression(), !2111)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  br label %6, !dbg !2113

6:                                                ; preds = %2, %192
  %7 = phi i1 [ true, %2 ], [ false, %192 ]
  %8 = phi i64 [ 0, %2 ], [ 1, %192 ]
  %9 = phi i32 [ 0, %2 ], [ %189, %192 ]
    #dbg_value(i32 %9, !2093, !DIExpression(), !2111)
    #dbg_value(i64 %8, !2095, !DIExpression(), !2111)
  %10 = getelementptr inbounds nuw %struct.EftEmitHandles, ptr %1, i64 %8, !dbg !2114
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !2115
    #dbg_value(ptr addrspace(271) %11, !2098, !DIExpression(), !2116)
    #dbg_value(i32 0, !2096, !DIExpression(), !2111)
  br label %12, !dbg !2117

12:                                               ; preds = %6, %188
  %13 = phi i64 [ 0, %6 ], [ %190, %188 ]
  %14 = phi i32 [ %9, %6 ], [ %189, %188 ]
    #dbg_value(i32 %14, !2093, !DIExpression(), !2111)
    #dbg_value(i64 %13, !2096, !DIExpression(), !2111)
  %15 = load i32, ptr addrspace(271) %3, align 4, !dbg !2118
  %16 = trunc nuw nsw i64 %13 to i32, !dbg !2119
  %17 = shl nuw nsw i32 1, %16, !dbg !2119
  %18 = and i32 %15, %17, !dbg !2120
  %19 = icmp eq i32 %18, 0, !dbg !2121
  br i1 %19, label %188, label %20, !dbg !2122

20:                                               ; preds = %12
  %21 = getelementptr inbounds nuw %struct.EftEmitGroup, ptr %4, i64 %13, !dbg !2123
  %22 = addrspacecast ptr %21 to ptr addrspace(271), !dbg !2124
    #dbg_value(ptr addrspace(271) %22, !2101, !DIExpression(), !2125)
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !2126
    #dbg_value(ptr addrspace(271) %23, !2106, !DIExpression(), !2125)
  %24 = icmp eq ptr addrspace(271) %23, null, !dbg !2127
  br i1 %24, label %188, label %25, !dbg !2129

25:                                               ; preds = %20
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 1
    #dbg_value(i32 %14, !2093, !DIExpression(), !2111)
    #dbg_value(i32 0, !2097, !DIExpression(), !2111)
  %27 = load i8, ptr addrspace(271) %26, align 1, !dbg !2130
  %28 = icmp eq i8 %27, 0, !dbg !2131
  br i1 %28, label %188, label %29, !dbg !2132

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 8
  br label %31, !dbg !2132

31:                                               ; preds = %29, %182
  %32 = phi i32 [ %14, %29 ], [ %183, %182 ]
  %33 = phi i32 [ 0, %29 ], [ %184, %182 ]
    #dbg_value(i32 %32, !2093, !DIExpression(), !2111)
    #dbg_value(i32 %33, !2097, !DIExpression(), !2111)
  %34 = load i8, ptr addrspace(271) %30, align 4, !dbg !2133
  %35 = zext i8 %34 to i32, !dbg !2134
  %36 = add nuw nsw i32 %33, %35, !dbg !2135
    #dbg_value(i32 %36, !2107, !DIExpression(), !2136)
  %37 = load ptr addrspace(271), ptr %5, align 4, !dbg !2137
  %38 = getelementptr inbounds nuw %struct.EftEmitDef, ptr addrspace(271) %37, i32 %36, !dbg !2138
    #dbg_value(ptr addrspace(271) %38, !2110, !DIExpression(), !2136)
  switch i32 %16, label %182 [
    i32 0, label %39
    i32 2, label %52
    i32 16, label %65
    i32 17, label %78
    i32 18, label %91
    i32 14, label %104
    i32 5, label %117
    i32 9, label %130
    i32 10, label %143
    i32 15, label %156
    i32 12, label %169
  ], !dbg !2139

39:                                               ; preds = %31
  %40 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %11, i32 %36, !dbg !2140
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !2140
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !2140
  %43 = tail call i32 @EftRay_IsAlive(ptr noundef %42) #11, !dbg !2143
  %44 = icmp eq i32 %43, 0, !dbg !2144
  br i1 %44, label %51, label %45, !dbg !2145

45:                                               ; preds = %39
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 8, !dbg !2146
  %47 = load i8, ptr addrspace(271) %46, align 4, !dbg !2146
  %48 = icmp eq i8 %47, 2, !dbg !2149
  %49 = select i1 %48, i32 0, i32 %17, !dbg !2150
  %50 = or i32 %49, %32, !dbg !2150
  br label %182, !dbg !2150

51:                                               ; preds = %39
  store ptr addrspace(271) null, ptr addrspace(271) %40, align 4, !dbg !2151
  br label %182

52:                                               ; preds = %31
  %53 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %11, i32 %36, !dbg !2153
  %54 = load ptr addrspace(271), ptr addrspace(271) %53, align 4, !dbg !2153
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !2153
  %56 = tail call i32 @EftRays_IsAlive(ptr noundef %55) #11, !dbg !2155
  %57 = icmp eq i32 %56, 0, !dbg !2156
  br i1 %57, label %64, label %58, !dbg !2157

58:                                               ; preds = %52
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 8, !dbg !2158
  %60 = load i8, ptr addrspace(271) %59, align 4, !dbg !2158
  %61 = icmp eq i8 %60, 2, !dbg !2161
  %62 = select i1 %61, i32 0, i32 %17, !dbg !2162
  %63 = or i32 %62, %32, !dbg !2162
  br label %182, !dbg !2162

64:                                               ; preds = %52
  store ptr addrspace(271) null, ptr addrspace(271) %53, align 4, !dbg !2163
  br label %182

65:                                               ; preds = %31
  %66 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %11, i32 %36, !dbg !2165
  %67 = load ptr addrspace(271), ptr addrspace(271) %66, align 4, !dbg !2165
  %68 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !2165
  %69 = tail call i32 @EftBill_IsAlive(ptr noundef %68) #11, !dbg !2167
  %70 = icmp eq i32 %69, 0, !dbg !2168
  br i1 %70, label %77, label %71, !dbg !2169

71:                                               ; preds = %65
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 8, !dbg !2170
  %73 = load i8, ptr addrspace(271) %72, align 4, !dbg !2170
  %74 = icmp eq i8 %73, 2, !dbg !2173
  %75 = select i1 %74, i32 0, i32 %17, !dbg !2174
  %76 = or i32 %75, %32, !dbg !2174
  br label %182, !dbg !2174

77:                                               ; preds = %65
  store ptr addrspace(271) null, ptr addrspace(271) %66, align 4, !dbg !2175
  br label %182

78:                                               ; preds = %31
  %79 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %11, i32 %36, !dbg !2177
  %80 = load ptr addrspace(271), ptr addrspace(271) %79, align 4, !dbg !2177
  %81 = addrspacecast ptr addrspace(271) %80 to ptr, !dbg !2177
  %82 = tail call i32 @EftRibbon_IsAlive(ptr noundef %81) #11, !dbg !2179
  %83 = icmp eq i32 %82, 0, !dbg !2180
  br i1 %83, label %90, label %84, !dbg !2181

84:                                               ; preds = %78
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 8, !dbg !2182
  %86 = load i8, ptr addrspace(271) %85, align 4, !dbg !2182
  %87 = icmp eq i8 %86, 2, !dbg !2185
  %88 = select i1 %87, i32 0, i32 %17, !dbg !2186
  %89 = or i32 %88, %32, !dbg !2186
  br label %182, !dbg !2186

90:                                               ; preds = %78
  store ptr addrspace(271) null, ptr addrspace(271) %79, align 4, !dbg !2187
  br label %182

91:                                               ; preds = %31
  %92 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %11, i32 %36, !dbg !2189
  %93 = load ptr addrspace(271), ptr addrspace(271) %92, align 4, !dbg !2189
  %94 = addrspacecast ptr addrspace(271) %93 to ptr, !dbg !2189
  %95 = tail call i32 @EftChain_IsAlive(ptr noundef %94) #11, !dbg !2191
  %96 = icmp eq i32 %95, 0, !dbg !2192
  br i1 %96, label %103, label %97, !dbg !2193

97:                                               ; preds = %91
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 8, !dbg !2194
  %99 = load i8, ptr addrspace(271) %98, align 4, !dbg !2194
  %100 = icmp eq i8 %99, 2, !dbg !2197
  %101 = select i1 %100, i32 0, i32 %17, !dbg !2198
  %102 = or i32 %101, %32, !dbg !2198
  br label %182, !dbg !2198

103:                                              ; preds = %91
  store ptr addrspace(271) null, ptr addrspace(271) %92, align 4, !dbg !2199
  br label %182

104:                                              ; preds = %31
  %105 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %11, i32 %36, !dbg !2201
  %106 = load ptr addrspace(271), ptr addrspace(271) %105, align 4, !dbg !2201
  %107 = addrspacecast ptr addrspace(271) %106 to ptr, !dbg !2201
  %108 = tail call i32 @EftAnimPart_IsAlive(ptr noundef %107) #11, !dbg !2203
  %109 = icmp eq i32 %108, 0, !dbg !2204
  br i1 %109, label %116, label %110, !dbg !2205

110:                                              ; preds = %104
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 8, !dbg !2206
  %112 = load i8, ptr addrspace(271) %111, align 4, !dbg !2206
  %113 = icmp eq i8 %112, 2, !dbg !2209
  %114 = select i1 %113, i32 0, i32 %17, !dbg !2210
  %115 = or i32 %114, %32, !dbg !2210
  br label %182, !dbg !2210

116:                                              ; preds = %104
  store ptr addrspace(271) null, ptr addrspace(271) %105, align 4, !dbg !2211
  br label %182

117:                                              ; preds = %31
  %118 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %11, i32 %36, !dbg !2213
  %119 = load ptr addrspace(271), ptr addrspace(271) %118, align 4, !dbg !2213
  %120 = addrspacecast ptr addrspace(271) %119 to ptr, !dbg !2213
  %121 = tail call i32 @EftPtcl_IsAlive(ptr noundef %120) #11, !dbg !2215
  %122 = icmp eq i32 %121, 0, !dbg !2216
  br i1 %122, label %129, label %123, !dbg !2217

123:                                              ; preds = %117
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 8, !dbg !2218
  %125 = load i8, ptr addrspace(271) %124, align 4, !dbg !2218
  %126 = icmp eq i8 %125, 2, !dbg !2221
  %127 = select i1 %126, i32 0, i32 %17, !dbg !2222
  %128 = or i32 %127, %32, !dbg !2222
  br label %182, !dbg !2222

129:                                              ; preds = %117
  store ptr addrspace(271) null, ptr addrspace(271) %118, align 4, !dbg !2223
  br label %182

130:                                              ; preds = %31
  %131 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %11, i32 %36, !dbg !2225
  %132 = load ptr addrspace(271), ptr addrspace(271) %131, align 4, !dbg !2225
  %133 = addrspacecast ptr addrspace(271) %132 to ptr, !dbg !2225
  %134 = tail call i32 @EftQuad_IsAlive(ptr noundef %133) #11, !dbg !2227
  %135 = icmp eq i32 %134, 0, !dbg !2228
  br i1 %135, label %142, label %136, !dbg !2229

136:                                              ; preds = %130
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 8, !dbg !2230
  %138 = load i8, ptr addrspace(271) %137, align 4, !dbg !2230
  %139 = icmp eq i8 %138, 2, !dbg !2233
  %140 = select i1 %139, i32 0, i32 %17, !dbg !2234
  %141 = or i32 %140, %32, !dbg !2234
  br label %182, !dbg !2234

142:                                              ; preds = %130
  store ptr addrspace(271) null, ptr addrspace(271) %131, align 4, !dbg !2235
  br label %182

143:                                              ; preds = %31
  %144 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %11, i32 %36, !dbg !2237
  %145 = load ptr addrspace(271), ptr addrspace(271) %144, align 4, !dbg !2237
  %146 = addrspacecast ptr addrspace(271) %145 to ptr, !dbg !2237
  %147 = tail call i32 @EftPart10_IsAlive(ptr noundef %146) #11, !dbg !2239
  %148 = icmp eq i32 %147, 0, !dbg !2240
  br i1 %148, label %155, label %149, !dbg !2241

149:                                              ; preds = %143
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 8, !dbg !2242
  %151 = load i8, ptr addrspace(271) %150, align 4, !dbg !2242
  %152 = icmp eq i8 %151, 2, !dbg !2245
  %153 = select i1 %152, i32 0, i32 %17, !dbg !2246
  %154 = or i32 %153, %32, !dbg !2246
  br label %182, !dbg !2246

155:                                              ; preds = %143
  store ptr addrspace(271) null, ptr addrspace(271) %144, align 4, !dbg !2247
  br label %182

156:                                              ; preds = %31
  %157 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %11, i32 %36, !dbg !2249
  %158 = load ptr addrspace(271), ptr addrspace(271) %157, align 4, !dbg !2249
  %159 = addrspacecast ptr addrspace(271) %158 to ptr, !dbg !2249
  %160 = tail call i32 @EftLink_IsAlive(ptr noundef %159) #11, !dbg !2251
  %161 = icmp eq i32 %160, 0, !dbg !2252
  br i1 %161, label %168, label %162, !dbg !2253

162:                                              ; preds = %156
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 8, !dbg !2254
  %164 = load i8, ptr addrspace(271) %163, align 4, !dbg !2254
  %165 = icmp eq i8 %164, 2, !dbg !2257
  %166 = select i1 %165, i32 0, i32 %17, !dbg !2258
  %167 = or i32 %166, %32, !dbg !2258
  br label %182, !dbg !2258

168:                                              ; preds = %156
  store ptr addrspace(271) null, ptr addrspace(271) %157, align 4, !dbg !2259
  br label %182

169:                                              ; preds = %31
  %170 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %11, i32 %36, !dbg !2261
  %171 = load ptr addrspace(271), ptr addrspace(271) %170, align 4, !dbg !2261
  %172 = addrspacecast ptr addrspace(271) %171 to ptr, !dbg !2261
  %173 = tail call i32 @EftZap_IsAlive(ptr noundef %172) #11, !dbg !2263
  %174 = icmp eq i32 %173, 0, !dbg !2264
  br i1 %174, label %181, label %175, !dbg !2265

175:                                              ; preds = %169
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 8, !dbg !2266
  %177 = load i8, ptr addrspace(271) %176, align 4, !dbg !2266
  %178 = icmp eq i8 %177, 2, !dbg !2269
  %179 = select i1 %178, i32 0, i32 %17, !dbg !2270
  %180 = or i32 %179, %32, !dbg !2270
  br label %182, !dbg !2270

181:                                              ; preds = %169
  store ptr addrspace(271) null, ptr addrspace(271) %170, align 4, !dbg !2271
  br label %182

182:                                              ; preds = %175, %162, %149, %136, %123, %110, %97, %84, %71, %58, %45, %181, %168, %155, %142, %129, %116, %103, %90, %77, %64, %51, %31
  %183 = phi i32 [ %32, %31 ], [ %32, %181 ], [ %154, %149 ], [ %32, %51 ], [ %50, %45 ], [ %180, %175 ], [ %32, %64 ], [ %63, %58 ], [ %32, %142 ], [ %32, %77 ], [ %76, %71 ], [ %32, %168 ], [ %32, %90 ], [ %89, %84 ], [ %167, %162 ], [ %32, %103 ], [ %102, %97 ], [ %141, %136 ], [ %32, %116 ], [ %115, %110 ], [ %32, %155 ], [ %32, %129 ], [ %128, %123 ], !dbg !2111
    #dbg_value(i32 %183, !2093, !DIExpression(), !2111)
  %184 = add nuw nsw i32 %33, 1, !dbg !2273
    #dbg_value(i32 %184, !2097, !DIExpression(), !2111)
  %185 = load i8, ptr addrspace(271) %26, align 1, !dbg !2130
  %186 = zext i8 %185 to i32, !dbg !2274
  %187 = icmp samesign ult i32 %184, %186, !dbg !2275
  br i1 %187, label %31, label %188, !dbg !2276, !llvm.loop !2277

188:                                              ; preds = %182, %25, %20, %12
  %189 = phi i32 [ %14, %12 ], [ %14, %20 ], [ %14, %25 ], [ %183, %182 ], !dbg !2280
    #dbg_value(i32 %189, !2093, !DIExpression(), !2111)
  %190 = add nuw nsw i64 %13, 1, !dbg !2281
    #dbg_value(i64 %190, !2096, !DIExpression(), !2111)
  %191 = icmp eq i64 %190, 19, !dbg !2282
  br i1 %191, label %192, label %12, !dbg !2283, !llvm.loop !2284

192:                                              ; preds = %188
    #dbg_value(i32 %189, !2093, !DIExpression(), !2111)
    #dbg_value(i64 %8, !2095, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2111)
  br i1 %7, label %6, label %193, !dbg !2287, !llvm.loop !2288

193:                                              ; preds = %192
  ret i32 %189, !dbg !2291
}

; Function Attrs: noimplicitfloat
declare !dbg !2292 dso_local i32 @EftRay_IsAlive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2295 dso_local i32 @EftRays_IsAlive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2296 dso_local i32 @EftBill_IsAlive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2297 dso_local i32 @EftRibbon_IsAlive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2298 dso_local i32 @EftChain_IsAlive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2299 dso_local i32 @EftAnimPart_IsAlive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2300 dso_local i32 @EftPtcl_IsAlive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2301 dso_local i32 @EftQuad_IsAlive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2302 dso_local i32 @EftPart10_IsAlive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2303 dso_local i32 @EftLink_IsAlive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2304 dso_local i32 @EftZap_IsAlive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftEmit_UpdateNodesReq(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2305 {
    #dbg_value(ptr %0, !2310, !DIExpression(), !2314)
    #dbg_value(ptr %1, !2311, !DIExpression(), !2314)
  %3 = load i32, ptr %0, align 4, !dbg !2315
    #dbg_value(i32 %3, !2312, !DIExpression(), !2314)
  %4 = tail call i32 @EftShot_TestBits(i32 noundef %3, i32 noundef 2) #11, !dbg !2316
  %5 = icmp eq i32 %4, 0, !dbg !2316
  %6 = select i1 %5, i32 0, i32 2, !dbg !2317
    #dbg_value(i32 %6, !2313, !DIExpression(), !2314)
  %7 = tail call i32 @EftShot_TestBits(i32 noundef %3, i32 noundef 4) #11, !dbg !2318
  %8 = icmp eq i32 %7, 0, !dbg !2320
  %9 = or disjoint i32 %6, 4
  %10 = select i1 %8, i32 %6, i32 %9, !dbg !2321
    #dbg_value(i32 %10, !2313, !DIExpression(), !2314)
  %11 = tail call i32 @EftShot_TestBits(i32 noundef %3, i32 noundef 8) #11, !dbg !2322
  %12 = icmp eq i32 %11, 0, !dbg !2324
  %13 = or disjoint i32 %10, 8, !dbg !2325
  %14 = select i1 %12, i32 %10, i32 %13, !dbg !2325
    #dbg_value(i32 %14, !2313, !DIExpression(), !2314)
  %15 = tail call i32 @EftShot_TestBits(i32 noundef %3, i32 noundef 16) #11, !dbg !2326
  %16 = icmp eq i32 %15, 0, !dbg !2328
  %17 = or disjoint i32 %14, 16, !dbg !2329
  %18 = select i1 %16, i32 %14, i32 %17, !dbg !2329
    #dbg_value(i32 %18, !2313, !DIExpression(), !2314)
  %19 = tail call i32 @EftShot_TestBits(i32 noundef %3, i32 noundef 32) #11, !dbg !2330
  %20 = icmp eq i32 %19, 0, !dbg !2332
  %21 = or i32 %18, 32, !dbg !2333
  %22 = select i1 %20, i32 %18, i32 %21, !dbg !2333
    #dbg_value(i32 %22, !2313, !DIExpression(), !2314)
  %23 = tail call i32 @EftShot_TestBits(i32 noundef %3, i32 noundef 64) #11, !dbg !2334
  %24 = icmp eq i32 %23, 0, !dbg !2336
  %25 = or i32 %22, 64, !dbg !2337
  %26 = select i1 %24, i32 %22, i32 %25, !dbg !2337
    #dbg_value(i32 %26, !2313, !DIExpression(), !2314)
  %27 = tail call i32 @EftShot_TestBits(i32 noundef %3, i32 noundef 1024) #11, !dbg !2338
  %28 = icmp eq i32 %27, 0, !dbg !2340
  %29 = or i32 %26, 1024, !dbg !2341
  %30 = select i1 %28, i32 %26, i32 %29, !dbg !2341
    #dbg_value(i32 %30, !2313, !DIExpression(), !2314)
  tail call void @EftEmit_UpdateNodes(ptr noundef nonnull %0, ptr noundef %1, i32 noundef %30) #12, !dbg !2342
  ret void, !dbg !2343
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftEmit_UpdateNodes(ptr noundef readonly captures(none) %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !2344 {
    #dbg_value(ptr %0, !2348, !DIExpression(), !2355)
    #dbg_value(ptr %1, !2349, !DIExpression(), !2355)
    #dbg_value(i32 %2, !2350, !DIExpression(), !2355)
  %4 = load i32, ptr %0, align 4, !dbg !2356
    #dbg_value(i32 %4, !2353, !DIExpression(), !2355)
  %5 = and i32 %2, 1024, !dbg !2357
  %6 = icmp eq i32 %5, 0, !dbg !2359
  %7 = load i32, ptr %1, align 4, !dbg !2360
  br i1 %6, label %10, label %8, !dbg !2362

8:                                                ; preds = %3
  %9 = or i32 %7, 4096, !dbg !2363
  store i32 %9, ptr %1, align 4, !dbg !2365
  br label %10, !dbg !2366

10:                                               ; preds = %8, %3
  %11 = phi i32 [ %9, %8 ], [ %7, %3 ], !dbg !2360
  %12 = and i32 %11, 4096, !dbg !2367
  %13 = icmp eq i32 %12, 0, !dbg !2368
  br i1 %13, label %14, label %183, !dbg !2369

14:                                               ; preds = %10
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !2370
  %16 = load ptr addrspace(271), ptr %15, align 4, !dbg !2370
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 60, !dbg !2372
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !2372
  %19 = and i32 %18, 4, !dbg !2373
  %20 = icmp eq i32 %19, 0, !dbg !2374
    #dbg_value(i32 0, !2354, !DIExpression(), !2355)
    #dbg_value(i32 0, !2354, !DIExpression(), !2355)
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 16
  br i1 %20, label %22, label %25, !dbg !2375

22:                                               ; preds = %14
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 400
  br label %81, !dbg !2376

25:                                               ; preds = %14, %78
  %26 = phi i64 [ %79, %78 ], [ 0, %14 ]
    #dbg_value(i64 %26, !2354, !DIExpression(), !2355)
  %27 = load i32, ptr %1, align 4, !dbg !2378
  %28 = trunc i64 %26 to i32, !dbg !2383
  %29 = shl i32 %28, 1, !dbg !2383
  %30 = shl nuw nsw i32 1, %29, !dbg !2383
  %31 = and i32 %27, %30, !dbg !2384
  %32 = icmp eq i32 %31, 0, !dbg !2385
  br i1 %32, label %33, label %47, !dbg !2386

33:                                               ; preds = %25
  %34 = getelementptr inbounds nuw i32, ptr @__const.EftFollow_UpdateLight.bits, i64 %26, !dbg !2387
  %35 = load i32, ptr %34, align 4, !dbg !2387
  %36 = and i32 %35, %2, !dbg !2390
  %37 = icmp eq i32 %36, 0, !dbg !2391
  br i1 %37, label %47, label %38, !dbg !2392

38:                                               ; preds = %33
  %39 = or i32 %27, %30, !dbg !2393
  store i32 %39, ptr %1, align 4, !dbg !2395
  %40 = load ptr addrspace(271), ptr %15, align 4, !dbg !2396
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 14, !dbg !2397
  %42 = trunc nuw nsw i64 %26 to i32, !dbg !2398
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 %42, !dbg !2398
  %44 = load i8, ptr addrspace(271) %43, align 1, !dbg !2399
  %45 = sext i8 %44 to i32, !dbg !2400
  %46 = getelementptr inbounds nuw [2 x %struct.EftEmitNode], ptr %21, i64 %26, !dbg !2401
  store i32 %45, ptr %46, align 4, !dbg !2402
  br label %47, !dbg !2403

47:                                               ; preds = %33, %38, %25
  %48 = phi i32 [ %27, %33 ], [ %39, %38 ], [ %27, %25 ], !dbg !2404
  %49 = and i32 %48, %30, !dbg !2406
  %50 = icmp eq i32 %49, 0, !dbg !2407
  br i1 %50, label %53, label %51, !dbg !2408

51:                                               ; preds = %47
  %52 = getelementptr inbounds nuw [2 x %struct.EftEmitNode], ptr %21, i64 %26, !dbg !2409
  br label %56, !dbg !2411

53:                                               ; preds = %47
  %54 = and i32 %48, 1, !dbg !2412
  %55 = icmp eq i32 %54, 0, !dbg !2414
  br i1 %55, label %61, label %56, !dbg !2415

56:                                               ; preds = %53, %51
  %57 = phi ptr [ %52, %51 ], [ %21, %53 ]
  %58 = getelementptr inbounds nuw [2 x %struct.EftEmitNode], ptr %21, i64 %26, !dbg !2416
  %59 = load i32, ptr %57, align 4, !dbg !2418
  %60 = getelementptr inbounds nuw i8, ptr %58, i64 16, !dbg !2418
  tail call void @BtlCharApi_GetNodePos(i32 noundef %4, i32 noundef %59, ptr noundef nonnull %60) #11, !dbg !2418
  br label %61, !dbg !2419

61:                                               ; preds = %56, %53
  %62 = load i32, ptr %1, align 4, !dbg !2419
  %63 = shl nuw nsw i32 2, %29, !dbg !2421
  %64 = and i32 %62, %63, !dbg !2422
  %65 = icmp eq i32 %64, 0, !dbg !2423
  br i1 %65, label %71, label %66, !dbg !2424

66:                                               ; preds = %61
  %67 = getelementptr inbounds nuw [2 x %struct.EftEmitNode], ptr %1, i64 %26, !dbg !2425
  %68 = getelementptr inbounds nuw i8, ptr %67, i64 48, !dbg !2425
  %69 = load i32, ptr %68, align 4, !dbg !2427
  %70 = getelementptr inbounds nuw i8, ptr %67, i64 64, !dbg !2428
  tail call void @BtlCharApi_GetNodePos(i32 noundef %4, i32 noundef %69, ptr noundef nonnull %70) #11, !dbg !2429
  br label %78, !dbg !2430

71:                                               ; preds = %61
  %72 = and i32 %62, 1, !dbg !2431
  %73 = icmp eq i32 %72, 0, !dbg !2433
  br i1 %73, label %78, label %74, !dbg !2434

74:                                               ; preds = %71
  %75 = load i32, ptr %21, align 4, !dbg !2435
  %76 = getelementptr inbounds nuw [2 x %struct.EftEmitNode], ptr %21, i64 %26, !dbg !2437
  %77 = getelementptr inbounds nuw i8, ptr %76, i64 48, !dbg !2438
  tail call void @BtlCharApi_GetNodePos(i32 noundef %4, i32 noundef %75, ptr noundef nonnull %77) #11, !dbg !2439
  br label %78, !dbg !2440

78:                                               ; preds = %66, %74, %71
  %79 = add nuw nsw i64 %26, 1, !dbg !2441
    #dbg_value(i64 %79, !2354, !DIExpression(), !2355)
  %80 = icmp eq i64 %79, 6, !dbg !2442
  br i1 %80, label %183, label %25, !dbg !2443, !llvm.loop !2444

81:                                               ; preds = %22, %180
  %82 = phi i64 [ 0, %22 ], [ %181, %180 ]
    #dbg_value(i64 %82, !2354, !DIExpression(), !2355)
  %83 = load i32, ptr %1, align 4, !dbg !2447
  %84 = trunc i64 %82 to i32, !dbg !2451
  %85 = shl i32 %84, 1, !dbg !2451
  %86 = shl nuw nsw i32 1, %85, !dbg !2451
  %87 = and i32 %83, %86, !dbg !2452
  %88 = icmp eq i32 %87, 0, !dbg !2453
  br i1 %88, label %89, label %108, !dbg !2454

89:                                               ; preds = %81
  %90 = getelementptr inbounds nuw i32, ptr @__const.EftFollow_UpdateLight.bits, i64 %82, !dbg !2455
  %91 = load i32, ptr %90, align 4, !dbg !2455
  %92 = and i32 %91, %2, !dbg !2458
  %93 = icmp eq i32 %92, 0, !dbg !2459
  br i1 %93, label %108, label %94, !dbg !2460

94:                                               ; preds = %89
  %95 = or i32 %83, %86, !dbg !2461
  store i32 %95, ptr %1, align 4, !dbg !2463
  %96 = sext i32 %91 to i64, !dbg !2464
  %97 = tail call i32 @EftShot_HasTwoAttrs(i32 noundef %4, i64 noundef %96) #11, !dbg !2466
  %98 = icmp eq i32 %97, 0, !dbg !2467
  br i1 %98, label %105, label %99, !dbg !2468

99:                                               ; preds = %94
  %100 = shl nuw nsw i32 2, %85, !dbg !2469
  %101 = load i32, ptr %1, align 4, !dbg !2471
  %102 = or i32 %101, %100, !dbg !2472
  store i32 %102, ptr %1, align 4, !dbg !2473
  %103 = getelementptr inbounds nuw [2 x %struct.EftEmitNode], ptr %21, i64 %82, !dbg !2474
  %104 = getelementptr inbounds nuw i8, ptr %103, i64 32, !dbg !2475
  tail call void @EftShot_GetAttrPair(i32 noundef %4, i64 noundef %96, ptr noundef nonnull %103, ptr noundef nonnull %104) #11, !dbg !2476
  br label %108, !dbg !2477

105:                                              ; preds = %94
  %106 = tail call i32 @EftShot_GetAttrKind(i32 noundef %4, i64 noundef %96) #11, !dbg !2478
  %107 = getelementptr inbounds nuw [2 x %struct.EftEmitNode], ptr %21, i64 %82, !dbg !2480
  store i32 %106, ptr %107, align 4, !dbg !2481
  br label %108

108:                                              ; preds = %89, %105, %99, %81
  %109 = load i32, ptr %1, align 4, !dbg !2482
  %110 = and i32 %109, %86, !dbg !2484
  %111 = icmp eq i32 %110, 0, !dbg !2485
  br i1 %111, label %114, label %112, !dbg !2486

112:                                              ; preds = %108
  %113 = getelementptr inbounds nuw [2 x %struct.EftEmitNode], ptr %21, i64 %82, !dbg !2487
  br label %117, !dbg !2489

114:                                              ; preds = %108
  %115 = and i32 %109, 1, !dbg !2490
  %116 = icmp eq i32 %115, 0, !dbg !2492
  br i1 %116, label %122, label %117, !dbg !2493

117:                                              ; preds = %114, %112
  %118 = phi ptr [ %113, %112 ], [ %21, %114 ]
  %119 = getelementptr inbounds nuw [2 x %struct.EftEmitNode], ptr %21, i64 %82, !dbg !2494
  %120 = load i32, ptr %118, align 4, !dbg !2496
  %121 = getelementptr inbounds nuw i8, ptr %119, i64 16, !dbg !2496
  tail call void @BtlCharApi_GetNodePos(i32 noundef %4, i32 noundef %120, ptr noundef nonnull %121) #11, !dbg !2496
  br label %122, !dbg !2497

122:                                              ; preds = %117, %114
  %123 = load i32, ptr %1, align 4, !dbg !2497
  %124 = shl nuw nsw i32 2, %85, !dbg !2499
  %125 = and i32 %123, %124, !dbg !2500
  %126 = icmp eq i32 %125, 0, !dbg !2501
  br i1 %126, label %132, label %127, !dbg !2502

127:                                              ; preds = %122
  %128 = getelementptr inbounds nuw [2 x %struct.EftEmitNode], ptr %1, i64 %82, !dbg !2503
  %129 = getelementptr inbounds nuw i8, ptr %128, i64 48, !dbg !2503
  %130 = load i32, ptr %129, align 4, !dbg !2505
  %131 = getelementptr inbounds nuw i8, ptr %128, i64 64, !dbg !2506
  tail call void @BtlCharApi_GetNodePos(i32 noundef %4, i32 noundef %130, ptr noundef nonnull %131) #11, !dbg !2507
  br label %139, !dbg !2508

132:                                              ; preds = %122
  %133 = and i32 %123, 1, !dbg !2509
  %134 = icmp eq i32 %133, 0, !dbg !2511
  br i1 %134, label %139, label %135, !dbg !2512

135:                                              ; preds = %132
  %136 = load i32, ptr %21, align 4, !dbg !2513
  %137 = getelementptr inbounds nuw [2 x %struct.EftEmitNode], ptr %21, i64 %82, !dbg !2515
  %138 = getelementptr inbounds nuw i8, ptr %137, i64 48, !dbg !2516
  tail call void @BtlCharApi_GetNodePos(i32 noundef %4, i32 noundef %136, ptr noundef nonnull %138) #11, !dbg !2517
  br label %139, !dbg !2518

139:                                              ; preds = %132, %135, %127
  %140 = load ptr addrspace(271), ptr %15, align 4, !dbg !2519
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 60, !dbg !2521
  %142 = load i32, ptr addrspace(271) %141, align 4, !dbg !2521
  %143 = and i32 %142, 8, !dbg !2522
  %144 = icmp eq i32 %143, 0, !dbg !2523
  br i1 %144, label %180, label %145, !dbg !2524

145:                                              ; preds = %139
  %146 = load i32, ptr %23, align 4, !dbg !2525
  %147 = trunc nuw nsw i64 %82 to i32, !dbg !2528
  %148 = shl nuw nsw i32 1, %147, !dbg !2528
  %149 = and i32 %146, %148, !dbg !2529
  %150 = icmp eq i32 %149, 0, !dbg !2530
  br i1 %150, label %151, label %166, !dbg !2531

151:                                              ; preds = %145
  %152 = getelementptr inbounds nuw i32, ptr @__const.EftFollow_UpdateLight.bits, i64 %82, !dbg !2532
  %153 = load i32, ptr %152, align 4, !dbg !2532
  %154 = and i32 %153, %2, !dbg !2535
  %155 = icmp eq i32 %154, 0, !dbg !2536
  br i1 %155, label %166, label %156, !dbg !2537

156:                                              ; preds = %151
  %157 = or i32 %146, %148, !dbg !2538
  store i32 %157, ptr %23, align 4, !dbg !2540
  %158 = load i32, ptr %1, align 4, !dbg !2541
  %159 = or i32 %158, %86, !dbg !2542
  store i32 %159, ptr %1, align 4, !dbg !2543
  %160 = load ptr addrspace(271), ptr %15, align 4, !dbg !2544
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 14, !dbg !2545
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 %147, !dbg !2546
  %163 = load i8, ptr addrspace(271) %162, align 1, !dbg !2547
  %164 = sext i8 %163 to i32, !dbg !2548
  %165 = getelementptr inbounds nuw %struct.EftEmitNode, ptr %24, i64 %82, !dbg !2549
  store i32 %164, ptr %165, align 4, !dbg !2550
  br label %166, !dbg !2551

166:                                              ; preds = %151, %156, %145
  %167 = phi i32 [ %146, %151 ], [ %157, %156 ], [ %146, %145 ], !dbg !2552
  %168 = and i32 %167, %148, !dbg !2554
  %169 = icmp eq i32 %168, 0, !dbg !2555
  br i1 %169, label %172, label %170, !dbg !2556

170:                                              ; preds = %166
  %171 = getelementptr inbounds nuw %struct.EftEmitNode, ptr %24, i64 %82, !dbg !2557
  br label %175, !dbg !2559

172:                                              ; preds = %166
  %173 = and i32 %167, 1, !dbg !2560
  %174 = icmp eq i32 %173, 0, !dbg !2562
  br i1 %174, label %180, label %175, !dbg !2563

175:                                              ; preds = %172, %170
  %176 = phi ptr [ %171, %170 ], [ %24, %172 ]
  %177 = getelementptr inbounds nuw %struct.EftEmitNode, ptr %24, i64 %82, !dbg !2564
  %178 = load i32, ptr %176, align 4, !dbg !2566
  %179 = getelementptr inbounds nuw i8, ptr %177, i64 16, !dbg !2566
  tail call void @BtlCharApi_GetNodePos(i32 noundef %4, i32 noundef %178, ptr noundef nonnull %179) #11, !dbg !2566
  br label %180, !dbg !2567

180:                                              ; preds = %175, %139, %172
  %181 = add nuw nsw i64 %82, 1, !dbg !2567
    #dbg_value(i64 %181, !2354, !DIExpression(), !2355)
  %182 = icmp eq i64 %181, 6, !dbg !2568
  br i1 %182, label %183, label %81, !dbg !2569, !llvm.loop !2570

183:                                              ; preds = %78, %180, %10
  ret void, !dbg !2573
}

; Function Attrs: noimplicitfloat
declare !dbg !2574 dso_local i32 @EftShot_HasTwoAttrs(i32 noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2579 dso_local void @EftShot_GetAttrPair(i32 noundef, i64 noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2583 dso_local i32 @EftShot_GetAttrKind(i32 noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftEmit_SetNode(ptr noundef %0, i32 noundef %1, i32 noundef %2, ptr noundef %3) local_unnamed_addr #0 !dbg !2584 {
    #dbg_value(ptr %0, !2588, !DIExpression(), !2592)
    #dbg_value(i32 %1, !2589, !DIExpression(), !2592)
    #dbg_value(i32 %2, !2590, !DIExpression(), !2592)
    #dbg_value(ptr %3, !2591, !DIExpression(), !2592)
  %5 = shl nsw i32 %1, 1, !dbg !2593
  %6 = shl nuw i32 1, %5, !dbg !2594
  %7 = load i32, ptr %0, align 4, !dbg !2595
  %8 = or i32 %7, %6, !dbg !2596
  store i32 %8, ptr %0, align 4, !dbg !2597
  %9 = icmp sgt i32 %2, -1, !dbg !2598
  br i1 %9, label %10, label %17, !dbg !2600

10:                                               ; preds = %4
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2601
  %12 = load i32, ptr %11, align 4, !dbg !2603
  %13 = or i32 %12, %6, !dbg !2604
  store i32 %13, ptr %11, align 4, !dbg !2605
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2606
  %15 = sext i32 %1 to i64, !dbg !2607
  %16 = getelementptr inbounds [2 x %struct.EftEmitNode], ptr %14, i64 %15, !dbg !2607
  store i32 %2, ptr %16, align 4, !dbg !2608
  br label %21, !dbg !2609

17:                                               ; preds = %4
  %18 = sext i32 %1 to i64, !dbg !2610
  %19 = getelementptr [2 x %struct.EftEmitNode], ptr %0, i64 %18, !dbg !2610
  %20 = getelementptr i8, ptr %19, i64 32, !dbg !2612
  tail call void @Vec4_Copy(ptr noundef %20, ptr noundef %3) #11, !dbg !2613
  br label %21

21:                                               ; preds = %17, %10
  ret void, !dbg !2614
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftEmit_SetNodePos(ptr noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !2615 {
    #dbg_value(ptr %0, !2619, !DIExpression(), !2622)
    #dbg_value(i32 %1, !2620, !DIExpression(), !2622)
    #dbg_value(ptr %2, !2621, !DIExpression(), !2622)
  %4 = sext i32 %1 to i64, !dbg !2623
  %5 = getelementptr [2 x %struct.EftEmitNode], ptr %0, i64 %4, !dbg !2623
  %6 = getelementptr i8, ptr %5, i64 32, !dbg !2624
  tail call void @Vec4_Copy(ptr noundef %6, ptr noundef %2) #11, !dbg !2625
  ret void, !dbg !2626
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftEmit_RefreshFixedNodes(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2627 {
    #dbg_value(i32 %0, !2631, !DIExpression(), !2637)
    #dbg_value(ptr %1, !2632, !DIExpression(), !2637)
    #dbg_value(i32 0, !2633, !DIExpression(), !2637)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 16
    #dbg_value(i64 0, !2633, !DIExpression(), !2637)
    #dbg_value(i32 1, !2634, !DIExpression(), !2638)
  %5 = load i32, ptr %1, align 4, !dbg !2639
  %6 = and i32 %5, 1, !dbg !2641
  %7 = icmp eq i32 %6, 0, !dbg !2642
  br i1 %7, label %16, label %8, !dbg !2643

8:                                                ; preds = %2
  %9 = load i32, ptr %3, align 4, !dbg !2644
  %10 = and i32 %9, 1, !dbg !2645
  %11 = icmp eq i32 %10, 0, !dbg !2646
  br i1 %11, label %16, label %12, !dbg !2647

12:                                               ; preds = %8
  %13 = load i32, ptr %4, align 4, !dbg !2648
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !2650
  tail call void @BtlCharApi_GetNodePos(i32 noundef %0, i32 noundef %13, ptr noundef nonnull %14) #11, !dbg !2651
  %15 = load i32, ptr %1, align 4, !dbg !2639
  br label %16, !dbg !2652

16:                                               ; preds = %12, %8, %2
  %17 = phi i32 [ %15, %12 ], [ %5, %8 ], [ %5, %2 ], !dbg !2639
    #dbg_value(i64 1, !2633, !DIExpression(), !2637)
    #dbg_value(i32 4, !2634, !DIExpression(), !2638)
  %18 = and i32 %17, 4, !dbg !2641
  %19 = icmp eq i32 %18, 0, !dbg !2653
  br i1 %19, label %29, label %20, !dbg !2654

20:                                               ; preds = %16
  %21 = load i32, ptr %3, align 4, !dbg !2644
  %22 = and i32 %21, 4, !dbg !2645
  %23 = icmp eq i32 %22, 0, !dbg !2655
  br i1 %23, label %29, label %24, !dbg !2656

24:                                               ; preds = %20
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !2657
  %26 = load i32, ptr %25, align 4, !dbg !2648
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !2650
  tail call void @BtlCharApi_GetNodePos(i32 noundef %0, i32 noundef %26, ptr noundef nonnull %27) #11, !dbg !2651
  %28 = load i32, ptr %1, align 4, !dbg !2639
  br label %29, !dbg !2652

29:                                               ; preds = %24, %20, %16
  %30 = phi i32 [ %28, %24 ], [ %17, %20 ], [ %17, %16 ], !dbg !2639
    #dbg_value(i64 2, !2633, !DIExpression(), !2637)
    #dbg_value(i32 16, !2634, !DIExpression(), !2638)
  %31 = and i32 %30, 16, !dbg !2641
  %32 = icmp eq i32 %31, 0, !dbg !2658
  br i1 %32, label %42, label %33, !dbg !2659

33:                                               ; preds = %29
  %34 = load i32, ptr %3, align 4, !dbg !2644
  %35 = and i32 %34, 16, !dbg !2645
  %36 = icmp eq i32 %35, 0, !dbg !2660
  br i1 %36, label %42, label %37, !dbg !2661

37:                                               ; preds = %33
  %38 = getelementptr inbounds nuw i8, ptr %1, i64 144, !dbg !2657
  %39 = load i32, ptr %38, align 4, !dbg !2648
  %40 = getelementptr inbounds nuw i8, ptr %1, i64 160, !dbg !2650
  tail call void @BtlCharApi_GetNodePos(i32 noundef %0, i32 noundef %39, ptr noundef nonnull %40) #11, !dbg !2651
  %41 = load i32, ptr %1, align 4, !dbg !2639
  br label %42, !dbg !2652

42:                                               ; preds = %37, %33, %29
  %43 = phi i32 [ %41, %37 ], [ %30, %33 ], [ %30, %29 ], !dbg !2639
    #dbg_value(i64 3, !2633, !DIExpression(), !2637)
    #dbg_value(i32 64, !2634, !DIExpression(), !2638)
  %44 = and i32 %43, 64, !dbg !2641
  %45 = icmp eq i32 %44, 0, !dbg !2662
  br i1 %45, label %55, label %46, !dbg !2663

46:                                               ; preds = %42
  %47 = load i32, ptr %3, align 4, !dbg !2644
  %48 = and i32 %47, 64, !dbg !2645
  %49 = icmp eq i32 %48, 0, !dbg !2664
  br i1 %49, label %55, label %50, !dbg !2665

50:                                               ; preds = %46
  %51 = getelementptr inbounds nuw i8, ptr %1, i64 208, !dbg !2657
  %52 = load i32, ptr %51, align 4, !dbg !2648
  %53 = getelementptr inbounds nuw i8, ptr %1, i64 224, !dbg !2650
  tail call void @BtlCharApi_GetNodePos(i32 noundef %0, i32 noundef %52, ptr noundef nonnull %53) #11, !dbg !2651
  %54 = load i32, ptr %1, align 4, !dbg !2639
  br label %55, !dbg !2652

55:                                               ; preds = %50, %46, %42
  %56 = phi i32 [ %54, %50 ], [ %43, %46 ], [ %43, %42 ], !dbg !2639
    #dbg_value(i64 4, !2633, !DIExpression(), !2637)
    #dbg_value(i32 256, !2634, !DIExpression(), !2638)
  %57 = and i32 %56, 256, !dbg !2641
  %58 = icmp eq i32 %57, 0, !dbg !2666
  br i1 %58, label %68, label %59, !dbg !2667

59:                                               ; preds = %55
  %60 = load i32, ptr %3, align 4, !dbg !2644
  %61 = and i32 %60, 256, !dbg !2645
  %62 = icmp eq i32 %61, 0, !dbg !2668
  br i1 %62, label %68, label %63, !dbg !2669

63:                                               ; preds = %59
  %64 = getelementptr inbounds nuw i8, ptr %1, i64 272, !dbg !2657
  %65 = load i32, ptr %64, align 4, !dbg !2648
  %66 = getelementptr inbounds nuw i8, ptr %1, i64 288, !dbg !2650
  tail call void @BtlCharApi_GetNodePos(i32 noundef %0, i32 noundef %65, ptr noundef nonnull %66) #11, !dbg !2651
  %67 = load i32, ptr %1, align 4, !dbg !2639
  br label %68, !dbg !2652

68:                                               ; preds = %63, %59, %55
  %69 = phi i32 [ %67, %63 ], [ %56, %59 ], [ %56, %55 ], !dbg !2639
    #dbg_value(i64 5, !2633, !DIExpression(), !2637)
    #dbg_value(i32 1024, !2634, !DIExpression(), !2638)
  %70 = and i32 %69, 1024, !dbg !2641
  %71 = icmp eq i32 %70, 0, !dbg !2670
  br i1 %71, label %80, label %72, !dbg !2671

72:                                               ; preds = %68
  %73 = load i32, ptr %3, align 4, !dbg !2644
  %74 = and i32 %73, 1024, !dbg !2645
  %75 = icmp eq i32 %74, 0, !dbg !2672
  br i1 %75, label %80, label %76, !dbg !2673

76:                                               ; preds = %72
  %77 = getelementptr inbounds nuw i8, ptr %1, i64 336, !dbg !2657
  %78 = load i32, ptr %77, align 4, !dbg !2648
  %79 = getelementptr inbounds nuw i8, ptr %1, i64 352, !dbg !2650
  tail call void @BtlCharApi_GetNodePos(i32 noundef %0, i32 noundef %78, ptr noundef nonnull %79) #11, !dbg !2651
  br label %80, !dbg !2652

80:                                               ; preds = %76, %72, %68
    #dbg_value(i64 6, !2633, !DIExpression(), !2637)
  ret void, !dbg !2674
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftEmit_UpdateTrailWidth(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1) local_unnamed_addr #6 !dbg !2675 {
    #dbg_value(ptr %0, !2677, !DIExpression(), !2687)
    #dbg_value(ptr %1, !2678, !DIExpression(), !2687)
  %3 = load ptr addrspace(271), ptr %0, align 4, !dbg !2688
    #dbg_value(ptr addrspace(271) %3, !2679, !DIExpression(), !2687)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !2689
  %5 = load float, ptr addrspace(271) %4, align 4, !dbg !2689
  %6 = fcmp ogt float %5, 0.000000e+00, !dbg !2690
  br i1 %6, label %7, label %48, !dbg !2691

7:                                                ; preds = %2
  %8 = fmul float %5, 3.000000e+01, !dbg !2692
    #dbg_value(float %8, !2680, !DIExpression(), !2693)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 24, !dbg !2694
  %10 = load float, ptr addrspace(271) %9, align 4, !dbg !2694
  %11 = fmul float %8, %10, !dbg !2695
    #dbg_value(float %11, !2683, !DIExpression(), !2693)
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 692, !dbg !2696
  %13 = load float, ptr %12, align 4, !dbg !2696
  %14 = fadd float %13, 1.000000e+00, !dbg !2697
    #dbg_value(float %14, !2684, !DIExpression(), !2693)
  store float %14, ptr %12, align 4, !dbg !2698
  %15 = fcmp olt float %14, %11, !dbg !2699
  br i1 %15, label %16, label %28, !dbg !2701

16:                                               ; preds = %7
  %17 = fdiv float %14, %11, !dbg !2702
    #dbg_value(float %17, !2686, !DIExpression(), !2693)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !2704
  %19 = load float, ptr addrspace(271) %18, align 4, !dbg !2704
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !2705
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !2705
  %22 = fsub float %19, %21, !dbg !2706
    #dbg_value(float %22, !2685, !DIExpression(), !2693)
  %23 = fmul float %17, %22, !dbg !2707
  %24 = fadd float %21, %23, !dbg !2708
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 680, !dbg !2709
  store float %24, ptr %25, align 4, !dbg !2710
  %26 = fcmp olt float %24, 0.000000e+00, !dbg !2711
  br i1 %26, label %27, label %60, !dbg !2713

27:                                               ; preds = %16
  store float 0.000000e+00, ptr %25, align 4, !dbg !2714
  br label %60, !dbg !2716

28:                                               ; preds = %7
  %29 = fcmp olt float %14, %8, !dbg !2717
  br i1 %29, label %30, label %44, !dbg !2719

30:                                               ; preds = %28
  %31 = fsub float %14, %11, !dbg !2720
  %32 = fsub float %8, %11, !dbg !2722
  %33 = fdiv float %31, %32, !dbg !2723
    #dbg_value(float %33, !2686, !DIExpression(), !2693)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !2724
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !2724
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !2725
  %37 = load float, ptr addrspace(271) %36, align 4, !dbg !2725
  %38 = fsub float %35, %37, !dbg !2726
    #dbg_value(float %38, !2685, !DIExpression(), !2693)
  %39 = fmul float %33, %38, !dbg !2727
  %40 = fadd float %37, %39, !dbg !2728
  %41 = getelementptr inbounds nuw i8, ptr %1, i64 680, !dbg !2729
  store float %40, ptr %41, align 4, !dbg !2730
  %42 = fcmp olt float %40, 0.000000e+00, !dbg !2731
  br i1 %42, label %43, label %60, !dbg !2733

43:                                               ; preds = %30
  store float 0.000000e+00, ptr %41, align 4, !dbg !2734
  br label %60, !dbg !2736

44:                                               ; preds = %28
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !2737
  %46 = load float, ptr addrspace(271) %45, align 4, !dbg !2739
  %47 = getelementptr inbounds nuw i8, ptr %1, i64 680, !dbg !2740
  store float %46, ptr %47, align 4, !dbg !2741
  br label %60

48:                                               ; preds = %2
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 28, !dbg !2742
  %50 = load float, ptr addrspace(271) %49, align 4, !dbg !2742
  %51 = getelementptr inbounds nuw i8, ptr %1, i64 680, !dbg !2744
  %52 = load float, ptr %51, align 4, !dbg !2745
  %53 = fadd float %50, %52, !dbg !2746
  store float %53, ptr %51, align 4, !dbg !2747
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !2748
  %55 = load float, ptr addrspace(271) %54, align 4, !dbg !2748
  %56 = fcmp ogt float %55, 0.000000e+00, !dbg !2750
  %57 = fcmp olt float %55, %53
  %58 = select i1 %56, i1 %57, i1 false, !dbg !2751
  %59 = select i1 %58, float %55, float %53, !dbg !2751
  store float %59, ptr %51, align 4, !dbg !2752
  br label %60, !dbg !2751

60:                                               ; preds = %48, %27, %16, %30, %43, %44
  ret void, !dbg !2753
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local float @EftEmit_GetTrailWidth(ptr noundef readonly captures(none) %0) local_unnamed_addr #7 !dbg !2754 {
    #dbg_value(ptr %0, !2758, !DIExpression(), !2759)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 680, !dbg !2760
  %3 = load float, ptr %2, align 4, !dbg !2761
  ret float %3, !dbg !2762
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftEmit_HasWidth2(ptr noundef readonly captures(none) %0) local_unnamed_addr #8 !dbg !2763 {
    #dbg_value(ptr %0, !2767, !DIExpression(), !2768)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !2769
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 33, !dbg !2771
  %4 = load i8, ptr addrspace(271) %3, align 1, !dbg !2771
  %5 = lshr i8 %4, 2, !dbg !2768
  %6 = and i8 %5, 1, !dbg !2768
  %7 = zext nneg i8 %6 to i32, !dbg !2768
  ret i32 %7, !dbg !2772
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftEmit_UpdateWidth2(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1) local_unnamed_addr #6 !dbg !2773 {
    #dbg_value(ptr %0, !2775, !DIExpression(), !2785)
    #dbg_value(ptr %1, !2776, !DIExpression(), !2785)
  %3 = load ptr addrspace(271), ptr %0, align 4, !dbg !2786
    #dbg_value(ptr addrspace(271) %3, !2777, !DIExpression(), !2785)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !2787
  %5 = load float, ptr addrspace(271) %4, align 4, !dbg !2787
  %6 = fcmp ogt float %5, 0.000000e+00, !dbg !2788
  br i1 %6, label %7, label %48, !dbg !2789

7:                                                ; preds = %2
  %8 = fmul float %5, 3.000000e+01, !dbg !2790
    #dbg_value(float %8, !2778, !DIExpression(), !2791)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 708, !dbg !2792
  %10 = load float, ptr %9, align 4, !dbg !2792
  %11 = fadd float %10, 1.000000e+00, !dbg !2793
    #dbg_value(float %11, !2782, !DIExpression(), !2791)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 60, !dbg !2794
  %13 = load float, ptr addrspace(271) %12, align 4, !dbg !2794
  %14 = fmul float %8, %13, !dbg !2795
    #dbg_value(float %14, !2781, !DIExpression(), !2791)
  store float %11, ptr %9, align 4, !dbg !2796
  %15 = fcmp olt float %11, %14, !dbg !2797
  br i1 %15, label %16, label %28, !dbg !2799

16:                                               ; preds = %7
  %17 = fdiv float %11, %14, !dbg !2800
    #dbg_value(float %17, !2784, !DIExpression(), !2791)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !2802
  %19 = load float, ptr addrspace(271) %18, align 4, !dbg !2802
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 44, !dbg !2803
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !2803
  %22 = fsub float %19, %21, !dbg !2804
    #dbg_value(float %22, !2783, !DIExpression(), !2791)
  %23 = fmul float %17, %22, !dbg !2805
  %24 = fadd float %21, %23, !dbg !2806
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 696, !dbg !2807
  store float %24, ptr %25, align 4, !dbg !2808
  %26 = fcmp olt float %24, 0.000000e+00, !dbg !2809
  br i1 %26, label %27, label %48, !dbg !2811

27:                                               ; preds = %16
  store float 0.000000e+00, ptr %25, align 4, !dbg !2812
  br label %48, !dbg !2814

28:                                               ; preds = %7
  %29 = fcmp olt float %11, %8, !dbg !2815
  br i1 %29, label %30, label %44, !dbg !2817

30:                                               ; preds = %28
  %31 = fsub float %11, %14, !dbg !2818
  %32 = fsub float %8, %14, !dbg !2820
  %33 = fdiv float %31, %32, !dbg !2821
    #dbg_value(float %33, !2784, !DIExpression(), !2791)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 52, !dbg !2822
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !2822
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !2823
  %37 = load float, ptr addrspace(271) %36, align 4, !dbg !2823
  %38 = fsub float %35, %37, !dbg !2824
    #dbg_value(float %38, !2783, !DIExpression(), !2791)
  %39 = fmul float %33, %38, !dbg !2825
  %40 = fadd float %37, %39, !dbg !2826
  %41 = getelementptr inbounds nuw i8, ptr %1, i64 696, !dbg !2827
  store float %40, ptr %41, align 4, !dbg !2828
  %42 = fcmp olt float %40, 0.000000e+00, !dbg !2829
  br i1 %42, label %43, label %48, !dbg !2831

43:                                               ; preds = %30
  store float 0.000000e+00, ptr %41, align 4, !dbg !2832
  br label %48, !dbg !2834

44:                                               ; preds = %28
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 52, !dbg !2835
  %46 = load float, ptr addrspace(271) %45, align 4, !dbg !2837
  %47 = getelementptr inbounds nuw i8, ptr %1, i64 696, !dbg !2838
  store float %46, ptr %47, align 4, !dbg !2839
  br label %48

48:                                               ; preds = %27, %16, %30, %43, %44, %2
  ret void, !dbg !2840
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local float @EftEmit_GetWidth2(ptr noundef readonly captures(none) %0) local_unnamed_addr #7 !dbg !2841 {
    #dbg_value(ptr %0, !2843, !DIExpression(), !2844)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 696, !dbg !2845
  %3 = load float, ptr %2, align 4, !dbg !2846
  ret float %3, !dbg !2847
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSweep_AddMark(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2848 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !2943
    #dbg_assign(i1 poison, !2867, !DIExpression(), !2943, ptr %2, !DIExpression(), !2944)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !2945
    #dbg_assign(i1 poison, !2868, !DIExpression(), !2945, ptr %3, !DIExpression(), !2944)
    #dbg_value(ptr %0, !2866, !DIExpression(), !2944)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !2946
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !2947
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2948
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !2949
    #dbg_value(ptr addrspace(271) %5, !2869, !DIExpression(), !2944)
  %6 = tail call ptr @StgCol_GetHit() #11, !dbg !2950
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !2951
    #dbg_value(ptr addrspace(271) %7, !2921, !DIExpression(), !2944)
    #dbg_value(i32 0, !2936, !DIExpression(), !2944)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1424
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1440, !dbg !2952
  %10 = load i32, ptr addrspace(271) %9, align 8, !dbg !2953
    #dbg_value(i32 %10, !2937, !DIExpression(), !2954)
  %11 = icmp eq i32 %10, 0, !dbg !2955
    #dbg_value(i32 0, !2936, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2944)
  br i1 %11, label %82, label %12, !dbg !2956

12:                                               ; preds = %1
    #dbg_value(i32 1, !2936, !DIExpression(), !2944)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1456, !dbg !2957
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1472, !dbg !2952
  %15 = load i32, ptr addrspace(271) %14, align 8, !dbg !2958
    #dbg_value(i32 %15, !2937, !DIExpression(), !2954)
  %16 = icmp eq i32 %15, 0, !dbg !2959
    #dbg_value(i32 1, !2936, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2944)
  br i1 %16, label %82, label %17, !dbg !2960

17:                                               ; preds = %12
    #dbg_value(i32 2, !2936, !DIExpression(), !2944)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1488, !dbg !2957
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1504, !dbg !2952
  %20 = load i32, ptr addrspace(271) %19, align 8, !dbg !2961
    #dbg_value(i32 %20, !2937, !DIExpression(), !2954)
  %21 = icmp eq i32 %20, 0, !dbg !2962
    #dbg_value(i32 2, !2936, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2944)
  br i1 %21, label %82, label %22, !dbg !2963

22:                                               ; preds = %17
    #dbg_value(i32 3, !2936, !DIExpression(), !2944)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1520, !dbg !2957
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1536, !dbg !2952
  %25 = load i32, ptr addrspace(271) %24, align 8, !dbg !2964
    #dbg_value(i32 %25, !2937, !DIExpression(), !2954)
  %26 = icmp eq i32 %25, 0, !dbg !2965
    #dbg_value(i32 3, !2936, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2944)
  br i1 %26, label %82, label %27, !dbg !2966

27:                                               ; preds = %22
    #dbg_value(i32 4, !2936, !DIExpression(), !2944)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1552, !dbg !2957
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1568, !dbg !2952
  %30 = load i32, ptr addrspace(271) %29, align 8, !dbg !2967
    #dbg_value(i32 %30, !2937, !DIExpression(), !2954)
  %31 = icmp eq i32 %30, 0, !dbg !2968
    #dbg_value(i32 4, !2936, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2944)
  br i1 %31, label %82, label %32, !dbg !2969

32:                                               ; preds = %27
    #dbg_value(i32 5, !2936, !DIExpression(), !2944)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1584, !dbg !2957
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1600, !dbg !2952
  %35 = load i32, ptr addrspace(271) %34, align 8, !dbg !2970
    #dbg_value(i32 %35, !2937, !DIExpression(), !2954)
  %36 = icmp eq i32 %35, 0, !dbg !2971
    #dbg_value(i32 5, !2936, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2944)
  br i1 %36, label %82, label %37, !dbg !2972

37:                                               ; preds = %32
    #dbg_value(i32 6, !2936, !DIExpression(), !2944)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1616, !dbg !2957
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1632, !dbg !2952
  %40 = load i32, ptr addrspace(271) %39, align 8, !dbg !2973
    #dbg_value(i32 %40, !2937, !DIExpression(), !2954)
  %41 = icmp eq i32 %40, 0, !dbg !2974
    #dbg_value(i32 6, !2936, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2944)
  br i1 %41, label %82, label %42, !dbg !2975

42:                                               ; preds = %37
    #dbg_value(i32 7, !2936, !DIExpression(), !2944)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1648, !dbg !2957
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1664, !dbg !2952
  %45 = load i32, ptr addrspace(271) %44, align 8, !dbg !2976
    #dbg_value(i32 %45, !2937, !DIExpression(), !2954)
  %46 = icmp eq i32 %45, 0, !dbg !2977
    #dbg_value(i32 7, !2936, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2944)
  br i1 %46, label %82, label %47, !dbg !2978

47:                                               ; preds = %42
    #dbg_value(i32 8, !2936, !DIExpression(), !2944)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1680, !dbg !2957
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1696, !dbg !2952
  %50 = load i32, ptr addrspace(271) %49, align 8, !dbg !2979
    #dbg_value(i32 %50, !2937, !DIExpression(), !2954)
  %51 = icmp eq i32 %50, 0, !dbg !2980
    #dbg_value(i32 8, !2936, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2944)
  br i1 %51, label %82, label %52, !dbg !2981

52:                                               ; preds = %47
    #dbg_value(i32 9, !2936, !DIExpression(), !2944)
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1712, !dbg !2957
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1728, !dbg !2952
  %55 = load i32, ptr addrspace(271) %54, align 8, !dbg !2982
    #dbg_value(i32 %55, !2937, !DIExpression(), !2954)
  %56 = icmp eq i32 %55, 0, !dbg !2983
    #dbg_value(i32 9, !2936, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2944)
  br i1 %56, label %82, label %57, !dbg !2984

57:                                               ; preds = %52
    #dbg_value(i32 10, !2936, !DIExpression(), !2944)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1744, !dbg !2957
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1760, !dbg !2952
  %60 = load i32, ptr addrspace(271) %59, align 8, !dbg !2985
    #dbg_value(i32 %60, !2937, !DIExpression(), !2954)
  %61 = icmp eq i32 %60, 0, !dbg !2986
    #dbg_value(i32 10, !2936, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2944)
  br i1 %61, label %82, label %62, !dbg !2987

62:                                               ; preds = %57
    #dbg_value(i32 11, !2936, !DIExpression(), !2944)
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1776, !dbg !2957
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1792, !dbg !2952
  %65 = load i32, ptr addrspace(271) %64, align 8, !dbg !2988
    #dbg_value(i32 %65, !2937, !DIExpression(), !2954)
  %66 = icmp eq i32 %65, 0, !dbg !2989
    #dbg_value(i32 11, !2936, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2944)
  br i1 %66, label %82, label %67, !dbg !2990

67:                                               ; preds = %62
    #dbg_value(i32 12, !2936, !DIExpression(), !2944)
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1808, !dbg !2957
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1824, !dbg !2952
  %70 = load i32, ptr addrspace(271) %69, align 8, !dbg !2991
    #dbg_value(i32 %70, !2937, !DIExpression(), !2954)
  %71 = icmp eq i32 %70, 0, !dbg !2992
    #dbg_value(i32 12, !2936, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2944)
  br i1 %71, label %82, label %72, !dbg !2993

72:                                               ; preds = %67
    #dbg_value(i32 13, !2936, !DIExpression(), !2944)
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1840, !dbg !2957
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1856, !dbg !2952
  %75 = load i32, ptr addrspace(271) %74, align 8, !dbg !2994
    #dbg_value(i32 %75, !2937, !DIExpression(), !2954)
  %76 = icmp eq i32 %75, 0, !dbg !2995
    #dbg_value(i32 13, !2936, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2944)
  br i1 %76, label %82, label %77, !dbg !2996

77:                                               ; preds = %72
    #dbg_value(i32 14, !2936, !DIExpression(), !2944)
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1872, !dbg !2957
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1888, !dbg !2952
  %80 = load i32, ptr addrspace(271) %79, align 8, !dbg !2997
    #dbg_value(i32 %80, !2937, !DIExpression(), !2954)
  %81 = icmp eq i32 %80, 0, !dbg !2998
    #dbg_value(i32 14, !2936, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2944)
  br i1 %81, label %82, label %107, !dbg !2999

82:                                               ; preds = %77, %72, %67, %62, %57, %52, %47, %42, %37, %32, %27, %22, %17, %12, %1
  %83 = phi ptr addrspace(271) [ %8, %1 ], [ %13, %12 ], [ %18, %17 ], [ %23, %22 ], [ %28, %27 ], [ %33, %32 ], [ %38, %37 ], [ %43, %42 ], [ %48, %47 ], [ %53, %52 ], [ %58, %57 ], [ %63, %62 ], [ %68, %67 ], [ %73, %72 ], [ %78, %77 ], !dbg !2957
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 16
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 20, !dbg !3000
  store float 1.000000e+01, ptr addrspace(271) %85, align 4, !dbg !3001
    #dbg_value(i32 1, !2937, !DIExpression(), !2954)
  store i32 1, ptr addrspace(271) %84, align 8, !dbg !3002
  %86 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !3003
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !3004
  %88 = addrspacecast ptr addrspace(271) %87 to ptr, !dbg !3005
  tail call void @Vec4_Copy(ptr noundef %86, ptr noundef %88) #11, !dbg !3006
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1932, !dbg !3007
  %90 = load float, ptr addrspace(271) %89, align 4, !dbg !3007
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 100, !dbg !3008
  %92 = addrspacecast ptr addrspace(271) %91 to ptr, !dbg !3009
    #dbg_value(ptr %92, !2758, !DIExpression(), !3010)
  %93 = getelementptr inbounds nuw i8, ptr %92, i64 680, !dbg !3012
  %94 = load float, ptr %93, align 4, !dbg !3013
  %95 = fmul float %90, %94, !dbg !3014
  %96 = fmul float %95, 5.000000e-01, !dbg !3015
    #dbg_value(float %96, !2940, !DIExpression(), !3016)
  %97 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !3017
  call void @Vec3_Sub(ptr noundef nonnull %3, ptr noundef %97, ptr noundef %86) #11, !dbg !3018
  call void @Vec3_Normalize(ptr noundef nonnull %3, ptr noundef nonnull %3) #11, !dbg !3019
  call void @Vec3_Scale(ptr noundef nonnull %3, ptr noundef nonnull %3, float noundef %96) #11, !dbg !3020
  call void @Vec3_Add(ptr noundef %86, ptr noundef %86, ptr noundef nonnull %3) #11, !dbg !3021
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 12, !dbg !3022
  store float 1.000000e+00, ptr addrspace(271) %98, align 4, !dbg !3023
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !3024
  %100 = addrspacecast ptr addrspace(271) %99 to ptr, !dbg !3025
  call void @Vec4_Copy(ptr noundef %100, ptr noundef %86) #11, !dbg !3026
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 64, !dbg !3027
  %102 = load i32, ptr addrspace(271) %101, align 4, !dbg !3027
  %103 = icmp sgt i32 %102, -1, !dbg !3029
  br i1 %103, label %104, label %107, !dbg !3030

104:                                              ; preds = %82
  call void @Vec3_Sub(ptr noundef nonnull %2, ptr noundef nonnull %100, ptr noundef nonnull %97) #11, !dbg !3031
  call void @Vec3_Normalize(ptr noundef nonnull %2, ptr noundef nonnull %2) #11, !dbg !3033
  %105 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !3034
  store float 1.000000e+00, ptr %105, align 4, !dbg !3035, !DIAssignID !3036
    #dbg_assign(float 1.000000e+00, !2867, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3036, ptr %105, !DIExpression(), !2944)
  %106 = load i32, ptr addrspace(271) %101, align 4, !dbg !3037
  call void @BtlStage_DestroyObj(i32 noundef -1, i32 noundef %106, ptr noundef nonnull %2) #11, !dbg !3038
  br label %107, !dbg !3039

107:                                              ; preds = %77, %104, %82
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !3040
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !3040
  ret void, !dbg !3041
}

; Function Attrs: noimplicitfloat
declare !dbg !3042 dso_local ptr @StgCol_GetHit() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3046 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3047 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3048 dso_local void @BtlStage_DestroyObj(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftSweep_UpdateMarks(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3049 {
  %2 = alloca %struct.EftIMarkArg, align 16, !DIAssignID !3078
    #dbg_assign(i1 poison, !3054, !DIExpression(), !3078, ptr %2, !DIExpression(), !3079)
    #dbg_value(ptr %0, !3053, !DIExpression(), !3079)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !3080
    #dbg_value(i32 0, !3063, !DIExpression(), !3079)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3081
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !3082
    #dbg_value(ptr addrspace(271) %4, !3064, !DIExpression(), !3079)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !3083
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 8, !dbg !3084
    #dbg_value(ptr addrspace(271) %6, !3065, !DIExpression(), !3079)
    #dbg_value(i32 0, !3066, !DIExpression(), !3079)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1424
    #dbg_value(i32 0, !3063, !DIExpression(), !3079)
    #dbg_value(i32 0, !3066, !DIExpression(), !3079)
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 20
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 24
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 28
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 32
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 36
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 40
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 44
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 36
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48
  %18 = addrspacecast ptr addrspace(271) %17 to ptr
  %19 = addrspacecast ptr addrspace(271) %4 to ptr
  br label %20, !dbg !3085

20:                                               ; preds = %1, %48
  %21 = phi i32 [ 0, %1 ], [ %49, %48 ]
  %22 = phi i32 [ 0, %1 ], [ %50, %48 ]
    #dbg_value(i32 %21, !3063, !DIExpression(), !3079)
    #dbg_value(i32 %22, !3066, !DIExpression(), !3079)
  %23 = getelementptr inbounds nuw %struct.EftSweepMark, ptr addrspace(271) %7, i32 %22, !dbg !3086
    #dbg_value(ptr addrspace(271) %23, !3067, !DIExpression(), !3087)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16, !dbg !3088
  %25 = load i32, ptr addrspace(271) %24, align 8, !dbg !3088
  %26 = icmp eq i32 %25, 0, !dbg !3089
  br i1 %26, label %48, label %27, !dbg !3090

27:                                               ; preds = %20
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 20, !dbg !3091
  %29 = load float, ptr addrspace(271) %28, align 4, !dbg !3091
  %30 = fcmp ugt float %29, 0.000000e+00, !dbg !3092
  br i1 %30, label %46, label %31, !dbg !3093

31:                                               ; preds = %27
  %32 = load ptr addrspace(271), ptr addrspace(271) %5, align 8, !dbg !3094
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 36, !dbg !3095
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !3095
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 66, !dbg !3096
  %36 = load i16, ptr addrspace(271) %35, align 2, !dbg !3097
    #dbg_value(i16 %36, !3070, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !3098)
  %37 = icmp sgt i16 %36, -1, !dbg !3099
  br i1 %37, label %38, label %45, !dbg !3100

38:                                               ; preds = %31
  %39 = zext nneg i16 %36 to i32, !dbg !3101
    #dbg_value(i32 %39, !3070, !DIExpression(), !3098)
  %p32fix.15 = addrspacecast ptr addrspace(271) %23 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %2, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.15, i64 16, i1 false), !dbg !3102
  %40 = load i32, ptr addrspace(271) %6, align 4, !dbg !3103
  store float 0.000000e+00, ptr %8, align 16, !dbg !3104, !DIAssignID !3105
  store float 0.000000e+00, ptr %9, align 4, !dbg !3104, !DIAssignID !3106
  store float 0.000000e+00, ptr %10, align 8, !dbg !3104, !DIAssignID !3107
  store float 0.000000e+00, ptr %11, align 4, !dbg !3104, !DIAssignID !3108
  store i32 %39, ptr %12, align 16, !dbg !3104, !DIAssignID !3109
  store i32 %40, ptr %13, align 4, !dbg !3104, !DIAssignID !3110
  store i32 0, ptr %14, align 8, !dbg !3104, !DIAssignID !3111
  store i32 0, ptr %15, align 4, !dbg !3104, !DIAssignID !3112
    #dbg_assign(i1 poison, !3054, !DIExpression(DW_OP_LLVM_fragment, 0, 128), !3113, ptr %2, !DIExpression(), !3079)
    #dbg_assign(float 0.000000e+00, !3054, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !3105, ptr %8, !DIExpression(), !3079)
    #dbg_assign(float 0.000000e+00, !3054, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !3106, ptr %9, !DIExpression(), !3079)
    #dbg_assign(float 0.000000e+00, !3054, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !3107, ptr %10, !DIExpression(), !3079)
    #dbg_assign(float 0.000000e+00, !3054, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !3108, ptr %11, !DIExpression(), !3079)
    #dbg_assign(i32 %39, !3054, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !3109, ptr %12, !DIExpression(), !3079)
    #dbg_assign(i32 %40, !3054, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !3110, ptr %13, !DIExpression(), !3079)
    #dbg_assign(i32 0, !3054, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !3111, ptr %14, !DIExpression(), !3079)
    #dbg_assign(i32 0, !3054, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !3112, ptr %15, !DIExpression(), !3079)
  %41 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !3114
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 84, !dbg !3115
  %43 = load float, ptr addrspace(271) %42, align 4, !dbg !3116
    #dbg_value(float %43, !3075, !DIExpression(), !3117)
  call void @Vec4_Sub(ptr noundef nonnull %8, ptr noundef %18, ptr noundef %19) #11, !dbg !3118
  call void @Vec3_Normalize(ptr noundef nonnull %8, ptr noundef nonnull %8) #11, !dbg !3119
  %44 = call i32 @EftImpact_SpawnBlast(ptr noundef nonnull %2, float noundef %43, float noundef 1.000000e+00) #11, !dbg !3120
  br label %45, !dbg !3121

45:                                               ; preds = %38, %31
  store i32 0, ptr addrspace(271) %24, align 8, !dbg !3122
  br label %48, !dbg !3123

46:                                               ; preds = %27
    #dbg_value(i32 1, !3063, !DIExpression(), !3079)
  %47 = fadd float %29, -1.000000e+00, !dbg !3124
  store float %47, ptr addrspace(271) %28, align 4, !dbg !3126
  br label %48

48:                                               ; preds = %45, %46, %20
  %49 = phi i32 [ %21, %45 ], [ 1, %46 ], [ %21, %20 ], !dbg !3079
    #dbg_value(i32 %49, !3063, !DIExpression(), !3079)
  %50 = add nuw nsw i32 %22, 1, !dbg !3127
    #dbg_value(i32 %50, !3066, !DIExpression(), !3079)
  %51 = icmp eq i32 %50, 15, !dbg !3128
  br i1 %51, label %52, label %20, !dbg !3129, !llvm.loop !3130

52:                                               ; preds = %48
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !3133
  ret i32 %49, !dbg !3134
}

; Function Attrs: noimplicitfloat
declare !dbg !3135 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3136 dso_local i32 @EftImpact_SpawnBlast(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSweep_InitPath(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3140 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !3148
    #dbg_assign(i1 poison, !3143, !DIExpression(), !3148, ptr %2, !DIExpression(), !3149)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !3150
    #dbg_assign(i1 poison, !3144, !DIExpression(), !3150, ptr %3, !DIExpression(), !3149)
    #dbg_value(ptr %0, !3142, !DIExpression(), !3149)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !3151
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !3152
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3153
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !3154
    #dbg_value(ptr addrspace(271) %5, !3145, !DIExpression(), !3149)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !3155
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 8, !dbg !3156
    #dbg_value(ptr addrspace(271) %7, !3146, !DIExpression(), !3149)
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !3157
  %9 = tail call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %8) #11, !dbg !3158
    #dbg_value(i32 %9, !3147, !DIExpression(), !3149)
  %10 = load i32, ptr addrspace(271) %7, align 4, !dbg !3159
  call void @BtlCharApi_GetNodePos(i32 noundef %10, i32 noundef 3, ptr noundef nonnull %3) #11, !dbg !3160
  call void @BtlCharApi_GetNodePos(i32 noundef %9, i32 noundef 3, ptr noundef nonnull %2) #11, !dbg !3161
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef nonnull %2, ptr noundef nonnull %3) #11, !dbg !3162
  %11 = call float @Vec3_Dot(ptr noundef nonnull %3, ptr noundef nonnull %3) #11, !dbg !3163
  %12 = call float @Port_sqrtf(float noundef %11) #11, !dbg !3164
  %13 = fadd float %12, 5.000000e+01, !dbg !3165
  %14 = fcmp ogt float %13, 8.000000e+02, !dbg !3166
  %15 = select i1 %14, float 8.000000e+02, float %13, !dbg !3168
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1904, !dbg !3169
  store float %15, ptr addrspace(271) %16, align 8, !dbg !3149
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1912, !dbg !3170
  store float 0x3F934D4C20000000, ptr addrspace(271) %17, align 8, !dbg !3171
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1908, !dbg !3172
  store float 0xBFCA8A48A0000000, ptr addrspace(271) %18, align 4, !dbg !3173
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !3174
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !3174
  ret void, !dbg !3175
}

; Function Attrs: noimplicitfloat
declare !dbg !3176 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3177 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSweep_Move(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3180 {
  %2 = alloca %struct.Mtx44, align 4, !DIAssignID !3193
    #dbg_assign(i1 poison, !3183, !DIExpression(), !3193, ptr %2, !DIExpression(), !3194)
  %3 = alloca %struct.Mtx44, align 4, !DIAssignID !3195
    #dbg_assign(i1 poison, !3184, !DIExpression(), !3195, ptr %3, !DIExpression(), !3194)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !3196
    #dbg_assign(i1 poison, !3185, !DIExpression(), !3196, ptr %4, !DIExpression(), !3194)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !3197
    #dbg_assign(i1 poison, !3186, !DIExpression(), !3197, ptr %5, !DIExpression(), !3194)
    #dbg_value(ptr %0, !3182, !DIExpression(), !3194)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !3198
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !3199
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !3200
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !3201
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3202
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !3203
    #dbg_value(ptr addrspace(271) %7, !3187, !DIExpression(), !3194)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 96, !dbg !3204
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 8, !dbg !3205
    #dbg_value(ptr addrspace(271) %9, !3188, !DIExpression(), !3194)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 48, !dbg !3206
    #dbg_value(ptr addrspace(271) %10, !3189, !DIExpression(), !3194)
  %11 = load i32, ptr addrspace(271) %9, align 4, !dbg !3207
  %12 = tail call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %11) #11, !dbg !3208
    #dbg_value(i32 %12, !3190, !DIExpression(), !3194)
  %13 = load i32, ptr addrspace(271) %9, align 4, !dbg !3209
  call void @BtlCharApi_GetNodePos(i32 noundef %13, i32 noundef 3, ptr noundef nonnull %4) #11, !dbg !3210
  call void @BtlCharApi_GetNodePos(i32 noundef %12, i32 noundef 3, ptr noundef nonnull %5) #11, !dbg !3211
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef nonnull %5, ptr noundef nonnull %4) #11, !dbg !3212
  %14 = call float @Vec3_Dot(ptr noundef nonnull %4, ptr noundef nonnull %4) #11, !dbg !3213
  %15 = call float @Port_sqrtf(float noundef %14) #11, !dbg !3214
  %16 = fadd float %15, 5.000000e+01, !dbg !3215
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1904, !dbg !3216
  %18 = fcmp ogt float %16, 8.000000e+02, !dbg !3217
  %19 = select i1 %18, float 8.000000e+02, float %16, !dbg !3219
  store float %19, ptr addrspace(271) %17, align 8, !dbg !3194
  %20 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !3220
  call void @Vec4_Set(ptr noundef %20, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef %19, float noundef 1.000000e+00) #11, !dbg !3221
  call void @Mtx_StoreIdentity(ptr noundef nonnull %2) #11, !dbg !3222
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1908, !dbg !3223
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !3223
  call void @Mtx_RotateY(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %22) #11, !dbg !3224
  call void @Mtx_MulVec4(ptr noundef %20, ptr noundef nonnull %2, ptr noundef %20) #11, !dbg !3225
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !3226
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 20, !dbg !3227
  %25 = load float, ptr addrspace(271) %24, align 4, !dbg !3227
  %26 = fneg float %25, !dbg !3228
  %27 = call float @Port_asinf(float noundef %26) #11, !dbg !3229
    #dbg_value(float %27, !3191, !DIExpression(), !3194)
  %28 = load float, ptr addrspace(271) %23, align 8, !dbg !3230
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 24, !dbg !3231
  %30 = load float, ptr addrspace(271) %29, align 8, !dbg !3231
  %31 = call float @Port_atan2f(float noundef %28, float noundef %30) #11, !dbg !3232
    #dbg_value(float %31, !3192, !DIExpression(), !3194)
  call void @Mtx_RotateX(ptr noundef nonnull %3, ptr noundef nonnull %2, float noundef %27) #11, !dbg !3233
  call void @Mtx_RotateY(ptr noundef nonnull %3, ptr noundef nonnull %3, float noundef %31) #11, !dbg !3234
  call void @Mtx_MulVec4(ptr noundef %20, ptr noundef nonnull %3, ptr noundef %20) #11, !dbg !3235
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1916, !dbg !3236
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !3236
  %34 = and i32 %33, 64, !dbg !3238
  %35 = icmp eq i32 %34, 0, !dbg !3239
  br i1 %35, label %36, label %42, !dbg !3240

36:                                               ; preds = %1
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 64, !dbg !3241
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !3243
  %39 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !3244
  call void @Vec3_Add(ptr noundef %38, ptr noundef %20, ptr noundef %39) #11, !dbg !3245
  %40 = load i32, ptr addrspace(271) %32, align 4, !dbg !3246
  %41 = or i32 %40, 64, !dbg !3247
  store i32 %41, ptr addrspace(271) %32, align 4, !dbg !3248
  br label %42, !dbg !3249

42:                                               ; preds = %1, %36
  %43 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !3250
  call void @Vec3_Add(ptr noundef %20, ptr noundef %20, ptr noundef %43) #11, !dbg !3251
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1912, !dbg !3252
  %45 = load float, ptr addrspace(271) %44, align 8, !dbg !3252
  %46 = load float, ptr addrspace(271) %21, align 4, !dbg !3253
  %47 = fadd float %45, %46, !dbg !3254
  %48 = fcmp ogt float %47, 0x400921FB40000000, !dbg !3255
  %49 = fadd float %47, 0xC01921FB40000000, !dbg !3257
  %50 = select i1 %48, float %49, float %47, !dbg !3257
  store float %50, ptr addrspace(271) %21, align 4, !dbg !3194
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !3258
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !3258
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !3258
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !3258
  ret void, !dbg !3259
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSweep_AddHit(ptr noundef %0) local_unnamed_addr #0 !dbg !3260 {
    #dbg_value(ptr %0, !3262, !DIExpression(), !3287)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3288
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3289
    #dbg_value(ptr addrspace(271) %3, !3263, !DIExpression(), !3287)
  %4 = tail call ptr @EftHit_GetNew() #11, !dbg !3290
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !3291
    #dbg_value(ptr addrspace(271) %5, !3264, !DIExpression(), !3287)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1932, !dbg !3292
  %7 = load float, ptr addrspace(271) %6, align 4, !dbg !3292
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 100, !dbg !3293
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !3294
    #dbg_value(ptr %9, !2758, !DIExpression(), !3295)
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 680, !dbg !3297
  %11 = load float, ptr %10, align 4, !dbg !3298
  %12 = fmul float %7, %11, !dbg !3299
    #dbg_value(float %12, !3279, !DIExpression(), !3287)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !3300
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !3301
  %p32fix.16 = addrspacecast ptr addrspace(271) %13 to ptr
  %p32fix.17 = addrspacecast ptr addrspace(271) %14 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(64) %p32fix.16, ptr noundef nonnull align 8 dereferenceable(64) %p32fix.17, i64 64, i1 false), !dbg !3302
  %15 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !3303
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !3304
  store ptr addrspace(271) %15, ptr addrspace(271) %16, align 8, !dbg !3305
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !3306
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 8, !dbg !3307
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 100, !dbg !3308
  store ptr addrspace(271) %18, ptr addrspace(271) %19, align 4, !dbg !3309
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 80, !dbg !3310
  %21 = load i32, ptr addrspace(271) %20, align 8, !dbg !3311
  %22 = or i32 %21, 64, !dbg !3312
  store i32 %22, ptr addrspace(271) %20, align 8, !dbg !3313
  %23 = load ptr addrspace(271), ptr addrspace(271) %17, align 8, !dbg !3314
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 36, !dbg !3315
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !3315
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 8, !dbg !3316
  %27 = load i8, ptr addrspace(271) %26, align 4, !dbg !3317
  switch i8 %27, label %45 [
    i8 1, label %28
    i8 0, label %37
  ], !dbg !3318

28:                                               ; preds = %1
  %29 = tail call ptr @EftHitArena_AllocBox() #11, !dbg !3319
    #dbg_value(ptr addrspace(271) poison, !3280, !DIExpression(), !3320)
  %30 = tail call ptr @EftHitArena_AllocBox() #11, !dbg !3321
    #dbg_value(ptr addrspace(271) poison, !3283, !DIExpression(), !3320)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 912, !dbg !3322
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !3323
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !3324
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !3325
  tail call void @ColCapsule_Set(ptr noundef %29, ptr noundef %32, ptr noundef %34, float noundef %12) #11, !dbg !3326
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !3327
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !3328
  tail call void @ColCapsule_Set(ptr noundef %30, ptr noundef %32, ptr noundef %36, float noundef %12) #11, !dbg !3329
  tail call void @EftHit_SetShapeBoxes(ptr noundef %4, ptr noundef %29, ptr noundef %30) #11, !dbg !3330
  br label %44

37:                                               ; preds = %1
  %38 = tail call ptr @EftHitArena_AllocSphere() #11, !dbg !3331
    #dbg_value(ptr addrspace(271) poison, !3284, !DIExpression(), !3332)
  %39 = tail call ptr @EftHitArena_AllocSphere() #11, !dbg !3333
    #dbg_value(ptr addrspace(271) poison, !3286, !DIExpression(), !3332)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !3334
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !3335
  tail call void @ColSphere_Set(ptr noundef %38, ptr noundef %41, float noundef %12) #11, !dbg !3336
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !3337
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !3338
  tail call void @ColSphere_Set(ptr noundef %39, ptr noundef %43, float noundef %12) #11, !dbg !3339
  tail call void @EftHit_SetShapeSpheres(ptr noundef %4, ptr noundef %38, ptr noundef %39) #11, !dbg !3340
  br label %44

44:                                               ; preds = %37, %28
  tail call void @EftHit_Add(ptr noundef %4) #11, !dbg !3341
  br label %45, !dbg !3342

45:                                               ; preds = %1, %44
  ret void, !dbg !3343
}

; Function Attrs: noimplicitfloat
declare !dbg !3344 dso_local ptr @EftHit_GetNew() local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p271.i64(ptr addrspace(271) noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !3348 dso_local ptr @EftHitArena_AllocBox() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3351 dso_local void @ColCapsule_Set(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3354 dso_local void @EftHit_SetShapeBoxes(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3357 dso_local ptr @EftHitArena_AllocSphere() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3358 dso_local void @ColSphere_Set(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3361 dso_local void @EftHit_SetShapeSpheres(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3362 dso_local void @EftHit_Add(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSweep_Emit(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !3365 {
    #dbg_value(i32 %0, !3369, !DIExpression(), !3384)
    #dbg_value(ptr %1, !3370, !DIExpression(), !3384)
    #dbg_value(ptr %2, !3371, !DIExpression(), !3384)
    #dbg_value(i32 %3, !3372, !DIExpression(), !3384)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !3385
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !3386
    #dbg_value(ptr addrspace(271) %6, !3373, !DIExpression(), !3384)
    #dbg_value(i32 0, !3374, !DIExpression(), !3384)
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %8 = icmp eq i32 %3, 0
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 100
  %10 = addrspacecast ptr addrspace(271) %9 to ptr
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1916
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 816
  %13 = addrspacecast ptr addrspace(271) %12 to ptr
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48
  %15 = addrspacecast ptr addrspace(271) %14 to ptr
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16
  %17 = addrspacecast ptr addrspace(271) %16 to ptr
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1928
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 796
  br label %20, !dbg !3387

20:                                               ; preds = %4, %66
  %21 = phi i64 [ 0, %4 ], [ %67, %66 ]
    #dbg_value(i64 %21, !3374, !DIExpression(), !3384)
  %22 = load ptr addrspace(271), ptr %2, align 4, !dbg !3388
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !3389
  %24 = trunc nuw nsw i64 %21 to i32, !dbg !3390
  %25 = shl nuw nsw i32 1, %24, !dbg !3390
  %26 = and i32 %23, %25, !dbg !3391
  %27 = icmp eq i32 %26, 0, !dbg !3392
  br i1 %27, label %66, label %28, !dbg !3393

28:                                               ; preds = %20
  %29 = getelementptr inbounds nuw %struct.EftEmitGroup, ptr %7, i64 %21, !dbg !3394
  %30 = load ptr addrspace(271), ptr %29, align 4, !dbg !3395
    #dbg_value(ptr addrspace(271) %30, !3376, !DIExpression(), !3396)
  %31 = icmp eq ptr addrspace(271) %30, null, !dbg !3397
  br i1 %31, label %66, label %32, !dbg !3399

32:                                               ; preds = %28
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 1
    #dbg_value(i32 0, !3375, !DIExpression(), !3384)
  %34 = load i8, ptr addrspace(271) %33, align 1, !dbg !3400
  %35 = icmp eq i8 %34, 0, !dbg !3401
  br i1 %35, label %66, label %36, !dbg !3402

36:                                               ; preds = %32, %61
  %37 = phi i32 [ %62, %61 ], [ 0, %32 ]
    #dbg_value(i32 %37, !3375, !DIExpression(), !3384)
  br i1 %8, label %38, label %43, !dbg !3403

38:                                               ; preds = %36
  %39 = load i32, ptr addrspace(271) %11, align 4, !dbg !3405
  %40 = and i32 %39, 1, !dbg !3407
  %41 = and i32 %39, 4, !dbg !3408
  %42 = tail call i32 @EftEmit_GetFlagsFromReq(ptr noundef nonnull %2, ptr noundef %10, i32 noundef %0, i32 noundef %24, i32 noundef %37, i32 noundef %40, i32 noundef %41) #11, !dbg !3409
    #dbg_value(i32 %42, !3381, !DIExpression(), !3410)
  br label %45, !dbg !3411

43:                                               ; preds = %36
  %44 = tail call i32 @EftEmit_GetResetFlags(ptr noundef nonnull %2, ptr noundef %10, i32 noundef %24, i32 noundef %37) #11, !dbg !3412
    #dbg_value(i32 %44, !3381, !DIExpression(), !3410)
  br label %45

45:                                               ; preds = %43, %38
  %46 = phi i32 [ %42, %38 ], [ %44, %43 ], !dbg !3414
    #dbg_value(i32 %46, !3381, !DIExpression(), !3410)
  %47 = load i32, ptr addrspace(271) %11, align 4, !dbg !3415
  %48 = and i32 %47, 128, !dbg !3417
  %49 = icmp eq i32 %48, 0, !dbg !3418
  %50 = select i1 %49, i32 %46, i32 2, !dbg !3419
    #dbg_value(i32 %50, !3381, !DIExpression(), !3410)
  %51 = icmp eq i32 %50, 0, !dbg !3420
  br i1 %51, label %61, label %52, !dbg !3422

52:                                               ; preds = %45
  %53 = load float, ptr addrspace(271) %18, align 8, !dbg !3423
    #dbg_value(ptr %2, !1236, !DIExpression(), !3425)
    #dbg_value(ptr %10, !1237, !DIExpression(), !3425)
    #dbg_value(ptr %13, !1238, !DIExpression(), !3425)
    #dbg_value(ptr %15, !1239, !DIExpression(), !3425)
    #dbg_value(ptr %17, !1240, !DIExpression(), !3425)
    #dbg_value(i64 %21, !1241, !DIExpression(), !3425)
    #dbg_value(i32 %37, !1242, !DIExpression(), !3425)
    #dbg_value(i32 %50, !1243, !DIExpression(), !3425)
    #dbg_value(float %53, !1244, !DIExpression(), !3425)
  %54 = load ptr addrspace(271), ptr %19, align 4, !dbg !3427
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !3428
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 36, !dbg !3429
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !3429
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 6, !dbg !3430
  %59 = load i8, ptr addrspace(271) %58, align 2, !dbg !3430
  %60 = sext i8 %59 to i32, !dbg !3431
  tail call void @EftEmit_Spawn(ptr noundef nonnull %2, ptr noundef %10, ptr noundef %13, ptr noundef %15, ptr noundef %17, i32 noundef %55, i32 noundef %60, i32 noundef 1, i32 noundef %24, i32 noundef %37, i32 noundef %50, float noundef %53) #12, !dbg !3432
  br label %61, !dbg !3433

61:                                               ; preds = %52, %45
  %62 = add nuw nsw i32 %37, 1, !dbg !3434
    #dbg_value(i32 %62, !3375, !DIExpression(), !3384)
  %63 = load i8, ptr addrspace(271) %33, align 1, !dbg !3400
  %64 = zext i8 %63 to i32, !dbg !3435
  %65 = icmp samesign ult i32 %62, %64, !dbg !3436
  br i1 %65, label %36, label %66, !dbg !3437, !llvm.loop !3438

66:                                               ; preds = %61, %32, %28, %20
  %67 = add nuw nsw i64 %21, 1, !dbg !3441
    #dbg_value(i64 %67, !3374, !DIExpression(), !3384)
  %68 = icmp eq i64 %67, 19, !dbg !3442
  br i1 %68, label %69, label %20, !dbg !3443, !llvm.loop !3444

69:                                               ; preds = %66
  ret void, !dbg !3447
}

; Function Attrs: noimplicitfloat
declare !dbg !3448 dso_local i32 @EftEmit_GetFlagsFromReq(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3451 dso_local i32 @EftEmit_GetResetFlags(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSweep_Init(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !3454 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !3465
    #dbg_assign(i1 poison, !3143, !DIExpression(), !3465, ptr %3, !DIExpression(), !3466)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !3468
    #dbg_value(ptr %0, !3458, !DIExpression(), !3469)
    #dbg_value(ptr %1, !3459, !DIExpression(), !3469)
  %5 = tail call ptr @BtlTask_GetParent(ptr noundef %0) #11, !dbg !3470
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !3471
    #dbg_value(ptr addrspace(271) %6, !3460, !DIExpression(), !3469)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3472
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !3473
    #dbg_value(ptr addrspace(271) %8, !3462, !DIExpression(), !3469)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 56, !dbg !3474
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3474
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !3475
    #dbg_value(ptr addrspace(271) %11, !3463, !DIExpression(), !3469)
  %12 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !3476
  %13 = tail call ptr @memset(ptr noundef %12, i32 noundef 0, i32 noundef 1952) #11, !dbg !3477
  %14 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !3478
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 96, !dbg !3479
  store ptr addrspace(271) %14, ptr addrspace(271) %15, align 8, !dbg !3480
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !3481
  %17 = load ptr addrspace(271), ptr %16, align 4, !dbg !3482
    #dbg_value(ptr addrspace(271) %17, !3464, !DIExpression(), !3469)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 52, !dbg !3483
  %19 = load float, ptr addrspace(271) %18, align 4, !dbg !3484
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 1920, !dbg !3485
  store float %19, ptr addrspace(271) %20, align 8, !dbg !3486
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 48, !dbg !3487
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !3488
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 1924, !dbg !3489
  store float %22, ptr addrspace(271) %23, align 4, !dbg !3490
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 1928, !dbg !3491
  store float %22, ptr addrspace(271) %24, align 8, !dbg !3492
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 1932, !dbg !3493
  store float %22, ptr addrspace(271) %25, align 4, !dbg !3494
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 1408, !dbg !3495
  store ptr addrspace(271) %11, ptr addrspace(271) %26, align 8, !dbg !3496
  %27 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !3497
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 100, !dbg !3498
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !3499
  tail call void @EftEmit_InitState(ptr noundef %27, ptr noundef %29) #11, !dbg !3500
  %30 = load ptr addrspace(271), ptr addrspace(271) %26, align 8, !dbg !3501
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !3503
    #dbg_value(ptr %31, !2767, !DIExpression(), !3504)
  %32 = load ptr addrspace(271), ptr %31, align 4, !dbg !3506
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 33, !dbg !3507
  %34 = load i8, ptr addrspace(271) %33, align 1, !dbg !3507
  %35 = and i8 %34, 4, !dbg !3508
  %36 = icmp eq i8 %35, 0, !dbg !3508
  br i1 %36, label %43, label %37, !dbg !3509

37:                                               ; preds = %2
    #dbg_value(ptr %29, !2843, !DIExpression(), !3510)
  %38 = getelementptr inbounds nuw i8, ptr %29, i64 696, !dbg !3513
  %39 = load float, ptr %38, align 4, !dbg !3514
  store float %39, ptr addrspace(271) %20, align 8, !dbg !3515
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 1916, !dbg !3516
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !3517
  %42 = or i32 %41, 256, !dbg !3518
  store i32 %42, ptr addrspace(271) %40, align 4, !dbg !3519
  br label %43, !dbg !3520

43:                                               ; preds = %37, %2
  %44 = tail call i32 @EftEmit_GetEndFrames(ptr noundef nonnull %31) #11, !dbg !3521
  %45 = sitofp i32 %44 to float, !dbg !3522
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 1944, !dbg !3523
  store float %45, ptr addrspace(271) %46, align 8, !dbg !3524
    #dbg_assign(i1 poison, !3144, !DIExpression(), !3468, ptr %4, !DIExpression(), !3466)
    #dbg_value(ptr %0, !3142, !DIExpression(), !3466)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !3525
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !3526
  %47 = load ptr addrspace(271), ptr %7, align 4, !dbg !3527
    #dbg_value(ptr addrspace(271) %47, !3145, !DIExpression(), !3466)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 96, !dbg !3528
  %49 = load ptr addrspace(271), ptr addrspace(271) %48, align 8, !dbg !3529
    #dbg_value(ptr addrspace(271) %49, !3146, !DIExpression(), !3466)
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !3530
  %51 = tail call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %50) #11, !dbg !3531
    #dbg_value(i32 %51, !3147, !DIExpression(), !3466)
  %52 = load i32, ptr addrspace(271) %49, align 4, !dbg !3532
  call void @BtlCharApi_GetNodePos(i32 noundef %52, i32 noundef 3, ptr noundef nonnull %4) #11, !dbg !3533
  call void @BtlCharApi_GetNodePos(i32 noundef %51, i32 noundef 3, ptr noundef nonnull %3) #11, !dbg !3534
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef nonnull %3, ptr noundef nonnull %4) #11, !dbg !3535
  %53 = call float @Vec3_Dot(ptr noundef nonnull %4, ptr noundef nonnull %4) #11, !dbg !3536
  %54 = call float @Port_sqrtf(float noundef %53) #11, !dbg !3537
  %55 = fadd float %54, 5.000000e+01, !dbg !3538
  %56 = fcmp ogt float %55, 8.000000e+02, !dbg !3539
  %57 = select i1 %56, float 8.000000e+02, float %55, !dbg !3540
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 1904, !dbg !3541
  store float %57, ptr addrspace(271) %58, align 8, !dbg !3466
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 1912, !dbg !3542
  store float 0x3F934D4C20000000, ptr addrspace(271) %59, align 8, !dbg !3543
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 1908, !dbg !3544
  store float 0xBFCA8A48A0000000, ptr addrspace(271) %60, align 4, !dbg !3545
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !3546
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !3546
  %61 = load i32, ptr %1, align 4, !dbg !3547
  %62 = icmp eq i32 %61, 0, !dbg !3548
  br i1 %62, label %69, label %63, !dbg !3549

63:                                               ; preds = %43
  %64 = add i32 %61, -2, !dbg !3550
  %65 = icmp ult i32 %64, 14, !dbg !3551
  br i1 %65, label %66, label %69, !dbg !3552

66:                                               ; preds = %63
  %67 = shl nuw nsw i32 %61, 20, !dbg !3553
  %68 = add nsw i32 %67, -1048576, !dbg !3553
  br label %69, !dbg !3554

69:                                               ; preds = %66, %63, %43
  %70 = phi i32 [ 2048, %43 ], [ %68, %66 ], [ 4096, %63 ], !dbg !3555
  call void @BtlTask_SetOwnerTag(ptr noundef nonnull %0, i32 noundef %70) #11, !dbg !3556
  ret void, !dbg !3557
}

; Function Attrs: noimplicitfloat
declare !dbg !3558 dso_local ptr @BtlTask_GetParent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3561 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3564 dso_local void @EftEmit_InitState(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3565 dso_local i32 @EftEmit_GetEndFrames(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3566 dso_local void @BtlTask_SetOwnerTag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSweep_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3569 {
    #dbg_value(ptr %0, !3571, !DIExpression(), !3574)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3575
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3576
    #dbg_value(ptr addrspace(271) %3, !3572, !DIExpression(), !3574)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !3577
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 8, !dbg !3578
    #dbg_value(ptr addrspace(271) %5, !3573, !DIExpression(), !3574)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1408, !dbg !3579
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 8, !dbg !3579
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !3580
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 100, !dbg !3581
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !3582
  tail call void @EftEmit_TermState(ptr noundef %8, ptr noundef %10) #11, !dbg !3583
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 36, !dbg !3584
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !3584
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !3586
  %14 = load i8, ptr addrspace(271) %13, align 4, !dbg !3586
  %15 = icmp eq i8 %14, 0, !dbg !3587
  br i1 %15, label %18, label %16, !dbg !3588

16:                                               ; preds = %1
  %17 = load i32, ptr addrspace(271) %5, align 4, !dbg !3589
  tail call void @EftShot_SetHeldFlagA8(i32 noundef %17) #11, !dbg !3591
  br label %18, !dbg !3592

18:                                               ; preds = %16, %1
  ret void, !dbg !3593
}

; Function Attrs: noimplicitfloat
declare !dbg !3594 dso_local void @EftEmit_TermState(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3595 dso_local void @EftShot_SetHeldFlagA8(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSweep_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !3598 {
  %2 = alloca %struct.EftISegment, align 4, !DIAssignID !3611
    #dbg_assign(i1 poison, !3601, !DIExpression(), !3611, ptr %2, !DIExpression(), !3612)
    #dbg_value(ptr %0, !3600, !DIExpression(), !3612)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !3613
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3614
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !3615
    #dbg_value(ptr addrspace(271) %4, !3607, !DIExpression(), !3612)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !3616
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 8, !dbg !3617
    #dbg_value(ptr addrspace(271) %6, !3608, !DIExpression(), !3612)
    #dbg_value(i32 0, !3609, !DIExpression(), !3612)
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !3618
  %8 = tail call i32 @BtlScene_IsCharStopped(i32 noundef %7) #11, !dbg !3620
  %9 = icmp eq i32 %8, 0, !dbg !3621
  br i1 %9, label %10, label %154, !dbg !3622

10:                                               ; preds = %1
  %11 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !3623
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 816, !dbg !3624
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !3625
  tail call void @EftEmit_UpdateNodesReq(ptr noundef %11, ptr noundef %13) #12, !dbg !3626
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1916, !dbg !3627
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !3627
  %16 = and i32 %15, 32, !dbg !3629
  %17 = icmp eq i32 %16, 0, !dbg !3630
  br i1 %17, label %18, label %41, !dbg !3631

18:                                               ; preds = %10
  %19 = load i32, ptr addrspace(271) %6, align 4, !dbg !3632
  %20 = tail call i32 @EftShot_TestBits(i32 noundef %19, i32 noundef 2) #11, !dbg !3635
  %21 = icmp eq i32 %20, 0, !dbg !3636
  br i1 %21, label %31, label %22, !dbg !3637

22:                                               ; preds = %18
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !3638
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !3640
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 848, !dbg !3641
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !3642
  %27 = load i32, ptr addrspace(271) %6, align 4, !dbg !3643
  tail call void @EftAim_GetDir(ptr noundef %24, ptr noundef %26, i32 noundef %27) #11, !dbg !3644
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !3645
  store i8 0, ptr %28, align 1, !dbg !3646
  %29 = load i32, ptr addrspace(271) %14, align 4, !dbg !3647
  %30 = or i32 %29, 32, !dbg !3648
  store i32 %30, ptr addrspace(271) %14, align 4, !dbg !3649
  br label %41, !dbg !3650

31:                                               ; preds = %18
  %32 = load i32, ptr addrspace(271) %6, align 4, !dbg !3651
  %33 = tail call i32 @EftShot_TestBits(i32 noundef %32, i32 noundef 4) #11, !dbg !3653
  %34 = icmp eq i32 %33, 0, !dbg !3654
  br i1 %34, label %35, label %37, !dbg !3655

35:                                               ; preds = %31
  %36 = load i32, ptr addrspace(271) %14, align 4, !dbg !3656
  br label %41, !dbg !3655

37:                                               ; preds = %31
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !3658
  store i8 0, ptr %38, align 1, !dbg !3660
  %39 = load i32, ptr addrspace(271) %14, align 4, !dbg !3661
  %40 = or i32 %39, 32, !dbg !3662
  store i32 %40, ptr addrspace(271) %14, align 4, !dbg !3663
  br label %41, !dbg !3664

41:                                               ; preds = %35, %22, %37, %10
  %42 = phi i32 [ %36, %35 ], [ %30, %22 ], [ %40, %37 ], [ %15, %10 ], !dbg !3656
  %43 = and i32 %42, 32, !dbg !3665
  %44 = icmp eq i32 %43, 0, !dbg !3666
  br i1 %44, label %91, label %45, !dbg !3667

45:                                               ; preds = %41
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !3668
  %47 = load i8, ptr %46, align 1, !dbg !3670
  switch i8 %47, label %91 [
    i8 0, label %48
    i8 2, label %72
    i8 1, label %90
    i8 3, label %90
  ], !dbg !3671

48:                                               ; preds = %45
  %49 = load i32, ptr addrspace(271) %6, align 4, !dbg !3672
  %50 = tail call i32 @EftShot_TestBits(i32 noundef %49, i32 noundef 4) #11, !dbg !3675
  %51 = icmp eq i32 %50, 0, !dbg !3676
  br i1 %51, label %91, label %52, !dbg !3677

52:                                               ; preds = %48
  %53 = load i32, ptr addrspace(271) %14, align 4, !dbg !3678
  %54 = or i32 %53, 16, !dbg !3680
  store i32 %54, ptr addrspace(271) %14, align 4, !dbg !3681
  %55 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3682
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 912, !dbg !3683
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !3684
  tail call void @Vec4_Copy(ptr noundef %55, ptr noundef %57) #11, !dbg !3685
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !3686
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !3687
  tail call void @Vec4_Copy(ptr noundef %59, ptr noundef %57) #11, !dbg !3688
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !3689
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !3690
  tail call void @Vec4_Copy(ptr noundef %61, ptr noundef %59) #11, !dbg !3691
  %62 = load i32, ptr addrspace(271) %6, align 4, !dbg !3692
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !3693
  %64 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !3694
  tail call void @BtlCharApi_GetNodePos(i32 noundef %62, i32 noundef 17, ptr noundef %64) #11, !dbg !3695
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !3696
  %66 = addrspacecast ptr addrspace(271) %65 to ptr, !dbg !3697
  %67 = load i32, ptr addrspace(271) %6, align 4, !dbg !3698
  tail call void @EftAim_GetDirKeep(ptr noundef %11, ptr noundef %66, ptr noundef %61, i32 noundef %67) #11, !dbg !3699
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !3700
  %69 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !3701
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1920, !dbg !3702
  %71 = load float, ptr addrspace(271) %70, align 8, !dbg !3702
  tail call void @Vec3_Scale(ptr noundef %69, ptr noundef %66, float noundef %71) #11, !dbg !3703
  store i8 1, ptr %46, align 1, !dbg !3704
  br label %91, !dbg !3705

72:                                               ; preds = %45
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !3706
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !3707
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !3708
  %76 = addrspacecast ptr addrspace(271) %75 to ptr, !dbg !3709
  tail call void @Vec4_Copy(ptr noundef %74, ptr noundef %76) #11, !dbg !3710
  %77 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3711
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 912, !dbg !3712
  %79 = addrspacecast ptr addrspace(271) %78 to ptr, !dbg !3713
  tail call void @Vec4_Copy(ptr noundef %77, ptr noundef %79) #11, !dbg !3714
  tail call void @EftSweep_Move(ptr noundef nonnull %0) #12, !dbg !3715
  call void @ColSeg_Set(ptr noundef nonnull %2, ptr noundef %77, ptr noundef %76) #11, !dbg !3716
  %80 = call i32 @StgCol_TraceSegment(ptr noundef nonnull %2) #11, !dbg !3717
  %81 = icmp eq i32 %80, 0, !dbg !3719
  br i1 %81, label %83, label %82, !dbg !3720

82:                                               ; preds = %72
  call void @EftSweep_AddMark(ptr noundef nonnull %0) #12, !dbg !3721
  br label %83, !dbg !3723

83:                                               ; preds = %82, %72
  %84 = load i32, ptr addrspace(271) %6, align 4, !dbg !3724
  %85 = call i32 @EftShot_TestBits(i32 noundef %84, i32 noundef 8) #11, !dbg !3726
  %86 = icmp eq i32 %85, 0, !dbg !3727
  br i1 %86, label %91, label %87, !dbg !3728

87:                                               ; preds = %83
  %88 = load i32, ptr addrspace(271) %14, align 4, !dbg !3729
  %89 = or i32 %88, 9, !dbg !3731
  store i32 %89, ptr addrspace(271) %14, align 4, !dbg !3732
  store i8 3, ptr %46, align 1, !dbg !3733
  br label %91, !dbg !3734

90:                                               ; preds = %45, %45
    #dbg_value(i32 1, !3609, !DIExpression(), !3612)
  br label %91, !dbg !3735

91:                                               ; preds = %90, %45, %52, %48, %87, %83, %41
  %92 = phi i1 [ true, %45 ], [ true, %52 ], [ true, %48 ], [ true, %87 ], [ true, %83 ], [ false, %90 ], [ true, %41 ], !dbg !3612
    #dbg_value(i32 poison, !3609, !DIExpression(), !3612)
  %93 = load i32, ptr addrspace(271) %6, align 4, !dbg !3736
  %94 = call i32 @EftShot_TestBits(i32 noundef %93, i32 noundef 1024) #11, !dbg !3738
  %95 = icmp eq i32 %94, 0, !dbg !3739
  br i1 %95, label %103, label %96, !dbg !3740

96:                                               ; preds = %91
  %97 = load i32, ptr addrspace(271) %14, align 4, !dbg !3741
  %98 = lshr i32 %97, 1, !dbg !3744
  %99 = and i32 %98, 4, !dbg !3744
  %100 = xor i32 %99, 4, !dbg !3744
  %101 = or i32 %97, %100, !dbg !3744
  %102 = or i32 %101, 1, !dbg !3745
  store i32 %102, ptr addrspace(271) %14, align 4, !dbg !3746
  br label %103, !dbg !3747

103:                                              ; preds = %96, %91
  %104 = load i32, ptr addrspace(271) %6, align 4, !dbg !3748
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1408, !dbg !3749
  %106 = load ptr addrspace(271), ptr addrspace(271) %105, align 8, !dbg !3749
  %107 = addrspacecast ptr addrspace(271) %106 to ptr, !dbg !3750
  call void @EftSweep_Emit(i32 noundef %104, ptr noundef nonnull %0, ptr noundef %107, i32 noundef 0) #12, !dbg !3751
  br i1 %92, label %112, label %108, !dbg !3752

108:                                              ; preds = %103
  %109 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !3754
  %110 = load i8, ptr %109, align 1, !dbg !3756
  %111 = add i8 %110, 1, !dbg !3757
  store i8 %111, ptr %109, align 1, !dbg !3758
  br label %112, !dbg !3759

112:                                              ; preds = %108, %103
  %113 = call i32 @EftSweep_UpdateMarks(ptr noundef nonnull %0) #12, !dbg !3760
    #dbg_value(i32 %113, !3610, !DIExpression(), !3612)
  %114 = load i32, ptr addrspace(271) %14, align 4, !dbg !3761
  %115 = and i32 %114, 1, !dbg !3763
  %116 = icmp eq i32 %115, 0, !dbg !3764
  br i1 %116, label %121, label %117, !dbg !3765

117:                                              ; preds = %112
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1940, !dbg !3766
  %119 = load float, ptr addrspace(271) %118, align 4, !dbg !3768
  %120 = fadd float %119, 1.000000e+00, !dbg !3769
  store float %120, ptr addrspace(271) %118, align 4, !dbg !3770
  br label %121, !dbg !3771

121:                                              ; preds = %117, %112
  %122 = icmp ne i32 %113, 0, !dbg !3772
  %123 = and i32 %114, 2
  %124 = icmp eq i32 %123, 0
  %125 = or i1 %122, %124, !dbg !3774
  br i1 %125, label %127, label %126, !dbg !3774

126:                                              ; preds = %121
  call void @BtlTask_SetDead(ptr noundef nonnull %0) #11, !dbg !3775
  br label %154, !dbg !3777

127:                                              ; preds = %121
  br i1 %116, label %139, label %128, !dbg !3778

128:                                              ; preds = %127
  %129 = and i32 %114, 4, !dbg !3780
  %130 = icmp eq i32 %129, 0, !dbg !3783
  br i1 %130, label %131, label %137, !dbg !3784

131:                                              ; preds = %128
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1940, !dbg !3785
  %133 = load float, ptr addrspace(271) %132, align 4, !dbg !3785
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1944, !dbg !3788
  %135 = load float, ptr addrspace(271) %134, align 8, !dbg !3788
  %136 = fcmp ult float %133, %135, !dbg !3789
  br i1 %136, label %154, label %137, !dbg !3790

137:                                              ; preds = %131, %128
  %138 = or i32 %114, 2, !dbg !3791
  store i32 %138, ptr addrspace(271) %14, align 4, !dbg !3792
  br label %154, !dbg !3793

139:                                              ; preds = %127
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 36, !dbg !3794
  %141 = load ptr addrspace(271), ptr addrspace(271) %140, align 4, !dbg !3794
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 60, !dbg !3796
  %143 = load i32, ptr addrspace(271) %142, align 4, !dbg !3796
  %144 = and i32 %143, 1, !dbg !3797
  %145 = icmp eq i32 %144, 0, !dbg !3798
  %146 = and i32 %114, 16
  %147 = icmp eq i32 %146, 0
  %148 = or i1 %147, %145, !dbg !3799
  br i1 %148, label %154, label %149, !dbg !3799

149:                                              ; preds = %139
  %150 = load ptr addrspace(271), ptr addrspace(271) %105, align 8, !dbg !3800
  %151 = addrspacecast ptr addrspace(271) %150 to ptr, !dbg !3804
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 100, !dbg !3805
  %153 = addrspacecast ptr addrspace(271) %152 to ptr, !dbg !3806
  call void @EftEmit_UpdateTrailWidth(ptr noundef %151, ptr noundef %153) #12, !dbg !3807
  call void @EftSweep_AddHit(ptr noundef nonnull %0) #12, !dbg !3808
  br label %154, !dbg !3809

154:                                              ; preds = %137, %149, %139, %131, %1, %126
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !3810
  ret void, !dbg !3811
}

; Function Attrs: noimplicitfloat
declare !dbg !3812 dso_local i32 @BtlScene_IsCharStopped(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3813 dso_local void @EftAim_GetDir(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3816 dso_local void @EftAim_GetDirKeep(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3819 dso_local void @ColSeg_Set(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3823 dso_local i32 @StgCol_TraceSegment(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3826 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSweep_PostUpdate(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3827 {
    #dbg_value(ptr %0, !3829, !DIExpression(), !3831)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3832
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3833
    #dbg_value(ptr addrspace(271) %3, !3830, !DIExpression(), !3831)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !3834
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 8, !dbg !3834
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !3836
  %7 = tail call i32 @BtlScene_IsCharStopped(i32 noundef %6) #11, !dbg !3837
  %8 = icmp eq i32 %7, 0, !dbg !3838
  br i1 %8, label %9, label %24, !dbg !3839

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1408, !dbg !3840
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 8, !dbg !3840
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !3842
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 100, !dbg !3843
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !3844
  %15 = tail call i32 @EftEmit_UpdateAlive(ptr noundef %12, ptr noundef %14) #12, !dbg !3845
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3846
  %17 = load i32, ptr %16, align 4, !dbg !3846
  %18 = and i32 %17, 3, !dbg !3848
  %19 = icmp eq i32 %18, 0, !dbg !3848
  br i1 %19, label %24, label %20, !dbg !3848

20:                                               ; preds = %9
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1916, !dbg !3849
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !3849
  %23 = and i32 %22, -17, !dbg !3849
  store i32 %23, ptr addrspace(271) %21, align 4, !dbg !3849
  br label %24, !dbg !3850

24:                                               ; preds = %9, %20, %1
  ret void, !dbg !3850
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSweep_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !3851 {
    #dbg_value(ptr %0, !3853, !DIExpression(), !3855)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3856
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3857
    #dbg_value(ptr addrspace(271) %3, !3854, !DIExpression(), !3855)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1916, !dbg !3858
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !3858
  %6 = and i32 %5, 128, !dbg !3860
  %7 = icmp eq i32 %6, 0, !dbg !3861
  br i1 %7, label %8, label %15, !dbg !3862

8:                                                ; preds = %1
  %9 = or disjoint i32 %5, 128, !dbg !3863
  store i32 %9, ptr addrspace(271) %4, align 4, !dbg !3865
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1408, !dbg !3866
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 8, !dbg !3866
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !3867
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 100, !dbg !3868
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !3869
  tail call void @EftEmit_KillAll(ptr noundef %12, ptr noundef %14) #12, !dbg !3870
  br label %15, !dbg !3871

15:                                               ; preds = %8, %1
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #11, !dbg !3872
  ret void, !dbg !3873
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftSweep_Draw(ptr noundef readnone captures(none) %0) local_unnamed_addr #9 !dbg !3874 {
    #dbg_value(ptr %0, !3876, !DIExpression(), !3877)
  ret void, !dbg !3878
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSweepGroup_Init(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !3879 {
    #dbg_value(ptr %0, !3881, !DIExpression(), !3884)
    #dbg_value(ptr %1, !3882, !DIExpression(), !3884)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3885
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !3886
    #dbg_value(ptr addrspace(271) %4, !3883, !DIExpression(), !3884)
  tail call void @EftShot_Nop(i32 noundef 804) #11, !dbg !3887
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3888
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 804) #11, !dbg !3889
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !3890
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !3891
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !3892
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !3892
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !3893
  tail call void @EftEmit_LoadSet(ptr noundef %1, ptr noundef %8, i32 noundef 0, ptr noundef %11, i32 noundef 0, i32 noundef 4) #11, !dbg !3894
  tail call void @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 2, i32 noundef 1952) #11, !dbg !3895
  ret void, !dbg !3896
}

; Function Attrs: noimplicitfloat
declare !dbg !3897 dso_local void @EftShot_Nop(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3898 dso_local void @EftEmit_LoadSet(ptr noundef, ptr noundef, i32 noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3901 dso_local void @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSweepGroup_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3904 {
    #dbg_value(ptr %0, !3906, !DIExpression(), !3907)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3908
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3908
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !3909
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3910
  tail call void @EftEmit_FreeSet(ptr noundef %5) #11, !dbg !3911
  ret void, !dbg !3912
}

; Function Attrs: noimplicitfloat
declare !dbg !3913 dso_local void @EftEmit_FreeSet(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSweepGroup_Update(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3916 {
    #dbg_value(ptr %0, !3918, !DIExpression(), !3919)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3920
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3920
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !3921
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3922
  tail call void @EftEmit_BeginFrame(ptr noundef %5) #11, !dbg !3923
  ret void, !dbg !3924
}

; Function Attrs: noimplicitfloat
declare !dbg !3925 dso_local void @EftEmit_BeginFrame(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftSweepGroup_Reset(ptr noundef readnone captures(none) %0) local_unnamed_addr #9 !dbg !3926 {
    #dbg_value(ptr %0, !3928, !DIExpression(), !3929)
  ret void, !dbg !3930
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftFollow_AddHit(ptr noundef %0) local_unnamed_addr #0 !dbg !3931 {
    #dbg_value(ptr %0, !3933, !DIExpression(), !3960)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3961
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3962
    #dbg_value(ptr addrspace(271) %3, !3934, !DIExpression(), !3960)
  %4 = tail call ptr @EftHit_GetNew() #11, !dbg !3963
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !3964
    #dbg_value(ptr addrspace(271) %5, !3956, !DIExpression(), !3960)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !3965
  %7 = load float, ptr addrspace(271) %6, align 8, !dbg !3965
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 132, !dbg !3966
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !3967
    #dbg_value(ptr %9, !2758, !DIExpression(), !3968)
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 680, !dbg !3970
  %11 = load float, ptr %10, align 4, !dbg !3971
  %12 = fmul float %7, %11, !dbg !3972
    #dbg_value(float %12, !3957, !DIExpression(), !3960)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !3973
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !3974
  %p32fix.18 = addrspacecast ptr addrspace(271) %13 to ptr
  %p32fix.19 = addrspacecast ptr addrspace(271) %14 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(64) %p32fix.18, ptr noundef nonnull align 8 dereferenceable(64) %p32fix.19, i64 64, i1 false), !dbg !3975
  %15 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !3976
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !3977
  store ptr addrspace(271) %15, ptr addrspace(271) %16, align 8, !dbg !3978
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 128, !dbg !3979
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 8, !dbg !3980
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 100, !dbg !3981
  store ptr addrspace(271) %18, ptr addrspace(271) %19, align 4, !dbg !3982
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 80, !dbg !3983
  %21 = load i32, ptr addrspace(271) %20, align 8, !dbg !3984
  %22 = or i32 %21, 64, !dbg !3985
  store i32 %22, ptr addrspace(271) %20, align 8, !dbg !3986
  %23 = tail call ptr @EftHitArena_AllocSphere() #11, !dbg !3987
    #dbg_value(ptr addrspace(271) poison, !3958, !DIExpression(), !3960)
  %24 = tail call ptr @EftHitArena_AllocSphere() #11, !dbg !3988
    #dbg_value(ptr addrspace(271) poison, !3959, !DIExpression(), !3960)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 80, !dbg !3989
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !3990
  tail call void @ColSphere_Set(ptr noundef %23, ptr noundef %26, float noundef %12) #11, !dbg !3991
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !3992
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !3993
  tail call void @ColSphere_Set(ptr noundef %24, ptr noundef %28, float noundef %12) #11, !dbg !3994
  tail call void @EftHit_SetShapeSpheres(ptr noundef %4, ptr noundef %23, ptr noundef %24) #11, !dbg !3995
  tail call void @EftHit_Add(ptr noundef %4) #11, !dbg !3996
  ret void, !dbg !3997
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftFollow_UpdateLight(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3998 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !4011
    #dbg_assign(i1 poison, !4001, !DIExpression(), !4011, ptr %2, !DIExpression(), !4012)
    #dbg_assign(i1 poison, !4004, !DIExpression(), !4013, ptr @__const.EftFollow_UpdateLight.bits, !DIExpression(), !4014)
    #dbg_value(ptr %0, !4000, !DIExpression(), !4012)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !4015
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4016
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !4017
    #dbg_value(ptr addrspace(271) %4, !4002, !DIExpression(), !4012)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !4018
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 8, !dbg !4019
    #dbg_value(ptr addrspace(271) %6, !4003, !DIExpression(), !4012)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 36, !dbg !4020
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !4020
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 72, !dbg !4021
  %10 = load i16, ptr addrspace(271) %9, align 4, !dbg !4021
  %11 = icmp eq i16 %10, 2, !dbg !4022
  br i1 %11, label %62, label %12, !dbg !4023

12:                                               ; preds = %1
    #dbg_assign(i1 poison, !4004, !DIExpression(), !4024, ptr @__const.EftFollow_UpdateLight.bits, !DIExpression(), !4014)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 74, !dbg !4025
  %14 = load i16, ptr addrspace(271) %13, align 2, !dbg !4025
  %15 = sext i16 %14 to i64, !dbg !4026
  %16 = getelementptr inbounds i32, ptr @__const.EftFollow_UpdateLight.bits, i64 %15, !dbg !4026
  %17 = load i32, ptr %16, align 4, !dbg !4027
    #dbg_value(i32 %17, !4007, !DIExpression(), !4014)
  %18 = load i32, ptr addrspace(271) %6, align 4, !dbg !4028
  %19 = sext i16 %10 to i64, !dbg !4030
  %20 = getelementptr inbounds i32, ptr @__const.EftFollow_UpdateLight.bits, i64 %19, !dbg !4030
  %21 = load i32, ptr %20, align 4, !dbg !4030
  %22 = tail call i32 @EftShot_TestBits(i32 noundef %18, i32 noundef %21) #11, !dbg !4031
  %23 = icmp eq i32 %22, 0, !dbg !4032
  br i1 %23, label %31, label %24, !dbg !4033

24:                                               ; preds = %12
  %25 = load i32, ptr addrspace(271) %4, align 8, !dbg !4034
  %26 = or i32 %25, 1024, !dbg !4036
  store i32 %26, ptr addrspace(271) %4, align 8, !dbg !4037
  %27 = load i32, ptr addrspace(271) %6, align 4, !dbg !4038
  call void @BtlCharApi_GetNodePos(i32 noundef %27, i32 noundef 17, ptr noundef nonnull %2) #11, !dbg !4039
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !4040
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !4041
  %30 = load i32, ptr addrspace(271) %6, align 4, !dbg !4042
  call void @EftAim_GetDir(ptr noundef %29, ptr noundef nonnull %2, i32 noundef %30) #11, !dbg !4043
  br label %31, !dbg !4044

31:                                               ; preds = %24, %12
  %32 = load i32, ptr addrspace(271) %6, align 4, !dbg !4045
  %33 = call i32 @EftShot_TestBits(i32 noundef %32, i32 noundef %17) #11, !dbg !4047
  %34 = icmp eq i32 %33, 0, !dbg !4048
  %35 = load i32, ptr addrspace(271) %4, align 8, !dbg !4049
  br i1 %34, label %39, label %36, !dbg !4051

36:                                               ; preds = %31
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !4052
  store float 0.000000e+00, ptr addrspace(271) %37, align 8, !dbg !4054
  %38 = and i32 %35, -1025, !dbg !4055
  store i32 %38, ptr addrspace(271) %4, align 8, !dbg !4056
  br label %39, !dbg !4057

39:                                               ; preds = %36, %31
  %40 = phi i32 [ %38, %36 ], [ %35, %31 ], !dbg !4049
  %41 = and i32 %40, 1024, !dbg !4058
  %42 = icmp eq i32 %41, 0, !dbg !4059
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32
  %44 = load float, ptr addrspace(271) %43, align 8, !dbg !4014
  br i1 %42, label %49, label %45, !dbg !4060

45:                                               ; preds = %39
  %46 = fadd float %44, 0x3FB9999980000000, !dbg !4061
  store float %46, ptr addrspace(271) %43, align 8, !dbg !4063
  %47 = fcmp ogt float %46, 1.000000e+00, !dbg !4064
  br i1 %47, label %48, label %49, !dbg !4066

48:                                               ; preds = %45
  store float 1.000000e+00, ptr addrspace(271) %43, align 8, !dbg !4067
  br label %49, !dbg !4069

49:                                               ; preds = %39, %45, %48
  %50 = phi float [ 1.000000e+00, %48 ], [ %46, %45 ], [ %44, %39 ], !dbg !4070
  %51 = fmul float %50, 3.200000e+01, !dbg !4071
  %52 = fptosi float %51 to i32, !dbg !4072
    #dbg_value(i32 %52, !4008, !DIExpression(), !4014)
  %53 = fmul float %50, 6.400000e+01, !dbg !4073
  %54 = fptosi float %53 to i32, !dbg !4074
    #dbg_value(i32 %54, !4009, !DIExpression(), !4014)
  %55 = fmul float %50, 1.280000e+02, !dbg !4075
  %56 = fptosi float %55 to i32, !dbg !4076
    #dbg_value(i32 %56, !4010, !DIExpression(), !4014)
  %57 = and i32 %52, 255, !dbg !4077
  call void @StgBlur_SetColor0Rgba(i32 noundef 0, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %57) #11, !dbg !4078
  %58 = and i32 %54, 255, !dbg !4079
  call void @StgBlur_SetColor1Rgba(i32 noundef 0, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %58) #11, !dbg !4080
  %59 = and i32 %56, 255, !dbg !4081
  call void @StgBlur_SetColor2Rgba(i32 noundef 0, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %59) #11, !dbg !4082
  call void @StgBlur_SetColor3Rgba(i32 noundef 0, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef 64) #11, !dbg !4083
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !4084
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !4085
  call void @StgBlur_SetCenter(i32 noundef 0, ptr noundef %61, i32 noundef 0) #11, !dbg !4086
  br label %62, !dbg !4087

62:                                               ; preds = %49, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !4088
  ret void, !dbg !4089
}

; Function Attrs: noimplicitfloat
declare !dbg !4090 dso_local void @StgBlur_SetColor0Rgba(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4093 dso_local void @StgBlur_SetColor1Rgba(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4094 dso_local void @StgBlur_SetColor2Rgba(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4095 dso_local void @StgBlur_SetColor3Rgba(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4096 dso_local void @StgBlur_SetCenter(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftFollow_Emit(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !4099 {
    #dbg_value(i32 %0, !4101, !DIExpression(), !4116)
    #dbg_value(ptr %1, !4102, !DIExpression(), !4116)
    #dbg_value(ptr %2, !4103, !DIExpression(), !4116)
    #dbg_value(i32 %3, !4104, !DIExpression(), !4116)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !4117
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !4118
    #dbg_value(ptr addrspace(271) %6, !4105, !DIExpression(), !4116)
    #dbg_value(i32 0, !4106, !DIExpression(), !4116)
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %8 = icmp eq i32 %3, 0
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 132
  %10 = addrspacecast ptr addrspace(271) %9 to ptr
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 848
  %12 = addrspacecast ptr addrspace(271) %11 to ptr
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 80
  %14 = addrspacecast ptr addrspace(271) %13 to ptr
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48
  %16 = addrspacecast ptr addrspace(271) %15 to ptr
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12
  %18 = getelementptr inbounds nuw i8, ptr %2, i64 796
  br label %19, !dbg !4119

19:                                               ; preds = %4, %65
  %20 = phi i64 [ 0, %4 ], [ %66, %65 ]
    #dbg_value(i64 %20, !4106, !DIExpression(), !4116)
  %21 = load ptr addrspace(271), ptr %2, align 4, !dbg !4120
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !4121
  %23 = trunc nuw nsw i64 %20 to i32, !dbg !4122
  %24 = shl nuw nsw i32 1, %23, !dbg !4122
  %25 = and i32 %22, %24, !dbg !4123
  %26 = icmp eq i32 %25, 0, !dbg !4124
  br i1 %26, label %65, label %27, !dbg !4125

27:                                               ; preds = %19
  %28 = getelementptr inbounds nuw %struct.EftEmitGroup, ptr %7, i64 %20, !dbg !4126
  %29 = load ptr addrspace(271), ptr %28, align 4, !dbg !4127
    #dbg_value(ptr addrspace(271) %29, !4108, !DIExpression(), !4128)
  %30 = icmp eq ptr addrspace(271) %29, null, !dbg !4129
  br i1 %30, label %65, label %31, !dbg !4131

31:                                               ; preds = %27
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 1
    #dbg_value(i32 0, !4107, !DIExpression(), !4116)
  %33 = load i8, ptr addrspace(271) %32, align 1, !dbg !4132
  %34 = icmp eq i8 %33, 0, !dbg !4133
  br i1 %34, label %65, label %35, !dbg !4134

35:                                               ; preds = %31, %60
  %36 = phi i32 [ %61, %60 ], [ 0, %31 ]
    #dbg_value(i32 %36, !4107, !DIExpression(), !4116)
  br i1 %8, label %37, label %42, !dbg !4135

37:                                               ; preds = %35
  %38 = load i32, ptr addrspace(271) %6, align 8, !dbg !4137
  %39 = and i32 %38, 1, !dbg !4139
  %40 = and i32 %38, 4, !dbg !4140
  %41 = tail call i32 @EftEmit_GetFlagsFromReq(ptr noundef nonnull %2, ptr noundef %10, i32 noundef %0, i32 noundef %23, i32 noundef %36, i32 noundef %39, i32 noundef %40) #11, !dbg !4141
    #dbg_value(i32 %41, !4113, !DIExpression(), !4142)
  br label %44, !dbg !4143

42:                                               ; preds = %35
  %43 = tail call i32 @EftEmit_GetResetFlags(ptr noundef nonnull %2, ptr noundef %10, i32 noundef %23, i32 noundef %36) #11, !dbg !4144
    #dbg_value(i32 %43, !4113, !DIExpression(), !4142)
  br label %44

44:                                               ; preds = %42, %37
  %45 = phi i32 [ %41, %37 ], [ %43, %42 ], !dbg !4146
    #dbg_value(i32 %45, !4113, !DIExpression(), !4142)
  %46 = load i32, ptr addrspace(271) %6, align 8, !dbg !4147
  %47 = and i32 %46, 128, !dbg !4149
  %48 = icmp eq i32 %47, 0, !dbg !4150
  %49 = select i1 %48, i32 %45, i32 2, !dbg !4151
    #dbg_value(i32 %49, !4113, !DIExpression(), !4142)
  %50 = icmp eq i32 %49, 0, !dbg !4152
  br i1 %50, label %60, label %51, !dbg !4154

51:                                               ; preds = %44
  %52 = load float, ptr addrspace(271) %17, align 4, !dbg !4155
    #dbg_value(ptr %2, !1236, !DIExpression(), !4157)
    #dbg_value(ptr %10, !1237, !DIExpression(), !4157)
    #dbg_value(ptr %12, !1238, !DIExpression(), !4157)
    #dbg_value(ptr %14, !1239, !DIExpression(), !4157)
    #dbg_value(ptr %16, !1240, !DIExpression(), !4157)
    #dbg_value(i64 %20, !1241, !DIExpression(), !4157)
    #dbg_value(i32 %36, !1242, !DIExpression(), !4157)
    #dbg_value(i32 %49, !1243, !DIExpression(), !4157)
    #dbg_value(float %52, !1244, !DIExpression(), !4157)
  %53 = load ptr addrspace(271), ptr %18, align 4, !dbg !4159
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !4160
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 36, !dbg !4161
  %56 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !4161
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 6, !dbg !4162
  %58 = load i8, ptr addrspace(271) %57, align 2, !dbg !4162
  %59 = sext i8 %58 to i32, !dbg !4163
  tail call void @EftEmit_Spawn(ptr noundef nonnull %2, ptr noundef %10, ptr noundef %12, ptr noundef %14, ptr noundef %16, i32 noundef %54, i32 noundef %59, i32 noundef 1, i32 noundef %23, i32 noundef %36, i32 noundef %49, float noundef %52) #12, !dbg !4164
  br label %60, !dbg !4165

60:                                               ; preds = %51, %44
  %61 = add nuw nsw i32 %36, 1, !dbg !4166
    #dbg_value(i32 %61, !4107, !DIExpression(), !4116)
  %62 = load i8, ptr addrspace(271) %32, align 1, !dbg !4132
  %63 = zext i8 %62 to i32, !dbg !4167
  %64 = icmp samesign ult i32 %61, %63, !dbg !4168
  br i1 %64, label %35, label %65, !dbg !4169, !llvm.loop !4170

65:                                               ; preds = %60, %31, %27, %19
  %66 = add nuw nsw i64 %20, 1, !dbg !4173
    #dbg_value(i64 %66, !4106, !DIExpression(), !4116)
  %67 = icmp eq i64 %66, 19, !dbg !4174
  br i1 %67, label %68, label %19, !dbg !4175, !llvm.loop !4176

68:                                               ; preds = %65
  ret void, !dbg !4179
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftFollow_Init(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !4180 {
    #dbg_value(ptr %0, !4182, !DIExpression(), !4188)
    #dbg_value(ptr %1, !4183, !DIExpression(), !4188)
  %3 = tail call ptr @BtlTask_GetParent(ptr noundef %0) #11, !dbg !4189
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !4190
    #dbg_value(ptr addrspace(271) %4, !4184, !DIExpression(), !4188)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4191
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !4192
    #dbg_value(ptr addrspace(271) %6, !4185, !DIExpression(), !4188)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !4193
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !4193
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !4194
    #dbg_value(ptr addrspace(271) %9, !4186, !DIExpression(), !4188)
  %10 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !4195
  %11 = tail call ptr @memset(ptr noundef %10, i32 noundef 0, i32 noundef 1456) #11, !dbg !4196
  %12 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !4197
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 128, !dbg !4198
  store ptr addrspace(271) %12, ptr addrspace(271) %13, align 8, !dbg !4199
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !4200
  %15 = load ptr addrspace(271), ptr %14, align 4, !dbg !4201
    #dbg_value(ptr addrspace(271) %15, !4187, !DIExpression(), !4188)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !4202
  store float 0.000000e+00, ptr addrspace(271) %16, align 4, !dbg !4203
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 48, !dbg !4204
  %18 = load float, ptr addrspace(271) %17, align 4, !dbg !4205
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !4206
  store float %18, ptr addrspace(271) %19, align 8, !dbg !4207
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !4208
  store float %18, ptr addrspace(271) %20, align 4, !dbg !4209
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !4210
  store float %18, ptr addrspace(271) %21, align 8, !dbg !4211
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1440, !dbg !4212
  store ptr addrspace(271) %9, ptr addrspace(271) %22, align 8, !dbg !4213
  %23 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !4214
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 132, !dbg !4215
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !4216
  tail call void @EftEmit_InitState(ptr noundef %23, ptr noundef %25) #11, !dbg !4217
  %26 = load ptr addrspace(271), ptr addrspace(271) %22, align 8, !dbg !4218
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !4220
    #dbg_value(ptr %27, !2767, !DIExpression(), !4221)
  %28 = load ptr addrspace(271), ptr %27, align 4, !dbg !4223
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 33, !dbg !4224
  %30 = load i8, ptr addrspace(271) %29, align 1, !dbg !4224
  %31 = and i8 %30, 4, !dbg !4225
  %32 = icmp eq i8 %31, 0, !dbg !4225
  br i1 %32, label %38, label %33, !dbg !4226

33:                                               ; preds = %2
    #dbg_value(ptr %25, !2843, !DIExpression(), !4227)
  %34 = getelementptr inbounds nuw i8, ptr %25, i64 696, !dbg !4230
  %35 = load float, ptr %34, align 4, !dbg !4231
  store float %35, ptr addrspace(271) %16, align 4, !dbg !4232
  %36 = load i32, ptr addrspace(271) %6, align 8, !dbg !4233
  %37 = or i32 %36, 512, !dbg !4234
  store i32 %37, ptr addrspace(271) %6, align 8, !dbg !4235
  br label %38, !dbg !4236

38:                                               ; preds = %33, %2
  %39 = tail call i32 @EftEmit_GetEndFrames(ptr noundef nonnull %27) #11, !dbg !4237
  %40 = sitofp i32 %39 to float, !dbg !4238
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 28, !dbg !4239
  store float %40, ptr addrspace(271) %41, align 4, !dbg !4240
  %42 = load i32, ptr %1, align 4, !dbg !4241
  %43 = icmp eq i32 %42, 0, !dbg !4242
  br i1 %43, label %50, label %44, !dbg !4243

44:                                               ; preds = %38
  %45 = add i32 %42, -2, !dbg !4244
  %46 = icmp ult i32 %45, 14, !dbg !4245
  br i1 %46, label %47, label %50, !dbg !4246

47:                                               ; preds = %44
  %48 = shl nuw nsw i32 %42, 20, !dbg !4247
  %49 = add nsw i32 %48, -1048576, !dbg !4247
  br label %50, !dbg !4248

50:                                               ; preds = %47, %44, %38
  %51 = phi i32 [ 2048, %38 ], [ %49, %47 ], [ 4096, %44 ], !dbg !4249
  tail call void @BtlTask_SetOwnerTag(ptr noundef nonnull %0, i32 noundef %51) #11, !dbg !4250
  ret void, !dbg !4251
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftFollow_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4252 {
    #dbg_value(ptr %0, !4254, !DIExpression(), !4257)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4258
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !4259
    #dbg_value(ptr addrspace(271) %3, !4255, !DIExpression(), !4257)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 128, !dbg !4260
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 8, !dbg !4261
    #dbg_value(ptr addrspace(271) %5, !4256, !DIExpression(), !4257)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1440, !dbg !4262
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 8, !dbg !4262
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !4263
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 132, !dbg !4264
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !4265
  tail call void @EftEmit_TermState(ptr noundef %8, ptr noundef %10) #11, !dbg !4266
  %11 = load i32, ptr addrspace(271) %5, align 4, !dbg !4267
  tail call void @EftShot_SetHeldFlagA8(i32 noundef %11) #11, !dbg !4268
  ret void, !dbg !4269
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftFollow_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !4270 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !4278
    #dbg_assign(i1 poison, !4273, !DIExpression(), !4278, ptr %2, !DIExpression(), !4279)
    #dbg_value(ptr %0, !4272, !DIExpression(), !4279)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !4280
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4281
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !4282
    #dbg_value(ptr addrspace(271) %4, !4274, !DIExpression(), !4279)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !4283
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 8, !dbg !4284
    #dbg_value(ptr addrspace(271) %6, !4275, !DIExpression(), !4279)
    #dbg_value(i32 0, !4276, !DIExpression(), !4279)
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !4285
  %8 = tail call i32 @BtlScene_IsCharStopped(i32 noundef %7) #11, !dbg !4287
  %9 = icmp eq i32 %8, 0, !dbg !4288
  br i1 %9, label %10, label %157, !dbg !4289

10:                                               ; preds = %1
  %11 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !4290
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 848, !dbg !4291
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !4292
  tail call void @EftEmit_UpdateNodesReq(ptr noundef %11, ptr noundef %13) #12, !dbg !4293
  %14 = load i32, ptr addrspace(271) %4, align 8, !dbg !4294
  %15 = and i32 %14, 64, !dbg !4296
  %16 = icmp eq i32 %15, 0, !dbg !4297
  br i1 %16, label %17, label %31, !dbg !4298

17:                                               ; preds = %10
  %18 = load i32, ptr addrspace(271) %6, align 4, !dbg !4299
  %19 = tail call i32 @EftShot_TestBits(i32 noundef %18, i32 noundef 2) #11, !dbg !4302
  %20 = icmp eq i32 %19, 0, !dbg !4303
  br i1 %20, label %21, label %27, !dbg !4304

21:                                               ; preds = %17
  %22 = load i32, ptr addrspace(271) %6, align 4, !dbg !4305
  %23 = tail call i32 @EftShot_TestBits(i32 noundef %22, i32 noundef 4) #11, !dbg !4306
  %24 = icmp eq i32 %23, 0, !dbg !4307
  br i1 %24, label %25, label %27, !dbg !4308

25:                                               ; preds = %21
  %26 = load i32, ptr addrspace(271) %4, align 8, !dbg !4309
  br label %31, !dbg !4308

27:                                               ; preds = %21, %17
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !4311
  store i8 0, ptr %28, align 1, !dbg !4313
  %29 = load i32, ptr addrspace(271) %4, align 8, !dbg !4314
  %30 = or i32 %29, 64, !dbg !4315
  store i32 %30, ptr addrspace(271) %4, align 8, !dbg !4316
  br label %31, !dbg !4317

31:                                               ; preds = %25, %27, %10
  %32 = phi i32 [ %26, %25 ], [ %30, %27 ], [ %14, %10 ], !dbg !4309
  %33 = and i32 %32, 64, !dbg !4318
  %34 = icmp eq i32 %33, 0, !dbg !4319
  br i1 %34, label %61, label %35, !dbg !4320

35:                                               ; preds = %31
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !4321
  %37 = load i8, ptr %36, align 1, !dbg !4323
  switch i8 %37, label %61 [
    i8 0, label %38
    i8 1, label %53
    i8 3, label %53
    i8 2, label %54
  ], !dbg !4324

38:                                               ; preds = %35
  %39 = load i32, ptr addrspace(271) %6, align 4, !dbg !4325
  %40 = tail call i32 @EftShot_TestBits(i32 noundef %39, i32 noundef 4) #11, !dbg !4328
  %41 = icmp eq i32 %40, 0, !dbg !4329
  br i1 %41, label %61, label %42, !dbg !4330

42:                                               ; preds = %38
  %43 = load i32, ptr addrspace(271) %4, align 8, !dbg !4331
  %44 = or i32 %43, 16, !dbg !4333
  store i32 %44, ptr addrspace(271) %4, align 8, !dbg !4334
  %45 = load i32, ptr addrspace(271) %6, align 4, !dbg !4335
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !4336
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !4337
  tail call void @BtlCharApi_GetNodePos(i32 noundef %45, i32 noundef 3, ptr noundef %47) #11, !dbg !4338
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !4339
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !4340
  tail call void @Vec4_Copy(ptr noundef %49, ptr noundef %47) #11, !dbg !4341
  %50 = load i32, ptr addrspace(271) %6, align 4, !dbg !4342
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !4343
  %52 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !4344
  tail call void @BtlCharApi_GetNodePos(i32 noundef %50, i32 noundef 17, ptr noundef %52) #11, !dbg !4345
  store i8 1, ptr %36, align 1, !dbg !4346
  br label %61, !dbg !4347

53:                                               ; preds = %35, %35
    #dbg_value(i32 1, !4276, !DIExpression(), !4279)
  br label %61, !dbg !4348

54:                                               ; preds = %35
  %55 = load i32, ptr addrspace(271) %6, align 4, !dbg !4349
  %56 = tail call i32 @EftShot_TestBits(i32 noundef %55, i32 noundef 8) #11, !dbg !4351
  %57 = icmp eq i32 %56, 0, !dbg !4352
  br i1 %57, label %61, label %58, !dbg !4353

58:                                               ; preds = %54
  %59 = load i32, ptr addrspace(271) %4, align 8, !dbg !4354
  %60 = or i32 %59, 9, !dbg !4356
  store i32 %60, ptr addrspace(271) %4, align 8, !dbg !4357
  store i8 3, ptr %36, align 1, !dbg !4358
  br label %61, !dbg !4359

61:                                               ; preds = %53, %35, %42, %38, %58, %54, %31
  %62 = phi i1 [ true, %35 ], [ true, %42 ], [ true, %38 ], [ false, %53 ], [ true, %58 ], [ true, %54 ], [ true, %31 ], !dbg !4279
    #dbg_value(i32 poison, !4276, !DIExpression(), !4279)
  %63 = load i32, ptr addrspace(271) %6, align 4, !dbg !4360
  %64 = tail call i32 @EftShot_TestBits(i32 noundef %63, i32 noundef 1024) #11, !dbg !4362
  %65 = icmp eq i32 %64, 0, !dbg !4363
  br i1 %65, label %73, label %66, !dbg !4364

66:                                               ; preds = %61
  %67 = load i32, ptr addrspace(271) %4, align 8, !dbg !4365
  %68 = lshr i32 %67, 1, !dbg !4368
  %69 = and i32 %68, 4, !dbg !4368
  %70 = xor i32 %69, 4, !dbg !4368
  %71 = or i32 %67, %70, !dbg !4368
  %72 = or i32 %71, 1, !dbg !4369
  store i32 %72, ptr addrspace(271) %4, align 8, !dbg !4370
  br label %73, !dbg !4371

73:                                               ; preds = %66, %61
  %74 = load i32, ptr addrspace(271) %6, align 4, !dbg !4372
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !4373
  %76 = addrspacecast ptr addrspace(271) %75 to ptr, !dbg !4374
  tail call void @BtlCharApi_GetNodePos(i32 noundef %74, i32 noundef 46, ptr noundef %76) #11, !dbg !4375
  %77 = load i32, ptr addrspace(271) %6, align 4, !dbg !4376
  call void @BtlCharApi_GetNodePos(i32 noundef %77, i32 noundef 3, ptr noundef nonnull %2) #11, !dbg !4377
  call void @Vec3_Sub(ptr noundef %76, ptr noundef nonnull %2, ptr noundef %76) #11, !dbg !4378
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 60, !dbg !4379
  store float 1.000000e+00, ptr addrspace(271) %78, align 4, !dbg !4380
  call void @Vec3_Normalize(ptr noundef %76, ptr noundef %76) #11, !dbg !4381
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !4382
  %80 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !4383
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !4384
  %82 = addrspacecast ptr addrspace(271) %81 to ptr, !dbg !4385
  call void @Vec4_Copy(ptr noundef %80, ptr noundef %82) #11, !dbg !4386
  %83 = load i32, ptr addrspace(271) %6, align 4, !dbg !4387
  call void @BtlCharApi_GetNodePos(i32 noundef %83, i32 noundef 3, ptr noundef %82) #11, !dbg !4388
  %84 = load i32, ptr addrspace(271) %6, align 4, !dbg !4389
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1440, !dbg !4390
  %86 = load ptr addrspace(271), ptr addrspace(271) %85, align 8, !dbg !4390
  %87 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !4391
  call void @EftFollow_Emit(i32 noundef %84, ptr noundef nonnull %0, ptr noundef %87, i32 noundef 0) #12, !dbg !4392
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 36, !dbg !4393
  %89 = load ptr addrspace(271), ptr addrspace(271) %88, align 4, !dbg !4393
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 60, !dbg !4395
  %91 = load i32, ptr addrspace(271) %90, align 4, !dbg !4395
  %92 = and i32 %91, 512, !dbg !4396
  %93 = icmp eq i32 %92, 0, !dbg !4397
  br i1 %93, label %95, label %94, !dbg !4398

94:                                               ; preds = %73
  call void @EftFollow_UpdateLight(ptr noundef nonnull %0) #12, !dbg !4399
  br label %95, !dbg !4401

95:                                               ; preds = %94, %73
  br i1 %62, label %100, label %96, !dbg !4402

96:                                               ; preds = %95
  %97 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !4404
  %98 = load i8, ptr %97, align 1, !dbg !4406
  %99 = add i8 %98, 1, !dbg !4407
  store i8 %99, ptr %97, align 1, !dbg !4408
  br label %100, !dbg !4409

100:                                              ; preds = %96, %95
  %101 = load i32, ptr addrspace(271) %4, align 8, !dbg !4410
    #dbg_value(i32 %101, !4277, !DIExpression(), !4279)
  %102 = and i32 %101, 1, !dbg !4411
  %103 = icmp eq i32 %102, 0, !dbg !4413
  br i1 %103, label %104, label %107, !dbg !4414

104:                                              ; preds = %100
  %105 = and i32 %101, 2, !dbg !4415
  %106 = icmp eq i32 %105, 0, !dbg !4417
  br i1 %106, label %123, label %113, !dbg !4418

107:                                              ; preds = %100
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 24, !dbg !4419
  %109 = load float, ptr addrspace(271) %108, align 8, !dbg !4421
  %110 = fadd float %109, 1.000000e+00, !dbg !4422
  store float %110, ptr addrspace(271) %108, align 8, !dbg !4423
  %111 = and i32 %101, 2, !dbg !4415
  %112 = icmp eq i32 %111, 0, !dbg !4424
  br i1 %112, label %114, label %113, !dbg !4425

113:                                              ; preds = %107, %104
  call void @BtlTask_SetDead(ptr noundef nonnull %0) #11, !dbg !4426
  br label %157, !dbg !4428

114:                                              ; preds = %107
  %115 = and i32 %101, 4, !dbg !4429
  %116 = icmp eq i32 %115, 0, !dbg !4433
  br i1 %116, label %117, label %121, !dbg !4434

117:                                              ; preds = %114
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 28, !dbg !4435
  %119 = load float, ptr addrspace(271) %118, align 4, !dbg !4435
  %120 = fcmp ult float %110, %119, !dbg !4438
  br i1 %120, label %157, label %121, !dbg !4439

121:                                              ; preds = %117, %114
  %122 = or disjoint i32 %101, 2, !dbg !4440
  store i32 %122, ptr addrspace(271) %4, align 8, !dbg !4441
  br label %157, !dbg !4442

123:                                              ; preds = %104
  %124 = and i32 %101, 16, !dbg !4443
  %125 = icmp eq i32 %124, 0, !dbg !4445
  br i1 %125, label %157, label %126, !dbg !4446

126:                                              ; preds = %123
  %127 = load ptr addrspace(271), ptr addrspace(271) %85, align 8, !dbg !4447
  %128 = addrspacecast ptr addrspace(271) %127 to ptr, !dbg !4449
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 132, !dbg !4450
  %130 = addrspacecast ptr addrspace(271) %129 to ptr, !dbg !4451
  call void @EftEmit_UpdateTrailWidth(ptr noundef %128, ptr noundef %130) #12, !dbg !4452
    #dbg_value(ptr %0, !3933, !DIExpression(), !4453)
  %131 = load ptr addrspace(271), ptr %3, align 4, !dbg !4455
    #dbg_value(ptr addrspace(271) %131, !3934, !DIExpression(), !4453)
  %132 = call ptr @EftHit_GetNew() #11, !dbg !4456
  %133 = addrspacecast ptr %132 to ptr addrspace(271), !dbg !4457
    #dbg_value(ptr addrspace(271) %133, !3956, !DIExpression(), !4453)
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 16, !dbg !4458
  %135 = load float, ptr addrspace(271) %134, align 8, !dbg !4458
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 132, !dbg !4459
  %137 = addrspacecast ptr addrspace(271) %136 to ptr, !dbg !4460
    #dbg_value(ptr %137, !2758, !DIExpression(), !4461)
  %138 = getelementptr inbounds nuw i8, ptr %137, i64 680, !dbg !4463
  %139 = load float, ptr %138, align 4, !dbg !4464
  %140 = fmul float %135, %139, !dbg !4465
    #dbg_value(float %140, !3957, !DIExpression(), !4453)
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 16, !dbg !4466
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 64, !dbg !4467
  %p32fix.20 = addrspacecast ptr addrspace(271) %141 to ptr
  %p32fix.21 = addrspacecast ptr addrspace(271) %142 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(64) %p32fix.20, ptr noundef nonnull align 8 dereferenceable(64) %p32fix.21, i64 64, i1 false), !dbg !4468
  %143 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !4469
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 96, !dbg !4470
  store ptr addrspace(271) %143, ptr addrspace(271) %144, align 8, !dbg !4471
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 128, !dbg !4472
  %146 = load ptr addrspace(271), ptr addrspace(271) %145, align 8, !dbg !4473
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 100, !dbg !4474
  store ptr addrspace(271) %146, ptr addrspace(271) %147, align 4, !dbg !4475
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 80, !dbg !4476
  %149 = load i32, ptr addrspace(271) %148, align 8, !dbg !4477
  %150 = or i32 %149, 64, !dbg !4478
  store i32 %150, ptr addrspace(271) %148, align 8, !dbg !4479
  %151 = call ptr @EftHitArena_AllocSphere() #11, !dbg !4480
    #dbg_value(ptr addrspace(271) poison, !3958, !DIExpression(), !4453)
  %152 = call ptr @EftHitArena_AllocSphere() #11, !dbg !4481
    #dbg_value(ptr addrspace(271) poison, !3959, !DIExpression(), !4453)
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 80, !dbg !4482
  %154 = addrspacecast ptr addrspace(271) %153 to ptr, !dbg !4483
  call void @ColSphere_Set(ptr noundef %151, ptr noundef %154, float noundef %140) #11, !dbg !4484
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 96, !dbg !4485
  %156 = addrspacecast ptr addrspace(271) %155 to ptr, !dbg !4486
  call void @ColSphere_Set(ptr noundef %152, ptr noundef %156, float noundef %140) #11, !dbg !4487
  call void @EftHit_SetShapeSpheres(ptr noundef %132, ptr noundef %151, ptr noundef %152) #11, !dbg !4488
  call void @EftHit_Add(ptr noundef %132) #11, !dbg !4489
  br label %157, !dbg !4490

157:                                              ; preds = %121, %126, %123, %117, %1, %113
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !4491
  ret void, !dbg !4492
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftFollow_PostUpdate(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4493 {
    #dbg_value(ptr %0, !4495, !DIExpression(), !4499)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4500
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !4501
    #dbg_value(ptr addrspace(271) %3, !4496, !DIExpression(), !4499)
    #dbg_value(ptr addrspace(271) %3, !4497, !DIExpression(DW_OP_plus_uconst, 132, DW_OP_stack_value), !4499)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 128, !dbg !4502
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 8, !dbg !4502
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !4504
  %7 = tail call i32 @BtlScene_IsCharStopped(i32 noundef %6) #11, !dbg !4505
  %8 = icmp eq i32 %7, 0, !dbg !4506
  br i1 %8, label %9, label %79, !dbg !4507

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 132, !dbg !4508
    #dbg_value(ptr addrspace(271) %10, !4497, !DIExpression(), !4499)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1440, !dbg !4509
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 8, !dbg !4509
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !4511
  %14 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !4512
  %15 = tail call i32 @EftEmit_UpdateAlive(ptr noundef %13, ptr noundef %14) #12, !dbg !4513
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4514
  %17 = load i32, ptr %16, align 4, !dbg !4514
  %18 = and i32 %17, 1, !dbg !4516
  %19 = icmp eq i32 %18, 0, !dbg !4517
  br i1 %19, label %73, label %20, !dbg !4518

20:                                               ; preds = %9
  %21 = load ptr addrspace(271), ptr addrspace(271) %11, align 8, !dbg !4519
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !4521
    #dbg_value(ptr %22, !1847, !DIExpression(), !4522)
    #dbg_value(ptr %14, !1848, !DIExpression(), !4522)
  %23 = load ptr addrspace(271), ptr %22, align 4, !dbg !4524
    #dbg_value(ptr addrspace(271) %23, !1851, !DIExpression(), !4522)
    #dbg_value(i32 0, !1849, !DIExpression(), !4522)
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 12
  %25 = getelementptr inbounds nuw i8, ptr %14, i64 320
  %26 = getelementptr inbounds nuw i8, ptr %22, i64 8
  br label %27, !dbg !4525

27:                                               ; preds = %70, %20
  %28 = phi i64 [ 0, %20 ], [ %71, %70 ]
    #dbg_value(i64 %28, !1849, !DIExpression(), !4522)
  %29 = load i32, ptr addrspace(271) %23, align 4, !dbg !4526
  %30 = trunc nuw nsw i64 %28 to i32, !dbg !4527
  %31 = shl nuw nsw i32 1, %30, !dbg !4527
  %32 = and i32 %31, %29, !dbg !4528
  %33 = icmp eq i32 %32, 0, !dbg !4529
  br i1 %33, label %70, label %34, !dbg !4530

34:                                               ; preds = %27
  %35 = getelementptr inbounds nuw %struct.EftEmitGroup, ptr %24, i64 %28, !dbg !4531
  %36 = addrspacecast ptr %35 to ptr addrspace(271), !dbg !4532
    #dbg_value(ptr addrspace(271) %36, !1852, !DIExpression(), !4533)
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !4534
    #dbg_value(ptr addrspace(271) %37, !1857, !DIExpression(), !4533)
  %38 = icmp eq ptr addrspace(271) %37, null, !dbg !4535
  br i1 %38, label %70, label %39, !dbg !4536

39:                                               ; preds = %34
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 1
    #dbg_value(i32 0, !1850, !DIExpression(), !4522)
  %41 = load i8, ptr addrspace(271) %40, align 1, !dbg !4537
  %42 = icmp eq i8 %41, 0, !dbg !4538
  br i1 %42, label %70, label %43, !dbg !4539

43:                                               ; preds = %39
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 8
  br label %45, !dbg !4539

45:                                               ; preds = %65, %43
  %46 = phi i8 [ %41, %43 ], [ %66, %65 ]
  %47 = phi i32 [ 0, %43 ], [ %67, %65 ]
    #dbg_value(i32 %47, !1850, !DIExpression(), !4522)
  %48 = load i8, ptr addrspace(271) %44, align 4, !dbg !4540
  %49 = zext i8 %48 to i32, !dbg !4541
  %50 = add nuw nsw i32 %47, %49, !dbg !4542
    #dbg_value(i32 %50, !1858, !DIExpression(), !4543)
  %51 = zext nneg i32 %50 to i64, !dbg !4544
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !1861, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 64, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !4543)
  %52 = getelementptr inbounds nuw i8, ptr %25, i64 %51, !dbg !4545
  %53 = load i8, ptr %52, align 1, !dbg !4545
    #dbg_value(i8 %53, !1862, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 4, DW_OP_and, DW_OP_stack_value), !4546)
  %54 = and i8 %53, 6, !dbg !4547
  %55 = icmp eq i8 %54, 0, !dbg !4547
  br i1 %55, label %56, label %65, !dbg !4547

56:                                               ; preds = %45
  %57 = load ptr addrspace(271), ptr %26, align 4, !dbg !4548
    #dbg_value(!DIArgList(ptr addrspace(271) %57, i32 %50), !1861, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 64, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !4543)
  %58 = getelementptr inbounds nuw %struct.EftEmitDef, ptr addrspace(271) %57, i32 %50, !dbg !4549
    #dbg_value(ptr addrspace(271) %58, !1861, !DIExpression(), !4543)
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 8, !dbg !4550
  %60 = load i8, ptr addrspace(271) %59, align 4, !dbg !4550
  %61 = icmp eq i8 %60, 6, !dbg !4551
  br i1 %61, label %62, label %65, !dbg !4552

62:                                               ; preds = %56
  %63 = or i8 %53, 64, !dbg !4553
  store i8 %63, ptr %52, align 1, !dbg !4554
  %64 = load i8, ptr addrspace(271) %40, align 1, !dbg !4537
  br label %65, !dbg !4555

65:                                               ; preds = %62, %56, %45
  %66 = phi i8 [ %46, %56 ], [ %64, %62 ], [ %46, %45 ], !dbg !4537
  %67 = add nuw nsw i32 %47, 1, !dbg !4556
    #dbg_value(i32 %67, !1850, !DIExpression(), !4522)
  %68 = zext i8 %66 to i32, !dbg !4557
  %69 = icmp samesign ult i32 %67, %68, !dbg !4558
  br i1 %69, label %45, label %70, !dbg !4559, !llvm.loop !4560

70:                                               ; preds = %65, %39, %34, %27
  %71 = add nuw nsw i64 %28, 1, !dbg !4563
    #dbg_value(i64 %71, !1849, !DIExpression(), !4522)
  %72 = icmp eq i64 %71, 19, !dbg !4564
  br i1 %72, label %76, label %27, !dbg !4565, !llvm.loop !4566

73:                                               ; preds = %9
  %74 = and i32 %17, 2, !dbg !4569
  %75 = icmp eq i32 %74, 0, !dbg !4571
  br i1 %75, label %79, label %76, !dbg !4572

76:                                               ; preds = %70, %73
  %77 = load i32, ptr addrspace(271) %3, align 8, !dbg !4573
  %78 = and i32 %77, -17, !dbg !4573
  store i32 %78, ptr addrspace(271) %3, align 8, !dbg !4573
  br label %79, !dbg !4574

79:                                               ; preds = %76, %73, %1
  ret void, !dbg !4574
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { nounwind }
attributes #11 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #12 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!205, !206, !207, !208, !209, !210, !211}
!llvm.ident = !{!212}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/port/build/gen/src/src/battle/eft_i.c", directory: "/src")
!2 = !{!3, !13, !31, !50}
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
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftIVecU", file: !15, line: 112, baseType: !16)
!15 = !DIFile(filename: "port/build/gen/src/src/battle/eft_i.c", directory: "/src")
!16 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "EftIVecU", file: !15, line: 107, size: 128, align: 128, elements: !17)
!17 = !{!18, !27}
!18 = !DIDerivedType(tag: DW_TAG_member, scope: !16, file: !15, line: 108, baseType: !19, size: 128)
!19 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !16, file: !15, line: 108, size: 128, elements: !20)
!20 = !{!21, !24, !25, !26}
!21 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !19, file: !15, line: 109, baseType: !22, size: 32)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !23, line: 21, baseType: !9)
!23 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!24 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !19, file: !15, line: 109, baseType: !22, size: 32, offset: 32)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !19, file: !15, line: 109, baseType: !22, size: 32, offset: 64)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !19, file: !15, line: 109, baseType: !22, size: 32, offset: 96)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !16, file: !15, line: 111, baseType: !28, size: 128)
!28 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 128, elements: !29)
!29 = !{!30}
!30 = !DISubrange(count: 4)
!31 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 32)
!32 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSetWork", file: !33, line: 247, baseType: !34)
!33 = !DIFile(filename: "include/battle/eft_i.h", directory: "/src")
!34 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSetWork", file: !33, line: 244, size: 6432, elements: !35)
!35 = !{!36, !39}
!36 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !34, file: !33, line: 245, baseType: !37, size: 32)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !23, line: 17, baseType: !38)
!38 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !34, file: !33, line: 246, baseType: !40, size: 6400, offset: 32)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftEmitSet", file: !33, line: 174, baseType: !41)
!41 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftEmitSet", file: !33, line: 159, size: 6400, elements: !42)
!42 = !{!43, !71, !72, !107, !145, !146, !148, !149, !153}
!43 = !DIDerivedType(tag: DW_TAG_member, name: "hdr", scope: !41, file: !33, line: 160, baseType: !44, size: 32)
!44 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !45, size: 32)
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftEmitHdr", file: !33, line: 152, baseType: !46)
!46 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftEmitHdr", file: !33, line: 135, size: 512, elements: !47)
!47 = !{!48, !51, !52, !53, !54, !55, !56, !57, !58, !61, !62, !66, !67, !68, !69, !70}
!48 = !DIDerivedType(tag: DW_TAG_member, name: "mask", scope: !46, file: !33, line: 136, baseType: !49, size: 32)
!49 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !23, line: 18, baseType: !50)
!50 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !46, file: !33, line: 137, baseType: !37, size: 32, offset: 32)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "width0", scope: !46, file: !33, line: 138, baseType: !22, size: 32, offset: 64)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "width1", scope: !46, file: !33, line: 139, baseType: !22, size: 32, offset: 96)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "width2", scope: !46, file: !33, line: 140, baseType: !22, size: 32, offset: 128)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "widthTime", scope: !46, file: !33, line: 141, baseType: !22, size: 32, offset: 160)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "widthSplit", scope: !46, file: !33, line: 142, baseType: !22, size: 32, offset: 192)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "widthStep", scope: !46, file: !33, line: 143, baseType: !22, size: 32, offset: 224)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !46, file: !33, line: 144, baseType: !59, size: 8, offset: 256)
!59 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !23, line: 14, baseType: !60)
!60 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !46, file: !33, line: 145, baseType: !59, size: 8, offset: 264)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "unk22", scope: !46, file: !33, line: 146, baseType: !63, size: 80, offset: 272)
!63 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 80, elements: !64)
!64 = !{!65}
!65 = !DISubrange(count: 10)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "b0", scope: !46, file: !33, line: 147, baseType: !22, size: 32, offset: 352)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "b1", scope: !46, file: !33, line: 148, baseType: !22, size: 32, offset: 384)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "b2", scope: !46, file: !33, line: 149, baseType: !22, size: 32, offset: 416)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "bTime", scope: !46, file: !33, line: 150, baseType: !22, size: 32, offset: 448)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "bSplit", scope: !46, file: !33, line: 151, baseType: !22, size: 32, offset: 480)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !41, file: !33, line: 161, baseType: !37, size: 32, offset: 32)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "defs", scope: !41, file: !33, line: 162, baseType: !73, size: 32, offset: 64)
!73 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !74, size: 32)
!74 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftEmitDef", file: !33, line: 83, baseType: !75)
!75 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftEmitDef", file: !33, line: 53, size: 512, elements: !76)
!76 = !{!77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103}
!77 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !75, file: !33, line: 54, baseType: !59, size: 8)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !75, file: !33, line: 56, baseType: !59, size: 8, offset: 8)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !75, file: !33, line: 57, baseType: !59, size: 8, offset: 16)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "unk3", scope: !75, file: !33, line: 58, baseType: !59, size: 8, offset: 24)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !75, file: !33, line: 59, baseType: !59, size: 8, offset: 32)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "unk5", scope: !75, file: !33, line: 60, baseType: !59, size: 8, offset: 40)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "unk6", scope: !75, file: !33, line: 61, baseType: !59, size: 8, offset: 48)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "unk7", scope: !75, file: !33, line: 62, baseType: !59, size: 8, offset: 56)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !75, file: !33, line: 63, baseType: !59, size: 8, offset: 64)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "unk9", scope: !75, file: !33, line: 64, baseType: !59, size: 8, offset: 72)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !75, file: !33, line: 65, baseType: !59, size: 8, offset: 80)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "dirMode", scope: !75, file: !33, line: 66, baseType: !59, size: 8, offset: 88)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "spread", scope: !75, file: !33, line: 67, baseType: !22, size: 32, offset: 96)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !75, file: !33, line: 68, baseType: !22, size: 32, offset: 128)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "offset2", scope: !75, file: !33, line: 69, baseType: !22, size: 32, offset: 160)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "rate", scope: !75, file: !33, line: 70, baseType: !22, size: 32, offset: 192)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "scale0", scope: !75, file: !33, line: 71, baseType: !22, size: 32, offset: 224)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "scale1", scope: !75, file: !33, line: 72, baseType: !22, size: 32, offset: 256)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "scale2", scope: !75, file: !33, line: 73, baseType: !22, size: 32, offset: 288)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "scaleTime", scope: !75, file: !33, line: 74, baseType: !22, size: 32, offset: 320)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "scaleSplit", scope: !75, file: !33, line: 75, baseType: !22, size: 32, offset: 352)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "scaleStep", scope: !75, file: !33, line: 76, baseType: !22, size: 32, offset: 384)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "flags2", scope: !75, file: !33, line: 77, baseType: !59, size: 8, offset: 416)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "cond", scope: !75, file: !33, line: 79, baseType: !59, size: 8, offset: 424)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "altNode", scope: !75, file: !33, line: 80, baseType: !59, size: 8, offset: 432)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "scaleMode", scope: !75, file: !33, line: 81, baseType: !59, size: 8, offset: 440)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !75, file: !33, line: 82, baseType: !104, size: 64, offset: 448)
!104 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 64, elements: !105)
!105 = !{!106}
!106 = !DISubrange(count: 8)
!107 = !DIDerivedType(tag: DW_TAG_member, scope: !41, file: !33, line: 163, baseType: !108, size: 6016, offset: 96)
!108 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !41, file: !33, line: 163, size: 6016, elements: !109)
!109 = !{!110, !136}
!110 = !DIDerivedType(tag: DW_TAG_member, name: "grp", scope: !108, file: !33, line: 164, baseType: !111, size: 2432)
!111 = !DICompositeType(tag: DW_TAG_array_type, baseType: !112, size: 2432, elements: !134)
!112 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftEmitGroup", file: !33, line: 98, baseType: !113)
!113 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftEmitGroup", file: !33, line: 90, size: 128, elements: !114)
!114 = !{!115, !122, !123, !124, !125, !129, !130}
!115 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !113, file: !33, line: 91, baseType: !116, size: 32)
!116 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !117, size: 32)
!117 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftEmitGroupDef", file: !33, line: 88, baseType: !118)
!118 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftEmitGroupDef", file: !33, line: 85, size: 16, elements: !119)
!119 = !{!120, !121}
!120 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !118, file: !33, line: 86, baseType: !59, size: 8)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !118, file: !33, line: 87, baseType: !59, size: 8, offset: 8)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !113, file: !33, line: 92, baseType: !37, size: 32, offset: 32)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "first", scope: !113, file: !33, line: 93, baseType: !59, size: 8, offset: 64)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "resFirst", scope: !113, file: !33, line: 94, baseType: !59, size: 8, offset: 72)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "unkA", scope: !113, file: !33, line: 95, baseType: !126, size: 16, offset: 80)
!126 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 16, elements: !127)
!127 = !{!128}
!128 = !DISubrange(count: 2)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "texBase", scope: !113, file: !33, line: 96, baseType: !59, size: 8, offset: 96)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "unkD", scope: !113, file: !33, line: 97, baseType: !131, size: 24, offset: 104)
!131 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 24, elements: !132)
!132 = !{!133}
!133 = !DISubrange(count: 3)
!134 = !{!135}
!135 = !DISubrange(count: 19)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "pair", scope: !108, file: !33, line: 165, baseType: !137, size: 6016)
!137 = !DICompositeType(tag: DW_TAG_array_type, baseType: !138, size: 6016, elements: !143)
!138 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftEmitRes", file: !33, line: 157, baseType: !139)
!139 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftEmitRes", file: !33, line: 154, size: 64, elements: !140)
!140 = !{!141, !142}
!141 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !139, file: !33, line: 155, baseType: !37, size: 32)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !139, file: !33, line: 156, baseType: !37, size: 32, offset: 32)
!143 = !{!144}
!144 = !DISubrange(count: 94)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "unk2FC", scope: !41, file: !33, line: 169, baseType: !37, size: 32, offset: 6112)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "tex33", scope: !41, file: !33, line: 170, baseType: !147, size: 32, offset: 6144)
!147 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !59, size: 32)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "tex17", scope: !41, file: !33, line: 171, baseType: !147, size: 32, offset: 6176)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "unk308", scope: !41, file: !33, line: 172, baseType: !150, size: 160, offset: 6208)
!150 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 160, elements: !151)
!151 = !{!152}
!152 = !DISubrange(count: 20)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !41, file: !33, line: 173, baseType: !154, size: 32, offset: 6368)
!154 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !155, size: 32)
!155 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOwner", file: !33, line: 132, baseType: !156)
!156 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOwner", file: !33, line: 126, size: 320, elements: !157)
!157 = !{!158, !159, !163, !165, !166}
!158 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !156, file: !33, line: 127, baseType: !37, size: 32)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !156, file: !33, line: 128, baseType: !160, size: 192, offset: 32)
!160 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 192, elements: !161)
!161 = !{!162}
!162 = !DISubrange(count: 24)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !156, file: !33, line: 129, baseType: !164, size: 32, offset: 224)
!164 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 32)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !156, file: !33, line: 130, baseType: !37, size: 32, offset: 256)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "param", scope: !156, file: !33, line: 131, baseType: !167, size: 32, offset: 288)
!167 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !168, size: 32)
!168 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOwnerParam", file: !33, line: 123, baseType: !169)
!169 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOwnerParam", file: !33, line: 101, size: 704, elements: !170)
!170 = !{!171, !173, !176, !177, !178, !179, !180, !184, !188, !192, !193, !194, !195, !196, !197, !200, !201, !202, !203, !204}
!171 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !169, file: !33, line: 102, baseType: !172, size: 32)
!172 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 32, elements: !29)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !169, file: !33, line: 103, baseType: !174, size: 8, offset: 32)
!174 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !23, line: 13, baseType: !175)
!175 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "unk5", scope: !169, file: !33, line: 104, baseType: !59, size: 8, offset: 40)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !169, file: !33, line: 105, baseType: !174, size: 8, offset: 48)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "unk7", scope: !169, file: !33, line: 106, baseType: !59, size: 8, offset: 56)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "hitShape", scope: !169, file: !33, line: 107, baseType: !174, size: 8, offset: 64)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "unk9", scope: !169, file: !33, line: 108, baseType: !181, size: 40, offset: 72)
!181 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 40, elements: !182)
!182 = !{!183}
!183 = !DISubrange(count: 5)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !169, file: !33, line: 109, baseType: !185, size: 48, offset: 112)
!185 = !DICompositeType(tag: DW_TAG_array_type, baseType: !174, size: 48, elements: !186)
!186 = !{!187}
!187 = !DISubrange(count: 6)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !169, file: !33, line: 110, baseType: !189, size: 224, offset: 160)
!189 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 224, elements: !190)
!190 = !{!191}
!191 = !DISubrange(count: 28)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !169, file: !33, line: 111, baseType: !22, size: 32, offset: 384)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !169, file: !33, line: 112, baseType: !22, size: 32, offset: 416)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !169, file: !33, line: 113, baseType: !172, size: 32, offset: 448)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !169, file: !33, line: 114, baseType: !37, size: 32, offset: 480)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !169, file: !33, line: 116, baseType: !126, size: 16, offset: 512)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "markEffect", scope: !169, file: !33, line: 117, baseType: !198, size: 16, offset: 528)
!198 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !23, line: 15, baseType: !199)
!199 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !169, file: !33, line: 118, baseType: !172, size: 32, offset: 544)
!201 = !DIDerivedType(tag: DW_TAG_member, name: "lightOnBit", scope: !169, file: !33, line: 119, baseType: !198, size: 16, offset: 576)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "lightOffBit", scope: !169, file: !33, line: 120, baseType: !198, size: 16, offset: 592)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "unk4C", scope: !169, file: !33, line: 121, baseType: !104, size: 64, offset: 608)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "markSize", scope: !169, file: !33, line: 122, baseType: !22, size: 32, offset: 672)
!205 = !{i32 7, !"Dwarf Version", i32 4}
!206 = !{i32 2, !"Debug Info Version", i32 3}
!207 = !{i32 1, !"wchar_size", i32 2}
!208 = !{i32 8, !"PIC Level", i32 2}
!209 = !{i32 7, !"uwtable", i32 2}
!210 = !{i32 1, !"MaxTLSAlign", i32 65536}
!211 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!212 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!213 = distinct !DISubprogram(name: "EftEmit_SpawnType9", scope: !15, file: !15, line: 331, type: !214, scopeLine: 332, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !227, keyInstructions: true)
!214 = !DISubroutineType(types: !215)
!215 = !{null, !216, !217, !37, !37, !37, !37, !22, !22, !22, !226, !226}
!216 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 64)
!217 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !218, size: 64)
!218 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftEmitHandles", file: !33, line: 181, baseType: !219)
!219 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftEmitHandles", file: !33, line: 179, size: 1280, elements: !220)
!220 = !{!221}
!221 = !DIDerivedType(tag: DW_TAG_member, name: "h", scope: !219, file: !33, line: 180, baseType: !222, size: 1280)
!222 = !DICompositeType(tag: DW_TAG_array_type, baseType: !223, size: 1280, elements: !224)
!223 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!224 = !{!225}
!225 = !DISubrange(count: 40)
!226 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!227 = !{!228, !229, !230, !231, !232, !233, !234, !235, !236, !237, !238, !239, !240, !242, !243, !244, !249, !250, !251}
!228 = !DILocalVariable(name: "set", arg: 1, scope: !213, file: !15, line: 331, type: !216)
!229 = !DILocalVariable(name: "handles", arg: 2, scope: !213, file: !15, line: 331, type: !217)
!230 = !DILocalVariable(name: "flags", arg: 3, scope: !213, file: !15, line: 331, type: !37)
!231 = !DILocalVariable(name: "arg3", arg: 4, scope: !213, file: !15, line: 331, type: !37)
!232 = !DILocalVariable(name: "objId", arg: 5, scope: !213, file: !15, line: 331, type: !37)
!233 = !DILocalVariable(name: "idx", arg: 6, scope: !213, file: !15, line: 331, type: !37)
!234 = !DILocalVariable(name: "size", arg: 7, scope: !213, file: !15, line: 331, type: !22)
!235 = !DILocalVariable(name: "scale", arg: 8, scope: !213, file: !15, line: 332, type: !22)
!236 = !DILocalVariable(name: "rate", arg: 9, scope: !213, file: !15, line: 332, type: !22)
!237 = !DILocalVariable(name: "pos", arg: 10, scope: !213, file: !15, line: 332, type: !226)
!238 = !DILocalVariable(name: "dir", arg: 11, scope: !213, file: !15, line: 332, type: !226)
!239 = !DILocalVariable(name: "p", scope: !213, file: !15, line: 333, type: !4)
!240 = !DILocalVariable(name: "grp", scope: !213, file: !15, line: 334, type: !241)
!241 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !112, size: 32)
!242 = !DILocalVariable(name: "n", scope: !213, file: !15, line: 335, type: !37)
!243 = !DILocalVariable(name: "def", scope: !213, file: !15, line: 336, type: !73)
!244 = !DILocalVariable(name: "tex", scope: !245, file: !15, line: 342, type: !223)
!245 = distinct !DILexicalBlock(scope: !246, file: !15, line: 341, column: 35)
!246 = distinct !DILexicalBlock(scope: !247, file: !15, line: 341, column: 13)
!247 = distinct !DILexicalBlock(scope: !248, file: !15, line: 340, column: 24)
!248 = distinct !DILexicalBlock(scope: !213, file: !15, line: 340, column: 9)
!249 = !DILocalVariable(name: "res0", scope: !245, file: !15, line: 343, type: !37)
!250 = !DILocalVariable(name: "res1", scope: !245, file: !15, line: 344, type: !37)
!251 = !DILocalVariable(name: "arg", scope: !245, file: !15, line: 345, type: !252)
!252 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftArg9", file: !15, line: 148, baseType: !253)
!253 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftArg9", file: !15, line: 140, size: 512, elements: !254)
!254 = !{!255, !256, !257, !258, !259, !260, !261}
!255 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !253, file: !15, line: 141, baseType: !138, size: 64)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !253, file: !15, line: 142, baseType: !223, size: 32, offset: 64)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !253, file: !15, line: 143, baseType: !4, size: 128, align: 128, offset: 128)
!258 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !253, file: !15, line: 144, baseType: !4, size: 128, align: 128, offset: 256)
!259 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !253, file: !15, line: 145, baseType: !22, size: 32, offset: 384)
!260 = !DIDerivedType(tag: DW_TAG_member, name: "rate", scope: !253, file: !15, line: 146, baseType: !22, size: 32, offset: 416)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !253, file: !15, line: 147, baseType: !37, size: 32, offset: 448)
!262 = distinct !DIAssignID()
!263 = !DILocation(line: 0, scope: !213)
!264 = distinct !DIAssignID()
!265 = !DILocation(line: 0, scope: !245)
!266 = !DILocation(line: 333, column: 5, scope: !213)
!267 = !DILocation(line: 334, column: 42, scope: !213, atomGroup: 1, atomRank: 3)
!268 = !DILocation(line: 334, column: 41, scope: !213, atomGroup: 1, atomRank: 2)
!269 = !DILocation(line: 335, column: 18, scope: !213)
!270 = !DILocation(line: 335, column: 13, scope: !213)
!271 = !DILocation(line: 335, column: 24, scope: !213, atomGroup: 2, atomRank: 2)
!272 = !DILocation(line: 336, column: 45, scope: !213)
!273 = !DILocation(line: 336, column: 40, scope: !213)
!274 = !DILocation(line: 336, column: 40, scope: !213, atomGroup: 3, atomRank: 2)
!275 = !DILocation(line: 338, column: 38, scope: !213)
!276 = !DILocation(line: 338, column: 45, scope: !213)
!277 = !DILocation(line: 338, column: 5, scope: !213)
!278 = !DILocation(line: 339, column: 7, scope: !213)
!279 = !DILocation(line: 339, column: 9, scope: !213, atomGroup: 4, atomRank: 1)
!280 = distinct !DIAssignID()
!281 = !DILocation(line: 340, column: 15, scope: !248)
!282 = !DILocation(line: 340, column: 15, scope: !248, atomGroup: 5, atomRank: 2)
!283 = !DILocation(line: 340, column: 15, scope: !248, atomGroup: 5, atomRank: 1)
!284 = !DILocation(line: 341, column: 14, scope: !246)
!285 = !DILocation(line: 341, column: 29, scope: !246, atomGroup: 6, atomRank: 2)
!286 = !DILocation(line: 341, column: 29, scope: !246, atomGroup: 6, atomRank: 1)
!287 = !DILocation(line: 342, column: 46, scope: !245)
!288 = !DILocation(line: 342, column: 60, scope: !245)
!289 = !DILocation(line: 342, column: 55, scope: !245)
!290 = !DILocation(line: 342, column: 75, scope: !245)
!291 = !DILocation(line: 342, column: 70, scope: !245)
!292 = !DILocation(line: 342, column: 68, scope: !245)
!293 = !DILocation(line: 342, column: 80, scope: !245)
!294 = !DILocation(line: 342, column: 52, scope: !245, atomGroup: 7, atomRank: 2)
!295 = !DILocation(line: 343, column: 43, scope: !245)
!296 = !DILocation(line: 343, column: 38, scope: !245)
!297 = !DILocation(line: 343, column: 52, scope: !245)
!298 = !DILocation(line: 343, column: 25, scope: !245)
!299 = !DILocation(line: 343, column: 66, scope: !245, atomGroup: 8, atomRank: 2)
!300 = !DILocation(line: 344, column: 66, scope: !245)
!301 = !DILocation(line: 344, column: 66, scope: !245, atomGroup: 9, atomRank: 2)
!302 = !DILocation(line: 345, column: 13, scope: !245)
!303 = !DILocation(line: 345, column: 29, scope: !245, atomGroup: 10, atomRank: 1)
!304 = distinct !DIAssignID()
!305 = !DILocation(line: 345, column: 29, scope: !245)
!306 = distinct !DIAssignID()
!307 = !DILocation(line: 345, column: 27, scope: !245)
!308 = !DILocation(line: 345, column: 27, scope: !245, atomGroup: 10, atomRank: 1)
!309 = distinct !DIAssignID()
!310 = distinct !DIAssignID()
!311 = !DILocation(line: 345, column: 50, scope: !245, atomGroup: 10, atomRank: 1)
!312 = distinct !DIAssignID()
!313 = !DILocation(line: 345, column: 50, scope: !245)
!314 = distinct !DIAssignID()
!315 = distinct !DIAssignID()
!316 = distinct !DIAssignID()
!317 = !DILocation(line: 345, column: 86, scope: !245, atomGroup: 10, atomRank: 1)
!318 = distinct !DIAssignID()
!319 = !DILocation(line: 345, column: 86, scope: !245)
!320 = distinct !DIAssignID()
!321 = distinct !DIAssignID()
!322 = distinct !DIAssignID()
!323 = distinct !DIAssignID()
!324 = distinct !DIAssignID()
!325 = distinct !DIAssignID()
!326 = distinct !DIAssignID()
!327 = !DILocation(line: 347, column: 13, scope: !245)
!328 = !DILocation(line: 348, column: 22, scope: !329)
!329 = distinct !DILexicalBlock(scope: !245, file: !15, line: 348, column: 17)
!330 = !DILocation(line: 348, column: 28, scope: !329)
!331 = !DILocation(line: 348, column: 28, scope: !329, atomGroup: 11, atomRank: 2)
!332 = !DILocation(line: 0, scope: !329)
!333 = !DILocation(line: 353, column: 31, scope: !245, atomGroup: 12, atomRank: 3)
!334 = !DILocation(line: 353, column: 31, scope: !245, atomGroup: 12, atomRank: 2)
!335 = !DILocation(line: 353, column: 29, scope: !245, atomGroup: 12, atomRank: 1)
!336 = !DILocation(line: 354, column: 52, scope: !245)
!337 = !DILocation(line: 354, column: 47, scope: !245)
!338 = !DILocation(line: 354, column: 13, scope: !245)
!339 = !DILocation(line: 355, column: 35, scope: !245)
!340 = !DILocation(line: 355, column: 34, scope: !245)
!341 = !DILocation(line: 355, column: 56, scope: !245)
!342 = !DILocation(line: 355, column: 51, scope: !245)
!343 = !DILocation(line: 355, column: 13, scope: !245)
!344 = !DILocation(line: 356, column: 30, scope: !245)
!345 = !DILocation(line: 356, column: 29, scope: !245)
!346 = !DILocation(line: 356, column: 51, scope: !245)
!347 = !DILocation(line: 356, column: 46, scope: !245)
!348 = !DILocation(line: 356, column: 13, scope: !245)
!349 = !DILocation(line: 357, column: 33, scope: !245)
!350 = !DILocation(line: 357, column: 32, scope: !245)
!351 = !DILocation(line: 357, column: 49, scope: !245)
!352 = !DILocation(line: 357, column: 59, scope: !245)
!353 = !DILocation(line: 357, column: 54, scope: !245)
!354 = !DILocation(line: 357, column: 13, scope: !245)
!355 = !DILocation(line: 358, column: 22, scope: !356)
!356 = distinct !DILexicalBlock(scope: !245, file: !15, line: 358, column: 17)
!357 = !DILocation(line: 358, column: 28, scope: !356)
!358 = !DILocation(line: 358, column: 28, scope: !356, atomGroup: 13, atomRank: 2)
!359 = !DILocation(line: 358, column: 28, scope: !356, atomGroup: 13, atomRank: 1)
!360 = !DILocation(line: 359, column: 38, scope: !361)
!361 = distinct !DILexicalBlock(scope: !356, file: !15, line: 358, column: 36)
!362 = !DILocation(line: 359, column: 37, scope: !361)
!363 = !DILocation(line: 359, column: 17, scope: !361)
!364 = !DILocation(line: 360, column: 13, scope: !361)
!365 = !DILocation(line: 361, column: 22, scope: !366)
!366 = distinct !DILexicalBlock(scope: !245, file: !15, line: 361, column: 17)
!367 = !DILocation(line: 361, column: 29, scope: !366)
!368 = !DILocation(line: 361, column: 29, scope: !366, atomGroup: 14, atomRank: 2)
!369 = !DILocation(line: 361, column: 29, scope: !366, atomGroup: 14, atomRank: 1)
!370 = !DILocation(line: 362, column: 39, scope: !371)
!371 = distinct !DILexicalBlock(scope: !366, file: !15, line: 361, column: 34)
!372 = !DILocation(line: 362, column: 38, scope: !371)
!373 = !DILocation(line: 362, column: 17, scope: !371)
!374 = !DILocation(line: 363, column: 13, scope: !371)
!375 = !DILocation(line: 364, column: 29, scope: !245)
!376 = !DILocation(line: 364, column: 28, scope: !245)
!377 = !DILocation(line: 364, column: 13, scope: !245)
!378 = !DILocation(line: 365, column: 30, scope: !245)
!379 = !DILocation(line: 365, column: 29, scope: !245)
!380 = !DILocation(line: 365, column: 13, scope: !245)
!381 = !DILocation(line: 366, column: 9, scope: !246)
!382 = !DILocation(line: 366, column: 9, scope: !245)
!383 = !DILocation(line: 368, column: 10, scope: !384)
!384 = distinct !DILexicalBlock(scope: !213, file: !15, line: 368, column: 9)
!385 = !DILocation(line: 368, column: 25, scope: !384, atomGroup: 15, atomRank: 2)
!386 = !DILocation(line: 368, column: 25, scope: !384, atomGroup: 15, atomRank: 1)
!387 = !DILocation(line: 369, column: 19, scope: !388)
!388 = distinct !DILexicalBlock(scope: !389, file: !15, line: 369, column: 13)
!389 = distinct !DILexicalBlock(scope: !384, file: !15, line: 368, column: 31)
!390 = !DILocation(line: 369, column: 19, scope: !388, atomGroup: 16, atomRank: 2)
!391 = !DILocation(line: 369, column: 19, scope: !388, atomGroup: 16, atomRank: 1)
!392 = !DILocation(line: 370, column: 23, scope: !393)
!393 = distinct !DILexicalBlock(scope: !394, file: !15, line: 370, column: 17)
!394 = distinct !DILexicalBlock(scope: !388, file: !15, line: 369, column: 28)
!395 = !DILocation(line: 370, column: 23, scope: !393, atomGroup: 17, atomRank: 2)
!396 = !DILocation(line: 0, scope: !393)
!397 = !DILocation(line: 370, column: 23, scope: !393, atomGroup: 17, atomRank: 1)
!398 = !DILocation(line: 371, column: 17, scope: !399)
!399 = distinct !DILexicalBlock(scope: !393, file: !15, line: 370, column: 32)
!400 = !DILocation(line: 372, column: 13, scope: !399)
!401 = !DILocation(line: 373, column: 17, scope: !402)
!402 = distinct !DILexicalBlock(scope: !393, file: !15, line: 372, column: 20)
!403 = !DILocation(line: 376, column: 19, scope: !404)
!404 = distinct !DILexicalBlock(scope: !389, file: !15, line: 376, column: 13)
!405 = !DILocation(line: 376, column: 19, scope: !404, atomGroup: 18, atomRank: 2)
!406 = !DILocation(line: 376, column: 19, scope: !404, atomGroup: 18, atomRank: 1)
!407 = !DILocation(line: 377, column: 30, scope: !408)
!408 = distinct !DILexicalBlock(scope: !404, file: !15, line: 376, column: 28)
!409 = !DILocation(line: 377, column: 29, scope: !408)
!410 = !DILocation(line: 377, column: 13, scope: !408)
!411 = !DILocation(line: 378, column: 9, scope: !408)
!412 = !DILocation(line: 379, column: 19, scope: !413)
!413 = distinct !DILexicalBlock(scope: !389, file: !15, line: 379, column: 13)
!414 = !DILocation(line: 379, column: 19, scope: !413, atomGroup: 19, atomRank: 2)
!415 = !DILocation(line: 379, column: 19, scope: !413, atomGroup: 19, atomRank: 1)
!416 = !DILocation(line: 380, column: 29, scope: !417)
!417 = distinct !DILexicalBlock(scope: !413, file: !15, line: 379, column: 28)
!418 = !DILocation(line: 380, column: 28, scope: !417)
!419 = !DILocation(line: 380, column: 45, scope: !417)
!420 = !DILocation(line: 380, column: 13, scope: !417)
!421 = !DILocation(line: 381, column: 9, scope: !417)
!422 = !DILocation(line: 382, column: 19, scope: !423)
!423 = distinct !DILexicalBlock(scope: !389, file: !15, line: 382, column: 13)
!424 = !DILocation(line: 382, column: 19, scope: !423, atomGroup: 20, atomRank: 2)
!425 = !DILocation(line: 382, column: 19, scope: !423, atomGroup: 20, atomRank: 1)
!426 = !DILocation(line: 383, column: 27, scope: !427)
!427 = distinct !DILexicalBlock(scope: !423, file: !15, line: 382, column: 28)
!428 = !DILocation(line: 383, column: 26, scope: !427)
!429 = !DILocation(line: 383, column: 13, scope: !427)
!430 = !DILocation(line: 384, column: 29, scope: !427, atomGroup: 21, atomRank: 1)
!431 = !DILocation(line: 385, column: 9, scope: !427)
!432 = !DILocation(line: 385, column: 26, scope: !433)
!433 = distinct !DILexicalBlock(scope: !423, file: !15, line: 385, column: 20)
!434 = !DILocation(line: 385, column: 26, scope: !433, atomGroup: 22, atomRank: 2)
!435 = !DILocation(line: 385, column: 26, scope: !433, atomGroup: 22, atomRank: 1)
!436 = !DILocation(line: 386, column: 23, scope: !437)
!437 = distinct !DILexicalBlock(scope: !438, file: !15, line: 386, column: 17)
!438 = distinct !DILexicalBlock(scope: !433, file: !15, line: 385, column: 35)
!439 = !DILocation(line: 386, column: 23, scope: !437, atomGroup: 23, atomRank: 2)
!440 = !DILocation(line: 389, column: 27, scope: !438)
!441 = !DILocation(line: 386, column: 23, scope: !437, atomGroup: 23, atomRank: 1)
!442 = !DILocation(line: 387, column: 38, scope: !443)
!443 = distinct !DILexicalBlock(scope: !437, file: !15, line: 386, column: 32)
!444 = !DILocation(line: 387, column: 17, scope: !443)
!445 = !DILocation(line: 388, column: 13, scope: !443)
!446 = !DILocation(line: 389, column: 26, scope: !438)
!447 = !DILocation(line: 389, column: 13, scope: !438)
!448 = !DILocation(line: 390, column: 9, scope: !438)
!449 = !DILocation(line: 392, column: 1, scope: !213)
!450 = !DILocation(line: 392, column: 1, scope: !213, atomGroup: 24, atomRank: 1)
!451 = !DISubprogram(name: "Vec3_ScaleAdd", scope: !15, file: !15, line: 35, type: !452, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!452 = !DISubroutineType(types: !453)
!453 = !{null, !226, !226, !226, !22}
!454 = !DISubprogram(name: "Vec4_Copy", scope: !15, file: !15, line: 25, type: !455, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!455 = !DISubroutineType(types: !456)
!456 = !{null, !226, !226}
!457 = !DISubprogram(name: "EftQuad_Create", scope: !15, file: !15, line: 149, type: !458, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!458 = !DISubroutineType(types: !459)
!459 = !{!460, !461}
!460 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!461 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !252, size: 64)
!462 = !DISubprogram(name: "EftQuad_SetDelay", scope: !15, file: !15, line: 173, type: !463, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!463 = !DISubroutineType(types: !464)
!464 = !{null, !460, !37}
!465 = !DISubprogram(name: "EftQuad_SetStopDelay", scope: !15, file: !15, line: 174, type: !463, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!466 = !DISubprogram(name: "EftQuad_SetFade", scope: !15, file: !15, line: 151, type: !463, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!467 = !DISubprogram(name: "EftQuad_SetTexPair", scope: !15, file: !15, line: 172, type: !468, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!468 = !DISubroutineType(types: !469)
!469 = !{null, !460, !460, !37, !37}
!470 = !DISubprogram(name: "EftQuad_SetViewOnly", scope: !15, file: !15, line: 175, type: !471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!471 = !DISubroutineType(types: !472)
!472 = !{null, !460}
!473 = !DISubprogram(name: "EftQuad_SetOwnOrigin", scope: !15, file: !15, line: 177, type: !463, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!474 = !DISubprogram(name: "EftQuad_SetCut", scope: !15, file: !15, line: 178, type: !463, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!475 = !DISubprogram(name: "EftEmit_TagTask", scope: !15, file: !15, line: 67, type: !476, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!476 = !DISubroutineType(types: !477)
!477 = !{null, !460, !37, !37}
!478 = !DISubprogram(name: "EftQuad_Warp", scope: !15, file: !15, line: 160, type: !479, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!479 = !DISubroutineType(types: !480)
!480 = !{null, !460, !4}
!481 = !DISubprogram(name: "EftQuad_SetPos", scope: !15, file: !15, line: 154, type: !479, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!482 = !DISubprogram(name: "EftQuad_SetSize", scope: !15, file: !15, line: 171, type: !483, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!483 = !DISubroutineType(types: !484)
!484 = !{null, !460, !22}
!485 = !DISubprogram(name: "EftQuad_SetDir", scope: !15, file: !15, line: 166, type: !479, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!486 = !DISubprogram(name: "EftQuad_Kill", scope: !15, file: !15, line: 152, type: !471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!487 = !DISubprogram(name: "EftQuad_Stop", scope: !15, file: !15, line: 150, type: !471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!488 = distinct !DISubprogram(name: "EftEmit_SpawnType10", scope: !15, file: !15, line: 395, type: !489, scopeLine: 396, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !491, keyInstructions: true)
!489 = !DISubroutineType(types: !490)
!490 = !{null, !216, !217, !37, !37, !37, !37, !22, !22, !22, !226, !226, !226}
!491 = !{!492, !493, !494, !495, !496, !497, !498, !499, !500, !501, !502, !503, !504, !505, !506, !507, !508, !513, !514, !515}
!492 = !DILocalVariable(name: "set", arg: 1, scope: !488, file: !15, line: 395, type: !216)
!493 = !DILocalVariable(name: "handles", arg: 2, scope: !488, file: !15, line: 395, type: !217)
!494 = !DILocalVariable(name: "flags", arg: 3, scope: !488, file: !15, line: 395, type: !37)
!495 = !DILocalVariable(name: "arg3", arg: 4, scope: !488, file: !15, line: 395, type: !37)
!496 = !DILocalVariable(name: "objId", arg: 5, scope: !488, file: !15, line: 395, type: !37)
!497 = !DILocalVariable(name: "idx", arg: 6, scope: !488, file: !15, line: 395, type: !37)
!498 = !DILocalVariable(name: "size", arg: 7, scope: !488, file: !15, line: 395, type: !22)
!499 = !DILocalVariable(name: "scale", arg: 8, scope: !488, file: !15, line: 396, type: !22)
!500 = !DILocalVariable(name: "rate", arg: 9, scope: !488, file: !15, line: 396, type: !22)
!501 = !DILocalVariable(name: "pos", arg: 10, scope: !488, file: !15, line: 396, type: !226)
!502 = !DILocalVariable(name: "unused", arg: 11, scope: !488, file: !15, line: 396, type: !226)
!503 = !DILocalVariable(name: "dir", arg: 12, scope: !488, file: !15, line: 396, type: !226)
!504 = !DILocalVariable(name: "p", scope: !488, file: !15, line: 397, type: !4)
!505 = !DILocalVariable(name: "grp", scope: !488, file: !15, line: 398, type: !241)
!506 = !DILocalVariable(name: "n", scope: !488, file: !15, line: 399, type: !37)
!507 = !DILocalVariable(name: "def", scope: !488, file: !15, line: 400, type: !73)
!508 = !DILocalVariable(name: "tex", scope: !509, file: !15, line: 406, type: !223)
!509 = distinct !DILexicalBlock(scope: !510, file: !15, line: 405, column: 35)
!510 = distinct !DILexicalBlock(scope: !511, file: !15, line: 405, column: 13)
!511 = distinct !DILexicalBlock(scope: !512, file: !15, line: 404, column: 24)
!512 = distinct !DILexicalBlock(scope: !488, file: !15, line: 404, column: 9)
!513 = !DILocalVariable(name: "res0", scope: !509, file: !15, line: 407, type: !37)
!514 = !DILocalVariable(name: "res1", scope: !509, file: !15, line: 408, type: !37)
!515 = !DILocalVariable(name: "arg", scope: !509, file: !15, line: 409, type: !516)
!516 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftArg10", file: !15, line: 190, baseType: !517)
!517 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftArg10", file: !15, line: 180, size: 640, elements: !518)
!518 = !{!519, !520, !521, !522, !523, !524, !525, !526, !527}
!519 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !517, file: !15, line: 181, baseType: !138, size: 64)
!520 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !517, file: !15, line: 182, baseType: !223, size: 32, offset: 64)
!521 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !517, file: !15, line: 183, baseType: !4, size: 128, align: 128, offset: 128)
!522 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !517, file: !15, line: 184, baseType: !4, size: 128, align: 128, offset: 256)
!523 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !517, file: !15, line: 185, baseType: !22, size: 32, offset: 384)
!524 = !DIDerivedType(tag: DW_TAG_member, name: "rate", scope: !517, file: !15, line: 186, baseType: !22, size: 32, offset: 416)
!525 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !517, file: !15, line: 187, baseType: !37, size: 32, offset: 448)
!526 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !517, file: !15, line: 188, baseType: !37, size: 32, offset: 480)
!527 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !517, file: !15, line: 189, baseType: !37, size: 32, offset: 512)
!528 = distinct !DIAssignID()
!529 = !DILocation(line: 0, scope: !488)
!530 = distinct !DIAssignID()
!531 = !DILocation(line: 0, scope: !509)
!532 = !DILocation(line: 397, column: 5, scope: !488)
!533 = !DILocation(line: 398, column: 42, scope: !488, atomGroup: 1, atomRank: 3)
!534 = !DILocation(line: 398, column: 41, scope: !488, atomGroup: 1, atomRank: 2)
!535 = !DILocation(line: 399, column: 18, scope: !488)
!536 = !DILocation(line: 399, column: 13, scope: !488)
!537 = !DILocation(line: 399, column: 24, scope: !488, atomGroup: 2, atomRank: 2)
!538 = !DILocation(line: 400, column: 45, scope: !488)
!539 = !DILocation(line: 400, column: 40, scope: !488)
!540 = !DILocation(line: 400, column: 40, scope: !488, atomGroup: 3, atomRank: 2)
!541 = !DILocation(line: 402, column: 38, scope: !488)
!542 = !DILocation(line: 402, column: 45, scope: !488)
!543 = !DILocation(line: 402, column: 5, scope: !488)
!544 = !DILocation(line: 403, column: 7, scope: !488)
!545 = !DILocation(line: 403, column: 9, scope: !488, atomGroup: 4, atomRank: 1)
!546 = distinct !DIAssignID()
!547 = !DILocation(line: 404, column: 15, scope: !512)
!548 = !DILocation(line: 404, column: 15, scope: !512, atomGroup: 5, atomRank: 2)
!549 = !DILocation(line: 404, column: 15, scope: !512, atomGroup: 5, atomRank: 1)
!550 = !DILocation(line: 405, column: 14, scope: !510)
!551 = !DILocation(line: 405, column: 29, scope: !510, atomGroup: 6, atomRank: 2)
!552 = !DILocation(line: 405, column: 29, scope: !510, atomGroup: 6, atomRank: 1)
!553 = !DILocation(line: 406, column: 46, scope: !509)
!554 = !DILocation(line: 406, column: 60, scope: !509)
!555 = !DILocation(line: 406, column: 55, scope: !509)
!556 = !DILocation(line: 406, column: 75, scope: !509)
!557 = !DILocation(line: 406, column: 70, scope: !509)
!558 = !DILocation(line: 406, column: 68, scope: !509)
!559 = !DILocation(line: 406, column: 80, scope: !509)
!560 = !DILocation(line: 406, column: 52, scope: !509, atomGroup: 7, atomRank: 2)
!561 = !DILocation(line: 407, column: 43, scope: !509)
!562 = !DILocation(line: 407, column: 38, scope: !509)
!563 = !DILocation(line: 407, column: 52, scope: !509)
!564 = !DILocation(line: 407, column: 25, scope: !509)
!565 = !DILocation(line: 407, column: 66, scope: !509, atomGroup: 8, atomRank: 2)
!566 = !DILocation(line: 408, column: 66, scope: !509)
!567 = !DILocation(line: 408, column: 66, scope: !509, atomGroup: 9, atomRank: 2)
!568 = !DILocation(line: 409, column: 13, scope: !509)
!569 = !DILocation(line: 409, column: 30, scope: !509, atomGroup: 10, atomRank: 1)
!570 = distinct !DIAssignID()
!571 = !DILocation(line: 409, column: 30, scope: !509)
!572 = distinct !DIAssignID()
!573 = !DILocation(line: 409, column: 28, scope: !509)
!574 = !DILocation(line: 409, column: 28, scope: !509, atomGroup: 10, atomRank: 1)
!575 = distinct !DIAssignID()
!576 = distinct !DIAssignID()
!577 = !DILocation(line: 409, column: 51, scope: !509, atomGroup: 10, atomRank: 1)
!578 = distinct !DIAssignID()
!579 = !DILocation(line: 409, column: 51, scope: !509)
!580 = distinct !DIAssignID()
!581 = distinct !DIAssignID()
!582 = distinct !DIAssignID()
!583 = !DILocation(line: 409, column: 87, scope: !509, atomGroup: 10, atomRank: 1)
!584 = distinct !DIAssignID()
!585 = !DILocation(line: 409, column: 87, scope: !509)
!586 = distinct !DIAssignID()
!587 = distinct !DIAssignID()
!588 = distinct !DIAssignID()
!589 = distinct !DIAssignID()
!590 = distinct !DIAssignID()
!591 = !DILocation(line: 409, column: 140, scope: !509)
!592 = !DILocation(line: 409, column: 140, scope: !509, atomGroup: 10, atomRank: 3)
!593 = !DILocation(line: 409, column: 135, scope: !509, atomGroup: 10, atomRank: 2)
!594 = distinct !DIAssignID()
!595 = distinct !DIAssignID()
!596 = distinct !DIAssignID()
!597 = distinct !DIAssignID()
!598 = !DILocation(line: 411, column: 13, scope: !509)
!599 = !DILocation(line: 412, column: 22, scope: !600)
!600 = distinct !DILexicalBlock(scope: !509, file: !15, line: 412, column: 17)
!601 = !DILocation(line: 412, column: 28, scope: !600)
!602 = !DILocation(line: 412, column: 28, scope: !600, atomGroup: 11, atomRank: 2)
!603 = !DILocation(line: 0, scope: !600)
!604 = !DILocation(line: 417, column: 31, scope: !509, atomGroup: 12, atomRank: 3)
!605 = !DILocation(line: 417, column: 31, scope: !509, atomGroup: 12, atomRank: 2)
!606 = !DILocation(line: 417, column: 29, scope: !509, atomGroup: 12, atomRank: 1)
!607 = !DILocation(line: 418, column: 54, scope: !509)
!608 = !DILocation(line: 418, column: 49, scope: !509)
!609 = !DILocation(line: 418, column: 13, scope: !509)
!610 = !DILocation(line: 419, column: 32, scope: !509)
!611 = !DILocation(line: 419, column: 31, scope: !509)
!612 = !DILocation(line: 419, column: 53, scope: !509)
!613 = !DILocation(line: 419, column: 48, scope: !509)
!614 = !DILocation(line: 419, column: 13, scope: !509)
!615 = !DILocation(line: 420, column: 32, scope: !509)
!616 = !DILocation(line: 420, column: 31, scope: !509)
!617 = !DILocation(line: 420, column: 53, scope: !509)
!618 = !DILocation(line: 420, column: 48, scope: !509)
!619 = !DILocation(line: 420, column: 13, scope: !509)
!620 = !DILocation(line: 421, column: 22, scope: !621)
!621 = distinct !DILexicalBlock(scope: !509, file: !15, line: 421, column: 17)
!622 = !DILocation(line: 421, column: 28, scope: !621)
!623 = !DILocation(line: 421, column: 28, scope: !621, atomGroup: 13, atomRank: 2)
!624 = !DILocation(line: 421, column: 28, scope: !621, atomGroup: 13, atomRank: 1)
!625 = !DILocation(line: 422, column: 39, scope: !626)
!626 = distinct !DILexicalBlock(scope: !621, file: !15, line: 421, column: 36)
!627 = !DILocation(line: 422, column: 38, scope: !626)
!628 = !DILocation(line: 422, column: 17, scope: !626)
!629 = !DILocation(line: 423, column: 13, scope: !626)
!630 = !DILocation(line: 424, column: 32, scope: !509)
!631 = !DILocation(line: 424, column: 31, scope: !509)
!632 = !DILocation(line: 424, column: 13, scope: !509)
!633 = !DILocation(line: 425, column: 30, scope: !509)
!634 = !DILocation(line: 425, column: 29, scope: !509)
!635 = !DILocation(line: 425, column: 13, scope: !509)
!636 = !DILocation(line: 426, column: 9, scope: !510)
!637 = !DILocation(line: 426, column: 9, scope: !509)
!638 = !DILocation(line: 428, column: 10, scope: !639)
!639 = distinct !DILexicalBlock(scope: !488, file: !15, line: 428, column: 9)
!640 = !DILocation(line: 428, column: 25, scope: !639, atomGroup: 14, atomRank: 2)
!641 = !DILocation(line: 428, column: 25, scope: !639, atomGroup: 14, atomRank: 1)
!642 = !DILocation(line: 429, column: 19, scope: !643)
!643 = distinct !DILexicalBlock(scope: !644, file: !15, line: 429, column: 13)
!644 = distinct !DILexicalBlock(scope: !639, file: !15, line: 428, column: 31)
!645 = !DILocation(line: 429, column: 19, scope: !643, atomGroup: 15, atomRank: 2)
!646 = !DILocation(line: 429, column: 19, scope: !643, atomGroup: 15, atomRank: 1)
!647 = !DILocation(line: 430, column: 23, scope: !648)
!648 = distinct !DILexicalBlock(scope: !649, file: !15, line: 430, column: 17)
!649 = distinct !DILexicalBlock(scope: !643, file: !15, line: 429, column: 28)
!650 = !DILocation(line: 430, column: 23, scope: !648, atomGroup: 16, atomRank: 2)
!651 = !DILocation(line: 0, scope: !648)
!652 = !DILocation(line: 430, column: 23, scope: !648, atomGroup: 16, atomRank: 1)
!653 = !DILocation(line: 431, column: 17, scope: !654)
!654 = distinct !DILexicalBlock(scope: !648, file: !15, line: 430, column: 32)
!655 = !DILocation(line: 432, column: 13, scope: !654)
!656 = !DILocation(line: 433, column: 17, scope: !657)
!657 = distinct !DILexicalBlock(scope: !648, file: !15, line: 432, column: 20)
!658 = !DILocation(line: 436, column: 19, scope: !659)
!659 = distinct !DILexicalBlock(scope: !644, file: !15, line: 436, column: 13)
!660 = !DILocation(line: 436, column: 19, scope: !659, atomGroup: 17, atomRank: 2)
!661 = !DILocation(line: 436, column: 19, scope: !659, atomGroup: 17, atomRank: 1)
!662 = !DILocation(line: 437, column: 32, scope: !663)
!663 = distinct !DILexicalBlock(scope: !659, file: !15, line: 436, column: 28)
!664 = !DILocation(line: 437, column: 31, scope: !663)
!665 = !DILocation(line: 437, column: 13, scope: !663)
!666 = !DILocation(line: 438, column: 9, scope: !663)
!667 = !DILocation(line: 439, column: 19, scope: !668)
!668 = distinct !DILexicalBlock(scope: !644, file: !15, line: 439, column: 13)
!669 = !DILocation(line: 439, column: 19, scope: !668, atomGroup: 18, atomRank: 2)
!670 = !DILocation(line: 439, column: 19, scope: !668, atomGroup: 18, atomRank: 1)
!671 = !DILocation(line: 440, column: 31, scope: !672)
!672 = distinct !DILexicalBlock(scope: !668, file: !15, line: 439, column: 28)
!673 = !DILocation(line: 440, column: 30, scope: !672)
!674 = !DILocation(line: 440, column: 47, scope: !672)
!675 = !DILocation(line: 440, column: 13, scope: !672)
!676 = !DILocation(line: 441, column: 9, scope: !672)
!677 = !DILocation(line: 442, column: 19, scope: !678)
!678 = distinct !DILexicalBlock(scope: !644, file: !15, line: 442, column: 13)
!679 = !DILocation(line: 442, column: 19, scope: !678, atomGroup: 19, atomRank: 2)
!680 = !DILocation(line: 442, column: 19, scope: !678, atomGroup: 19, atomRank: 1)
!681 = !DILocation(line: 443, column: 29, scope: !682)
!682 = distinct !DILexicalBlock(scope: !678, file: !15, line: 442, column: 28)
!683 = !DILocation(line: 443, column: 28, scope: !682)
!684 = !DILocation(line: 443, column: 13, scope: !682)
!685 = !DILocation(line: 444, column: 29, scope: !682, atomGroup: 20, atomRank: 1)
!686 = !DILocation(line: 445, column: 9, scope: !682)
!687 = !DILocation(line: 445, column: 26, scope: !688)
!688 = distinct !DILexicalBlock(scope: !678, file: !15, line: 445, column: 20)
!689 = !DILocation(line: 445, column: 26, scope: !688, atomGroup: 21, atomRank: 2)
!690 = !DILocation(line: 445, column: 26, scope: !688, atomGroup: 21, atomRank: 1)
!691 = !DILocation(line: 446, column: 23, scope: !692)
!692 = distinct !DILexicalBlock(scope: !693, file: !15, line: 446, column: 17)
!693 = distinct !DILexicalBlock(scope: !688, file: !15, line: 445, column: 35)
!694 = !DILocation(line: 446, column: 23, scope: !692, atomGroup: 22, atomRank: 2)
!695 = !DILocation(line: 449, column: 29, scope: !693)
!696 = !DILocation(line: 446, column: 23, scope: !692, atomGroup: 22, atomRank: 1)
!697 = !DILocation(line: 447, column: 35, scope: !698)
!698 = distinct !DILexicalBlock(scope: !692, file: !15, line: 446, column: 32)
!699 = !DILocation(line: 447, column: 17, scope: !698)
!700 = !DILocation(line: 448, column: 13, scope: !698)
!701 = !DILocation(line: 449, column: 28, scope: !693)
!702 = !DILocation(line: 449, column: 13, scope: !693)
!703 = !DILocation(line: 450, column: 9, scope: !693)
!704 = !DILocation(line: 452, column: 1, scope: !488)
!705 = !DILocation(line: 452, column: 1, scope: !488, atomGroup: 23, atomRank: 1)
!706 = !DISubprogram(name: "EftPart10_Create", scope: !15, file: !15, line: 191, type: !707, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!707 = !DISubroutineType(types: !708)
!708 = !{!460, !709}
!709 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !516, size: 64)
!710 = !DISubprogram(name: "EftPart10_SetDelay", scope: !15, file: !15, line: 214, type: !463, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!711 = !DISubprogram(name: "EftPart10_SetHold", scope: !15, file: !15, line: 215, type: !463, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!712 = !DISubprogram(name: "EftPart10_SetFade", scope: !15, file: !15, line: 193, type: !463, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!713 = !DISubprogram(name: "EftPart10_SetNoDepth", scope: !15, file: !15, line: 216, type: !471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!714 = !DISubprogram(name: "EftPart10_SetKind", scope: !15, file: !15, line: 217, type: !463, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!715 = !DISubprogram(name: "EftPart10_Warp", scope: !15, file: !15, line: 202, type: !479, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!716 = !DISubprogram(name: "EftPart10_SetPos", scope: !15, file: !15, line: 196, type: !479, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!717 = !DISubprogram(name: "EftPart10_SetSize", scope: !15, file: !15, line: 213, type: !483, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!718 = !DISubprogram(name: "EftPart10_SetDir", scope: !15, file: !15, line: 208, type: !479, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!719 = !DISubprogram(name: "EftPart10_Kill", scope: !15, file: !15, line: 194, type: !471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!720 = !DISubprogram(name: "EftPart10_Stop", scope: !15, file: !15, line: 192, type: !471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!721 = distinct !DISubprogram(name: "EftEmit_SpawnType15", scope: !15, file: !15, line: 456, type: !489, scopeLine: 457, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !722, keyInstructions: true)
!722 = !{!723, !724, !725, !726, !727, !728, !729, !730, !731, !732, !733, !734, !735, !736, !737, !738, !739, !740, !745, !746, !747}
!723 = !DILocalVariable(name: "set", arg: 1, scope: !721, file: !15, line: 456, type: !216)
!724 = !DILocalVariable(name: "handles", arg: 2, scope: !721, file: !15, line: 456, type: !217)
!725 = !DILocalVariable(name: "flags", arg: 3, scope: !721, file: !15, line: 456, type: !37)
!726 = !DILocalVariable(name: "arg3", arg: 4, scope: !721, file: !15, line: 456, type: !37)
!727 = !DILocalVariable(name: "objId", arg: 5, scope: !721, file: !15, line: 456, type: !37)
!728 = !DILocalVariable(name: "idx", arg: 6, scope: !721, file: !15, line: 456, type: !37)
!729 = !DILocalVariable(name: "size", arg: 7, scope: !721, file: !15, line: 456, type: !22)
!730 = !DILocalVariable(name: "scale", arg: 8, scope: !721, file: !15, line: 457, type: !22)
!731 = !DILocalVariable(name: "rate", arg: 9, scope: !721, file: !15, line: 457, type: !22)
!732 = !DILocalVariable(name: "pos", arg: 10, scope: !721, file: !15, line: 457, type: !226)
!733 = !DILocalVariable(name: "pos2", arg: 11, scope: !721, file: !15, line: 457, type: !226)
!734 = !DILocalVariable(name: "dir", arg: 12, scope: !721, file: !15, line: 457, type: !226)
!735 = !DILocalVariable(name: "p", scope: !721, file: !15, line: 458, type: !4)
!736 = !DILocalVariable(name: "p2", scope: !721, file: !15, line: 459, type: !4)
!737 = !DILocalVariable(name: "grp", scope: !721, file: !15, line: 460, type: !241)
!738 = !DILocalVariable(name: "n", scope: !721, file: !15, line: 461, type: !37)
!739 = !DILocalVariable(name: "def", scope: !721, file: !15, line: 462, type: !73)
!740 = !DILocalVariable(name: "tex", scope: !741, file: !15, line: 470, type: !223)
!741 = distinct !DILexicalBlock(scope: !742, file: !15, line: 469, column: 35)
!742 = distinct !DILexicalBlock(scope: !743, file: !15, line: 469, column: 13)
!743 = distinct !DILexicalBlock(scope: !744, file: !15, line: 468, column: 24)
!744 = distinct !DILexicalBlock(scope: !721, file: !15, line: 468, column: 9)
!745 = !DILocalVariable(name: "res0", scope: !741, file: !15, line: 471, type: !37)
!746 = !DILocalVariable(name: "res1", scope: !741, file: !15, line: 472, type: !37)
!747 = !DILocalVariable(name: "arg", scope: !741, file: !15, line: 473, type: !748)
!748 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftArg15", file: !15, line: 230, baseType: !749)
!749 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftArg15", file: !15, line: 220, size: 640, elements: !750)
!750 = !{!751, !752, !753, !754, !755, !756, !757, !758, !759}
!751 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !749, file: !15, line: 221, baseType: !138, size: 64)
!752 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !749, file: !15, line: 222, baseType: !223, size: 32, offset: 64)
!753 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !749, file: !15, line: 223, baseType: !4, size: 128, align: 128, offset: 128)
!754 = !DIDerivedType(tag: DW_TAG_member, name: "pos2", scope: !749, file: !15, line: 224, baseType: !4, size: 128, align: 128, offset: 256)
!755 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !749, file: !15, line: 225, baseType: !22, size: 32, offset: 384)
!756 = !DIDerivedType(tag: DW_TAG_member, name: "rate", scope: !749, file: !15, line: 226, baseType: !22, size: 32, offset: 416)
!757 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !749, file: !15, line: 227, baseType: !37, size: 32, offset: 448)
!758 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !749, file: !15, line: 228, baseType: !37, size: 32, offset: 480)
!759 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !749, file: !15, line: 229, baseType: !37, size: 32, offset: 512)
!760 = distinct !DIAssignID()
!761 = !DILocation(line: 0, scope: !721)
!762 = distinct !DIAssignID()
!763 = distinct !DIAssignID()
!764 = !DILocation(line: 0, scope: !741)
!765 = !DILocation(line: 458, column: 5, scope: !721)
!766 = !DILocation(line: 459, column: 5, scope: !721)
!767 = !DILocation(line: 460, column: 42, scope: !721, atomGroup: 1, atomRank: 3)
!768 = !DILocation(line: 460, column: 41, scope: !721, atomGroup: 1, atomRank: 2)
!769 = !DILocation(line: 461, column: 18, scope: !721)
!770 = !DILocation(line: 461, column: 13, scope: !721)
!771 = !DILocation(line: 461, column: 24, scope: !721, atomGroup: 2, atomRank: 2)
!772 = !DILocation(line: 462, column: 45, scope: !721)
!773 = !DILocation(line: 462, column: 40, scope: !721)
!774 = !DILocation(line: 462, column: 40, scope: !721, atomGroup: 3, atomRank: 2)
!775 = !DILocation(line: 464, column: 38, scope: !721)
!776 = !DILocation(line: 464, column: 45, scope: !721)
!777 = !DILocation(line: 464, column: 5, scope: !721)
!778 = !DILocation(line: 465, column: 7, scope: !721)
!779 = !DILocation(line: 465, column: 9, scope: !721, atomGroup: 4, atomRank: 1)
!780 = distinct !DIAssignID()
!781 = !DILocation(line: 466, column: 40, scope: !721)
!782 = !DILocation(line: 466, column: 48, scope: !721)
!783 = !DILocation(line: 466, column: 5, scope: !721)
!784 = !DILocation(line: 467, column: 8, scope: !721)
!785 = !DILocation(line: 467, column: 10, scope: !721, atomGroup: 5, atomRank: 1)
!786 = distinct !DIAssignID()
!787 = !DILocation(line: 468, column: 15, scope: !744)
!788 = !DILocation(line: 468, column: 15, scope: !744, atomGroup: 6, atomRank: 2)
!789 = !DILocation(line: 468, column: 15, scope: !744, atomGroup: 6, atomRank: 1)
!790 = !DILocation(line: 469, column: 14, scope: !742)
!791 = !DILocation(line: 469, column: 29, scope: !742, atomGroup: 7, atomRank: 2)
!792 = !DILocation(line: 469, column: 29, scope: !742, atomGroup: 7, atomRank: 1)
!793 = !DILocation(line: 470, column: 46, scope: !741)
!794 = !DILocation(line: 470, column: 60, scope: !741)
!795 = !DILocation(line: 470, column: 55, scope: !741)
!796 = !DILocation(line: 470, column: 75, scope: !741)
!797 = !DILocation(line: 470, column: 70, scope: !741)
!798 = !DILocation(line: 470, column: 68, scope: !741)
!799 = !DILocation(line: 470, column: 80, scope: !741)
!800 = !DILocation(line: 470, column: 52, scope: !741, atomGroup: 8, atomRank: 2)
!801 = !DILocation(line: 471, column: 43, scope: !741)
!802 = !DILocation(line: 471, column: 38, scope: !741)
!803 = !DILocation(line: 471, column: 52, scope: !741)
!804 = !DILocation(line: 471, column: 25, scope: !741)
!805 = !DILocation(line: 471, column: 66, scope: !741, atomGroup: 9, atomRank: 2)
!806 = !DILocation(line: 472, column: 66, scope: !741)
!807 = !DILocation(line: 472, column: 66, scope: !741, atomGroup: 10, atomRank: 2)
!808 = !DILocation(line: 473, column: 13, scope: !741)
!809 = !DILocation(line: 473, column: 30, scope: !741, atomGroup: 11, atomRank: 1)
!810 = distinct !DIAssignID()
!811 = !DILocation(line: 473, column: 30, scope: !741)
!812 = distinct !DIAssignID()
!813 = !DILocation(line: 473, column: 28, scope: !741)
!814 = !DILocation(line: 473, column: 28, scope: !741, atomGroup: 11, atomRank: 1)
!815 = distinct !DIAssignID()
!816 = distinct !DIAssignID()
!817 = !DILocation(line: 473, column: 51, scope: !741, atomGroup: 11, atomRank: 1)
!818 = distinct !DIAssignID()
!819 = !DILocation(line: 473, column: 51, scope: !741)
!820 = distinct !DIAssignID()
!821 = distinct !DIAssignID()
!822 = distinct !DIAssignID()
!823 = !DILocation(line: 473, column: 87, scope: !741, atomGroup: 11, atomRank: 1)
!824 = distinct !DIAssignID()
!825 = !DILocation(line: 473, column: 87, scope: !741)
!826 = distinct !DIAssignID()
!827 = distinct !DIAssignID()
!828 = distinct !DIAssignID()
!829 = distinct !DIAssignID()
!830 = distinct !DIAssignID()
!831 = !DILocation(line: 473, column: 140, scope: !741)
!832 = !DILocation(line: 473, column: 140, scope: !741, atomGroup: 11, atomRank: 3)
!833 = !DILocation(line: 473, column: 135, scope: !741, atomGroup: 11, atomRank: 2)
!834 = distinct !DIAssignID()
!835 = distinct !DIAssignID()
!836 = distinct !DIAssignID()
!837 = distinct !DIAssignID()
!838 = !DILocation(line: 475, column: 22, scope: !839)
!839 = distinct !DILexicalBlock(scope: !741, file: !15, line: 475, column: 17)
!840 = !DILocation(line: 475, column: 28, scope: !839)
!841 = !DILocation(line: 475, column: 28, scope: !839, atomGroup: 12, atomRank: 2)
!842 = !DILocation(line: 0, scope: !839)
!843 = !DILocation(line: 482, column: 31, scope: !741, atomGroup: 13, atomRank: 3)
!844 = !DILocation(line: 482, column: 31, scope: !741, atomGroup: 13, atomRank: 2)
!845 = !DILocation(line: 482, column: 29, scope: !741, atomGroup: 13, atomRank: 1)
!846 = !DILocation(line: 483, column: 52, scope: !741)
!847 = !DILocation(line: 483, column: 47, scope: !741)
!848 = !DILocation(line: 483, column: 13, scope: !741)
!849 = !DILocation(line: 484, column: 35, scope: !741)
!850 = !DILocation(line: 484, column: 34, scope: !741)
!851 = !DILocation(line: 484, column: 56, scope: !741)
!852 = !DILocation(line: 484, column: 51, scope: !741)
!853 = !DILocation(line: 484, column: 13, scope: !741)
!854 = !DILocation(line: 485, column: 30, scope: !741)
!855 = !DILocation(line: 485, column: 29, scope: !741)
!856 = !DILocation(line: 485, column: 51, scope: !741)
!857 = !DILocation(line: 485, column: 46, scope: !741)
!858 = !DILocation(line: 485, column: 13, scope: !741)
!859 = !DILocation(line: 486, column: 30, scope: !741)
!860 = !DILocation(line: 486, column: 29, scope: !741)
!861 = !DILocation(line: 486, column: 13, scope: !741)
!862 = !DILocation(line: 487, column: 30, scope: !741)
!863 = !DILocation(line: 487, column: 29, scope: !741)
!864 = !DILocation(line: 487, column: 13, scope: !741)
!865 = !DILocation(line: 488, column: 9, scope: !742)
!866 = !DILocation(line: 488, column: 9, scope: !741)
!867 = !DILocation(line: 490, column: 10, scope: !868)
!868 = distinct !DILexicalBlock(scope: !721, file: !15, line: 490, column: 9)
!869 = !DILocation(line: 490, column: 25, scope: !868, atomGroup: 14, atomRank: 2)
!870 = !DILocation(line: 490, column: 25, scope: !868, atomGroup: 14, atomRank: 1)
!871 = !DILocation(line: 491, column: 19, scope: !872)
!872 = distinct !DILexicalBlock(scope: !873, file: !15, line: 491, column: 13)
!873 = distinct !DILexicalBlock(scope: !868, file: !15, line: 490, column: 31)
!874 = !DILocation(line: 491, column: 19, scope: !872, atomGroup: 15, atomRank: 2)
!875 = !DILocation(line: 491, column: 19, scope: !872, atomGroup: 15, atomRank: 1)
!876 = !DILocation(line: 492, column: 23, scope: !877)
!877 = distinct !DILexicalBlock(scope: !878, file: !15, line: 492, column: 17)
!878 = distinct !DILexicalBlock(scope: !872, file: !15, line: 491, column: 28)
!879 = !DILocation(line: 492, column: 23, scope: !877, atomGroup: 16, atomRank: 2)
!880 = !DILocation(line: 0, scope: !877)
!881 = !DILocation(line: 492, column: 23, scope: !877, atomGroup: 16, atomRank: 1)
!882 = !DILocation(line: 493, column: 17, scope: !883)
!883 = distinct !DILexicalBlock(scope: !877, file: !15, line: 492, column: 32)
!884 = !DILocation(line: 494, column: 13, scope: !883)
!885 = !DILocation(line: 495, column: 17, scope: !886)
!886 = distinct !DILexicalBlock(scope: !877, file: !15, line: 494, column: 20)
!887 = !DILocation(line: 496, column: 34, scope: !886)
!888 = !DILocation(line: 496, column: 33, scope: !886)
!889 = !DILocation(line: 496, column: 50, scope: !886)
!890 = !DILocation(line: 496, column: 17, scope: !886)
!891 = !DILocation(line: 498, column: 26, scope: !892)
!892 = distinct !DILexicalBlock(scope: !872, file: !15, line: 498, column: 20)
!893 = !DILocation(line: 498, column: 26, scope: !892, atomGroup: 17, atomRank: 2)
!894 = !DILocation(line: 498, column: 26, scope: !892, atomGroup: 17, atomRank: 1)
!895 = !DILocation(line: 499, column: 29, scope: !896)
!896 = distinct !DILexicalBlock(scope: !892, file: !15, line: 498, column: 35)
!897 = !DILocation(line: 499, column: 46, scope: !896)
!898 = !DILocation(line: 499, column: 13, scope: !896)
!899 = !DILocation(line: 500, column: 9, scope: !896)
!900 = !DILocation(line: 501, column: 19, scope: !901)
!901 = distinct !DILexicalBlock(scope: !873, file: !15, line: 501, column: 13)
!902 = !DILocation(line: 501, column: 19, scope: !901, atomGroup: 18, atomRank: 2)
!903 = !DILocation(line: 501, column: 19, scope: !901, atomGroup: 18, atomRank: 1)
!904 = !DILocation(line: 502, column: 30, scope: !905)
!905 = distinct !DILexicalBlock(scope: !901, file: !15, line: 501, column: 28)
!906 = !DILocation(line: 502, column: 29, scope: !905)
!907 = !DILocation(line: 502, column: 13, scope: !905)
!908 = !DILocation(line: 503, column: 9, scope: !905)
!909 = !DILocation(line: 504, column: 19, scope: !910)
!910 = distinct !DILexicalBlock(scope: !873, file: !15, line: 504, column: 13)
!911 = !DILocation(line: 504, column: 19, scope: !910, atomGroup: 19, atomRank: 2)
!912 = !DILocation(line: 504, column: 19, scope: !910, atomGroup: 19, atomRank: 1)
!913 = !DILocation(line: 505, column: 29, scope: !914)
!914 = distinct !DILexicalBlock(scope: !910, file: !15, line: 504, column: 28)
!915 = !DILocation(line: 505, column: 28, scope: !914)
!916 = !DILocation(line: 505, column: 45, scope: !914)
!917 = !DILocation(line: 505, column: 13, scope: !914)
!918 = !DILocation(line: 506, column: 9, scope: !914)
!919 = !DILocation(line: 507, column: 19, scope: !920)
!920 = distinct !DILexicalBlock(scope: !873, file: !15, line: 507, column: 13)
!921 = !DILocation(line: 507, column: 19, scope: !920, atomGroup: 20, atomRank: 2)
!922 = !DILocation(line: 507, column: 19, scope: !920, atomGroup: 20, atomRank: 1)
!923 = !DILocation(line: 508, column: 27, scope: !924)
!924 = distinct !DILexicalBlock(scope: !920, file: !15, line: 507, column: 28)
!925 = !DILocation(line: 508, column: 26, scope: !924)
!926 = !DILocation(line: 508, column: 13, scope: !924)
!927 = !DILocation(line: 509, column: 29, scope: !924, atomGroup: 21, atomRank: 1)
!928 = !DILocation(line: 510, column: 9, scope: !924)
!929 = !DILocation(line: 510, column: 26, scope: !930)
!930 = distinct !DILexicalBlock(scope: !920, file: !15, line: 510, column: 20)
!931 = !DILocation(line: 510, column: 26, scope: !930, atomGroup: 22, atomRank: 2)
!932 = !DILocation(line: 510, column: 26, scope: !930, atomGroup: 22, atomRank: 1)
!933 = !DILocation(line: 511, column: 23, scope: !934)
!934 = distinct !DILexicalBlock(scope: !935, file: !15, line: 511, column: 17)
!935 = distinct !DILexicalBlock(scope: !930, file: !15, line: 510, column: 35)
!936 = !DILocation(line: 511, column: 23, scope: !934, atomGroup: 23, atomRank: 2)
!937 = !DILocation(line: 514, column: 27, scope: !935)
!938 = !DILocation(line: 511, column: 23, scope: !934, atomGroup: 23, atomRank: 1)
!939 = !DILocation(line: 512, column: 38, scope: !940)
!940 = distinct !DILexicalBlock(scope: !934, file: !15, line: 511, column: 32)
!941 = !DILocation(line: 512, column: 17, scope: !940)
!942 = !DILocation(line: 513, column: 13, scope: !940)
!943 = !DILocation(line: 514, column: 26, scope: !935)
!944 = !DILocation(line: 514, column: 13, scope: !935)
!945 = !DILocation(line: 515, column: 9, scope: !935)
!946 = !DILocation(line: 517, column: 1, scope: !721)
!947 = !DILocation(line: 517, column: 1, scope: !721, atomGroup: 24, atomRank: 1)
!948 = !DISubprogram(name: "EftLink_Create", scope: !15, file: !15, line: 231, type: !949, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!949 = !DISubroutineType(types: !950)
!950 = !{!460, !951}
!951 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !748, size: 64)
!952 = !DISubprogram(name: "EftLink_SetDelay", scope: !15, file: !15, line: 260, type: !463, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!953 = !DISubprogram(name: "EftLink_SetStopDelay", scope: !15, file: !15, line: 261, type: !463, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!954 = !DISubprogram(name: "EftLink_SetFade", scope: !15, file: !15, line: 234, type: !463, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!955 = !DISubprogram(name: "EftLink_SetType", scope: !15, file: !15, line: 262, type: !463, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!956 = !DISubprogram(name: "EftLink_Warp", scope: !15, file: !15, line: 248, type: !479, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!957 = !DISubprogram(name: "EftLink_SetPos", scope: !15, file: !15, line: 236, type: !479, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!958 = !DISubprogram(name: "EftLink_SetPos2", scope: !15, file: !15, line: 242, type: !479, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!959 = !DISubprogram(name: "EftLink_SetSize", scope: !15, file: !15, line: 259, type: !483, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!960 = !DISubprogram(name: "EftLink_SetDir", scope: !15, file: !15, line: 254, type: !479, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!961 = !DISubprogram(name: "EftLink_Kill", scope: !15, file: !15, line: 233, type: !471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!962 = !DISubprogram(name: "EftLink_Stop", scope: !15, file: !15, line: 232, type: !471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!963 = distinct !DISubprogram(name: "EftEmit_SpawnType12", scope: !15, file: !15, line: 520, type: !214, scopeLine: 521, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !964, keyInstructions: true)
!964 = !{!965, !966, !967, !968, !969, !970, !971, !972, !973, !974, !975, !976, !977, !978, !979, !980, !985, !986, !987}
!965 = !DILocalVariable(name: "set", arg: 1, scope: !963, file: !15, line: 520, type: !216)
!966 = !DILocalVariable(name: "handles", arg: 2, scope: !963, file: !15, line: 520, type: !217)
!967 = !DILocalVariable(name: "flags", arg: 3, scope: !963, file: !15, line: 520, type: !37)
!968 = !DILocalVariable(name: "arg3", arg: 4, scope: !963, file: !15, line: 520, type: !37)
!969 = !DILocalVariable(name: "objId", arg: 5, scope: !963, file: !15, line: 520, type: !37)
!970 = !DILocalVariable(name: "idx", arg: 6, scope: !963, file: !15, line: 520, type: !37)
!971 = !DILocalVariable(name: "size", arg: 7, scope: !963, file: !15, line: 520, type: !22)
!972 = !DILocalVariable(name: "scale", arg: 8, scope: !963, file: !15, line: 521, type: !22)
!973 = !DILocalVariable(name: "rate", arg: 9, scope: !963, file: !15, line: 521, type: !22)
!974 = !DILocalVariable(name: "pos", arg: 10, scope: !963, file: !15, line: 521, type: !226)
!975 = !DILocalVariable(name: "dir", arg: 11, scope: !963, file: !15, line: 521, type: !226)
!976 = !DILocalVariable(name: "p", scope: !963, file: !15, line: 522, type: !4)
!977 = !DILocalVariable(name: "grp", scope: !963, file: !15, line: 523, type: !241)
!978 = !DILocalVariable(name: "n", scope: !963, file: !15, line: 524, type: !37)
!979 = !DILocalVariable(name: "def", scope: !963, file: !15, line: 525, type: !73)
!980 = !DILocalVariable(name: "tex", scope: !981, file: !15, line: 531, type: !223)
!981 = distinct !DILexicalBlock(scope: !982, file: !15, line: 530, column: 35)
!982 = distinct !DILexicalBlock(scope: !983, file: !15, line: 530, column: 13)
!983 = distinct !DILexicalBlock(scope: !984, file: !15, line: 529, column: 24)
!984 = distinct !DILexicalBlock(scope: !963, file: !15, line: 529, column: 9)
!985 = !DILocalVariable(name: "res0", scope: !981, file: !15, line: 532, type: !37)
!986 = !DILocalVariable(name: "res1", scope: !981, file: !15, line: 533, type: !37)
!987 = !DILocalVariable(name: "arg", scope: !981, file: !15, line: 534, type: !988)
!988 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftArg12", file: !15, line: 275, baseType: !989)
!989 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftArg12", file: !15, line: 265, size: 640, elements: !990)
!990 = !{!991, !992, !993, !994, !995, !996, !997, !998, !999}
!991 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !989, file: !15, line: 266, baseType: !138, size: 64)
!992 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !989, file: !15, line: 267, baseType: !223, size: 32, offset: 64)
!993 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !989, file: !15, line: 268, baseType: !4, size: 128, align: 128, offset: 128)
!994 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !989, file: !15, line: 269, baseType: !4, size: 128, align: 128, offset: 256)
!995 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !989, file: !15, line: 270, baseType: !22, size: 32, offset: 384)
!996 = !DIDerivedType(tag: DW_TAG_member, name: "rate", scope: !989, file: !15, line: 271, baseType: !22, size: 32, offset: 416)
!997 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !989, file: !15, line: 272, baseType: !37, size: 32, offset: 448)
!998 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !989, file: !15, line: 273, baseType: !37, size: 32, offset: 480)
!999 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !989, file: !15, line: 274, baseType: !1000, size: 8, offset: 512)
!1000 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 8, elements: !1001)
!1001 = !{!1002}
!1002 = !DISubrange(count: 1)
!1003 = distinct !DIAssignID()
!1004 = !DILocation(line: 0, scope: !963)
!1005 = distinct !DIAssignID()
!1006 = !DILocation(line: 0, scope: !981)
!1007 = !DILocation(line: 522, column: 5, scope: !963)
!1008 = !DILocation(line: 523, column: 42, scope: !963, atomGroup: 1, atomRank: 3)
!1009 = !DILocation(line: 523, column: 41, scope: !963, atomGroup: 1, atomRank: 2)
!1010 = !DILocation(line: 524, column: 18, scope: !963)
!1011 = !DILocation(line: 524, column: 13, scope: !963)
!1012 = !DILocation(line: 524, column: 24, scope: !963, atomGroup: 2, atomRank: 2)
!1013 = !DILocation(line: 525, column: 45, scope: !963)
!1014 = !DILocation(line: 525, column: 40, scope: !963)
!1015 = !DILocation(line: 525, column: 40, scope: !963, atomGroup: 3, atomRank: 2)
!1016 = !DILocation(line: 527, column: 38, scope: !963)
!1017 = !DILocation(line: 527, column: 45, scope: !963)
!1018 = !DILocation(line: 527, column: 5, scope: !963)
!1019 = !DILocation(line: 528, column: 7, scope: !963)
!1020 = !DILocation(line: 528, column: 9, scope: !963, atomGroup: 4, atomRank: 1)
!1021 = distinct !DIAssignID()
!1022 = !DILocation(line: 529, column: 15, scope: !984)
!1023 = !DILocation(line: 529, column: 15, scope: !984, atomGroup: 5, atomRank: 2)
!1024 = !DILocation(line: 529, column: 15, scope: !984, atomGroup: 5, atomRank: 1)
!1025 = !DILocation(line: 530, column: 14, scope: !982)
!1026 = !DILocation(line: 530, column: 29, scope: !982, atomGroup: 6, atomRank: 2)
!1027 = !DILocation(line: 530, column: 29, scope: !982, atomGroup: 6, atomRank: 1)
!1028 = !DILocation(line: 531, column: 46, scope: !981)
!1029 = !DILocation(line: 531, column: 60, scope: !981)
!1030 = !DILocation(line: 531, column: 55, scope: !981)
!1031 = !DILocation(line: 531, column: 75, scope: !981)
!1032 = !DILocation(line: 531, column: 70, scope: !981)
!1033 = !DILocation(line: 531, column: 68, scope: !981)
!1034 = !DILocation(line: 531, column: 80, scope: !981)
!1035 = !DILocation(line: 531, column: 52, scope: !981, atomGroup: 7, atomRank: 2)
!1036 = !DILocation(line: 532, column: 43, scope: !981)
!1037 = !DILocation(line: 532, column: 38, scope: !981)
!1038 = !DILocation(line: 532, column: 52, scope: !981)
!1039 = !DILocation(line: 532, column: 25, scope: !981)
!1040 = !DILocation(line: 532, column: 66, scope: !981, atomGroup: 8, atomRank: 2)
!1041 = !DILocation(line: 533, column: 66, scope: !981)
!1042 = !DILocation(line: 533, column: 66, scope: !981, atomGroup: 9, atomRank: 2)
!1043 = !DILocation(line: 534, column: 13, scope: !981)
!1044 = !DILocation(line: 534, column: 30, scope: !981, atomGroup: 10, atomRank: 1)
!1045 = distinct !DIAssignID()
!1046 = !DILocation(line: 534, column: 30, scope: !981)
!1047 = distinct !DIAssignID()
!1048 = !DILocation(line: 534, column: 28, scope: !981)
!1049 = !DILocation(line: 534, column: 28, scope: !981, atomGroup: 10, atomRank: 1)
!1050 = distinct !DIAssignID()
!1051 = distinct !DIAssignID()
!1052 = !DILocation(line: 534, column: 51, scope: !981, atomGroup: 10, atomRank: 1)
!1053 = distinct !DIAssignID()
!1054 = !DILocation(line: 534, column: 51, scope: !981)
!1055 = distinct !DIAssignID()
!1056 = distinct !DIAssignID()
!1057 = distinct !DIAssignID()
!1058 = !DILocation(line: 534, column: 87, scope: !981, atomGroup: 10, atomRank: 1)
!1059 = distinct !DIAssignID()
!1060 = !DILocation(line: 534, column: 87, scope: !981)
!1061 = distinct !DIAssignID()
!1062 = distinct !DIAssignID()
!1063 = distinct !DIAssignID()
!1064 = distinct !DIAssignID()
!1065 = distinct !DIAssignID()
!1066 = !DILocation(line: 534, column: 140, scope: !981)
!1067 = !DILocation(line: 534, column: 140, scope: !981, atomGroup: 10, atomRank: 3)
!1068 = !DILocation(line: 534, column: 135, scope: !981, atomGroup: 10, atomRank: 2)
!1069 = distinct !DIAssignID()
!1070 = distinct !DIAssignID()
!1071 = !DILocation(line: 534, column: 155, scope: !981, atomGroup: 10, atomRank: 2)
!1072 = !DILocation(line: 534, column: 153, scope: !981, atomGroup: 10, atomRank: 1)
!1073 = distinct !DIAssignID()
!1074 = distinct !DIAssignID()
!1075 = !DILocation(line: 536, column: 22, scope: !1076)
!1076 = distinct !DILexicalBlock(scope: !981, file: !15, line: 536, column: 17)
!1077 = !DILocation(line: 536, column: 28, scope: !1076)
!1078 = !DILocation(line: 536, column: 28, scope: !1076, atomGroup: 11, atomRank: 2)
!1079 = !DILocation(line: 0, scope: !1076)
!1080 = !DILocation(line: 541, column: 13, scope: !981)
!1081 = !DILocation(line: 542, column: 31, scope: !981, atomGroup: 12, atomRank: 3)
!1082 = !DILocation(line: 542, column: 31, scope: !981, atomGroup: 12, atomRank: 2)
!1083 = !DILocation(line: 542, column: 29, scope: !981, atomGroup: 12, atomRank: 1)
!1084 = !DILocation(line: 543, column: 51, scope: !981)
!1085 = !DILocation(line: 543, column: 46, scope: !981)
!1086 = !DILocation(line: 543, column: 13, scope: !981)
!1087 = !DILocation(line: 544, column: 34, scope: !981)
!1088 = !DILocation(line: 544, column: 33, scope: !981)
!1089 = !DILocation(line: 544, column: 55, scope: !981)
!1090 = !DILocation(line: 544, column: 50, scope: !981)
!1091 = !DILocation(line: 544, column: 13, scope: !981)
!1092 = !DILocation(line: 545, column: 33, scope: !981)
!1093 = !DILocation(line: 545, column: 32, scope: !981)
!1094 = !DILocation(line: 545, column: 54, scope: !981)
!1095 = !DILocation(line: 545, column: 49, scope: !981)
!1096 = !DILocation(line: 545, column: 13, scope: !981)
!1097 = !DILocation(line: 546, column: 22, scope: !1098)
!1098 = distinct !DILexicalBlock(scope: !981, file: !15, line: 546, column: 17)
!1099 = !DILocation(line: 546, column: 28, scope: !1098)
!1100 = !DILocation(line: 546, column: 28, scope: !1098, atomGroup: 13, atomRank: 2)
!1101 = !DILocation(line: 546, column: 28, scope: !1098, atomGroup: 13, atomRank: 1)
!1102 = !DILocation(line: 547, column: 38, scope: !1103)
!1103 = distinct !DILexicalBlock(scope: !1098, file: !15, line: 546, column: 36)
!1104 = !DILocation(line: 547, column: 37, scope: !1103)
!1105 = !DILocation(line: 547, column: 17, scope: !1103)
!1106 = !DILocation(line: 548, column: 13, scope: !1103)
!1107 = !DILocation(line: 549, column: 30, scope: !981)
!1108 = !DILocation(line: 549, column: 29, scope: !981)
!1109 = !DILocation(line: 549, column: 13, scope: !981)
!1110 = !DILocation(line: 550, column: 9, scope: !982)
!1111 = !DILocation(line: 550, column: 9, scope: !981)
!1112 = !DILocation(line: 552, column: 10, scope: !1113)
!1113 = distinct !DILexicalBlock(scope: !963, file: !15, line: 552, column: 9)
!1114 = !DILocation(line: 552, column: 25, scope: !1113, atomGroup: 14, atomRank: 2)
!1115 = !DILocation(line: 552, column: 25, scope: !1113, atomGroup: 14, atomRank: 1)
!1116 = !DILocation(line: 553, column: 19, scope: !1117)
!1117 = distinct !DILexicalBlock(scope: !1118, file: !15, line: 553, column: 13)
!1118 = distinct !DILexicalBlock(scope: !1113, file: !15, line: 552, column: 31)
!1119 = !DILocation(line: 553, column: 19, scope: !1117, atomGroup: 15, atomRank: 2)
!1120 = !DILocation(line: 553, column: 19, scope: !1117, atomGroup: 15, atomRank: 1)
!1121 = !DILocation(line: 554, column: 23, scope: !1122)
!1122 = distinct !DILexicalBlock(scope: !1123, file: !15, line: 554, column: 17)
!1123 = distinct !DILexicalBlock(scope: !1117, file: !15, line: 553, column: 28)
!1124 = !DILocation(line: 554, column: 23, scope: !1122, atomGroup: 16, atomRank: 2)
!1125 = !DILocation(line: 0, scope: !1122)
!1126 = !DILocation(line: 554, column: 23, scope: !1122, atomGroup: 16, atomRank: 1)
!1127 = !DILocation(line: 555, column: 17, scope: !1128)
!1128 = distinct !DILexicalBlock(scope: !1122, file: !15, line: 554, column: 32)
!1129 = !DILocation(line: 556, column: 13, scope: !1128)
!1130 = !DILocation(line: 557, column: 17, scope: !1131)
!1131 = distinct !DILexicalBlock(scope: !1122, file: !15, line: 556, column: 20)
!1132 = !DILocation(line: 560, column: 19, scope: !1133)
!1133 = distinct !DILexicalBlock(scope: !1118, file: !15, line: 560, column: 13)
!1134 = !DILocation(line: 560, column: 19, scope: !1133, atomGroup: 17, atomRank: 2)
!1135 = !DILocation(line: 560, column: 19, scope: !1133, atomGroup: 17, atomRank: 1)
!1136 = !DILocation(line: 561, column: 29, scope: !1137)
!1137 = distinct !DILexicalBlock(scope: !1133, file: !15, line: 560, column: 28)
!1138 = !DILocation(line: 561, column: 28, scope: !1137)
!1139 = !DILocation(line: 561, column: 13, scope: !1137)
!1140 = !DILocation(line: 562, column: 9, scope: !1137)
!1141 = !DILocation(line: 563, column: 19, scope: !1142)
!1142 = distinct !DILexicalBlock(scope: !1118, file: !15, line: 563, column: 13)
!1143 = !DILocation(line: 563, column: 19, scope: !1142, atomGroup: 18, atomRank: 2)
!1144 = !DILocation(line: 563, column: 19, scope: !1142, atomGroup: 18, atomRank: 1)
!1145 = !DILocation(line: 564, column: 28, scope: !1146)
!1146 = distinct !DILexicalBlock(scope: !1142, file: !15, line: 563, column: 28)
!1147 = !DILocation(line: 564, column: 27, scope: !1146)
!1148 = !DILocation(line: 564, column: 44, scope: !1146)
!1149 = !DILocation(line: 564, column: 13, scope: !1146)
!1150 = !DILocation(line: 565, column: 9, scope: !1146)
!1151 = !DILocation(line: 566, column: 19, scope: !1152)
!1152 = distinct !DILexicalBlock(scope: !1118, file: !15, line: 566, column: 13)
!1153 = !DILocation(line: 566, column: 19, scope: !1152, atomGroup: 19, atomRank: 2)
!1154 = !DILocation(line: 566, column: 19, scope: !1152, atomGroup: 19, atomRank: 1)
!1155 = !DILocation(line: 567, column: 26, scope: !1156)
!1156 = distinct !DILexicalBlock(scope: !1152, file: !15, line: 566, column: 28)
!1157 = !DILocation(line: 567, column: 25, scope: !1156)
!1158 = !DILocation(line: 567, column: 13, scope: !1156)
!1159 = !DILocation(line: 568, column: 29, scope: !1156, atomGroup: 20, atomRank: 1)
!1160 = !DILocation(line: 569, column: 9, scope: !1156)
!1161 = !DILocation(line: 569, column: 26, scope: !1162)
!1162 = distinct !DILexicalBlock(scope: !1152, file: !15, line: 569, column: 20)
!1163 = !DILocation(line: 569, column: 26, scope: !1162, atomGroup: 21, atomRank: 2)
!1164 = !DILocation(line: 569, column: 26, scope: !1162, atomGroup: 21, atomRank: 1)
!1165 = !DILocation(line: 570, column: 23, scope: !1166)
!1166 = distinct !DILexicalBlock(scope: !1167, file: !15, line: 570, column: 17)
!1167 = distinct !DILexicalBlock(scope: !1162, file: !15, line: 569, column: 35)
!1168 = !DILocation(line: 570, column: 23, scope: !1166, atomGroup: 22, atomRank: 2)
!1169 = !DILocation(line: 573, column: 26, scope: !1167)
!1170 = !DILocation(line: 570, column: 23, scope: !1166, atomGroup: 22, atomRank: 1)
!1171 = !DILocation(line: 571, column: 37, scope: !1172)
!1172 = distinct !DILexicalBlock(scope: !1166, file: !15, line: 570, column: 32)
!1173 = !DILocation(line: 571, column: 17, scope: !1172)
!1174 = !DILocation(line: 572, column: 13, scope: !1172)
!1175 = !DILocation(line: 573, column: 25, scope: !1167)
!1176 = !DILocation(line: 573, column: 13, scope: !1167)
!1177 = !DILocation(line: 574, column: 9, scope: !1167)
!1178 = !DILocation(line: 576, column: 1, scope: !963)
!1179 = !DILocation(line: 576, column: 1, scope: !963, atomGroup: 23, atomRank: 1)
!1180 = !DISubprogram(name: "EftZap_Create", scope: !15, file: !15, line: 276, type: !1181, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1181 = !DISubroutineType(types: !1182)
!1182 = !{!460, !1183}
!1183 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !988, size: 64)
!1184 = !DISubprogram(name: "EftZap_SetDelay", scope: !15, file: !15, line: 298, type: !463, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1185 = !DISubprogram(name: "EftZap_SetFadeDelay", scope: !15, file: !15, line: 299, type: !463, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1186 = !DISubprogram(name: "EftZap_SetFadeTime", scope: !15, file: !15, line: 300, type: !463, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1187 = !DISubprogram(name: "EftZap_SetFlag20000", scope: !15, file: !15, line: 301, type: !471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1188 = !DISubprogram(name: "EftZap_WarpPos", scope: !15, file: !15, line: 286, type: !479, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1189 = !DISubprogram(name: "EftZap_SetPos", scope: !15, file: !15, line: 280, type: !479, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1190 = !DISubprogram(name: "EftZap_SetSize", scope: !15, file: !15, line: 297, type: !483, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1191 = !DISubprogram(name: "EftZap_SetDir", scope: !15, file: !15, line: 292, type: !479, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1192 = !DISubprogram(name: "EftZap_Kill", scope: !15, file: !15, line: 277, type: !471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1193 = !DISubprogram(name: "EftZap_Stop", scope: !15, file: !15, line: 278, type: !471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1194 = distinct !DISubprogram(name: "EftEmit_SpawnOwn", scope: !15, file: !15, line: 579, type: !1195, scopeLine: 580, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1235, keyInstructions: true)
!1195 = !DISubroutineType(types: !1196)
!1196 = !{null, !216, !1197, !1215, !226, !226, !37, !37, !37, !22}
!1197 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1198, size: 64)
!1198 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftEmitState", file: !33, line: 196, baseType: !1199)
!1199 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftEmitState", file: !33, line: 184, size: 5728, elements: !1200)
!1200 = !{!1201, !1203, !1205, !1207, !1208, !1209, !1210, !1211, !1212, !1213, !1214}
!1201 = !DIDerivedType(tag: DW_TAG_member, name: "handle", scope: !1199, file: !33, line: 185, baseType: !1202, size: 2560)
!1202 = !DICompositeType(tag: DW_TAG_array_type, baseType: !218, size: 2560, elements: !127)
!1203 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1199, file: !33, line: 186, baseType: !1204, size: 320, offset: 2560)
!1204 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 320, elements: !224)
!1205 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !1199, file: !33, line: 187, baseType: !1206, size: 1280, offset: 2880)
!1206 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 1280, elements: !224)
!1207 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !1199, file: !33, line: 188, baseType: !1206, size: 1280, offset: 4160)
!1208 = !DIDerivedType(tag: DW_TAG_member, name: "trailWidth", scope: !1199, file: !33, line: 189, baseType: !22, size: 32, offset: 5440)
!1209 = !DIDerivedType(tag: DW_TAG_member, name: "unk2AC", scope: !1199, file: !33, line: 190, baseType: !104, size: 64, offset: 5472)
!1210 = !DIDerivedType(tag: DW_TAG_member, name: "trailTime", scope: !1199, file: !33, line: 191, baseType: !22, size: 32, offset: 5536)
!1211 = !DIDerivedType(tag: DW_TAG_member, name: "width2", scope: !1199, file: !33, line: 192, baseType: !22, size: 32, offset: 5568)
!1212 = !DIDerivedType(tag: DW_TAG_member, name: "unk2BC", scope: !1199, file: !33, line: 193, baseType: !104, size: 64, offset: 5600)
!1213 = !DIDerivedType(tag: DW_TAG_member, name: "time2", scope: !1199, file: !33, line: 194, baseType: !22, size: 32, offset: 5664)
!1214 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C8", scope: !1199, file: !33, line: 195, baseType: !172, size: 32, offset: 5696)
!1215 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1216, size: 64)
!1216 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftEmitNodes", file: !33, line: 212, baseType: !1217)
!1217 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftEmitNodes", file: !33, line: 205, size: 4736, elements: !1218)
!1218 = !{!1219, !1220, !1221, !1222, !1223, !1233}
!1219 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1217, file: !33, line: 206, baseType: !49, size: 32)
!1220 = !DIDerivedType(tag: DW_TAG_member, name: "flagsC", scope: !1217, file: !33, line: 207, baseType: !49, size: 32, offset: 32)
!1221 = !DIDerivedType(tag: DW_TAG_member, name: "fixed", scope: !1217, file: !33, line: 208, baseType: !49, size: 32, offset: 64)
!1222 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !1217, file: !33, line: 209, baseType: !37, size: 32, offset: 96)
!1223 = !DIDerivedType(tag: DW_TAG_member, name: "n", scope: !1217, file: !33, line: 210, baseType: !1224, size: 3072, offset: 128)
!1224 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1225, size: 3072, elements: !1232)
!1225 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftEmitNode", file: !33, line: 202, baseType: !1226)
!1226 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftEmitNode", file: !33, line: 198, size: 256, elements: !1227)
!1227 = !{!1228, !1229, !1231}
!1228 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !1226, file: !33, line: 199, baseType: !37, size: 32)
!1229 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !1226, file: !33, line: 200, baseType: !1230, size: 96, offset: 32)
!1230 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 96, elements: !132)
!1231 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !1226, file: !33, line: 201, baseType: !4, size: 128, offset: 128)
!1232 = !{!187, !128}
!1233 = !DIDerivedType(tag: DW_TAG_member, name: "c", scope: !1217, file: !33, line: 211, baseType: !1234, size: 1536, offset: 3200)
!1234 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1225, size: 1536, elements: !186)
!1235 = !{!1236, !1237, !1238, !1239, !1240, !1241, !1242, !1243, !1244}
!1236 = !DILocalVariable(name: "set", arg: 1, scope: !1194, file: !15, line: 579, type: !216)
!1237 = !DILocalVariable(name: "state", arg: 2, scope: !1194, file: !15, line: 579, type: !1197)
!1238 = !DILocalVariable(name: "nodes", arg: 3, scope: !1194, file: !15, line: 579, type: !1215)
!1239 = !DILocalVariable(name: "pos", arg: 4, scope: !1194, file: !15, line: 579, type: !226)
!1240 = !DILocalVariable(name: "dir", arg: 5, scope: !1194, file: !15, line: 579, type: !226)
!1241 = !DILocalVariable(name: "type", arg: 6, scope: !1194, file: !15, line: 579, type: !37)
!1242 = !DILocalVariable(name: "idx", arg: 7, scope: !1194, file: !15, line: 580, type: !37)
!1243 = !DILocalVariable(name: "flags", arg: 8, scope: !1194, file: !15, line: 580, type: !37)
!1244 = !DILocalVariable(name: "scale", arg: 9, scope: !1194, file: !15, line: 580, type: !22)
!1245 = !DILocation(line: 0, scope: !1194)
!1246 = !DILocation(line: 581, column: 53, scope: !1194)
!1247 = !DILocation(line: 581, column: 60, scope: !1194)
!1248 = !DILocation(line: 581, column: 79, scope: !1194)
!1249 = !DILocation(line: 581, column: 86, scope: !1194)
!1250 = !DILocation(line: 581, column: 67, scope: !1194)
!1251 = !DILocation(line: 581, column: 5, scope: !1194)
!1252 = !DILocation(line: 583, column: 1, scope: !1194, atomGroup: 1, atomRank: 1)
!1253 = distinct !DISubprogram(name: "EftEmit_Spawn", scope: !15, file: !15, line: 598, type: !1254, scopeLine: 599, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1256, keyInstructions: true)
!1254 = !DISubroutineType(types: !1255)
!1255 = !{null, !216, !1197, !1215, !226, !226, !37, !37, !37, !37, !37, !37, !22}
!1256 = !{!1257, !1258, !1259, !1260, !1261, !1262, !1263, !1264, !1265, !1266, !1267, !1268, !1269, !1270, !1271, !1272, !1273, !1280, !1281, !1282, !1283, !1284, !1285, !1286, !1287, !1288, !1289, !1293, !1298, !1299, !1302, !1305, !1306, !1307, !1309, !1310, !1311, !1312, !1319, !1320, !1321, !1322}
!1257 = !DILocalVariable(name: "set", arg: 1, scope: !1253, file: !15, line: 598, type: !216)
!1258 = !DILocalVariable(name: "state", arg: 2, scope: !1253, file: !15, line: 598, type: !1197)
!1259 = !DILocalVariable(name: "nodes", arg: 3, scope: !1253, file: !15, line: 598, type: !1215)
!1260 = !DILocalVariable(name: "pos", arg: 4, scope: !1253, file: !15, line: 598, type: !226)
!1261 = !DILocalVariable(name: "dir", arg: 5, scope: !1253, file: !15, line: 598, type: !226)
!1262 = !DILocalVariable(name: "objId", arg: 6, scope: !1253, file: !15, line: 598, type: !37)
!1263 = !DILocalVariable(name: "node", arg: 7, scope: !1253, file: !15, line: 599, type: !37)
!1264 = !DILocalVariable(name: "arg7", arg: 8, scope: !1253, file: !15, line: 599, type: !37)
!1265 = !DILocalVariable(name: "type", arg: 9, scope: !1253, file: !15, line: 599, type: !37)
!1266 = !DILocalVariable(name: "idx", arg: 10, scope: !1253, file: !15, line: 599, type: !37)
!1267 = !DILocalVariable(name: "flags", arg: 11, scope: !1253, file: !15, line: 599, type: !37)
!1268 = !DILocalVariable(name: "scale", arg: 12, scope: !1253, file: !15, line: 599, type: !22)
!1269 = !DILocalVariable(name: "p", scope: !1253, file: !15, line: 600, type: !4)
!1270 = !DILocalVariable(name: "off", scope: !1253, file: !15, line: 601, type: !4)
!1271 = !DILocalVariable(name: "d", scope: !1253, file: !15, line: 602, type: !4)
!1272 = !DILocalVariable(name: "up", scope: !1253, file: !15, line: 603, type: !4)
!1273 = !DILocalVariable(name: "m", scope: !1253, file: !15, line: 604, type: !1274)
!1274 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !5, line: 27, baseType: !1275)
!1275 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !5, line: 25, size: 512, elements: !1276)
!1276 = !{!1277}
!1277 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !1275, file: !5, line: 26, baseType: !1278, size: 512)
!1278 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 512, elements: !1279)
!1279 = !{!30, !30}
!1280 = !DILocalVariable(name: "half", scope: !1253, file: !15, line: 605, type: !37)
!1281 = !DILocalVariable(name: "count", scope: !1253, file: !15, line: 606, type: !37)
!1282 = !DILocalVariable(name: "slot", scope: !1253, file: !15, line: 607, type: !37)
!1283 = !DILocalVariable(name: "sel", scope: !1253, file: !15, line: 608, type: !37)
!1284 = !DILocalVariable(name: "n", scope: !1253, file: !15, line: 609, type: !37)
!1285 = !DILocalVariable(name: "def", scope: !1253, file: !15, line: 610, type: !73)
!1286 = !DILocalVariable(name: "rate", scope: !1253, file: !15, line: 611, type: !22)
!1287 = !DILocalVariable(name: "size", scope: !1253, file: !15, line: 612, type: !22)
!1288 = !DILabel(scope: !1253, name: "have_rate", file: !15, line: 651, column: 1)
!1289 = !DILocalVariable(name: "handles", scope: !1290, file: !15, line: 707, type: !1292)
!1290 = distinct !DILexicalBlock(scope: !1291, file: !15, line: 706, column: 42)
!1291 = distinct !DILexicalBlock(scope: !1253, file: !15, line: 706, column: 5)
!1292 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !218, size: 32)
!1293 = !DILocalVariable(name: "__r2l1", scope: !1294, file: !15, line: 716, type: !226)
!1294 = distinct !DILexicalBlock(scope: !1295, file: !15, line: 716, column: 14)
!1295 = distinct !DILexicalBlock(scope: !1296, file: !15, line: 715, column: 30)
!1296 = distinct !DILexicalBlock(scope: !1297, file: !15, line: 715, column: 20)
!1297 = distinct !DILexicalBlock(scope: !1290, file: !15, line: 709, column: 13)
!1298 = !DILocalVariable(name: "__r2l2", scope: !1294, file: !15, line: 716, type: !37)
!1299 = !DILocalVariable(name: "spread", scope: !1300, file: !15, line: 721, type: !22)
!1300 = distinct !DILexicalBlock(scope: !1301, file: !15, line: 720, column: 28)
!1301 = distinct !DILexicalBlock(scope: !1290, file: !15, line: 720, column: 13)
!1302 = !DILocalVariable(name: "angle", scope: !1303, file: !15, line: 726, type: !22)
!1303 = distinct !DILexicalBlock(scope: !1304, file: !15, line: 725, column: 34)
!1304 = distinct !DILexicalBlock(scope: !1300, file: !15, line: 725, column: 17)
!1305 = !DILocalVariable(name: "pitch", scope: !1303, file: !15, line: 727, type: !22)
!1306 = !DILocalVariable(name: "yaw", scope: !1303, file: !15, line: 728, type: !22)
!1307 = !DILocalVariable(name: "__r2l3", scope: !1308, file: !15, line: 733, type: !9)
!1308 = distinct !DILexicalBlock(scope: !1303, file: !15, line: 733, column: 18)
!1309 = !DILocalVariable(name: "__r2l4", scope: !1308, file: !15, line: 733, type: !9)
!1310 = !DILocalVariable(name: "__r2l5", scope: !1308, file: !15, line: 733, type: !9)
!1311 = !DILocalVariable(name: "__r2l6", scope: !1308, file: !15, line: 733, type: !226)
!1312 = !DILocalVariable(name: "total", scope: !1313, file: !15, line: 792, type: !22)
!1313 = distinct !DILexicalBlock(scope: !1314, file: !15, line: 791, column: 42)
!1314 = distinct !DILexicalBlock(scope: !1315, file: !15, line: 791, column: 17)
!1315 = distinct !DILexicalBlock(scope: !1316, file: !15, line: 790, column: 28)
!1316 = distinct !DILexicalBlock(scope: !1317, file: !15, line: 790, column: 13)
!1317 = distinct !DILexicalBlock(scope: !1318, file: !15, line: 788, column: 33)
!1318 = distinct !DILexicalBlock(scope: !1253, file: !15, line: 788, column: 9)
!1319 = !DILocalVariable(name: "first", scope: !1313, file: !15, line: 793, type: !22)
!1320 = !DILocalVariable(name: "t", scope: !1313, file: !15, line: 794, type: !22)
!1321 = !DILocalVariable(name: "dd", scope: !1313, file: !15, line: 795, type: !22)
!1322 = !DILocalVariable(name: "r", scope: !1313, file: !15, line: 796, type: !22)
!1323 = distinct !DIAssignID()
!1324 = !DILocation(line: 0, scope: !1253)
!1325 = distinct !DIAssignID()
!1326 = distinct !DIAssignID()
!1327 = distinct !DIAssignID()
!1328 = distinct !DIAssignID()
!1329 = !DILocation(line: 600, column: 5, scope: !1253)
!1330 = !DILocation(line: 601, column: 5, scope: !1253)
!1331 = !DILocation(line: 602, column: 5, scope: !1253)
!1332 = !DILocation(line: 603, column: 5, scope: !1253)
!1333 = !DILocation(line: 604, column: 5, scope: !1253)
!1334 = !DILocation(line: 609, column: 13, scope: !1253)
!1335 = !DILocation(line: 609, column: 28, scope: !1253)
!1336 = !DILocation(line: 609, column: 34, scope: !1253, atomGroup: 2, atomRank: 2)
!1337 = !DILocation(line: 610, column: 45, scope: !1253)
!1338 = !DILocation(line: 610, column: 40, scope: !1253)
!1339 = !DILocation(line: 610, column: 40, scope: !1253, atomGroup: 3, atomRank: 2)
!1340 = !DILocation(line: 614, column: 14, scope: !1341)
!1341 = distinct !DILexicalBlock(scope: !1253, file: !15, line: 614, column: 9)
!1342 = !DILocation(line: 614, column: 9, scope: !1341)
!1343 = !DILocation(line: 614, column: 21, scope: !1341)
!1344 = !DILocation(line: 614, column: 21, scope: !1341, atomGroup: 4, atomRank: 2)
!1345 = !DILocation(line: 614, column: 21, scope: !1341, atomGroup: 4, atomRank: 1)
!1346 = !DILocation(line: 615, column: 25, scope: !1347)
!1347 = distinct !DILexicalBlock(scope: !1348, file: !15, line: 615, column: 13)
!1348 = distinct !DILexicalBlock(scope: !1341, file: !15, line: 614, column: 26)
!1349 = !DILocation(line: 615, column: 25, scope: !1347, atomGroup: 5, atomRank: 2)
!1350 = !DILocation(line: 0, scope: !1347)
!1351 = !DILocation(line: 615, column: 25, scope: !1347, atomGroup: 5, atomRank: 1)
!1352 = !DILocation(line: 626, column: 16, scope: !1353)
!1353 = distinct !DILexicalBlock(scope: !1253, file: !15, line: 626, column: 9)
!1354 = !DILocation(line: 626, column: 9, scope: !1353)
!1355 = !DILocation(line: 626, column: 25, scope: !1353)
!1356 = !DILocation(line: 626, column: 25, scope: !1353, atomGroup: 11, atomRank: 2)
!1357 = !DILocation(line: 626, column: 25, scope: !1353, atomGroup: 11, atomRank: 1)
!1358 = !DILocation(line: 629, column: 12, scope: !1253)
!1359 = !DILocation(line: 629, column: 12, scope: !1253, atomGroup: 13, atomRank: 2)
!1360 = !DILocation(line: 630, column: 15, scope: !1361)
!1361 = distinct !DILexicalBlock(scope: !1253, file: !15, line: 630, column: 9)
!1362 = !DILocation(line: 630, column: 15, scope: !1361, atomGroup: 14, atomRank: 2)
!1363 = !DILocation(line: 630, column: 15, scope: !1361, atomGroup: 14, atomRank: 1)
!1364 = !DILocation(line: 632, column: 22, scope: !1365)
!1365 = distinct !DILexicalBlock(scope: !1366, file: !15, line: 632, column: 17)
!1366 = distinct !DILexicalBlock(scope: !1367, file: !15, line: 631, column: 40)
!1367 = distinct !DILexicalBlock(scope: !1368, file: !15, line: 631, column: 13)
!1368 = distinct !DILexicalBlock(scope: !1361, file: !15, line: 630, column: 24)
!1369 = !DILocation(line: 632, column: 32, scope: !1365, atomGroup: 16, atomRank: 1)
!1370 = !DILocation(line: 633, column: 26, scope: !1371)
!1371 = distinct !DILexicalBlock(scope: !1372, file: !15, line: 633, column: 21)
!1372 = distinct !DILexicalBlock(scope: !1365, file: !15, line: 632, column: 51)
!1373 = !DILocation(line: 633, column: 31, scope: !1371, atomGroup: 18, atomRank: 2)
!1374 = !DILocation(line: 633, column: 31, scope: !1371, atomGroup: 18, atomRank: 1)
!1375 = !DILocation(line: 636, column: 26, scope: !1376)
!1376 = distinct !DILexicalBlock(scope: !1372, file: !15, line: 636, column: 21)
!1377 = !DILocation(line: 636, column: 31, scope: !1376, atomGroup: 20, atomRank: 2)
!1378 = !DILocation(line: 636, column: 31, scope: !1376, atomGroup: 20, atomRank: 1)
!1379 = !DILocation(line: 639, column: 33, scope: !1372, atomGroup: 22, atomRank: 3)
!1380 = !DILocation(line: 639, column: 33, scope: !1372, atomGroup: 22, atomRank: 1)
!1381 = !DILocation(line: 640, column: 13, scope: !1372)
!1382 = !DILocation(line: 641, column: 22, scope: !1383)
!1383 = distinct !DILexicalBlock(scope: !1366, file: !15, line: 641, column: 17)
!1384 = !DILocation(line: 641, column: 27, scope: !1383, atomGroup: 23, atomRank: 2)
!1385 = !DILocation(line: 641, column: 27, scope: !1383, atomGroup: 23, atomRank: 1)
!1386 = !DILocation(line: 642, column: 29, scope: !1387)
!1387 = distinct !DILexicalBlock(scope: !1383, file: !15, line: 641, column: 33)
!1388 = !DILocation(line: 642, column: 29, scope: !1387, atomGroup: 24, atomRank: 2)
!1389 = !DILocation(line: 643, column: 26, scope: !1390, atomGroup: 25, atomRank: 2)
!1390 = distinct !DILexicalBlock(scope: !1387, file: !15, line: 643, column: 21)
!1391 = !DILocation(line: 643, column: 26, scope: !1390, atomGroup: 25, atomRank: 1)
!1392 = !DILocation(line: 650, column: 17, scope: !1253)
!1393 = !DILocation(line: 650, column: 17, scope: !1253, atomGroup: 28, atomRank: 2)
!1394 = !DILocation(line: 650, column: 5, scope: !1253)
!1395 = !DILocation(line: 651, column: 1, scope: !1253)
!1396 = !DILocation(line: 652, column: 15, scope: !1397)
!1397 = distinct !DILexicalBlock(scope: !1253, file: !15, line: 652, column: 9)
!1398 = !DILocation(line: 652, column: 15, scope: !1397, atomGroup: 29, atomRank: 2)
!1399 = !DILocation(line: 652, column: 15, scope: !1397, atomGroup: 29, atomRank: 1)
!1400 = !DILocation(line: 653, column: 18, scope: !1401)
!1401 = distinct !DILexicalBlock(scope: !1402, file: !15, line: 653, column: 13)
!1402 = distinct !DILexicalBlock(scope: !1397, file: !15, line: 652, column: 24)
!1403 = !DILocation(line: 653, column: 23, scope: !1401, atomGroup: 30, atomRank: 2)
!1404 = !DILocation(line: 653, column: 23, scope: !1401, atomGroup: 30, atomRank: 1)
!1405 = !DILocation(line: 657, column: 18, scope: !1253)
!1406 = !DILocation(line: 657, column: 18, scope: !1253, atomGroup: 32, atomRank: 3)
!1407 = !DILocation(line: 0, scope: !1408)
!1408 = distinct !DILexicalBlock(scope: !1253, file: !15, line: 657, column: 29)
!1409 = !DILocation(line: 657, column: 5, scope: !1253, atomGroup: 32, atomRank: 1)
!1410 = !DILocation(line: 659, column: 36, scope: !1408, atomGroup: 33, atomRank: 2)
!1411 = !DILocation(line: 660, column: 9, scope: !1408, atomGroup: 34, atomRank: 1)
!1412 = !DILocation(line: 662, column: 38, scope: !1408)
!1413 = !DILocation(line: 662, column: 36, scope: !1408, atomGroup: 35, atomRank: 2)
!1414 = !DILocation(line: 663, column: 9, scope: !1408, atomGroup: 36, atomRank: 1)
!1415 = !DILocation(line: 665, column: 60, scope: !1408)
!1416 = !DILocation(line: 665, column: 38, scope: !1408)
!1417 = !DILocation(line: 665, column: 36, scope: !1408, atomGroup: 37, atomRank: 2)
!1418 = !DILocation(line: 666, column: 9, scope: !1408, atomGroup: 38, atomRank: 1)
!1419 = !DILocation(line: 668, column: 36, scope: !1408, atomGroup: 39, atomRank: 2)
!1420 = !DILocation(line: 669, column: 9, scope: !1408, atomGroup: 40, atomRank: 1)
!1421 = !DILocation(line: 671, column: 18, scope: !1253)
!1422 = !DILocation(line: 671, column: 18, scope: !1253, atomGroup: 41, atomRank: 3)
!1423 = !DILocation(line: 671, column: 5, scope: !1253, atomGroup: 41, atomRank: 1)
!1424 = !DILocation(line: 673, column: 9, scope: !1425)
!1425 = distinct !DILexicalBlock(scope: !1253, file: !15, line: 671, column: 27)
!1426 = !DILocation(line: 674, column: 9, scope: !1425, atomGroup: 42, atomRank: 1)
!1427 = !DILocation(line: 676, column: 9, scope: !1425)
!1428 = !DILocation(line: 677, column: 9, scope: !1425)
!1429 = !DILocation(line: 678, column: 9, scope: !1425, atomGroup: 43, atomRank: 1)
!1430 = !DILocation(line: 680, column: 9, scope: !1425)
!1431 = !DILocation(line: 681, column: 18, scope: !1432)
!1432 = distinct !DILexicalBlock(scope: !1425, file: !15, line: 681, column: 13)
!1433 = !DILocation(line: 681, column: 20, scope: !1432, atomGroup: 44, atomRank: 2)
!1434 = !DILocation(line: 681, column: 20, scope: !1432, atomGroup: 44, atomRank: 1)
!1435 = !DILocation(line: 682, column: 13, scope: !1436)
!1436 = distinct !DILexicalBlock(scope: !1432, file: !15, line: 681, column: 41)
!1437 = !DILocation(line: 683, column: 9, scope: !1436)
!1438 = !DILocation(line: 684, column: 9, scope: !1425)
!1439 = !DILocation(line: 685, column: 9, scope: !1425)
!1440 = !DILocation(line: 686, column: 9, scope: !1425, atomGroup: 45, atomRank: 1)
!1441 = !DILocation(line: 688, column: 9, scope: !1425)
!1442 = !DILocation(line: 689, column: 18, scope: !1443)
!1443 = distinct !DILexicalBlock(scope: !1425, file: !15, line: 689, column: 13)
!1444 = !DILocation(line: 689, column: 20, scope: !1443, atomGroup: 46, atomRank: 2)
!1445 = !DILocation(line: 689, column: 20, scope: !1443, atomGroup: 46, atomRank: 1)
!1446 = !DILocation(line: 690, column: 13, scope: !1447)
!1447 = distinct !DILexicalBlock(scope: !1443, file: !15, line: 689, column: 41)
!1448 = !DILocation(line: 691, column: 9, scope: !1447)
!1449 = !DILocation(line: 692, column: 9, scope: !1425)
!1450 = !DILocation(line: 693, column: 9, scope: !1425)
!1451 = !DILocation(line: 694, column: 9, scope: !1425)
!1452 = !DILocation(line: 695, column: 9, scope: !1425, atomGroup: 47, atomRank: 1)
!1453 = !DILocation(line: 697, column: 9, scope: !1425)
!1454 = !DILocation(line: 698, column: 9, scope: !1425, atomGroup: 48, atomRank: 1)
!1455 = !DILocation(line: 700, column: 9, scope: !1425)
!1456 = !DILocation(line: 701, column: 9, scope: !1425, atomGroup: 49, atomRank: 1)
!1457 = !DILocation(line: 703, column: 16, scope: !1458)
!1458 = distinct !DILexicalBlock(scope: !1253, file: !15, line: 703, column: 9)
!1459 = !DILocation(line: 703, column: 36, scope: !1458)
!1460 = !DILocation(line: 703, column: 27, scope: !1458)
!1461 = !DILocation(line: 703, column: 22, scope: !1458)
!1462 = !DILocation(line: 703, column: 22, scope: !1458, atomGroup: 50, atomRank: 2)
!1463 = !DILocation(line: 706, column: 5, scope: !1253, atomGroup: 124, atomRank: 1)
!1464 = !DILocation(line: 707, column: 52, scope: !1290, atomGroup: 55, atomRank: 3)
!1465 = !DILocation(line: 0, scope: !1290)
!1466 = !DILocation(line: 709, column: 18, scope: !1297, atomGroup: 56, atomRank: 1)
!1467 = !DILocation(line: 710, column: 22, scope: !1468)
!1468 = distinct !DILexicalBlock(scope: !1469, file: !15, line: 710, column: 17)
!1469 = distinct !DILexicalBlock(scope: !1297, file: !15, line: 709, column: 24)
!1470 = !DILocation(line: 710, column: 28, scope: !1468)
!1471 = !DILocation(line: 710, column: 28, scope: !1468, atomGroup: 57, atomRank: 2)
!1472 = !DILocation(line: 710, column: 28, scope: !1468, atomGroup: 57, atomRank: 1)
!1473 = !DILocation(line: 711, column: 17, scope: !1474)
!1474 = distinct !DILexicalBlock(scope: !1468, file: !15, line: 710, column: 33)
!1475 = !DILocation(line: 712, column: 13, scope: !1474)
!1476 = !DILocation(line: 713, column: 32, scope: !1477)
!1477 = distinct !DILexicalBlock(scope: !1468, file: !15, line: 712, column: 20)
!1478 = !DILocation(line: 713, column: 53, scope: !1477)
!1479 = !DILocation(line: 713, column: 17, scope: !1477)
!1480 = !DILocation(line: 715, column: 24, scope: !1296, atomGroup: 58, atomRank: 1)
!1481 = !DILocation(line: 0, scope: !1294)
!1482 = !DILocation(line: 716, column: 65, scope: !1294, atomGroup: 60, atomRank: 2)
!1483 = !DILocation(line: 716, column: 102, scope: !1294)
!1484 = !DILocation(line: 717, column: 9, scope: !1295)
!1485 = !DILocation(line: 718, column: 13, scope: !1486)
!1486 = distinct !DILexicalBlock(scope: !1296, file: !15, line: 717, column: 16)
!1487 = !DILocation(line: 720, column: 19, scope: !1301, atomGroup: 61, atomRank: 1)
!1488 = !DILocation(line: 723, column: 13, scope: !1300)
!1489 = !DILocation(line: 724, column: 27, scope: !1300, atomGroup: 62, atomRank: 2)
!1490 = !DILocation(line: 0, scope: !1300)
!1491 = !DILocation(line: 725, column: 24, scope: !1304, atomGroup: 63, atomRank: 2)
!1492 = !DILocation(line: 725, column: 24, scope: !1304, atomGroup: 63, atomRank: 1)
!1493 = !DILocation(line: 726, column: 29, scope: !1303)
!1494 = !DILocation(line: 726, column: 41, scope: !1303)
!1495 = !DILocation(line: 726, column: 55, scope: !1303, atomGroup: 64, atomRank: 2)
!1496 = !DILocation(line: 0, scope: !1303)
!1497 = !DILocation(line: 730, column: 35, scope: !1498, atomGroup: 65, atomRank: 2)
!1498 = distinct !DILexicalBlock(scope: !1303, file: !15, line: 730, column: 21)
!1499 = !DILocation(line: 730, column: 35, scope: !1498, atomGroup: 65, atomRank: 1)
!1500 = !DILocation(line: 0, scope: !1308)
!1501 = !DILocation(line: 733, column: 83, scope: !1308)
!1502 = !DILocation(line: 733, column: 95, scope: !1308)
!1503 = !DILocation(line: 733, column: 80, scope: !1308, atomGroup: 68, atomRank: 2)
!1504 = !DILocation(line: 733, column: 172, scope: !1308)
!1505 = !DILocation(line: 734, column: 17, scope: !1303)
!1506 = !DILocation(line: 735, column: 17, scope: !1303)
!1507 = !DILocation(line: 736, column: 17, scope: !1303)
!1508 = !DILocation(line: 737, column: 42, scope: !1303)
!1509 = !DILocation(line: 737, column: 36, scope: !1303)
!1510 = !DILocation(line: 737, column: 25, scope: !1303, atomGroup: 71, atomRank: 2)
!1511 = !DILocation(line: 738, column: 40, scope: !1303)
!1512 = !DILocation(line: 738, column: 48, scope: !1303)
!1513 = !DILocation(line: 738, column: 23, scope: !1303, atomGroup: 72, atomRank: 2)
!1514 = !DILocation(line: 739, column: 17, scope: !1303)
!1515 = !DILocation(line: 740, column: 17, scope: !1303)
!1516 = !DILocation(line: 741, column: 17, scope: !1303)
!1517 = !DILocation(line: 742, column: 17, scope: !1303)
!1518 = !DILocation(line: 743, column: 17, scope: !1303)
!1519 = !DILocation(line: 744, column: 13, scope: !1303)
!1520 = !DILocation(line: 746, column: 9, scope: !1290, atomGroup: 73, atomRank: 1)
!1521 = !DILocation(line: 748, column: 13, scope: !1522)
!1522 = distinct !DILexicalBlock(scope: !1290, file: !15, line: 746, column: 23)
!1523 = !DILocation(line: 749, column: 13, scope: !1522, atomGroup: 74, atomRank: 1)
!1524 = !DILocation(line: 751, column: 13, scope: !1522)
!1525 = !DILocation(line: 752, column: 13, scope: !1522, atomGroup: 75, atomRank: 1)
!1526 = !DILocation(line: 754, column: 13, scope: !1522)
!1527 = !DILocation(line: 755, column: 13, scope: !1522, atomGroup: 76, atomRank: 1)
!1528 = !DILocation(line: 757, column: 13, scope: !1522)
!1529 = !DILocation(line: 758, column: 13, scope: !1522, atomGroup: 77, atomRank: 1)
!1530 = !DILocation(line: 760, column: 13, scope: !1522)
!1531 = !DILocation(line: 761, column: 13, scope: !1522, atomGroup: 78, atomRank: 1)
!1532 = !DILocation(line: 763, column: 13, scope: !1522)
!1533 = !DILocation(line: 764, column: 13, scope: !1522, atomGroup: 79, atomRank: 1)
!1534 = !DILocation(line: 766, column: 13, scope: !1522)
!1535 = !DILocation(line: 767, column: 13, scope: !1522, atomGroup: 80, atomRank: 1)
!1536 = !DILocation(line: 769, column: 13, scope: !1522)
!1537 = !DILocation(line: 770, column: 13, scope: !1522, atomGroup: 81, atomRank: 1)
!1538 = !DILocation(line: 772, column: 13, scope: !1522)
!1539 = !DILocation(line: 773, column: 13, scope: !1522, atomGroup: 82, atomRank: 1)
!1540 = !DILocation(line: 775, column: 13, scope: !1522)
!1541 = !DILocation(line: 776, column: 13, scope: !1522, atomGroup: 83, atomRank: 1)
!1542 = !DILocation(line: 778, column: 13, scope: !1522)
!1543 = !DILocation(line: 779, column: 13, scope: !1522, atomGroup: 84, atomRank: 1)
!1544 = !DILocation(line: 706, column: 25, scope: !1291, atomGroup: 53, atomRank: 1)
!1545 = !DILocation(line: 706, column: 5, scope: !1253, atomGroup: 54, atomRank: 1)
!1546 = distinct !{!1546, !1547, !1548}
!1547 = !DILocation(line: 706, column: 5, scope: !1253)
!1548 = !DILocation(line: 781, column: 5, scope: !1253)
!1549 = !DILocation(line: 788, column: 9, scope: !1318)
!1550 = !DILocation(line: 782, column: 15, scope: !1551, atomGroup: 87, atomRank: 1)
!1551 = distinct !DILexicalBlock(scope: !1253, file: !15, line: 782, column: 9)
!1552 = !DILocation(line: 788, column: 25, scope: !1318)
!1553 = !DILocation(line: 785, column: 15, scope: !1554, atomGroup: 89, atomRank: 1)
!1554 = distinct !DILexicalBlock(scope: !1253, file: !15, line: 785, column: 9)
!1555 = !DILocation(line: 788, column: 25, scope: !1318, atomGroup: 91, atomRank: 2)
!1556 = !DILocation(line: 788, column: 25, scope: !1318, atomGroup: 91, atomRank: 1)
!1557 = !DILocation(line: 789, column: 21, scope: !1317)
!1558 = !DILocation(line: 789, column: 16, scope: !1317, atomGroup: 92, atomRank: 2)
!1559 = !DILocation(line: 790, column: 19, scope: !1316)
!1560 = !DILocation(line: 790, column: 19, scope: !1316, atomGroup: 93, atomRank: 2)
!1561 = !DILocation(line: 790, column: 19, scope: !1316, atomGroup: 93, atomRank: 1)
!1562 = !DILocation(line: 791, column: 31, scope: !1314)
!1563 = !DILocation(line: 791, column: 24, scope: !1314, atomGroup: 94, atomRank: 2)
!1564 = !DILocation(line: 791, column: 24, scope: !1314, atomGroup: 94, atomRank: 1)
!1565 = !DILocation(line: 792, column: 44, scope: !1313, atomGroup: 95, atomRank: 2)
!1566 = !DILocation(line: 0, scope: !1313)
!1567 = !DILocation(line: 798, column: 38, scope: !1313)
!1568 = !DILocation(line: 798, column: 31, scope: !1313, atomGroup: 96, atomRank: 2)
!1569 = !DILocation(line: 799, column: 28, scope: !1313)
!1570 = !DILocation(line: 799, column: 21, scope: !1313)
!1571 = !DILocation(line: 799, column: 36, scope: !1313, atomGroup: 97, atomRank: 2)
!1572 = !DILocation(line: 800, column: 32, scope: !1313, atomGroup: 98, atomRank: 1)
!1573 = !DILocation(line: 801, column: 23, scope: !1574, atomGroup: 99, atomRank: 2)
!1574 = distinct !DILexicalBlock(scope: !1313, file: !15, line: 801, column: 21)
!1575 = !DILocation(line: 801, column: 23, scope: !1574, atomGroup: 99, atomRank: 1)
!1576 = !DILocation(line: 802, column: 27, scope: !1577, atomGroup: 100, atomRank: 2)
!1577 = distinct !DILexicalBlock(scope: !1574, file: !15, line: 801, column: 32)
!1578 = !DILocation(line: 803, column: 31, scope: !1577)
!1579 = !DILocation(line: 803, column: 45, scope: !1577)
!1580 = !DILocation(line: 803, column: 38, scope: !1577, atomGroup: 101, atomRank: 2)
!1581 = !DILocation(line: 804, column: 56, scope: !1577)
!1582 = !DILocation(line: 804, column: 51, scope: !1577, atomGroup: 102, atomRank: 2)
!1583 = !DILocation(line: 804, column: 28, scope: !1577)
!1584 = !DILocation(line: 804, column: 21, scope: !1577)
!1585 = !DILocation(line: 804, column: 37, scope: !1577, atomGroup: 102, atomRank: 1)
!1586 = !DILocation(line: 805, column: 41, scope: !1587, atomGroup: 103, atomRank: 2)
!1587 = distinct !DILexicalBlock(scope: !1577, file: !15, line: 805, column: 25)
!1588 = !DILocation(line: 805, column: 41, scope: !1587, atomGroup: 103, atomRank: 1)
!1589 = !DILocation(line: 806, column: 41, scope: !1590, atomGroup: 104, atomRank: 1)
!1590 = distinct !DILexicalBlock(scope: !1587, file: !15, line: 805, column: 51)
!1591 = !DILocation(line: 807, column: 21, scope: !1590)
!1592 = !DILocation(line: 808, column: 30, scope: !1593, atomGroup: 105, atomRank: 2)
!1593 = distinct !DILexicalBlock(scope: !1574, file: !15, line: 808, column: 28)
!1594 = !DILocation(line: 808, column: 30, scope: !1593, atomGroup: 105, atomRank: 1)
!1595 = !DILocation(line: 809, column: 28, scope: !1596)
!1596 = distinct !DILexicalBlock(scope: !1593, file: !15, line: 808, column: 39)
!1597 = !DILocation(line: 809, column: 46, scope: !1596)
!1598 = !DILocation(line: 809, column: 37, scope: !1596, atomGroup: 106, atomRank: 2)
!1599 = !DILocation(line: 810, column: 31, scope: !1596)
!1600 = !DILocation(line: 810, column: 45, scope: !1596)
!1601 = !DILocation(line: 810, column: 38, scope: !1596, atomGroup: 107, atomRank: 2)
!1602 = !DILocation(line: 811, column: 56, scope: !1596)
!1603 = !DILocation(line: 811, column: 51, scope: !1596, atomGroup: 108, atomRank: 2)
!1604 = !DILocation(line: 811, column: 28, scope: !1596)
!1605 = !DILocation(line: 811, column: 21, scope: !1596)
!1606 = !DILocation(line: 811, column: 37, scope: !1596, atomGroup: 108, atomRank: 1)
!1607 = !DILocation(line: 812, column: 41, scope: !1608, atomGroup: 109, atomRank: 2)
!1608 = distinct !DILexicalBlock(scope: !1596, file: !15, line: 812, column: 25)
!1609 = !DILocation(line: 812, column: 41, scope: !1608, atomGroup: 109, atomRank: 1)
!1610 = !DILocation(line: 813, column: 41, scope: !1611, atomGroup: 110, atomRank: 1)
!1611 = distinct !DILexicalBlock(scope: !1608, file: !15, line: 812, column: 51)
!1612 = !DILocation(line: 814, column: 21, scope: !1611)
!1613 = !DILocation(line: 816, column: 44, scope: !1614)
!1614 = distinct !DILexicalBlock(scope: !1593, file: !15, line: 815, column: 24)
!1615 = !DILocation(line: 816, column: 44, scope: !1614, atomGroup: 111, atomRank: 2)
!1616 = !DILocation(line: 816, column: 28, scope: !1614)
!1617 = !DILocation(line: 816, column: 21, scope: !1614)
!1618 = !DILocation(line: 816, column: 37, scope: !1614, atomGroup: 111, atomRank: 1)
!1619 = !DILocation(line: 819, column: 41, scope: !1620)
!1620 = distinct !DILexicalBlock(scope: !1314, file: !15, line: 818, column: 20)
!1621 = !DILocation(line: 819, column: 24, scope: !1620)
!1622 = !DILocation(line: 819, column: 17, scope: !1620)
!1623 = !DILocation(line: 819, column: 33, scope: !1620)
!1624 = !DILocation(line: 819, column: 33, scope: !1620, atomGroup: 112, atomRank: 2)
!1625 = !DILocation(line: 819, column: 33, scope: !1620, atomGroup: 112, atomRank: 1)
!1626 = !DILocation(line: 820, column: 26, scope: !1627)
!1627 = distinct !DILexicalBlock(scope: !1620, file: !15, line: 820, column: 21)
!1628 = !DILocation(line: 820, column: 33, scope: !1627, atomGroup: 113, atomRank: 2)
!1629 = !DILocation(line: 820, column: 33, scope: !1627, atomGroup: 113, atomRank: 1)
!1630 = !DILocation(line: 821, column: 39, scope: !1631)
!1631 = distinct !DILexicalBlock(scope: !1632, file: !15, line: 821, column: 25)
!1632 = distinct !DILexicalBlock(scope: !1627, file: !15, line: 820, column: 44)
!1633 = !DILocation(line: 821, column: 32, scope: !1631, atomGroup: 114, atomRank: 2)
!1634 = !DILocation(line: 821, column: 32, scope: !1631, atomGroup: 114, atomRank: 1)
!1635 = !DILocation(line: 822, column: 41, scope: !1636, atomGroup: 115, atomRank: 2)
!1636 = distinct !DILexicalBlock(scope: !1637, file: !15, line: 822, column: 29)
!1637 = distinct !DILexicalBlock(scope: !1631, file: !15, line: 821, column: 50)
!1638 = !DILocation(line: 822, column: 41, scope: !1636, atomGroup: 115, atomRank: 1)
!1639 = !DILocation(line: 823, column: 45, scope: !1640, atomGroup: 116, atomRank: 1)
!1640 = distinct !DILexicalBlock(scope: !1636, file: !15, line: 822, column: 60)
!1641 = !DILocation(line: 824, column: 25, scope: !1640)
!1642 = !DILocation(line: 825, column: 47, scope: !1643, atomGroup: 117, atomRank: 2)
!1643 = distinct !DILexicalBlock(scope: !1631, file: !15, line: 825, column: 32)
!1644 = !DILocation(line: 825, column: 47, scope: !1643, atomGroup: 117, atomRank: 1)
!1645 = !DILocation(line: 826, column: 45, scope: !1646, atomGroup: 118, atomRank: 2)
!1646 = distinct !DILexicalBlock(scope: !1647, file: !15, line: 826, column: 29)
!1647 = distinct !DILexicalBlock(scope: !1643, file: !15, line: 825, column: 57)
!1648 = !DILocation(line: 826, column: 45, scope: !1646, atomGroup: 118, atomRank: 1)
!1649 = !DILocation(line: 829, column: 45, scope: !1650, atomGroup: 120, atomRank: 2)
!1650 = distinct !DILexicalBlock(scope: !1647, file: !15, line: 829, column: 29)
!1651 = !DILocation(line: 837, column: 1, scope: !1253)
!1652 = !DILocation(line: 829, column: 45, scope: !1650, atomGroup: 120, atomRank: 1)
!1653 = !DILocation(line: 837, column: 1, scope: !1253, atomGroup: 122, atomRank: 1)
!1654 = !DISubprogram(name: "BtlCharApi_ObjGetParamFlags0", scope: !15, file: !15, line: 42, type: !1655, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1655 = !DISubroutineType(types: !1656)
!1656 = !{!37, !37}
!1657 = !DISubprogram(name: "BtlCharApi_GetOpponentObjId", scope: !15, file: !15, line: 41, type: !1655, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1658 = !DISubprogram(name: "BtlScene_GetCharScale", scope: !15, file: !15, line: 44, type: !1659, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1659 = !DISubroutineType(types: !1660)
!1660 = !{!22, !37}
!1661 = !DISubprogram(name: "Vec3_Scale", scope: !15, file: !15, line: 29, type: !1662, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1662 = !DISubroutineType(types: !1663)
!1663 = !{null, !226, !226, !22}
!1664 = !DISubprogram(name: "Vec4_Set", scope: !15, file: !15, line: 24, type: !1665, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1665 = !DISubroutineType(types: !1666)
!1666 = !{null, !226, !22, !22, !22, !22}
!1667 = !DISubprogram(name: "Vec3_Cross", scope: !15, file: !15, line: 30, type: !1668, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1668 = !DISubroutineType(types: !1669)
!1669 = !{null, !226, !226, !226}
!1670 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !15, file: !15, line: 43, type: !1671, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1671 = !DISubroutineType(types: !1672)
!1672 = !{null, !37, !37, !226}
!1673 = !DISubprogram(name: "Port_Rand", scope: !15, file: !15, line: 19, type: !1674, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1674 = !DISubroutineType(types: !1675)
!1675 = !{!37}
!1676 = !DISubprogram(name: "Vec3_Set", scope: !15, file: !15, line: 36, type: !1677, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1677 = !DISubroutineType(types: !1678)
!1678 = !{null, !226, !22, !22, !22}
!1679 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !15, file: !15, line: 33, type: !1680, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1680 = !DISubroutineType(types: !1681)
!1681 = !{null, !1682}
!1682 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1274, size: 64)
!1683 = !DISubprogram(name: "Mtx_RotateZ", scope: !15, file: !15, line: 37, type: !1684, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1684 = !DISubroutineType(types: !1685)
!1685 = !{null, !1682, !1682, !22}
!1686 = !DISubprogram(name: "Mtx_MulVec4", scope: !15, file: !15, line: 34, type: !1687, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1687 = !DISubroutineType(types: !1688)
!1688 = !{null, !226, !1682, !226}
!1689 = !DISubprogram(name: "Port_asinf", scope: !15, file: !15, line: 20, type: !1690, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1690 = !DISubroutineType(types: !1691)
!1691 = !{!9, !22}
!1692 = !DISubprogram(name: "Port_atan2f", scope: !15, file: !15, line: 21, type: !1693, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1693 = !DISubroutineType(types: !1694)
!1694 = !{!9, !22, !22}
!1695 = !DISubprogram(name: "Mtx_RotateX", scope: !15, file: !15, line: 38, type: !1684, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1696 = !DISubprogram(name: "Mtx_RotateY", scope: !15, file: !15, line: 39, type: !1684, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1697 = !DISubprogram(name: "Vec3_Add", scope: !15, file: !15, line: 27, type: !1668, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1698 = !DISubprogram(name: "EftEmit_SpawnType0", scope: !15, file: !15, line: 130, type: !1699, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1699 = !DISubroutineType(types: !1700)
!1700 = !{null, !216, !217, !37, !37, !37, !37, !226, !22, !22, !22, !226}
!1701 = !DISubprogram(name: "EftEmit_SpawnType2", scope: !15, file: !15, line: 131, type: !1702, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1702 = !DISubroutineType(types: !1703)
!1703 = !{null, !216, !217, !37, !37, !37, !37, !226, !226, !22, !22, !22}
!1704 = !DISubprogram(name: "EftEmit_SpawnType16", scope: !15, file: !15, line: 132, type: !1702, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1705 = !DISubprogram(name: "EftEmit_SpawnType17", scope: !15, file: !15, line: 133, type: !1706, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1706 = !DISubroutineType(types: !1707)
!1707 = !{null, !216, !217, !37, !37, !37, !37, !37, !226, !226, !226, !22, !22, !22}
!1708 = !DISubprogram(name: "EftEmit_SpawnType18", scope: !15, file: !15, line: 134, type: !1709, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1709 = !DISubroutineType(types: !1710)
!1710 = !{null, !216, !217, !37, !37, !37, !37, !37, !226, !226, !22, !22, !22}
!1711 = !DISubprogram(name: "EftEmit_SpawnType14", scope: !15, file: !15, line: 135, type: !1702, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1712 = !DISubprogram(name: "EftEmit_SpawnType5", scope: !15, file: !15, line: 136, type: !1702, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1713 = distinct !DISubprogram(name: "EftEmit_MarkCond", scope: !15, file: !15, line: 842, type: !1714, scopeLine: 842, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1716, keyInstructions: true)
!1714 = !DISubroutineType(types: !1715)
!1715 = !{null, !37, !37, !216, !1197}
!1716 = !{!1717, !1718, !1719, !1720, !1721, !1722, !1723, !1724, !1725, !1726, !1733, !1734, !1737}
!1717 = !DILocalVariable(name: "objId", arg: 1, scope: !1713, file: !15, line: 842, type: !37)
!1718 = !DILocalVariable(name: "extra", arg: 2, scope: !1713, file: !15, line: 842, type: !37)
!1719 = !DILocalVariable(name: "set", arg: 3, scope: !1713, file: !15, line: 842, type: !216)
!1720 = !DILocalVariable(name: "state", arg: 4, scope: !1713, file: !15, line: 842, type: !1197)
!1721 = !DILocalVariable(name: "mask", scope: !1713, file: !15, line: 843, type: !49)
!1722 = !DILocalVariable(name: "half", scope: !1713, file: !15, line: 844, type: !37)
!1723 = !DILocalVariable(name: "type", scope: !1713, file: !15, line: 845, type: !37)
!1724 = !DILocalVariable(name: "i", scope: !1713, file: !15, line: 846, type: !37)
!1725 = !DILocalVariable(name: "hdr", scope: !1713, file: !15, line: 847, type: !44)
!1726 = !DILocalVariable(name: "grp", scope: !1727, file: !15, line: 869, type: !241)
!1727 = distinct !DILexicalBlock(scope: !1728, file: !15, line: 868, column: 42)
!1728 = distinct !DILexicalBlock(scope: !1729, file: !15, line: 868, column: 17)
!1729 = distinct !DILexicalBlock(scope: !1730, file: !15, line: 867, column: 43)
!1730 = distinct !DILexicalBlock(scope: !1731, file: !15, line: 867, column: 9)
!1731 = distinct !DILexicalBlock(scope: !1732, file: !15, line: 866, column: 38)
!1732 = distinct !DILexicalBlock(scope: !1713, file: !15, line: 866, column: 5)
!1733 = !DILocalVariable(name: "gd", scope: !1727, file: !15, line: 870, type: !116)
!1734 = !DILocalVariable(name: "n", scope: !1735, file: !15, line: 877, type: !37)
!1735 = distinct !DILexicalBlock(scope: !1736, file: !15, line: 876, column: 49)
!1736 = distinct !DILexicalBlock(scope: !1727, file: !15, line: 876, column: 17)
!1737 = !DILocalVariable(name: "def", scope: !1735, file: !15, line: 878, type: !73)
!1738 = !DILocation(line: 0, scope: !1713)
!1739 = !DILocation(line: 849, column: 12, scope: !1713)
!1740 = !DILocation(line: 849, column: 39, scope: !1713, atomGroup: 1, atomRank: 3)
!1741 = !DILocation(line: 849, column: 39, scope: !1713, atomGroup: 1, atomRank: 2)
!1742 = !DILocation(line: 850, column: 9, scope: !1743)
!1743 = distinct !DILexicalBlock(scope: !1713, file: !15, line: 850, column: 9)
!1744 = !DILocation(line: 850, column: 9, scope: !1743, atomGroup: 2, atomRank: 2)
!1745 = !DILocation(line: 850, column: 9, scope: !1743, atomGroup: 2, atomRank: 1)
!1746 = !DILocation(line: 853, column: 9, scope: !1747)
!1747 = distinct !DILexicalBlock(scope: !1713, file: !15, line: 853, column: 9)
!1748 = !DILocation(line: 853, column: 9, scope: !1747, atomGroup: 4, atomRank: 2)
!1749 = !DILocation(line: 853, column: 9, scope: !1747, atomGroup: 4, atomRank: 1)
!1750 = !DILocation(line: 856, column: 9, scope: !1751)
!1751 = distinct !DILexicalBlock(scope: !1713, file: !15, line: 856, column: 9)
!1752 = !DILocation(line: 856, column: 9, scope: !1751, atomGroup: 6, atomRank: 2)
!1753 = !DILocation(line: 856, column: 9, scope: !1751, atomGroup: 6, atomRank: 1)
!1754 = !DILocation(line: 859, column: 9, scope: !1755)
!1755 = distinct !DILexicalBlock(scope: !1713, file: !15, line: 859, column: 9)
!1756 = !DILocation(line: 859, column: 9, scope: !1755, atomGroup: 8, atomRank: 2)
!1757 = !DILocation(line: 859, column: 9, scope: !1755, atomGroup: 8, atomRank: 1)
!1758 = !DILocation(line: 862, column: 9, scope: !1759, atomGroup: 10, atomRank: 2)
!1759 = distinct !DILexicalBlock(scope: !1713, file: !15, line: 862, column: 9)
!1760 = !DILocation(line: 862, column: 9, scope: !1759, atomGroup: 10, atomRank: 1)
!1761 = !DILocation(line: 865, column: 16, scope: !1713, atomGroup: 12, atomRank: 2)
!1762 = !DILocation(line: 867, column: 9, scope: !1731, atomGroup: 128, atomRank: 1)
!1763 = !DILocation(line: 868, column: 22, scope: !1728)
!1764 = !DILocation(line: 868, column: 32, scope: !1728)
!1765 = !DILocation(line: 868, column: 27, scope: !1728)
!1766 = !DILocation(line: 868, column: 27, scope: !1728, atomGroup: 19, atomRank: 2)
!1767 = !DILocation(line: 868, column: 27, scope: !1728, atomGroup: 19, atomRank: 1)
!1768 = !DILocation(line: 869, column: 54, scope: !1727, atomGroup: 20, atomRank: 3)
!1769 = !DILocation(line: 869, column: 53, scope: !1727, atomGroup: 20, atomRank: 2)
!1770 = !DILocation(line: 0, scope: !1727)
!1771 = !DILocation(line: 870, column: 60, scope: !1727, atomGroup: 21, atomRank: 2)
!1772 = !DILocation(line: 873, column: 24, scope: !1773, atomGroup: 22, atomRank: 2)
!1773 = distinct !DILexicalBlock(scope: !1727, file: !15, line: 873, column: 21)
!1774 = !DILocation(line: 873, column: 24, scope: !1773, atomGroup: 22, atomRank: 1)
!1775 = !DILocation(line: 876, column: 37, scope: !1736)
!1776 = !DILocation(line: 876, column: 31, scope: !1736, atomGroup: 125, atomRank: 1)
!1777 = !DILocation(line: 876, column: 17, scope: !1727, atomGroup: 126, atomRank: 1)
!1778 = !DILocation(line: 877, column: 34, scope: !1735)
!1779 = !DILocation(line: 877, column: 29, scope: !1735)
!1780 = !DILocation(line: 877, column: 40, scope: !1735, atomGroup: 27, atomRank: 2)
!1781 = !DILocation(line: 0, scope: !1735)
!1782 = !DILocation(line: 878, column: 61, scope: !1735)
!1783 = !DILocation(line: 878, column: 56, scope: !1735)
!1784 = !DILocation(line: 878, column: 56, scope: !1735, atomGroup: 28, atomRank: 2)
!1785 = !DILocation(line: 880, column: 31, scope: !1786)
!1786 = distinct !DILexicalBlock(scope: !1735, file: !15, line: 880, column: 25)
!1787 = !DILocation(line: 880, column: 38, scope: !1786)
!1788 = !DILocation(line: 880, column: 38, scope: !1786, atomGroup: 29, atomRank: 2)
!1789 = !DILocation(line: 880, column: 43, scope: !1786, atomGroup: 29, atomRank: 1)
!1790 = !DILocation(line: 880, column: 65, scope: !1786)
!1791 = !DILocation(line: 880, column: 60, scope: !1786)
!1792 = !DILocation(line: 880, column: 57, scope: !1786)
!1793 = !DILocation(line: 880, column: 52, scope: !1786)
!1794 = !DILocation(line: 880, column: 52, scope: !1786, atomGroup: 30, atomRank: 2)
!1795 = !DILocation(line: 880, column: 43, scope: !1786, atomGroup: 30, atomRank: 1)
!1796 = !DILocation(line: 881, column: 25, scope: !1797)
!1797 = distinct !DILexicalBlock(scope: !1786, file: !15, line: 880, column: 73)
!1798 = !DILocation(line: 881, column: 41, scope: !1797)
!1799 = !DILocation(line: 881, column: 41, scope: !1797, atomGroup: 31, atomRank: 3)
!1800 = !DILocation(line: 881, column: 41, scope: !1797, atomGroup: 31, atomRank: 1)
!1801 = !DILocation(line: 882, column: 21, scope: !1797)
!1802 = !DILocation(line: 876, column: 45, scope: !1736, atomGroup: 32, atomRank: 2)
!1803 = !DILocation(line: 876, column: 33, scope: !1736)
!1804 = !DILocation(line: 876, column: 31, scope: !1736, atomGroup: 25, atomRank: 1)
!1805 = !DILocation(line: 876, column: 17, scope: !1727, atomGroup: 26, atomRank: 1)
!1806 = distinct !{!1806, !1807, !1808}
!1807 = !DILocation(line: 876, column: 17, scope: !1727)
!1808 = !DILocation(line: 883, column: 17, scope: !1727)
!1809 = !DILocation(line: 867, column: 39, scope: !1730, atomGroup: 34, atomRank: 2)
!1810 = !DILocation(line: 867, column: 29, scope: !1730, atomGroup: 17, atomRank: 1)
!1811 = !DILocation(line: 867, column: 9, scope: !1731, atomGroup: 18, atomRank: 1)
!1812 = distinct !{!1812, !1813, !1814}
!1813 = !DILocation(line: 867, column: 9, scope: !1731)
!1814 = !DILocation(line: 885, column: 9, scope: !1731)
!1815 = !DILocation(line: 868, column: 27, scope: !1728, atomGroup: 132, atomRank: 2)
!1816 = !DILocation(line: 868, column: 27, scope: !1728, atomGroup: 132, atomRank: 1)
!1817 = !DILocation(line: 869, column: 54, scope: !1727, atomGroup: 133, atomRank: 3)
!1818 = !DILocation(line: 869, column: 53, scope: !1727, atomGroup: 133, atomRank: 2)
!1819 = !DILocation(line: 870, column: 60, scope: !1727, atomGroup: 134, atomRank: 2)
!1820 = !DILocation(line: 873, column: 24, scope: !1773, atomGroup: 135, atomRank: 2)
!1821 = !DILocation(line: 873, column: 24, scope: !1773, atomGroup: 135, atomRank: 1)
!1822 = !DILocation(line: 876, column: 31, scope: !1736, atomGroup: 136, atomRank: 1)
!1823 = !DILocation(line: 876, column: 17, scope: !1727, atomGroup: 137, atomRank: 1)
!1824 = !DILocation(line: 876, column: 17, scope: !1727, atomGroup: 138, atomRank: 1)
!1825 = !DILocation(line: 877, column: 40, scope: !1735, atomGroup: 139, atomRank: 2)
!1826 = !DILocation(line: 878, column: 56, scope: !1735, atomGroup: 140, atomRank: 2)
!1827 = !DILocation(line: 880, column: 38, scope: !1786, atomGroup: 141, atomRank: 2)
!1828 = !DILocation(line: 880, column: 43, scope: !1786, atomGroup: 141, atomRank: 1)
!1829 = !DILocation(line: 880, column: 52, scope: !1786, atomGroup: 142, atomRank: 2)
!1830 = !DILocation(line: 880, column: 43, scope: !1786, atomGroup: 142, atomRank: 1)
!1831 = !DILocation(line: 881, column: 41, scope: !1797, atomGroup: 143, atomRank: 3)
!1832 = !DILocation(line: 881, column: 41, scope: !1797, atomGroup: 143, atomRank: 1)
!1833 = !DILocation(line: 876, column: 45, scope: !1736, atomGroup: 144, atomRank: 2)
!1834 = !DILocation(line: 876, column: 31, scope: !1736, atomGroup: 145, atomRank: 1)
!1835 = !DILocation(line: 876, column: 17, scope: !1727, atomGroup: 146, atomRank: 1)
!1836 = !DILocation(line: 867, column: 39, scope: !1730, atomGroup: 148, atomRank: 2)
!1837 = !DILocation(line: 867, column: 29, scope: !1730, atomGroup: 149, atomRank: 1)
!1838 = !DILocation(line: 867, column: 9, scope: !1731, atomGroup: 150, atomRank: 1)
!1839 = !DILocation(line: 887, column: 1, scope: !1713, atomGroup: 38, atomRank: 1)
!1840 = !DISubprogram(name: "EftShot_TestBits", scope: !15, file: !15, line: 49, type: !1841, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1841 = !DISubroutineType(types: !1842)
!1842 = !{!37, !37, !37}
!1843 = distinct !DISubprogram(name: "EftEmit_MarkKind6", scope: !15, file: !15, line: 890, type: !1844, scopeLine: 890, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1846, keyInstructions: true)
!1844 = !DISubroutineType(types: !1845)
!1845 = !{null, !216, !1197}
!1846 = !{!1847, !1848, !1849, !1850, !1851, !1852, !1857, !1858, !1861, !1862}
!1847 = !DILocalVariable(name: "set", arg: 1, scope: !1843, file: !15, line: 890, type: !216)
!1848 = !DILocalVariable(name: "state", arg: 2, scope: !1843, file: !15, line: 890, type: !1197)
!1849 = !DILocalVariable(name: "type", scope: !1843, file: !15, line: 891, type: !37)
!1850 = !DILocalVariable(name: "i", scope: !1843, file: !15, line: 892, type: !37)
!1851 = !DILocalVariable(name: "hdr", scope: !1843, file: !15, line: 893, type: !44)
!1852 = !DILocalVariable(name: "grp", scope: !1853, file: !15, line: 897, type: !241)
!1853 = distinct !DILexicalBlock(scope: !1854, file: !15, line: 896, column: 38)
!1854 = distinct !DILexicalBlock(scope: !1855, file: !15, line: 896, column: 13)
!1855 = distinct !DILexicalBlock(scope: !1856, file: !15, line: 895, column: 39)
!1856 = distinct !DILexicalBlock(scope: !1843, file: !15, line: 895, column: 5)
!1857 = !DILocalVariable(name: "gd", scope: !1853, file: !15, line: 898, type: !116)
!1858 = !DILocalVariable(name: "n", scope: !1859, file: !15, line: 905, type: !37)
!1859 = distinct !DILexicalBlock(scope: !1860, file: !15, line: 904, column: 45)
!1860 = distinct !DILexicalBlock(scope: !1853, file: !15, line: 904, column: 13)
!1861 = !DILocalVariable(name: "def", scope: !1859, file: !15, line: 906, type: !73)
!1862 = !DILocalVariable(name: "stopped", scope: !1863, file: !15, line: 909, type: !37)
!1863 = distinct !DILexicalBlock(scope: !1864, file: !15, line: 908, column: 48)
!1864 = distinct !DILexicalBlock(scope: !1859, file: !15, line: 908, column: 21)
!1865 = !DILocation(line: 0, scope: !1843)
!1866 = !DILocation(line: 893, column: 44, scope: !1843, atomGroup: 1, atomRank: 2)
!1867 = !DILocation(line: 895, column: 5, scope: !1843, atomGroup: 157, atomRank: 1)
!1868 = !DILocation(line: 896, column: 18, scope: !1854)
!1869 = !DILocation(line: 896, column: 28, scope: !1854)
!1870 = !DILocation(line: 896, column: 23, scope: !1854)
!1871 = !DILocation(line: 896, column: 23, scope: !1854, atomGroup: 5, atomRank: 2)
!1872 = !DILocation(line: 896, column: 23, scope: !1854, atomGroup: 5, atomRank: 1)
!1873 = !DILocation(line: 897, column: 50, scope: !1853, atomGroup: 6, atomRank: 3)
!1874 = !DILocation(line: 897, column: 49, scope: !1853, atomGroup: 6, atomRank: 2)
!1875 = !DILocation(line: 0, scope: !1853)
!1876 = !DILocation(line: 898, column: 56, scope: !1853, atomGroup: 7, atomRank: 2)
!1877 = !DILocation(line: 901, column: 24, scope: !1878, atomGroup: 8, atomRank: 2)
!1878 = distinct !DILexicalBlock(scope: !1853, file: !15, line: 901, column: 21)
!1879 = !DILocation(line: 901, column: 24, scope: !1878, atomGroup: 8, atomRank: 1)
!1880 = !DILocation(line: 904, column: 33, scope: !1860)
!1881 = !DILocation(line: 904, column: 27, scope: !1860, atomGroup: 154, atomRank: 1)
!1882 = !DILocation(line: 904, column: 13, scope: !1853, atomGroup: 155, atomRank: 1)
!1883 = !DILocation(line: 905, column: 30, scope: !1859)
!1884 = !DILocation(line: 905, column: 25, scope: !1859)
!1885 = !DILocation(line: 905, column: 36, scope: !1859, atomGroup: 13, atomRank: 2)
!1886 = !DILocation(line: 0, scope: !1859)
!1887 = !DILocation(line: 906, column: 52, scope: !1859)
!1888 = !DILocation(line: 908, column: 23, scope: !1864)
!1889 = !DILocation(line: 0, scope: !1863)
!1890 = !DILocation(line: 908, column: 21, scope: !1864, atomGroup: 15, atomRank: 1)
!1891 = !DILocation(line: 906, column: 57, scope: !1859)
!1892 = !DILocation(line: 906, column: 52, scope: !1859, atomGroup: 14, atomRank: 2)
!1893 = !DILocation(line: 911, column: 42, scope: !1894)
!1894 = distinct !DILexicalBlock(scope: !1863, file: !15, line: 911, column: 25)
!1895 = !DILocation(line: 911, column: 47, scope: !1894, atomGroup: 18, atomRank: 2)
!1896 = !DILocation(line: 911, column: 34, scope: !1894, atomGroup: 18, atomRank: 1)
!1897 = !DILocation(line: 912, column: 41, scope: !1898, atomGroup: 19, atomRank: 3)
!1898 = distinct !DILexicalBlock(scope: !1894, file: !15, line: 911, column: 53)
!1899 = !DILocation(line: 912, column: 41, scope: !1898, atomGroup: 19, atomRank: 1)
!1900 = !DILocation(line: 913, column: 21, scope: !1898)
!1901 = !DILocation(line: 904, column: 41, scope: !1860, atomGroup: 20, atomRank: 2)
!1902 = !DILocation(line: 904, column: 29, scope: !1860)
!1903 = !DILocation(line: 904, column: 27, scope: !1860, atomGroup: 11, atomRank: 1)
!1904 = !DILocation(line: 904, column: 13, scope: !1853, atomGroup: 12, atomRank: 1)
!1905 = distinct !{!1905, !1906, !1907}
!1906 = !DILocation(line: 904, column: 13, scope: !1853)
!1907 = !DILocation(line: 915, column: 13, scope: !1853)
!1908 = !DILocation(line: 895, column: 35, scope: !1856, atomGroup: 22, atomRank: 2)
!1909 = !DILocation(line: 895, column: 25, scope: !1856, atomGroup: 3, atomRank: 1)
!1910 = !DILocation(line: 895, column: 5, scope: !1843, atomGroup: 4, atomRank: 1)
!1911 = distinct !{!1911, !1912, !1913}
!1912 = !DILocation(line: 895, column: 5, scope: !1843)
!1913 = !DILocation(line: 917, column: 5, scope: !1843)
!1914 = !DILocation(line: 918, column: 1, scope: !1843, atomGroup: 24, atomRank: 1)
!1915 = distinct !DISubprogram(name: "EftEmit_KillAll", scope: !15, file: !15, line: 921, type: !1844, scopeLine: 921, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1916, keyInstructions: true)
!1916 = !{!1917, !1918, !1919, !1920, !1921, !1922, !1923, !1926, !1931, !1932}
!1917 = !DILocalVariable(name: "set", arg: 1, scope: !1915, file: !15, line: 921, type: !216)
!1918 = !DILocalVariable(name: "state", arg: 2, scope: !1915, file: !15, line: 921, type: !1197)
!1919 = !DILocalVariable(name: "half", scope: !1915, file: !15, line: 922, type: !37)
!1920 = !DILocalVariable(name: "type", scope: !1915, file: !15, line: 923, type: !37)
!1921 = !DILocalVariable(name: "i", scope: !1915, file: !15, line: 924, type: !37)
!1922 = !DILocalVariable(name: "hdr", scope: !1915, file: !15, line: 925, type: !44)
!1923 = !DILocalVariable(name: "handles", scope: !1924, file: !15, line: 928, type: !1292)
!1924 = distinct !DILexicalBlock(scope: !1925, file: !15, line: 927, column: 38)
!1925 = distinct !DILexicalBlock(scope: !1915, file: !15, line: 927, column: 5)
!1926 = !DILocalVariable(name: "grp", scope: !1927, file: !15, line: 932, type: !241)
!1927 = distinct !DILexicalBlock(scope: !1928, file: !15, line: 931, column: 42)
!1928 = distinct !DILexicalBlock(scope: !1929, file: !15, line: 931, column: 17)
!1929 = distinct !DILexicalBlock(scope: !1930, file: !15, line: 930, column: 43)
!1930 = distinct !DILexicalBlock(scope: !1924, file: !15, line: 930, column: 9)
!1931 = !DILocalVariable(name: "gd", scope: !1927, file: !15, line: 933, type: !116)
!1932 = !DILocalVariable(name: "n", scope: !1933, file: !15, line: 940, type: !37)
!1933 = distinct !DILexicalBlock(scope: !1934, file: !15, line: 939, column: 49)
!1934 = distinct !DILexicalBlock(scope: !1927, file: !15, line: 939, column: 17)
!1935 = !DILocation(line: 0, scope: !1915)
!1936 = !DILocation(line: 925, column: 44, scope: !1915, atomGroup: 1, atomRank: 2)
!1937 = !DILocation(line: 927, column: 5, scope: !1915, atomGroup: 163, atomRank: 1)
!1938 = !DILocation(line: 928, column: 52, scope: !1924, atomGroup: 5, atomRank: 3)
!1939 = !DILocation(line: 928, column: 51, scope: !1924, atomGroup: 5, atomRank: 2)
!1940 = !DILocation(line: 0, scope: !1924)
!1941 = !DILocation(line: 930, column: 9, scope: !1924, atomGroup: 161, atomRank: 1)
!1942 = !DILocation(line: 931, column: 22, scope: !1928)
!1943 = !DILocation(line: 931, column: 32, scope: !1928)
!1944 = !DILocation(line: 931, column: 27, scope: !1928)
!1945 = !DILocation(line: 931, column: 27, scope: !1928, atomGroup: 9, atomRank: 2)
!1946 = !DILocation(line: 931, column: 27, scope: !1928, atomGroup: 9, atomRank: 1)
!1947 = !DILocation(line: 932, column: 54, scope: !1927, atomGroup: 10, atomRank: 3)
!1948 = !DILocation(line: 932, column: 53, scope: !1927, atomGroup: 10, atomRank: 2)
!1949 = !DILocation(line: 0, scope: !1927)
!1950 = !DILocation(line: 933, column: 60, scope: !1927, atomGroup: 11, atomRank: 2)
!1951 = !DILocation(line: 936, column: 24, scope: !1952, atomGroup: 12, atomRank: 2)
!1952 = distinct !DILexicalBlock(scope: !1927, file: !15, line: 936, column: 21)
!1953 = !DILocation(line: 936, column: 24, scope: !1952, atomGroup: 12, atomRank: 1)
!1954 = !DILocation(line: 939, column: 37, scope: !1934)
!1955 = !DILocation(line: 939, column: 31, scope: !1934, atomGroup: 158, atomRank: 1)
!1956 = !DILocation(line: 939, column: 17, scope: !1927, atomGroup: 159, atomRank: 1)
!1957 = !DILocation(line: 940, column: 34, scope: !1933)
!1958 = !DILocation(line: 940, column: 29, scope: !1933)
!1959 = !DILocation(line: 940, column: 40, scope: !1933, atomGroup: 17, atomRank: 2)
!1960 = !DILocation(line: 0, scope: !1933)
!1961 = !DILocation(line: 942, column: 21, scope: !1933, atomGroup: 18, atomRank: 1)
!1962 = !DILocation(line: 944, column: 29, scope: !1963)
!1963 = distinct !DILexicalBlock(scope: !1964, file: !15, line: 944, column: 29)
!1964 = distinct !DILexicalBlock(scope: !1933, file: !15, line: 942, column: 35)
!1965 = !DILocation(line: 944, column: 43, scope: !1963, atomGroup: 19, atomRank: 2)
!1966 = !DILocation(line: 944, column: 43, scope: !1963, atomGroup: 19, atomRank: 1)
!1967 = !DILocation(line: 945, column: 41, scope: !1968)
!1968 = distinct !DILexicalBlock(scope: !1963, file: !15, line: 944, column: 49)
!1969 = !DILocation(line: 945, column: 29, scope: !1968)
!1970 = !DILocation(line: 946, column: 43, scope: !1968, atomGroup: 20, atomRank: 1)
!1971 = !DILocation(line: 947, column: 25, scope: !1968)
!1972 = !DILocation(line: 950, column: 29, scope: !1973)
!1973 = distinct !DILexicalBlock(scope: !1964, file: !15, line: 950, column: 29)
!1974 = !DILocation(line: 950, column: 43, scope: !1973, atomGroup: 22, atomRank: 2)
!1975 = !DILocation(line: 950, column: 43, scope: !1973, atomGroup: 22, atomRank: 1)
!1976 = !DILocation(line: 951, column: 42, scope: !1977)
!1977 = distinct !DILexicalBlock(scope: !1973, file: !15, line: 950, column: 49)
!1978 = !DILocation(line: 951, column: 29, scope: !1977)
!1979 = !DILocation(line: 952, column: 43, scope: !1977, atomGroup: 23, atomRank: 1)
!1980 = !DILocation(line: 953, column: 25, scope: !1977)
!1981 = !DILocation(line: 956, column: 29, scope: !1982)
!1982 = distinct !DILexicalBlock(scope: !1964, file: !15, line: 956, column: 29)
!1983 = !DILocation(line: 956, column: 43, scope: !1982, atomGroup: 25, atomRank: 2)
!1984 = !DILocation(line: 956, column: 43, scope: !1982, atomGroup: 25, atomRank: 1)
!1985 = !DILocation(line: 957, column: 42, scope: !1986)
!1986 = distinct !DILexicalBlock(scope: !1982, file: !15, line: 956, column: 49)
!1987 = !DILocation(line: 957, column: 29, scope: !1986)
!1988 = !DILocation(line: 958, column: 43, scope: !1986, atomGroup: 26, atomRank: 1)
!1989 = !DILocation(line: 959, column: 25, scope: !1986)
!1990 = !DILocation(line: 962, column: 29, scope: !1991)
!1991 = distinct !DILexicalBlock(scope: !1964, file: !15, line: 962, column: 29)
!1992 = !DILocation(line: 962, column: 43, scope: !1991, atomGroup: 28, atomRank: 2)
!1993 = !DILocation(line: 962, column: 43, scope: !1991, atomGroup: 28, atomRank: 1)
!1994 = !DILocation(line: 963, column: 44, scope: !1995)
!1995 = distinct !DILexicalBlock(scope: !1991, file: !15, line: 962, column: 49)
!1996 = !DILocation(line: 963, column: 29, scope: !1995)
!1997 = !DILocation(line: 964, column: 43, scope: !1995, atomGroup: 29, atomRank: 1)
!1998 = !DILocation(line: 965, column: 25, scope: !1995)
!1999 = !DILocation(line: 968, column: 29, scope: !2000)
!2000 = distinct !DILexicalBlock(scope: !1964, file: !15, line: 968, column: 29)
!2001 = !DILocation(line: 968, column: 43, scope: !2000, atomGroup: 31, atomRank: 2)
!2002 = !DILocation(line: 968, column: 43, scope: !2000, atomGroup: 31, atomRank: 1)
!2003 = !DILocation(line: 969, column: 43, scope: !2004)
!2004 = distinct !DILexicalBlock(scope: !2000, file: !15, line: 968, column: 49)
!2005 = !DILocation(line: 969, column: 29, scope: !2004)
!2006 = !DILocation(line: 970, column: 43, scope: !2004, atomGroup: 32, atomRank: 1)
!2007 = !DILocation(line: 971, column: 25, scope: !2004)
!2008 = !DILocation(line: 974, column: 29, scope: !2009)
!2009 = distinct !DILexicalBlock(scope: !1964, file: !15, line: 974, column: 29)
!2010 = !DILocation(line: 974, column: 43, scope: !2009, atomGroup: 34, atomRank: 2)
!2011 = !DILocation(line: 974, column: 43, scope: !2009, atomGroup: 34, atomRank: 1)
!2012 = !DILocation(line: 975, column: 46, scope: !2013)
!2013 = distinct !DILexicalBlock(scope: !2009, file: !15, line: 974, column: 49)
!2014 = !DILocation(line: 975, column: 29, scope: !2013)
!2015 = !DILocation(line: 976, column: 43, scope: !2013, atomGroup: 35, atomRank: 1)
!2016 = !DILocation(line: 977, column: 25, scope: !2013)
!2017 = !DILocation(line: 980, column: 29, scope: !2018)
!2018 = distinct !DILexicalBlock(scope: !1964, file: !15, line: 980, column: 29)
!2019 = !DILocation(line: 980, column: 43, scope: !2018, atomGroup: 37, atomRank: 2)
!2020 = !DILocation(line: 980, column: 43, scope: !2018, atomGroup: 37, atomRank: 1)
!2021 = !DILocation(line: 981, column: 42, scope: !2022)
!2022 = distinct !DILexicalBlock(scope: !2018, file: !15, line: 980, column: 49)
!2023 = !DILocation(line: 981, column: 29, scope: !2022)
!2024 = !DILocation(line: 982, column: 43, scope: !2022, atomGroup: 38, atomRank: 1)
!2025 = !DILocation(line: 983, column: 25, scope: !2022)
!2026 = !DILocation(line: 986, column: 29, scope: !2027)
!2027 = distinct !DILexicalBlock(scope: !1964, file: !15, line: 986, column: 29)
!2028 = !DILocation(line: 986, column: 43, scope: !2027, atomGroup: 40, atomRank: 2)
!2029 = !DILocation(line: 986, column: 43, scope: !2027, atomGroup: 40, atomRank: 1)
!2030 = !DILocation(line: 987, column: 42, scope: !2031)
!2031 = distinct !DILexicalBlock(scope: !2027, file: !15, line: 986, column: 49)
!2032 = !DILocation(line: 987, column: 29, scope: !2031)
!2033 = !DILocation(line: 988, column: 43, scope: !2031, atomGroup: 41, atomRank: 1)
!2034 = !DILocation(line: 989, column: 25, scope: !2031)
!2035 = !DILocation(line: 992, column: 29, scope: !2036)
!2036 = distinct !DILexicalBlock(scope: !1964, file: !15, line: 992, column: 29)
!2037 = !DILocation(line: 992, column: 43, scope: !2036, atomGroup: 43, atomRank: 2)
!2038 = !DILocation(line: 992, column: 43, scope: !2036, atomGroup: 43, atomRank: 1)
!2039 = !DILocation(line: 993, column: 44, scope: !2040)
!2040 = distinct !DILexicalBlock(scope: !2036, file: !15, line: 992, column: 49)
!2041 = !DILocation(line: 993, column: 29, scope: !2040)
!2042 = !DILocation(line: 994, column: 43, scope: !2040, atomGroup: 44, atomRank: 1)
!2043 = !DILocation(line: 995, column: 25, scope: !2040)
!2044 = !DILocation(line: 998, column: 29, scope: !2045)
!2045 = distinct !DILexicalBlock(scope: !1964, file: !15, line: 998, column: 29)
!2046 = !DILocation(line: 998, column: 43, scope: !2045, atomGroup: 46, atomRank: 2)
!2047 = !DILocation(line: 998, column: 43, scope: !2045, atomGroup: 46, atomRank: 1)
!2048 = !DILocation(line: 999, column: 42, scope: !2049)
!2049 = distinct !DILexicalBlock(scope: !2045, file: !15, line: 998, column: 49)
!2050 = !DILocation(line: 999, column: 29, scope: !2049)
!2051 = !DILocation(line: 1000, column: 43, scope: !2049, atomGroup: 47, atomRank: 1)
!2052 = !DILocation(line: 1001, column: 25, scope: !2049)
!2053 = !DILocation(line: 1004, column: 29, scope: !2054)
!2054 = distinct !DILexicalBlock(scope: !1964, file: !15, line: 1004, column: 29)
!2055 = !DILocation(line: 1004, column: 43, scope: !2054, atomGroup: 49, atomRank: 2)
!2056 = !DILocation(line: 1004, column: 43, scope: !2054, atomGroup: 49, atomRank: 1)
!2057 = !DILocation(line: 1005, column: 41, scope: !2058)
!2058 = distinct !DILexicalBlock(scope: !2054, file: !15, line: 1004, column: 49)
!2059 = !DILocation(line: 1005, column: 29, scope: !2058)
!2060 = !DILocation(line: 1006, column: 43, scope: !2058, atomGroup: 50, atomRank: 1)
!2061 = !DILocation(line: 1007, column: 25, scope: !2058)
!2062 = !DILocation(line: 939, column: 45, scope: !1934, atomGroup: 52, atomRank: 2)
!2063 = !DILocation(line: 939, column: 33, scope: !1934)
!2064 = !DILocation(line: 939, column: 31, scope: !1934, atomGroup: 15, atomRank: 1)
!2065 = !DILocation(line: 939, column: 17, scope: !1927, atomGroup: 16, atomRank: 1)
!2066 = distinct !{!2066, !2067, !2068}
!2067 = !DILocation(line: 939, column: 17, scope: !1927)
!2068 = !DILocation(line: 1010, column: 17, scope: !1927)
!2069 = !DILocation(line: 930, column: 39, scope: !1930, atomGroup: 54, atomRank: 2)
!2070 = !DILocation(line: 930, column: 29, scope: !1930, atomGroup: 7, atomRank: 1)
!2071 = !DILocation(line: 930, column: 9, scope: !1924, atomGroup: 8, atomRank: 1)
!2072 = distinct !{!2072, !2073, !2074}
!2073 = !DILocation(line: 930, column: 9, scope: !1924)
!2074 = !DILocation(line: 1012, column: 9, scope: !1924)
!2075 = !DILocation(line: 927, column: 5, scope: !1915, atomGroup: 4, atomRank: 1)
!2076 = distinct !{!2076, !2077, !2078}
!2077 = !DILocation(line: 927, column: 5, scope: !1915)
!2078 = !DILocation(line: 1013, column: 5, scope: !1915)
!2079 = !DILocation(line: 1014, column: 1, scope: !1915, atomGroup: 58, atomRank: 1)
!2080 = !DISubprogram(name: "EftRay_Kill", scope: !15, file: !15, line: 305, type: !471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2081 = !DISubprogram(name: "EftRays_Kill", scope: !15, file: !15, line: 306, type: !471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2082 = !DISubprogram(name: "EftBill_Kill", scope: !15, file: !15, line: 307, type: !471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2083 = !DISubprogram(name: "EftRibbon_Kill", scope: !15, file: !15, line: 308, type: !471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2084 = !DISubprogram(name: "EftChain_Kill", scope: !15, file: !15, line: 309, type: !471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2085 = !DISubprogram(name: "EftAnimPart_Kill", scope: !15, file: !15, line: 310, type: !471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2086 = !DISubprogram(name: "EftPtcl_Kill", scope: !15, file: !15, line: 311, type: !471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2087 = distinct !DISubprogram(name: "EftEmit_UpdateAlive", scope: !15, file: !15, line: 1018, type: !2088, scopeLine: 1018, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2090, keyInstructions: true)
!2088 = !DISubroutineType(types: !2089)
!2089 = !{!37, !216, !1197}
!2090 = !{!2091, !2092, !2093, !2094, !2095, !2096, !2097, !2098, !2101, !2106, !2107, !2110}
!2091 = !DILocalVariable(name: "set", arg: 1, scope: !2087, file: !15, line: 1018, type: !216)
!2092 = !DILocalVariable(name: "state", arg: 2, scope: !2087, file: !15, line: 1018, type: !1197)
!2093 = !DILocalVariable(name: "result", scope: !2087, file: !15, line: 1019, type: !37)
!2094 = !DILocalVariable(name: "hdr", scope: !2087, file: !15, line: 1020, type: !44)
!2095 = !DILocalVariable(name: "half", scope: !2087, file: !15, line: 1021, type: !37)
!2096 = !DILocalVariable(name: "type", scope: !2087, file: !15, line: 1022, type: !37)
!2097 = !DILocalVariable(name: "i", scope: !2087, file: !15, line: 1023, type: !37)
!2098 = !DILocalVariable(name: "handles", scope: !2099, file: !15, line: 1026, type: !1292)
!2099 = distinct !DILexicalBlock(scope: !2100, file: !15, line: 1025, column: 38)
!2100 = distinct !DILexicalBlock(scope: !2087, file: !15, line: 1025, column: 5)
!2101 = !DILocalVariable(name: "grp", scope: !2102, file: !15, line: 1030, type: !241)
!2102 = distinct !DILexicalBlock(scope: !2103, file: !15, line: 1029, column: 42)
!2103 = distinct !DILexicalBlock(scope: !2104, file: !15, line: 1029, column: 17)
!2104 = distinct !DILexicalBlock(scope: !2105, file: !15, line: 1028, column: 43)
!2105 = distinct !DILexicalBlock(scope: !2099, file: !15, line: 1028, column: 9)
!2106 = !DILocalVariable(name: "gd", scope: !2102, file: !15, line: 1031, type: !116)
!2107 = !DILocalVariable(name: "n", scope: !2108, file: !15, line: 1038, type: !37)
!2108 = distinct !DILexicalBlock(scope: !2109, file: !15, line: 1037, column: 49)
!2109 = distinct !DILexicalBlock(scope: !2102, file: !15, line: 1037, column: 17)
!2110 = !DILocalVariable(name: "def", scope: !2108, file: !15, line: 1039, type: !73)
!2111 = !DILocation(line: 0, scope: !2087)
!2112 = !DILocation(line: 1020, column: 44, scope: !2087, atomGroup: 2, atomRank: 2)
!2113 = !DILocation(line: 1025, column: 5, scope: !2087, atomGroup: 169, atomRank: 1)
!2114 = !DILocation(line: 1026, column: 52, scope: !2099, atomGroup: 6, atomRank: 3)
!2115 = !DILocation(line: 1026, column: 51, scope: !2099, atomGroup: 6, atomRank: 2)
!2116 = !DILocation(line: 0, scope: !2099)
!2117 = !DILocation(line: 1028, column: 9, scope: !2099, atomGroup: 167, atomRank: 1)
!2118 = !DILocation(line: 1029, column: 22, scope: !2103)
!2119 = !DILocation(line: 1029, column: 32, scope: !2103)
!2120 = !DILocation(line: 1029, column: 27, scope: !2103)
!2121 = !DILocation(line: 1029, column: 27, scope: !2103, atomGroup: 10, atomRank: 2)
!2122 = !DILocation(line: 1029, column: 27, scope: !2103, atomGroup: 10, atomRank: 1)
!2123 = !DILocation(line: 1030, column: 54, scope: !2102, atomGroup: 11, atomRank: 3)
!2124 = !DILocation(line: 1030, column: 53, scope: !2102, atomGroup: 11, atomRank: 2)
!2125 = !DILocation(line: 0, scope: !2102)
!2126 = !DILocation(line: 1031, column: 60, scope: !2102, atomGroup: 12, atomRank: 2)
!2127 = !DILocation(line: 1034, column: 24, scope: !2128, atomGroup: 13, atomRank: 2)
!2128 = distinct !DILexicalBlock(scope: !2102, file: !15, line: 1034, column: 21)
!2129 = !DILocation(line: 1034, column: 24, scope: !2128, atomGroup: 13, atomRank: 1)
!2130 = !DILocation(line: 1037, column: 37, scope: !2109)
!2131 = !DILocation(line: 1037, column: 31, scope: !2109, atomGroup: 164, atomRank: 1)
!2132 = !DILocation(line: 1037, column: 17, scope: !2102, atomGroup: 165, atomRank: 1)
!2133 = !DILocation(line: 1038, column: 34, scope: !2108)
!2134 = !DILocation(line: 1038, column: 29, scope: !2108)
!2135 = !DILocation(line: 1038, column: 40, scope: !2108, atomGroup: 18, atomRank: 2)
!2136 = !DILocation(line: 0, scope: !2108)
!2137 = !DILocation(line: 1039, column: 61, scope: !2108)
!2138 = !DILocation(line: 1039, column: 56, scope: !2108, atomGroup: 19, atomRank: 2)
!2139 = !DILocation(line: 1041, column: 21, scope: !2108, atomGroup: 20, atomRank: 1)
!2140 = !DILocation(line: 1043, column: 44, scope: !2141)
!2141 = distinct !DILexicalBlock(scope: !2142, file: !15, line: 1043, column: 29)
!2142 = distinct !DILexicalBlock(scope: !2108, file: !15, line: 1041, column: 35)
!2143 = !DILocation(line: 1043, column: 29, scope: !2141)
!2144 = !DILocation(line: 1043, column: 29, scope: !2141, atomGroup: 21, atomRank: 2)
!2145 = !DILocation(line: 1043, column: 29, scope: !2141, atomGroup: 21, atomRank: 1)
!2146 = !DILocation(line: 1044, column: 38, scope: !2147)
!2147 = distinct !DILexicalBlock(scope: !2148, file: !15, line: 1044, column: 33)
!2148 = distinct !DILexicalBlock(scope: !2141, file: !15, line: 1043, column: 60)
!2149 = !DILocation(line: 1044, column: 43, scope: !2147, atomGroup: 22, atomRank: 2)
!2150 = !DILocation(line: 1044, column: 43, scope: !2147, atomGroup: 22, atomRank: 1)
!2151 = !DILocation(line: 1048, column: 43, scope: !2152, atomGroup: 24, atomRank: 1)
!2152 = distinct !DILexicalBlock(scope: !2141, file: !15, line: 1047, column: 32)
!2153 = !DILocation(line: 1052, column: 45, scope: !2154)
!2154 = distinct !DILexicalBlock(scope: !2142, file: !15, line: 1052, column: 29)
!2155 = !DILocation(line: 1052, column: 29, scope: !2154)
!2156 = !DILocation(line: 1052, column: 29, scope: !2154, atomGroup: 26, atomRank: 2)
!2157 = !DILocation(line: 1052, column: 29, scope: !2154, atomGroup: 26, atomRank: 1)
!2158 = !DILocation(line: 1053, column: 38, scope: !2159)
!2159 = distinct !DILexicalBlock(scope: !2160, file: !15, line: 1053, column: 33)
!2160 = distinct !DILexicalBlock(scope: !2154, file: !15, line: 1052, column: 61)
!2161 = !DILocation(line: 1053, column: 43, scope: !2159, atomGroup: 27, atomRank: 2)
!2162 = !DILocation(line: 1053, column: 43, scope: !2159, atomGroup: 27, atomRank: 1)
!2163 = !DILocation(line: 1057, column: 43, scope: !2164, atomGroup: 29, atomRank: 1)
!2164 = distinct !DILexicalBlock(scope: !2154, file: !15, line: 1056, column: 32)
!2165 = !DILocation(line: 1061, column: 45, scope: !2166)
!2166 = distinct !DILexicalBlock(scope: !2142, file: !15, line: 1061, column: 29)
!2167 = !DILocation(line: 1061, column: 29, scope: !2166)
!2168 = !DILocation(line: 1061, column: 29, scope: !2166, atomGroup: 31, atomRank: 2)
!2169 = !DILocation(line: 1061, column: 29, scope: !2166, atomGroup: 31, atomRank: 1)
!2170 = !DILocation(line: 1062, column: 38, scope: !2171)
!2171 = distinct !DILexicalBlock(scope: !2172, file: !15, line: 1062, column: 33)
!2172 = distinct !DILexicalBlock(scope: !2166, file: !15, line: 1061, column: 61)
!2173 = !DILocation(line: 1062, column: 43, scope: !2171, atomGroup: 32, atomRank: 2)
!2174 = !DILocation(line: 1062, column: 43, scope: !2171, atomGroup: 32, atomRank: 1)
!2175 = !DILocation(line: 1066, column: 43, scope: !2176, atomGroup: 34, atomRank: 1)
!2176 = distinct !DILexicalBlock(scope: !2166, file: !15, line: 1065, column: 32)
!2177 = !DILocation(line: 1070, column: 47, scope: !2178)
!2178 = distinct !DILexicalBlock(scope: !2142, file: !15, line: 1070, column: 29)
!2179 = !DILocation(line: 1070, column: 29, scope: !2178)
!2180 = !DILocation(line: 1070, column: 29, scope: !2178, atomGroup: 36, atomRank: 2)
!2181 = !DILocation(line: 1070, column: 29, scope: !2178, atomGroup: 36, atomRank: 1)
!2182 = !DILocation(line: 1071, column: 38, scope: !2183)
!2183 = distinct !DILexicalBlock(scope: !2184, file: !15, line: 1071, column: 33)
!2184 = distinct !DILexicalBlock(scope: !2178, file: !15, line: 1070, column: 63)
!2185 = !DILocation(line: 1071, column: 43, scope: !2183, atomGroup: 37, atomRank: 2)
!2186 = !DILocation(line: 1071, column: 43, scope: !2183, atomGroup: 37, atomRank: 1)
!2187 = !DILocation(line: 1075, column: 43, scope: !2188, atomGroup: 39, atomRank: 1)
!2188 = distinct !DILexicalBlock(scope: !2178, file: !15, line: 1074, column: 32)
!2189 = !DILocation(line: 1079, column: 46, scope: !2190)
!2190 = distinct !DILexicalBlock(scope: !2142, file: !15, line: 1079, column: 29)
!2191 = !DILocation(line: 1079, column: 29, scope: !2190)
!2192 = !DILocation(line: 1079, column: 29, scope: !2190, atomGroup: 41, atomRank: 2)
!2193 = !DILocation(line: 1079, column: 29, scope: !2190, atomGroup: 41, atomRank: 1)
!2194 = !DILocation(line: 1080, column: 38, scope: !2195)
!2195 = distinct !DILexicalBlock(scope: !2196, file: !15, line: 1080, column: 33)
!2196 = distinct !DILexicalBlock(scope: !2190, file: !15, line: 1079, column: 62)
!2197 = !DILocation(line: 1080, column: 43, scope: !2195, atomGroup: 42, atomRank: 2)
!2198 = !DILocation(line: 1080, column: 43, scope: !2195, atomGroup: 42, atomRank: 1)
!2199 = !DILocation(line: 1084, column: 43, scope: !2200, atomGroup: 44, atomRank: 1)
!2200 = distinct !DILexicalBlock(scope: !2190, file: !15, line: 1083, column: 32)
!2201 = !DILocation(line: 1088, column: 49, scope: !2202)
!2202 = distinct !DILexicalBlock(scope: !2142, file: !15, line: 1088, column: 29)
!2203 = !DILocation(line: 1088, column: 29, scope: !2202)
!2204 = !DILocation(line: 1088, column: 29, scope: !2202, atomGroup: 46, atomRank: 2)
!2205 = !DILocation(line: 1088, column: 29, scope: !2202, atomGroup: 46, atomRank: 1)
!2206 = !DILocation(line: 1089, column: 38, scope: !2207)
!2207 = distinct !DILexicalBlock(scope: !2208, file: !15, line: 1089, column: 33)
!2208 = distinct !DILexicalBlock(scope: !2202, file: !15, line: 1088, column: 65)
!2209 = !DILocation(line: 1089, column: 43, scope: !2207, atomGroup: 47, atomRank: 2)
!2210 = !DILocation(line: 1089, column: 43, scope: !2207, atomGroup: 47, atomRank: 1)
!2211 = !DILocation(line: 1093, column: 43, scope: !2212, atomGroup: 49, atomRank: 1)
!2212 = distinct !DILexicalBlock(scope: !2202, file: !15, line: 1092, column: 32)
!2213 = !DILocation(line: 1097, column: 45, scope: !2214)
!2214 = distinct !DILexicalBlock(scope: !2142, file: !15, line: 1097, column: 29)
!2215 = !DILocation(line: 1097, column: 29, scope: !2214)
!2216 = !DILocation(line: 1097, column: 29, scope: !2214, atomGroup: 51, atomRank: 2)
!2217 = !DILocation(line: 1097, column: 29, scope: !2214, atomGroup: 51, atomRank: 1)
!2218 = !DILocation(line: 1098, column: 38, scope: !2219)
!2219 = distinct !DILexicalBlock(scope: !2220, file: !15, line: 1098, column: 33)
!2220 = distinct !DILexicalBlock(scope: !2214, file: !15, line: 1097, column: 61)
!2221 = !DILocation(line: 1098, column: 43, scope: !2219, atomGroup: 52, atomRank: 2)
!2222 = !DILocation(line: 1098, column: 43, scope: !2219, atomGroup: 52, atomRank: 1)
!2223 = !DILocation(line: 1102, column: 43, scope: !2224, atomGroup: 54, atomRank: 1)
!2224 = distinct !DILexicalBlock(scope: !2214, file: !15, line: 1101, column: 32)
!2225 = !DILocation(line: 1106, column: 45, scope: !2226)
!2226 = distinct !DILexicalBlock(scope: !2142, file: !15, line: 1106, column: 29)
!2227 = !DILocation(line: 1106, column: 29, scope: !2226)
!2228 = !DILocation(line: 1106, column: 29, scope: !2226, atomGroup: 56, atomRank: 2)
!2229 = !DILocation(line: 1106, column: 29, scope: !2226, atomGroup: 56, atomRank: 1)
!2230 = !DILocation(line: 1107, column: 38, scope: !2231)
!2231 = distinct !DILexicalBlock(scope: !2232, file: !15, line: 1107, column: 33)
!2232 = distinct !DILexicalBlock(scope: !2226, file: !15, line: 1106, column: 61)
!2233 = !DILocation(line: 1107, column: 43, scope: !2231, atomGroup: 57, atomRank: 2)
!2234 = !DILocation(line: 1107, column: 43, scope: !2231, atomGroup: 57, atomRank: 1)
!2235 = !DILocation(line: 1111, column: 43, scope: !2236, atomGroup: 59, atomRank: 1)
!2236 = distinct !DILexicalBlock(scope: !2226, file: !15, line: 1110, column: 32)
!2237 = !DILocation(line: 1115, column: 47, scope: !2238)
!2238 = distinct !DILexicalBlock(scope: !2142, file: !15, line: 1115, column: 29)
!2239 = !DILocation(line: 1115, column: 29, scope: !2238)
!2240 = !DILocation(line: 1115, column: 29, scope: !2238, atomGroup: 61, atomRank: 2)
!2241 = !DILocation(line: 1115, column: 29, scope: !2238, atomGroup: 61, atomRank: 1)
!2242 = !DILocation(line: 1116, column: 38, scope: !2243)
!2243 = distinct !DILexicalBlock(scope: !2244, file: !15, line: 1116, column: 33)
!2244 = distinct !DILexicalBlock(scope: !2238, file: !15, line: 1115, column: 63)
!2245 = !DILocation(line: 1116, column: 43, scope: !2243, atomGroup: 62, atomRank: 2)
!2246 = !DILocation(line: 1116, column: 43, scope: !2243, atomGroup: 62, atomRank: 1)
!2247 = !DILocation(line: 1120, column: 43, scope: !2248, atomGroup: 64, atomRank: 1)
!2248 = distinct !DILexicalBlock(scope: !2238, file: !15, line: 1119, column: 32)
!2249 = !DILocation(line: 1124, column: 45, scope: !2250)
!2250 = distinct !DILexicalBlock(scope: !2142, file: !15, line: 1124, column: 29)
!2251 = !DILocation(line: 1124, column: 29, scope: !2250)
!2252 = !DILocation(line: 1124, column: 29, scope: !2250, atomGroup: 66, atomRank: 2)
!2253 = !DILocation(line: 1124, column: 29, scope: !2250, atomGroup: 66, atomRank: 1)
!2254 = !DILocation(line: 1125, column: 38, scope: !2255)
!2255 = distinct !DILexicalBlock(scope: !2256, file: !15, line: 1125, column: 33)
!2256 = distinct !DILexicalBlock(scope: !2250, file: !15, line: 1124, column: 61)
!2257 = !DILocation(line: 1125, column: 43, scope: !2255, atomGroup: 67, atomRank: 2)
!2258 = !DILocation(line: 1125, column: 43, scope: !2255, atomGroup: 67, atomRank: 1)
!2259 = !DILocation(line: 1129, column: 43, scope: !2260, atomGroup: 69, atomRank: 1)
!2260 = distinct !DILexicalBlock(scope: !2250, file: !15, line: 1128, column: 32)
!2261 = !DILocation(line: 1133, column: 44, scope: !2262)
!2262 = distinct !DILexicalBlock(scope: !2142, file: !15, line: 1133, column: 29)
!2263 = !DILocation(line: 1133, column: 29, scope: !2262)
!2264 = !DILocation(line: 1133, column: 29, scope: !2262, atomGroup: 71, atomRank: 2)
!2265 = !DILocation(line: 1133, column: 29, scope: !2262, atomGroup: 71, atomRank: 1)
!2266 = !DILocation(line: 1134, column: 38, scope: !2267)
!2267 = distinct !DILexicalBlock(scope: !2268, file: !15, line: 1134, column: 33)
!2268 = distinct !DILexicalBlock(scope: !2262, file: !15, line: 1133, column: 60)
!2269 = !DILocation(line: 1134, column: 43, scope: !2267, atomGroup: 72, atomRank: 2)
!2270 = !DILocation(line: 1134, column: 43, scope: !2267, atomGroup: 72, atomRank: 1)
!2271 = !DILocation(line: 1138, column: 43, scope: !2272, atomGroup: 74, atomRank: 1)
!2272 = distinct !DILexicalBlock(scope: !2262, file: !15, line: 1137, column: 32)
!2273 = !DILocation(line: 1037, column: 45, scope: !2109, atomGroup: 76, atomRank: 2)
!2274 = !DILocation(line: 1037, column: 33, scope: !2109)
!2275 = !DILocation(line: 1037, column: 31, scope: !2109, atomGroup: 16, atomRank: 1)
!2276 = !DILocation(line: 1037, column: 17, scope: !2102, atomGroup: 17, atomRank: 1)
!2277 = distinct !{!2277, !2278, !2279}
!2278 = !DILocation(line: 1037, column: 17, scope: !2102)
!2279 = !DILocation(line: 1142, column: 17, scope: !2102)
!2280 = !DILocation(line: 1019, column: 9, scope: !2087, atomGroup: 1, atomRank: 1)
!2281 = !DILocation(line: 1028, column: 39, scope: !2105, atomGroup: 78, atomRank: 2)
!2282 = !DILocation(line: 1028, column: 29, scope: !2105, atomGroup: 8, atomRank: 1)
!2283 = !DILocation(line: 1028, column: 9, scope: !2099, atomGroup: 9, atomRank: 1)
!2284 = distinct !{!2284, !2285, !2286}
!2285 = !DILocation(line: 1028, column: 9, scope: !2099)
!2286 = !DILocation(line: 1144, column: 9, scope: !2099)
!2287 = !DILocation(line: 1025, column: 5, scope: !2087, atomGroup: 5, atomRank: 1)
!2288 = distinct !{!2288, !2289, !2290}
!2289 = !DILocation(line: 1025, column: 5, scope: !2087)
!2290 = !DILocation(line: 1145, column: 5, scope: !2087)
!2291 = !DILocation(line: 1146, column: 5, scope: !2087, atomGroup: 83, atomRank: 1)
!2292 = !DISubprogram(name: "EftRay_IsAlive", scope: !15, file: !15, line: 312, type: !2293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2293 = !DISubroutineType(types: !2294)
!2294 = !{!37, !460}
!2295 = !DISubprogram(name: "EftRays_IsAlive", scope: !15, file: !15, line: 313, type: !2293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2296 = !DISubprogram(name: "EftBill_IsAlive", scope: !15, file: !15, line: 314, type: !2293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2297 = !DISubprogram(name: "EftRibbon_IsAlive", scope: !15, file: !15, line: 315, type: !2293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2298 = !DISubprogram(name: "EftChain_IsAlive", scope: !15, file: !15, line: 316, type: !2293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2299 = !DISubprogram(name: "EftAnimPart_IsAlive", scope: !15, file: !15, line: 317, type: !2293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2300 = !DISubprogram(name: "EftPtcl_IsAlive", scope: !15, file: !15, line: 318, type: !2293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2301 = !DISubprogram(name: "EftQuad_IsAlive", scope: !15, file: !15, line: 176, type: !2293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2302 = !DISubprogram(name: "EftPart10_IsAlive", scope: !15, file: !15, line: 218, type: !2293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2303 = !DISubprogram(name: "EftLink_IsAlive", scope: !15, file: !15, line: 263, type: !2293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2304 = !DISubprogram(name: "EftZap_IsAlive", scope: !15, file: !15, line: 302, type: !2293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2305 = distinct !DISubprogram(name: "EftEmit_UpdateNodesReq", scope: !15, file: !15, line: 1150, type: !2306, scopeLine: 1150, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2309, keyInstructions: true)
!2306 = !DISubroutineType(types: !2307)
!2307 = !{null, !2308, !1215}
!2308 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !155, size: 64)
!2309 = !{!2310, !2311, !2312, !2313}
!2310 = !DILocalVariable(name: "owner", arg: 1, scope: !2305, file: !15, line: 1150, type: !2308)
!2311 = !DILocalVariable(name: "nodes", arg: 2, scope: !2305, file: !15, line: 1150, type: !1215)
!2312 = !DILocalVariable(name: "objId", scope: !2305, file: !15, line: 1151, type: !37)
!2313 = !DILocalVariable(name: "req", scope: !2305, file: !15, line: 1152, type: !37)
!2314 = !DILocation(line: 0, scope: !2305)
!2315 = !DILocation(line: 1151, column: 24, scope: !2305, atomGroup: 1, atomRank: 2)
!2316 = !DILocation(line: 1154, column: 11, scope: !2305)
!2317 = !DILocation(line: 1154, column: 11, scope: !2305, atomGroup: 2, atomRank: 2)
!2318 = !DILocation(line: 1155, column: 9, scope: !2319)
!2319 = distinct !DILexicalBlock(scope: !2305, file: !15, line: 1155, column: 9)
!2320 = !DILocation(line: 1155, column: 9, scope: !2319, atomGroup: 3, atomRank: 2)
!2321 = !DILocation(line: 1155, column: 9, scope: !2319, atomGroup: 3, atomRank: 1)
!2322 = !DILocation(line: 1158, column: 9, scope: !2323)
!2323 = distinct !DILexicalBlock(scope: !2305, file: !15, line: 1158, column: 9)
!2324 = !DILocation(line: 1158, column: 9, scope: !2323, atomGroup: 5, atomRank: 2)
!2325 = !DILocation(line: 1158, column: 9, scope: !2323, atomGroup: 5, atomRank: 1)
!2326 = !DILocation(line: 1161, column: 9, scope: !2327)
!2327 = distinct !DILexicalBlock(scope: !2305, file: !15, line: 1161, column: 9)
!2328 = !DILocation(line: 1161, column: 9, scope: !2327, atomGroup: 7, atomRank: 2)
!2329 = !DILocation(line: 1161, column: 9, scope: !2327, atomGroup: 7, atomRank: 1)
!2330 = !DILocation(line: 1164, column: 9, scope: !2331)
!2331 = distinct !DILexicalBlock(scope: !2305, file: !15, line: 1164, column: 9)
!2332 = !DILocation(line: 1164, column: 9, scope: !2331, atomGroup: 9, atomRank: 2)
!2333 = !DILocation(line: 1164, column: 9, scope: !2331, atomGroup: 9, atomRank: 1)
!2334 = !DILocation(line: 1167, column: 9, scope: !2335)
!2335 = distinct !DILexicalBlock(scope: !2305, file: !15, line: 1167, column: 9)
!2336 = !DILocation(line: 1167, column: 9, scope: !2335, atomGroup: 11, atomRank: 2)
!2337 = !DILocation(line: 1167, column: 9, scope: !2335, atomGroup: 11, atomRank: 1)
!2338 = !DILocation(line: 1170, column: 9, scope: !2339)
!2339 = distinct !DILexicalBlock(scope: !2305, file: !15, line: 1170, column: 9)
!2340 = !DILocation(line: 1170, column: 9, scope: !2339, atomGroup: 13, atomRank: 2)
!2341 = !DILocation(line: 1170, column: 9, scope: !2339, atomGroup: 13, atomRank: 1)
!2342 = !DILocation(line: 1173, column: 5, scope: !2305)
!2343 = !DILocation(line: 1174, column: 1, scope: !2305, atomGroup: 15, atomRank: 1)
!2344 = distinct !DISubprogram(name: "EftEmit_UpdateNodes", scope: !15, file: !15, line: 1178, type: !2345, scopeLine: 1178, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2347, keyInstructions: true)
!2345 = !DISubroutineType(types: !2346)
!2346 = !{null, !2308, !1215, !37}
!2347 = !{!2348, !2349, !2350, !2351, !2353, !2354}
!2348 = !DILocalVariable(name: "owner", arg: 1, scope: !2344, file: !15, line: 1178, type: !2308)
!2349 = !DILocalVariable(name: "nodes", arg: 2, scope: !2344, file: !15, line: 1178, type: !1215)
!2350 = !DILocalVariable(name: "req", arg: 3, scope: !2344, file: !15, line: 1178, type: !37)
!2351 = !DILocalVariable(name: "bits", scope: !2344, file: !15, line: 1179, type: !2352)
!2352 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 192, elements: !186)
!2353 = !DILocalVariable(name: "objId", scope: !2344, file: !15, line: 1180, type: !37)
!2354 = !DILocalVariable(name: "i", scope: !2344, file: !15, line: 1181, type: !37)
!2355 = !DILocation(line: 0, scope: !2344)
!2356 = !DILocation(line: 1180, column: 24, scope: !2344, atomGroup: 2, atomRank: 2)
!2357 = !DILocation(line: 1183, column: 13, scope: !2358)
!2358 = distinct !DILexicalBlock(scope: !2344, file: !15, line: 1183, column: 9)
!2359 = !DILocation(line: 1183, column: 13, scope: !2358, atomGroup: 3, atomRank: 2)
!2360 = !DILocation(line: 1186, column: 16, scope: !2361)
!2361 = distinct !DILexicalBlock(scope: !2344, file: !15, line: 1186, column: 9)
!2362 = !DILocation(line: 1183, column: 13, scope: !2358, atomGroup: 3, atomRank: 1)
!2363 = !DILocation(line: 1184, column: 22, scope: !2364, atomGroup: 4, atomRank: 2)
!2364 = distinct !DILexicalBlock(scope: !2358, file: !15, line: 1183, column: 22)
!2365 = !DILocation(line: 1184, column: 22, scope: !2364, atomGroup: 4, atomRank: 1)
!2366 = !DILocation(line: 1185, column: 5, scope: !2364)
!2367 = !DILocation(line: 1186, column: 22, scope: !2361)
!2368 = !DILocation(line: 1186, column: 22, scope: !2361, atomGroup: 5, atomRank: 2)
!2369 = !DILocation(line: 1186, column: 22, scope: !2361, atomGroup: 5, atomRank: 1)
!2370 = !DILocation(line: 1189, column: 16, scope: !2371)
!2371 = distinct !DILexicalBlock(scope: !2344, file: !15, line: 1189, column: 9)
!2372 = !DILocation(line: 1189, column: 23, scope: !2371)
!2373 = !DILocation(line: 1189, column: 29, scope: !2371)
!2374 = !DILocation(line: 1189, column: 29, scope: !2371, atomGroup: 7, atomRank: 2)
!2375 = !DILocation(line: 1189, column: 29, scope: !2371, atomGroup: 7, atomRank: 1)
!2376 = !DILocation(line: 1209, column: 9, scope: !2377, atomGroup: 173, atomRank: 1)
!2377 = distinct !DILexicalBlock(scope: !2371, file: !15, line: 1208, column: 12)
!2378 = !DILocation(line: 1191, column: 26, scope: !2379)
!2379 = distinct !DILexicalBlock(scope: !2380, file: !15, line: 1191, column: 17)
!2380 = distinct !DILexicalBlock(scope: !2381, file: !15, line: 1190, column: 33)
!2381 = distinct !DILexicalBlock(scope: !2382, file: !15, line: 1190, column: 9)
!2382 = distinct !DILexicalBlock(scope: !2371, file: !15, line: 1189, column: 34)
!2383 = !DILocation(line: 1191, column: 37, scope: !2379)
!2384 = !DILocation(line: 1191, column: 32, scope: !2379)
!2385 = !DILocation(line: 1191, column: 32, scope: !2379, atomGroup: 11, atomRank: 2)
!2386 = !DILocation(line: 1191, column: 17, scope: !2379, atomGroup: 11, atomRank: 1)
!2387 = !DILocation(line: 1192, column: 27, scope: !2388)
!2388 = distinct !DILexicalBlock(scope: !2389, file: !15, line: 1192, column: 21)
!2389 = distinct !DILexicalBlock(scope: !2379, file: !15, line: 1191, column: 51)
!2390 = !DILocation(line: 1192, column: 25, scope: !2388)
!2391 = !DILocation(line: 1192, column: 25, scope: !2388, atomGroup: 12, atomRank: 2)
!2392 = !DILocation(line: 1192, column: 25, scope: !2388, atomGroup: 12, atomRank: 1)
!2393 = !DILocation(line: 1193, column: 34, scope: !2394, atomGroup: 13, atomRank: 2)
!2394 = distinct !DILexicalBlock(scope: !2388, file: !15, line: 1192, column: 36)
!2395 = !DILocation(line: 1193, column: 34, scope: !2394, atomGroup: 13, atomRank: 1)
!2396 = !DILocation(line: 1194, column: 48, scope: !2394)
!2397 = !DILocation(line: 1194, column: 55, scope: !2394)
!2398 = !DILocation(line: 1194, column: 41, scope: !2394)
!2399 = !DILocation(line: 1194, column: 41, scope: !2394, atomGroup: 14, atomRank: 3)
!2400 = !DILocation(line: 1194, column: 41, scope: !2394, atomGroup: 14, atomRank: 2)
!2401 = !DILocation(line: 1194, column: 21, scope: !2394)
!2402 = !DILocation(line: 1194, column: 39, scope: !2394, atomGroup: 14, atomRank: 1)
!2403 = !DILocation(line: 1195, column: 17, scope: !2394)
!2404 = !DILocation(line: 1197, column: 24, scope: !2405)
!2405 = distinct !DILexicalBlock(scope: !2380, file: !15, line: 1197, column: 17)
!2406 = !DILocation(line: 1197, column: 30, scope: !2405)
!2407 = !DILocation(line: 1197, column: 30, scope: !2405, atomGroup: 15, atomRank: 2)
!2408 = !DILocation(line: 1197, column: 30, scope: !2405, atomGroup: 15, atomRank: 1)
!2409 = !DILocation(line: 1198, column: 46, scope: !2410)
!2410 = distinct !DILexicalBlock(scope: !2405, file: !15, line: 1197, column: 48)
!2411 = !DILocation(line: 1199, column: 13, scope: !2410)
!2412 = !DILocation(line: 1199, column: 37, scope: !2413)
!2413 = distinct !DILexicalBlock(scope: !2405, file: !15, line: 1199, column: 24)
!2414 = !DILocation(line: 1199, column: 37, scope: !2413, atomGroup: 16, atomRank: 2)
!2415 = !DILocation(line: 1199, column: 37, scope: !2413, atomGroup: 16, atomRank: 1)
!2416 = !DILocation(line: 1200, column: 66, scope: !2417)
!2417 = distinct !DILexicalBlock(scope: !2413, file: !15, line: 1199, column: 42)
!2418 = !DILocation(line: 0, scope: !2405)
!2419 = !DILocation(line: 1202, column: 24, scope: !2420)
!2420 = distinct !DILexicalBlock(scope: !2380, file: !15, line: 1202, column: 17)
!2421 = !DILocation(line: 1202, column: 35, scope: !2420)
!2422 = !DILocation(line: 1202, column: 30, scope: !2420)
!2423 = !DILocation(line: 1202, column: 30, scope: !2420, atomGroup: 17, atomRank: 2)
!2424 = !DILocation(line: 1202, column: 30, scope: !2420, atomGroup: 17, atomRank: 1)
!2425 = !DILocation(line: 1203, column: 46, scope: !2426)
!2426 = distinct !DILexicalBlock(scope: !2420, file: !15, line: 1202, column: 52)
!2427 = !DILocation(line: 1203, column: 61, scope: !2426)
!2428 = !DILocation(line: 1203, column: 81, scope: !2426)
!2429 = !DILocation(line: 1203, column: 17, scope: !2426)
!2430 = !DILocation(line: 1204, column: 13, scope: !2426)
!2431 = !DILocation(line: 1204, column: 37, scope: !2432)
!2432 = distinct !DILexicalBlock(scope: !2420, file: !15, line: 1204, column: 24)
!2433 = !DILocation(line: 1204, column: 37, scope: !2432, atomGroup: 18, atomRank: 2)
!2434 = !DILocation(line: 1204, column: 37, scope: !2432, atomGroup: 18, atomRank: 1)
!2435 = !DILocation(line: 1205, column: 61, scope: !2436)
!2436 = distinct !DILexicalBlock(scope: !2432, file: !15, line: 1204, column: 42)
!2437 = !DILocation(line: 1205, column: 66, scope: !2436)
!2438 = !DILocation(line: 1205, column: 81, scope: !2436)
!2439 = !DILocation(line: 1205, column: 17, scope: !2436)
!2440 = !DILocation(line: 1206, column: 13, scope: !2436)
!2441 = !DILocation(line: 1190, column: 29, scope: !2381, atomGroup: 19, atomRank: 2)
!2442 = !DILocation(line: 1190, column: 23, scope: !2381, atomGroup: 9, atomRank: 1)
!2443 = !DILocation(line: 1190, column: 9, scope: !2382, atomGroup: 10, atomRank: 1)
!2444 = distinct !{!2444, !2445, !2446}
!2445 = !DILocation(line: 1190, column: 9, scope: !2382)
!2446 = !DILocation(line: 1207, column: 9, scope: !2382)
!2447 = !DILocation(line: 1210, column: 26, scope: !2448)
!2448 = distinct !DILexicalBlock(scope: !2449, file: !15, line: 1210, column: 17)
!2449 = distinct !DILexicalBlock(scope: !2450, file: !15, line: 1209, column: 33)
!2450 = distinct !DILexicalBlock(scope: !2377, file: !15, line: 1209, column: 9)
!2451 = !DILocation(line: 1210, column: 37, scope: !2448)
!2452 = !DILocation(line: 1210, column: 32, scope: !2448)
!2453 = !DILocation(line: 1210, column: 32, scope: !2448, atomGroup: 24, atomRank: 2)
!2454 = !DILocation(line: 1210, column: 17, scope: !2448, atomGroup: 24, atomRank: 1)
!2455 = !DILocation(line: 1211, column: 27, scope: !2456)
!2456 = distinct !DILexicalBlock(scope: !2457, file: !15, line: 1211, column: 21)
!2457 = distinct !DILexicalBlock(scope: !2448, file: !15, line: 1210, column: 51)
!2458 = !DILocation(line: 1211, column: 25, scope: !2456)
!2459 = !DILocation(line: 1211, column: 25, scope: !2456, atomGroup: 25, atomRank: 2)
!2460 = !DILocation(line: 1211, column: 25, scope: !2456, atomGroup: 25, atomRank: 1)
!2461 = !DILocation(line: 1212, column: 34, scope: !2462, atomGroup: 26, atomRank: 2)
!2462 = distinct !DILexicalBlock(scope: !2456, file: !15, line: 1211, column: 36)
!2463 = !DILocation(line: 1212, column: 34, scope: !2462, atomGroup: 26, atomRank: 1)
!2464 = !DILocation(line: 1213, column: 52, scope: !2465)
!2465 = distinct !DILexicalBlock(scope: !2462, file: !15, line: 1213, column: 25)
!2466 = !DILocation(line: 1213, column: 25, scope: !2465)
!2467 = !DILocation(line: 1213, column: 25, scope: !2465, atomGroup: 27, atomRank: 2)
!2468 = !DILocation(line: 1213, column: 25, scope: !2465, atomGroup: 27, atomRank: 1)
!2469 = !DILocation(line: 1214, column: 43, scope: !2470)
!2470 = distinct !DILexicalBlock(scope: !2465, file: !15, line: 1213, column: 62)
!2471 = !DILocation(line: 1214, column: 38, scope: !2470)
!2472 = !DILocation(line: 1214, column: 38, scope: !2470, atomGroup: 28, atomRank: 2)
!2473 = !DILocation(line: 1214, column: 38, scope: !2470, atomGroup: 28, atomRank: 1)
!2474 = !DILocation(line: 1215, column: 62, scope: !2470)
!2475 = !DILocation(line: 1215, column: 82, scope: !2470)
!2476 = !DILocation(line: 1215, column: 25, scope: !2470)
!2477 = !DILocation(line: 1216, column: 21, scope: !2470)
!2478 = !DILocation(line: 1217, column: 45, scope: !2479, atomGroup: 29, atomRank: 2)
!2479 = distinct !DILexicalBlock(scope: !2465, file: !15, line: 1216, column: 28)
!2480 = !DILocation(line: 1217, column: 25, scope: !2479)
!2481 = !DILocation(line: 1217, column: 43, scope: !2479, atomGroup: 29, atomRank: 1)
!2482 = !DILocation(line: 1221, column: 24, scope: !2483)
!2483 = distinct !DILexicalBlock(scope: !2449, file: !15, line: 1221, column: 17)
!2484 = !DILocation(line: 1221, column: 30, scope: !2483)
!2485 = !DILocation(line: 1221, column: 30, scope: !2483, atomGroup: 30, atomRank: 2)
!2486 = !DILocation(line: 1221, column: 30, scope: !2483, atomGroup: 30, atomRank: 1)
!2487 = !DILocation(line: 1222, column: 46, scope: !2488)
!2488 = distinct !DILexicalBlock(scope: !2483, file: !15, line: 1221, column: 48)
!2489 = !DILocation(line: 1223, column: 13, scope: !2488)
!2490 = !DILocation(line: 1223, column: 37, scope: !2491)
!2491 = distinct !DILexicalBlock(scope: !2483, file: !15, line: 1223, column: 24)
!2492 = !DILocation(line: 1223, column: 37, scope: !2491, atomGroup: 31, atomRank: 2)
!2493 = !DILocation(line: 1223, column: 37, scope: !2491, atomGroup: 31, atomRank: 1)
!2494 = !DILocation(line: 1224, column: 66, scope: !2495)
!2495 = distinct !DILexicalBlock(scope: !2491, file: !15, line: 1223, column: 42)
!2496 = !DILocation(line: 0, scope: !2483)
!2497 = !DILocation(line: 1226, column: 24, scope: !2498)
!2498 = distinct !DILexicalBlock(scope: !2449, file: !15, line: 1226, column: 17)
!2499 = !DILocation(line: 1226, column: 35, scope: !2498)
!2500 = !DILocation(line: 1226, column: 30, scope: !2498)
!2501 = !DILocation(line: 1226, column: 30, scope: !2498, atomGroup: 32, atomRank: 2)
!2502 = !DILocation(line: 1226, column: 30, scope: !2498, atomGroup: 32, atomRank: 1)
!2503 = !DILocation(line: 1227, column: 46, scope: !2504)
!2504 = distinct !DILexicalBlock(scope: !2498, file: !15, line: 1226, column: 52)
!2505 = !DILocation(line: 1227, column: 61, scope: !2504)
!2506 = !DILocation(line: 1227, column: 81, scope: !2504)
!2507 = !DILocation(line: 1227, column: 17, scope: !2504)
!2508 = !DILocation(line: 1228, column: 13, scope: !2504)
!2509 = !DILocation(line: 1228, column: 37, scope: !2510)
!2510 = distinct !DILexicalBlock(scope: !2498, file: !15, line: 1228, column: 24)
!2511 = !DILocation(line: 1228, column: 37, scope: !2510, atomGroup: 33, atomRank: 2)
!2512 = !DILocation(line: 1228, column: 37, scope: !2510, atomGroup: 33, atomRank: 1)
!2513 = !DILocation(line: 1229, column: 61, scope: !2514)
!2514 = distinct !DILexicalBlock(scope: !2510, file: !15, line: 1228, column: 42)
!2515 = !DILocation(line: 1229, column: 66, scope: !2514)
!2516 = !DILocation(line: 1229, column: 81, scope: !2514)
!2517 = !DILocation(line: 1229, column: 17, scope: !2514)
!2518 = !DILocation(line: 1230, column: 13, scope: !2514)
!2519 = !DILocation(line: 1231, column: 24, scope: !2520)
!2520 = distinct !DILexicalBlock(scope: !2449, file: !15, line: 1231, column: 17)
!2521 = !DILocation(line: 1231, column: 31, scope: !2520)
!2522 = !DILocation(line: 1231, column: 37, scope: !2520)
!2523 = !DILocation(line: 1231, column: 37, scope: !2520, atomGroup: 34, atomRank: 2)
!2524 = !DILocation(line: 1231, column: 37, scope: !2520, atomGroup: 34, atomRank: 1)
!2525 = !DILocation(line: 1232, column: 30, scope: !2526)
!2526 = distinct !DILexicalBlock(scope: !2527, file: !15, line: 1232, column: 21)
!2527 = distinct !DILexicalBlock(scope: !2520, file: !15, line: 1231, column: 42)
!2528 = !DILocation(line: 1232, column: 42, scope: !2526)
!2529 = !DILocation(line: 1232, column: 37, scope: !2526)
!2530 = !DILocation(line: 1232, column: 37, scope: !2526, atomGroup: 35, atomRank: 2)
!2531 = !DILocation(line: 1232, column: 21, scope: !2526, atomGroup: 35, atomRank: 1)
!2532 = !DILocation(line: 1233, column: 31, scope: !2533)
!2533 = distinct !DILexicalBlock(scope: !2534, file: !15, line: 1233, column: 25)
!2534 = distinct !DILexicalBlock(scope: !2526, file: !15, line: 1232, column: 50)
!2535 = !DILocation(line: 1233, column: 29, scope: !2533)
!2536 = !DILocation(line: 1233, column: 29, scope: !2533, atomGroup: 36, atomRank: 2)
!2537 = !DILocation(line: 1233, column: 29, scope: !2533, atomGroup: 36, atomRank: 1)
!2538 = !DILocation(line: 1234, column: 39, scope: !2539, atomGroup: 37, atomRank: 2)
!2539 = distinct !DILexicalBlock(scope: !2533, file: !15, line: 1233, column: 40)
!2540 = !DILocation(line: 1234, column: 39, scope: !2539, atomGroup: 37, atomRank: 1)
!2541 = !DILocation(line: 1235, column: 38, scope: !2539)
!2542 = !DILocation(line: 1235, column: 38, scope: !2539, atomGroup: 38, atomRank: 2)
!2543 = !DILocation(line: 1235, column: 38, scope: !2539, atomGroup: 38, atomRank: 1)
!2544 = !DILocation(line: 1236, column: 49, scope: !2539)
!2545 = !DILocation(line: 1236, column: 56, scope: !2539)
!2546 = !DILocation(line: 1236, column: 42, scope: !2539)
!2547 = !DILocation(line: 1236, column: 42, scope: !2539, atomGroup: 39, atomRank: 3)
!2548 = !DILocation(line: 1236, column: 42, scope: !2539, atomGroup: 39, atomRank: 2)
!2549 = !DILocation(line: 1236, column: 25, scope: !2539)
!2550 = !DILocation(line: 1236, column: 40, scope: !2539, atomGroup: 39, atomRank: 1)
!2551 = !DILocation(line: 1237, column: 21, scope: !2539)
!2552 = !DILocation(line: 1239, column: 28, scope: !2553)
!2553 = distinct !DILexicalBlock(scope: !2527, file: !15, line: 1239, column: 21)
!2554 = !DILocation(line: 1239, column: 35, scope: !2553)
!2555 = !DILocation(line: 1239, column: 35, scope: !2553, atomGroup: 40, atomRank: 2)
!2556 = !DILocation(line: 1239, column: 35, scope: !2553, atomGroup: 40, atomRank: 1)
!2557 = !DILocation(line: 1240, column: 50, scope: !2558)
!2558 = distinct !DILexicalBlock(scope: !2553, file: !15, line: 1239, column: 47)
!2559 = !DILocation(line: 1241, column: 17, scope: !2558)
!2560 = !DILocation(line: 1241, column: 42, scope: !2561)
!2561 = distinct !DILexicalBlock(scope: !2553, file: !15, line: 1241, column: 28)
!2562 = !DILocation(line: 1241, column: 42, scope: !2561, atomGroup: 41, atomRank: 2)
!2563 = !DILocation(line: 1241, column: 42, scope: !2561, atomGroup: 41, atomRank: 1)
!2564 = !DILocation(line: 1242, column: 67, scope: !2565)
!2565 = distinct !DILexicalBlock(scope: !2561, file: !15, line: 1241, column: 47)
!2566 = !DILocation(line: 0, scope: !2553)
!2567 = !DILocation(line: 1209, column: 29, scope: !2450, atomGroup: 42, atomRank: 2)
!2568 = !DILocation(line: 1209, column: 23, scope: !2450, atomGroup: 22, atomRank: 1)
!2569 = !DILocation(line: 1209, column: 9, scope: !2377, atomGroup: 23, atomRank: 1)
!2570 = distinct !{!2570, !2571, !2572}
!2571 = !DILocation(line: 1209, column: 9, scope: !2377)
!2572 = !DILocation(line: 1245, column: 9, scope: !2377)
!2573 = !DILocation(line: 1247, column: 1, scope: !2344, atomGroup: 44, atomRank: 1)
!2574 = !DISubprogram(name: "EftShot_HasTwoAttrs", scope: !15, file: !15, line: 52, type: !2575, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2575 = !DISubroutineType(types: !2576)
!2576 = !{!37, !37, !2577}
!2577 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !23, line: 20, baseType: !2578)
!2578 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!2579 = !DISubprogram(name: "EftShot_GetAttrPair", scope: !15, file: !15, line: 56, type: !2580, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2580 = !DISubroutineType(types: !2581)
!2581 = !{null, !37, !2577, !2582, !2582}
!2582 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 64)
!2583 = !DISubprogram(name: "EftShot_GetAttrKind", scope: !15, file: !15, line: 50, type: !2575, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2584 = distinct !DISubprogram(name: "EftEmit_SetNode", scope: !15, file: !15, line: 1250, type: !2585, scopeLine: 1250, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2587, keyInstructions: true)
!2585 = !DISubroutineType(types: !2586)
!2586 = !{null, !1215, !37, !37, !226}
!2587 = !{!2588, !2589, !2590, !2591}
!2588 = !DILocalVariable(name: "nodes", arg: 1, scope: !2584, file: !15, line: 1250, type: !1215)
!2589 = !DILocalVariable(name: "slot", arg: 2, scope: !2584, file: !15, line: 1250, type: !37)
!2590 = !DILocalVariable(name: "node", arg: 3, scope: !2584, file: !15, line: 1250, type: !37)
!2591 = !DILocalVariable(name: "pos", arg: 4, scope: !2584, file: !15, line: 1250, type: !226)
!2592 = !DILocation(line: 0, scope: !2584)
!2593 = !DILocation(line: 1251, column: 32, scope: !2584)
!2594 = !DILocation(line: 1251, column: 23, scope: !2584)
!2595 = !DILocation(line: 1251, column: 18, scope: !2584)
!2596 = !DILocation(line: 1251, column: 18, scope: !2584, atomGroup: 1, atomRank: 2)
!2597 = !DILocation(line: 1251, column: 18, scope: !2584, atomGroup: 1, atomRank: 1)
!2598 = !DILocation(line: 1252, column: 14, scope: !2599, atomGroup: 2, atomRank: 2)
!2599 = distinct !DILexicalBlock(scope: !2584, file: !15, line: 1252, column: 9)
!2600 = !DILocation(line: 1252, column: 14, scope: !2599, atomGroup: 2, atomRank: 1)
!2601 = !DILocation(line: 1253, column: 16, scope: !2602)
!2602 = distinct !DILexicalBlock(scope: !2599, file: !15, line: 1252, column: 20)
!2603 = !DILocation(line: 1253, column: 22, scope: !2602)
!2604 = !DILocation(line: 1253, column: 22, scope: !2602, atomGroup: 3, atomRank: 2)
!2605 = !DILocation(line: 1253, column: 22, scope: !2602, atomGroup: 3, atomRank: 1)
!2606 = !DILocation(line: 1254, column: 16, scope: !2602)
!2607 = !DILocation(line: 1254, column: 9, scope: !2602)
!2608 = !DILocation(line: 1254, column: 30, scope: !2602, atomGroup: 4, atomRank: 1)
!2609 = !DILocation(line: 1255, column: 5, scope: !2602)
!2610 = !DILocation(line: 1256, column: 20, scope: !2611)
!2611 = distinct !DILexicalBlock(scope: !2599, file: !15, line: 1255, column: 12)
!2612 = !DILocation(line: 1256, column: 38, scope: !2611)
!2613 = !DILocation(line: 1256, column: 9, scope: !2611)
!2614 = !DILocation(line: 1258, column: 1, scope: !2584, atomGroup: 5, atomRank: 1)
!2615 = distinct !DISubprogram(name: "EftEmit_SetNodePos", scope: !15, file: !15, line: 1261, type: !2616, scopeLine: 1261, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2618, keyInstructions: true)
!2616 = !DISubroutineType(types: !2617)
!2617 = !{null, !1215, !37, !226}
!2618 = !{!2619, !2620, !2621}
!2619 = !DILocalVariable(name: "nodes", arg: 1, scope: !2615, file: !15, line: 1261, type: !1215)
!2620 = !DILocalVariable(name: "slot", arg: 2, scope: !2615, file: !15, line: 1261, type: !37)
!2621 = !DILocalVariable(name: "pos", arg: 3, scope: !2615, file: !15, line: 1261, type: !226)
!2622 = !DILocation(line: 0, scope: !2615)
!2623 = !DILocation(line: 1262, column: 16, scope: !2615)
!2624 = !DILocation(line: 1262, column: 34, scope: !2615)
!2625 = !DILocation(line: 1262, column: 5, scope: !2615)
!2626 = !DILocation(line: 1263, column: 1, scope: !2615, atomGroup: 1, atomRank: 1)
!2627 = distinct !DISubprogram(name: "EftEmit_RefreshFixedNodes", scope: !15, file: !15, line: 1266, type: !2628, scopeLine: 1266, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2630, keyInstructions: true)
!2628 = !DISubroutineType(types: !2629)
!2629 = !{null, !37, !1215}
!2630 = !{!2631, !2632, !2633, !2634}
!2631 = !DILocalVariable(name: "objId", arg: 1, scope: !2627, file: !15, line: 1266, type: !37)
!2632 = !DILocalVariable(name: "nodes", arg: 2, scope: !2627, file: !15, line: 1266, type: !1215)
!2633 = !DILocalVariable(name: "i", scope: !2627, file: !15, line: 1267, type: !37)
!2634 = !DILocalVariable(name: "bit", scope: !2635, file: !15, line: 1270, type: !37)
!2635 = distinct !DILexicalBlock(scope: !2636, file: !15, line: 1269, column: 29)
!2636 = distinct !DILexicalBlock(scope: !2627, file: !15, line: 1269, column: 5)
!2637 = !DILocation(line: 0, scope: !2627)
!2638 = !DILocation(line: 0, scope: !2635)
!2639 = !DILocation(line: 1272, column: 21, scope: !2640)
!2640 = distinct !DILexicalBlock(scope: !2635, file: !15, line: 1272, column: 13)
!2641 = !DILocation(line: 1272, column: 27, scope: !2640)
!2642 = !DILocation(line: 1272, column: 27, scope: !2640, atomGroup: 5, atomRank: 2)
!2643 = !DILocation(line: 1272, column: 34, scope: !2640, atomGroup: 5, atomRank: 1)
!2644 = !DILocation(line: 1272, column: 45, scope: !2640)
!2645 = !DILocation(line: 1272, column: 51, scope: !2640)
!2646 = !DILocation(line: 1272, column: 51, scope: !2640, atomGroup: 6, atomRank: 2)
!2647 = !DILocation(line: 1272, column: 34, scope: !2640, atomGroup: 6, atomRank: 1)
!2648 = !DILocation(line: 1273, column: 57, scope: !2649)
!2649 = distinct !DILexicalBlock(scope: !2640, file: !15, line: 1272, column: 59)
!2650 = !DILocation(line: 1273, column: 77, scope: !2649)
!2651 = !DILocation(line: 1273, column: 13, scope: !2649)
!2652 = !DILocation(line: 1274, column: 9, scope: !2649)
!2653 = !DILocation(line: 1272, column: 27, scope: !2640, atomGroup: 177, atomRank: 2)
!2654 = !DILocation(line: 1272, column: 34, scope: !2640, atomGroup: 177, atomRank: 1)
!2655 = !DILocation(line: 1272, column: 51, scope: !2640, atomGroup: 178, atomRank: 2)
!2656 = !DILocation(line: 1272, column: 34, scope: !2640, atomGroup: 178, atomRank: 1)
!2657 = !DILocation(line: 1273, column: 42, scope: !2649)
!2658 = !DILocation(line: 1272, column: 27, scope: !2640, atomGroup: 183, atomRank: 2)
!2659 = !DILocation(line: 1272, column: 34, scope: !2640, atomGroup: 183, atomRank: 1)
!2660 = !DILocation(line: 1272, column: 51, scope: !2640, atomGroup: 184, atomRank: 2)
!2661 = !DILocation(line: 1272, column: 34, scope: !2640, atomGroup: 184, atomRank: 1)
!2662 = !DILocation(line: 1272, column: 27, scope: !2640, atomGroup: 189, atomRank: 2)
!2663 = !DILocation(line: 1272, column: 34, scope: !2640, atomGroup: 189, atomRank: 1)
!2664 = !DILocation(line: 1272, column: 51, scope: !2640, atomGroup: 190, atomRank: 2)
!2665 = !DILocation(line: 1272, column: 34, scope: !2640, atomGroup: 190, atomRank: 1)
!2666 = !DILocation(line: 1272, column: 27, scope: !2640, atomGroup: 195, atomRank: 2)
!2667 = !DILocation(line: 1272, column: 34, scope: !2640, atomGroup: 195, atomRank: 1)
!2668 = !DILocation(line: 1272, column: 51, scope: !2640, atomGroup: 196, atomRank: 2)
!2669 = !DILocation(line: 1272, column: 34, scope: !2640, atomGroup: 196, atomRank: 1)
!2670 = !DILocation(line: 1272, column: 27, scope: !2640, atomGroup: 201, atomRank: 2)
!2671 = !DILocation(line: 1272, column: 34, scope: !2640, atomGroup: 201, atomRank: 1)
!2672 = !DILocation(line: 1272, column: 51, scope: !2640, atomGroup: 202, atomRank: 2)
!2673 = !DILocation(line: 1272, column: 34, scope: !2640, atomGroup: 202, atomRank: 1)
!2674 = !DILocation(line: 1276, column: 1, scope: !2627, atomGroup: 9, atomRank: 1)
!2675 = distinct !DISubprogram(name: "EftEmit_UpdateTrailWidth", scope: !15, file: !15, line: 1279, type: !1844, scopeLine: 1279, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2676, keyInstructions: true)
!2676 = !{!2677, !2678, !2679, !2680, !2683, !2684, !2685, !2686}
!2677 = !DILocalVariable(name: "set", arg: 1, scope: !2675, file: !15, line: 1279, type: !216)
!2678 = !DILocalVariable(name: "state", arg: 2, scope: !2675, file: !15, line: 1279, type: !1197)
!2679 = !DILocalVariable(name: "hdr", scope: !2675, file: !15, line: 1280, type: !44)
!2680 = !DILocalVariable(name: "total", scope: !2681, file: !15, line: 1283, type: !22)
!2681 = distinct !DILexicalBlock(scope: !2682, file: !15, line: 1282, column: 34)
!2682 = distinct !DILexicalBlock(scope: !2675, file: !15, line: 1282, column: 9)
!2683 = !DILocalVariable(name: "first", scope: !2681, file: !15, line: 1284, type: !22)
!2684 = !DILocalVariable(name: "t", scope: !2681, file: !15, line: 1285, type: !22)
!2685 = !DILocalVariable(name: "d", scope: !2681, file: !15, line: 1286, type: !22)
!2686 = !DILocalVariable(name: "r", scope: !2681, file: !15, line: 1287, type: !22)
!2687 = !DILocation(line: 0, scope: !2675)
!2688 = !DILocation(line: 1280, column: 44, scope: !2675, atomGroup: 1, atomRank: 2)
!2689 = !DILocation(line: 1282, column: 23, scope: !2682)
!2690 = !DILocation(line: 1282, column: 16, scope: !2682, atomGroup: 2, atomRank: 2)
!2691 = !DILocation(line: 1282, column: 16, scope: !2682, atomGroup: 2, atomRank: 1)
!2692 = !DILocation(line: 1283, column: 36, scope: !2681, atomGroup: 3, atomRank: 2)
!2693 = !DILocation(line: 0, scope: !2681)
!2694 = !DILocation(line: 1289, column: 30, scope: !2681)
!2695 = !DILocation(line: 1289, column: 23, scope: !2681, atomGroup: 4, atomRank: 2)
!2696 = !DILocation(line: 1290, column: 20, scope: !2681)
!2697 = !DILocation(line: 1290, column: 30, scope: !2681, atomGroup: 5, atomRank: 2)
!2698 = !DILocation(line: 1291, column: 26, scope: !2681, atomGroup: 6, atomRank: 1)
!2699 = !DILocation(line: 1292, column: 15, scope: !2700, atomGroup: 7, atomRank: 2)
!2700 = distinct !DILexicalBlock(scope: !2681, file: !15, line: 1292, column: 13)
!2701 = !DILocation(line: 1292, column: 15, scope: !2700, atomGroup: 7, atomRank: 1)
!2702 = !DILocation(line: 1293, column: 19, scope: !2703, atomGroup: 8, atomRank: 2)
!2703 = distinct !DILexicalBlock(scope: !2700, file: !15, line: 1292, column: 24)
!2704 = !DILocation(line: 1294, column: 22, scope: !2703)
!2705 = !DILocation(line: 1294, column: 36, scope: !2703)
!2706 = !DILocation(line: 1294, column: 29, scope: !2703, atomGroup: 9, atomRank: 2)
!2707 = !DILocation(line: 1295, column: 49, scope: !2703)
!2708 = !DILocation(line: 1295, column: 45, scope: !2703, atomGroup: 10, atomRank: 2)
!2709 = !DILocation(line: 1295, column: 20, scope: !2703)
!2710 = !DILocation(line: 1295, column: 31, scope: !2703, atomGroup: 10, atomRank: 1)
!2711 = !DILocation(line: 1296, column: 35, scope: !2712, atomGroup: 11, atomRank: 2)
!2712 = distinct !DILexicalBlock(scope: !2703, file: !15, line: 1296, column: 17)
!2713 = !DILocation(line: 1296, column: 35, scope: !2712, atomGroup: 11, atomRank: 1)
!2714 = !DILocation(line: 1297, column: 35, scope: !2715, atomGroup: 12, atomRank: 1)
!2715 = distinct !DILexicalBlock(scope: !2712, file: !15, line: 1296, column: 45)
!2716 = !DILocation(line: 1298, column: 13, scope: !2715)
!2717 = !DILocation(line: 1299, column: 22, scope: !2718, atomGroup: 13, atomRank: 2)
!2718 = distinct !DILexicalBlock(scope: !2700, file: !15, line: 1299, column: 20)
!2719 = !DILocation(line: 1299, column: 22, scope: !2718, atomGroup: 13, atomRank: 1)
!2720 = !DILocation(line: 1300, column: 20, scope: !2721)
!2721 = distinct !DILexicalBlock(scope: !2718, file: !15, line: 1299, column: 31)
!2722 = !DILocation(line: 1300, column: 38, scope: !2721)
!2723 = !DILocation(line: 1300, column: 29, scope: !2721, atomGroup: 14, atomRank: 2)
!2724 = !DILocation(line: 1301, column: 22, scope: !2721)
!2725 = !DILocation(line: 1301, column: 36, scope: !2721)
!2726 = !DILocation(line: 1301, column: 29, scope: !2721, atomGroup: 15, atomRank: 2)
!2727 = !DILocation(line: 1302, column: 49, scope: !2721)
!2728 = !DILocation(line: 1302, column: 45, scope: !2721, atomGroup: 16, atomRank: 2)
!2729 = !DILocation(line: 1302, column: 20, scope: !2721)
!2730 = !DILocation(line: 1302, column: 31, scope: !2721, atomGroup: 16, atomRank: 1)
!2731 = !DILocation(line: 1303, column: 35, scope: !2732, atomGroup: 17, atomRank: 2)
!2732 = distinct !DILexicalBlock(scope: !2721, file: !15, line: 1303, column: 17)
!2733 = !DILocation(line: 1303, column: 35, scope: !2732, atomGroup: 17, atomRank: 1)
!2734 = !DILocation(line: 1304, column: 35, scope: !2735, atomGroup: 18, atomRank: 1)
!2735 = distinct !DILexicalBlock(scope: !2732, file: !15, line: 1303, column: 45)
!2736 = !DILocation(line: 1305, column: 13, scope: !2735)
!2737 = !DILocation(line: 1307, column: 38, scope: !2738)
!2738 = distinct !DILexicalBlock(scope: !2718, file: !15, line: 1306, column: 16)
!2739 = !DILocation(line: 1307, column: 38, scope: !2738, atomGroup: 19, atomRank: 2)
!2740 = !DILocation(line: 1307, column: 20, scope: !2738)
!2741 = !DILocation(line: 1307, column: 31, scope: !2738, atomGroup: 19, atomRank: 1)
!2742 = !DILocation(line: 1310, column: 35, scope: !2743)
!2743 = distinct !DILexicalBlock(scope: !2682, file: !15, line: 1309, column: 12)
!2744 = !DILocation(line: 1310, column: 16, scope: !2743)
!2745 = !DILocation(line: 1310, column: 27, scope: !2743)
!2746 = !DILocation(line: 1310, column: 27, scope: !2743, atomGroup: 20, atomRank: 2)
!2747 = !DILocation(line: 1310, column: 27, scope: !2743, atomGroup: 20, atomRank: 1)
!2748 = !DILocation(line: 1311, column: 27, scope: !2749)
!2749 = distinct !DILexicalBlock(scope: !2743, file: !15, line: 1311, column: 13)
!2750 = !DILocation(line: 1311, column: 20, scope: !2749, atomGroup: 21, atomRank: 2)
!2751 = !DILocation(line: 1311, column: 34, scope: !2749, atomGroup: 21, atomRank: 1)
!2752 = !DILocation(line: 0, scope: !2749)
!2753 = !DILocation(line: 1315, column: 1, scope: !2675, atomGroup: 24, atomRank: 1)
!2754 = distinct !DISubprogram(name: "EftEmit_GetTrailWidth", scope: !15, file: !15, line: 1318, type: !2755, scopeLine: 1318, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2757, keyInstructions: true)
!2755 = !DISubroutineType(types: !2756)
!2756 = !{!22, !1197}
!2757 = !{!2758}
!2758 = !DILocalVariable(name: "state", arg: 1, scope: !2754, file: !15, line: 1318, type: !1197)
!2759 = !DILocation(line: 0, scope: !2754)
!2760 = !DILocation(line: 1319, column: 19, scope: !2754)
!2761 = !DILocation(line: 1319, column: 19, scope: !2754, atomGroup: 1, atomRank: 2)
!2762 = !DILocation(line: 1319, column: 5, scope: !2754, atomGroup: 1, atomRank: 1)
!2763 = distinct !DISubprogram(name: "EftEmit_HasWidth2", scope: !15, file: !15, line: 1323, type: !2764, scopeLine: 1323, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2766, keyInstructions: true)
!2764 = !DISubroutineType(types: !2765)
!2765 = !{!37, !216}
!2766 = !{!2767}
!2767 = !DILocalVariable(name: "set", arg: 1, scope: !2763, file: !15, line: 1323, type: !216)
!2768 = !DILocation(line: 0, scope: !2763)
!2769 = !DILocation(line: 1324, column: 14, scope: !2770)
!2770 = distinct !DILexicalBlock(scope: !2763, file: !15, line: 1324, column: 9)
!2771 = !DILocation(line: 1324, column: 19, scope: !2770)
!2772 = !DILocation(line: 1328, column: 1, scope: !2763, atomGroup: 4, atomRank: 1)
!2773 = distinct !DISubprogram(name: "EftEmit_UpdateWidth2", scope: !15, file: !15, line: 1331, type: !1844, scopeLine: 1331, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2774, keyInstructions: true)
!2774 = !{!2775, !2776, !2777, !2778, !2781, !2782, !2783, !2784}
!2775 = !DILocalVariable(name: "set", arg: 1, scope: !2773, file: !15, line: 1331, type: !216)
!2776 = !DILocalVariable(name: "state", arg: 2, scope: !2773, file: !15, line: 1331, type: !1197)
!2777 = !DILocalVariable(name: "hdr", scope: !2773, file: !15, line: 1332, type: !44)
!2778 = !DILocalVariable(name: "total", scope: !2779, file: !15, line: 1335, type: !22)
!2779 = distinct !DILexicalBlock(scope: !2780, file: !15, line: 1334, column: 30)
!2780 = distinct !DILexicalBlock(scope: !2773, file: !15, line: 1334, column: 9)
!2781 = !DILocalVariable(name: "first", scope: !2779, file: !15, line: 1336, type: !22)
!2782 = !DILocalVariable(name: "t", scope: !2779, file: !15, line: 1337, type: !22)
!2783 = !DILocalVariable(name: "d", scope: !2779, file: !15, line: 1338, type: !22)
!2784 = !DILocalVariable(name: "r", scope: !2779, file: !15, line: 1339, type: !22)
!2785 = !DILocation(line: 0, scope: !2773)
!2786 = !DILocation(line: 1332, column: 44, scope: !2773, atomGroup: 1, atomRank: 2)
!2787 = !DILocation(line: 1334, column: 23, scope: !2780)
!2788 = !DILocation(line: 1334, column: 16, scope: !2780, atomGroup: 2, atomRank: 2)
!2789 = !DILocation(line: 1334, column: 16, scope: !2780, atomGroup: 2, atomRank: 1)
!2790 = !DILocation(line: 1335, column: 32, scope: !2779, atomGroup: 3, atomRank: 2)
!2791 = !DILocation(line: 0, scope: !2779)
!2792 = !DILocation(line: 1341, column: 20, scope: !2779)
!2793 = !DILocation(line: 1341, column: 26, scope: !2779, atomGroup: 4, atomRank: 2)
!2794 = !DILocation(line: 1342, column: 30, scope: !2779)
!2795 = !DILocation(line: 1342, column: 23, scope: !2779, atomGroup: 5, atomRank: 2)
!2796 = !DILocation(line: 1343, column: 22, scope: !2779, atomGroup: 6, atomRank: 1)
!2797 = !DILocation(line: 1344, column: 15, scope: !2798, atomGroup: 7, atomRank: 2)
!2798 = distinct !DILexicalBlock(scope: !2779, file: !15, line: 1344, column: 13)
!2799 = !DILocation(line: 1344, column: 15, scope: !2798, atomGroup: 7, atomRank: 1)
!2800 = !DILocation(line: 1345, column: 19, scope: !2801, atomGroup: 8, atomRank: 2)
!2801 = distinct !DILexicalBlock(scope: !2798, file: !15, line: 1344, column: 24)
!2802 = !DILocation(line: 1346, column: 22, scope: !2801)
!2803 = !DILocation(line: 1346, column: 32, scope: !2801)
!2804 = !DILocation(line: 1346, column: 25, scope: !2801, atomGroup: 9, atomRank: 2)
!2805 = !DILocation(line: 1347, column: 41, scope: !2801)
!2806 = !DILocation(line: 1347, column: 37, scope: !2801, atomGroup: 10, atomRank: 2)
!2807 = !DILocation(line: 1347, column: 20, scope: !2801)
!2808 = !DILocation(line: 1347, column: 27, scope: !2801, atomGroup: 10, atomRank: 1)
!2809 = !DILocation(line: 1348, column: 31, scope: !2810, atomGroup: 11, atomRank: 2)
!2810 = distinct !DILexicalBlock(scope: !2801, file: !15, line: 1348, column: 17)
!2811 = !DILocation(line: 1348, column: 31, scope: !2810, atomGroup: 11, atomRank: 1)
!2812 = !DILocation(line: 1349, column: 31, scope: !2813, atomGroup: 12, atomRank: 1)
!2813 = distinct !DILexicalBlock(scope: !2810, file: !15, line: 1348, column: 41)
!2814 = !DILocation(line: 1350, column: 13, scope: !2813)
!2815 = !DILocation(line: 1351, column: 22, scope: !2816, atomGroup: 13, atomRank: 2)
!2816 = distinct !DILexicalBlock(scope: !2798, file: !15, line: 1351, column: 20)
!2817 = !DILocation(line: 1351, column: 22, scope: !2816, atomGroup: 13, atomRank: 1)
!2818 = !DILocation(line: 1352, column: 20, scope: !2819)
!2819 = distinct !DILexicalBlock(scope: !2816, file: !15, line: 1351, column: 31)
!2820 = !DILocation(line: 1352, column: 38, scope: !2819)
!2821 = !DILocation(line: 1352, column: 29, scope: !2819, atomGroup: 14, atomRank: 2)
!2822 = !DILocation(line: 1353, column: 22, scope: !2819)
!2823 = !DILocation(line: 1353, column: 32, scope: !2819)
!2824 = !DILocation(line: 1353, column: 25, scope: !2819, atomGroup: 15, atomRank: 2)
!2825 = !DILocation(line: 1354, column: 41, scope: !2819)
!2826 = !DILocation(line: 1354, column: 37, scope: !2819, atomGroup: 16, atomRank: 2)
!2827 = !DILocation(line: 1354, column: 20, scope: !2819)
!2828 = !DILocation(line: 1354, column: 27, scope: !2819, atomGroup: 16, atomRank: 1)
!2829 = !DILocation(line: 1355, column: 31, scope: !2830, atomGroup: 17, atomRank: 2)
!2830 = distinct !DILexicalBlock(scope: !2819, file: !15, line: 1355, column: 17)
!2831 = !DILocation(line: 1355, column: 31, scope: !2830, atomGroup: 17, atomRank: 1)
!2832 = !DILocation(line: 1356, column: 31, scope: !2833, atomGroup: 18, atomRank: 1)
!2833 = distinct !DILexicalBlock(scope: !2830, file: !15, line: 1355, column: 41)
!2834 = !DILocation(line: 1357, column: 13, scope: !2833)
!2835 = !DILocation(line: 1359, column: 34, scope: !2836)
!2836 = distinct !DILexicalBlock(scope: !2816, file: !15, line: 1358, column: 16)
!2837 = !DILocation(line: 1359, column: 34, scope: !2836, atomGroup: 19, atomRank: 2)
!2838 = !DILocation(line: 1359, column: 20, scope: !2836)
!2839 = !DILocation(line: 1359, column: 27, scope: !2836, atomGroup: 19, atomRank: 1)
!2840 = !DILocation(line: 1362, column: 1, scope: !2773, atomGroup: 20, atomRank: 1)
!2841 = distinct !DISubprogram(name: "EftEmit_GetWidth2", scope: !15, file: !15, line: 1365, type: !2755, scopeLine: 1365, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2842, keyInstructions: true)
!2842 = !{!2843}
!2843 = !DILocalVariable(name: "state", arg: 1, scope: !2841, file: !15, line: 1365, type: !1197)
!2844 = !DILocation(line: 0, scope: !2841)
!2845 = !DILocation(line: 1366, column: 19, scope: !2841)
!2846 = !DILocation(line: 1366, column: 19, scope: !2841, atomGroup: 1, atomRank: 2)
!2847 = !DILocation(line: 1366, column: 5, scope: !2841, atomGroup: 1, atomRank: 1)
!2848 = distinct !DISubprogram(name: "EftSweep_AddMark", scope: !15, file: !15, line: 1373, type: !2849, scopeLine: 1373, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2865, keyInstructions: true)
!2849 = !DISubroutineType(types: !2850)
!2850 = !{null, !2851}
!2851 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2852, size: 64)
!2852 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTask", file: !33, line: 223, baseType: !2853)
!2853 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTask", file: !33, line: 215, size: 512, elements: !2854)
!2854 = !{!2855, !2856, !2857, !2858, !2859, !2863, !2864}
!2855 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !2853, file: !33, line: 216, baseType: !59, size: 8)
!2856 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !2853, file: !33, line: 217, baseType: !59, size: 8, offset: 8)
!2857 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !2853, file: !33, line: 218, baseType: !126, size: 16, offset: 16)
!2858 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2853, file: !33, line: 219, baseType: !37, size: 32, offset: 32)
!2859 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !2853, file: !33, line: 220, baseType: !2860, size: 384, offset: 64)
!2860 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 384, elements: !2861)
!2861 = !{!2862}
!2862 = !DISubrange(count: 48)
!2863 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !2853, file: !33, line: 221, baseType: !223, size: 32, offset: 448)
!2864 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !2853, file: !33, line: 222, baseType: !37, size: 32, offset: 480)
!2865 = !{!2866, !2867, !2868, !2869, !2921, !2936, !2937, !2940}
!2866 = !DILocalVariable(name: "task", arg: 1, scope: !2848, file: !15, line: 1373, type: !2851)
!2867 = !DILocalVariable(name: "dir", scope: !2848, file: !15, line: 1374, type: !4)
!2868 = !DILocalVariable(name: "v", scope: !2848, file: !15, line: 1375, type: !4)
!2869 = !DILocalVariable(name: "w", scope: !2848, file: !15, line: 1376, type: !2870)
!2870 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2871, size: 32)
!2871 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSweepWork", file: !33, line: 296, baseType: !2872)
!2872 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSweepWork", file: !33, line: 273, size: 15616, elements: !2873)
!2873 = !{!2874, !2875, !2876, !2884, !2885, !2886, !2887, !2889, !2890, !2909, !2910, !2911, !2912, !2913, !2914, !2915, !2916, !2917, !2918, !2919, !2920}
!2874 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !2872, file: !33, line: 274, baseType: !4, size: 128)
!2875 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !2872, file: !33, line: 275, baseType: !4, size: 128, offset: 128)
!2876 = !DIDerivedType(tag: DW_TAG_member, name: "pose", scope: !2872, file: !33, line: 276, baseType: !2877, size: 512, align: 64, offset: 256)
!2877 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftHitPose", file: !33, line: 231, baseType: !2878)
!2878 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftHitPose", file: !33, line: 226, size: 512, align: 64, elements: !2879)
!2879 = !{!2880, !2881, !2882, !2883}
!2880 = !DIDerivedType(tag: DW_TAG_member, name: "start", scope: !2878, file: !33, line: 227, baseType: !4, size: 128)
!2881 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !2878, file: !33, line: 228, baseType: !4, size: 128, offset: 128)
!2882 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !2878, file: !33, line: 229, baseType: !4, size: 128, offset: 256)
!2883 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !2878, file: !33, line: 230, baseType: !4, size: 128, offset: 384)
!2884 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !2872, file: !33, line: 278, baseType: !154, size: 32, offset: 768)
!2885 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !2872, file: !33, line: 279, baseType: !1198, size: 5728, offset: 800)
!2886 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !2872, file: !33, line: 280, baseType: !1216, size: 4736, offset: 6528)
!2887 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !2872, file: !33, line: 281, baseType: !2888, size: 32, offset: 11264)
!2888 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 32)
!2889 = !DIDerivedType(tag: DW_TAG_member, name: "unk584", scope: !2872, file: !33, line: 282, baseType: !1230, size: 96, offset: 11296)
!2890 = !DIDerivedType(tag: DW_TAG_member, name: "mark", scope: !2872, file: !33, line: 283, baseType: !2891, size: 3840, offset: 11392)
!2891 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2892, size: 3840, elements: !2907)
!2892 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSweepMark", file: !33, line: 259, baseType: !2893)
!2893 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSweepMark", file: !33, line: 254, size: 256, elements: !2894)
!2894 = !{!2895, !2903, !2904, !2905}
!2895 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !2893, file: !33, line: 255, baseType: !2896, size: 128, align: 64)
!2896 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftIVec4A", file: !33, line: 252, baseType: !2897)
!2897 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftIVec4A", file: !33, line: 250, size: 128, align: 64, elements: !2898)
!2898 = !{!2899, !2900, !2901, !2902}
!2899 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !2897, file: !33, line: 251, baseType: !22, size: 32)
!2900 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !2897, file: !33, line: 251, baseType: !22, size: 32, offset: 32)
!2901 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !2897, file: !33, line: 251, baseType: !22, size: 32, offset: 64)
!2902 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !2897, file: !33, line: 251, baseType: !22, size: 32, offset: 96)
!2903 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !2893, file: !33, line: 256, baseType: !37, size: 32, offset: 128)
!2904 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !2893, file: !33, line: 257, baseType: !22, size: 32, offset: 160)
!2905 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !2893, file: !33, line: 258, baseType: !2906, size: 64, offset: 192)
!2906 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 64, elements: !127)
!2907 = !{!2908}
!2908 = !DISubrange(count: 15)
!2909 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !2872, file: !33, line: 284, baseType: !22, size: 32, offset: 15232)
!2910 = !DIDerivedType(tag: DW_TAG_member, name: "angle", scope: !2872, file: !33, line: 285, baseType: !22, size: 32, offset: 15264)
!2911 = !DIDerivedType(tag: DW_TAG_member, name: "angleStep", scope: !2872, file: !33, line: 286, baseType: !22, size: 32, offset: 15296)
!2912 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2872, file: !33, line: 287, baseType: !37, size: 32, offset: 15328)
!2913 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !2872, file: !33, line: 288, baseType: !22, size: 32, offset: 15360)
!2914 = !DIDerivedType(tag: DW_TAG_member, name: "unk784", scope: !2872, file: !33, line: 289, baseType: !22, size: 32, offset: 15392)
!2915 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !2872, file: !33, line: 290, baseType: !22, size: 32, offset: 15424)
!2916 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !2872, file: !33, line: 291, baseType: !22, size: 32, offset: 15456)
!2917 = !DIDerivedType(tag: DW_TAG_member, name: "unk790", scope: !2872, file: !33, line: 292, baseType: !22, size: 32, offset: 15488)
!2918 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !2872, file: !33, line: 293, baseType: !22, size: 32, offset: 15520)
!2919 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !2872, file: !33, line: 294, baseType: !22, size: 32, offset: 15552)
!2920 = !DIDerivedType(tag: DW_TAG_member, name: "unk79C", scope: !2872, file: !33, line: 295, baseType: !37, size: 32, offset: 15584)
!2921 = !DILocalVariable(name: "hit", scope: !2848, file: !15, line: 1377, type: !2922)
!2922 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2923, size: 32)
!2923 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftIStageHit", file: !15, line: 94, baseType: !2924)
!2924 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftIStageHit", file: !15, line: 89, size: 544, elements: !2925)
!2925 = !{!2926, !2930, !2931, !2935}
!2926 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !2924, file: !15, line: 90, baseType: !2927, size: 128)
!2927 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 128, elements: !2928)
!2928 = !{!2929}
!2929 = !DISubrange(count: 16)
!2930 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !2924, file: !15, line: 91, baseType: !4, size: 128, offset: 128)
!2931 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !2924, file: !15, line: 92, baseType: !2932, size: 256, offset: 256)
!2932 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 256, elements: !2933)
!2933 = !{!2934}
!2934 = !DISubrange(count: 32)
!2935 = !DIDerivedType(tag: DW_TAG_member, name: "obj", scope: !2924, file: !15, line: 93, baseType: !37, size: 32, offset: 512)
!2936 = !DILocalVariable(name: "i", scope: !2848, file: !15, line: 1378, type: !37)
!2937 = !DILocalVariable(name: "active", scope: !2938, file: !15, line: 1381, type: !37)
!2938 = distinct !DILexicalBlock(scope: !2939, file: !15, line: 1380, column: 30)
!2939 = distinct !DILexicalBlock(scope: !2848, file: !15, line: 1380, column: 5)
!2940 = !DILocalVariable(name: "width", scope: !2941, file: !15, line: 1384, type: !22)
!2941 = distinct !DILexicalBlock(scope: !2942, file: !15, line: 1383, column: 26)
!2942 = distinct !DILexicalBlock(scope: !2938, file: !15, line: 1383, column: 13)
!2943 = distinct !DIAssignID()
!2944 = !DILocation(line: 0, scope: !2848)
!2945 = distinct !DIAssignID()
!2946 = !DILocation(line: 1374, column: 5, scope: !2848)
!2947 = !DILocation(line: 1375, column: 5, scope: !2848)
!2948 = !DILocation(line: 1376, column: 45, scope: !2848)
!2949 = !DILocation(line: 1376, column: 45, scope: !2848, atomGroup: 1, atomRank: 2)
!2950 = !DILocation(line: 1377, column: 41, scope: !2848, atomGroup: 2, atomRank: 3)
!2951 = !DILocation(line: 1377, column: 41, scope: !2848, atomGroup: 2, atomRank: 2)
!2952 = !DILocation(line: 1381, column: 33, scope: !2938)
!2953 = !DILocation(line: 1381, column: 33, scope: !2938, atomGroup: 6, atomRank: 2)
!2954 = !DILocation(line: 0, scope: !2938)
!2955 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 7, atomRank: 2)
!2956 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 7, atomRank: 1)
!2957 = !DILocation(line: 1381, column: 22, scope: !2938)
!2958 = !DILocation(line: 1381, column: 33, scope: !2938, atomGroup: 208, atomRank: 2)
!2959 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 209, atomRank: 2)
!2960 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 209, atomRank: 1)
!2961 = !DILocation(line: 1381, column: 33, scope: !2938, atomGroup: 213, atomRank: 2)
!2962 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 214, atomRank: 2)
!2963 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 214, atomRank: 1)
!2964 = !DILocation(line: 1381, column: 33, scope: !2938, atomGroup: 218, atomRank: 2)
!2965 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 219, atomRank: 2)
!2966 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 219, atomRank: 1)
!2967 = !DILocation(line: 1381, column: 33, scope: !2938, atomGroup: 223, atomRank: 2)
!2968 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 224, atomRank: 2)
!2969 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 224, atomRank: 1)
!2970 = !DILocation(line: 1381, column: 33, scope: !2938, atomGroup: 228, atomRank: 2)
!2971 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 229, atomRank: 2)
!2972 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 229, atomRank: 1)
!2973 = !DILocation(line: 1381, column: 33, scope: !2938, atomGroup: 233, atomRank: 2)
!2974 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 234, atomRank: 2)
!2975 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 234, atomRank: 1)
!2976 = !DILocation(line: 1381, column: 33, scope: !2938, atomGroup: 238, atomRank: 2)
!2977 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 239, atomRank: 2)
!2978 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 239, atomRank: 1)
!2979 = !DILocation(line: 1381, column: 33, scope: !2938, atomGroup: 243, atomRank: 2)
!2980 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 244, atomRank: 2)
!2981 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 244, atomRank: 1)
!2982 = !DILocation(line: 1381, column: 33, scope: !2938, atomGroup: 248, atomRank: 2)
!2983 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 249, atomRank: 2)
!2984 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 249, atomRank: 1)
!2985 = !DILocation(line: 1381, column: 33, scope: !2938, atomGroup: 253, atomRank: 2)
!2986 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 254, atomRank: 2)
!2987 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 254, atomRank: 1)
!2988 = !DILocation(line: 1381, column: 33, scope: !2938, atomGroup: 258, atomRank: 2)
!2989 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 259, atomRank: 2)
!2990 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 259, atomRank: 1)
!2991 = !DILocation(line: 1381, column: 33, scope: !2938, atomGroup: 263, atomRank: 2)
!2992 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 264, atomRank: 2)
!2993 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 264, atomRank: 1)
!2994 = !DILocation(line: 1381, column: 33, scope: !2938, atomGroup: 268, atomRank: 2)
!2995 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 269, atomRank: 2)
!2996 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 269, atomRank: 1)
!2997 = !DILocation(line: 1381, column: 33, scope: !2938, atomGroup: 273, atomRank: 2)
!2998 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 274, atomRank: 2)
!2999 = !DILocation(line: 1383, column: 20, scope: !2942, atomGroup: 274, atomRank: 1)
!3000 = !DILocation(line: 1386, column: 24, scope: !2941)
!3001 = !DILocation(line: 1386, column: 30, scope: !2941, atomGroup: 8, atomRank: 1)
!3002 = !DILocation(line: 1388, column: 31, scope: !2941, atomGroup: 10, atomRank: 1)
!3003 = !DILocation(line: 1389, column: 23, scope: !2941)
!3004 = !DILocation(line: 1389, column: 70, scope: !2941)
!3005 = !DILocation(line: 1389, column: 64, scope: !2941)
!3006 = !DILocation(line: 1389, column: 13, scope: !2941)
!3007 = !DILocation(line: 1390, column: 24, scope: !2941)
!3008 = !DILocation(line: 1390, column: 58, scope: !2941)
!3009 = !DILocation(line: 1390, column: 54, scope: !2941)
!3010 = !DILocation(line: 0, scope: !2754, inlinedAt: !3011)
!3011 = distinct !DILocation(line: 1390, column: 32, scope: !2941)
!3012 = !DILocation(line: 1319, column: 19, scope: !2754, inlinedAt: !3011)
!3013 = !DILocation(line: 1319, column: 19, scope: !2754, inlinedAt: !3011, atomGroup: 1, atomRank: 2)
!3014 = !DILocation(line: 1390, column: 30, scope: !2941)
!3015 = !DILocation(line: 1390, column: 65, scope: !2941, atomGroup: 11, atomRank: 2)
!3016 = !DILocation(line: 0, scope: !2941)
!3017 = !DILocation(line: 1391, column: 26, scope: !2941)
!3018 = !DILocation(line: 1391, column: 13, scope: !2941)
!3019 = !DILocation(line: 1392, column: 13, scope: !2941)
!3020 = !DILocation(line: 1393, column: 13, scope: !2941)
!3021 = !DILocation(line: 1394, column: 13, scope: !2941)
!3022 = !DILocation(line: 1395, column: 28, scope: !2941)
!3023 = !DILocation(line: 1395, column: 30, scope: !2941, atomGroup: 12, atomRank: 1)
!3024 = !DILocation(line: 1396, column: 32, scope: !2941)
!3025 = !DILocation(line: 1396, column: 23, scope: !2941)
!3026 = !DILocation(line: 1396, column: 13, scope: !2941)
!3027 = !DILocation(line: 1397, column: 22, scope: !3028)
!3028 = distinct !DILexicalBlock(scope: !2941, file: !15, line: 1397, column: 17)
!3029 = !DILocation(line: 1397, column: 26, scope: !3028, atomGroup: 13, atomRank: 2)
!3030 = !DILocation(line: 1397, column: 26, scope: !3028, atomGroup: 13, atomRank: 1)
!3031 = !DILocation(line: 1398, column: 17, scope: !3032)
!3032 = distinct !DILexicalBlock(scope: !3028, file: !15, line: 1397, column: 32)
!3033 = !DILocation(line: 1399, column: 17, scope: !3032)
!3034 = !DILocation(line: 1400, column: 21, scope: !3032)
!3035 = !DILocation(line: 1400, column: 23, scope: !3032, atomGroup: 14, atomRank: 1)
!3036 = distinct !DIAssignID()
!3037 = !DILocation(line: 1401, column: 46, scope: !3032)
!3038 = !DILocation(line: 1401, column: 17, scope: !3032)
!3039 = !DILocation(line: 1402, column: 13, scope: !3032)
!3040 = !DILocation(line: 1406, column: 1, scope: !2848)
!3041 = !DILocation(line: 1406, column: 1, scope: !2848, atomGroup: 18, atomRank: 1)
!3042 = !DISubprogram(name: "StgCol_GetHit", scope: !15, file: !15, line: 97, type: !3043, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3043 = !DISubroutineType(types: !3044)
!3044 = !{!3045}
!3045 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2923, size: 64)
!3046 = !DISubprogram(name: "Vec3_Sub", scope: !15, file: !15, line: 28, type: !1668, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3047 = !DISubprogram(name: "Vec3_Normalize", scope: !15, file: !15, line: 31, type: !455, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3048 = !DISubprogram(name: "BtlStage_DestroyObj", scope: !15, file: !15, line: 98, type: !1671, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3049 = distinct !DISubprogram(name: "EftSweep_UpdateMarks", scope: !15, file: !15, line: 1411, type: !3050, scopeLine: 1411, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3052, keyInstructions: true)
!3050 = !DISubroutineType(types: !3051)
!3051 = !{!37, !2851}
!3052 = !{!3053, !3054, !3063, !3064, !3065, !3066, !3067, !3070, !3075}
!3053 = !DILocalVariable(name: "task", arg: 1, scope: !3049, file: !15, line: 1411, type: !2851)
!3054 = !DILocalVariable(name: "arg", scope: !3049, file: !15, line: 1412, type: !3055)
!3055 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftIMarkArg", file: !15, line: 121, baseType: !3056)
!3056 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftIMarkArg", file: !15, line: 115, size: 384, elements: !3057)
!3057 = !{!3058, !3059, !3060, !3061, !3062}
!3058 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !3056, file: !15, line: 116, baseType: !14, size: 128, align: 128)
!3059 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !3056, file: !15, line: 117, baseType: !14, size: 128, align: 128, offset: 128)
!3060 = !DIDerivedType(tag: DW_TAG_member, name: "effect", scope: !3056, file: !15, line: 118, baseType: !37, size: 32, offset: 256)
!3061 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !3056, file: !15, line: 119, baseType: !37, size: 32, offset: 288)
!3062 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !3056, file: !15, line: 120, baseType: !37, size: 32, offset: 320)
!3063 = !DILocalVariable(name: "any", scope: !3049, file: !15, line: 1413, type: !37)
!3064 = !DILocalVariable(name: "w", scope: !3049, file: !15, line: 1414, type: !2870)
!3065 = !DILocalVariable(name: "owner", scope: !3049, file: !15, line: 1415, type: !154)
!3066 = !DILocalVariable(name: "i", scope: !3049, file: !15, line: 1416, type: !37)
!3067 = !DILocalVariable(name: "pos", scope: !3068, file: !15, line: 1419, type: !13)
!3068 = distinct !DILexicalBlock(scope: !3069, file: !15, line: 1418, column: 30)
!3069 = distinct !DILexicalBlock(scope: !3049, file: !15, line: 1418, column: 5)
!3070 = !DILocalVariable(name: "effect", scope: !3071, file: !15, line: 1423, type: !37)
!3071 = distinct !DILexicalBlock(scope: !3072, file: !15, line: 1422, column: 45)
!3072 = distinct !DILexicalBlock(scope: !3073, file: !15, line: 1422, column: 17)
!3073 = distinct !DILexicalBlock(scope: !3074, file: !15, line: 1421, column: 32)
!3074 = distinct !DILexicalBlock(scope: !3068, file: !15, line: 1421, column: 13)
!3075 = !DILocalVariable(name: "size", scope: !3076, file: !15, line: 1426, type: !22)
!3076 = distinct !DILexicalBlock(scope: !3077, file: !15, line: 1425, column: 34)
!3077 = distinct !DILexicalBlock(scope: !3071, file: !15, line: 1425, column: 21)
!3078 = distinct !DIAssignID()
!3079 = !DILocation(line: 0, scope: !3049)
!3080 = !DILocation(line: 1412, column: 5, scope: !3049)
!3081 = !DILocation(line: 1414, column: 45, scope: !3049)
!3082 = !DILocation(line: 1414, column: 45, scope: !3049, atomGroup: 2, atomRank: 2)
!3083 = !DILocation(line: 1415, column: 42, scope: !3049)
!3084 = !DILocation(line: 1415, column: 42, scope: !3049, atomGroup: 3, atomRank: 2)
!3085 = !DILocation(line: 1418, column: 5, scope: !3049, atomGroup: 279, atomRank: 1)
!3086 = !DILocation(line: 1419, column: 70, scope: !3068)
!3087 = !DILocation(line: 0, scope: !3068)
!3088 = !DILocation(line: 1421, column: 24, scope: !3074)
!3089 = !DILocation(line: 1421, column: 13, scope: !3074, atomGroup: 8, atomRank: 2)
!3090 = !DILocation(line: 1421, column: 13, scope: !3074, atomGroup: 8, atomRank: 1)
!3091 = !DILocation(line: 1422, column: 28, scope: !3072)
!3092 = !DILocation(line: 1422, column: 34, scope: !3072, atomGroup: 9, atomRank: 2)
!3093 = !DILocation(line: 1422, column: 34, scope: !3072, atomGroup: 9, atomRank: 1)
!3094 = !DILocation(line: 1423, column: 33, scope: !3071)
!3095 = !DILocation(line: 1423, column: 40, scope: !3071)
!3096 = !DILocation(line: 1423, column: 47, scope: !3071)
!3097 = !DILocation(line: 1423, column: 47, scope: !3071, atomGroup: 10, atomRank: 3)
!3098 = !DILocation(line: 0, scope: !3071)
!3099 = !DILocation(line: 1425, column: 28, scope: !3077, atomGroup: 11, atomRank: 2)
!3100 = !DILocation(line: 1425, column: 28, scope: !3077, atomGroup: 11, atomRank: 1)
!3101 = !DILocation(line: 1423, column: 30, scope: !3071, atomGroup: 10, atomRank: 2)
!3102 = !DILocation(line: 1428, column: 42, scope: !3076, atomGroup: 12, atomRank: 1)
!3103 = !DILocation(line: 1428, column: 99, scope: !3076, atomGroup: 12, atomRank: 2)
!3104 = !DILocation(line: 1428, column: 27, scope: !3076, atomGroup: 12, atomRank: 1)
!3105 = distinct !DIAssignID()
!3106 = distinct !DIAssignID()
!3107 = distinct !DIAssignID()
!3108 = distinct !DIAssignID()
!3109 = distinct !DIAssignID()
!3110 = distinct !DIAssignID()
!3111 = distinct !DIAssignID()
!3112 = distinct !DIAssignID()
!3113 = distinct !DIAssignID()
!3114 = !DILocation(line: 1429, column: 35, scope: !3076)
!3115 = !DILocation(line: 1429, column: 42, scope: !3076)
!3116 = !DILocation(line: 1429, column: 42, scope: !3076, atomGroup: 13, atomRank: 2)
!3117 = !DILocation(line: 0, scope: !3076)
!3118 = !DILocation(line: 1430, column: 21, scope: !3076)
!3119 = !DILocation(line: 1431, column: 21, scope: !3076)
!3120 = !DILocation(line: 1432, column: 21, scope: !3076)
!3121 = !DILocation(line: 1433, column: 17, scope: !3076)
!3122 = !DILocation(line: 1434, column: 35, scope: !3071, atomGroup: 14, atomRank: 1)
!3123 = !DILocation(line: 1435, column: 13, scope: !3071)
!3124 = !DILocation(line: 1437, column: 34, scope: !3125, atomGroup: 16, atomRank: 2)
!3125 = distinct !DILexicalBlock(scope: !3072, file: !15, line: 1435, column: 20)
!3126 = !DILocation(line: 1437, column: 34, scope: !3125, atomGroup: 16, atomRank: 1)
!3127 = !DILocation(line: 1418, column: 26, scope: !3069, atomGroup: 17, atomRank: 2)
!3128 = !DILocation(line: 1418, column: 19, scope: !3069, atomGroup: 5, atomRank: 1)
!3129 = !DILocation(line: 1418, column: 5, scope: !3049, atomGroup: 6, atomRank: 1)
!3130 = distinct !{!3130, !3131, !3132}
!3131 = !DILocation(line: 1418, column: 5, scope: !3049)
!3132 = !DILocation(line: 1440, column: 5, scope: !3049)
!3133 = !DILocation(line: 1442, column: 1, scope: !3049)
!3134 = !DILocation(line: 1441, column: 5, scope: !3049, atomGroup: 20, atomRank: 1)
!3135 = !DISubprogram(name: "Vec4_Sub", scope: !15, file: !15, line: 26, type: !1668, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3136 = !DISubprogram(name: "EftImpact_SpawnBlast", scope: !15, file: !15, line: 123, type: !3137, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3137 = !DISubroutineType(types: !3138)
!3138 = !{!37, !3139, !22, !22}
!3139 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3055, size: 64)
!3140 = distinct !DISubprogram(name: "EftSweep_InitPath", scope: !15, file: !15, line: 1445, type: !2849, scopeLine: 1445, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3141, keyInstructions: true)
!3141 = !{!3142, !3143, !3144, !3145, !3146, !3147}
!3142 = !DILocalVariable(name: "task", arg: 1, scope: !3140, file: !15, line: 1445, type: !2851)
!3143 = !DILocalVariable(name: "b", scope: !3140, file: !15, line: 1446, type: !4)
!3144 = !DILocalVariable(name: "a", scope: !3140, file: !15, line: 1447, type: !4)
!3145 = !DILocalVariable(name: "w", scope: !3140, file: !15, line: 1448, type: !2870)
!3146 = !DILocalVariable(name: "owner", scope: !3140, file: !15, line: 1449, type: !154)
!3147 = !DILocalVariable(name: "opp", scope: !3140, file: !15, line: 1450, type: !37)
!3148 = distinct !DIAssignID()
!3149 = !DILocation(line: 0, scope: !3140)
!3150 = distinct !DIAssignID()
!3151 = !DILocation(line: 1446, column: 5, scope: !3140)
!3152 = !DILocation(line: 1447, column: 5, scope: !3140)
!3153 = !DILocation(line: 1448, column: 45, scope: !3140)
!3154 = !DILocation(line: 1448, column: 45, scope: !3140, atomGroup: 1, atomRank: 2)
!3155 = !DILocation(line: 1449, column: 42, scope: !3140)
!3156 = !DILocation(line: 1449, column: 42, scope: !3140, atomGroup: 2, atomRank: 2)
!3157 = !DILocation(line: 1450, column: 50, scope: !3140)
!3158 = !DILocation(line: 1450, column: 15, scope: !3140, atomGroup: 3, atomRank: 2)
!3159 = !DILocation(line: 1452, column: 34, scope: !3140)
!3160 = !DILocation(line: 1452, column: 5, scope: !3140)
!3161 = !DILocation(line: 1453, column: 5, scope: !3140)
!3162 = !DILocation(line: 1454, column: 5, scope: !3140)
!3163 = !DILocation(line: 1455, column: 28, scope: !3140)
!3164 = !DILocation(line: 1455, column: 17, scope: !3140)
!3165 = !DILocation(line: 1455, column: 46, scope: !3140, atomGroup: 4, atomRank: 2)
!3166 = !DILocation(line: 1456, column: 23, scope: !3167, atomGroup: 5, atomRank: 2)
!3167 = distinct !DILexicalBlock(scope: !3140, file: !15, line: 1456, column: 9)
!3168 = !DILocation(line: 1456, column: 23, scope: !3167, atomGroup: 5, atomRank: 1)
!3169 = !DILocation(line: 1455, column: 8, scope: !3140)
!3170 = !DILocation(line: 1459, column: 8, scope: !3140)
!3171 = !DILocation(line: 1459, column: 18, scope: !3140, atomGroup: 7, atomRank: 1)
!3172 = !DILocation(line: 1460, column: 8, scope: !3140)
!3173 = !DILocation(line: 1460, column: 14, scope: !3140, atomGroup: 8, atomRank: 1)
!3174 = !DILocation(line: 1461, column: 1, scope: !3140)
!3175 = !DILocation(line: 1461, column: 1, scope: !3140, atomGroup: 9, atomRank: 1)
!3176 = !DISubprogram(name: "Port_sqrtf", scope: !15, file: !15, line: 22, type: !1690, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3177 = !DISubprogram(name: "Vec3_Dot", scope: !15, file: !15, line: 32, type: !3178, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3178 = !DISubroutineType(types: !3179)
!3179 = !{!22, !226, !226}
!3180 = distinct !DISubprogram(name: "EftSweep_Move", scope: !15, file: !15, line: 1464, type: !2849, scopeLine: 1464, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3181, keyInstructions: true)
!3181 = !{!3182, !3183, !3184, !3185, !3186, !3187, !3188, !3189, !3190, !3191, !3192}
!3182 = !DILocalVariable(name: "task", arg: 1, scope: !3180, file: !15, line: 1464, type: !2851)
!3183 = !DILocalVariable(name: "m", scope: !3180, file: !15, line: 1465, type: !1274)
!3184 = !DILocalVariable(name: "m2", scope: !3180, file: !15, line: 1466, type: !1274)
!3185 = !DILocalVariable(name: "a", scope: !3180, file: !15, line: 1467, type: !4)
!3186 = !DILocalVariable(name: "b", scope: !3180, file: !15, line: 1468, type: !4)
!3187 = !DILocalVariable(name: "w", scope: !3180, file: !15, line: 1469, type: !2870)
!3188 = !DILocalVariable(name: "owner", scope: !3180, file: !15, line: 1470, type: !154)
!3189 = !DILocalVariable(name: "cur", scope: !3180, file: !15, line: 1471, type: !3)
!3190 = !DILocalVariable(name: "opp", scope: !3180, file: !15, line: 1472, type: !37)
!3191 = !DILocalVariable(name: "pitch", scope: !3180, file: !15, line: 1473, type: !22)
!3192 = !DILocalVariable(name: "yaw", scope: !3180, file: !15, line: 1474, type: !22)
!3193 = distinct !DIAssignID()
!3194 = !DILocation(line: 0, scope: !3180)
!3195 = distinct !DIAssignID()
!3196 = distinct !DIAssignID()
!3197 = distinct !DIAssignID()
!3198 = !DILocation(line: 1465, column: 5, scope: !3180)
!3199 = !DILocation(line: 1466, column: 5, scope: !3180)
!3200 = !DILocation(line: 1467, column: 5, scope: !3180)
!3201 = !DILocation(line: 1468, column: 5, scope: !3180)
!3202 = !DILocation(line: 1469, column: 45, scope: !3180)
!3203 = !DILocation(line: 1469, column: 45, scope: !3180, atomGroup: 1, atomRank: 2)
!3204 = !DILocation(line: 1470, column: 42, scope: !3180)
!3205 = !DILocation(line: 1470, column: 42, scope: !3180, atomGroup: 2, atomRank: 2)
!3206 = !DILocation(line: 1471, column: 42, scope: !3180, atomGroup: 3, atomRank: 2)
!3207 = !DILocation(line: 1472, column: 50, scope: !3180)
!3208 = !DILocation(line: 1472, column: 15, scope: !3180, atomGroup: 4, atomRank: 2)
!3209 = !DILocation(line: 1476, column: 34, scope: !3180)
!3210 = !DILocation(line: 1476, column: 5, scope: !3180)
!3211 = !DILocation(line: 1477, column: 5, scope: !3180)
!3212 = !DILocation(line: 1478, column: 5, scope: !3180)
!3213 = !DILocation(line: 1479, column: 28, scope: !3180)
!3214 = !DILocation(line: 1479, column: 17, scope: !3180)
!3215 = !DILocation(line: 1479, column: 46, scope: !3180, atomGroup: 5, atomRank: 2)
!3216 = !DILocation(line: 1479, column: 8, scope: !3180)
!3217 = !DILocation(line: 1480, column: 23, scope: !3218, atomGroup: 6, atomRank: 2)
!3218 = distinct !DILexicalBlock(scope: !3180, file: !15, line: 1480, column: 9)
!3219 = !DILocation(line: 1480, column: 23, scope: !3218, atomGroup: 6, atomRank: 1)
!3220 = !DILocation(line: 1483, column: 14, scope: !3180)
!3221 = !DILocation(line: 1483, column: 5, scope: !3180)
!3222 = !DILocation(line: 1484, column: 5, scope: !3180)
!3223 = !DILocation(line: 1485, column: 28, scope: !3180)
!3224 = !DILocation(line: 1485, column: 5, scope: !3180)
!3225 = !DILocation(line: 1486, column: 5, scope: !3180)
!3226 = !DILocation(line: 1487, column: 28, scope: !3180)
!3227 = !DILocation(line: 1487, column: 32, scope: !3180)
!3228 = !DILocation(line: 1487, column: 24, scope: !3180)
!3229 = !DILocation(line: 1487, column: 13, scope: !3180, atomGroup: 8, atomRank: 2)
!3230 = !DILocation(line: 1488, column: 30, scope: !3180)
!3231 = !DILocation(line: 1488, column: 40, scope: !3180)
!3232 = !DILocation(line: 1488, column: 11, scope: !3180, atomGroup: 9, atomRank: 2)
!3233 = !DILocation(line: 1489, column: 5, scope: !3180)
!3234 = !DILocation(line: 1490, column: 5, scope: !3180)
!3235 = !DILocation(line: 1491, column: 5, scope: !3180)
!3236 = !DILocation(line: 1492, column: 14, scope: !3237)
!3237 = distinct !DILexicalBlock(scope: !3180, file: !15, line: 1492, column: 9)
!3238 = !DILocation(line: 1492, column: 20, scope: !3237)
!3239 = !DILocation(line: 1492, column: 20, scope: !3237, atomGroup: 10, atomRank: 2)
!3240 = !DILocation(line: 1492, column: 9, scope: !3237, atomGroup: 10, atomRank: 1)
!3241 = !DILocation(line: 1493, column: 27, scope: !3242)
!3242 = distinct !DILexicalBlock(scope: !3237, file: !15, line: 1492, column: 30)
!3243 = !DILocation(line: 1493, column: 18, scope: !3242)
!3244 = !DILocation(line: 1493, column: 38, scope: !3242)
!3245 = !DILocation(line: 1493, column: 9, scope: !3242)
!3246 = !DILocation(line: 1494, column: 18, scope: !3242)
!3247 = !DILocation(line: 1494, column: 18, scope: !3242, atomGroup: 11, atomRank: 2)
!3248 = !DILocation(line: 1494, column: 18, scope: !3242, atomGroup: 11, atomRank: 1)
!3249 = !DILocation(line: 1495, column: 5, scope: !3242)
!3250 = !DILocation(line: 1496, column: 24, scope: !3180)
!3251 = !DILocation(line: 1496, column: 5, scope: !3180)
!3252 = !DILocation(line: 1497, column: 20, scope: !3180)
!3253 = !DILocation(line: 1497, column: 14, scope: !3180)
!3254 = !DILocation(line: 1497, column: 14, scope: !3180, atomGroup: 12, atomRank: 2)
!3255 = !DILocation(line: 1498, column: 23, scope: !3256, atomGroup: 13, atomRank: 2)
!3256 = distinct !DILexicalBlock(scope: !3180, file: !15, line: 1498, column: 9)
!3257 = !DILocation(line: 1498, column: 23, scope: !3256, atomGroup: 13, atomRank: 1)
!3258 = !DILocation(line: 1501, column: 1, scope: !3180)
!3259 = !DILocation(line: 1501, column: 1, scope: !3180, atomGroup: 15, atomRank: 1)
!3260 = distinct !DISubprogram(name: "EftSweep_AddHit", scope: !15, file: !15, line: 1505, type: !2849, scopeLine: 1505, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3261, keyInstructions: true)
!3261 = !{!3262, !3263, !3264, !3279, !3280, !3283, !3284, !3286}
!3262 = !DILocalVariable(name: "task", arg: 1, scope: !3260, file: !15, line: 1505, type: !2851)
!3263 = !DILocalVariable(name: "w", scope: !3260, file: !15, line: 1506, type: !2870)
!3264 = !DILocalVariable(name: "rec", scope: !3260, file: !15, line: 1507, type: !3265)
!3265 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3266, size: 32)
!3266 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftIHitRec", file: !33, line: 241, baseType: !3267)
!3267 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftIHitRec", file: !33, line: 234, size: 832, elements: !3268)
!3268 = !{!3269, !3270, !3271, !3272, !3276, !3278}
!3269 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !3267, file: !33, line: 235, baseType: !2927, size: 128)
!3270 = !DIDerivedType(tag: DW_TAG_member, name: "pose", scope: !3267, file: !33, line: 236, baseType: !2877, size: 512, align: 64, offset: 128)
!3271 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3267, file: !33, line: 237, baseType: !37, size: 32, offset: 640)
!3272 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !3267, file: !33, line: 238, baseType: !3273, size: 96, offset: 672)
!3273 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 96, elements: !3274)
!3274 = !{!3275}
!3275 = !DISubrange(count: 12)
!3276 = !DIDerivedType(tag: DW_TAG_member, name: "task", scope: !3267, file: !33, line: 239, baseType: !3277, size: 32, offset: 768)
!3277 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2853, size: 32)
!3278 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !3267, file: !33, line: 240, baseType: !154, size: 32, offset: 800)
!3279 = !DILocalVariable(name: "width", scope: !3260, file: !15, line: 1508, type: !22)
!3280 = !DILocalVariable(name: "a", scope: !3281, file: !15, line: 1516, type: !223)
!3281 = distinct !DILexicalBlock(scope: !3282, file: !15, line: 1515, column: 13)
!3282 = distinct !DILexicalBlock(scope: !3260, file: !15, line: 1514, column: 40)
!3283 = !DILocalVariable(name: "b", scope: !3281, file: !15, line: 1517, type: !223)
!3284 = !DILocalVariable(name: "a", scope: !3285, file: !15, line: 1525, type: !223)
!3285 = distinct !DILexicalBlock(scope: !3282, file: !15, line: 1524, column: 13)
!3286 = !DILocalVariable(name: "b", scope: !3285, file: !15, line: 1526, type: !223)
!3287 = !DILocation(line: 0, scope: !3260)
!3288 = !DILocation(line: 1506, column: 45, scope: !3260)
!3289 = !DILocation(line: 1506, column: 45, scope: !3260, atomGroup: 1, atomRank: 2)
!3290 = !DILocation(line: 1507, column: 39, scope: !3260, atomGroup: 2, atomRank: 3)
!3291 = !DILocation(line: 1507, column: 39, scope: !3260, atomGroup: 2, atomRank: 2)
!3292 = !DILocation(line: 1508, column: 20, scope: !3260)
!3293 = !DILocation(line: 1508, column: 54, scope: !3260)
!3294 = !DILocation(line: 1508, column: 50, scope: !3260)
!3295 = !DILocation(line: 0, scope: !2754, inlinedAt: !3296)
!3296 = distinct !DILocation(line: 1508, column: 28, scope: !3260)
!3297 = !DILocation(line: 1319, column: 19, scope: !2754, inlinedAt: !3296)
!3298 = !DILocation(line: 1319, column: 19, scope: !2754, inlinedAt: !3296, atomGroup: 1, atomRank: 2)
!3299 = !DILocation(line: 1508, column: 26, scope: !3260, atomGroup: 3, atomRank: 2)
!3300 = !DILocation(line: 1510, column: 10, scope: !3260)
!3301 = !DILocation(line: 1510, column: 20, scope: !3260)
!3302 = !DILocation(line: 1510, column: 20, scope: !3260, atomGroup: 4, atomRank: 1)
!3303 = !DILocation(line: 1511, column: 17, scope: !3260, atomGroup: 5, atomRank: 2)
!3304 = !DILocation(line: 1511, column: 10, scope: !3260)
!3305 = !DILocation(line: 1511, column: 15, scope: !3260, atomGroup: 5, atomRank: 1)
!3306 = !DILocation(line: 1512, column: 21, scope: !3260)
!3307 = !DILocation(line: 1512, column: 21, scope: !3260, atomGroup: 6, atomRank: 2)
!3308 = !DILocation(line: 1512, column: 10, scope: !3260)
!3309 = !DILocation(line: 1512, column: 16, scope: !3260, atomGroup: 6, atomRank: 1)
!3310 = !DILocation(line: 1513, column: 10, scope: !3260)
!3311 = !DILocation(line: 1513, column: 16, scope: !3260)
!3312 = !DILocation(line: 1513, column: 16, scope: !3260, atomGroup: 7, atomRank: 2)
!3313 = !DILocation(line: 1513, column: 16, scope: !3260, atomGroup: 7, atomRank: 1)
!3314 = !DILocation(line: 1514, column: 16, scope: !3260)
!3315 = !DILocation(line: 1514, column: 23, scope: !3260)
!3316 = !DILocation(line: 1514, column: 30, scope: !3260)
!3317 = !DILocation(line: 1514, column: 30, scope: !3260, atomGroup: 8, atomRank: 3)
!3318 = !DILocation(line: 1514, column: 5, scope: !3260, atomGroup: 8, atomRank: 1)
!3319 = !DILocation(line: 1516, column: 35, scope: !3281, atomGroup: 9, atomRank: 3)
!3320 = !DILocation(line: 0, scope: !3281)
!3321 = !DILocation(line: 1517, column: 35, scope: !3281, atomGroup: 10, atomRank: 3)
!3322 = !DILocation(line: 1519, column: 45, scope: !3281)
!3323 = !DILocation(line: 1519, column: 27, scope: !3281)
!3324 = !DILocation(line: 1519, column: 59, scope: !3281)
!3325 = !DILocation(line: 1519, column: 50, scope: !3281)
!3326 = !DILocation(line: 1519, column: 9, scope: !3281)
!3327 = !DILocation(line: 1520, column: 59, scope: !3281)
!3328 = !DILocation(line: 1520, column: 50, scope: !3281)
!3329 = !DILocation(line: 1520, column: 9, scope: !3281)
!3330 = !DILocation(line: 1521, column: 9, scope: !3281)
!3331 = !DILocation(line: 1525, column: 35, scope: !3285, atomGroup: 12, atomRank: 3)
!3332 = !DILocation(line: 0, scope: !3285)
!3333 = !DILocation(line: 1526, column: 35, scope: !3285, atomGroup: 13, atomRank: 3)
!3334 = !DILocation(line: 1528, column: 35, scope: !3285)
!3335 = !DILocation(line: 1528, column: 26, scope: !3285)
!3336 = !DILocation(line: 1528, column: 9, scope: !3285)
!3337 = !DILocation(line: 1529, column: 35, scope: !3285)
!3338 = !DILocation(line: 1529, column: 26, scope: !3285)
!3339 = !DILocation(line: 1529, column: 9, scope: !3285)
!3340 = !DILocation(line: 1530, column: 9, scope: !3285)
!3341 = !DILocation(line: 1536, column: 5, scope: !3260)
!3342 = !DILocation(line: 1537, column: 1, scope: !3260)
!3343 = !DILocation(line: 1537, column: 1, scope: !3260, atomGroup: 16, atomRank: 1)
!3344 = !DISubprogram(name: "EftHit_GetNew", scope: !15, file: !15, line: 70, type: !3345, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3345 = !DISubroutineType(types: !3346)
!3346 = !{!3347}
!3347 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3266, size: 64)
!3348 = !DISubprogram(name: "EftHitArena_AllocBox", scope: !15, file: !15, line: 73, type: !3349, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3349 = !DISubroutineType(types: !3350)
!3350 = !{!460}
!3351 = !DISubprogram(name: "ColCapsule_Set", scope: !15, file: !15, line: 77, type: !3352, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3352 = !DISubroutineType(types: !3353)
!3353 = !{null, !460, !226, !226, !22}
!3354 = !DISubprogram(name: "EftHit_SetShapeBoxes", scope: !15, file: !15, line: 75, type: !3355, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3355 = !DISubroutineType(types: !3356)
!3356 = !{null, !3347, !460, !460}
!3357 = !DISubprogram(name: "EftHitArena_AllocSphere", scope: !15, file: !15, line: 72, type: !3349, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3358 = !DISubprogram(name: "ColSphere_Set", scope: !15, file: !15, line: 76, type: !3359, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3359 = !DISubroutineType(types: !3360)
!3360 = !{null, !460, !226, !22}
!3361 = !DISubprogram(name: "EftHit_SetShapeSpheres", scope: !15, file: !15, line: 74, type: !3355, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3362 = !DISubprogram(name: "EftHit_Add", scope: !15, file: !15, line: 71, type: !3363, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3363 = !DISubroutineType(types: !3364)
!3364 = !{null, !3347}
!3365 = distinct !DISubprogram(name: "EftSweep_Emit", scope: !15, file: !15, line: 1540, type: !3366, scopeLine: 1540, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3368, keyInstructions: true)
!3366 = !DISubroutineType(types: !3367)
!3367 = !{null, !37, !2851, !216, !37}
!3368 = !{!3369, !3370, !3371, !3372, !3373, !3374, !3375, !3376, !3381}
!3369 = !DILocalVariable(name: "objId", arg: 1, scope: !3365, file: !15, line: 1540, type: !37)
!3370 = !DILocalVariable(name: "task", arg: 2, scope: !3365, file: !15, line: 1540, type: !2851)
!3371 = !DILocalVariable(name: "set", arg: 3, scope: !3365, file: !15, line: 1540, type: !216)
!3372 = !DILocalVariable(name: "reset", arg: 4, scope: !3365, file: !15, line: 1540, type: !37)
!3373 = !DILocalVariable(name: "w", scope: !3365, file: !15, line: 1541, type: !2870)
!3374 = !DILocalVariable(name: "type", scope: !3365, file: !15, line: 1542, type: !37)
!3375 = !DILocalVariable(name: "i", scope: !3365, file: !15, line: 1543, type: !37)
!3376 = !DILocalVariable(name: "gd", scope: !3377, file: !15, line: 1547, type: !116)
!3377 = distinct !DILexicalBlock(scope: !3378, file: !15, line: 1546, column: 43)
!3378 = distinct !DILexicalBlock(scope: !3379, file: !15, line: 1546, column: 13)
!3379 = distinct !DILexicalBlock(scope: !3380, file: !15, line: 1545, column: 39)
!3380 = distinct !DILexicalBlock(scope: !3365, file: !15, line: 1545, column: 5)
!3381 = !DILocalVariable(name: "flags", scope: !3382, file: !15, line: 1554, type: !37)
!3382 = distinct !DILexicalBlock(scope: !3383, file: !15, line: 1553, column: 45)
!3383 = distinct !DILexicalBlock(scope: !3377, file: !15, line: 1553, column: 13)
!3384 = !DILocation(line: 0, scope: !3365)
!3385 = !DILocation(line: 1541, column: 45, scope: !3365)
!3386 = !DILocation(line: 1541, column: 45, scope: !3365, atomGroup: 1, atomRank: 2)
!3387 = !DILocation(line: 1545, column: 5, scope: !3365, atomGroup: 283, atomRank: 1)
!3388 = !DILocation(line: 1546, column: 18, scope: !3378)
!3389 = !DILocation(line: 1546, column: 23, scope: !3378)
!3390 = !DILocation(line: 1546, column: 33, scope: !3378)
!3391 = !DILocation(line: 1546, column: 28, scope: !3378)
!3392 = !DILocation(line: 1546, column: 28, scope: !3378, atomGroup: 5, atomRank: 2)
!3393 = !DILocation(line: 1546, column: 28, scope: !3378, atomGroup: 5, atomRank: 1)
!3394 = !DILocation(line: 1547, column: 51, scope: !3377)
!3395 = !DILocation(line: 1547, column: 66, scope: !3377, atomGroup: 6, atomRank: 2)
!3396 = !DILocation(line: 0, scope: !3377)
!3397 = !DILocation(line: 1550, column: 24, scope: !3398, atomGroup: 7, atomRank: 2)
!3398 = distinct !DILexicalBlock(scope: !3377, file: !15, line: 1550, column: 21)
!3399 = !DILocation(line: 1550, column: 24, scope: !3398, atomGroup: 7, atomRank: 1)
!3400 = !DILocation(line: 1553, column: 33, scope: !3383)
!3401 = !DILocation(line: 1553, column: 27, scope: !3383, atomGroup: 280, atomRank: 1)
!3402 = !DILocation(line: 1553, column: 13, scope: !3377, atomGroup: 281, atomRank: 1)
!3403 = !DILocation(line: 1556, column: 27, scope: !3404, atomGroup: 12, atomRank: 1)
!3404 = distinct !DILexicalBlock(scope: !3382, file: !15, line: 1556, column: 21)
!3405 = !DILocation(line: 1557, column: 88, scope: !3406)
!3406 = distinct !DILexicalBlock(scope: !3404, file: !15, line: 1556, column: 33)
!3407 = !DILocation(line: 1557, column: 94, scope: !3406)
!3408 = !DILocation(line: 1558, column: 52, scope: !3406)
!3409 = !DILocation(line: 1557, column: 29, scope: !3406, atomGroup: 13, atomRank: 2)
!3410 = !DILocation(line: 0, scope: !3382)
!3411 = !DILocation(line: 1559, column: 17, scope: !3406)
!3412 = !DILocation(line: 1560, column: 29, scope: !3413, atomGroup: 14, atomRank: 2)
!3413 = distinct !DILexicalBlock(scope: !3404, file: !15, line: 1559, column: 24)
!3414 = !DILocation(line: 0, scope: !3404)
!3415 = !DILocation(line: 1562, column: 24, scope: !3416)
!3416 = distinct !DILexicalBlock(scope: !3382, file: !15, line: 1562, column: 21)
!3417 = !DILocation(line: 1562, column: 30, scope: !3416)
!3418 = !DILocation(line: 1562, column: 30, scope: !3416, atomGroup: 15, atomRank: 2)
!3419 = !DILocation(line: 1562, column: 30, scope: !3416, atomGroup: 15, atomRank: 1)
!3420 = !DILocation(line: 1565, column: 21, scope: !3421, atomGroup: 17, atomRank: 2)
!3421 = distinct !DILexicalBlock(scope: !3382, file: !15, line: 1565, column: 21)
!3422 = !DILocation(line: 1565, column: 21, scope: !3421, atomGroup: 17, atomRank: 1)
!3423 = !DILocation(line: 1566, column: 107, scope: !3424)
!3424 = distinct !DILexicalBlock(scope: !3421, file: !15, line: 1565, column: 28)
!3425 = !DILocation(line: 0, scope: !1194, inlinedAt: !3426)
!3426 = distinct !DILocation(line: 1566, column: 21, scope: !3424)
!3427 = !DILocation(line: 581, column: 53, scope: !1194, inlinedAt: !3426)
!3428 = !DILocation(line: 581, column: 60, scope: !1194, inlinedAt: !3426)
!3429 = !DILocation(line: 581, column: 79, scope: !1194, inlinedAt: !3426)
!3430 = !DILocation(line: 581, column: 86, scope: !1194, inlinedAt: !3426)
!3431 = !DILocation(line: 581, column: 67, scope: !1194, inlinedAt: !3426)
!3432 = !DILocation(line: 581, column: 5, scope: !1194, inlinedAt: !3426)
!3433 = !DILocation(line: 1567, column: 17, scope: !3424)
!3434 = !DILocation(line: 1553, column: 41, scope: !3383, atomGroup: 18, atomRank: 2)
!3435 = !DILocation(line: 1553, column: 29, scope: !3383)
!3436 = !DILocation(line: 1553, column: 27, scope: !3383, atomGroup: 10, atomRank: 1)
!3437 = !DILocation(line: 1553, column: 13, scope: !3377, atomGroup: 11, atomRank: 1)
!3438 = distinct !{!3438, !3439, !3440}
!3439 = !DILocation(line: 1553, column: 13, scope: !3377)
!3440 = !DILocation(line: 1568, column: 13, scope: !3377)
!3441 = !DILocation(line: 1545, column: 35, scope: !3380, atomGroup: 20, atomRank: 2)
!3442 = !DILocation(line: 1545, column: 25, scope: !3380, atomGroup: 3, atomRank: 1)
!3443 = !DILocation(line: 1545, column: 5, scope: !3365, atomGroup: 4, atomRank: 1)
!3444 = distinct !{!3444, !3445, !3446}
!3445 = !DILocation(line: 1545, column: 5, scope: !3365)
!3446 = !DILocation(line: 1570, column: 5, scope: !3365)
!3447 = !DILocation(line: 1571, column: 1, scope: !3365, atomGroup: 22, atomRank: 1)
!3448 = !DISubprogram(name: "EftEmit_GetFlagsFromReq", scope: !15, file: !15, line: 65, type: !3449, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3449 = !DISubroutineType(types: !3450)
!3450 = !{!37, !216, !1197, !37, !37, !37, !37, !37}
!3451 = !DISubprogram(name: "EftEmit_GetResetFlags", scope: !15, file: !15, line: 66, type: !3452, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3452 = !DISubroutineType(types: !3453)
!3453 = !{!37, !216, !1197, !37, !37}
!3454 = distinct !DISubprogram(name: "EftSweep_Init", scope: !15, file: !15, line: 1574, type: !3455, scopeLine: 1574, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3457, keyInstructions: true)
!3455 = !DISubroutineType(types: !3456)
!3456 = !{null, !2851, !2308}
!3457 = !{!3458, !3459, !3460, !3462, !3463, !3464}
!3458 = !DILocalVariable(name: "task", arg: 1, scope: !3454, file: !15, line: 1574, type: !2851)
!3459 = !DILocalVariable(name: "owner", arg: 2, scope: !3454, file: !15, line: 1574, type: !2308)
!3460 = !DILocalVariable(name: "group", scope: !3454, file: !15, line: 1575, type: !3461)
!3461 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2852, size: 32)
!3462 = !DILocalVariable(name: "w", scope: !3454, file: !15, line: 1576, type: !2870)
!3463 = !DILocalVariable(name: "set", scope: !3454, file: !15, line: 1577, type: !2888)
!3464 = !DILocalVariable(name: "p", scope: !3454, file: !15, line: 1578, type: !167)
!3465 = distinct !DIAssignID()
!3466 = !DILocation(line: 0, scope: !3140, inlinedAt: !3467)
!3467 = distinct !DILocation(line: 1594, column: 5, scope: !3454)
!3468 = distinct !DIAssignID()
!3469 = !DILocation(line: 0, scope: !3454)
!3470 = !DILocation(line: 1575, column: 38, scope: !3454, atomGroup: 1, atomRank: 3)
!3471 = !DILocation(line: 1575, column: 38, scope: !3454, atomGroup: 1, atomRank: 2)
!3472 = !DILocation(line: 1576, column: 45, scope: !3454)
!3473 = !DILocation(line: 1576, column: 45, scope: !3454, atomGroup: 2, atomRank: 2)
!3474 = !DILocation(line: 1577, column: 78, scope: !3454)
!3475 = !DILocation(line: 1577, column: 85, scope: !3454, atomGroup: 3, atomRank: 2)
!3476 = !DILocation(line: 1580, column: 12, scope: !3454)
!3477 = !DILocation(line: 1580, column: 5, scope: !3454)
!3478 = !DILocation(line: 1581, column: 16, scope: !3454, atomGroup: 4, atomRank: 2)
!3479 = !DILocation(line: 1581, column: 8, scope: !3454)
!3480 = !DILocation(line: 1581, column: 14, scope: !3454, atomGroup: 4, atomRank: 1)
!3481 = !DILocation(line: 1582, column: 16, scope: !3454)
!3482 = !DILocation(line: 1582, column: 16, scope: !3454, atomGroup: 5, atomRank: 2)
!3483 = !DILocation(line: 1583, column: 19, scope: !3454)
!3484 = !DILocation(line: 1583, column: 19, scope: !3454, atomGroup: 6, atomRank: 2)
!3485 = !DILocation(line: 1583, column: 8, scope: !3454)
!3486 = !DILocation(line: 1583, column: 14, scope: !3454, atomGroup: 6, atomRank: 1)
!3487 = !DILocation(line: 1584, column: 20, scope: !3454)
!3488 = !DILocation(line: 1584, column: 20, scope: !3454, atomGroup: 7, atomRank: 2)
!3489 = !DILocation(line: 1584, column: 8, scope: !3454)
!3490 = !DILocation(line: 1584, column: 15, scope: !3454, atomGroup: 7, atomRank: 1)
!3491 = !DILocation(line: 1585, column: 8, scope: !3454)
!3492 = !DILocation(line: 1585, column: 14, scope: !3454, atomGroup: 8, atomRank: 1)
!3493 = !DILocation(line: 1586, column: 8, scope: !3454)
!3494 = !DILocation(line: 1586, column: 14, scope: !3454, atomGroup: 9, atomRank: 1)
!3495 = !DILocation(line: 1587, column: 8, scope: !3454)
!3496 = !DILocation(line: 1587, column: 12, scope: !3454, atomGroup: 10, atomRank: 1)
!3497 = !DILocation(line: 1588, column: 23, scope: !3454)
!3498 = !DILocation(line: 1588, column: 32, scope: !3454)
!3499 = !DILocation(line: 1588, column: 28, scope: !3454)
!3500 = !DILocation(line: 1588, column: 5, scope: !3454)
!3501 = !DILocation(line: 1589, column: 30, scope: !3502)
!3502 = distinct !DILexicalBlock(scope: !3454, file: !15, line: 1589, column: 9)
!3503 = !DILocation(line: 1589, column: 27, scope: !3502)
!3504 = !DILocation(line: 0, scope: !2763, inlinedAt: !3505)
!3505 = distinct !DILocation(line: 1589, column: 9, scope: !3502)
!3506 = !DILocation(line: 1324, column: 14, scope: !2770, inlinedAt: !3505)
!3507 = !DILocation(line: 1324, column: 19, scope: !2770, inlinedAt: !3505)
!3508 = !DILocation(line: 1589, column: 9, scope: !3502, atomGroup: 11, atomRank: 2)
!3509 = !DILocation(line: 1589, column: 9, scope: !3502, atomGroup: 11, atomRank: 1)
!3510 = !DILocation(line: 0, scope: !2841, inlinedAt: !3511)
!3511 = distinct !DILocation(line: 1590, column: 20, scope: !3512)
!3512 = distinct !DILexicalBlock(scope: !3502, file: !15, line: 1589, column: 36)
!3513 = !DILocation(line: 1366, column: 19, scope: !2841, inlinedAt: !3511)
!3514 = !DILocation(line: 1366, column: 19, scope: !2841, inlinedAt: !3511, atomGroup: 1, atomRank: 2)
!3515 = !DILocation(line: 1590, column: 18, scope: !3512, atomGroup: 12, atomRank: 1)
!3516 = !DILocation(line: 1591, column: 12, scope: !3512)
!3517 = !DILocation(line: 1591, column: 18, scope: !3512)
!3518 = !DILocation(line: 1591, column: 18, scope: !3512, atomGroup: 13, atomRank: 2)
!3519 = !DILocation(line: 1591, column: 18, scope: !3512, atomGroup: 13, atomRank: 1)
!3520 = !DILocation(line: 1592, column: 5, scope: !3512)
!3521 = !DILocation(line: 1593, column: 15, scope: !3454, atomGroup: 14, atomRank: 3)
!3522 = !DILocation(line: 1593, column: 15, scope: !3454, atomGroup: 14, atomRank: 2)
!3523 = !DILocation(line: 1593, column: 8, scope: !3454)
!3524 = !DILocation(line: 1593, column: 13, scope: !3454, atomGroup: 14, atomRank: 1)
!3525 = !DILocation(line: 1446, column: 5, scope: !3140, inlinedAt: !3467)
!3526 = !DILocation(line: 1447, column: 5, scope: !3140, inlinedAt: !3467)
!3527 = !DILocation(line: 1448, column: 45, scope: !3140, inlinedAt: !3467, atomGroup: 1, atomRank: 2)
!3528 = !DILocation(line: 1449, column: 42, scope: !3140, inlinedAt: !3467)
!3529 = !DILocation(line: 1449, column: 42, scope: !3140, inlinedAt: !3467, atomGroup: 2, atomRank: 2)
!3530 = !DILocation(line: 1450, column: 50, scope: !3140, inlinedAt: !3467)
!3531 = !DILocation(line: 1450, column: 15, scope: !3140, inlinedAt: !3467, atomGroup: 3, atomRank: 2)
!3532 = !DILocation(line: 1452, column: 34, scope: !3140, inlinedAt: !3467)
!3533 = !DILocation(line: 1452, column: 5, scope: !3140, inlinedAt: !3467)
!3534 = !DILocation(line: 1453, column: 5, scope: !3140, inlinedAt: !3467)
!3535 = !DILocation(line: 1454, column: 5, scope: !3140, inlinedAt: !3467)
!3536 = !DILocation(line: 1455, column: 28, scope: !3140, inlinedAt: !3467)
!3537 = !DILocation(line: 1455, column: 17, scope: !3140, inlinedAt: !3467)
!3538 = !DILocation(line: 1455, column: 46, scope: !3140, inlinedAt: !3467, atomGroup: 4, atomRank: 2)
!3539 = !DILocation(line: 1456, column: 23, scope: !3167, inlinedAt: !3467, atomGroup: 5, atomRank: 2)
!3540 = !DILocation(line: 1456, column: 23, scope: !3167, inlinedAt: !3467, atomGroup: 5, atomRank: 1)
!3541 = !DILocation(line: 1455, column: 8, scope: !3140, inlinedAt: !3467)
!3542 = !DILocation(line: 1459, column: 8, scope: !3140, inlinedAt: !3467)
!3543 = !DILocation(line: 1459, column: 18, scope: !3140, inlinedAt: !3467, atomGroup: 7, atomRank: 1)
!3544 = !DILocation(line: 1460, column: 8, scope: !3140, inlinedAt: !3467)
!3545 = !DILocation(line: 1460, column: 14, scope: !3140, inlinedAt: !3467, atomGroup: 8, atomRank: 1)
!3546 = !DILocation(line: 1461, column: 1, scope: !3140, inlinedAt: !3467)
!3547 = !DILocation(line: 1595, column: 40, scope: !3454)
!3548 = !DILocation(line: 1595, column: 46, scope: !3454, atomGroup: 15, atomRank: 2)
!3549 = !DILocation(line: 1595, column: 32, scope: !3454, atomGroup: 15, atomRank: 1)
!3550 = !DILocation(line: 1595, column: 86, scope: !3454)
!3551 = !DILocation(line: 1595, column: 88, scope: !3454, atomGroup: 16, atomRank: 2)
!3552 = !DILocation(line: 1595, column: 61, scope: !3454, atomGroup: 16, atomRank: 1)
!3553 = !DILocation(line: 1595, column: 124, scope: !3454)
!3554 = !DILocation(line: 1595, column: 61, scope: !3454)
!3555 = !DILocation(line: 1595, column: 32, scope: !3454)
!3556 = !DILocation(line: 1595, column: 5, scope: !3454)
!3557 = !DILocation(line: 1596, column: 1, scope: !3454, atomGroup: 17, atomRank: 1)
!3558 = !DISubprogram(name: "BtlTask_GetParent", scope: !15, file: !15, line: 80, type: !3559, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3559 = !DISubroutineType(types: !3560)
!3560 = !{!2851, !2851}
!3561 = !DISubprogram(name: "memset", scope: !15, file: !15, line: 18, type: !3562, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3562 = !DISubroutineType(types: !3563)
!3563 = !{!460, !460, !37, !49}
!3564 = !DISubprogram(name: "EftEmit_InitState", scope: !15, file: !15, line: 63, type: !1844, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3565 = !DISubprogram(name: "EftEmit_GetEndFrames", scope: !15, file: !15, line: 62, type: !2764, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3566 = !DISubprogram(name: "BtlTask_SetOwnerTag", scope: !15, file: !15, line: 81, type: !3567, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3567 = !DISubroutineType(types: !3568)
!3568 = !{null, !2851, !37}
!3569 = distinct !DISubprogram(name: "EftSweep_Term", scope: !15, file: !15, line: 1599, type: !2849, scopeLine: 1599, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3570, keyInstructions: true)
!3570 = !{!3571, !3572, !3573}
!3571 = !DILocalVariable(name: "task", arg: 1, scope: !3569, file: !15, line: 1599, type: !2851)
!3572 = !DILocalVariable(name: "w", scope: !3569, file: !15, line: 1600, type: !2870)
!3573 = !DILocalVariable(name: "owner", scope: !3569, file: !15, line: 1601, type: !154)
!3574 = !DILocation(line: 0, scope: !3569)
!3575 = !DILocation(line: 1600, column: 45, scope: !3569)
!3576 = !DILocation(line: 1600, column: 45, scope: !3569, atomGroup: 1, atomRank: 2)
!3577 = !DILocation(line: 1601, column: 42, scope: !3569)
!3578 = !DILocation(line: 1601, column: 42, scope: !3569, atomGroup: 2, atomRank: 2)
!3579 = !DILocation(line: 1603, column: 26, scope: !3569)
!3580 = !DILocation(line: 1603, column: 23, scope: !3569)
!3581 = !DILocation(line: 1603, column: 35, scope: !3569)
!3582 = !DILocation(line: 1603, column: 31, scope: !3569)
!3583 = !DILocation(line: 1603, column: 5, scope: !3569)
!3584 = !DILocation(line: 1604, column: 16, scope: !3585)
!3585 = distinct !DILexicalBlock(scope: !3569, file: !15, line: 1604, column: 9)
!3586 = !DILocation(line: 1604, column: 23, scope: !3585)
!3587 = !DILocation(line: 1604, column: 28, scope: !3585, atomGroup: 3, atomRank: 2)
!3588 = !DILocation(line: 1604, column: 28, scope: !3585, atomGroup: 3, atomRank: 1)
!3589 = !DILocation(line: 1605, column: 38, scope: !3590)
!3590 = distinct !DILexicalBlock(scope: !3585, file: !15, line: 1604, column: 34)
!3591 = !DILocation(line: 1605, column: 9, scope: !3590)
!3592 = !DILocation(line: 1606, column: 5, scope: !3590)
!3593 = !DILocation(line: 1607, column: 1, scope: !3569, atomGroup: 4, atomRank: 1)
!3594 = !DISubprogram(name: "EftEmit_TermState", scope: !15, file: !15, line: 64, type: !1844, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3595 = !DISubprogram(name: "EftShot_SetHeldFlagA8", scope: !15, file: !15, line: 57, type: !3596, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3596 = !DISubroutineType(types: !3597)
!3597 = !{null, !37}
!3598 = distinct !DISubprogram(name: "EftSweep_Update", scope: !15, file: !15, line: 1611, type: !2849, scopeLine: 1611, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3599, keyInstructions: true)
!3599 = !{!3600, !3601, !3607, !3608, !3609, !3610}
!3600 = !DILocalVariable(name: "task", arg: 1, scope: !3598, file: !15, line: 1611, type: !2851)
!3601 = !DILocalVariable(name: "seg", scope: !3598, file: !15, line: 1612, type: !3602)
!3602 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftISegment", file: !15, line: 88, baseType: !3603)
!3603 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftISegment", file: !15, line: 85, size: 256, elements: !3604)
!3604 = !{!3605, !3606}
!3605 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !3603, file: !15, line: 86, baseType: !4, size: 128)
!3606 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !3603, file: !15, line: 87, baseType: !4, size: 128, offset: 128)
!3607 = !DILocalVariable(name: "w", scope: !3598, file: !15, line: 1613, type: !2870)
!3608 = !DILocalVariable(name: "owner", scope: !3598, file: !15, line: 1614, type: !154)
!3609 = !DILocalVariable(name: "next", scope: !3598, file: !15, line: 1615, type: !37)
!3610 = !DILocalVariable(name: "any", scope: !3598, file: !15, line: 1616, type: !37)
!3611 = distinct !DIAssignID()
!3612 = !DILocation(line: 0, scope: !3598)
!3613 = !DILocation(line: 1612, column: 5, scope: !3598)
!3614 = !DILocation(line: 1613, column: 45, scope: !3598)
!3615 = !DILocation(line: 1613, column: 45, scope: !3598, atomGroup: 1, atomRank: 2)
!3616 = !DILocation(line: 1614, column: 42, scope: !3598)
!3617 = !DILocation(line: 1614, column: 42, scope: !3598, atomGroup: 2, atomRank: 2)
!3618 = !DILocation(line: 1618, column: 39, scope: !3619)
!3619 = distinct !DILexicalBlock(scope: !3598, file: !15, line: 1618, column: 9)
!3620 = !DILocation(line: 1618, column: 9, scope: !3619)
!3621 = !DILocation(line: 1618, column: 9, scope: !3619, atomGroup: 4, atomRank: 2)
!3622 = !DILocation(line: 1618, column: 9, scope: !3619, atomGroup: 4, atomRank: 1)
!3623 = !DILocation(line: 1621, column: 28, scope: !3598)
!3624 = !DILocation(line: 1621, column: 39, scope: !3598)
!3625 = !DILocation(line: 1621, column: 35, scope: !3598)
!3626 = !DILocation(line: 1621, column: 5, scope: !3598)
!3627 = !DILocation(line: 1622, column: 14, scope: !3628)
!3628 = distinct !DILexicalBlock(scope: !3598, file: !15, line: 1622, column: 9)
!3629 = !DILocation(line: 1622, column: 20, scope: !3628)
!3630 = !DILocation(line: 1622, column: 20, scope: !3628, atomGroup: 6, atomRank: 2)
!3631 = !DILocation(line: 1622, column: 9, scope: !3628, atomGroup: 6, atomRank: 1)
!3632 = !DILocation(line: 1623, column: 37, scope: !3633)
!3633 = distinct !DILexicalBlock(scope: !3634, file: !15, line: 1623, column: 13)
!3634 = distinct !DILexicalBlock(scope: !3628, file: !15, line: 1622, column: 30)
!3635 = !DILocation(line: 1623, column: 13, scope: !3633)
!3636 = !DILocation(line: 1623, column: 13, scope: !3633, atomGroup: 7, atomRank: 2)
!3637 = !DILocation(line: 1623, column: 13, scope: !3633, atomGroup: 7, atomRank: 1)
!3638 = !DILocation(line: 1624, column: 31, scope: !3639)
!3639 = distinct !DILexicalBlock(scope: !3633, file: !15, line: 1623, column: 48)
!3640 = !DILocation(line: 1624, column: 27, scope: !3639)
!3641 = !DILocation(line: 1624, column: 54, scope: !3639)
!3642 = !DILocation(line: 1624, column: 36, scope: !3639)
!3643 = !DILocation(line: 1624, column: 66, scope: !3639)
!3644 = !DILocation(line: 1624, column: 13, scope: !3639)
!3645 = !DILocation(line: 1625, column: 19, scope: !3639)
!3646 = !DILocation(line: 1625, column: 24, scope: !3639, atomGroup: 8, atomRank: 1)
!3647 = !DILocation(line: 1626, column: 22, scope: !3639)
!3648 = !DILocation(line: 1626, column: 22, scope: !3639, atomGroup: 9, atomRank: 2)
!3649 = !DILocation(line: 1626, column: 22, scope: !3639, atomGroup: 9, atomRank: 1)
!3650 = !DILocation(line: 1627, column: 9, scope: !3639)
!3651 = !DILocation(line: 1627, column: 44, scope: !3652)
!3652 = distinct !DILexicalBlock(scope: !3633, file: !15, line: 1627, column: 20)
!3653 = !DILocation(line: 1627, column: 20, scope: !3652)
!3654 = !DILocation(line: 1627, column: 20, scope: !3652, atomGroup: 10, atomRank: 2)
!3655 = !DILocation(line: 1627, column: 20, scope: !3652, atomGroup: 10, atomRank: 1)
!3656 = !DILocation(line: 1632, column: 12, scope: !3657)
!3657 = distinct !DILexicalBlock(scope: !3598, file: !15, line: 1632, column: 9)
!3658 = !DILocation(line: 1628, column: 19, scope: !3659)
!3659 = distinct !DILexicalBlock(scope: !3652, file: !15, line: 1627, column: 55)
!3660 = !DILocation(line: 1628, column: 24, scope: !3659, atomGroup: 11, atomRank: 1)
!3661 = !DILocation(line: 1629, column: 22, scope: !3659)
!3662 = !DILocation(line: 1629, column: 22, scope: !3659, atomGroup: 12, atomRank: 2)
!3663 = !DILocation(line: 1629, column: 22, scope: !3659, atomGroup: 12, atomRank: 1)
!3664 = !DILocation(line: 1630, column: 9, scope: !3659)
!3665 = !DILocation(line: 1632, column: 18, scope: !3657)
!3666 = !DILocation(line: 1632, column: 18, scope: !3657, atomGroup: 13, atomRank: 2)
!3667 = !DILocation(line: 1632, column: 18, scope: !3657, atomGroup: 13, atomRank: 1)
!3668 = !DILocation(line: 1633, column: 23, scope: !3669)
!3669 = distinct !DILexicalBlock(scope: !3657, file: !15, line: 1632, column: 27)
!3670 = !DILocation(line: 1633, column: 23, scope: !3669, atomGroup: 14, atomRank: 3)
!3671 = !DILocation(line: 1633, column: 9, scope: !3669, atomGroup: 14, atomRank: 1)
!3672 = !DILocation(line: 1635, column: 41, scope: !3673)
!3673 = distinct !DILexicalBlock(scope: !3674, file: !15, line: 1635, column: 17)
!3674 = distinct !DILexicalBlock(scope: !3669, file: !15, line: 1633, column: 29)
!3675 = !DILocation(line: 1635, column: 17, scope: !3673)
!3676 = !DILocation(line: 1635, column: 17, scope: !3673, atomGroup: 15, atomRank: 2)
!3677 = !DILocation(line: 1635, column: 17, scope: !3673, atomGroup: 15, atomRank: 1)
!3678 = !DILocation(line: 1636, column: 26, scope: !3679)
!3679 = distinct !DILexicalBlock(scope: !3673, file: !15, line: 1635, column: 52)
!3680 = !DILocation(line: 1636, column: 26, scope: !3679, atomGroup: 16, atomRank: 2)
!3681 = !DILocation(line: 1636, column: 26, scope: !3679, atomGroup: 16, atomRank: 1)
!3682 = !DILocation(line: 1637, column: 27, scope: !3679)
!3683 = !DILocation(line: 1637, column: 54, scope: !3679)
!3684 = !DILocation(line: 1637, column: 36, scope: !3679)
!3685 = !DILocation(line: 1637, column: 17, scope: !3679)
!3686 = !DILocation(line: 1638, column: 31, scope: !3679)
!3687 = !DILocation(line: 1638, column: 27, scope: !3679)
!3688 = !DILocation(line: 1638, column: 17, scope: !3679)
!3689 = !DILocation(line: 1639, column: 36, scope: !3679)
!3690 = !DILocation(line: 1639, column: 27, scope: !3679)
!3691 = !DILocation(line: 1639, column: 17, scope: !3679)
!3692 = !DILocation(line: 1640, column: 46, scope: !3679)
!3693 = !DILocation(line: 1640, column: 68, scope: !3679)
!3694 = !DILocation(line: 1640, column: 59, scope: !3679)
!3695 = !DILocation(line: 1640, column: 17, scope: !3679)
!3696 = !DILocation(line: 1641, column: 46, scope: !3679)
!3697 = !DILocation(line: 1641, column: 42, scope: !3679)
!3698 = !DILocation(line: 1641, column: 72, scope: !3679)
!3699 = !DILocation(line: 1641, column: 17, scope: !3679)
!3700 = !DILocation(line: 1642, column: 37, scope: !3679)
!3701 = !DILocation(line: 1642, column: 28, scope: !3679)
!3702 = !DILocation(line: 1642, column: 54, scope: !3679)
!3703 = !DILocation(line: 1642, column: 17, scope: !3679)
!3704 = !DILocation(line: 1643, column: 28, scope: !3679, atomGroup: 17, atomRank: 1)
!3705 = !DILocation(line: 1644, column: 13, scope: !3679)
!3706 = !DILocation(line: 1647, column: 32, scope: !3674)
!3707 = !DILocation(line: 1647, column: 23, scope: !3674)
!3708 = !DILocation(line: 1647, column: 47, scope: !3674)
!3709 = !DILocation(line: 1647, column: 38, scope: !3674)
!3710 = !DILocation(line: 1647, column: 13, scope: !3674)
!3711 = !DILocation(line: 1648, column: 23, scope: !3674)
!3712 = !DILocation(line: 1648, column: 50, scope: !3674)
!3713 = !DILocation(line: 1648, column: 32, scope: !3674)
!3714 = !DILocation(line: 1648, column: 13, scope: !3674)
!3715 = !DILocation(line: 1649, column: 13, scope: !3674)
!3716 = !DILocation(line: 1650, column: 13, scope: !3674)
!3717 = !DILocation(line: 1651, column: 17, scope: !3718)
!3718 = distinct !DILexicalBlock(scope: !3674, file: !15, line: 1651, column: 17)
!3719 = !DILocation(line: 1651, column: 17, scope: !3718, atomGroup: 19, atomRank: 2)
!3720 = !DILocation(line: 1651, column: 17, scope: !3718, atomGroup: 19, atomRank: 1)
!3721 = !DILocation(line: 1652, column: 17, scope: !3722)
!3722 = distinct !DILexicalBlock(scope: !3718, file: !15, line: 1651, column: 44)
!3723 = !DILocation(line: 1653, column: 13, scope: !3722)
!3724 = !DILocation(line: 1654, column: 41, scope: !3725)
!3725 = distinct !DILexicalBlock(scope: !3674, file: !15, line: 1654, column: 17)
!3726 = !DILocation(line: 1654, column: 17, scope: !3725)
!3727 = !DILocation(line: 1654, column: 17, scope: !3725, atomGroup: 20, atomRank: 2)
!3728 = !DILocation(line: 1654, column: 17, scope: !3725, atomGroup: 20, atomRank: 1)
!3729 = !DILocation(line: 1655, column: 26, scope: !3730)
!3730 = distinct !DILexicalBlock(scope: !3725, file: !15, line: 1654, column: 52)
!3731 = !DILocation(line: 1655, column: 26, scope: !3730, atomGroup: 21, atomRank: 2)
!3732 = !DILocation(line: 1655, column: 26, scope: !3730, atomGroup: 21, atomRank: 1)
!3733 = !DILocation(line: 1656, column: 28, scope: !3730, atomGroup: 22, atomRank: 1)
!3734 = !DILocation(line: 1657, column: 13, scope: !3730)
!3735 = !DILocation(line: 1662, column: 13, scope: !3674, atomGroup: 25, atomRank: 1)
!3736 = !DILocation(line: 1665, column: 33, scope: !3737)
!3737 = distinct !DILexicalBlock(scope: !3598, file: !15, line: 1665, column: 9)
!3738 = !DILocation(line: 1665, column: 9, scope: !3737)
!3739 = !DILocation(line: 1665, column: 9, scope: !3737, atomGroup: 26, atomRank: 2)
!3740 = !DILocation(line: 1665, column: 9, scope: !3737, atomGroup: 26, atomRank: 1)
!3741 = !DILocation(line: 1666, column: 18, scope: !3742)
!3742 = distinct !DILexicalBlock(scope: !3743, file: !15, line: 1666, column: 13)
!3743 = distinct !DILexicalBlock(scope: !3737, file: !15, line: 1665, column: 48)
!3744 = !DILocation(line: 1666, column: 13, scope: !3742, atomGroup: 27, atomRank: 1)
!3745 = !DILocation(line: 1669, column: 18, scope: !3743, atomGroup: 29, atomRank: 2)
!3746 = !DILocation(line: 1669, column: 18, scope: !3743, atomGroup: 29, atomRank: 1)
!3747 = !DILocation(line: 1670, column: 5, scope: !3743)
!3748 = !DILocation(line: 1671, column: 26, scope: !3598)
!3749 = !DILocation(line: 1671, column: 42, scope: !3598)
!3750 = !DILocation(line: 1671, column: 39, scope: !3598)
!3751 = !DILocation(line: 1671, column: 5, scope: !3598)
!3752 = !DILocation(line: 1672, column: 9, scope: !3753, atomGroup: 30, atomRank: 1)
!3753 = distinct !DILexicalBlock(scope: !3598, file: !15, line: 1672, column: 9)
!3754 = !DILocation(line: 1673, column: 15, scope: !3755)
!3755 = distinct !DILexicalBlock(scope: !3753, file: !15, line: 1672, column: 15)
!3756 = !DILocation(line: 1673, column: 19, scope: !3755)
!3757 = !DILocation(line: 1673, column: 19, scope: !3755, atomGroup: 31, atomRank: 2)
!3758 = !DILocation(line: 1673, column: 19, scope: !3755, atomGroup: 31, atomRank: 1)
!3759 = !DILocation(line: 1674, column: 5, scope: !3755)
!3760 = !DILocation(line: 1675, column: 11, scope: !3598, atomGroup: 32, atomRank: 2)
!3761 = !DILocation(line: 1676, column: 12, scope: !3762)
!3762 = distinct !DILexicalBlock(scope: !3598, file: !15, line: 1676, column: 9)
!3763 = !DILocation(line: 1676, column: 18, scope: !3762)
!3764 = !DILocation(line: 1676, column: 18, scope: !3762, atomGroup: 33, atomRank: 2)
!3765 = !DILocation(line: 1676, column: 18, scope: !3762, atomGroup: 33, atomRank: 1)
!3766 = !DILocation(line: 1677, column: 12, scope: !3767)
!3767 = distinct !DILexicalBlock(scope: !3762, file: !15, line: 1676, column: 27)
!3768 = !DILocation(line: 1677, column: 17, scope: !3767)
!3769 = !DILocation(line: 1677, column: 17, scope: !3767, atomGroup: 34, atomRank: 2)
!3770 = !DILocation(line: 1677, column: 17, scope: !3767, atomGroup: 34, atomRank: 1)
!3771 = !DILocation(line: 1678, column: 5, scope: !3767)
!3772 = !DILocation(line: 1679, column: 10, scope: !3773, atomGroup: 35, atomRank: 2)
!3773 = distinct !DILexicalBlock(scope: !3598, file: !15, line: 1679, column: 9)
!3774 = !DILocation(line: 1679, column: 14, scope: !3773, atomGroup: 35, atomRank: 1)
!3775 = !DILocation(line: 1680, column: 9, scope: !3776)
!3776 = distinct !DILexicalBlock(scope: !3773, file: !15, line: 1679, column: 37)
!3777 = !DILocation(line: 1681, column: 9, scope: !3776, atomGroup: 37, atomRank: 1)
!3778 = !DILocation(line: 1683, column: 18, scope: !3779, atomGroup: 38, atomRank: 1)
!3779 = distinct !DILexicalBlock(scope: !3598, file: !15, line: 1683, column: 9)
!3780 = !DILocation(line: 1684, column: 24, scope: !3781)
!3781 = distinct !DILexicalBlock(scope: !3782, file: !15, line: 1684, column: 13)
!3782 = distinct !DILexicalBlock(scope: !3779, file: !15, line: 1683, column: 27)
!3783 = !DILocation(line: 1684, column: 24, scope: !3781, atomGroup: 39, atomRank: 2)
!3784 = !DILocation(line: 1684, column: 13, scope: !3781, atomGroup: 39, atomRank: 1)
!3785 = !DILocation(line: 1685, column: 22, scope: !3786)
!3786 = distinct !DILexicalBlock(scope: !3787, file: !15, line: 1685, column: 17)
!3787 = distinct !DILexicalBlock(scope: !3781, file: !15, line: 1684, column: 34)
!3788 = !DILocation(line: 1685, column: 33, scope: !3786)
!3789 = !DILocation(line: 1685, column: 27, scope: !3786, atomGroup: 40, atomRank: 2)
!3790 = !DILocation(line: 1685, column: 17, scope: !3786, atomGroup: 40, atomRank: 1)
!3791 = !DILocation(line: 1689, column: 18, scope: !3782, atomGroup: 42, atomRank: 2)
!3792 = !DILocation(line: 1689, column: 18, scope: !3782, atomGroup: 42, atomRank: 1)
!3793 = !DILocation(line: 1690, column: 5, scope: !3782)
!3794 = !DILocation(line: 1690, column: 23, scope: !3795)
!3795 = distinct !DILexicalBlock(scope: !3779, file: !15, line: 1690, column: 16)
!3796 = !DILocation(line: 1690, column: 30, scope: !3795)
!3797 = !DILocation(line: 1690, column: 36, scope: !3795)
!3798 = !DILocation(line: 1690, column: 36, scope: !3795, atomGroup: 43, atomRank: 2)
!3799 = !DILocation(line: 1690, column: 36, scope: !3795, atomGroup: 43, atomRank: 1)
!3800 = !DILocation(line: 1692, column: 41, scope: !3801)
!3801 = distinct !DILexicalBlock(scope: !3802, file: !15, line: 1691, column: 31)
!3802 = distinct !DILexicalBlock(scope: !3803, file: !15, line: 1691, column: 13)
!3803 = distinct !DILexicalBlock(scope: !3795, file: !15, line: 1690, column: 41)
!3804 = !DILocation(line: 1692, column: 38, scope: !3801)
!3805 = !DILocation(line: 1692, column: 50, scope: !3801)
!3806 = !DILocation(line: 1692, column: 46, scope: !3801)
!3807 = !DILocation(line: 1692, column: 13, scope: !3801)
!3808 = !DILocation(line: 1693, column: 13, scope: !3801)
!3809 = !DILocation(line: 1694, column: 9, scope: !3801)
!3810 = !DILocation(line: 1696, column: 1, scope: !3598)
!3811 = !DILocation(line: 1696, column: 1, scope: !3598, atomGroup: 45, atomRank: 1)
!3812 = !DISubprogram(name: "BtlScene_IsCharStopped", scope: !15, file: !15, line: 45, type: !1655, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3813 = !DISubprogram(name: "EftAim_GetDir", scope: !15, file: !15, line: 78, type: !3814, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3814 = !DISubroutineType(types: !3815)
!3815 = !{null, !226, !226, !37}
!3816 = !DISubprogram(name: "EftAim_GetDirKeep", scope: !15, file: !15, line: 79, type: !3817, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3817 = !DISubroutineType(types: !3818)
!3818 = !{null, !2308, !226, !226, !37}
!3819 = !DISubprogram(name: "ColSeg_Set", scope: !15, file: !15, line: 95, type: !3820, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3820 = !DISubroutineType(types: !3821)
!3821 = !{null, !3822, !226, !226}
!3822 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3602, size: 64)
!3823 = !DISubprogram(name: "StgCol_TraceSegment", scope: !15, file: !15, line: 96, type: !3824, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3824 = !DISubroutineType(types: !3825)
!3825 = !{!37, !3822}
!3826 = !DISubprogram(name: "BtlTask_SetDead", scope: !15, file: !15, line: 82, type: !2849, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3827 = distinct !DISubprogram(name: "EftSweep_PostUpdate", scope: !15, file: !15, line: 1699, type: !2849, scopeLine: 1699, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3828, keyInstructions: true)
!3828 = !{!3829, !3830}
!3829 = !DILocalVariable(name: "task", arg: 1, scope: !3827, file: !15, line: 1699, type: !2851)
!3830 = !DILocalVariable(name: "w", scope: !3827, file: !15, line: 1700, type: !2870)
!3831 = !DILocation(line: 0, scope: !3827)
!3832 = !DILocation(line: 1700, column: 45, scope: !3827)
!3833 = !DILocation(line: 1700, column: 45, scope: !3827, atomGroup: 1, atomRank: 2)
!3834 = !DILocation(line: 1702, column: 36, scope: !3835)
!3835 = distinct !DILexicalBlock(scope: !3827, file: !15, line: 1702, column: 9)
!3836 = !DILocation(line: 1702, column: 43, scope: !3835)
!3837 = !DILocation(line: 1702, column: 10, scope: !3835)
!3838 = !DILocation(line: 1702, column: 10, scope: !3835, atomGroup: 2, atomRank: 2)
!3839 = !DILocation(line: 1702, column: 9, scope: !3835, atomGroup: 2, atomRank: 1)
!3840 = !DILocation(line: 1703, column: 32, scope: !3841)
!3841 = distinct !DILexicalBlock(scope: !3835, file: !15, line: 1702, column: 51)
!3842 = !DILocation(line: 1703, column: 29, scope: !3841)
!3843 = !DILocation(line: 1703, column: 41, scope: !3841)
!3844 = !DILocation(line: 1703, column: 37, scope: !3841)
!3845 = !DILocation(line: 1703, column: 9, scope: !3841)
!3846 = !DILocation(line: 1704, column: 19, scope: !3847)
!3847 = distinct !DILexicalBlock(scope: !3841, file: !15, line: 1704, column: 13)
!3848 = !DILocation(line: 1704, column: 25, scope: !3847, atomGroup: 3, atomRank: 1)
!3849 = !DILocation(line: 0, scope: !3847)
!3850 = !DILocation(line: 1710, column: 1, scope: !3827, atomGroup: 7, atomRank: 1)
!3851 = distinct !DISubprogram(name: "EftSweep_Reset", scope: !15, file: !15, line: 1713, type: !2849, scopeLine: 1713, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3852, keyInstructions: true)
!3852 = !{!3853, !3854}
!3853 = !DILocalVariable(name: "task", arg: 1, scope: !3851, file: !15, line: 1713, type: !2851)
!3854 = !DILocalVariable(name: "w", scope: !3851, file: !15, line: 1714, type: !2870)
!3855 = !DILocation(line: 0, scope: !3851)
!3856 = !DILocation(line: 1714, column: 45, scope: !3851)
!3857 = !DILocation(line: 1714, column: 45, scope: !3851, atomGroup: 1, atomRank: 2)
!3858 = !DILocation(line: 1716, column: 14, scope: !3859)
!3859 = distinct !DILexicalBlock(scope: !3851, file: !15, line: 1716, column: 9)
!3860 = !DILocation(line: 1716, column: 20, scope: !3859)
!3861 = !DILocation(line: 1716, column: 20, scope: !3859, atomGroup: 2, atomRank: 2)
!3862 = !DILocation(line: 1716, column: 9, scope: !3859, atomGroup: 2, atomRank: 1)
!3863 = !DILocation(line: 1717, column: 18, scope: !3864, atomGroup: 3, atomRank: 2)
!3864 = distinct !DILexicalBlock(scope: !3859, file: !15, line: 1716, column: 30)
!3865 = !DILocation(line: 1717, column: 18, scope: !3864, atomGroup: 3, atomRank: 1)
!3866 = !DILocation(line: 1718, column: 28, scope: !3864)
!3867 = !DILocation(line: 1718, column: 25, scope: !3864)
!3868 = !DILocation(line: 1718, column: 37, scope: !3864)
!3869 = !DILocation(line: 1718, column: 33, scope: !3864)
!3870 = !DILocation(line: 1718, column: 9, scope: !3864)
!3871 = !DILocation(line: 1719, column: 5, scope: !3864)
!3872 = !DILocation(line: 1720, column: 5, scope: !3851)
!3873 = !DILocation(line: 1721, column: 1, scope: !3851, atomGroup: 4, atomRank: 1)
!3874 = distinct !DISubprogram(name: "EftSweep_Draw", scope: !15, file: !15, line: 1724, type: !2849, scopeLine: 1724, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3875, keyInstructions: true)
!3875 = !{!3876}
!3876 = !DILocalVariable(name: "task", arg: 1, scope: !3874, file: !15, line: 1724, type: !2851)
!3877 = !DILocation(line: 0, scope: !3874)
!3878 = !DILocation(line: 1725, column: 1, scope: !3874, atomGroup: 1, atomRank: 1)
!3879 = distinct !DISubprogram(name: "EftSweepGroup_Init", scope: !15, file: !15, line: 1728, type: !3455, scopeLine: 1728, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3880, keyInstructions: true)
!3880 = !{!3881, !3882, !3883}
!3881 = !DILocalVariable(name: "task", arg: 1, scope: !3879, file: !15, line: 1728, type: !2851)
!3882 = !DILocalVariable(name: "owner", arg: 2, scope: !3879, file: !15, line: 1728, type: !2308)
!3883 = !DILocalVariable(name: "gw", scope: !3879, file: !15, line: 1729, type: !31)
!3884 = !DILocation(line: 0, scope: !3879)
!3885 = !DILocation(line: 1729, column: 44, scope: !3879)
!3886 = !DILocation(line: 1729, column: 44, scope: !3879, atomGroup: 1, atomRank: 2)
!3887 = !DILocation(line: 1731, column: 5, scope: !3879)
!3888 = !DILocation(line: 1732, column: 12, scope: !3879)
!3889 = !DILocation(line: 1732, column: 5, scope: !3879)
!3890 = !DILocation(line: 1733, column: 33, scope: !3879)
!3891 = !DILocation(line: 1733, column: 28, scope: !3879)
!3892 = !DILocation(line: 1733, column: 48, scope: !3879)
!3893 = !DILocation(line: 1733, column: 41, scope: !3879)
!3894 = !DILocation(line: 1733, column: 5, scope: !3879)
!3895 = !DILocation(line: 1734, column: 5, scope: !3879)
!3896 = !DILocation(line: 1735, column: 1, scope: !3879, atomGroup: 2, atomRank: 1)
!3897 = !DISubprogram(name: "EftShot_Nop", scope: !15, file: !15, line: 58, type: !3596, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3898 = !DISubprogram(name: "EftEmit_LoadSet", scope: !15, file: !15, line: 59, type: !3899, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3899 = !DISubroutineType(types: !3900)
!3900 = !{null, !2308, !216, !37, !2582, !37, !37}
!3901 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !15, file: !15, line: 46, type: !3902, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3902 = !DISubroutineType(types: !3903)
!3903 = !{null, !2851, !37, !37}
!3904 = distinct !DISubprogram(name: "EftSweepGroup_Term", scope: !15, file: !15, line: 1738, type: !2849, scopeLine: 1738, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3905, keyInstructions: true)
!3905 = !{!3906}
!3906 = !DILocalVariable(name: "task", arg: 1, scope: !3904, file: !15, line: 1738, type: !2851)
!3907 = !DILocation(line: 0, scope: !3904)
!3908 = !DILocation(line: 1739, column: 59, scope: !3904)
!3909 = !DILocation(line: 1739, column: 66, scope: !3904)
!3910 = !DILocation(line: 1739, column: 21, scope: !3904)
!3911 = !DILocation(line: 1739, column: 5, scope: !3904)
!3912 = !DILocation(line: 1740, column: 1, scope: !3904, atomGroup: 1, atomRank: 1)
!3913 = !DISubprogram(name: "EftEmit_FreeSet", scope: !15, file: !15, line: 60, type: !3914, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3914 = !DISubroutineType(types: !3915)
!3915 = !{null, !216}
!3916 = distinct !DISubprogram(name: "EftSweepGroup_Update", scope: !15, file: !15, line: 1743, type: !2849, scopeLine: 1743, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3917, keyInstructions: true)
!3917 = !{!3918}
!3918 = !DILocalVariable(name: "task", arg: 1, scope: !3916, file: !15, line: 1743, type: !2851)
!3919 = !DILocation(line: 0, scope: !3916)
!3920 = !DILocation(line: 1744, column: 62, scope: !3916)
!3921 = !DILocation(line: 1744, column: 69, scope: !3916)
!3922 = !DILocation(line: 1744, column: 24, scope: !3916)
!3923 = !DILocation(line: 1744, column: 5, scope: !3916)
!3924 = !DILocation(line: 1745, column: 1, scope: !3916, atomGroup: 1, atomRank: 1)
!3925 = !DISubprogram(name: "EftEmit_BeginFrame", scope: !15, file: !15, line: 61, type: !3914, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3926 = distinct !DISubprogram(name: "EftSweepGroup_Reset", scope: !15, file: !15, line: 1748, type: !2849, scopeLine: 1748, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3927, keyInstructions: true)
!3927 = !{!3928}
!3928 = !DILocalVariable(name: "task", arg: 1, scope: !3926, file: !15, line: 1748, type: !2851)
!3929 = !DILocation(line: 0, scope: !3926)
!3930 = !DILocation(line: 1749, column: 1, scope: !3926, atomGroup: 1, atomRank: 1)
!3931 = distinct !DISubprogram(name: "EftFollow_AddHit", scope: !15, file: !15, line: 1752, type: !2849, scopeLine: 1752, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3932, keyInstructions: true)
!3932 = !{!3933, !3934, !3956, !3957, !3958, !3959}
!3933 = !DILocalVariable(name: "task", arg: 1, scope: !3931, file: !15, line: 1752, type: !2851)
!3934 = !DILocalVariable(name: "w", scope: !3931, file: !15, line: 1753, type: !3935)
!3935 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3936, size: 32)
!3936 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftFollowWork", file: !33, line: 328, baseType: !3937)
!3937 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftFollowWork", file: !33, line: 310, size: 11648, elements: !3938)
!3938 = !{!3939, !3940, !3941, !3942, !3943, !3944, !3945, !3946, !3947, !3948, !3949, !3950, !3951, !3952, !3953, !3954, !3955}
!3939 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3937, file: !33, line: 311, baseType: !37, size: 32)
!3940 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !3937, file: !33, line: 312, baseType: !22, size: 32, offset: 32)
!3941 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !3937, file: !33, line: 313, baseType: !22, size: 32, offset: 64)
!3942 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !3937, file: !33, line: 314, baseType: !22, size: 32, offset: 96)
!3943 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !3937, file: !33, line: 315, baseType: !22, size: 32, offset: 128)
!3944 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !3937, file: !33, line: 316, baseType: !22, size: 32, offset: 160)
!3945 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !3937, file: !33, line: 317, baseType: !22, size: 32, offset: 192)
!3946 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !3937, file: !33, line: 318, baseType: !22, size: 32, offset: 224)
!3947 = !DIDerivedType(tag: DW_TAG_member, name: "light", scope: !3937, file: !33, line: 319, baseType: !22, size: 32, offset: 256)
!3948 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !3937, file: !33, line: 320, baseType: !1230, size: 96, offset: 288)
!3949 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !3937, file: !33, line: 321, baseType: !4, size: 128, offset: 384)
!3950 = !DIDerivedType(tag: DW_TAG_member, name: "pose", scope: !3937, file: !33, line: 322, baseType: !2877, size: 512, align: 64, offset: 512)
!3951 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !3937, file: !33, line: 323, baseType: !154, size: 32, offset: 1024)
!3952 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !3937, file: !33, line: 324, baseType: !1198, size: 5728, offset: 1056)
!3953 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !3937, file: !33, line: 325, baseType: !1216, size: 4736, offset: 6784)
!3954 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !3937, file: !33, line: 326, baseType: !2888, size: 32, offset: 11520)
!3955 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A4", scope: !3937, file: !33, line: 327, baseType: !1230, size: 96, offset: 11552)
!3956 = !DILocalVariable(name: "rec", scope: !3931, file: !15, line: 1754, type: !3265)
!3957 = !DILocalVariable(name: "width", scope: !3931, file: !15, line: 1755, type: !22)
!3958 = !DILocalVariable(name: "a", scope: !3931, file: !15, line: 1756, type: !223)
!3959 = !DILocalVariable(name: "b", scope: !3931, file: !15, line: 1757, type: !223)
!3960 = !DILocation(line: 0, scope: !3931)
!3961 = !DILocation(line: 1753, column: 46, scope: !3931)
!3962 = !DILocation(line: 1753, column: 46, scope: !3931, atomGroup: 1, atomRank: 2)
!3963 = !DILocation(line: 1754, column: 39, scope: !3931, atomGroup: 2, atomRank: 3)
!3964 = !DILocation(line: 1754, column: 39, scope: !3931, atomGroup: 2, atomRank: 2)
!3965 = !DILocation(line: 1755, column: 20, scope: !3931)
!3966 = !DILocation(line: 1755, column: 54, scope: !3931)
!3967 = !DILocation(line: 1755, column: 50, scope: !3931)
!3968 = !DILocation(line: 0, scope: !2754, inlinedAt: !3969)
!3969 = distinct !DILocation(line: 1755, column: 28, scope: !3931)
!3970 = !DILocation(line: 1319, column: 19, scope: !2754, inlinedAt: !3969)
!3971 = !DILocation(line: 1319, column: 19, scope: !2754, inlinedAt: !3969, atomGroup: 1, atomRank: 2)
!3972 = !DILocation(line: 1755, column: 26, scope: !3931, atomGroup: 3, atomRank: 2)
!3973 = !DILocation(line: 1759, column: 10, scope: !3931)
!3974 = !DILocation(line: 1759, column: 20, scope: !3931)
!3975 = !DILocation(line: 1759, column: 20, scope: !3931, atomGroup: 4, atomRank: 1)
!3976 = !DILocation(line: 1760, column: 17, scope: !3931, atomGroup: 5, atomRank: 2)
!3977 = !DILocation(line: 1760, column: 10, scope: !3931)
!3978 = !DILocation(line: 1760, column: 15, scope: !3931, atomGroup: 5, atomRank: 1)
!3979 = !DILocation(line: 1761, column: 21, scope: !3931)
!3980 = !DILocation(line: 1761, column: 21, scope: !3931, atomGroup: 6, atomRank: 2)
!3981 = !DILocation(line: 1761, column: 10, scope: !3931)
!3982 = !DILocation(line: 1761, column: 16, scope: !3931, atomGroup: 6, atomRank: 1)
!3983 = !DILocation(line: 1762, column: 10, scope: !3931)
!3984 = !DILocation(line: 1762, column: 16, scope: !3931)
!3985 = !DILocation(line: 1762, column: 16, scope: !3931, atomGroup: 7, atomRank: 2)
!3986 = !DILocation(line: 1762, column: 16, scope: !3931, atomGroup: 7, atomRank: 1)
!3987 = !DILocation(line: 1763, column: 9, scope: !3931, atomGroup: 8, atomRank: 3)
!3988 = !DILocation(line: 1764, column: 9, scope: !3931, atomGroup: 9, atomRank: 3)
!3989 = !DILocation(line: 1765, column: 31, scope: !3931)
!3990 = !DILocation(line: 1765, column: 22, scope: !3931)
!3991 = !DILocation(line: 1765, column: 5, scope: !3931)
!3992 = !DILocation(line: 1766, column: 31, scope: !3931)
!3993 = !DILocation(line: 1766, column: 22, scope: !3931)
!3994 = !DILocation(line: 1766, column: 5, scope: !3931)
!3995 = !DILocation(line: 1767, column: 5, scope: !3931)
!3996 = !DILocation(line: 1768, column: 5, scope: !3931)
!3997 = !DILocation(line: 1769, column: 1, scope: !3931, atomGroup: 10, atomRank: 1)
!3998 = distinct !DISubprogram(name: "EftFollow_UpdateLight", scope: !15, file: !15, line: 1772, type: !2849, scopeLine: 1772, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3999, keyInstructions: true)
!3999 = !{!4000, !4001, !4002, !4003, !4004, !4007, !4008, !4009, !4010}
!4000 = !DILocalVariable(name: "task", arg: 1, scope: !3998, file: !15, line: 1772, type: !2851)
!4001 = !DILocalVariable(name: "pos", scope: !3998, file: !15, line: 1773, type: !4)
!4002 = !DILocalVariable(name: "w", scope: !3998, file: !15, line: 1774, type: !3935)
!4003 = !DILocalVariable(name: "owner", scope: !3998, file: !15, line: 1775, type: !154)
!4004 = !DILocalVariable(name: "bits", scope: !4005, file: !15, line: 1778, type: !2352)
!4005 = distinct !DILexicalBlock(scope: !4006, file: !15, line: 1777, column: 40)
!4006 = distinct !DILexicalBlock(scope: !3998, file: !15, line: 1777, column: 9)
!4007 = !DILocalVariable(name: "off", scope: !4005, file: !15, line: 1779, type: !37)
!4008 = !DILocalVariable(name: "a0", scope: !4005, file: !15, line: 1780, type: !37)
!4009 = !DILocalVariable(name: "a1", scope: !4005, file: !15, line: 1781, type: !37)
!4010 = !DILocalVariable(name: "a2", scope: !4005, file: !15, line: 1782, type: !37)
!4011 = distinct !DIAssignID()
!4012 = !DILocation(line: 0, scope: !3998)
!4013 = distinct !DIAssignID()
!4014 = !DILocation(line: 0, scope: !4005)
!4015 = !DILocation(line: 1773, column: 5, scope: !3998)
!4016 = !DILocation(line: 1774, column: 46, scope: !3998)
!4017 = !DILocation(line: 1774, column: 46, scope: !3998, atomGroup: 1, atomRank: 2)
!4018 = !DILocation(line: 1775, column: 42, scope: !3998)
!4019 = !DILocation(line: 1775, column: 42, scope: !3998, atomGroup: 2, atomRank: 2)
!4020 = !DILocation(line: 1777, column: 16, scope: !4006)
!4021 = !DILocation(line: 1777, column: 23, scope: !4006)
!4022 = !DILocation(line: 1777, column: 34, scope: !4006, atomGroup: 3, atomRank: 2)
!4023 = !DILocation(line: 1777, column: 34, scope: !4006, atomGroup: 3, atomRank: 1)
!4024 = distinct !DIAssignID()
!4025 = !DILocation(line: 1779, column: 38, scope: !4005)
!4026 = !DILocation(line: 1779, column: 19, scope: !4005)
!4027 = !DILocation(line: 1779, column: 19, scope: !4005, atomGroup: 5, atomRank: 2)
!4028 = !DILocation(line: 1784, column: 37, scope: !4029)
!4029 = distinct !DILexicalBlock(scope: !4005, file: !15, line: 1784, column: 13)
!4030 = !DILocation(line: 1784, column: 44, scope: !4029)
!4031 = !DILocation(line: 1784, column: 13, scope: !4029)
!4032 = !DILocation(line: 1784, column: 13, scope: !4029, atomGroup: 6, atomRank: 2)
!4033 = !DILocation(line: 1784, column: 13, scope: !4029, atomGroup: 6, atomRank: 1)
!4034 = !DILocation(line: 1785, column: 22, scope: !4035)
!4035 = distinct !DILexicalBlock(scope: !4029, file: !15, line: 1784, column: 77)
!4036 = !DILocation(line: 1785, column: 22, scope: !4035, atomGroup: 7, atomRank: 2)
!4037 = !DILocation(line: 1785, column: 22, scope: !4035, atomGroup: 7, atomRank: 1)
!4038 = !DILocation(line: 1786, column: 42, scope: !4035)
!4039 = !DILocation(line: 1786, column: 13, scope: !4035)
!4040 = !DILocation(line: 1787, column: 31, scope: !4035)
!4041 = !DILocation(line: 1787, column: 27, scope: !4035)
!4042 = !DILocation(line: 1787, column: 49, scope: !4035)
!4043 = !DILocation(line: 1787, column: 13, scope: !4035)
!4044 = !DILocation(line: 1788, column: 9, scope: !4035)
!4045 = !DILocation(line: 1789, column: 37, scope: !4046)
!4046 = distinct !DILexicalBlock(scope: !4005, file: !15, line: 1789, column: 13)
!4047 = !DILocation(line: 1789, column: 13, scope: !4046)
!4048 = !DILocation(line: 1789, column: 13, scope: !4046, atomGroup: 8, atomRank: 2)
!4049 = !DILocation(line: 1793, column: 16, scope: !4050)
!4050 = distinct !DILexicalBlock(scope: !4005, file: !15, line: 1793, column: 13)
!4051 = !DILocation(line: 1789, column: 13, scope: !4046, atomGroup: 8, atomRank: 1)
!4052 = !DILocation(line: 1790, column: 16, scope: !4053)
!4053 = distinct !DILexicalBlock(scope: !4046, file: !15, line: 1789, column: 50)
!4054 = !DILocation(line: 1790, column: 22, scope: !4053, atomGroup: 9, atomRank: 1)
!4055 = !DILocation(line: 1791, column: 22, scope: !4053, atomGroup: 10, atomRank: 2)
!4056 = !DILocation(line: 1791, column: 22, scope: !4053, atomGroup: 10, atomRank: 1)
!4057 = !DILocation(line: 1792, column: 9, scope: !4053)
!4058 = !DILocation(line: 1793, column: 22, scope: !4050)
!4059 = !DILocation(line: 1793, column: 22, scope: !4050, atomGroup: 11, atomRank: 2)
!4060 = !DILocation(line: 1793, column: 22, scope: !4050, atomGroup: 11, atomRank: 1)
!4061 = !DILocation(line: 1794, column: 22, scope: !4062, atomGroup: 12, atomRank: 2)
!4062 = distinct !DILexicalBlock(scope: !4050, file: !15, line: 1793, column: 31)
!4063 = !DILocation(line: 1794, column: 22, scope: !4062, atomGroup: 12, atomRank: 1)
!4064 = !DILocation(line: 1795, column: 31, scope: !4065, atomGroup: 13, atomRank: 2)
!4065 = distinct !DILexicalBlock(scope: !4062, file: !15, line: 1795, column: 17)
!4066 = !DILocation(line: 1795, column: 31, scope: !4065, atomGroup: 13, atomRank: 1)
!4067 = !DILocation(line: 1796, column: 26, scope: !4068, atomGroup: 14, atomRank: 1)
!4068 = distinct !DILexicalBlock(scope: !4065, file: !15, line: 1795, column: 43)
!4069 = !DILocation(line: 1797, column: 13, scope: !4068)
!4070 = !DILocation(line: 1799, column: 17, scope: !4005)
!4071 = !DILocation(line: 1799, column: 23, scope: !4005, atomGroup: 15, atomRank: 3)
!4072 = !DILocation(line: 1799, column: 14, scope: !4005, atomGroup: 15, atomRank: 2)
!4073 = !DILocation(line: 1800, column: 23, scope: !4005, atomGroup: 16, atomRank: 3)
!4074 = !DILocation(line: 1800, column: 14, scope: !4005, atomGroup: 16, atomRank: 2)
!4075 = !DILocation(line: 1801, column: 23, scope: !4005, atomGroup: 17, atomRank: 3)
!4076 = !DILocation(line: 1801, column: 14, scope: !4005, atomGroup: 17, atomRank: 2)
!4077 = !DILocation(line: 1802, column: 55, scope: !4005)
!4078 = !DILocation(line: 1802, column: 9, scope: !4005)
!4079 = !DILocation(line: 1803, column: 55, scope: !4005)
!4080 = !DILocation(line: 1803, column: 9, scope: !4005)
!4081 = !DILocation(line: 1804, column: 55, scope: !4005)
!4082 = !DILocation(line: 1804, column: 9, scope: !4005)
!4083 = !DILocation(line: 1805, column: 9, scope: !4005)
!4084 = !DILocation(line: 1806, column: 34, scope: !4005)
!4085 = !DILocation(line: 1806, column: 30, scope: !4005)
!4086 = !DILocation(line: 1806, column: 9, scope: !4005)
!4087 = !DILocation(line: 1807, column: 5, scope: !4005)
!4088 = !DILocation(line: 1808, column: 1, scope: !3998)
!4089 = !DILocation(line: 1808, column: 1, scope: !3998, atomGroup: 18, atomRank: 1)
!4090 = !DISubprogram(name: "StgBlur_SetColor0Rgba", scope: !15, file: !15, line: 100, type: !4091, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4091 = !DISubroutineType(types: !4092)
!4092 = !{null, !37, !37, !37, !37, !37}
!4093 = !DISubprogram(name: "StgBlur_SetColor1Rgba", scope: !15, file: !15, line: 101, type: !4091, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4094 = !DISubprogram(name: "StgBlur_SetColor2Rgba", scope: !15, file: !15, line: 102, type: !4091, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4095 = !DISubprogram(name: "StgBlur_SetColor3Rgba", scope: !15, file: !15, line: 103, type: !4091, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4096 = !DISubprogram(name: "StgBlur_SetCenter", scope: !15, file: !15, line: 99, type: !4097, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4097 = !DISubroutineType(types: !4098)
!4098 = !{null, !37, !226, !37}
!4099 = distinct !DISubprogram(name: "EftFollow_Emit", scope: !15, file: !15, line: 1811, type: !3366, scopeLine: 1811, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4100, keyInstructions: true)
!4100 = !{!4101, !4102, !4103, !4104, !4105, !4106, !4107, !4108, !4113}
!4101 = !DILocalVariable(name: "objId", arg: 1, scope: !4099, file: !15, line: 1811, type: !37)
!4102 = !DILocalVariable(name: "task", arg: 2, scope: !4099, file: !15, line: 1811, type: !2851)
!4103 = !DILocalVariable(name: "set", arg: 3, scope: !4099, file: !15, line: 1811, type: !216)
!4104 = !DILocalVariable(name: "reset", arg: 4, scope: !4099, file: !15, line: 1811, type: !37)
!4105 = !DILocalVariable(name: "w", scope: !4099, file: !15, line: 1812, type: !3935)
!4106 = !DILocalVariable(name: "type", scope: !4099, file: !15, line: 1813, type: !37)
!4107 = !DILocalVariable(name: "i", scope: !4099, file: !15, line: 1814, type: !37)
!4108 = !DILocalVariable(name: "gd", scope: !4109, file: !15, line: 1818, type: !116)
!4109 = distinct !DILexicalBlock(scope: !4110, file: !15, line: 1817, column: 43)
!4110 = distinct !DILexicalBlock(scope: !4111, file: !15, line: 1817, column: 13)
!4111 = distinct !DILexicalBlock(scope: !4112, file: !15, line: 1816, column: 39)
!4112 = distinct !DILexicalBlock(scope: !4099, file: !15, line: 1816, column: 5)
!4113 = !DILocalVariable(name: "flags", scope: !4114, file: !15, line: 1825, type: !37)
!4114 = distinct !DILexicalBlock(scope: !4115, file: !15, line: 1824, column: 45)
!4115 = distinct !DILexicalBlock(scope: !4109, file: !15, line: 1824, column: 13)
!4116 = !DILocation(line: 0, scope: !4099)
!4117 = !DILocation(line: 1812, column: 46, scope: !4099)
!4118 = !DILocation(line: 1812, column: 46, scope: !4099, atomGroup: 1, atomRank: 2)
!4119 = !DILocation(line: 1816, column: 5, scope: !4099, atomGroup: 287, atomRank: 1)
!4120 = !DILocation(line: 1817, column: 18, scope: !4110)
!4121 = !DILocation(line: 1817, column: 23, scope: !4110)
!4122 = !DILocation(line: 1817, column: 33, scope: !4110)
!4123 = !DILocation(line: 1817, column: 28, scope: !4110)
!4124 = !DILocation(line: 1817, column: 28, scope: !4110, atomGroup: 5, atomRank: 2)
!4125 = !DILocation(line: 1817, column: 28, scope: !4110, atomGroup: 5, atomRank: 1)
!4126 = !DILocation(line: 1818, column: 51, scope: !4109)
!4127 = !DILocation(line: 1818, column: 66, scope: !4109, atomGroup: 6, atomRank: 2)
!4128 = !DILocation(line: 0, scope: !4109)
!4129 = !DILocation(line: 1821, column: 24, scope: !4130, atomGroup: 7, atomRank: 2)
!4130 = distinct !DILexicalBlock(scope: !4109, file: !15, line: 1821, column: 21)
!4131 = !DILocation(line: 1821, column: 24, scope: !4130, atomGroup: 7, atomRank: 1)
!4132 = !DILocation(line: 1824, column: 33, scope: !4115)
!4133 = !DILocation(line: 1824, column: 27, scope: !4115, atomGroup: 284, atomRank: 1)
!4134 = !DILocation(line: 1824, column: 13, scope: !4109, atomGroup: 285, atomRank: 1)
!4135 = !DILocation(line: 1827, column: 27, scope: !4136, atomGroup: 12, atomRank: 1)
!4136 = distinct !DILexicalBlock(scope: !4114, file: !15, line: 1827, column: 21)
!4137 = !DILocation(line: 1828, column: 88, scope: !4138)
!4138 = distinct !DILexicalBlock(scope: !4136, file: !15, line: 1827, column: 33)
!4139 = !DILocation(line: 1828, column: 94, scope: !4138)
!4140 = !DILocation(line: 1829, column: 52, scope: !4138)
!4141 = !DILocation(line: 1828, column: 29, scope: !4138, atomGroup: 13, atomRank: 2)
!4142 = !DILocation(line: 0, scope: !4114)
!4143 = !DILocation(line: 1830, column: 17, scope: !4138)
!4144 = !DILocation(line: 1831, column: 29, scope: !4145, atomGroup: 14, atomRank: 2)
!4145 = distinct !DILexicalBlock(scope: !4136, file: !15, line: 1830, column: 24)
!4146 = !DILocation(line: 0, scope: !4136)
!4147 = !DILocation(line: 1833, column: 24, scope: !4148)
!4148 = distinct !DILexicalBlock(scope: !4114, file: !15, line: 1833, column: 21)
!4149 = !DILocation(line: 1833, column: 30, scope: !4148)
!4150 = !DILocation(line: 1833, column: 30, scope: !4148, atomGroup: 15, atomRank: 2)
!4151 = !DILocation(line: 1833, column: 30, scope: !4148, atomGroup: 15, atomRank: 1)
!4152 = !DILocation(line: 1836, column: 21, scope: !4153, atomGroup: 17, atomRank: 2)
!4153 = distinct !DILexicalBlock(scope: !4114, file: !15, line: 1836, column: 21)
!4154 = !DILocation(line: 1836, column: 21, scope: !4153, atomGroup: 17, atomRank: 1)
!4155 = !DILocation(line: 1837, column: 107, scope: !4156)
!4156 = distinct !DILexicalBlock(scope: !4153, file: !15, line: 1836, column: 28)
!4157 = !DILocation(line: 0, scope: !1194, inlinedAt: !4158)
!4158 = distinct !DILocation(line: 1837, column: 21, scope: !4156)
!4159 = !DILocation(line: 581, column: 53, scope: !1194, inlinedAt: !4158)
!4160 = !DILocation(line: 581, column: 60, scope: !1194, inlinedAt: !4158)
!4161 = !DILocation(line: 581, column: 79, scope: !1194, inlinedAt: !4158)
!4162 = !DILocation(line: 581, column: 86, scope: !1194, inlinedAt: !4158)
!4163 = !DILocation(line: 581, column: 67, scope: !1194, inlinedAt: !4158)
!4164 = !DILocation(line: 581, column: 5, scope: !1194, inlinedAt: !4158)
!4165 = !DILocation(line: 1838, column: 17, scope: !4156)
!4166 = !DILocation(line: 1824, column: 41, scope: !4115, atomGroup: 18, atomRank: 2)
!4167 = !DILocation(line: 1824, column: 29, scope: !4115)
!4168 = !DILocation(line: 1824, column: 27, scope: !4115, atomGroup: 10, atomRank: 1)
!4169 = !DILocation(line: 1824, column: 13, scope: !4109, atomGroup: 11, atomRank: 1)
!4170 = distinct !{!4170, !4171, !4172}
!4171 = !DILocation(line: 1824, column: 13, scope: !4109)
!4172 = !DILocation(line: 1839, column: 13, scope: !4109)
!4173 = !DILocation(line: 1816, column: 35, scope: !4112, atomGroup: 20, atomRank: 2)
!4174 = !DILocation(line: 1816, column: 25, scope: !4112, atomGroup: 3, atomRank: 1)
!4175 = !DILocation(line: 1816, column: 5, scope: !4099, atomGroup: 4, atomRank: 1)
!4176 = distinct !{!4176, !4177, !4178}
!4177 = !DILocation(line: 1816, column: 5, scope: !4099)
!4178 = !DILocation(line: 1841, column: 5, scope: !4099)
!4179 = !DILocation(line: 1842, column: 1, scope: !4099, atomGroup: 22, atomRank: 1)
!4180 = distinct !DISubprogram(name: "EftFollow_Init", scope: !15, file: !15, line: 1845, type: !3455, scopeLine: 1845, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4181, keyInstructions: true)
!4181 = !{!4182, !4183, !4184, !4185, !4186, !4187}
!4182 = !DILocalVariable(name: "task", arg: 1, scope: !4180, file: !15, line: 1845, type: !2851)
!4183 = !DILocalVariable(name: "owner", arg: 2, scope: !4180, file: !15, line: 1845, type: !2308)
!4184 = !DILocalVariable(name: "group", scope: !4180, file: !15, line: 1846, type: !3461)
!4185 = !DILocalVariable(name: "w", scope: !4180, file: !15, line: 1847, type: !3935)
!4186 = !DILocalVariable(name: "set", scope: !4180, file: !15, line: 1848, type: !2888)
!4187 = !DILocalVariable(name: "p", scope: !4180, file: !15, line: 1849, type: !167)
!4188 = !DILocation(line: 0, scope: !4180)
!4189 = !DILocation(line: 1846, column: 38, scope: !4180, atomGroup: 1, atomRank: 3)
!4190 = !DILocation(line: 1846, column: 38, scope: !4180, atomGroup: 1, atomRank: 2)
!4191 = !DILocation(line: 1847, column: 46, scope: !4180)
!4192 = !DILocation(line: 1847, column: 46, scope: !4180, atomGroup: 2, atomRank: 2)
!4193 = !DILocation(line: 1848, column: 78, scope: !4180)
!4194 = !DILocation(line: 1848, column: 85, scope: !4180, atomGroup: 3, atomRank: 2)
!4195 = !DILocation(line: 1851, column: 12, scope: !4180)
!4196 = !DILocation(line: 1851, column: 5, scope: !4180)
!4197 = !DILocation(line: 1852, column: 16, scope: !4180, atomGroup: 4, atomRank: 2)
!4198 = !DILocation(line: 1852, column: 8, scope: !4180)
!4199 = !DILocation(line: 1852, column: 14, scope: !4180, atomGroup: 4, atomRank: 1)
!4200 = !DILocation(line: 1853, column: 16, scope: !4180)
!4201 = !DILocation(line: 1853, column: 16, scope: !4180, atomGroup: 5, atomRank: 2)
!4202 = !DILocation(line: 1854, column: 8, scope: !4180)
!4203 = !DILocation(line: 1854, column: 13, scope: !4180, atomGroup: 6, atomRank: 1)
!4204 = !DILocation(line: 1855, column: 18, scope: !4180)
!4205 = !DILocation(line: 1855, column: 18, scope: !4180, atomGroup: 7, atomRank: 2)
!4206 = !DILocation(line: 1855, column: 8, scope: !4180)
!4207 = !DILocation(line: 1855, column: 13, scope: !4180, atomGroup: 7, atomRank: 1)
!4208 = !DILocation(line: 1856, column: 8, scope: !4180)
!4209 = !DILocation(line: 1856, column: 14, scope: !4180, atomGroup: 8, atomRank: 1)
!4210 = !DILocation(line: 1857, column: 8, scope: !4180)
!4211 = !DILocation(line: 1857, column: 14, scope: !4180, atomGroup: 9, atomRank: 1)
!4212 = !DILocation(line: 1858, column: 8, scope: !4180)
!4213 = !DILocation(line: 1858, column: 12, scope: !4180, atomGroup: 10, atomRank: 1)
!4214 = !DILocation(line: 1859, column: 23, scope: !4180)
!4215 = !DILocation(line: 1859, column: 32, scope: !4180)
!4216 = !DILocation(line: 1859, column: 28, scope: !4180)
!4217 = !DILocation(line: 1859, column: 5, scope: !4180)
!4218 = !DILocation(line: 1860, column: 30, scope: !4219)
!4219 = distinct !DILexicalBlock(scope: !4180, file: !15, line: 1860, column: 9)
!4220 = !DILocation(line: 1860, column: 27, scope: !4219)
!4221 = !DILocation(line: 0, scope: !2763, inlinedAt: !4222)
!4222 = distinct !DILocation(line: 1860, column: 9, scope: !4219)
!4223 = !DILocation(line: 1324, column: 14, scope: !2770, inlinedAt: !4222)
!4224 = !DILocation(line: 1324, column: 19, scope: !2770, inlinedAt: !4222)
!4225 = !DILocation(line: 1860, column: 9, scope: !4219, atomGroup: 11, atomRank: 2)
!4226 = !DILocation(line: 1860, column: 9, scope: !4219, atomGroup: 11, atomRank: 1)
!4227 = !DILocation(line: 0, scope: !2841, inlinedAt: !4228)
!4228 = distinct !DILocation(line: 1861, column: 19, scope: !4229)
!4229 = distinct !DILexicalBlock(scope: !4219, file: !15, line: 1860, column: 36)
!4230 = !DILocation(line: 1366, column: 19, scope: !2841, inlinedAt: !4228)
!4231 = !DILocation(line: 1366, column: 19, scope: !2841, inlinedAt: !4228, atomGroup: 1, atomRank: 2)
!4232 = !DILocation(line: 1861, column: 17, scope: !4229, atomGroup: 12, atomRank: 1)
!4233 = !DILocation(line: 1862, column: 18, scope: !4229)
!4234 = !DILocation(line: 1862, column: 18, scope: !4229, atomGroup: 13, atomRank: 2)
!4235 = !DILocation(line: 1862, column: 18, scope: !4229, atomGroup: 13, atomRank: 1)
!4236 = !DILocation(line: 1863, column: 5, scope: !4229)
!4237 = !DILocation(line: 1864, column: 15, scope: !4180, atomGroup: 14, atomRank: 3)
!4238 = !DILocation(line: 1864, column: 15, scope: !4180, atomGroup: 14, atomRank: 2)
!4239 = !DILocation(line: 1864, column: 8, scope: !4180)
!4240 = !DILocation(line: 1864, column: 13, scope: !4180, atomGroup: 14, atomRank: 1)
!4241 = !DILocation(line: 1865, column: 40, scope: !4180)
!4242 = !DILocation(line: 1865, column: 46, scope: !4180, atomGroup: 15, atomRank: 2)
!4243 = !DILocation(line: 1865, column: 32, scope: !4180, atomGroup: 15, atomRank: 1)
!4244 = !DILocation(line: 1865, column: 86, scope: !4180)
!4245 = !DILocation(line: 1865, column: 88, scope: !4180, atomGroup: 16, atomRank: 2)
!4246 = !DILocation(line: 1865, column: 61, scope: !4180, atomGroup: 16, atomRank: 1)
!4247 = !DILocation(line: 1865, column: 124, scope: !4180)
!4248 = !DILocation(line: 1865, column: 61, scope: !4180)
!4249 = !DILocation(line: 1865, column: 32, scope: !4180)
!4250 = !DILocation(line: 1865, column: 5, scope: !4180)
!4251 = !DILocation(line: 1866, column: 1, scope: !4180, atomGroup: 17, atomRank: 1)
!4252 = distinct !DISubprogram(name: "EftFollow_Term", scope: !15, file: !15, line: 1869, type: !2849, scopeLine: 1869, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4253, keyInstructions: true)
!4253 = !{!4254, !4255, !4256}
!4254 = !DILocalVariable(name: "task", arg: 1, scope: !4252, file: !15, line: 1869, type: !2851)
!4255 = !DILocalVariable(name: "w", scope: !4252, file: !15, line: 1870, type: !3935)
!4256 = !DILocalVariable(name: "owner", scope: !4252, file: !15, line: 1871, type: !154)
!4257 = !DILocation(line: 0, scope: !4252)
!4258 = !DILocation(line: 1870, column: 46, scope: !4252)
!4259 = !DILocation(line: 1870, column: 46, scope: !4252, atomGroup: 1, atomRank: 2)
!4260 = !DILocation(line: 1871, column: 42, scope: !4252)
!4261 = !DILocation(line: 1871, column: 42, scope: !4252, atomGroup: 2, atomRank: 2)
!4262 = !DILocation(line: 1873, column: 26, scope: !4252)
!4263 = !DILocation(line: 1873, column: 23, scope: !4252)
!4264 = !DILocation(line: 1873, column: 35, scope: !4252)
!4265 = !DILocation(line: 1873, column: 31, scope: !4252)
!4266 = !DILocation(line: 1873, column: 5, scope: !4252)
!4267 = !DILocation(line: 1874, column: 34, scope: !4252)
!4268 = !DILocation(line: 1874, column: 5, scope: !4252)
!4269 = !DILocation(line: 1875, column: 1, scope: !4252, atomGroup: 3, atomRank: 1)
!4270 = distinct !DISubprogram(name: "EftFollow_Update", scope: !15, file: !15, line: 1879, type: !2849, scopeLine: 1879, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4271, keyInstructions: true)
!4271 = !{!4272, !4273, !4274, !4275, !4276, !4277}
!4272 = !DILocalVariable(name: "task", arg: 1, scope: !4270, file: !15, line: 1879, type: !2851)
!4273 = !DILocalVariable(name: "pos", scope: !4270, file: !15, line: 1880, type: !4)
!4274 = !DILocalVariable(name: "w", scope: !4270, file: !15, line: 1881, type: !3935)
!4275 = !DILocalVariable(name: "owner", scope: !4270, file: !15, line: 1882, type: !154)
!4276 = !DILocalVariable(name: "next", scope: !4270, file: !15, line: 1883, type: !37)
!4277 = !DILocalVariable(name: "flags", scope: !4270, file: !15, line: 1884, type: !37)
!4278 = distinct !DIAssignID()
!4279 = !DILocation(line: 0, scope: !4270)
!4280 = !DILocation(line: 1880, column: 5, scope: !4270)
!4281 = !DILocation(line: 1881, column: 46, scope: !4270)
!4282 = !DILocation(line: 1881, column: 46, scope: !4270, atomGroup: 1, atomRank: 2)
!4283 = !DILocation(line: 1882, column: 42, scope: !4270)
!4284 = !DILocation(line: 1882, column: 42, scope: !4270, atomGroup: 2, atomRank: 2)
!4285 = !DILocation(line: 1886, column: 39, scope: !4286)
!4286 = distinct !DILexicalBlock(scope: !4270, file: !15, line: 1886, column: 9)
!4287 = !DILocation(line: 1886, column: 9, scope: !4286)
!4288 = !DILocation(line: 1886, column: 9, scope: !4286, atomGroup: 4, atomRank: 2)
!4289 = !DILocation(line: 1886, column: 9, scope: !4286, atomGroup: 4, atomRank: 1)
!4290 = !DILocation(line: 1889, column: 28, scope: !4270)
!4291 = !DILocation(line: 1889, column: 39, scope: !4270)
!4292 = !DILocation(line: 1889, column: 35, scope: !4270)
!4293 = !DILocation(line: 1889, column: 5, scope: !4270)
!4294 = !DILocation(line: 1890, column: 14, scope: !4295)
!4295 = distinct !DILexicalBlock(scope: !4270, file: !15, line: 1890, column: 9)
!4296 = !DILocation(line: 1890, column: 20, scope: !4295)
!4297 = !DILocation(line: 1890, column: 20, scope: !4295, atomGroup: 6, atomRank: 2)
!4298 = !DILocation(line: 1890, column: 9, scope: !4295, atomGroup: 6, atomRank: 1)
!4299 = !DILocation(line: 1891, column: 37, scope: !4300)
!4300 = distinct !DILexicalBlock(scope: !4301, file: !15, line: 1891, column: 13)
!4301 = distinct !DILexicalBlock(scope: !4295, file: !15, line: 1890, column: 30)
!4302 = !DILocation(line: 1891, column: 13, scope: !4300)
!4303 = !DILocation(line: 1891, column: 13, scope: !4300, atomGroup: 7, atomRank: 2)
!4304 = !DILocation(line: 1891, column: 47, scope: !4300, atomGroup: 7, atomRank: 1)
!4305 = !DILocation(line: 1891, column: 74, scope: !4300)
!4306 = !DILocation(line: 1891, column: 50, scope: !4300)
!4307 = !DILocation(line: 1891, column: 50, scope: !4300, atomGroup: 8, atomRank: 2)
!4308 = !DILocation(line: 1891, column: 47, scope: !4300, atomGroup: 8, atomRank: 1)
!4309 = !DILocation(line: 1896, column: 12, scope: !4310)
!4310 = distinct !DILexicalBlock(scope: !4270, file: !15, line: 1896, column: 9)
!4311 = !DILocation(line: 1892, column: 19, scope: !4312)
!4312 = distinct !DILexicalBlock(scope: !4300, file: !15, line: 1891, column: 85)
!4313 = !DILocation(line: 1892, column: 24, scope: !4312, atomGroup: 9, atomRank: 1)
!4314 = !DILocation(line: 1893, column: 22, scope: !4312)
!4315 = !DILocation(line: 1893, column: 22, scope: !4312, atomGroup: 10, atomRank: 2)
!4316 = !DILocation(line: 1893, column: 22, scope: !4312, atomGroup: 10, atomRank: 1)
!4317 = !DILocation(line: 1894, column: 9, scope: !4312)
!4318 = !DILocation(line: 1896, column: 18, scope: !4310)
!4319 = !DILocation(line: 1896, column: 18, scope: !4310, atomGroup: 11, atomRank: 2)
!4320 = !DILocation(line: 1896, column: 18, scope: !4310, atomGroup: 11, atomRank: 1)
!4321 = !DILocation(line: 1897, column: 23, scope: !4322)
!4322 = distinct !DILexicalBlock(scope: !4310, file: !15, line: 1896, column: 27)
!4323 = !DILocation(line: 1897, column: 23, scope: !4322, atomGroup: 12, atomRank: 3)
!4324 = !DILocation(line: 1897, column: 9, scope: !4322, atomGroup: 12, atomRank: 1)
!4325 = !DILocation(line: 1899, column: 41, scope: !4326)
!4326 = distinct !DILexicalBlock(scope: !4327, file: !15, line: 1899, column: 17)
!4327 = distinct !DILexicalBlock(scope: !4322, file: !15, line: 1897, column: 29)
!4328 = !DILocation(line: 1899, column: 17, scope: !4326)
!4329 = !DILocation(line: 1899, column: 17, scope: !4326, atomGroup: 13, atomRank: 2)
!4330 = !DILocation(line: 1899, column: 17, scope: !4326, atomGroup: 13, atomRank: 1)
!4331 = !DILocation(line: 1900, column: 26, scope: !4332)
!4332 = distinct !DILexicalBlock(scope: !4326, file: !15, line: 1899, column: 52)
!4333 = !DILocation(line: 1900, column: 26, scope: !4332, atomGroup: 14, atomRank: 2)
!4334 = !DILocation(line: 1900, column: 26, scope: !4332, atomGroup: 14, atomRank: 1)
!4335 = !DILocation(line: 1901, column: 46, scope: !4332)
!4336 = !DILocation(line: 1901, column: 60, scope: !4332)
!4337 = !DILocation(line: 1901, column: 56, scope: !4332)
!4338 = !DILocation(line: 1901, column: 17, scope: !4332)
!4339 = !DILocation(line: 1902, column: 36, scope: !4332)
!4340 = !DILocation(line: 1902, column: 27, scope: !4332)
!4341 = !DILocation(line: 1902, column: 17, scope: !4332)
!4342 = !DILocation(line: 1903, column: 46, scope: !4332)
!4343 = !DILocation(line: 1903, column: 68, scope: !4332)
!4344 = !DILocation(line: 1903, column: 59, scope: !4332)
!4345 = !DILocation(line: 1903, column: 17, scope: !4332)
!4346 = !DILocation(line: 1904, column: 28, scope: !4332, atomGroup: 15, atomRank: 1)
!4347 = !DILocation(line: 1905, column: 13, scope: !4332)
!4348 = !DILocation(line: 1910, column: 13, scope: !4327, atomGroup: 18, atomRank: 1)
!4349 = !DILocation(line: 1912, column: 41, scope: !4350)
!4350 = distinct !DILexicalBlock(scope: !4327, file: !15, line: 1912, column: 17)
!4351 = !DILocation(line: 1912, column: 17, scope: !4350)
!4352 = !DILocation(line: 1912, column: 17, scope: !4350, atomGroup: 19, atomRank: 2)
!4353 = !DILocation(line: 1912, column: 17, scope: !4350, atomGroup: 19, atomRank: 1)
!4354 = !DILocation(line: 1913, column: 26, scope: !4355)
!4355 = distinct !DILexicalBlock(scope: !4350, file: !15, line: 1912, column: 52)
!4356 = !DILocation(line: 1913, column: 26, scope: !4355, atomGroup: 20, atomRank: 2)
!4357 = !DILocation(line: 1913, column: 26, scope: !4355, atomGroup: 20, atomRank: 1)
!4358 = !DILocation(line: 1914, column: 28, scope: !4355, atomGroup: 21, atomRank: 1)
!4359 = !DILocation(line: 1915, column: 13, scope: !4355)
!4360 = !DILocation(line: 1919, column: 33, scope: !4361)
!4361 = distinct !DILexicalBlock(scope: !4270, file: !15, line: 1919, column: 9)
!4362 = !DILocation(line: 1919, column: 9, scope: !4361)
!4363 = !DILocation(line: 1919, column: 9, scope: !4361, atomGroup: 23, atomRank: 2)
!4364 = !DILocation(line: 1919, column: 9, scope: !4361, atomGroup: 23, atomRank: 1)
!4365 = !DILocation(line: 1920, column: 18, scope: !4366)
!4366 = distinct !DILexicalBlock(scope: !4367, file: !15, line: 1920, column: 13)
!4367 = distinct !DILexicalBlock(scope: !4361, file: !15, line: 1919, column: 48)
!4368 = !DILocation(line: 1920, column: 13, scope: !4366, atomGroup: 24, atomRank: 1)
!4369 = !DILocation(line: 1923, column: 18, scope: !4367, atomGroup: 26, atomRank: 2)
!4370 = !DILocation(line: 1923, column: 18, scope: !4367, atomGroup: 26, atomRank: 1)
!4371 = !DILocation(line: 1924, column: 5, scope: !4367)
!4372 = !DILocation(line: 1925, column: 34, scope: !4270)
!4373 = !DILocation(line: 1925, column: 51, scope: !4270)
!4374 = !DILocation(line: 1925, column: 47, scope: !4270)
!4375 = !DILocation(line: 1925, column: 5, scope: !4270)
!4376 = !DILocation(line: 1926, column: 34, scope: !4270)
!4377 = !DILocation(line: 1926, column: 5, scope: !4270)
!4378 = !DILocation(line: 1927, column: 5, scope: !4270)
!4379 = !DILocation(line: 1928, column: 12, scope: !4270)
!4380 = !DILocation(line: 1928, column: 14, scope: !4270, atomGroup: 27, atomRank: 1)
!4381 = !DILocation(line: 1929, column: 5, scope: !4270)
!4382 = !DILocation(line: 1930, column: 24, scope: !4270)
!4383 = !DILocation(line: 1930, column: 15, scope: !4270)
!4384 = !DILocation(line: 1930, column: 39, scope: !4270)
!4385 = !DILocation(line: 1930, column: 30, scope: !4270)
!4386 = !DILocation(line: 1930, column: 5, scope: !4270)
!4387 = !DILocation(line: 1931, column: 34, scope: !4270)
!4388 = !DILocation(line: 1931, column: 5, scope: !4270)
!4389 = !DILocation(line: 1932, column: 27, scope: !4270)
!4390 = !DILocation(line: 1932, column: 43, scope: !4270)
!4391 = !DILocation(line: 1932, column: 40, scope: !4270)
!4392 = !DILocation(line: 1932, column: 5, scope: !4270)
!4393 = !DILocation(line: 1933, column: 16, scope: !4394)
!4394 = distinct !DILexicalBlock(scope: !4270, file: !15, line: 1933, column: 9)
!4395 = !DILocation(line: 1933, column: 23, scope: !4394)
!4396 = !DILocation(line: 1933, column: 29, scope: !4394)
!4397 = !DILocation(line: 1933, column: 29, scope: !4394, atomGroup: 28, atomRank: 2)
!4398 = !DILocation(line: 1933, column: 29, scope: !4394, atomGroup: 28, atomRank: 1)
!4399 = !DILocation(line: 1934, column: 9, scope: !4400)
!4400 = distinct !DILexicalBlock(scope: !4394, file: !15, line: 1933, column: 38)
!4401 = !DILocation(line: 1935, column: 5, scope: !4400)
!4402 = !DILocation(line: 1936, column: 9, scope: !4403, atomGroup: 29, atomRank: 1)
!4403 = distinct !DILexicalBlock(scope: !4270, file: !15, line: 1936, column: 9)
!4404 = !DILocation(line: 1937, column: 15, scope: !4405)
!4405 = distinct !DILexicalBlock(scope: !4403, file: !15, line: 1936, column: 15)
!4406 = !DILocation(line: 1937, column: 19, scope: !4405)
!4407 = !DILocation(line: 1937, column: 19, scope: !4405, atomGroup: 30, atomRank: 2)
!4408 = !DILocation(line: 1937, column: 19, scope: !4405, atomGroup: 30, atomRank: 1)
!4409 = !DILocation(line: 1938, column: 5, scope: !4405)
!4410 = !DILocation(line: 1939, column: 16, scope: !4270, atomGroup: 31, atomRank: 2)
!4411 = !DILocation(line: 1940, column: 15, scope: !4412)
!4412 = distinct !DILexicalBlock(scope: !4270, file: !15, line: 1940, column: 9)
!4413 = !DILocation(line: 1940, column: 15, scope: !4412, atomGroup: 32, atomRank: 2)
!4414 = !DILocation(line: 1940, column: 15, scope: !4412, atomGroup: 32, atomRank: 1)
!4415 = !DILocation(line: 1943, column: 15, scope: !4416)
!4416 = distinct !DILexicalBlock(scope: !4270, file: !15, line: 1943, column: 9)
!4417 = !DILocation(line: 1943, column: 15, scope: !4416, atomGroup: 34, atomRank: 2)
!4418 = !DILocation(line: 1943, column: 15, scope: !4416, atomGroup: 34, atomRank: 1)
!4419 = !DILocation(line: 1941, column: 12, scope: !4420)
!4420 = distinct !DILexicalBlock(scope: !4412, file: !15, line: 1940, column: 24)
!4421 = !DILocation(line: 1941, column: 17, scope: !4420)
!4422 = !DILocation(line: 1941, column: 17, scope: !4420, atomGroup: 33, atomRank: 2)
!4423 = !DILocation(line: 1941, column: 17, scope: !4420, atomGroup: 33, atomRank: 1)
!4424 = !DILocation(line: 1943, column: 15, scope: !4416, atomGroup: 288, atomRank: 2)
!4425 = !DILocation(line: 1943, column: 15, scope: !4416, atomGroup: 288, atomRank: 1)
!4426 = !DILocation(line: 1944, column: 9, scope: !4427)
!4427 = distinct !DILexicalBlock(scope: !4416, file: !15, line: 1943, column: 24)
!4428 = !DILocation(line: 1945, column: 9, scope: !4427, atomGroup: 35, atomRank: 1)
!4429 = !DILocation(line: 1948, column: 21, scope: !4430)
!4430 = distinct !DILexicalBlock(scope: !4431, file: !15, line: 1948, column: 13)
!4431 = distinct !DILexicalBlock(scope: !4432, file: !15, line: 1947, column: 24)
!4432 = distinct !DILexicalBlock(scope: !4270, file: !15, line: 1947, column: 9)
!4433 = !DILocation(line: 1948, column: 21, scope: !4430, atomGroup: 37, atomRank: 2)
!4434 = !DILocation(line: 1948, column: 13, scope: !4430, atomGroup: 37, atomRank: 1)
!4435 = !DILocation(line: 1949, column: 33, scope: !4436)
!4436 = distinct !DILexicalBlock(scope: !4437, file: !15, line: 1949, column: 17)
!4437 = distinct !DILexicalBlock(scope: !4430, file: !15, line: 1948, column: 31)
!4438 = !DILocation(line: 1949, column: 27, scope: !4436, atomGroup: 38, atomRank: 2)
!4439 = !DILocation(line: 1949, column: 17, scope: !4436, atomGroup: 38, atomRank: 1)
!4440 = !DILocation(line: 1953, column: 26, scope: !4431, atomGroup: 40, atomRank: 2)
!4441 = !DILocation(line: 1953, column: 18, scope: !4431, atomGroup: 40, atomRank: 1)
!4442 = !DILocation(line: 1954, column: 5, scope: !4431)
!4443 = !DILocation(line: 1954, column: 22, scope: !4444)
!4444 = distinct !DILexicalBlock(scope: !4432, file: !15, line: 1954, column: 16)
!4445 = !DILocation(line: 1954, column: 22, scope: !4444, atomGroup: 41, atomRank: 2)
!4446 = !DILocation(line: 1954, column: 22, scope: !4444, atomGroup: 41, atomRank: 1)
!4447 = !DILocation(line: 1955, column: 37, scope: !4448)
!4448 = distinct !DILexicalBlock(scope: !4444, file: !15, line: 1954, column: 31)
!4449 = !DILocation(line: 1955, column: 34, scope: !4448)
!4450 = !DILocation(line: 1955, column: 46, scope: !4448)
!4451 = !DILocation(line: 1955, column: 42, scope: !4448)
!4452 = !DILocation(line: 1955, column: 9, scope: !4448)
!4453 = !DILocation(line: 0, scope: !3931, inlinedAt: !4454)
!4454 = distinct !DILocation(line: 1956, column: 9, scope: !4448)
!4455 = !DILocation(line: 1753, column: 46, scope: !3931, inlinedAt: !4454, atomGroup: 1, atomRank: 2)
!4456 = !DILocation(line: 1754, column: 39, scope: !3931, inlinedAt: !4454, atomGroup: 2, atomRank: 3)
!4457 = !DILocation(line: 1754, column: 39, scope: !3931, inlinedAt: !4454, atomGroup: 2, atomRank: 2)
!4458 = !DILocation(line: 1755, column: 20, scope: !3931, inlinedAt: !4454)
!4459 = !DILocation(line: 1755, column: 54, scope: !3931, inlinedAt: !4454)
!4460 = !DILocation(line: 1755, column: 50, scope: !3931, inlinedAt: !4454)
!4461 = !DILocation(line: 0, scope: !2754, inlinedAt: !4462)
!4462 = distinct !DILocation(line: 1755, column: 28, scope: !3931, inlinedAt: !4454)
!4463 = !DILocation(line: 1319, column: 19, scope: !2754, inlinedAt: !4462)
!4464 = !DILocation(line: 1319, column: 19, scope: !2754, inlinedAt: !4462, atomGroup: 1, atomRank: 2)
!4465 = !DILocation(line: 1755, column: 26, scope: !3931, inlinedAt: !4454, atomGroup: 3, atomRank: 2)
!4466 = !DILocation(line: 1759, column: 10, scope: !3931, inlinedAt: !4454)
!4467 = !DILocation(line: 1759, column: 20, scope: !3931, inlinedAt: !4454)
!4468 = !DILocation(line: 1759, column: 20, scope: !3931, inlinedAt: !4454, atomGroup: 4, atomRank: 1)
!4469 = !DILocation(line: 1760, column: 17, scope: !3931, inlinedAt: !4454, atomGroup: 5, atomRank: 2)
!4470 = !DILocation(line: 1760, column: 10, scope: !3931, inlinedAt: !4454)
!4471 = !DILocation(line: 1760, column: 15, scope: !3931, inlinedAt: !4454, atomGroup: 5, atomRank: 1)
!4472 = !DILocation(line: 1761, column: 21, scope: !3931, inlinedAt: !4454)
!4473 = !DILocation(line: 1761, column: 21, scope: !3931, inlinedAt: !4454, atomGroup: 6, atomRank: 2)
!4474 = !DILocation(line: 1761, column: 10, scope: !3931, inlinedAt: !4454)
!4475 = !DILocation(line: 1761, column: 16, scope: !3931, inlinedAt: !4454, atomGroup: 6, atomRank: 1)
!4476 = !DILocation(line: 1762, column: 10, scope: !3931, inlinedAt: !4454)
!4477 = !DILocation(line: 1762, column: 16, scope: !3931, inlinedAt: !4454)
!4478 = !DILocation(line: 1762, column: 16, scope: !3931, inlinedAt: !4454, atomGroup: 7, atomRank: 2)
!4479 = !DILocation(line: 1762, column: 16, scope: !3931, inlinedAt: !4454, atomGroup: 7, atomRank: 1)
!4480 = !DILocation(line: 1763, column: 9, scope: !3931, inlinedAt: !4454, atomGroup: 8, atomRank: 3)
!4481 = !DILocation(line: 1764, column: 9, scope: !3931, inlinedAt: !4454, atomGroup: 9, atomRank: 3)
!4482 = !DILocation(line: 1765, column: 31, scope: !3931, inlinedAt: !4454)
!4483 = !DILocation(line: 1765, column: 22, scope: !3931, inlinedAt: !4454)
!4484 = !DILocation(line: 1765, column: 5, scope: !3931, inlinedAt: !4454)
!4485 = !DILocation(line: 1766, column: 31, scope: !3931, inlinedAt: !4454)
!4486 = !DILocation(line: 1766, column: 22, scope: !3931, inlinedAt: !4454)
!4487 = !DILocation(line: 1766, column: 5, scope: !3931, inlinedAt: !4454)
!4488 = !DILocation(line: 1767, column: 5, scope: !3931, inlinedAt: !4454)
!4489 = !DILocation(line: 1768, column: 5, scope: !3931, inlinedAt: !4454)
!4490 = !DILocation(line: 1957, column: 5, scope: !4448)
!4491 = !DILocation(line: 1958, column: 1, scope: !4270)
!4492 = !DILocation(line: 1958, column: 1, scope: !4270, atomGroup: 42, atomRank: 1)
!4493 = distinct !DISubprogram(name: "EftFollow_PostUpdate", scope: !15, file: !15, line: 1962, type: !2849, scopeLine: 1962, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4494, keyInstructions: true)
!4494 = !{!4495, !4496, !4497}
!4495 = !DILocalVariable(name: "task", arg: 1, scope: !4493, file: !15, line: 1962, type: !2851)
!4496 = !DILocalVariable(name: "w", scope: !4493, file: !15, line: 1963, type: !3935)
!4497 = !DILocalVariable(name: "state", scope: !4493, file: !15, line: 1964, type: !4498)
!4498 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1198, size: 32)
!4499 = !DILocation(line: 0, scope: !4493)
!4500 = !DILocation(line: 1963, column: 46, scope: !4493)
!4501 = !DILocation(line: 1963, column: 46, scope: !4493, atomGroup: 1, atomRank: 2)
!4502 = !DILocation(line: 1966, column: 36, scope: !4503)
!4503 = distinct !DILexicalBlock(scope: !4493, file: !15, line: 1966, column: 9)
!4504 = !DILocation(line: 1966, column: 43, scope: !4503)
!4505 = !DILocation(line: 1966, column: 10, scope: !4503)
!4506 = !DILocation(line: 1966, column: 10, scope: !4503, atomGroup: 3, atomRank: 2)
!4507 = !DILocation(line: 1966, column: 9, scope: !4503, atomGroup: 3, atomRank: 1)
!4508 = !DILocation(line: 1964, column: 47, scope: !4493, atomGroup: 2, atomRank: 2)
!4509 = !DILocation(line: 1967, column: 32, scope: !4510)
!4510 = distinct !DILexicalBlock(scope: !4503, file: !15, line: 1966, column: 51)
!4511 = !DILocation(line: 1967, column: 29, scope: !4510)
!4512 = !DILocation(line: 1967, column: 37, scope: !4510)
!4513 = !DILocation(line: 1967, column: 9, scope: !4510)
!4514 = !DILocation(line: 1968, column: 19, scope: !4515)
!4515 = distinct !DILexicalBlock(scope: !4510, file: !15, line: 1968, column: 13)
!4516 = !DILocation(line: 1968, column: 25, scope: !4515)
!4517 = !DILocation(line: 1968, column: 25, scope: !4515, atomGroup: 4, atomRank: 2)
!4518 = !DILocation(line: 1968, column: 25, scope: !4515, atomGroup: 4, atomRank: 1)
!4519 = !DILocation(line: 1969, column: 34, scope: !4520)
!4520 = distinct !DILexicalBlock(scope: !4515, file: !15, line: 1968, column: 30)
!4521 = !DILocation(line: 1969, column: 31, scope: !4520)
!4522 = !DILocation(line: 0, scope: !1843, inlinedAt: !4523)
!4523 = distinct !DILocation(line: 1969, column: 13, scope: !4520)
!4524 = !DILocation(line: 893, column: 44, scope: !1843, inlinedAt: !4523, atomGroup: 1, atomRank: 2)
!4525 = !DILocation(line: 895, column: 5, scope: !1843, inlinedAt: !4523, atomGroup: 157, atomRank: 1)
!4526 = !DILocation(line: 896, column: 18, scope: !1854, inlinedAt: !4523)
!4527 = !DILocation(line: 896, column: 28, scope: !1854, inlinedAt: !4523)
!4528 = !DILocation(line: 896, column: 23, scope: !1854, inlinedAt: !4523)
!4529 = !DILocation(line: 896, column: 23, scope: !1854, inlinedAt: !4523, atomGroup: 5, atomRank: 2)
!4530 = !DILocation(line: 896, column: 23, scope: !1854, inlinedAt: !4523, atomGroup: 5, atomRank: 1)
!4531 = !DILocation(line: 897, column: 50, scope: !1853, inlinedAt: !4523, atomGroup: 6, atomRank: 3)
!4532 = !DILocation(line: 897, column: 49, scope: !1853, inlinedAt: !4523, atomGroup: 6, atomRank: 2)
!4533 = !DILocation(line: 0, scope: !1853, inlinedAt: !4523)
!4534 = !DILocation(line: 898, column: 56, scope: !1853, inlinedAt: !4523, atomGroup: 7, atomRank: 2)
!4535 = !DILocation(line: 901, column: 24, scope: !1878, inlinedAt: !4523, atomGroup: 8, atomRank: 2)
!4536 = !DILocation(line: 901, column: 24, scope: !1878, inlinedAt: !4523, atomGroup: 8, atomRank: 1)
!4537 = !DILocation(line: 904, column: 33, scope: !1860, inlinedAt: !4523)
!4538 = !DILocation(line: 904, column: 27, scope: !1860, inlinedAt: !4523, atomGroup: 154, atomRank: 1)
!4539 = !DILocation(line: 904, column: 13, scope: !1853, inlinedAt: !4523, atomGroup: 155, atomRank: 1)
!4540 = !DILocation(line: 905, column: 30, scope: !1859, inlinedAt: !4523)
!4541 = !DILocation(line: 905, column: 25, scope: !1859, inlinedAt: !4523)
!4542 = !DILocation(line: 905, column: 36, scope: !1859, inlinedAt: !4523, atomGroup: 13, atomRank: 2)
!4543 = !DILocation(line: 0, scope: !1859, inlinedAt: !4523)
!4544 = !DILocation(line: 906, column: 52, scope: !1859, inlinedAt: !4523)
!4545 = !DILocation(line: 908, column: 23, scope: !1864, inlinedAt: !4523)
!4546 = !DILocation(line: 0, scope: !1863, inlinedAt: !4523)
!4547 = !DILocation(line: 908, column: 21, scope: !1864, inlinedAt: !4523, atomGroup: 15, atomRank: 1)
!4548 = !DILocation(line: 906, column: 57, scope: !1859, inlinedAt: !4523)
!4549 = !DILocation(line: 906, column: 52, scope: !1859, inlinedAt: !4523, atomGroup: 14, atomRank: 2)
!4550 = !DILocation(line: 911, column: 42, scope: !1894, inlinedAt: !4523)
!4551 = !DILocation(line: 911, column: 47, scope: !1894, inlinedAt: !4523, atomGroup: 18, atomRank: 2)
!4552 = !DILocation(line: 911, column: 34, scope: !1894, inlinedAt: !4523, atomGroup: 18, atomRank: 1)
!4553 = !DILocation(line: 912, column: 41, scope: !1898, inlinedAt: !4523, atomGroup: 19, atomRank: 3)
!4554 = !DILocation(line: 912, column: 41, scope: !1898, inlinedAt: !4523, atomGroup: 19, atomRank: 1)
!4555 = !DILocation(line: 913, column: 21, scope: !1898, inlinedAt: !4523)
!4556 = !DILocation(line: 904, column: 41, scope: !1860, inlinedAt: !4523, atomGroup: 20, atomRank: 2)
!4557 = !DILocation(line: 904, column: 29, scope: !1860, inlinedAt: !4523)
!4558 = !DILocation(line: 904, column: 27, scope: !1860, inlinedAt: !4523, atomGroup: 11, atomRank: 1)
!4559 = !DILocation(line: 904, column: 13, scope: !1853, inlinedAt: !4523, atomGroup: 12, atomRank: 1)
!4560 = distinct !{!4560, !4561, !4562}
!4561 = !DILocation(line: 904, column: 13, scope: !1853, inlinedAt: !4523)
!4562 = !DILocation(line: 915, column: 13, scope: !1853, inlinedAt: !4523)
!4563 = !DILocation(line: 895, column: 35, scope: !1856, inlinedAt: !4523, atomGroup: 22, atomRank: 2)
!4564 = !DILocation(line: 895, column: 25, scope: !1856, inlinedAt: !4523, atomGroup: 3, atomRank: 1)
!4565 = !DILocation(line: 895, column: 5, scope: !1843, inlinedAt: !4523, atomGroup: 4, atomRank: 1)
!4566 = distinct !{!4566, !4567, !4568}
!4567 = !DILocation(line: 895, column: 5, scope: !1843, inlinedAt: !4523)
!4568 = !DILocation(line: 917, column: 5, scope: !1843, inlinedAt: !4523)
!4569 = !DILocation(line: 1971, column: 32, scope: !4570)
!4570 = distinct !DILexicalBlock(scope: !4515, file: !15, line: 1971, column: 20)
!4571 = !DILocation(line: 1971, column: 32, scope: !4570, atomGroup: 6, atomRank: 2)
!4572 = !DILocation(line: 1971, column: 32, scope: !4570, atomGroup: 6, atomRank: 1)
!4573 = !DILocation(line: 0, scope: !4515)
!4574 = !DILocation(line: 1975, column: 1, scope: !4493, atomGroup: 8, atomRank: 1)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)
