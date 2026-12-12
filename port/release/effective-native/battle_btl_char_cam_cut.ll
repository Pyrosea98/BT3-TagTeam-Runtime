; ModuleID = '/src/src/battle/btl_char_cam_cut.c'
source_filename = "/src/src/battle/btl_char_cam_cut.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }

@gPortTarget = external local_unnamed_addr global [0 x i32], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ChrCam_CalcCut(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #0 !dbg !27 {
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !244
    #dbg_assign(i1 poison, !135, !DIExpression(), !244, ptr %5, !DIExpression(), !245)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !246
    #dbg_assign(i1 poison, !136, !DIExpression(), !246, ptr %6, !DIExpression(), !245)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !247
    #dbg_assign(i1 poison, !137, !DIExpression(), !247, ptr %7, !DIExpression(), !245)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !248
    #dbg_assign(i1 poison, !138, !DIExpression(), !248, ptr %8, !DIExpression(), !245)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !249
    #dbg_assign(i1 poison, !139, !DIExpression(), !249, ptr %9, !DIExpression(), !245)
  %10 = alloca %struct.Vec4, align 4, !DIAssignID !250
    #dbg_assign(i1 poison, !140, !DIExpression(), !250, ptr %10, !DIExpression(), !245)
    #dbg_value(ptr %0, !131, !DIExpression(), !245)
    #dbg_value(ptr %1, !132, !DIExpression(), !245)
    #dbg_value(ptr %2, !133, !DIExpression(), !245)
    #dbg_value(ptr %3, !134, !DIExpression(), !245)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !251
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #5, !dbg !252
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #5, !dbg !253
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #5, !dbg !254
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #5, !dbg !255
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #5, !dbg !256
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 1216, !dbg !257
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !258
    #dbg_value(ptr addrspace(271) %12, !141, !DIExpression(), !245)
  %13 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 180) #6, !dbg !259
    #dbg_value(i32 %13, !143, !DIExpression(), !245)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 1056, !dbg !260
    #dbg_value(ptr addrspace(271) poison, !144, !DIExpression(), !245)
    #dbg_value(float 0.000000e+00, !149, !DIExpression(), !245)
    #dbg_value(i32 0, !146, !DIExpression(), !245)
    #dbg_value(i32 0, !147, !DIExpression(), !245)
    #dbg_value(i32 0, !148, !DIExpression(), !245)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 156, !dbg !261
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !261
  %17 = icmp sgt i32 %16, 0, !dbg !263
  br i1 %17, label %18, label %25, !dbg !264

18:                                               ; preds = %4
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 152, !dbg !265
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !265
  %21 = sitofp i32 %20 to float, !dbg !267
  %22 = uitofp nneg i32 %16 to float, !dbg !268
  %23 = fdiv float %21, %22, !dbg !269
  %24 = fsub float 1.000000e+00, %23, !dbg !270
    #dbg_value(float %24, !149, !DIExpression(), !245)
  br label %25, !dbg !271

25:                                               ; preds = %18, %4
  %26 = phi float [ %24, %18 ], [ 0.000000e+00, %4 ], !dbg !245
    #dbg_value(float %26, !149, !DIExpression(), !245)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 136, !dbg !272
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !273
    #dbg_value(i32 %28, !150, !DIExpression(), !245)
  %29 = icmp sgt i32 %28, -1, !dbg !274
  br i1 %29, label %30, label %73, !dbg !275

30:                                               ; preds = %25
    #dbg_value(i32 0, !151, !DIExpression(), !245)
  %31 = icmp samesign ult i32 %28, 1073741824, !dbg !276
  br i1 %31, label %34, label %32, !dbg !278

32:                                               ; preds = %30
    #dbg_value(i32 1, !147, !DIExpression(), !245)
  %33 = tail call i32 @BtlOpp_GetObjId(ptr noundef %0) #6, !dbg !279
    #dbg_value(i32 %33, !152, !DIExpression(), !245)
    #dbg_value(i32 1, !151, !DIExpression(), !245)
  br label %39, !dbg !281

34:                                               ; preds = %30
  %35 = icmp samesign ult i32 %28, 536870912, !dbg !282
  br i1 %35, label %36, label %43, !dbg !284

36:                                               ; preds = %34
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !285
  %38 = load i32, ptr %37, align 4, !dbg !287
    #dbg_value(i32 %38, !152, !DIExpression(), !245)
  br label %39

39:                                               ; preds = %36, %32
  %40 = phi i32 [ %33, %32 ], [ %38, %36 ], !dbg !288
  %41 = phi i32 [ 1, %32 ], [ 0, %36 ], !dbg !245
    #dbg_value(i32 %41, !147, !DIExpression(), !245)
    #dbg_value(i32 0, !148, !DIExpression(), !245)
    #dbg_value(i32 %41, !151, !DIExpression(), !245)
    #dbg_value(i32 %40, !152, !DIExpression(), !245)
  %42 = icmp slt i32 %40, 0, !dbg !289
  br i1 %42, label %43, label %65, !dbg !290

43:                                               ; preds = %34, %39
  %44 = phi i32 [ %41, %39 ], [ 0, %34 ]
  %45 = phi i32 [ 0, %39 ], [ 1, %34 ]
    #dbg_value(ptr %7, !160, !DIExpression(), !291)
  %46 = and i32 %28, 536870911, !dbg !292
    #dbg_value(i32 %46, !166, !DIExpression(), !291)
  %47 = load i32, ptr %0, align 4, !dbg !293
  %48 = sext i32 %47 to i64, !dbg !294
  %49 = getelementptr inbounds i32, ptr @gPortTarget, i64 %48, !dbg !294
  %50 = load i32, ptr %49, align 4, !dbg !294
  %51 = tail call i32 @llvm.smin.i32(i32 %47, i32 %50), !dbg !295
  %52 = tail call ptr @BtlChar_Get(i32 noundef %51) #6, !dbg !296
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 12, !dbg !297
  %54 = load i32, ptr %53, align 4, !dbg !298
    #dbg_value(i32 %54, !168, !DIExpression(), !291)
  call void @BtlCharApi_GetNodePos(i32 noundef %54, i32 noundef %46, ptr noundef nonnull %7) #6, !dbg !299
    #dbg_value(ptr %8, !169, !DIExpression(), !300)
    #dbg_value(i32 %46, !171, !DIExpression(), !300)
  %55 = load i32, ptr %0, align 4, !dbg !301
  %56 = sext i32 %55 to i64, !dbg !302
  %57 = getelementptr inbounds i32, ptr @gPortTarget, i64 %56, !dbg !302
  %58 = load i32, ptr %57, align 4, !dbg !302
  %59 = call i32 @llvm.smax.i32(i32 %55, i32 %58), !dbg !303
  %60 = call ptr @BtlChar_Get(i32 noundef %59) #6, !dbg !304
  %61 = getelementptr inbounds nuw i8, ptr %60, i64 12, !dbg !305
  %62 = load i32, ptr %61, align 4, !dbg !306
    #dbg_value(i32 %62, !172, !DIExpression(), !300)
  call void @BtlCharApi_GetNodePos(i32 noundef %62, i32 noundef %46, ptr noundef nonnull %8) #6, !dbg !307
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !308
  %64 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !309
  call void @Vec4_Lerp(ptr noundef %64, ptr noundef nonnull %7, ptr noundef nonnull %8, float noundef 5.000000e-01) #6, !dbg !310
  br label %73, !dbg !311

65:                                               ; preds = %39
  %66 = icmp eq i32 %13, 0, !dbg !312
  %67 = or i1 %66, %31, !dbg !314
  br i1 %67, label %68, label %73, !dbg !314

68:                                               ; preds = %65
  %69 = load i32, ptr addrspace(271) %27, align 4, !dbg !315
  %70 = and i32 %69, -1610612737, !dbg !317
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !318
  %72 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !319
  tail call void @BtlCharApi_GetNodePos(i32 noundef %40, i32 noundef %70, ptr noundef %72) #6, !dbg !320
  br label %73, !dbg !321

73:                                               ; preds = %43, %65, %68, %25
  %74 = phi i32 [ 0, %25 ], [ 0, %68 ], [ 0, %65 ], [ %45, %43 ], !dbg !322
  %75 = phi i32 [ 0, %25 ], [ %41, %68 ], [ %41, %65 ], [ %44, %43 ], !dbg !245
  %76 = phi i32 [ 0, %25 ], [ 1, %68 ], [ 1, %65 ], [ 1, %43 ], !dbg !245
    #dbg_value(i32 %76, !146, !DIExpression(), !245)
    #dbg_value(i32 %75, !147, !DIExpression(), !245)
    #dbg_value(i32 %74, !148, !DIExpression(), !245)
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 140, !dbg !323
  %78 = load i32, ptr addrspace(271) %77, align 4, !dbg !324
    #dbg_value(i32 %78, !150, !DIExpression(), !245)
  %79 = icmp sgt i32 %78, -1, !dbg !325
  br i1 %79, label %80, label %132, !dbg !326

80:                                               ; preds = %73
  %81 = load i32, ptr addrspace(271) %27, align 4, !dbg !327
  %82 = icmp eq i32 %81, %78, !dbg !328
  br i1 %82, label %83, label %86, !dbg !329

83:                                               ; preds = %80
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 32, !dbg !330
  %85 = addrspacecast ptr addrspace(271) %84 to ptr, !dbg !332
  call void @Vec4_SetZeroW1(ptr noundef %85) #6, !dbg !333
  br label %132, !dbg !334

86:                                               ; preds = %80
    #dbg_value(i32 0, !151, !DIExpression(), !245)
  %87 = icmp samesign ult i32 %78, 1073741824, !dbg !335
  br i1 %87, label %90, label %88, !dbg !337

88:                                               ; preds = %86
    #dbg_value(i32 1, !147, !DIExpression(), !245)
  %89 = call i32 @BtlOpp_GetObjId(ptr noundef %0) #6, !dbg !338
    #dbg_value(i32 %89, !152, !DIExpression(), !245)
    #dbg_value(i32 1, !151, !DIExpression(), !245)
  br label %95, !dbg !340

90:                                               ; preds = %86
  %91 = icmp samesign ult i32 %78, 536870912, !dbg !341
  br i1 %91, label %92, label %99, !dbg !343

92:                                               ; preds = %90
  %93 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !344
  %94 = load i32, ptr %93, align 4, !dbg !346
    #dbg_value(i32 %94, !152, !DIExpression(), !245)
  br label %95

95:                                               ; preds = %92, %88
  %96 = phi i32 [ %89, %88 ], [ %94, %92 ], !dbg !347
  %97 = phi i32 [ 1, %88 ], [ %75, %92 ], !dbg !245
    #dbg_value(i32 %97, !147, !DIExpression(), !245)
    #dbg_value(i32 %74, !148, !DIExpression(), !245)
    #dbg_value(i32 poison, !151, !DIExpression(), !245)
    #dbg_value(i32 %96, !152, !DIExpression(), !245)
  %98 = icmp slt i32 %96, 0, !dbg !348
  br i1 %98, label %99, label %119, !dbg !349

99:                                               ; preds = %90, %95
  %100 = phi i32 [ %97, %95 ], [ %75, %90 ]
  %101 = phi i32 [ %74, %95 ], [ 1, %90 ]
    #dbg_value(ptr %9, !173, !DIExpression(), !350)
  %102 = and i32 %78, 536870911, !dbg !351
    #dbg_value(i32 %102, !181, !DIExpression(), !350)
  %103 = load i32, ptr %0, align 4, !dbg !352
  %104 = sext i32 %103 to i64, !dbg !353
  %105 = getelementptr inbounds i32, ptr @gPortTarget, i64 %104, !dbg !353
  %106 = load i32, ptr %105, align 4, !dbg !353
  %107 = call i32 @llvm.smin.i32(i32 %103, i32 %106), !dbg !354
  %108 = call ptr @BtlChar_Get(i32 noundef %107) #6, !dbg !355
  %109 = getelementptr inbounds nuw i8, ptr %108, i64 12, !dbg !356
  %110 = load i32, ptr %109, align 4, !dbg !357
    #dbg_value(i32 %110, !182, !DIExpression(), !350)
  call void @BtlCharApi_GetNodePos(i32 noundef %110, i32 noundef %102, ptr noundef nonnull %9) #6, !dbg !358
    #dbg_value(ptr %10, !183, !DIExpression(), !359)
    #dbg_value(i32 %102, !185, !DIExpression(), !359)
  %111 = load i32, ptr %0, align 4, !dbg !360
  %112 = sext i32 %111 to i64, !dbg !361
  %113 = getelementptr inbounds i32, ptr @gPortTarget, i64 %112, !dbg !361
  %114 = load i32, ptr %113, align 4, !dbg !361
  %115 = call i32 @llvm.smax.i32(i32 %111, i32 %114), !dbg !362
  %116 = call ptr @BtlChar_Get(i32 noundef %115) #6, !dbg !363
  %117 = getelementptr inbounds nuw i8, ptr %116, i64 12, !dbg !364
  %118 = load i32, ptr %117, align 4, !dbg !365
    #dbg_value(i32 %118, !186, !DIExpression(), !359)
  call void @BtlCharApi_GetNodePos(i32 noundef %118, i32 noundef %102, ptr noundef nonnull %10) #6, !dbg !366
  call void @Vec4_Lerp(ptr noundef nonnull %7, ptr noundef nonnull %9, ptr noundef nonnull %10, float noundef 5.000000e-01) #6, !dbg !367
  br label %125, !dbg !368

119:                                              ; preds = %95
  %120 = icmp eq i32 %13, 0, !dbg !369
  %121 = or i1 %120, %87, !dbg !371
  br i1 %121, label %122, label %125, !dbg !371

122:                                              ; preds = %119
  %123 = load i32, ptr addrspace(271) %77, align 4, !dbg !372
  %124 = and i32 %123, -1610612737, !dbg !374
  call void @BtlCharApi_GetNodePos(i32 noundef %96, i32 noundef %124, ptr noundef nonnull %7) #6, !dbg !375
  br label %125, !dbg !376

125:                                              ; preds = %122, %119, %99
  %126 = phi i32 [ %97, %122 ], [ %97, %119 ], [ %100, %99 ]
  %127 = phi i32 [ %74, %122 ], [ %74, %119 ], [ %101, %99 ]
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 32, !dbg !377
  %129 = addrspacecast ptr addrspace(271) %128 to ptr, !dbg !378
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !379
  %131 = addrspacecast ptr addrspace(271) %130 to ptr, !dbg !380
  call void @Vec4_Sub(ptr noundef %129, ptr noundef nonnull %7, ptr noundef %131) #6, !dbg !381
  br label %132

132:                                              ; preds = %83, %125, %73
  %133 = phi i32 [ %74, %73 ], [ %74, %83 ], [ %127, %125 ], !dbg !322
  %134 = phi i32 [ %75, %73 ], [ %75, %83 ], [ %126, %125 ], !dbg !382
  %135 = phi i32 [ %76, %73 ], [ 1, %83 ], [ 1, %125 ], !dbg !245
    #dbg_value(i32 %135, !146, !DIExpression(), !245)
    #dbg_value(i32 %134, !147, !DIExpression(), !245)
    #dbg_value(i32 %133, !148, !DIExpression(), !245)
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 144, !dbg !383
  %137 = load i32, ptr addrspace(271) %136, align 4, !dbg !384
    #dbg_value(i32 %137, !150, !DIExpression(), !245)
  %138 = icmp sgt i32 %137, -1, !dbg !385
  br i1 %138, label %139, label %178, !dbg !386

139:                                              ; preds = %132
    #dbg_value(i32 0, !151, !DIExpression(), !245)
  %140 = icmp samesign ult i32 %137, 1073741824, !dbg !387
  br i1 %140, label %143, label %141, !dbg !389

141:                                              ; preds = %139
  %142 = call i32 @BtlOpp_GetObjId(ptr noundef %0) #6, !dbg !390
    #dbg_value(i32 %142, !152, !DIExpression(), !245)
    #dbg_value(i32 1, !151, !DIExpression(), !245)
  br label %148, !dbg !392

143:                                              ; preds = %139
  %144 = icmp samesign ult i32 %137, 536870912, !dbg !393
  br i1 %144, label %145, label %151, !dbg !395

145:                                              ; preds = %143
  %146 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !396
  %147 = load i32, ptr %146, align 4, !dbg !398
    #dbg_value(i32 %147, !152, !DIExpression(), !245)
  br label %148

148:                                              ; preds = %145, %141
  %149 = phi i32 [ %142, %141 ], [ %147, %145 ], !dbg !399
    #dbg_value(i32 poison, !151, !DIExpression(), !245)
    #dbg_value(i32 %149, !152, !DIExpression(), !245)
  %150 = icmp slt i32 %149, 0, !dbg !400
  br i1 %150, label %151, label %171, !dbg !401

151:                                              ; preds = %143, %148
    #dbg_value(ptr %7, !187, !DIExpression(), !402)
  %152 = and i32 %137, 536870911, !dbg !403
    #dbg_value(i32 %152, !193, !DIExpression(), !402)
  %153 = load i32, ptr %0, align 4, !dbg !404
  %154 = sext i32 %153 to i64, !dbg !405
  %155 = getelementptr inbounds i32, ptr @gPortTarget, i64 %154, !dbg !405
  %156 = load i32, ptr %155, align 4, !dbg !405
  %157 = call i32 @llvm.smin.i32(i32 %153, i32 %156), !dbg !406
  %158 = call ptr @BtlChar_Get(i32 noundef %157) #6, !dbg !407
  %159 = getelementptr inbounds nuw i8, ptr %158, i64 12, !dbg !408
  %160 = load i32, ptr %159, align 4, !dbg !409
    #dbg_value(i32 %160, !194, !DIExpression(), !402)
  call void @BtlCharApi_GetNodePos(i32 noundef %160, i32 noundef %152, ptr noundef nonnull %7) #6, !dbg !410
    #dbg_value(ptr %8, !195, !DIExpression(), !411)
    #dbg_value(i32 %152, !197, !DIExpression(), !411)
  %161 = load i32, ptr %0, align 4, !dbg !412
  %162 = sext i32 %161 to i64, !dbg !413
  %163 = getelementptr inbounds i32, ptr @gPortTarget, i64 %162, !dbg !413
  %164 = load i32, ptr %163, align 4, !dbg !413
  %165 = call i32 @llvm.smax.i32(i32 %161, i32 %164), !dbg !414
  %166 = call ptr @BtlChar_Get(i32 noundef %165) #6, !dbg !415
  %167 = getelementptr inbounds nuw i8, ptr %166, i64 12, !dbg !416
  %168 = load i32, ptr %167, align 4, !dbg !417
    #dbg_value(i32 %168, !198, !DIExpression(), !411)
  call void @BtlCharApi_GetNodePos(i32 noundef %168, i32 noundef %152, ptr noundef nonnull %8) #6, !dbg !418
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 80, !dbg !419
  %170 = addrspacecast ptr addrspace(271) %169 to ptr, !dbg !420
  call void @Vec4_Lerp(ptr noundef %170, ptr noundef nonnull %7, ptr noundef nonnull %8, float noundef 5.000000e-01) #6, !dbg !421
  br label %178, !dbg !422

171:                                              ; preds = %148
  %172 = icmp eq i32 %13, 0, !dbg !423
  %173 = or i1 %172, %140, !dbg !425
  br i1 %173, label %174, label %178, !dbg !425

174:                                              ; preds = %171
  %175 = and i32 %137, 536870911, !dbg !426
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 80, !dbg !428
  %177 = addrspacecast ptr addrspace(271) %176 to ptr, !dbg !429
  call void @BtlCharApi_GetNodePos(i32 noundef %149, i32 noundef %175, ptr noundef %177) #6, !dbg !430
  br label %178, !dbg !431

178:                                              ; preds = %151, %171, %174, %132
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 148, !dbg !432
  %180 = load i32, ptr addrspace(271) %179, align 4, !dbg !433
    #dbg_value(i32 %180, !150, !DIExpression(), !245)
  %181 = icmp sgt i32 %180, -1, !dbg !434
  br i1 %181, label %182, label %228, !dbg !435

182:                                              ; preds = %178
  %183 = load i32, ptr addrspace(271) %136, align 4, !dbg !436
  %184 = icmp eq i32 %183, %180, !dbg !437
  br i1 %184, label %185, label %188, !dbg !438

185:                                              ; preds = %182
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 96, !dbg !439
  %187 = addrspacecast ptr addrspace(271) %186 to ptr, !dbg !441
  call void @Vec4_SetZeroW1(ptr noundef %187) #6, !dbg !442
  br label %228, !dbg !443

188:                                              ; preds = %182
    #dbg_value(i32 0, !151, !DIExpression(), !245)
  %189 = icmp samesign ult i32 %180, 1073741824, !dbg !444
  br i1 %189, label %192, label %190, !dbg !446

190:                                              ; preds = %188
  %191 = call i32 @BtlOpp_GetObjId(ptr noundef %0) #6, !dbg !447
    #dbg_value(i32 %191, !152, !DIExpression(), !245)
    #dbg_value(i32 1, !151, !DIExpression(), !245)
  br label %197, !dbg !449

192:                                              ; preds = %188
  %193 = icmp samesign ult i32 %180, 536870912, !dbg !450
  br i1 %193, label %194, label %200, !dbg !452

194:                                              ; preds = %192
  %195 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !453
  %196 = load i32, ptr %195, align 4, !dbg !455
    #dbg_value(i32 %196, !152, !DIExpression(), !245)
  br label %197

197:                                              ; preds = %194, %190
  %198 = phi i32 [ %191, %190 ], [ %196, %194 ], !dbg !456
    #dbg_value(i32 poison, !151, !DIExpression(), !245)
    #dbg_value(i32 %198, !152, !DIExpression(), !245)
  %199 = icmp slt i32 %198, 0, !dbg !457
  br i1 %199, label %200, label %218, !dbg !458

200:                                              ; preds = %192, %197
    #dbg_value(ptr %8, !199, !DIExpression(), !459)
  %201 = and i32 %180, 536870911, !dbg !460
    #dbg_value(i32 %201, !207, !DIExpression(), !459)
  %202 = load i32, ptr %0, align 4, !dbg !461
  %203 = sext i32 %202 to i64, !dbg !462
  %204 = getelementptr inbounds i32, ptr @gPortTarget, i64 %203, !dbg !462
  %205 = load i32, ptr %204, align 4, !dbg !462
  %206 = call i32 @llvm.smin.i32(i32 %202, i32 %205), !dbg !463
  %207 = call ptr @BtlChar_Get(i32 noundef %206) #6, !dbg !464
  %208 = getelementptr inbounds nuw i8, ptr %207, i64 12, !dbg !465
  %209 = load i32, ptr %208, align 4, !dbg !466
    #dbg_value(i32 %209, !208, !DIExpression(), !459)
  call void @BtlCharApi_GetNodePos(i32 noundef %209, i32 noundef %201, ptr noundef nonnull %8) #6, !dbg !467
    #dbg_value(ptr %9, !209, !DIExpression(), !468)
    #dbg_value(i32 %201, !211, !DIExpression(), !468)
  %210 = load i32, ptr %0, align 4, !dbg !469
  %211 = sext i32 %210 to i64, !dbg !470
  %212 = getelementptr inbounds i32, ptr @gPortTarget, i64 %211, !dbg !470
  %213 = load i32, ptr %212, align 4, !dbg !470
  %214 = call i32 @llvm.smax.i32(i32 %210, i32 %213), !dbg !471
  %215 = call ptr @BtlChar_Get(i32 noundef %214) #6, !dbg !472
  %216 = getelementptr inbounds nuw i8, ptr %215, i64 12, !dbg !473
  %217 = load i32, ptr %216, align 4, !dbg !474
    #dbg_value(i32 %217, !212, !DIExpression(), !468)
  call void @BtlCharApi_GetNodePos(i32 noundef %217, i32 noundef %201, ptr noundef nonnull %9) #6, !dbg !475
  call void @Vec4_Lerp(ptr noundef nonnull %7, ptr noundef nonnull %8, ptr noundef nonnull %9, float noundef 5.000000e-01) #6, !dbg !476
  br label %223, !dbg !477

218:                                              ; preds = %197
  %219 = icmp eq i32 %13, 0, !dbg !478
  %220 = or i1 %219, %189, !dbg !480
  br i1 %220, label %221, label %223, !dbg !480

221:                                              ; preds = %218
  %222 = and i32 %180, 536870911, !dbg !481
  call void @BtlCharApi_GetNodePos(i32 noundef %198, i32 noundef %222, ptr noundef nonnull %7) #6, !dbg !483
  br label %223, !dbg !484

223:                                              ; preds = %221, %218, %200
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 96, !dbg !485
  %225 = addrspacecast ptr addrspace(271) %224 to ptr, !dbg !486
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 80, !dbg !487
  %227 = addrspacecast ptr addrspace(271) %226 to ptr, !dbg !488
  call void @Vec4_Sub(ptr noundef %225, ptr noundef nonnull %7, ptr noundef %227) #6, !dbg !489
  br label %228

228:                                              ; preds = %185, %223, %178
  %229 = icmp eq i32 %135, 0, !dbg !490
  br i1 %229, label %266, label %230, !dbg !491

230:                                              ; preds = %228
  %231 = icmp eq i32 %134, 0, !dbg !492
  br i1 %231, label %240, label %232, !dbg !493

232:                                              ; preds = %230
  %233 = call ptr @BtlOpp_GetObj(ptr noundef %0) #6, !dbg !494
  %234 = addrspacecast ptr %233 to ptr addrspace(271), !dbg !495
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 4000, !dbg !496
  %236 = load ptr addrspace(271), ptr addrspace(271) %235, align 4, !dbg !497
    #dbg_value(ptr addrspace(271) %236, !213, !DIExpression(), !498)
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 48, !dbg !499
    #dbg_value(ptr addrspace(271) %237, !219, !DIExpression(), !498)
  %238 = addrspacecast ptr addrspace(271) %237 to ptr, !dbg !500
  %239 = addrspacecast ptr addrspace(271) %236 to ptr, !dbg !501
  call void @Vec4_Copy(ptr noundef %238, ptr noundef %239) #6, !dbg !502
  br label %263, !dbg !503

240:                                              ; preds = %230
  %241 = icmp eq i32 %133, 0, !dbg !504
  br i1 %241, label %255, label %242, !dbg !505

242:                                              ; preds = %240
  %243 = call ptr @BtlOpp_GetObj(ptr noundef %0) #6, !dbg !506
  %244 = addrspacecast ptr %243 to ptr addrspace(271), !dbg !507
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %244, i32 4000, !dbg !508
  %246 = load ptr addrspace(271), ptr addrspace(271) %245, align 4, !dbg !509
    #dbg_value(ptr addrspace(271) %246, !220, !DIExpression(), !510)
    #dbg_value(ptr %7, !224, !DIExpression(), !510)
  %247 = addrspacecast ptr addrspace(271) %246 to ptr, !dbg !511
  call void @Vec4_Copy(ptr noundef nonnull %7, ptr noundef %247) #6, !dbg !512
  %248 = call ptr @BtlChar_GetObj(ptr noundef %0) #6, !dbg !513
  %249 = addrspacecast ptr %248 to ptr addrspace(271), !dbg !514
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %249, i32 4000, !dbg !515
  %251 = load ptr addrspace(271), ptr addrspace(271) %250, align 4, !dbg !516
    #dbg_value(ptr addrspace(271) %251, !225, !DIExpression(), !517)
    #dbg_value(ptr %8, !227, !DIExpression(), !517)
  %252 = addrspacecast ptr addrspace(271) %251 to ptr, !dbg !518
  call void @Vec4_Copy(ptr noundef nonnull %8, ptr noundef %252) #6, !dbg !519
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 48, !dbg !520
  %254 = addrspacecast ptr addrspace(271) %253 to ptr, !dbg !521
  call void @Vec4_Lerp(ptr noundef %254, ptr noundef nonnull %7, ptr noundef nonnull %8, float noundef 5.000000e-01) #6, !dbg !522
  br label %263, !dbg !523

255:                                              ; preds = %240
  %256 = call ptr @BtlChar_GetObj(ptr noundef %0) #6, !dbg !524
  %257 = addrspacecast ptr %256 to ptr addrspace(271), !dbg !525
  %258 = getelementptr inbounds nuw i8, ptr addrspace(271) %257, i32 4000, !dbg !526
  %259 = load ptr addrspace(271), ptr addrspace(271) %258, align 4, !dbg !527
    #dbg_value(ptr addrspace(271) %259, !228, !DIExpression(), !528)
  %260 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 48, !dbg !529
    #dbg_value(ptr addrspace(271) %260, !231, !DIExpression(), !528)
  %261 = addrspacecast ptr addrspace(271) %260 to ptr, !dbg !530
  %262 = addrspacecast ptr addrspace(271) %259 to ptr, !dbg !531
  call void @Vec4_Copy(ptr noundef %261, ptr noundef %262) #6, !dbg !532
  br label %263

263:                                              ; preds = %242, %255, %232
  %264 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 64, !dbg !533
  %265 = addrspacecast ptr addrspace(271) %264 to ptr, !dbg !534
  call void @Vec4_SetZeroW1(ptr noundef %265) #6, !dbg !535
  br label %266, !dbg !536

266:                                              ; preds = %228, %263
    #dbg_value(float 0x3F50624DC0000000, !153, !DIExpression(), !245)
  %267 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 32, !dbg !537
  %268 = addrspacecast ptr addrspace(271) %267 to ptr, !dbg !538
  call void @Vec4_Scale(ptr noundef %1, ptr noundef %268, float noundef %26) #6, !dbg !539
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !540
  %270 = addrspacecast ptr addrspace(271) %269 to ptr, !dbg !541
  call void @Vec4_Add(ptr noundef %1, ptr noundef %270, ptr noundef %1) #6, !dbg !542
  %271 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 64, !dbg !543
  %272 = addrspacecast ptr addrspace(271) %271 to ptr, !dbg !544
  call void @Vec4_Scale(ptr noundef %3, ptr noundef %272, float noundef %26) #6, !dbg !545
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 48, !dbg !546
  %274 = addrspacecast ptr addrspace(271) %273 to ptr, !dbg !547
  call void @Vec4_Add(ptr noundef %3, ptr noundef %274, ptr noundef %3) #6, !dbg !548
  %275 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 96, !dbg !549
  %276 = addrspacecast ptr addrspace(271) %275 to ptr, !dbg !550
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef %276, float noundef %26) #6, !dbg !551
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 80, !dbg !552
  %278 = addrspacecast ptr addrspace(271) %277 to ptr, !dbg !553
  call void @Vec4_Add(ptr noundef nonnull %5, ptr noundef %278, ptr noundef nonnull %5) #6, !dbg !554
  %279 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 112, !dbg !555
  %280 = load float, ptr addrspace(271) %279, align 4, !dbg !555
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 116, !dbg !556
  %282 = load float, ptr addrspace(271) %281, align 4, !dbg !556
  %283 = fmul float %26, %282, !dbg !557
  %284 = fadd float %280, %283, !dbg !558
    #dbg_value(float %284, !154, !DIExpression(), !245)
  %285 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 120, !dbg !559
  %286 = load float, ptr addrspace(271) %285, align 4, !dbg !559
  %287 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 124, !dbg !560
  %288 = load float, ptr addrspace(271) %287, align 4, !dbg !560
  %289 = fmul float %26, %288, !dbg !561
  %290 = fadd float %286, %289, !dbg !562
  %291 = fneg float %290, !dbg !563
    #dbg_value(float %291, !155, !DIExpression(), !245)
  %292 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 128, !dbg !564
  %293 = load float, ptr addrspace(271) %292, align 4, !dbg !564
  %294 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 132, !dbg !565
  %295 = load float, ptr addrspace(271) %294, align 4, !dbg !565
  %296 = fmul float %26, %295, !dbg !566
  %297 = fadd float %293, %296, !dbg !567
    #dbg_value(float %297, !156, !DIExpression(), !245)
  %298 = call float @Mathf_Cos(float noundef %291) #6, !dbg !568
  %299 = call float @Mathf_Sin(float noundef %284) #6, !dbg !569
  %300 = fmul float %298, %299, !dbg !570
  store float %300, ptr %6, align 4, !dbg !571, !DIAssignID !572
    #dbg_assign(float %300, !136, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !572, ptr %6, !DIExpression(), !245)
  %301 = call float @Mathf_Sin(float noundef %291) #6, !dbg !573
  %302 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !574
  store float %301, ptr %302, align 4, !dbg !575, !DIAssignID !576
    #dbg_assign(float %301, !136, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !576, ptr %302, !DIExpression(), !245)
  %303 = call float @Mathf_Cos(float noundef %291) #6, !dbg !577
  %304 = call float @Mathf_Cos(float noundef %284) #6, !dbg !578
  %305 = fmul float %303, %304, !dbg !579
  %306 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !580
  store float %305, ptr %306, align 4, !dbg !581, !DIAssignID !582
    #dbg_assign(float %305, !136, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !582, ptr %306, !DIExpression(), !245)
  call void @Vec4_Scale(ptr noundef nonnull %6, ptr noundef nonnull %6, float noundef %297) #6, !dbg !583
  call void @Vec4_Sub(ptr noundef %1, ptr noundef %1, ptr noundef nonnull %6) #6, !dbg !584
  call void @Vec4_SetZero(ptr noundef %2) #6, !dbg !585
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef nonnull %5, ptr noundef %1) #6, !dbg !586
  %307 = call float @Vec3_Length(ptr noundef nonnull %6) #6, !dbg !587
    #dbg_value(float %307, !157, !DIExpression(), !245)
  %308 = fcmp ogt float %307, 0x3F50624DC0000000, !dbg !588
  br i1 %308, label %309, label %326, !dbg !590

309:                                              ; preds = %266
  %310 = fdiv float 1.000000e+00, %307, !dbg !591
  call void @Vec4_Scale(ptr noundef nonnull %6, ptr noundef nonnull %6, float noundef %310) #6, !dbg !593
  call void @Vec3_Clamp(ptr noundef nonnull %6, ptr noundef nonnull %6, float noundef -1.000000e+00, float noundef 1.000000e+00) #6, !dbg !594
  %311 = load float, ptr %302, align 4, !dbg !595
  %312 = fneg float %311, !dbg !596
  %313 = call float @Mathf_Asin(float noundef %312) #6, !dbg !597
  store float %313, ptr %2, align 4, !dbg !598
  %314 = load float, ptr %6, align 4, !dbg !599
  %315 = call float @llvm.fabs.f32(float %314), !dbg !601
  %316 = fcmp olt float %315, 0x3F50624DC0000000, !dbg !602
  %317 = load float, ptr %306, align 4, !dbg !603
  %318 = call float @llvm.fabs.f32(float %317)
  %319 = fcmp olt float %318, 0x3F50624DC0000000
  %320 = select i1 %316, i1 %319, i1 false, !dbg !605
  br i1 %320, label %323, label %321, !dbg !605

321:                                              ; preds = %309
  %322 = call float @Port_atan2f(float noundef %314, float noundef %317) #6, !dbg !606
  br label %323

323:                                              ; preds = %309, %321
  %324 = phi float [ %322, %321 ], [ 0.000000e+00, %309 ]
  %325 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !607
  store float %324, ptr %325, align 4, !dbg !607
  br label %326, !dbg !608

326:                                              ; preds = %323, %266
  %327 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 160, !dbg !608
  %328 = load i32, ptr addrspace(271) %327, align 4, !dbg !608
  %329 = and i32 %328, 2, !dbg !610
  %330 = icmp eq i32 %329, 0, !dbg !611
  br i1 %330, label %333, label %331, !dbg !612

331:                                              ; preds = %326
  call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 205) #6, !dbg !613
  %332 = load i32, ptr addrspace(271) %327, align 4, !dbg !615
  br label %333, !dbg !617

333:                                              ; preds = %331, %326
  %334 = phi i32 [ %332, %331 ], [ %328, %326 ], !dbg !615
  %335 = and i32 %334, 16, !dbg !618
  %336 = icmp eq i32 %335, 0, !dbg !619
  br i1 %336, label %339, label %337, !dbg !620

337:                                              ; preds = %333
  call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 209) #6, !dbg !621
  %338 = load i32, ptr addrspace(271) %327, align 4, !dbg !623
  br label %339, !dbg !625

339:                                              ; preds = %337, %333
  %340 = phi i32 [ %338, %337 ], [ %334, %333 ], !dbg !623
  %341 = and i32 %340, 64, !dbg !626
  %342 = icmp eq i32 %341, 0, !dbg !627
  br i1 %342, label %344, label %343, !dbg !628

343:                                              ; preds = %339
  call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 211) #6, !dbg !629
  br label %344, !dbg !631

344:                                              ; preds = %343, %339
  %345 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 152, !dbg !632
  %346 = load i32, ptr addrspace(271) %345, align 4, !dbg !632
  %347 = icmp sgt i32 %346, 0, !dbg !634
  br i1 %347, label %348, label %360, !dbg !635

348:                                              ; preds = %344
  %349 = add nsw i32 %346, -1, !dbg !636
  store i32 %349, ptr addrspace(271) %345, align 4, !dbg !638
  %350 = icmp eq i32 %349, 0, !dbg !639
  br i1 %350, label %351, label %360, !dbg !641

351:                                              ; preds = %348
  %352 = load i32, ptr addrspace(271) %327, align 4, !dbg !642
  %353 = and i32 %352, 128, !dbg !643
  %354 = icmp eq i32 %353, 0, !dbg !644
  br i1 %354, label %355, label %360, !dbg !645

355:                                              ; preds = %351
  %356 = and i32 %352, 4, !dbg !646
  %357 = icmp eq i32 %356, 0, !dbg !649
  br i1 %357, label %359, label %358, !dbg !650

358:                                              ; preds = %355
  call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 206) #6, !dbg !651
  br label %359, !dbg !653

359:                                              ; preds = %358, %355
  call void @ChrCam_EndCut(ptr noundef %0) #6, !dbg !654
  br label %360, !dbg !655

360:                                              ; preds = %348, %351, %359, %344
  %361 = load i32, ptr addrspace(271) %327, align 4, !dbg !656
  %362 = and i32 %361, 256, !dbg !657
  %363 = icmp eq i32 %362, 0, !dbg !658
  br i1 %363, label %389, label %364, !dbg !659

364:                                              ; preds = %360
    #dbg_value(ptr addrspace(271) poison, !232, !DIExpression(), !660)
  %365 = call ptr @BtlChar_GetPos(ptr noundef %0) #6, !dbg !661
    #dbg_value(ptr %365, !236, !DIExpression(), !660)
    #dbg_value(ptr %9, !237, !DIExpression(), !660)
  call void @Vec4_Sub(ptr noundef nonnull %9, ptr noundef %365, ptr noundef nonnull %14) #6, !dbg !662
  %366 = load float, ptr %9, align 4, !dbg !663
  %367 = call float @llvm.fabs.f32(float %366), !dbg !664
  %368 = fcmp ogt float %367, 0x3F50624DC0000000, !dbg !665
  br i1 %368, label %374, label %369, !dbg !666

369:                                              ; preds = %364
  %370 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !667
  %371 = load float, ptr %370, align 4, !dbg !667
  %372 = call float @llvm.fabs.f32(float %371), !dbg !668
  %373 = fcmp ogt float %372, 0x3F50624DC0000000, !dbg !669
  br i1 %373, label %374, label %389, !dbg !670

374:                                              ; preds = %369, %364
  %375 = call float @ChrCam_GetSideLimit(ptr noundef nonnull %0) #6, !dbg !671
    #dbg_value(float %375, !158, !DIExpression(), !245)
  %376 = load float, ptr %9, align 4, !dbg !672
  %377 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !673
  %378 = load float, ptr %377, align 4, !dbg !673
  %379 = call float @Port_atan2f(float noundef %376, float noundef %378) #6, !dbg !674
    #dbg_value(float %379, !159, !DIExpression(), !245)
    #dbg_value(float %375, !238, !DIExpression(), !675)
  %380 = fneg float %375, !dbg !676
    #dbg_value(float %380, !242, !DIExpression(), !675)
  %381 = call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #6, !dbg !677
  %382 = getelementptr inbounds nuw i8, ptr %381, i64 148, !dbg !678
  %383 = load float, ptr %382, align 4, !dbg !678
  %384 = fsub float %379, %383, !dbg !679
  %385 = call float @BtlUtil_WrapAngle(float noundef %384) #6, !dbg !680
  %386 = fneg float %385, !dbg !681
    #dbg_value(float %386, !243, !DIExpression(), !675)
  %387 = call float @BtlUtil_ClampF(float noundef %386, float noundef %380, float noundef %375) #6, !dbg !682
  %388 = getelementptr inbounds nuw i8, ptr %0, i64 1192, !dbg !683
  store float %387, ptr %388, align 4, !dbg !684
  br label %389, !dbg !685

389:                                              ; preds = %369, %374, %360
  call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 212) #6, !dbg !686
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #5, !dbg !687
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #5, !dbg !687
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #5, !dbg !687
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #5, !dbg !687
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #5, !dbg !687
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !687
  ret void, !dbg !688
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !689 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !693 dso_local i32 @BtlOpp_GetObjId(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !696 dso_local ptr @BtlChar_Get(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !699 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !702 dso_local void @Vec4_Lerp(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !705 dso_local void @Vec4_SetZeroW1(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !708 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !711 dso_local ptr @BtlOpp_GetObj(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !715 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !718 dso_local ptr @BtlChar_GetObj(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !719 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !722 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !723 dso_local float @Mathf_Cos(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !726 dso_local float @Mathf_Sin(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !727 dso_local void @Vec4_SetZero(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !728 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !731 dso_local void @Vec3_Clamp(ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !734 dso_local float @Mathf_Asin(float noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #3

; Function Attrs: noimplicitfloat
declare !dbg !735 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !738 dso_local void @BtlChar_SetFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !741 dso_local void @ChrCam_EndCut(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !744 dso_local ptr @BtlChar_GetPos(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !748 dso_local float @ChrCam_GetSideLimit(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !751 dso_local float @BtlUtil_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !752 dso_local float @BtlUtil_ClampF(float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #4

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #4

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nounwind }
attributes #6 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!19, !20, !21, !22, !23, !24, !25}
!llvm.ident = !{!26}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/btl_char_cam_cut.c", directory: "/src")
!2 = !{!3, !6, !16}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !4, line: 21, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!5 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!7 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 32)
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !9, line: 13, baseType: !10)
!9 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!10 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !9, line: 8, size: 128, elements: !11)
!11 = !{!12, !13, !14, !15}
!12 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !10, file: !9, line: 9, baseType: !5, size: 32)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !10, file: !9, line: 10, baseType: !5, size: 32, offset: 32)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !10, file: !9, line: 11, baseType: !5, size: 32, offset: 64)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !10, file: !9, line: 12, baseType: !5, size: 32, offset: 96)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 32)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !4, line: 14, baseType: !18)
!18 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!19 = !{i32 7, !"Dwarf Version", i32 4}
!20 = !{i32 2, !"Debug Info Version", i32 3}
!21 = !{i32 1, !"wchar_size", i32 2}
!22 = !{i32 8, !"PIC Level", i32 2}
!23 = !{i32 7, !"uwtable", i32 2}
!24 = !{i32 1, !"MaxTLSAlign", i32 65536}
!25 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!26 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!27 = distinct !DISubprogram(name: "ChrCam_CalcCut", scope: !28, file: !28, line: 26, type: !29, scopeLine: 26, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !130, keyInstructions: true)
!28 = !DIFile(filename: "src/battle/btl_char_cam_cut.c", directory: "/src")
!29 = !DISubroutineType(types: !30)
!30 = !{null, !31, !129, !129, !129}
!31 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 64)
!32 = !DIDerivedType(tag: DW_TAG_typedef, name: "ChrCamChr", file: !33, line: 173, baseType: !34)
!33 = !DIFile(filename: "include/battle/btl_char_cam.h", directory: "/src")
!34 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ChrCamChr", file: !33, line: 161, size: 45056, elements: !35)
!35 = !{!36, !39, !40, !41, !42, !52, !56, !87, !120, !124, !125}
!36 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !34, file: !33, line: 162, baseType: !37, size: 32)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !38)
!38 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !34, file: !33, line: 163, baseType: !37, size: 32, offset: 32)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !34, file: !33, line: 164, baseType: !37, size: 32, offset: 64)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !34, file: !33, line: 165, baseType: !37, size: 32, offset: 96)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "body", scope: !34, file: !33, line: 166, baseType: !43, size: 1216, offset: 128)
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "ChrCamBody", file: !33, line: 158, baseType: !44)
!44 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ChrCamBody", file: !33, line: 154, size: 1216, elements: !45)
!45 = !{!46, !47, !51}
!46 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !44, file: !33, line: 155, baseType: !8, size: 128)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !44, file: !33, line: 156, baseType: !48, size: 1056, offset: 128)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 1056, elements: !49)
!49 = !{!50}
!50 = !DISubrange(count: 132)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !44, file: !33, line: 157, baseType: !3, size: 32, offset: 1184)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "unkA8", scope: !34, file: !33, line: 167, baseType: !53, size: 7104, offset: 1344)
!53 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 7104, elements: !54)
!54 = !{!55}
!55 = !DISubrange(count: 888)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "cam", scope: !34, file: !33, line: 168, baseType: !57, size: 1280, offset: 8448)
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "ChrCam", file: !33, line: 69, baseType: !58)
!58 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ChrCam", file: !33, line: 50, size: 1280, elements: !59)
!59 = !{!60, !61, !62, !63, !64, !65, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86}
!60 = !DIDerivedType(tag: DW_TAG_member, name: "eye", scope: !58, file: !33, line: 51, baseType: !8, size: 128)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !58, file: !33, line: 52, baseType: !8, size: 128, offset: 128)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !58, file: !33, line: 53, baseType: !8, size: 128, offset: 256)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !58, file: !33, line: 54, baseType: !8, size: 128, offset: 384)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !58, file: !33, line: 55, baseType: !8, size: 128, offset: 512)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "shake", scope: !58, file: !33, line: 56, baseType: !66, size: 256, offset: 640)
!66 = !DIDerivedType(tag: DW_TAG_typedef, name: "CamShake", file: !67, line: 122, baseType: !68)
!67 = !DIFile(filename: "include/battle/btl_cam.h", directory: "/src")
!68 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CamShake", file: !67, line: 119, size: 256, elements: !69)
!69 = !{!70, !74}
!70 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !68, file: !67, line: 120, baseType: !71, size: 128)
!71 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3, size: 128, elements: !72)
!72 = !{!73}
!73 = !DISubrange(count: 4)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "strength", scope: !68, file: !67, line: 121, baseType: !71, size: 128, offset: 128)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "hitObj", scope: !58, file: !33, line: 57, baseType: !37, size: 32, offset: 896)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "hit", scope: !58, file: !33, line: 58, baseType: !37, size: 32, offset: 928)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "hitFrac", scope: !58, file: !33, line: 59, baseType: !3, size: 32, offset: 960)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "distMode", scope: !58, file: !33, line: 60, baseType: !37, size: 32, offset: 992)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !58, file: !33, line: 61, baseType: !3, size: 32, offset: 1024)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "yawStep", scope: !58, file: !33, line: 62, baseType: !3, size: 32, offset: 1056)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !58, file: !33, line: 63, baseType: !3, size: 32, offset: 1088)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "yawOfs", scope: !58, file: !33, line: 64, baseType: !3, size: 32, offset: 1120)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "bob", scope: !58, file: !33, line: 65, baseType: !3, size: 32, offset: 1152)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "rate", scope: !58, file: !33, line: 66, baseType: !3, size: 32, offset: 1184)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "unk98", scope: !58, file: !33, line: 67, baseType: !37, size: 32, offset: 1216)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "unk9C", scope: !58, file: !33, line: 68, baseType: !37, size: 32, offset: 1248)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "cut", scope: !34, file: !33, line: 169, baseType: !88, size: 1408, offset: 9728)
!88 = !DIDerivedType(tag: DW_TAG_typedef, name: "ChrCamCut", file: !33, line: 108, baseType: !89)
!89 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ChrCamCut", file: !33, line: 84, size: 1408, elements: !90)
!90 = !{!91, !92, !93, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116}
!91 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !89, file: !33, line: 85, baseType: !37, size: 32)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !89, file: !33, line: 86, baseType: !37, size: 32, offset: 32)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !89, file: !33, line: 87, baseType: !94, size: 64, offset: 64)
!94 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 64, elements: !95)
!95 = !{!96}
!96 = !DISubrange(count: 8)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "vecA", scope: !89, file: !33, line: 88, baseType: !8, size: 128, offset: 128)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "vecADelta", scope: !89, file: !33, line: 89, baseType: !8, size: 128, offset: 256)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "vecB", scope: !89, file: !33, line: 90, baseType: !8, size: 128, offset: 384)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "vecBDelta", scope: !89, file: !33, line: 91, baseType: !8, size: 128, offset: 512)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "vecC", scope: !89, file: !33, line: 92, baseType: !8, size: 128, offset: 640)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "vecCDelta", scope: !89, file: !33, line: 93, baseType: !8, size: 128, offset: 768)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "valA", scope: !89, file: !33, line: 94, baseType: !3, size: 32, offset: 896)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "valADelta", scope: !89, file: !33, line: 95, baseType: !3, size: 32, offset: 928)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "valB", scope: !89, file: !33, line: 96, baseType: !3, size: 32, offset: 960)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "valBDelta", scope: !89, file: !33, line: 97, baseType: !3, size: 32, offset: 992)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "valC", scope: !89, file: !33, line: 98, baseType: !3, size: 32, offset: 1024)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "valCDelta", scope: !89, file: !33, line: 99, baseType: !3, size: 32, offset: 1056)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "unk88", scope: !89, file: !33, line: 100, baseType: !37, size: 32, offset: 1088)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "unk8C", scope: !89, file: !33, line: 101, baseType: !37, size: 32, offset: 1120)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "unk90", scope: !89, file: !33, line: 102, baseType: !37, size: 32, offset: 1152)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "unk94", scope: !89, file: !33, line: 103, baseType: !37, size: 32, offset: 1184)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !89, file: !33, line: 104, baseType: !37, size: 32, offset: 1216)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "total", scope: !89, file: !33, line: 105, baseType: !37, size: 32, offset: 1248)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !89, file: !33, line: 106, baseType: !37, size: 32, offset: 1280)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "unkA4", scope: !89, file: !33, line: 107, baseType: !117, size: 96, offset: 1312)
!117 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 96, elements: !118)
!118 = !{!119}
!119 = !DISubrange(count: 12)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "unk570", scope: !34, file: !33, line: 170, baseType: !121, size: 8224, offset: 11136)
!121 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 8224, elements: !122)
!122 = !{!123}
!123 = !DISubrange(count: 1028)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "unk974", scope: !34, file: !33, line: 171, baseType: !37, size: 32, offset: 19360)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "unk978", scope: !34, file: !33, line: 172, baseType: !126, size: 25664, offset: 19392)
!126 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 25664, elements: !127)
!127 = !{!128}
!128 = !DISubrange(count: 3208)
!129 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 64)
!130 = !{!131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !143, !144, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158, !159, !160, !166, !168, !169, !171, !172, !173, !181, !182, !183, !185, !186, !187, !193, !194, !195, !197, !198, !199, !207, !208, !209, !211, !212, !213, !219, !220, !224, !225, !227, !228, !231, !232, !236, !237, !238, !242, !243}
!131 = !DILocalVariable(name: "chr", arg: 1, scope: !27, file: !28, line: 26, type: !31)
!132 = !DILocalVariable(name: "eye", arg: 2, scope: !27, file: !28, line: 26, type: !129)
!133 = !DILocalVariable(name: "rot", arg: 3, scope: !27, file: !28, line: 26, type: !129)
!134 = !DILocalVariable(name: "target", arg: 4, scope: !27, file: !28, line: 26, type: !129)
!135 = !DILocalVariable(name: "look", scope: !27, file: !28, line: 27, type: !8)
!136 = !DILocalVariable(name: "dir", scope: !27, file: !28, line: 28, type: !8)
!137 = !DILocalVariable(name: "tmp0", scope: !27, file: !28, line: 29, type: !8)
!138 = !DILocalVariable(name: "tmp1", scope: !27, file: !28, line: 30, type: !8)
!139 = !DILocalVariable(name: "tmp2", scope: !27, file: !28, line: 31, type: !8)
!140 = !DILocalVariable(name: "tmp3", scope: !27, file: !28, line: 32, type: !8)
!141 = !DILocalVariable(name: "cut", scope: !27, file: !28, line: 33, type: !142)
!142 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !88, size: 32)
!143 = !DILocalVariable(name: "frozen", scope: !27, file: !28, line: 34, type: !37)
!144 = !DILocalVariable(name: "cam", scope: !27, file: !28, line: 35, type: !145)
!145 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 32)
!146 = !DILocalVariable(name: "refreshed", scope: !27, file: !28, line: 36, type: !37)
!147 = !DILocalVariable(name: "usedOpp", scope: !27, file: !28, line: 37, type: !37)
!148 = !DILocalVariable(name: "usedMid", scope: !27, file: !28, line: 38, type: !37)
!149 = !DILocalVariable(name: "t", scope: !27, file: !28, line: 39, type: !3)
!150 = !DILocalVariable(name: "node", scope: !27, file: !28, line: 40, type: !37)
!151 = !DILocalVariable(name: "other", scope: !27, file: !28, line: 41, type: !37)
!152 = !DILocalVariable(name: "id", scope: !27, file: !28, line: 42, type: !37)
!153 = !DILocalVariable(name: "eps", scope: !27, file: !28, line: 43, type: !3)
!154 = !DILocalVariable(name: "yaw", scope: !27, file: !28, line: 44, type: !3)
!155 = !DILocalVariable(name: "pitch", scope: !27, file: !28, line: 45, type: !3)
!156 = !DILocalVariable(name: "dist", scope: !27, file: !28, line: 46, type: !3)
!157 = !DILocalVariable(name: "len", scope: !27, file: !28, line: 47, type: !3)
!158 = !DILocalVariable(name: "limit", scope: !27, file: !28, line: 48, type: !3)
!159 = !DILocalVariable(name: "a", scope: !27, file: !28, line: 49, type: !3)
!160 = !DILocalVariable(name: "__r2l1", scope: !161, file: !28, line: 75, type: !129)
!161 = distinct !DILexicalBlock(scope: !162, file: !28, line: 75, column: 14)
!162 = distinct !DILexicalBlock(scope: !163, file: !28, line: 74, column: 21)
!163 = distinct !DILexicalBlock(scope: !164, file: !28, line: 74, column: 13)
!164 = distinct !DILexicalBlock(scope: !165, file: !28, line: 62, column: 20)
!165 = distinct !DILexicalBlock(scope: !27, file: !28, line: 62, column: 9)
!166 = !DILocalVariable(name: "__r2l2", scope: !161, file: !28, line: 75, type: !167)
!167 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!168 = !DILocalVariable(name: "__r2l3", scope: !161, file: !28, line: 75, type: !37)
!169 = !DILocalVariable(name: "__r2l4", scope: !170, file: !28, line: 76, type: !129)
!170 = distinct !DILexicalBlock(scope: !162, file: !28, line: 76, column: 14)
!171 = !DILocalVariable(name: "__r2l5", scope: !170, file: !28, line: 76, type: !167)
!172 = !DILocalVariable(name: "__r2l6", scope: !170, file: !28, line: 76, type: !37)
!173 = !DILocalVariable(name: "__r2l7", scope: !174, file: !28, line: 101, type: !129)
!174 = distinct !DILexicalBlock(scope: !175, file: !28, line: 101, column: 18)
!175 = distinct !DILexicalBlock(scope: !176, file: !28, line: 100, column: 25)
!176 = distinct !DILexicalBlock(scope: !177, file: !28, line: 100, column: 17)
!177 = distinct !DILexicalBlock(scope: !178, file: !28, line: 88, column: 16)
!178 = distinct !DILexicalBlock(scope: !179, file: !28, line: 86, column: 13)
!179 = distinct !DILexicalBlock(scope: !180, file: !28, line: 85, column: 20)
!180 = distinct !DILexicalBlock(scope: !27, file: !28, line: 85, column: 9)
!181 = !DILocalVariable(name: "__r2l8", scope: !174, file: !28, line: 101, type: !167)
!182 = !DILocalVariable(name: "__r2l9", scope: !174, file: !28, line: 101, type: !37)
!183 = !DILocalVariable(name: "__r2l10", scope: !184, file: !28, line: 102, type: !129)
!184 = distinct !DILexicalBlock(scope: !175, file: !28, line: 102, column: 18)
!185 = !DILocalVariable(name: "__r2l11", scope: !184, file: !28, line: 102, type: !167)
!186 = !DILocalVariable(name: "__r2l12", scope: !184, file: !28, line: 102, type: !37)
!187 = !DILocalVariable(name: "__r2l13", scope: !188, file: !28, line: 124, type: !129)
!188 = distinct !DILexicalBlock(scope: !189, file: !28, line: 124, column: 14)
!189 = distinct !DILexicalBlock(scope: !190, file: !28, line: 123, column: 21)
!190 = distinct !DILexicalBlock(scope: !191, file: !28, line: 123, column: 13)
!191 = distinct !DILexicalBlock(scope: !192, file: !28, line: 113, column: 20)
!192 = distinct !DILexicalBlock(scope: !27, file: !28, line: 113, column: 9)
!193 = !DILocalVariable(name: "__r2l14", scope: !188, file: !28, line: 124, type: !167)
!194 = !DILocalVariable(name: "__r2l15", scope: !188, file: !28, line: 124, type: !37)
!195 = !DILocalVariable(name: "__r2l16", scope: !196, file: !28, line: 125, type: !129)
!196 = distinct !DILexicalBlock(scope: !189, file: !28, line: 125, column: 14)
!197 = !DILocalVariable(name: "__r2l17", scope: !196, file: !28, line: 125, type: !167)
!198 = !DILocalVariable(name: "__r2l18", scope: !196, file: !28, line: 125, type: !37)
!199 = !DILocalVariable(name: "__r2l19", scope: !200, file: !28, line: 147, type: !129)
!200 = distinct !DILexicalBlock(scope: !201, file: !28, line: 147, column: 18)
!201 = distinct !DILexicalBlock(scope: !202, file: !28, line: 146, column: 25)
!202 = distinct !DILexicalBlock(scope: !203, file: !28, line: 146, column: 17)
!203 = distinct !DILexicalBlock(scope: !204, file: !28, line: 136, column: 16)
!204 = distinct !DILexicalBlock(scope: !205, file: !28, line: 134, column: 13)
!205 = distinct !DILexicalBlock(scope: !206, file: !28, line: 133, column: 20)
!206 = distinct !DILexicalBlock(scope: !27, file: !28, line: 133, column: 9)
!207 = !DILocalVariable(name: "__r2l20", scope: !200, file: !28, line: 147, type: !167)
!208 = !DILocalVariable(name: "__r2l21", scope: !200, file: !28, line: 147, type: !37)
!209 = !DILocalVariable(name: "__r2l22", scope: !210, file: !28, line: 148, type: !129)
!210 = distinct !DILexicalBlock(scope: !201, file: !28, line: 148, column: 18)
!211 = !DILocalVariable(name: "__r2l23", scope: !210, file: !28, line: 148, type: !167)
!212 = !DILocalVariable(name: "__r2l24", scope: !210, file: !28, line: 148, type: !37)
!213 = !DILocalVariable(name: "__r2l25", scope: !214, file: !28, line: 158, type: !7)
!214 = distinct !DILexicalBlock(scope: !215, file: !28, line: 158, column: 14)
!215 = distinct !DILexicalBlock(scope: !216, file: !28, line: 157, column: 22)
!216 = distinct !DILexicalBlock(scope: !217, file: !28, line: 157, column: 13)
!217 = distinct !DILexicalBlock(scope: !218, file: !28, line: 156, column: 20)
!218 = distinct !DILexicalBlock(scope: !27, file: !28, line: 156, column: 9)
!219 = !DILocalVariable(name: "__r2l26", scope: !214, file: !28, line: 158, type: !7)
!220 = !DILocalVariable(name: "__r2l27", scope: !221, file: !28, line: 160, type: !7)
!221 = distinct !DILexicalBlock(scope: !222, file: !28, line: 160, column: 14)
!222 = distinct !DILexicalBlock(scope: !223, file: !28, line: 159, column: 29)
!223 = distinct !DILexicalBlock(scope: !216, file: !28, line: 159, column: 20)
!224 = !DILocalVariable(name: "__r2l28", scope: !221, file: !28, line: 160, type: !129)
!225 = !DILocalVariable(name: "__r2l29", scope: !226, file: !28, line: 161, type: !7)
!226 = distinct !DILexicalBlock(scope: !222, file: !28, line: 161, column: 14)
!227 = !DILocalVariable(name: "__r2l30", scope: !226, file: !28, line: 161, type: !129)
!228 = !DILocalVariable(name: "__r2l31", scope: !229, file: !28, line: 164, type: !7)
!229 = distinct !DILexicalBlock(scope: !230, file: !28, line: 164, column: 14)
!230 = distinct !DILexicalBlock(scope: !223, file: !28, line: 163, column: 16)
!231 = !DILocalVariable(name: "__r2l32", scope: !229, file: !28, line: 164, type: !7)
!232 = !DILocalVariable(name: "__r2l33", scope: !233, file: !28, line: 217, type: !7)
!233 = distinct !DILexicalBlock(scope: !234, file: !28, line: 217, column: 10)
!234 = distinct !DILexicalBlock(scope: !235, file: !28, line: 216, column: 29)
!235 = distinct !DILexicalBlock(scope: !27, file: !28, line: 216, column: 9)
!236 = !DILocalVariable(name: "__r2l34", scope: !233, file: !28, line: 217, type: !129)
!237 = !DILocalVariable(name: "__r2l35", scope: !233, file: !28, line: 217, type: !129)
!238 = !DILocalVariable(name: "__r2l36", scope: !239, file: !28, line: 221, type: !3)
!239 = distinct !DILexicalBlock(scope: !240, file: !28, line: 221, column: 30)
!240 = distinct !DILexicalBlock(scope: !241, file: !28, line: 218, column: 97)
!241 = distinct !DILexicalBlock(scope: !234, file: !28, line: 218, column: 13)
!242 = !DILocalVariable(name: "__r2l37", scope: !239, file: !28, line: 221, type: !3)
!243 = !DILocalVariable(name: "__r2l38", scope: !239, file: !28, line: 221, type: !3)
!244 = distinct !DIAssignID()
!245 = !DILocation(line: 0, scope: !27)
!246 = distinct !DIAssignID()
!247 = distinct !DIAssignID()
!248 = distinct !DIAssignID()
!249 = distinct !DIAssignID()
!250 = distinct !DIAssignID()
!251 = !DILocation(line: 27, column: 5, scope: !27)
!252 = !DILocation(line: 28, column: 5, scope: !27)
!253 = !DILocation(line: 29, column: 5, scope: !27)
!254 = !DILocation(line: 30, column: 5, scope: !27)
!255 = !DILocation(line: 31, column: 5, scope: !27)
!256 = !DILocation(line: 32, column: 5, scope: !27)
!257 = !DILocation(line: 33, column: 44, scope: !27, atomGroup: 1, atomRank: 3)
!258 = !DILocation(line: 33, column: 38, scope: !27, atomGroup: 1, atomRank: 2)
!259 = !DILocation(line: 51, column: 14, scope: !27, atomGroup: 2, atomRank: 2)
!260 = !DILocation(line: 52, column: 17, scope: !27, atomGroup: 3, atomRank: 3)
!261 = !DILocation(line: 57, column: 14, scope: !262)
!262 = distinct !DILexicalBlock(scope: !27, file: !28, line: 57, column: 9)
!263 = !DILocation(line: 57, column: 20, scope: !262, atomGroup: 8, atomRank: 2)
!264 = !DILocation(line: 57, column: 20, scope: !262, atomGroup: 8, atomRank: 1)
!265 = !DILocation(line: 58, column: 39, scope: !266)
!266 = distinct !DILexicalBlock(scope: !262, file: !28, line: 57, column: 25)
!267 = !DILocation(line: 58, column: 29, scope: !266)
!268 = !DILocation(line: 58, column: 47, scope: !266)
!269 = !DILocation(line: 58, column: 45, scope: !266)
!270 = !DILocation(line: 58, column: 27, scope: !266, atomGroup: 9, atomRank: 2)
!271 = !DILocation(line: 59, column: 5, scope: !266)
!272 = !DILocation(line: 61, column: 17, scope: !27)
!273 = !DILocation(line: 61, column: 17, scope: !27, atomGroup: 10, atomRank: 2)
!274 = !DILocation(line: 62, column: 14, scope: !165, atomGroup: 11, atomRank: 2)
!275 = !DILocation(line: 62, column: 14, scope: !165, atomGroup: 11, atomRank: 1)
!276 = !DILocation(line: 64, column: 18, scope: !277, atomGroup: 13, atomRank: 2)
!277 = distinct !DILexicalBlock(scope: !164, file: !28, line: 64, column: 13)
!278 = !DILocation(line: 64, column: 18, scope: !277, atomGroup: 13, atomRank: 1)
!279 = !DILocation(line: 66, column: 18, scope: !280, atomGroup: 15, atomRank: 2)
!280 = distinct !DILexicalBlock(scope: !277, file: !28, line: 64, column: 32)
!281 = !DILocation(line: 68, column: 9, scope: !280)
!282 = !DILocation(line: 68, column: 25, scope: !283, atomGroup: 17, atomRank: 2)
!283 = distinct !DILexicalBlock(scope: !277, file: !28, line: 68, column: 20)
!284 = !DILocation(line: 68, column: 25, scope: !283, atomGroup: 17, atomRank: 1)
!285 = !DILocation(line: 72, column: 23, scope: !286)
!286 = distinct !DILexicalBlock(scope: !283, file: !28, line: 71, column: 16)
!287 = !DILocation(line: 72, column: 23, scope: !286, atomGroup: 20, atomRank: 2)
!288 = !DILocation(line: 0, scope: !277)
!289 = !DILocation(line: 74, column: 16, scope: !163, atomGroup: 21, atomRank: 2)
!290 = !DILocation(line: 74, column: 16, scope: !163, atomGroup: 21, atomRank: 1)
!291 = !DILocation(line: 0, scope: !161)
!292 = !DILocation(line: 75, column: 73, scope: !161, atomGroup: 23, atomRank: 2)
!293 = !DILocation(line: 75, column: 225, scope: !161)
!294 = !DILocation(line: 75, column: 232, scope: !161)
!295 = !DILocation(line: 75, column: 218, scope: !161)
!296 = !DILocation(line: 75, column: 110, scope: !161)
!297 = !DILocation(line: 75, column: 301, scope: !161)
!298 = !DILocation(line: 75, column: 301, scope: !161, atomGroup: 24, atomRank: 2)
!299 = !DILocation(line: 75, column: 309, scope: !161)
!300 = !DILocation(line: 0, scope: !170)
!301 = !DILocation(line: 76, column: 141, scope: !170)
!302 = !DILocation(line: 76, column: 148, scope: !170)
!303 = !DILocation(line: 76, column: 134, scope: !170, atomGroup: 29, atomRank: 1)
!304 = !DILocation(line: 76, column: 110, scope: !170)
!305 = !DILocation(line: 76, column: 301, scope: !170)
!306 = !DILocation(line: 76, column: 301, scope: !170, atomGroup: 28, atomRank: 2)
!307 = !DILocation(line: 76, column: 309, scope: !170)
!308 = !DILocation(line: 77, column: 29, scope: !162)
!309 = !DILocation(line: 77, column: 23, scope: !162)
!310 = !DILocation(line: 77, column: 13, scope: !162)
!311 = !DILocation(line: 78, column: 9, scope: !162)
!312 = !DILocation(line: 78, column: 27, scope: !313, atomGroup: 30, atomRank: 2)
!313 = distinct !DILexicalBlock(scope: !163, file: !28, line: 78, column: 20)
!314 = !DILocation(line: 78, column: 32, scope: !313, atomGroup: 30, atomRank: 1)
!315 = !DILocation(line: 79, column: 44, scope: !316)
!316 = distinct !DILexicalBlock(scope: !313, file: !28, line: 78, column: 47)
!317 = !DILocation(line: 79, column: 50, scope: !316)
!318 = !DILocation(line: 79, column: 70, scope: !316)
!319 = !DILocation(line: 79, column: 64, scope: !316)
!320 = !DILocation(line: 79, column: 13, scope: !316)
!321 = !DILocation(line: 80, column: 9, scope: !316)
!322 = !DILocation(line: 56, column: 13, scope: !27, atomGroup: 7, atomRank: 1)
!323 = !DILocation(line: 84, column: 17, scope: !27)
!324 = !DILocation(line: 84, column: 17, scope: !27, atomGroup: 33, atomRank: 2)
!325 = !DILocation(line: 85, column: 14, scope: !180, atomGroup: 34, atomRank: 2)
!326 = !DILocation(line: 85, column: 14, scope: !180, atomGroup: 34, atomRank: 1)
!327 = !DILocation(line: 86, column: 18, scope: !178)
!328 = !DILocation(line: 86, column: 24, scope: !178, atomGroup: 35, atomRank: 2)
!329 = !DILocation(line: 86, column: 24, scope: !178, atomGroup: 35, atomRank: 1)
!330 = !DILocation(line: 87, column: 34, scope: !331)
!331 = distinct !DILexicalBlock(scope: !178, file: !28, line: 86, column: 33)
!332 = !DILocation(line: 87, column: 28, scope: !331)
!333 = !DILocation(line: 87, column: 13, scope: !331)
!334 = !DILocation(line: 88, column: 9, scope: !331)
!335 = !DILocation(line: 90, column: 22, scope: !336, atomGroup: 37, atomRank: 2)
!336 = distinct !DILexicalBlock(scope: !177, file: !28, line: 90, column: 17)
!337 = !DILocation(line: 90, column: 22, scope: !336, atomGroup: 37, atomRank: 1)
!338 = !DILocation(line: 92, column: 22, scope: !339, atomGroup: 39, atomRank: 2)
!339 = distinct !DILexicalBlock(scope: !336, file: !28, line: 90, column: 36)
!340 = !DILocation(line: 94, column: 13, scope: !339)
!341 = !DILocation(line: 94, column: 29, scope: !342, atomGroup: 41, atomRank: 2)
!342 = distinct !DILexicalBlock(scope: !336, file: !28, line: 94, column: 24)
!343 = !DILocation(line: 94, column: 29, scope: !342, atomGroup: 41, atomRank: 1)
!344 = !DILocation(line: 98, column: 27, scope: !345)
!345 = distinct !DILexicalBlock(scope: !342, file: !28, line: 97, column: 20)
!346 = !DILocation(line: 98, column: 27, scope: !345, atomGroup: 44, atomRank: 2)
!347 = !DILocation(line: 0, scope: !336)
!348 = !DILocation(line: 100, column: 20, scope: !176, atomGroup: 45, atomRank: 2)
!349 = !DILocation(line: 100, column: 20, scope: !176, atomGroup: 45, atomRank: 1)
!350 = !DILocation(line: 0, scope: !174)
!351 = !DILocation(line: 101, column: 77, scope: !174, atomGroup: 47, atomRank: 2)
!352 = !DILocation(line: 101, column: 229, scope: !174)
!353 = !DILocation(line: 101, column: 236, scope: !174)
!354 = !DILocation(line: 101, column: 222, scope: !174)
!355 = !DILocation(line: 101, column: 114, scope: !174)
!356 = !DILocation(line: 101, column: 305, scope: !174)
!357 = !DILocation(line: 101, column: 305, scope: !174, atomGroup: 48, atomRank: 2)
!358 = !DILocation(line: 101, column: 313, scope: !174)
!359 = !DILocation(line: 0, scope: !184)
!360 = !DILocation(line: 102, column: 148, scope: !184)
!361 = !DILocation(line: 102, column: 155, scope: !184)
!362 = !DILocation(line: 102, column: 141, scope: !184, atomGroup: 53, atomRank: 1)
!363 = !DILocation(line: 102, column: 117, scope: !184)
!364 = !DILocation(line: 102, column: 308, scope: !184)
!365 = !DILocation(line: 102, column: 308, scope: !184, atomGroup: 52, atomRank: 2)
!366 = !DILocation(line: 102, column: 316, scope: !184)
!367 = !DILocation(line: 103, column: 17, scope: !175)
!368 = !DILocation(line: 104, column: 13, scope: !175)
!369 = !DILocation(line: 104, column: 31, scope: !370, atomGroup: 54, atomRank: 2)
!370 = distinct !DILexicalBlock(scope: !176, file: !28, line: 104, column: 24)
!371 = !DILocation(line: 104, column: 36, scope: !370, atomGroup: 54, atomRank: 1)
!372 = !DILocation(line: 105, column: 48, scope: !373)
!373 = distinct !DILexicalBlock(scope: !370, file: !28, line: 104, column: 51)
!374 = !DILocation(line: 105, column: 54, scope: !373)
!375 = !DILocation(line: 105, column: 17, scope: !373)
!376 = !DILocation(line: 106, column: 13, scope: !373)
!377 = !DILocation(line: 107, column: 28, scope: !177)
!378 = !DILocation(line: 107, column: 22, scope: !177)
!379 = !DILocation(line: 107, column: 52, scope: !177)
!380 = !DILocation(line: 107, column: 46, scope: !177)
!381 = !DILocation(line: 107, column: 13, scope: !177)
!382 = !DILocation(line: 65, column: 21, scope: !280, atomGroup: 14, atomRank: 1)
!383 = !DILocation(line: 112, column: 17, scope: !27)
!384 = !DILocation(line: 112, column: 17, scope: !27, atomGroup: 57, atomRank: 2)
!385 = !DILocation(line: 113, column: 14, scope: !192, atomGroup: 58, atomRank: 2)
!386 = !DILocation(line: 113, column: 14, scope: !192, atomGroup: 58, atomRank: 1)
!387 = !DILocation(line: 115, column: 18, scope: !388, atomGroup: 60, atomRank: 2)
!388 = distinct !DILexicalBlock(scope: !191, file: !28, line: 115, column: 13)
!389 = !DILocation(line: 115, column: 18, scope: !388, atomGroup: 60, atomRank: 1)
!390 = !DILocation(line: 116, column: 18, scope: !391, atomGroup: 61, atomRank: 2)
!391 = distinct !DILexicalBlock(scope: !388, file: !28, line: 115, column: 32)
!392 = !DILocation(line: 118, column: 9, scope: !391)
!393 = !DILocation(line: 118, column: 25, scope: !394, atomGroup: 63, atomRank: 2)
!394 = distinct !DILexicalBlock(scope: !388, file: !28, line: 118, column: 20)
!395 = !DILocation(line: 118, column: 25, scope: !394, atomGroup: 63, atomRank: 1)
!396 = !DILocation(line: 121, column: 23, scope: !397)
!397 = distinct !DILexicalBlock(scope: !394, file: !28, line: 120, column: 16)
!398 = !DILocation(line: 121, column: 23, scope: !397, atomGroup: 65, atomRank: 2)
!399 = !DILocation(line: 0, scope: !388)
!400 = !DILocation(line: 123, column: 16, scope: !190, atomGroup: 66, atomRank: 2)
!401 = !DILocation(line: 123, column: 16, scope: !190, atomGroup: 66, atomRank: 1)
!402 = !DILocation(line: 0, scope: !188)
!403 = !DILocation(line: 124, column: 75, scope: !188, atomGroup: 68, atomRank: 2)
!404 = !DILocation(line: 124, column: 228, scope: !188)
!405 = !DILocation(line: 124, column: 235, scope: !188)
!406 = !DILocation(line: 124, column: 221, scope: !188)
!407 = !DILocation(line: 124, column: 113, scope: !188)
!408 = !DILocation(line: 124, column: 304, scope: !188)
!409 = !DILocation(line: 124, column: 304, scope: !188, atomGroup: 69, atomRank: 2)
!410 = !DILocation(line: 124, column: 312, scope: !188)
!411 = !DILocation(line: 0, scope: !196)
!412 = !DILocation(line: 125, column: 144, scope: !196)
!413 = !DILocation(line: 125, column: 151, scope: !196)
!414 = !DILocation(line: 125, column: 137, scope: !196, atomGroup: 74, atomRank: 1)
!415 = !DILocation(line: 125, column: 113, scope: !196)
!416 = !DILocation(line: 125, column: 304, scope: !196)
!417 = !DILocation(line: 125, column: 304, scope: !196, atomGroup: 73, atomRank: 2)
!418 = !DILocation(line: 125, column: 312, scope: !196)
!419 = !DILocation(line: 126, column: 29, scope: !189)
!420 = !DILocation(line: 126, column: 23, scope: !189)
!421 = !DILocation(line: 126, column: 13, scope: !189)
!422 = !DILocation(line: 127, column: 9, scope: !189)
!423 = !DILocation(line: 127, column: 27, scope: !424, atomGroup: 75, atomRank: 2)
!424 = distinct !DILexicalBlock(scope: !190, file: !28, line: 127, column: 20)
!425 = !DILocation(line: 127, column: 32, scope: !424, atomGroup: 75, atomRank: 1)
!426 = !DILocation(line: 128, column: 44, scope: !427)
!427 = distinct !DILexicalBlock(scope: !424, file: !28, line: 127, column: 47)
!428 = !DILocation(line: 128, column: 64, scope: !427)
!429 = !DILocation(line: 128, column: 58, scope: !427)
!430 = !DILocation(line: 128, column: 13, scope: !427)
!431 = !DILocation(line: 129, column: 9, scope: !427)
!432 = !DILocation(line: 132, column: 17, scope: !27)
!433 = !DILocation(line: 132, column: 17, scope: !27, atomGroup: 77, atomRank: 2)
!434 = !DILocation(line: 133, column: 14, scope: !206, atomGroup: 78, atomRank: 2)
!435 = !DILocation(line: 133, column: 14, scope: !206, atomGroup: 78, atomRank: 1)
!436 = !DILocation(line: 134, column: 18, scope: !204)
!437 = !DILocation(line: 134, column: 24, scope: !204, atomGroup: 79, atomRank: 2)
!438 = !DILocation(line: 134, column: 24, scope: !204, atomGroup: 79, atomRank: 1)
!439 = !DILocation(line: 135, column: 34, scope: !440)
!440 = distinct !DILexicalBlock(scope: !204, file: !28, line: 134, column: 33)
!441 = !DILocation(line: 135, column: 28, scope: !440)
!442 = !DILocation(line: 135, column: 13, scope: !440)
!443 = !DILocation(line: 136, column: 9, scope: !440)
!444 = !DILocation(line: 138, column: 22, scope: !445, atomGroup: 81, atomRank: 2)
!445 = distinct !DILexicalBlock(scope: !203, file: !28, line: 138, column: 17)
!446 = !DILocation(line: 138, column: 22, scope: !445, atomGroup: 81, atomRank: 1)
!447 = !DILocation(line: 139, column: 22, scope: !448, atomGroup: 82, atomRank: 2)
!448 = distinct !DILexicalBlock(scope: !445, file: !28, line: 138, column: 36)
!449 = !DILocation(line: 141, column: 13, scope: !448)
!450 = !DILocation(line: 141, column: 29, scope: !451, atomGroup: 84, atomRank: 2)
!451 = distinct !DILexicalBlock(scope: !445, file: !28, line: 141, column: 24)
!452 = !DILocation(line: 141, column: 29, scope: !451, atomGroup: 84, atomRank: 1)
!453 = !DILocation(line: 144, column: 27, scope: !454)
!454 = distinct !DILexicalBlock(scope: !451, file: !28, line: 143, column: 20)
!455 = !DILocation(line: 144, column: 27, scope: !454, atomGroup: 86, atomRank: 2)
!456 = !DILocation(line: 0, scope: !445)
!457 = !DILocation(line: 146, column: 20, scope: !202, atomGroup: 87, atomRank: 2)
!458 = !DILocation(line: 146, column: 20, scope: !202, atomGroup: 87, atomRank: 1)
!459 = !DILocation(line: 0, scope: !200)
!460 = !DILocation(line: 147, column: 79, scope: !200, atomGroup: 89, atomRank: 2)
!461 = !DILocation(line: 147, column: 232, scope: !200)
!462 = !DILocation(line: 147, column: 239, scope: !200)
!463 = !DILocation(line: 147, column: 225, scope: !200)
!464 = !DILocation(line: 147, column: 117, scope: !200)
!465 = !DILocation(line: 147, column: 308, scope: !200)
!466 = !DILocation(line: 147, column: 308, scope: !200, atomGroup: 90, atomRank: 2)
!467 = !DILocation(line: 147, column: 316, scope: !200)
!468 = !DILocation(line: 0, scope: !210)
!469 = !DILocation(line: 148, column: 148, scope: !210)
!470 = !DILocation(line: 148, column: 155, scope: !210)
!471 = !DILocation(line: 148, column: 141, scope: !210, atomGroup: 95, atomRank: 1)
!472 = !DILocation(line: 148, column: 117, scope: !210)
!473 = !DILocation(line: 148, column: 308, scope: !210)
!474 = !DILocation(line: 148, column: 308, scope: !210, atomGroup: 94, atomRank: 2)
!475 = !DILocation(line: 148, column: 316, scope: !210)
!476 = !DILocation(line: 149, column: 17, scope: !201)
!477 = !DILocation(line: 150, column: 13, scope: !201)
!478 = !DILocation(line: 150, column: 31, scope: !479, atomGroup: 96, atomRank: 2)
!479 = distinct !DILexicalBlock(scope: !202, file: !28, line: 150, column: 24)
!480 = !DILocation(line: 150, column: 36, scope: !479, atomGroup: 96, atomRank: 1)
!481 = !DILocation(line: 151, column: 48, scope: !482)
!482 = distinct !DILexicalBlock(scope: !479, file: !28, line: 150, column: 51)
!483 = !DILocation(line: 151, column: 17, scope: !482)
!484 = !DILocation(line: 152, column: 13, scope: !482)
!485 = !DILocation(line: 153, column: 28, scope: !203)
!486 = !DILocation(line: 153, column: 22, scope: !203)
!487 = !DILocation(line: 153, column: 52, scope: !203)
!488 = !DILocation(line: 153, column: 46, scope: !203)
!489 = !DILocation(line: 153, column: 13, scope: !203)
!490 = !DILocation(line: 156, column: 9, scope: !218, atomGroup: 98, atomRank: 2)
!491 = !DILocation(line: 156, column: 9, scope: !218, atomGroup: 98, atomRank: 1)
!492 = !DILocation(line: 157, column: 13, scope: !216, atomGroup: 99, atomRank: 2)
!493 = !DILocation(line: 157, column: 13, scope: !216, atomGroup: 99, atomRank: 1)
!494 = !DILocation(line: 158, column: 104, scope: !214)
!495 = !DILocation(line: 158, column: 82, scope: !214)
!496 = !DILocation(line: 158, column: 39, scope: !214)
!497 = !DILocation(line: 158, column: 39, scope: !214, atomGroup: 100, atomRank: 2)
!498 = !DILocation(line: 0, scope: !214)
!499 = !DILocation(line: 158, column: 163, scope: !214, atomGroup: 101, atomRank: 2)
!500 = !DILocation(line: 158, column: 180, scope: !214)
!501 = !DILocation(line: 158, column: 189, scope: !214)
!502 = !DILocation(line: 158, column: 170, scope: !214)
!503 = !DILocation(line: 159, column: 9, scope: !215)
!504 = !DILocation(line: 159, column: 20, scope: !223, atomGroup: 102, atomRank: 2)
!505 = !DILocation(line: 159, column: 20, scope: !223, atomGroup: 102, atomRank: 1)
!506 = !DILocation(line: 160, column: 104, scope: !221)
!507 = !DILocation(line: 160, column: 82, scope: !221)
!508 = !DILocation(line: 160, column: 39, scope: !221)
!509 = !DILocation(line: 160, column: 39, scope: !221, atomGroup: 103, atomRank: 2)
!510 = !DILocation(line: 0, scope: !221)
!511 = !DILocation(line: 160, column: 184, scope: !221)
!512 = !DILocation(line: 160, column: 165, scope: !221)
!513 = !DILocation(line: 161, column: 104, scope: !226)
!514 = !DILocation(line: 161, column: 82, scope: !226)
!515 = !DILocation(line: 161, column: 39, scope: !226)
!516 = !DILocation(line: 161, column: 39, scope: !226, atomGroup: 105, atomRank: 2)
!517 = !DILocation(line: 0, scope: !226)
!518 = !DILocation(line: 161, column: 185, scope: !226)
!519 = !DILocation(line: 161, column: 166, scope: !226)
!520 = !DILocation(line: 162, column: 29, scope: !222)
!521 = !DILocation(line: 162, column: 23, scope: !222)
!522 = !DILocation(line: 162, column: 13, scope: !222)
!523 = !DILocation(line: 163, column: 9, scope: !222)
!524 = !DILocation(line: 164, column: 104, scope: !229)
!525 = !DILocation(line: 164, column: 82, scope: !229)
!526 = !DILocation(line: 164, column: 39, scope: !229)
!527 = !DILocation(line: 164, column: 39, scope: !229, atomGroup: 107, atomRank: 2)
!528 = !DILocation(line: 0, scope: !229)
!529 = !DILocation(line: 164, column: 164, scope: !229, atomGroup: 108, atomRank: 2)
!530 = !DILocation(line: 164, column: 181, scope: !229)
!531 = !DILocation(line: 164, column: 190, scope: !229)
!532 = !DILocation(line: 164, column: 171, scope: !229)
!533 = !DILocation(line: 166, column: 30, scope: !217)
!534 = !DILocation(line: 166, column: 24, scope: !217)
!535 = !DILocation(line: 166, column: 9, scope: !217)
!536 = !DILocation(line: 167, column: 5, scope: !217)
!537 = !DILocation(line: 170, column: 27, scope: !27)
!538 = !DILocation(line: 170, column: 21, scope: !27)
!539 = !DILocation(line: 170, column: 5, scope: !27)
!540 = !DILocation(line: 171, column: 25, scope: !27)
!541 = !DILocation(line: 171, column: 19, scope: !27)
!542 = !DILocation(line: 171, column: 5, scope: !27)
!543 = !DILocation(line: 172, column: 30, scope: !27)
!544 = !DILocation(line: 172, column: 24, scope: !27)
!545 = !DILocation(line: 172, column: 5, scope: !27)
!546 = !DILocation(line: 173, column: 28, scope: !27)
!547 = !DILocation(line: 173, column: 22, scope: !27)
!548 = !DILocation(line: 173, column: 5, scope: !27)
!549 = !DILocation(line: 174, column: 29, scope: !27)
!550 = !DILocation(line: 174, column: 23, scope: !27)
!551 = !DILocation(line: 174, column: 5, scope: !27)
!552 = !DILocation(line: 175, column: 27, scope: !27)
!553 = !DILocation(line: 175, column: 21, scope: !27)
!554 = !DILocation(line: 175, column: 5, scope: !27)
!555 = !DILocation(line: 176, column: 16, scope: !27)
!556 = !DILocation(line: 176, column: 28, scope: !27)
!557 = !DILocation(line: 176, column: 38, scope: !27)
!558 = !DILocation(line: 176, column: 21, scope: !27, atomGroup: 110, atomRank: 2)
!559 = !DILocation(line: 177, column: 20, scope: !27)
!560 = !DILocation(line: 177, column: 32, scope: !27)
!561 = !DILocation(line: 177, column: 42, scope: !27)
!562 = !DILocation(line: 177, column: 25, scope: !27)
!563 = !DILocation(line: 177, column: 13, scope: !27, atomGroup: 111, atomRank: 2)
!564 = !DILocation(line: 178, column: 17, scope: !27)
!565 = !DILocation(line: 178, column: 29, scope: !27)
!566 = !DILocation(line: 178, column: 39, scope: !27)
!567 = !DILocation(line: 178, column: 22, scope: !27, atomGroup: 112, atomRank: 2)
!568 = !DILocation(line: 179, column: 13, scope: !27)
!569 = !DILocation(line: 179, column: 32, scope: !27)
!570 = !DILocation(line: 179, column: 30, scope: !27, atomGroup: 113, atomRank: 2)
!571 = !DILocation(line: 179, column: 11, scope: !27, atomGroup: 113, atomRank: 1)
!572 = distinct !DIAssignID()
!573 = !DILocation(line: 180, column: 13, scope: !27, atomGroup: 114, atomRank: 2)
!574 = !DILocation(line: 180, column: 9, scope: !27)
!575 = !DILocation(line: 180, column: 11, scope: !27, atomGroup: 114, atomRank: 1)
!576 = distinct !DIAssignID()
!577 = !DILocation(line: 181, column: 13, scope: !27)
!578 = !DILocation(line: 181, column: 32, scope: !27)
!579 = !DILocation(line: 181, column: 30, scope: !27, atomGroup: 115, atomRank: 2)
!580 = !DILocation(line: 181, column: 9, scope: !27)
!581 = !DILocation(line: 181, column: 11, scope: !27, atomGroup: 115, atomRank: 1)
!582 = distinct !DIAssignID()
!583 = !DILocation(line: 182, column: 5, scope: !27)
!584 = !DILocation(line: 183, column: 5, scope: !27)
!585 = !DILocation(line: 184, column: 5, scope: !27)
!586 = !DILocation(line: 185, column: 5, scope: !27)
!587 = !DILocation(line: 186, column: 11, scope: !27, atomGroup: 116, atomRank: 2)
!588 = !DILocation(line: 187, column: 13, scope: !589, atomGroup: 117, atomRank: 2)
!589 = distinct !DILexicalBlock(scope: !27, file: !28, line: 187, column: 9)
!590 = !DILocation(line: 187, column: 13, scope: !589, atomGroup: 117, atomRank: 1)
!591 = !DILocation(line: 188, column: 46, scope: !592)
!592 = distinct !DILexicalBlock(scope: !589, file: !28, line: 187, column: 20)
!593 = !DILocation(line: 188, column: 9, scope: !592)
!594 = !DILocation(line: 189, column: 9, scope: !592)
!595 = !DILocation(line: 190, column: 34, scope: !592)
!596 = !DILocation(line: 190, column: 29, scope: !592)
!597 = !DILocation(line: 190, column: 18, scope: !592, atomGroup: 118, atomRank: 2)
!598 = !DILocation(line: 190, column: 16, scope: !592, atomGroup: 118, atomRank: 1)
!599 = !DILocation(line: 191, column: 33, scope: !600)
!600 = distinct !DILexicalBlock(scope: !592, file: !28, line: 191, column: 13)
!601 = !DILocation(line: 191, column: 13, scope: !600)
!602 = !DILocation(line: 191, column: 36, scope: !600, atomGroup: 119, atomRank: 2)
!603 = !DILocation(line: 194, column: 45, scope: !604)
!604 = distinct !DILexicalBlock(scope: !600, file: !28, line: 193, column: 16)
!605 = !DILocation(line: 191, column: 42, scope: !600, atomGroup: 119, atomRank: 1)
!606 = !DILocation(line: 194, column: 22, scope: !604, atomGroup: 122, atomRank: 2)
!607 = !DILocation(line: 0, scope: !600)
!608 = !DILocation(line: 198, column: 14, scope: !609)
!609 = distinct !DILexicalBlock(scope: !27, file: !28, line: 198, column: 9)
!610 = !DILocation(line: 198, column: 20, scope: !609)
!611 = !DILocation(line: 198, column: 20, scope: !609, atomGroup: 123, atomRank: 2)
!612 = !DILocation(line: 198, column: 20, scope: !609, atomGroup: 123, atomRank: 1)
!613 = !DILocation(line: 199, column: 9, scope: !614)
!614 = distinct !DILexicalBlock(scope: !609, file: !28, line: 198, column: 29)
!615 = !DILocation(line: 201, column: 14, scope: !616)
!616 = distinct !DILexicalBlock(scope: !27, file: !28, line: 201, column: 9)
!617 = !DILocation(line: 200, column: 5, scope: !614)
!618 = !DILocation(line: 201, column: 20, scope: !616)
!619 = !DILocation(line: 201, column: 20, scope: !616, atomGroup: 124, atomRank: 2)
!620 = !DILocation(line: 201, column: 20, scope: !616, atomGroup: 124, atomRank: 1)
!621 = !DILocation(line: 202, column: 9, scope: !622)
!622 = distinct !DILexicalBlock(scope: !616, file: !28, line: 201, column: 29)
!623 = !DILocation(line: 204, column: 14, scope: !624)
!624 = distinct !DILexicalBlock(scope: !27, file: !28, line: 204, column: 9)
!625 = !DILocation(line: 203, column: 5, scope: !622)
!626 = !DILocation(line: 204, column: 20, scope: !624)
!627 = !DILocation(line: 204, column: 20, scope: !624, atomGroup: 125, atomRank: 2)
!628 = !DILocation(line: 204, column: 20, scope: !624, atomGroup: 125, atomRank: 1)
!629 = !DILocation(line: 205, column: 9, scope: !630)
!630 = distinct !DILexicalBlock(scope: !624, file: !28, line: 204, column: 29)
!631 = !DILocation(line: 206, column: 5, scope: !630)
!632 = !DILocation(line: 207, column: 14, scope: !633)
!633 = distinct !DILexicalBlock(scope: !27, file: !28, line: 207, column: 9)
!634 = !DILocation(line: 207, column: 20, scope: !633, atomGroup: 126, atomRank: 2)
!635 = !DILocation(line: 207, column: 20, scope: !633, atomGroup: 126, atomRank: 1)
!636 = !DILocation(line: 208, column: 19, scope: !637, atomGroup: 127, atomRank: 2)
!637 = distinct !DILexicalBlock(scope: !633, file: !28, line: 207, column: 25)
!638 = !DILocation(line: 208, column: 19, scope: !637, atomGroup: 127, atomRank: 1)
!639 = !DILocation(line: 209, column: 24, scope: !640, atomGroup: 128, atomRank: 2)
!640 = distinct !DILexicalBlock(scope: !637, file: !28, line: 209, column: 13)
!641 = !DILocation(line: 209, column: 29, scope: !640, atomGroup: 128, atomRank: 1)
!642 = !DILocation(line: 209, column: 39, scope: !640)
!643 = !DILocation(line: 209, column: 45, scope: !640)
!644 = !DILocation(line: 209, column: 45, scope: !640, atomGroup: 129, atomRank: 2)
!645 = !DILocation(line: 209, column: 29, scope: !640, atomGroup: 129, atomRank: 1)
!646 = !DILocation(line: 210, column: 28, scope: !647)
!647 = distinct !DILexicalBlock(scope: !648, file: !28, line: 210, column: 17)
!648 = distinct !DILexicalBlock(scope: !640, file: !28, line: 209, column: 55)
!649 = !DILocation(line: 210, column: 28, scope: !647, atomGroup: 130, atomRank: 2)
!650 = !DILocation(line: 210, column: 28, scope: !647, atomGroup: 130, atomRank: 1)
!651 = !DILocation(line: 211, column: 17, scope: !652)
!652 = distinct !DILexicalBlock(scope: !647, file: !28, line: 210, column: 37)
!653 = !DILocation(line: 212, column: 13, scope: !652)
!654 = !DILocation(line: 213, column: 13, scope: !648)
!655 = !DILocation(line: 214, column: 9, scope: !648)
!656 = !DILocation(line: 216, column: 14, scope: !235)
!657 = !DILocation(line: 216, column: 20, scope: !235)
!658 = !DILocation(line: 216, column: 20, scope: !235, atomGroup: 131, atomRank: 2)
!659 = !DILocation(line: 216, column: 20, scope: !235, atomGroup: 131, atomRank: 1)
!660 = !DILocation(line: 0, scope: !233)
!661 = !DILocation(line: 217, column: 71, scope: !233)
!662 = !DILocation(line: 217, column: 129, scope: !233)
!663 = !DILocation(line: 218, column: 50, scope: !241)
!664 = !DILocation(line: 218, column: 29, scope: !241)
!665 = !DILocation(line: 218, column: 27, scope: !241, atomGroup: 135, atomRank: 2)
!666 = !DILocation(line: 218, column: 53, scope: !241, atomGroup: 135, atomRank: 1)
!667 = !DILocation(line: 218, column: 93, scope: !241)
!668 = !DILocation(line: 218, column: 72, scope: !241)
!669 = !DILocation(line: 218, column: 70, scope: !241, atomGroup: 136, atomRank: 2)
!670 = !DILocation(line: 218, column: 53, scope: !241, atomGroup: 136, atomRank: 1)
!671 = !DILocation(line: 219, column: 21, scope: !240, atomGroup: 137, atomRank: 2)
!672 = !DILocation(line: 220, column: 34, scope: !240)
!673 = !DILocation(line: 220, column: 42, scope: !240)
!674 = !DILocation(line: 220, column: 17, scope: !240, atomGroup: 138, atomRank: 2)
!675 = !DILocation(line: 0, scope: !239)
!676 = !DILocation(line: 221, column: 86, scope: !239, atomGroup: 141, atomRank: 2)
!677 = !DILocation(line: 221, column: 141, scope: !239)
!678 = !DILocation(line: 221, column: 162, scope: !239)
!679 = !DILocation(line: 221, column: 139, scope: !239)
!680 = !DILocation(line: 221, column: 119, scope: !239)
!681 = !DILocation(line: 221, column: 118, scope: !239, atomGroup: 142, atomRank: 2)
!682 = !DILocation(line: 221, column: 169, scope: !239, atomGroup: 139, atomRank: 2)
!683 = !DILocation(line: 221, column: 22, scope: !240)
!684 = !DILocation(line: 221, column: 27, scope: !240, atomGroup: 139, atomRank: 1)
!685 = !DILocation(line: 222, column: 9, scope: !240)
!686 = !DILocation(line: 224, column: 5, scope: !27)
!687 = !DILocation(line: 225, column: 1, scope: !27)
!688 = !DILocation(line: 225, column: 1, scope: !27, atomGroup: 143, atomRank: 1)
!689 = !DISubprogram(name: "BtlChar_TestFlag", scope: !690, file: !690, line: 44, type: !691, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!690 = !DIFile(filename: "include/battle/btl_char_cam_int.h", directory: "/src")
!691 = !DISubroutineType(types: !692)
!692 = !{!37, !31, !37}
!693 = !DISubprogram(name: "BtlOpp_GetObjId", scope: !690, file: !690, line: 58, type: !694, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!694 = !DISubroutineType(types: !695)
!695 = !{!37, !31}
!696 = !DISubprogram(name: "BtlChar_Get", scope: !690, file: !690, line: 43, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!697 = !DISubroutineType(types: !698)
!698 = !{!31, !37}
!699 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !690, file: !690, line: 71, type: !700, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!700 = !DISubroutineType(types: !701)
!701 = !{null, !37, !37, !129}
!702 = !DISubprogram(name: "Vec4_Lerp", scope: !690, file: !690, line: 22, type: !703, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!703 = !DISubroutineType(types: !704)
!704 = !{null, !129, !129, !129, !3}
!705 = !DISubprogram(name: "Vec4_SetZeroW1", scope: !690, file: !690, line: 20, type: !706, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!706 = !DISubroutineType(types: !707)
!707 = !{null, !129}
!708 = !DISubprogram(name: "Vec4_Sub", scope: !690, file: !690, line: 16, type: !709, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!709 = !DISubroutineType(types: !710)
!710 = !{null, !129, !129, !129}
!711 = !DISubprogram(name: "BtlOpp_GetObj", scope: !690, file: !690, line: 59, type: !712, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!712 = !DISubroutineType(types: !713)
!713 = !{!714, !31}
!714 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!715 = !DISubprogram(name: "Vec4_Copy", scope: !690, file: !690, line: 14, type: !716, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!716 = !DISubroutineType(types: !717)
!717 = !{null, !129, !129}
!718 = !DISubprogram(name: "BtlChar_GetObj", scope: !690, file: !690, line: 49, type: !712, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!719 = !DISubprogram(name: "Vec4_Scale", scope: !690, file: !690, line: 17, type: !720, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!720 = !DISubroutineType(types: !721)
!721 = !{null, !129, !129, !3}
!722 = !DISubprogram(name: "Vec4_Add", scope: !690, file: !690, line: 15, type: !709, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!723 = !DISubprogram(name: "Mathf_Cos", scope: !690, file: !690, line: 26, type: !724, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!724 = !DISubroutineType(types: !725)
!725 = !{!3, !3}
!726 = !DISubprogram(name: "Mathf_Sin", scope: !690, file: !690, line: 25, type: !724, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!727 = !DISubprogram(name: "Vec4_SetZero", scope: !690, file: !690, line: 21, type: !706, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!728 = !DISubprogram(name: "Vec3_Length", scope: !690, file: !690, line: 19, type: !729, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!729 = !DISubroutineType(types: !730)
!730 = !{!3, !129}
!731 = !DISubprogram(name: "Vec3_Clamp", scope: !690, file: !690, line: 24, type: !732, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!732 = !DISubroutineType(types: !733)
!733 = !{null, !129, !129, !3, !3}
!734 = !DISubprogram(name: "Mathf_Asin", scope: !690, file: !690, line: 28, type: !724, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!735 = !DISubprogram(name: "Port_atan2f", scope: !690, file: !690, line: 10, type: !736, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!736 = !DISubroutineType(types: !737)
!737 = !{!5, !3, !3}
!738 = !DISubprogram(name: "BtlChar_SetFlag", scope: !690, file: !690, line: 45, type: !739, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!739 = !DISubroutineType(types: !740)
!740 = !{null, !31, !37}
!741 = !DISubprogram(name: "ChrCam_EndCut", scope: !33, file: !33, line: 199, type: !742, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!742 = !DISubroutineType(types: !743)
!743 = !{null, !31}
!744 = !DISubprogram(name: "BtlChar_GetPos", scope: !690, file: !690, line: 48, type: !745, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!745 = !DISubroutineType(types: !746)
!746 = !{!747, !31}
!747 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 64)
!748 = !DISubprogram(name: "ChrCam_GetSideLimit", scope: !33, file: !33, line: 189, type: !749, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!749 = !DISubroutineType(types: !750)
!750 = !{!3, !31}
!751 = !DISubprogram(name: "BtlUtil_WrapAngle", scope: !690, file: !690, line: 33, type: !724, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!752 = !DISubprogram(name: "BtlUtil_ClampF", scope: !690, file: !690, line: 37, type: !753, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!753 = !DISubroutineType(types: !754)
!754 = !{!3, !3, !3, !3}
